part of '../appwrite.dart';

/// The Avatars service aims to help you complete everyday tasks related to
/// your app image, icons, and avatars.
class Avatars extends Service {
  /// Initializes a [Avatars] service
  Avatars(super.client);

  /// You can use this endpoint to show different browser icons to your users.
  /// The code argument receives the browser code as it appears in your user [GET
  /// /account/sessions](https://appwrite.io/docs/references/cloud/client-web/account#getSessions)
  /// endpoint. Use width, height and quality arguments to change the output
  /// settings.
  ///
  /// When one dimension is specified and the other is 0, the image is scaled
  /// with preserved aspect ratio. If both dimensions are 0, the API provides an
  /// image at source quality. If dimensions are not specified, the default size
  /// of image returned is 100x100px.
  Future<Uint8List> getBrowser({
    required enums.Browser code,
    int? width,
    int? height,
    int? quality,
  }) async {
    final String apiPath = '/avatars/browsers/{code}'.replaceAll(
      '{code}',
      _encodePath(code.value),
    );

    final Map<String, dynamic> apiParams = {
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (quality != null) 'quality': quality,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'image/png',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
      responseType: ResponseType.bytes,
    );
    return res.data;
  }

  /// The credit card endpoint will return you the icon of the credit card
  /// provider you need. Use width, height and quality arguments to change the
  /// output settings.
  ///
  /// When one dimension is specified and the other is 0, the image is scaled
  /// with preserved aspect ratio. If both dimensions are 0, the API provides an
  /// image at source quality. If dimensions are not specified, the default size
  /// of image returned is 100x100px.
  Future<Uint8List> getCreditCard({
    required enums.CreditCard code,
    int? width,
    int? height,
    int? quality,
  }) async {
    final String apiPath = '/avatars/credit-cards/{code}'.replaceAll(
      '{code}',
      _encodePath(code.value),
    );

    final Map<String, dynamic> apiParams = {
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (quality != null) 'quality': quality,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'image/png',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
      responseType: ResponseType.bytes,
    );
    return res.data;
  }

  /// Use this endpoint to fetch the favorite icon (AKA favicon) of any remote
  /// website URL.
  ///
  /// This endpoint does not follow HTTP redirects.
  Future<Uint8List> getFavicon({
    required String url,
  }) async {
    final String apiPath = '/avatars/favicon';

    final Map<String, dynamic> apiParams = {
      'url': url,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'image/*',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
      responseType: ResponseType.bytes,
    );
    return res.data;
  }

  /// You can use this endpoint to show different country flags icons to your
  /// users. The code argument receives the 2 letter country code. Use width,
  /// height and quality arguments to change the output settings. Country codes
  /// follow the [ISO 3166-1](https://en.wikipedia.org/wiki/ISO_3166-1) standard.
  ///
  /// When one dimension is specified and the other is 0, the image is scaled
  /// with preserved aspect ratio. If both dimensions are 0, the API provides an
  /// image at source quality. If dimensions are not specified, the default size
  /// of image returned is 100x100px.
  Future<Uint8List> getFlag({
    required enums.Flag code,
    int? width,
    int? height,
    int? quality,
  }) async {
    final String apiPath = '/avatars/flags/{code}'.replaceAll(
      '{code}',
      _encodePath(code.value),
    );

    final Map<String, dynamic> apiParams = {
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (quality != null) 'quality': quality,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'image/png',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
      responseType: ResponseType.bytes,
    );
    return res.data;
  }

  /// Use this endpoint to fetch a remote image URL and crop it to any image size
  /// you want. This endpoint is very useful if you need to crop and display
  /// remote images in your app or in case you want to make sure a 3rd party
  /// image is properly served using a TLS protocol.
  ///
  /// When one dimension is specified and the other is 0, the image is scaled
  /// with preserved aspect ratio. If both dimensions are 0, the API provides an
  /// image at source quality. If dimensions are not specified, the default size
  /// of image returned is 400x400px.
  ///
  /// This endpoint does not follow HTTP redirects.
  Future<Uint8List> getImage({
    required String url,
    int? width,
    int? height,
  }) async {
    final String apiPath = '/avatars/image';

    final Map<String, dynamic> apiParams = {
      'url': url,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'image/*',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
      responseType: ResponseType.bytes,
    );
    return res.data;
  }

