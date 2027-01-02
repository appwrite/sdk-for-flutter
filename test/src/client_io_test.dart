import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appwrite/src/client_io.dart';
import 'package:appwrite/src/enums.dart';
import 'package:appwrite/src/exception.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  late HttpServer server;
  late Directory documents;
  late ClientIO client;
  late List<Map<String, dynamic>> authentications;
  late List<String> requests;
  late List<String?> projects;
  late List<String> sent;
  late List<String?> authorizations;
  late String Function(Uri url, String callback) respond;

  setUp(() async {
    HttpOverrides.global = null;
    documents = await Directory.systemTemp.createTemp();
    messenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (call) async => documents.path,
    );
    authentications = [];
    messenger.setMockMethodCallHandler(
      const MethodChannel('flutter_web_auth_2'),
      (call) async {
        final arguments = Map<String, dynamic>.from(call.arguments as Map);
        authentications.add(arguments);
        return respond(
          Uri.parse(arguments['url'] as String),
          arguments['callbackUrlScheme'] as String,
        );
      },
    );

    requests = [];
    projects = [];
    sent = [];
    authorizations = [];
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      projects.add(request.headers.value('x-appwrite-project'));
      authorizations.add(request.headers.value('authorization'));
      sent.addAll(
        request.cookies.map((cookie) => '${cookie.name}=${cookie.value}'),
      );
      requests.add(
        '${request.method} ${request.uri.path} ${await utf8.decoder.bind(request).join()}',
      );
      request.response
        ..headers.contentType = ContentType.json
        ..cookies.add(Cookie('a_session_project', 'session'))
        ..write('{}');
      await request.response.close();
    });

    client = ClientIO(endPoint: 'http://127.0.0.1:${server.port}/v1');
    client.config['project'] = 'project';
  });

  tearDown(() async {
    debugDefaultTargetPlatformOverride = null;
    messenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      null,
    );
    messenger.setMockMethodCallHandler(
      const MethodChannel('flutter_web_auth_2'),
      null,
    );
    await server.close(force: true);
    await documents.delete(recursive: true);
  });

  Uri authorization() => Uri.parse(
    'http://127.0.0.1:${server.port}/v1/account/sessions/oauth2/github?scopes%5B%5D=user&scopes%5B%5D=repo&project=project',
  );

  String Function(Uri url, String callback) redirect(
    String outcome,
    String query,
  ) => (url, callback) {
    final target = Uri.parse(url.queryParameters[outcome]!);
    final returns = target.isScheme('http')
        ? target.origin == Uri.parse(callback).origin
        : target.scheme == callback;
    if (!returns) {
      throw PlatformException(code: 'CANCELED');
    }
    return '$target?$query';
  };

  Future<List<String>> cookies() async =>
      (await client.cookieJar.loadForRequest(
        Uri.parse('http://127.0.0.1:${server.port}/v1'),
      )).map((cookie) => '${cookie.name}=${cookie.value}').toList();

  test('defers platform setup to the first request', () async {
    expect(client.initProgress, isFalse);
    expect(client.initialized, isFalse);

    await client.call(HttpMethod.get, path: '/ping');

    expect(client.initialized, isTrue);
    expect(requests, ['GET /v1/ping ']);
  });

  for (final platform in [TargetPlatform.linux, TargetPlatform.windows]) {
    group('webAuth on ${platform.name}', () {
      setUp(() => debugDefaultTargetPlatformOverride = platform);

      test('signs in through a loopback token callback', () async {
        respond = redirect('success', 'tokenId=token-id&secret=token');

        await client.webAuth(authorization());

        final callback = authentications.single['callbackUrlScheme'] as String;
        expect(callback, matches(RegExp(r'^http://localhost:\d+/$')));
        final url = Uri.parse(authentications.single['url'] as String);
        expect(url.path, '/v1/account/tokens/oauth2/github');
        expect(url.queryParametersAll['scopes[]'], ['user', 'repo']);
        expect(url.queryParameters['project'], 'project');
        expect(url.queryParameters['success'], callback);
        expect(url.queryParameters['failure'], callback);
        expect(requests, [
          'POST /v1/account/sessions/token {"tokenId":"token-id","secret":"token"}',
        ]);
        expect(projects, ['project']);
        expect(await cookies(), ['a_session_project=session']);

        await client.webAuth(
          authorization().replace(path: '/v1/account/sessions/sso'),
        );

        expect(
          Uri.parse(authentications.last['url'] as String).path,
          '/v1/account/tokens/sso',
        );
      });

      test('routes the failure URL it is given through the callback', () async {
        respond = redirect('success', 'tokenId=token-id&secret=token');

        await client.webAuth(
          authorization().replace(
            queryParameters: {
              ...authorization().queryParametersAll,
              'success': 'http://localhost:4000/auth',
              'failure': 'https://app.example/failed',
            },
          ),
          callbackUrlScheme: 'http://localhost:4000/auth',
        );

        expect(
          authentications.single['callbackUrlScheme'],
          'http://localhost:4000/auth',
        );
        final url = Uri.parse(authentications.single['url'] as String);
        expect(url.queryParameters['success'], 'http://localhost:4000/auth');
        expect(url.queryParameters['failure'], 'http://localhost:4000/auth');
        expect(requests, hasLength(1));
      });

      test('throws the error the callback carries', () async {
        respond = redirect(
          'failure',
          'error=${Uri.encodeComponent('{"message":"Denied","code":401,"type":"user_oauth2_unauthorized"}')}',
        );

        await expectLater(
          client.webAuth(authorization()),
          throwsA(
            isA<AppwriteException>()
                .having((error) => error.message, 'message', 'Denied')
                .having((error) => error.code, 'code', 401),
          ),
        );
        expect(requests, isEmpty);
      });

      test('throws the error of a failure URL it is given', () async {
        respond = redirect(
          'failure',
          'error=${Uri.encodeComponent('{"message":"Denied","code":401,"type":"user_oauth2_unauthorized"}')}',
        );

        await expectLater(
          client.webAuth(
            authorization().replace(
              queryParameters: {
                ...authorization().queryParametersAll,
                'failure': 'https://app.example/failed',
              },
            ),
          ),
          throwsA(
            isA<AppwriteException>()
                .having((error) => error.message, 'message', 'Denied')
                .having((error) => error.code, 'code', 401),
          ),
        );
        final callback = authentications.single['callbackUrlScheme'] as String;
        expect(callback, matches(RegExp(r'^http://localhost:\d+/$')));
        final url = Uri.parse(authentications.single['url'] as String);
        expect(url.queryParameters['failure'], callback);
        expect(requests, isEmpty);
      });
    });
  }

  for (final platform in [
    TargetPlatform.android,
    TargetPlatform.iOS,
    TargetPlatform.macOS,
  ]) {
    group('webAuth on ${platform.name}', () {
      setUp(() => debugDefaultTargetPlatformOverride = platform);

      test('signs in through a token on the app callback', () async {
        respond = redirect('success', 'tokenId=token-id&secret=token');

        // A session is already stored, such as an anonymous one
        await client.call(HttpMethod.get, path: '/ping');
        await client.cookieJar.saveFromResponse(
          Uri.parse('http://127.0.0.1:${server.port}'),
          [Cookie('a_session_project', 'anonymous')],
        );
        client.setBearer('bearer');
        requests.clear();
        projects.clear();
        authorizations.clear();

        await client.webAuth(authorization());

        expect(sent, isEmpty);
        expect(authorizations, [null]);

        expect(
          authentications.single['callbackUrlScheme'],
          'appwrite-callback-project',
        );
        final url = Uri.parse(authentications.single['url'] as String);
        expect(url.path, '/v1/account/tokens/oauth2/github');
        expect(url.queryParametersAll['scopes[]'], ['user', 'repo']);
        expect(
          url.queryParameters['success'],
          'appwrite-callback-project://',
        );
        expect(
          url.queryParameters['failure'],
          'appwrite-callback-project://',
        );
        expect(requests, [
          'POST /v1/account/sessions/token {"tokenId":"token-id","secret":"token"}',
        ]);
        expect(projects, ['project']);
        expect(await cookies(), ['a_session_project=session']);
      });

      test('returns a token to the success URL it is given', () async {
        respond = redirect('success', 'tokenId=token-id&secret=token');

        await client.webAuth(
          Uri.parse(
            'http://127.0.0.1:${server.port}/v1/account/tokens/oauth2/github?success=myapp%3A%2F%2Fauth&project=project',
          ),
          callbackUrlScheme: 'myapp://auth',
        );

        expect(authentications.single['callbackUrlScheme'], 'myapp');
        final url = Uri.parse(authentications.single['url'] as String);
        expect(url.path, '/v1/account/tokens/oauth2/github');
        expect(url.queryParameters['success'], 'myapp://auth');
        expect(url.queryParameters['failure'], 'myapp://auth');
        expect(requests, [
          'POST /v1/account/sessions/token {"tokenId":"token-id","secret":"token"}',
        ]);
      });

      test('throws the error the callback carries', () async {
        respond = redirect(
          'failure',
          'error=${Uri.encodeComponent('{"message":"Denied","code":401,"type":"user_oauth2_unauthorized"}')}',
        );

        await expectLater(
          client.webAuth(authorization()),
          throwsA(
            isA<AppwriteException>()
                .having((error) => error.message, 'message', 'Denied')
                .having((error) => error.code, 'code', 401),
          ),
        );
        expect(requests, isEmpty);
      });
    });
  }
}