  /// Use this endpoint to show your user initials avatar icon on your website or
  /// app. By default, this route will try to print your logged-in user name or
  /// email initials. You can also overwrite the user name if you pass the 'name'
  /// parameter. If no name is given and no user is logged, an empty avatar will
  /// be returned.
  ///
  /// You can use the color and background params to change the avatar colors. By
  /// default, a random theme will be selected. The random theme will persist for
  /// the user's initials when reloading the same theme will always return for
  /// the same initials.
  ///
  /// When one dimension is specified and the other is 0, the image is scaled
  /// with preserved aspect ratio. If both dimensions are 0, the API provides an
  /// image at source quality. If dimensions are not specified, the default size
  /// of image returned is 100x100px.
  Future<Uint8List> getInitials({
    String? name,
    int? width,
    int? height,
    String? background,
  }) async {
    final String apiPath = '/avatars/initials';

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (background != null) 'background': background,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'image/png',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
      responseType: ResponseType.bytes,
    );
    return res.data;
  }

  /// Returns the best available profile photo for a user. The endpoint tries
  /// each source in priority order and returns the first successful result: a
  /// custom uploaded photo (see avatars.updatePhoto), OAuth2 identity photo,
  /// Gravatar, Libravatar, Appwrite Initials, built-in static fallback.
  ///
  /// Passing `userId` — `current()` for the authenticated user — resolves
  /// the photo from everything known about that user: identity photos, email,
  /// and name. An explicit `emailHash` or `name` then overrides just that value,
  /// and the user's remaining sources stay in the chain. Without `userId`,
  /// passing `emailHash` and/or `name` resolves the avatar from those values
  /// alone: the hash is looked up on Gravatar and Libravatar, the name is
  /// rendered as initials, and the session user stays out of the chain so their
  /// own photo never shadows the avatar being asked for. When nothing is passed,
  /// the photo resolves for the currently authenticated user. Emails are only
  /// ever accepted pre-hashed, so no address ends up in a URL.
  Future<Uint8List> getPhoto({
    int? width,
    int? height,
    int? quality,
    String? output,
    String? rating,
    String? userId,
    String? emailHash,
    String? name,
  }) async {
    final String apiPath = '/avatars/photo';

    final Map<String, dynamic> apiParams = {
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (quality != null) 'quality': quality,
      if (output != null) 'output': output,
      if (rating != null) 'rating': rating,
      if (userId != null) 'userId': userId,
      if (emailHash != null) 'emailHash': emailHash,
      if (name != null) 'name': name,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'image/*',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
      responseType: ResponseType.bytes,
    );
    return res.data;
  }

  /// Update the profile photo of the currently authenticated user. The uploaded
  /// image takes priority over every other photo source, including OAuth2
  /// identity photos, Gravatar, and Libravatar. Updating an already customized
  /// photo replaces it. The image must be at most 5MB and is sent in a single
  /// request.
  Future<models.Account> updatePhoto({
    required InputFile file,
    Function(UploadProgress)? onProgress,
  }) async {
    final String apiPath = '/avatars/photo';

    final Map<String, dynamic> apiParams = {
      'file': file,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'multipart/form-data',
      'accept': 'application/json',
    };

    String idParamName = '';
    final paramName = 'file';
    final res = await client.chunkedUpload(
      path: apiPath,
      params: apiParams,
      paramName: paramName,
      idParamName: idParamName,
      headers: apiHeaders,
      onProgress: onProgress,
      method: HttpMethod.put,
    );

    return models.Account.fromMap(res.data);
  }

  /// Delete the profile photo of the currently authenticated user and store the
  /// built-in static placeholder in its place. The placeholder is the user's
  /// photo from then on, so it takes priority over every other photo source —
  /// OAuth2 identity photos, Gravatar, Libravatar, and initials — until a new
  /// photo is uploaded with avatars.updatePhoto.
  Future deletePhoto() async {
    final String apiPath = '/avatars/photo';

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.delete,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return res.data;
  }

  /// Converts a given plain text to a QR code image. You can use the query
  /// parameters to change the size and style of the resulting image.
  Future<Uint8List> getQR({
    required String text,
    int? size,
    int? margin,
    bool? download,
  }) async {
    final String apiPath = '/avatars/qr';

    final Map<String, dynamic> apiParams = {
      'text': text,
      if (size != null) 'size': size,
      if (margin != null) 'margin': margin,
      if (download != null) 'download': download,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'image/png',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
      responseType: ResponseType.bytes,
    );
    return res.data;
  }

  /// Use this endpoint to capture a screenshot of any website URL. This endpoint
  /// uses a headless browser to render the webpage and capture it as an image.
  ///
  /// You can configure the browser viewport size, theme, user agent,
  /// geolocation, permissions, and more. Capture either just the viewport or the
  /// full page scroll.
  ///
  /// When width and height are specified, the image is resized accordingly. If
  /// both dimensions are 0, the API provides an image at original size. If
  /// dimensions are not specified, the default viewport size is 1280x720px.
  ///
  /// Set `output` to `auto` to receive avif or webp when the `Accept` header of
  /// your request supports it, falling back to png.
  Future<Uint8List> getScreenshot({
    required String url,
    Map? headers,
    int? viewportWidth,
    int? viewportHeight,
    double? scale,
    enums.BrowserTheme? theme,
    String? userAgent,
    bool? fullpage,
    String? locale,
    enums.Timezone? timezone,
    double? latitude,
    double? longitude,
    double? accuracy,
    bool? touch,
    List<enums.BrowserPermission>? permissions,
    int? sleep,
    int? width,
    int? height,
    int? quality,
    enums.ImageFormat? output,
  }) async {
    final String apiPath = '/avatars/screenshots';

    final Map<String, dynamic> apiParams = {
      'url': url,
      if (headers != null) 'headers': headers,
      if (viewportWidth != null) 'viewportWidth': viewportWidth,
      if (viewportHeight != null) 'viewportHeight': viewportHeight,
      if (scale != null) 'scale': scale,
      if (theme != null) 'theme': theme?.value,
      if (userAgent != null) 'userAgent': userAgent,
      if (fullpage != null) 'fullpage': fullpage,
      if (locale != null) 'locale': locale,
      if (timezone != null) 'timezone': timezone?.value,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (accuracy != null) 'accuracy': accuracy,
      if (touch != null) 'touch': touch,
      if (permissions != null)
        'permissions': permissions?.map((e) => e.value).toList(),
      if (sleep != null) 'sleep': sleep,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (quality != null) 'quality': quality,
      if (output != null) 'output': output?.value,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'image/*',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
      responseType: ResponseType.bytes,
    );
    return res.data;
  }

  /// Returns the photo of a team: the uploaded photo (see
  /// avatars.updateTeamPhoto), else the initials of the team name, else a
  /// built-in static placeholder.
  Future<Uint8List> getTeamPhoto({
    required String teamId,
    int? width,
    int? height,
    int? quality,
    String? output,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    final String apiPath = '/avatars/teams/{teamId}/photo'.replaceAll(
      '{teamId}',
      _encodePath(teamId),
    );

    final Map<String, dynamic> apiParams = {
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (quality != null) 'quality': quality,
      if (output != null) 'output': output,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'image/*',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
      responseType: ResponseType.bytes,
    );
    return res.data;
  }

  /// Update the photo of a team. Updating an already customized photo replaces
  /// it. The image must be at most 5MB and is sent in a single request.
  Future<models.Team> updateTeamPhoto({
    required String teamId,
    required InputFile file,
    Function(UploadProgress)? onProgress,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    final String apiPath = '/avatars/teams/{teamId}/photo'.replaceAll(
      '{teamId}',
      _encodePath(teamId),
    );

    final Map<String, dynamic> apiParams = {
      'file': file,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'multipart/form-data',
      'accept': 'application/json',
    };

    String idParamName = '';
    final paramName = 'file';
    final res = await client.chunkedUpload(
      path: apiPath,
      params: apiParams,
      paramName: paramName,
      idParamName: idParamName,
      headers: apiHeaders,
      onProgress: onProgress,
      method: HttpMethod.put,
    );

    return models.Team.fromMap(res.data);
  }

  /// Delete the photo of a team and store the built-in static placeholder in its
  /// place. The placeholder is the team's photo from then on, so it takes
  /// priority over the initials of the team name until a new photo is uploaded
  /// with avatars.updateTeamPhoto.
  Future deleteTeamPhoto({
    required String teamId,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    final String apiPath = '/avatars/teams/{teamId}/photo'.replaceAll(
      '{teamId}',
      _encodePath(teamId),
    );

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.delete,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return res.data;
  }
}
