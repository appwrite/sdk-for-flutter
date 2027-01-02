part of '../appwrite.dart';

/// The Account service allows you to authenticate and manage a user account.
class Account extends Service {
  /// Initializes a [Account] service
  Account(super.client);

  /// Get the currently logged in user.
  Future<models.User> get() async {
    final String apiPath = '/account';

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.User.fromMap(res.data);
  }

  /// Use this endpoint to allow a new user to register a new account in your
  /// project. After the user registration completes successfully, you can use
  /// the
  /// [/account/verfication](https://appwrite.io/docs/references/cloud/client-web/account#createVerification)
  /// route to start verifying the user email address. To allow the new user to
  /// login to their new account, you need to create a new [account
  /// session](https://appwrite.io/docs/references/cloud/client-web/account#createEmailSession).
  Future<models.User> create({
    required String userId,
    required String email,
    required String password,
    String? name,
  }) async {
    final String apiPath = '/account';

    final Map<String, dynamic> apiParams = {
      'userId': userId,
      'email': email,
      'password': password,
      if (name != null) 'name': name,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.User.fromMap(res.data);
  }

  /// Get a list of the OAuth2 consents the current user has given to third-party
  /// apps.
  Future<models.Oauth2ConsentList> listConsents({
    List<String>? queries,
    bool? total,
  }) async {
    final String apiPath = '/account/consents';

    final Map<String, dynamic> apiParams = {
      if (queries != null) 'queries': queries,
      if (total != null) 'total': total,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Oauth2ConsentList.fromMap(res.data);
  }

  /// Get an OAuth2 consent the current user has given to a third-party app by
  /// its unique ID.
  Future<models.Oauth2Consent> getConsent({
    required String consentId,
  }) async {
    if (consentId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "consentId"',
      );
    }

    final String apiPath = '/account/consents/{consentId}'.replaceAll(
      '{consentId}',
      _encodePath(consentId),
    );

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Oauth2Consent.fromMap(res.data);
  }

  /// Delete an OAuth2 consent by its unique ID. All token families issued under
  /// the consent are revoked, and the app must ask for consent again to regain
  /// access.
  Future deleteConsent({
    required String consentId,
  }) async {
    if (consentId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "consentId"',
      );
    }

    final String apiPath = '/account/consents/{consentId}'.replaceAll(
      '{consentId}',
      _encodePath(consentId),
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

  /// Get a list of the token families issued under an OAuth2 consent. Each entry
  /// represents one authorized device or session; the token secrets themselves
  /// are never returned.
  Future<models.Oauth2ConsentTokenList> listConsentTokens({
    required String consentId,
    List<String>? queries,
    bool? total,
  }) async {
    if (consentId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "consentId"',
      );
    }

    final String apiPath = '/account/consents/{consentId}/tokens'.replaceAll(
      '{consentId}',
      _encodePath(consentId),
    );

    final Map<String, dynamic> apiParams = {
      if (queries != null) 'queries': queries,
      if (total != null) 'total': total,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Oauth2ConsentTokenList.fromMap(res.data);
  }

  /// Get a token family issued under an OAuth2 consent by its unique ID. The
  /// token secrets themselves are never returned.
  Future<models.Oauth2ConsentToken> getConsentToken({
    required String consentId,
    required String tokenId,
  }) async {
    if (consentId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "consentId"',
      );
    }

    if (tokenId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tokenId"',
      );
    }

    final String apiPath = '/account/consents/{consentId}/tokens/{tokenId}'
        .replaceAll(
          '{consentId}',
          _encodePath(consentId),
        )
        .replaceAll(
          '{tokenId}',
          _encodePath(tokenId),
        );

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Oauth2ConsentToken.fromMap(res.data);
  }

  /// Delete a token family issued under an OAuth2 consent by its unique ID. The
  /// access and refresh tokens of the family stop working immediately; other
  /// token families and the consent itself are unaffected.
  Future deleteConsentToken({
    required String consentId,
    required String tokenId,
  }) async {
    if (consentId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "consentId"',
      );
    }

    if (tokenId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tokenId"',
      );
    }

    final String apiPath = '/account/consents/{consentId}/tokens/{tokenId}'
        .replaceAll(
          '{consentId}',
          _encodePath(consentId),
        )
        .replaceAll(
          '{tokenId}',
          _encodePath(tokenId),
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

  /// Create an account switching device. A device is a container, scoped to one
  /// browser or app install, that holds multiple sessions and tracks which one
  /// is active. Once a device exists, session creation endpoints attach the new
  /// session to it automatically, so a single browser can stay signed in to
  /// several accounts and switch between them. A device holds at most one
  /// session per user: signing in again as a user it already holds replaces that
  /// user's session. The device lives as long as its newest session.
  ///
  /// The device secret is returned in a cookie. Run this on app start: if the
  /// browser already has a valid device, the existing one is returned with the
  /// same status code instead of an error, so it is always safe to call.
  ///
  /// Every session that joins the device rotates the device secret and re-issues
  /// the cookie, so an earlier copy of the secret stops working. A client that
  /// keeps the secret itself, rather than relying on the cookie, must replace it
  /// from each session response.
  Future<models.Device> createDevice() async {
    final String apiPath = '/account/devices';

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Device.fromMap(res.data);
  }

  /// Get the account switching device for the current browser, including every
  /// session it holds, the name of the user each session belongs to, and the ID
  /// of the active session. Use the string 'current' to reference the current
  /// browser's device.
  Future<models.Device> getDevice({
    required String deviceId,
  }) async {
    if (deviceId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "deviceId"',
      );
    }

    final String apiPath = '/account/devices/{deviceId}'.replaceAll(
      '{deviceId}',
      _encodePath(deviceId),
    );

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Device.fromMap(res.data);
  }

  /// Delete the account switching device for the current browser. Every session
  /// the device holds is signed out, each firing its own session delete event,
  /// the device is removed, and both the device and session cookies are cleared.
  /// Use the string 'current' to reference the current browser's device.
  Future deleteDevice({
    required String deviceId,
  }) async {
    if (deviceId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "deviceId"',
      );
    }

    final String apiPath = '/account/devices/{deviceId}'.replaceAll(
      '{deviceId}',
      _encodePath(deviceId),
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

  /// Switch the active account on an account switching device to one of the
  /// sessions it holds. The chosen session becomes active and its secret is
  /// written to the browser's session cookie, so subsequent requests
  /// authenticate as that account. Use the string 'current' to reference the
  /// current browser's device.
  ///
  /// Switching rotates the chosen session's secret. Any other holder of that
  /// session, such as a copy kept elsewhere, stops working, so a session should
  /// not be shared across devices.
  Future<models.Session> updateDeviceSession({
    required String deviceId,
    required String sessionId,
  }) async {
    if (deviceId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "deviceId"',
      );
    }

    final String apiPath = '/account/devices/{deviceId}/session'.replaceAll(
      '{deviceId}',
      _encodePath(deviceId),
    );

    final Map<String, dynamic> apiParams = {
      'sessionId': sessionId,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Session.fromMap(res.data);
  }

  /// Update currently logged in user account email address. After changing user
  /// address, the user confirmation status will get reset. A new confirmation
  /// email is not sent automatically however you can use the send confirmation
  /// email endpoint again to send the confirmation email. For security measures,
  /// user password is required to complete this request.
  /// This endpoint can also be used to convert an anonymous account to a normal
  /// one, by passing an email address and a new password.
  Future<models.User> updateEmail({
    required String email,
    required String password,
  }) async {
    final String apiPath = '/account/email';

    final Map<String, dynamic> apiParams = {
      'email': email,
      'password': password,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.User.fromMap(res.data);
  }

  /// Get the list of identities for the currently logged in user.
  Future<models.IdentityList> listIdentities({
    List<String>? queries,
    bool? total,
  }) async {
    final String apiPath = '/account/identities';

    final Map<String, dynamic> apiParams = {
      if (queries != null) 'queries': queries,
      if (total != null) 'total': total,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.IdentityList.fromMap(res.data);
  }

  /// Delete an identity by its unique ID.
  Future deleteIdentity({
    required String identityId,
  }) async {
    if (identityId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "identityId"',
      );
    }

    final String apiPath = '/account/identities/{identityId}'.replaceAll(
      '{identityId}',
      _encodePath(identityId),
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

  /// Use this endpoint to create a JSON Web Token. You can use the resulting JWT
  /// to authenticate on behalf of the current user when working with the
  /// Appwrite server-side API and SDKs. The JWT secret is valid for 15 minutes
  /// from its creation and will be invalid if the user will logout in that time
  /// frame.
  Future<models.Jwt> createJWT({
    int? duration,
  }) async {
    final String apiPath = '/account/jwts';

    final Map<String, dynamic> apiParams = {
      if (duration != null) 'duration': duration,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Jwt.fromMap(res.data);
  }

  /// Get the team memberships of the currently logged in user.
  Future<models.MembershipList> listMemberships({
    List<String>? queries,
    bool? total,
  }) async {
    final String apiPath = '/account/memberships';

    final Map<String, dynamic> apiParams = {
      if (queries != null) 'queries': queries,
      if (total != null) 'total': total,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.MembershipList.fromMap(res.data);
  }

  /// Enable or disable MFA on an account.
  Future<models.User> updateMFA({
    required bool mfa,
  }) async {
    final String apiPath = '/account/mfa';

    final Map<String, dynamic> apiParams = {
      'mfa': mfa,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.User.fromMap(res.data);
  }

  /// Add an authenticator app to be used as an MFA factor. Verify the
  /// authenticator using the [verify
  /// authenticator](/docs/references/cloud/client-web/account#updateMfaAuthenticator)
  /// method.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Account.createMFAAuthenticator` instead.',
  )
  Future<models.MfaType> createMfaAuthenticator({
    required enums.AuthenticatorType type,
  }) async {
    final String apiPath = '/account/mfa/authenticators/{type}'.replaceAll(
      '{type}',
      _encodePath(type.value),
    );

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.MfaType.fromMap(res.data);
  }

  /// Add an authenticator app to be used as an MFA factor. Verify the
  /// authenticator using the [verify
  /// authenticator](/docs/references/cloud/client-web/account#updateMfaAuthenticator)
  /// method.
  Future<models.MfaType> createMFAAuthenticator({
    required enums.AuthenticatorType type,
  }) async {
    final String apiPath = '/account/mfa/authenticators/{type}'.replaceAll(
      '{type}',
      _encodePath(type.value),
    );

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.MfaType.fromMap(res.data);
  }

  /// Verify an authenticator app after adding it using the [add
  /// authenticator](/docs/references/cloud/client-web/account#createMfaAuthenticator)
  /// method.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Account.updateMFAAuthenticator` instead.',
  )
  Future<models.User> updateMfaAuthenticator({
    required enums.AuthenticatorType type,
    required String otp,
  }) async {
    final String apiPath = '/account/mfa/authenticators/{type}'.replaceAll(
      '{type}',
      _encodePath(type.value),
    );

    final Map<String, dynamic> apiParams = {
      'otp': otp,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.User.fromMap(res.data);
  }

  /// Verify an authenticator app after adding it using the [add
  /// authenticator](/docs/references/cloud/client-web/account#createMfaAuthenticator)
  /// method.
  Future<models.User> updateMFAAuthenticator({
    required enums.AuthenticatorType type,
    required String otp,
  }) async {
    final String apiPath = '/account/mfa/authenticators/{type}'.replaceAll(
      '{type}',
      _encodePath(type.value),
    );

    final Map<String, dynamic> apiParams = {
      'otp': otp,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.User.fromMap(res.data);
  }

  /// Delete an authenticator for a user by ID.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Account.deleteMFAAuthenticator` instead.',
  )
  Future deleteMfaAuthenticator({
    required enums.AuthenticatorType type,
  }) async {
    final String apiPath = '/account/mfa/authenticators/{type}'.replaceAll(
      '{type}',
      _encodePath(type.value),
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

  /// Delete an authenticator for a user by ID.
  Future deleteMFAAuthenticator({
    required enums.AuthenticatorType type,
  }) async {
    final String apiPath = '/account/mfa/authenticators/{type}'.replaceAll(
      '{type}',
      _encodePath(type.value),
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

  /// Begin the process of MFA verification after sign-in. Finish the flow with
  /// [updateMfaChallenge](/docs/references/cloud/client-web/account#updateMfaChallenge)
  /// method.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Account.createMFAChallenge` instead.',
  )
  Future<models.MfaChallenge> createMfaChallenge({
    required enums.AuthenticationFactor factor,
  }) async {
    final String apiPath = '/account/mfa/challenges';

    final Map<String, dynamic> apiParams = {
      'factor': factor.value,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.MfaChallenge.fromMap(res.data);
  }

  /// Begin the process of MFA verification after sign-in. Finish the flow with
  /// [updateMfaChallenge](/docs/references/cloud/client-web/account#updateMfaChallenge)
  /// method.
  Future<models.MfaChallenge> createMFAChallenge({
    required enums.AuthenticationFactor factor,
  }) async {
    final String apiPath = '/account/mfa/challenges';

    final Map<String, dynamic> apiParams = {
      'factor': factor.value,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.MfaChallenge.fromMap(res.data);
  }

  /// Complete the MFA challenge by providing the one-time password. Finish the
  /// process of MFA verification by providing the one-time password. To begin
  /// the flow, use
  /// [createMfaChallenge](/docs/references/cloud/client-web/account#createMfaChallenge)
  /// method.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Account.updateMFAChallenge` instead.',
  )
  Future<models.Session> updateMfaChallenge({
    required String challengeId,
    required String otp,
  }) async {
    final String apiPath = '/account/mfa/challenges';

    final Map<String, dynamic> apiParams = {
      'challengeId': challengeId,
      'otp': otp,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Session.fromMap(res.data);
  }

  /// Complete the MFA challenge by providing the one-time password. Finish the
  /// process of MFA verification by providing the one-time password. To begin
  /// the flow, use
  /// [createMfaChallenge](/docs/references/cloud/client-web/account#createMfaChallenge)
  /// method.
  Future<models.Session> updateMFAChallenge({
    required String challengeId,
    required String otp,
  }) async {
    final String apiPath = '/account/mfa/challenges';

    final Map<String, dynamic> apiParams = {
      'challengeId': challengeId,
      'otp': otp,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Session.fromMap(res.data);
  }

  /// List the factors available on the account to be used as a MFA challange.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Account.listMFAFactors` instead.',
  )
  Future<models.MfaFactors> listMfaFactors() async {
    final String apiPath = '/account/mfa/factors';

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.MfaFactors.fromMap(res.data);
  }

  /// List the factors available on the account to be used as a MFA challange.
  Future<models.MfaFactors> listMFAFactors() async {
    final String apiPath = '/account/mfa/factors';

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.MfaFactors.fromMap(res.data);
  }

  /// Get recovery codes that can be used as backup for MFA flow. Before getting
  /// codes, they must be generated using
  /// [createMfaRecoveryCodes](/docs/references/cloud/client-web/account#createMfaRecoveryCodes)
  /// method. An OTP challenge is required to read recovery codes.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Account.getMFARecoveryCodes` instead.',
  )
  Future<models.MfaRecoveryCodes> getMfaRecoveryCodes() async {
    final String apiPath = '/account/mfa/recovery-codes';

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.MfaRecoveryCodes.fromMap(res.data);
  }

  /// Get recovery codes that can be used as backup for MFA flow. Before getting
  /// codes, they must be generated using
  /// [createMfaRecoveryCodes](/docs/references/cloud/client-web/account#createMfaRecoveryCodes)
  /// method. An OTP challenge is required to read recovery codes.
  Future<models.MfaRecoveryCodes> getMFARecoveryCodes() async {
    final String apiPath = '/account/mfa/recovery-codes';

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.MfaRecoveryCodes.fromMap(res.data);
  }

  /// Generate recovery codes as backup for MFA flow. It's recommended to
  /// generate and show then immediately after user successfully adds their
  /// authehticator. Recovery codes can be used as a MFA verification type in
  /// [createMfaChallenge](/docs/references/cloud/client-web/account#createMfaChallenge)
  /// method.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Account.createMFARecoveryCodes` instead.',
  )
  Future<models.MfaRecoveryCodes> createMfaRecoveryCodes() async {
    final String apiPath = '/account/mfa/recovery-codes';

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.MfaRecoveryCodes.fromMap(res.data);
  }

  /// Generate recovery codes as backup for MFA flow. It's recommended to
  /// generate and show then immediately after user successfully adds their
  /// authehticator. Recovery codes can be used as a MFA verification type in
  /// [createMfaChallenge](/docs/references/cloud/client-web/account#createMfaChallenge)
  /// method.
  Future<models.MfaRecoveryCodes> createMFARecoveryCodes() async {
    final String apiPath = '/account/mfa/recovery-codes';

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.MfaRecoveryCodes.fromMap(res.data);
  }

  /// Regenerate recovery codes that can be used as backup for MFA flow. Before
  /// regenerating codes, they must be first generated using
  /// [createMfaRecoveryCodes](/docs/references/cloud/client-web/account#createMfaRecoveryCodes)
  /// method. An OTP challenge is required to regenreate recovery codes.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Account.updateMFARecoveryCodes` instead.',
  )
  Future<models.MfaRecoveryCodes> updateMfaRecoveryCodes() async {
    final String apiPath = '/account/mfa/recovery-codes';

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.MfaRecoveryCodes.fromMap(res.data);
  }

  /// Regenerate recovery codes that can be used as backup for MFA flow. Before
  /// regenerating codes, they must be first generated using
  /// [createMfaRecoveryCodes](/docs/references/cloud/client-web/account#createMfaRecoveryCodes)
  /// method. An OTP challenge is required to regenreate recovery codes.
  Future<models.MfaRecoveryCodes> updateMFARecoveryCodes() async {
    final String apiPath = '/account/mfa/recovery-codes';

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.MfaRecoveryCodes.fromMap(res.data);
  }

  /// Update currently logged in user account name.
  Future<models.User> updateName({
    required String name,
  }) async {
    final String apiPath = '/account/name';

    final Map<String, dynamic> apiParams = {
      'name': name,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.User.fromMap(res.data);
  }

  /// Get the list of verified passkeys registered by the currently logged in
  /// user.
  Future<models.PasskeyList> listPasskeys({
    List<String>? queries,
    bool? total,
  }) async {
    final String apiPath = '/account/passkeys';

    final Map<String, dynamic> apiParams = {
      if (queries != null) 'queries': queries,
      if (total != null) 'total': total,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.PasskeyList.fromMap(res.data);
  }

  /// Start registering a passkey for the currently logged in user. The session
  /// must have signed in or completed an MFA challenge within the last 10
  /// minutes. Pass the returned `publicKey` options to
  /// `navigator.credentials.create()`, then complete the registration with
  /// [Update passkey
  /// verification](/docs/references/cloud/client-web/account#updatePasskeyVerification).
  /// The passkey stays pending until verified, and the challenge expires after 5
  /// minutes.
  Future<models.PasskeyChallenge> createPasskey({
    String? passkeyId,
    String? name,
  }) async {
    final String apiPath = '/account/passkeys';

    final Map<String, dynamic> apiParams = {
      if (passkeyId != null) 'passkeyId': passkeyId,
      if (name != null) 'name': name,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.PasskeyChallenge.fromMap(res.data);
  }

  /// Get a verified passkey of the currently logged in user by its unique ID.
  Future<models.Passkey> getPasskey({
    required String passkeyId,
  }) async {
    if (passkeyId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "passkeyId"',
      );
    }

    final String apiPath = '/account/passkeys/{passkeyId}'.replaceAll(
      '{passkeyId}',
      _encodePath(passkeyId),
    );

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Passkey.fromMap(res.data);
  }

  /// Rename a passkey of the currently logged in user.
  Future<models.Passkey> updatePasskey({
    required String passkeyId,
    required String name,
  }) async {
    if (passkeyId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "passkeyId"',
      );
    }

    final String apiPath = '/account/passkeys/{passkeyId}'.replaceAll(
      '{passkeyId}',
      _encodePath(passkeyId),
    );

    final Map<String, dynamic> apiParams = {
      'name': name,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Passkey.fromMap(res.data);
  }

  /// Delete a passkey from the currently logged in user. The passkey can no
  /// longer be used to sign in, although it may remain stored on the user's
  /// device. The session must have signed in or completed an MFA challenge
  /// within the last 10 minutes.
  Future deletePasskey({
    required String passkeyId,
  }) async {
    if (passkeyId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "passkeyId"',
      );
    }

    final String apiPath = '/account/passkeys/{passkeyId}'.replaceAll(
      '{passkeyId}',
      _encodePath(passkeyId),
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

  /// Complete a passkey registration started with [Create
  /// passkey](/docs/references/cloud/client-web/account#createPasskey). Pass the
  /// JSON form of the credential returned by `navigator.credentials.create()`,
  /// for example `credential.toJSON()`. Each registration can be verified once;
  /// a failed attempt requires starting it again.
  Future<models.Passkey> updatePasskeyVerification({
    required String passkeyId,
    required Map credential,
  }) async {
    if (passkeyId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "passkeyId"',
      );
    }

    final String apiPath = '/account/passkeys/{passkeyId}/verification'
        .replaceAll(
          '{passkeyId}',
          _encodePath(passkeyId),
        );

    final Map<String, dynamic> apiParams = {
      'credential': credential,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Passkey.fromMap(res.data);
  }

  /// Update currently logged in user password. For validation, user is required
  /// to pass in the new password, and the old password. For users created with
  /// OAuth, Team Invites and Magic URL, oldPassword is optional.
  Future<models.User> updatePassword({
    required String password,
    String? oldPassword,
  }) async {
    final String apiPath = '/account/password';

    final Map<String, dynamic> apiParams = {
      'password': password,
      if (oldPassword != null) 'oldPassword': oldPassword,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.User.fromMap(res.data);
  }

  /// Update the currently logged in user's phone number. After updating the
  /// phone number, the phone verification status will be reset. A confirmation
  /// SMS is not sent automatically, however you can use the [POST
  /// /account/verification/phone](https://appwrite.io/docs/references/cloud/client-web/account#createPhoneVerification)
  /// endpoint to send a confirmation SMS.
  Future<models.User> updatePhone({
    required String phone,
    required String password,
  }) async {
    final String apiPath = '/account/phone';

    final Map<String, dynamic> apiParams = {
      'phone': phone,
      'password': password,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.User.fromMap(res.data);
  }

  /// Get the preferences as a key-value object for the currently logged in user.
  Future<models.Preferences> getPrefs() async {
    final String apiPath = '/account/prefs';

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Preferences.fromMap(res.data);
  }

  /// Update currently logged in user account preferences. The object you pass is
  /// stored as is, and replaces any previous value. The maximum allowed prefs
  /// size is 64kB and throws error if exceeded.
  Future<models.User> updatePrefs({
    required Map prefs,
  }) async {
    final String apiPath = '/account/prefs';

    final Map<String, dynamic> apiParams = {
      'prefs': prefs,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.User.fromMap(res.data);
  }

  /// Sends the user an email with a temporary secret key for password reset.
  /// When the user clicks the confirmation link he is redirected back to your
  /// app password reset URL with the secret key and email address values
  /// attached to the URL query string. Use the query string params to submit a
  /// request to the [PUT
  /// /account/recovery](https://appwrite.io/docs/references/cloud/client-web/account#updateRecovery)
  /// endpoint to complete the process. The verification link sent to the user's
  /// email address is valid for 1 hour.
  Future<models.Token> createRecovery({
    required String email,
    required String url,
  }) async {
    final String apiPath = '/account/recovery';

    final Map<String, dynamic> apiParams = {
      'email': email,
      'url': url,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Token.fromMap(res.data);
  }

  /// Use this endpoint to complete the user account password reset. Both the
  /// **userId** and **secret** arguments will be passed as query parameters to
  /// the redirect URL you have provided when sending your request to the [POST
  /// /account/recovery](https://appwrite.io/docs/references/cloud/client-web/account#createRecovery)
  /// endpoint.
  ///
  /// Please note that in order to avoid a [Redirect
  /// Attack](https://github.com/OWASP/CheatSheetSeries/blob/master/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.md)
  /// the only valid redirect URLs are the ones from domains you have set when
  /// adding your platforms in the console interface.
  ///
  /// The new password must satisfy the project's enabled password policies,
  /// including custom deny lists. Dictionary entries match the entire password
  /// case-sensitively; personal-data terms match substrings case-insensitively.
  /// Personal-data validation runs after token verification against the
  /// recovered user's ID, name, email, and phone, closing the previous recovery
  /// gap for profile-based checks. A rejected password leaves the existing
  /// credentials unchanged and the recovery token usable.
  Future<models.Token> updateRecovery({
    required String userId,
    required String secret,
    required String password,
  }) async {
    final String apiPath = '/account/recovery';

    final Map<String, dynamic> apiParams = {
      'userId': userId,
      'secret': secret,
      'password': password,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Token.fromMap(res.data);
  }

  /// Use this endpoint to send a 6-digit password recovery code to the user's
  /// email address. Unlike
  /// [createRecovery](https://appwrite.io/docs/references/cloud/client-web/account#createRecovery),
  /// this method requires no redirect URL, which makes it suitable for mobile
  /// and desktop apps that cannot host a recovery page. Learn more about how to
  /// [complete the recovery
  /// process](https://appwrite.io/docs/references/cloud/client-web/account#updateRecoveryOTP).
  /// The code sent to the user's email address is valid for 15 minutes.
  ///
  /// Enable the **phrase** parameter to include a randomly generated security
  /// phrase in both the email and the response. Showing that phrase in your app
  /// lets the user confirm the email genuinely came from your request, which
  /// helps protect against phishing.
  Future<models.Token> createRecoveryOTP({
    required String email,
    bool? phrase,
  }) async {
    final String apiPath = '/account/recovery/otp';

    final Map<String, dynamic> apiParams = {
      'email': email,
      if (phrase != null) 'phrase': phrase,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Token.fromMap(res.data);
  }

  /// Use this endpoint to complete the user password recovery process using the
  /// 6-digit code that was emailed by
  /// [createRecoveryOTP](https://appwrite.io/docs/references/cloud/client-web/account#createRecoveryOTP).
  /// Pass the token's `$id` that createRecoveryOTP returned as **tokenId**,
  /// along with the **secret** code from the email and the new **password** to
  /// set. If confirmed, this route will return a 200 status code, the code is
  /// consumed and the user's password is updated.
  ///
  /// The new password must satisfy the project's enabled password policies,
  /// including custom deny lists. Dictionary entries match the entire password
  /// case-sensitively; personal-data terms match substrings case-insensitively.
  /// Personal-data validation runs after token verification against the
  /// recovered user's ID, name, email, and phone, closing the previous recovery
  /// gap for profile-based checks. A rejected password leaves the existing
  /// credentials unchanged and the recovery token usable.
  Future<models.Token> updateRecoveryOTP({
    required String tokenId,
    required String secret,
    required String password,
  }) async {
    final String apiPath = '/account/recovery/otp';

    final Map<String, dynamic> apiParams = {
      'tokenId': tokenId,
      'secret': secret,
      'password': password,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Token.fromMap(res.data);
  }

  /// Get the list of active sessions across different devices for the currently
  /// logged in user.
  Future<models.SessionList> listSessions({
    bool? total,
  }) async {
    final String apiPath = '/account/sessions';

    final Map<String, dynamic> apiParams = {
      if (total != null) 'total': total,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.SessionList.fromMap(res.data);
  }

  /// Delete all sessions from the user account and remove any sessions cookies
  /// from the end client. Pass `current` as false to keep the session making the
  /// request and sign out of every other session.
  Future deleteSessions({
    bool? current,
  }) async {
    final String apiPath = '/account/sessions';

    final Map<String, dynamic> apiParams = {
      if (current != null) 'current': current,
    };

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

  /// Use this endpoint to allow a new user to register an anonymous account in
  /// your project. This route will also create a new session for the user. To
  /// allow the new user to convert an anonymous account to a normal account, you
  /// need to update its [email and
  /// password](https://appwrite.io/docs/references/cloud/client-web/account#updateEmail)
  /// or create an [OAuth2
  /// session](https://appwrite.io/docs/references/cloud/client-web/account#CreateOAuth2Session).
  Future<models.Session> createAnonymousSession() async {
    final String apiPath = '/account/sessions/anonymous';

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Session.fromMap(res.data);
  }

  /// Allow the user to login into their account by providing a valid email and
  /// password combination. This route will create a new session for the user.
  /// Use the optional `duration` parameter to create a shorter session, for
  /// example when the user doesn't choose "remember me". It must be at least 60
  /// seconds and cannot exceed the project maximum session length.
  ///
  /// A user is limited to 10 active sessions at a time by default. [Learn more
  /// about session
  /// limits](https://appwrite.io/docs/authentication-security#limits).
  Future<models.Session> createEmailPasswordSession({
    required String email,
    required String password,
    int? duration,
  }) async {
    final String apiPath = '/account/sessions/email';

    final Map<String, dynamic> apiParams = {
      'email': email,
      'password': password,
      if (duration != null) 'duration': duration,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Session.fromMap(res.data);
  }

  /// Allow the user to login to their account using an OpenID Connect ID token
  /// obtained natively from the OAuth2 provider, for example via Google
  /// Credential Manager on Android or Sign in with Apple on iOS. No browser or
  /// redirect is involved: the ID token is verified against the provider's
  /// published signing keys and a session is created in a single request.
  ///
  /// Native sign-in is switched on per provider with its nativeEnabled setting.
  /// It is independent of the browser-based flow's enabled setting, which has no
  /// effect on this endpoint. The token's audience must match the provider's
  /// configured client ID or one of its native client IDs; tokens issued for any
  /// other client ID are rejected. For Sign in with Apple, register your app's
  /// bundle ID as a native client ID. For Google, the web client ID used by
  /// Credential Manager is usually the configured client ID; add your Android
  /// and iOS client IDs as native client IDs if your app requests tokens for
  /// them.
  ///
  /// Pass the raw nonce used when requesting the ID token so it can be validated
  /// against the token's nonce claim. When signing in with Apple, the nonce is
  /// required: hash it with SHA-256 before passing it to the Apple SDK, and send
  /// the raw value here - Apple tokens requested without a nonce are rejected.
  /// For Google the nonce is optional: it is validated whenever the token
  /// carries one, and ignored when the provider issued the token without one.
  /// Apple only returns the user's name on the first authorization, and never
  /// inside the ID token - capture it on the client and pass it via the name
  /// parameter.
  ///
  /// If there is already an active session, the new session will be attached to
  /// the logged-in account. If there are no active sessions, the server will
  /// attempt to look for a user with the same email address as the verified
  /// email received from the provider and attach the new session to the existing
  /// user. If no matching user is found - the server will create a new user.
  ///
  /// This flow does not return provider refresh tokens. You may pass an access
  /// token the provider handed your client, along with its lifetime, to store it
  /// on the session - but Appwrite cannot renew it once it expires. If your app
  /// needs long-lived access to provider APIs, use the browser-based OAuth2 flow
  /// instead.
  ///
  /// A user is limited to 10 active sessions at a time by default. [Learn more
  /// about session
  /// limits](https://appwrite.io/docs/authentication-security#limits).
  Future<models.Session> createIdTokenSession({
    required enums.IdTokenProvider provider,
    required String idToken,
    String? nonce,
    String? accessToken,
    int? accessTokenExpiry,
    String? name,
  }) async {
    final String apiPath = '/account/sessions/id-token';

    final Map<String, dynamic> apiParams = {
      'provider': provider.value,
      'idToken': idToken,
      if (nonce != null) 'nonce': nonce,
      if (accessToken != null) 'accessToken': accessToken,
      if (accessTokenExpiry != null) 'accessTokenExpiry': accessTokenExpiry,
      if (name != null) 'name': name,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Session.fromMap(res.data);
  }

  /// Allow the user to login into their account by providing the username and
  /// password they use in the project's LDAP directory. The directory verifies
  /// the password; on the first sign-in an account is created from the directory
  /// entry, and on later sign-ins the name, email and phone follow the
  /// directory. This endpoint requires LDAP to be configured and enabled for the
  /// project. A user is limited to 10 active sessions at a time by default.
  /// [Learn more about session
  /// limits](https://appwrite.io/docs/authentication-security#limits).
  Future<models.Session> createLDAPSession({
    required String username,
    required String password,
    int? duration,
  }) async {
    final String apiPath = '/account/sessions/ldap';

    final Map<String, dynamic> apiParams = {
      'username': username,
      'password': password,
      if (duration != null) 'duration': duration,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Session.fromMap(res.data);
  }

  /// Use this endpoint to create a session from token. Provide the **userId**
  /// and **secret** parameters from the successful response of authentication
  /// flows initiated by token creation. For example, magic URL and phone login.
  /// The **userId** can be the account's ID, or the `$id` of the token a token
  /// creation method returned. A secret only works with its own token, or with
  /// the account's ID.
  @Deprecated(
    'This API has been deprecated since 1.6.0. Please use `Account.createSession` instead.',
  )
  Future<models.Session> updateMagicURLSession({
    required String userId,
    required String secret,
  }) async {
    final String apiPath = '/account/sessions/magic-url';

    final Map<String, dynamic> apiParams = {
      'userId': userId,
      'secret': secret,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Session.fromMap(res.data);
  }

  /// Allow the user to login to their account using the OAuth2 provider of their
  /// choice. Each OAuth2 provider should be enabled from the Appwrite console
  /// first. Use the success and failure arguments to provide a redirect URL's
  /// back to your app when login is completed.
  ///
  /// If there is already an active session, the new session will be attached to
  /// the logged-in account. If there are no active sessions, the server will
  /// attempt to look for a user with the same email address as the email
  /// received from the OAuth2 provider and attach the new session to the
  /// existing user. If no matching user is found - the server will create a new
  /// user.
  ///
  /// A user is limited to 10 active sessions at a time by default. [Learn more
  /// about session
  /// limits](https://appwrite.io/docs/authentication-security#limits).
  Future createOAuth2Session({
    required enums.OAuthProvider provider,
    String? success,
    String? failure,
    List<String>? scopes,
    String? state,
  }) async {
    final String apiPath = '/account/sessions/oauth2/{provider}'.replaceAll(
      '{provider}',
      _encodePath(provider.value),
    );

    final Map<String, dynamic> params = {
      if (success != null) 'success': success,
      if (failure != null) 'failure': failure,
      if (scopes != null) 'scopes': scopes,
      if (state != null) 'state': state,
      'project': client.config['project'],
    };
    if ((client.config['environment'] ?? '').isNotEmpty) {
      params['environment'] = client.config['environment'];
    }

    final List query = [];

    params.forEach((key, value) {
      if (value is List) {
        for (var item in value) {
          query.add(
            '${Uri.encodeComponent('$key[]')}=${Uri.encodeComponent(item)}',
          );
        }
      } else if (value != null) {
        query.add('${Uri.encodeComponent(key)}=${Uri.encodeComponent(value)}');
      }
    });

    final Uri endpoint = Uri.parse(client.endPoint);
    final Uri url = Uri(
      scheme: endpoint.scheme,
      host: endpoint.host,
      port: endpoint.port,
      path: endpoint.path + apiPath,
      query: query.join('&'),
    );

    return client.webAuth(url, callbackUrlScheme: success);
  }

  /// Use this endpoint to create a session from token. Provide the **userId**
  /// and **secret** parameters from the successful response of authentication
  /// flows initiated by token creation. For example, magic URL and phone login.
  /// The **userId** can be the account's ID, or the `$id` of the token a token
  /// creation method returned. A secret only works with its own token, or with
  /// the account's ID.
  @Deprecated(
    'This API has been deprecated since 1.6.0. Please use `Account.createSession` instead.',
  )
  Future<models.Session> updatePhoneSession({
    required String userId,
    required String secret,
  }) async {
    final String apiPath = '/account/sessions/phone';

    final Map<String, dynamic> apiParams = {
      'userId': userId,
      'secret': secret,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Session.fromMap(res.data);
  }

  /// Sign in through one of a team's identity providers, as listed by
  /// `listSSOProviders` for the user's email. The user is redirected to the
  /// identity provider and back to the success or failure URL, as with an OAuth2
  /// session, and joins the team with the identity provider's roles. In the
  /// Console the team is an organization.
  Future createSSOSession({
    required String providerId,
    String? success,
    String? failure,
    String? state,
  }) async {
    final String apiPath = '/account/sessions/sso';

    final Map<String, dynamic> params = {
      'providerId': providerId,
      if (success != null) 'success': success,
      if (failure != null) 'failure': failure,
      if (state != null) 'state': state,
      'project': client.config['project'],
    };
    if ((client.config['environment'] ?? '').isNotEmpty) {
      params['environment'] = client.config['environment'];
    }

    final List query = [];

    params.forEach((key, value) {
      if (value is List) {
        for (var item in value) {
          query.add(
            '${Uri.encodeComponent('$key[]')}=${Uri.encodeComponent(item)}',
          );
        }
      } else if (value != null) {
        query.add('${Uri.encodeComponent(key)}=${Uri.encodeComponent(value)}');
      }
    });

    final Uri endpoint = Uri.parse(client.endPoint);
    final Uri url = Uri(
      scheme: endpoint.scheme,
      host: endpoint.host,
      port: endpoint.port,
      path: endpoint.path + apiPath,
      query: query.join('&'),
    );

    return client.webAuth(url, callbackUrlScheme: success);
  }

  /// Use this endpoint to create a session from token. Provide the **tokenId**
  /// and **secret** parameters from authentication flows initiated by token
  /// creation: the token's `$id` from email and phone token creation, or the
  /// `tokenId` and `secret` query parameters a magic URL or OAuth2 token
  /// redirect adds. A secret only works with its own token. **tokenId** replaces
  /// the earlier **userId** parameter, which the API still accepts in its place.
  Future<models.Session> createSession({
    required String tokenId,
    required String secret,
  }) async {
    final String apiPath = '/account/sessions/token';

    final Map<String, dynamic> apiParams = {
      'tokenId': tokenId,
      'secret': secret,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Session.fromMap(res.data);
  }

  /// Use this endpoint to get a logged in user's session using a Session ID.
  /// Inputting 'current' will return the current session being used.
  Future<models.Session> getSession({
    required String sessionId,
  }) async {
    if (sessionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sessionId"',
      );
    }

    final String apiPath = '/account/sessions/{sessionId}'.replaceAll(
      '{sessionId}',
      _encodePath(sessionId),
    );

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Session.fromMap(res.data);
  }

  /// Use this endpoint to extend a session's length. Extending a session is
  /// useful when session expiry is short. If the session was created using an
  /// OAuth provider, this endpoint refreshes the access token from the provider.
  Future<models.Session> updateSession({
    required String sessionId,
  }) async {
    if (sessionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sessionId"',
      );
    }

    final String apiPath = '/account/sessions/{sessionId}'.replaceAll(
      '{sessionId}',
      _encodePath(sessionId),
    );

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Session.fromMap(res.data);
  }

  /// Logout the user. Use 'current' as the session ID to logout on this device,
  /// use a session ID to logout on another device. If you're looking to logout
  /// the user on all devices, use [Delete
  /// Sessions](https://appwrite.io/docs/references/cloud/client-web/account#deleteSessions)
  /// instead.
  Future deleteSession({
    required String sessionId,
  }) async {
    if (sessionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sessionId"',
      );
    }

    final String apiPath = '/account/sessions/{sessionId}'.replaceAll(
      '{sessionId}',
      _encodePath(sessionId),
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

  /// Block the currently logged in user account. Behind the scene, the user
  /// record is not deleted but permanently blocked from any access. To
  /// completely delete a user, use the Users API instead.
  Future<models.User> updateStatus() async {
    final String apiPath = '/account/status';

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.User.fromMap(res.data);
  }

  /// Use this endpoint to register a device for push notifications. Provide a
  /// target ID (custom or generated using ID.unique()), a device identifier
  /// (usually a device token), and optionally specify which provider should send
  /// notifications to this target. The target is automatically linked to the
  /// current session and includes device information like brand and model. A
  /// session holds one push target per provider, so if one already exists this
  /// endpoint updates and returns that target instead of creating a second one,
  /// and a device that rotates its token is never notified twice.
  Future<models.Target> createPushTarget({
    required String targetId,
    required String identifier,
    String? providerId,
    String? bundleId,
    String? environment,
  }) async {
    final String apiPath = '/account/targets/push';

    final Map<String, dynamic> apiParams = {
      'targetId': targetId,
      'identifier': identifier,
      if (providerId != null) 'providerId': providerId,
      if (bundleId != null) 'bundleId': bundleId,
      if (environment != null) 'environment': environment,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Target.fromMap(res.data);
  }

  /// Update the currently logged in user's push notification target. You can
  /// modify the target's identifier (device token) and provider ID (token,
  /// email, phone etc.). The target must exist and belong to the current user.
  /// If you change the provider ID, notifications will be sent through the new
  /// messaging provider instead.
  Future<models.Target> updatePushTarget({
    required String targetId,
    required String identifier,
    String? bundleId,
    String? environment,
  }) async {
    if (targetId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "targetId"',
      );
    }

    final String apiPath = '/account/targets/{targetId}/push'.replaceAll(
      '{targetId}',
      _encodePath(targetId),
    );

    final Map<String, dynamic> apiParams = {
      'identifier': identifier,
      if (bundleId != null) 'bundleId': bundleId,
      if (environment != null) 'environment': environment,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Target.fromMap(res.data);
  }

  /// Delete a push notification target for the currently logged in user. After
  /// deletion, the device will no longer receive push notifications. The target
  /// must exist and belong to the current user.
  Future deletePushTarget({
    required String targetId,
  }) async {
    if (targetId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "targetId"',
      );
    }

    final String apiPath = '/account/targets/{targetId}/push'.replaceAll(
      '{targetId}',
      _encodePath(targetId),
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

  /// Sends the user an email with a secret key for creating a session. If the
  /// email address has never been used, a **new account is created** using the
  /// provided `userId`. Otherwise, the existing account keeps its own ID, and
  /// the response doesn't reveal whether the address has an account. Then, the
  /// user will receive an email with the one-time password. Pass the returned
  /// token's `$id` as **tokenId**, with the secret, in a request to the [POST
  /// /v1/account/sessions/token](https://appwrite.io/docs/references/cloud/client-web/account#createSession)
  /// endpoint to complete the login process. The secret sent to the user's email
  /// is valid for 15 minutes.
  ///
  /// A user is limited to 10 active sessions at a time by default. [Learn more
  /// about session
  /// limits](https://appwrite.io/docs/authentication-security#limits).
  Future<models.Token> createEmailToken({
    required String userId,
    required String email,
    bool? phrase,
  }) async {
    final String apiPath = '/account/tokens/email';

    final Map<String, dynamic> apiParams = {
      'userId': userId,
      'email': email,
      if (phrase != null) 'phrase': phrase,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Token.fromMap(res.data);
  }

  /// Sends the user an email with a secret key for creating a session. If the
  /// email address has never been used, a new user is created with the provided
  /// `userId`. Otherwise, the existing account keeps its own ID, and the
  /// response doesn't reveal whether the address has an account. When the user
  /// clicks the link in the email, the user is redirected back to the URL you
  /// provided with the `tokenId` and `secret` values attached to the URL query
  /// string. Pass them as **tokenId** and **secret** to submit a request to the
  /// [POST
  /// /v1/account/sessions/token](https://appwrite.io/docs/references/cloud/client-web/account#createSession)
  /// endpoint to complete the login process. The link sent to the user's email
  /// address is valid for 1 hour.
  ///
  /// A user is limited to 10 active sessions at a time by default. [Learn more
  /// about session
  /// limits](https://appwrite.io/docs/authentication-security#limits).
  Future<models.Token> createMagicURLToken({
    required String userId,
    required String email,
    String? url,
    bool? phrase,
  }) async {
    final String apiPath = '/account/tokens/magic-url';

    final Map<String, dynamic> apiParams = {
      'userId': userId,
      'email': email,
      if (url != null) 'url': url,
      if (phrase != null) 'phrase': phrase,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Token.fromMap(res.data);
  }

  /// Allow the user to login to their account using the OAuth2 provider of their
  /// choice. Each OAuth2 provider should be enabled from the Appwrite console
  /// first. Use the success and failure arguments to provide a redirect URL's
  /// back to your app when login is completed.
  ///
  /// If authentication succeeds, the `tokenId` and `secret` of a token will be
  /// appended to the success URL as query parameters. Pass them as **tokenId**
  /// and **secret** to the [Create
  /// session](https://appwrite.io/docs/references/cloud/client-web/account#createSession)
  /// endpoint to create a new session.
  ///
  /// If there is already an active session, the OAuth2 identity is attached to
  /// the logged-in account and that session stays active until the token is
  /// exchanged for a new one.
  ///
  /// A user is limited to 10 active sessions at a time by default. [Learn more
  /// about session
  /// limits](https://appwrite.io/docs/authentication-security#limits).
  Future createOAuth2Token({
    required enums.OAuthProvider provider,
    String? success,
    String? failure,
    List<String>? scopes,
    String? state,
  }) async {
    final String apiPath = '/account/tokens/oauth2/{provider}'.replaceAll(
      '{provider}',
      _encodePath(provider.value),
    );

    final Map<String, dynamic> params = {
      if (success != null) 'success': success,
      if (failure != null) 'failure': failure,
      if (scopes != null) 'scopes': scopes,
      if (state != null) 'state': state,
      'project': client.config['project'],
    };
    if ((client.config['environment'] ?? '').isNotEmpty) {
      params['environment'] = client.config['environment'];
    }

    final List query = [];

    params.forEach((key, value) {
      if (value is List) {
        for (var item in value) {
          query.add(
            '${Uri.encodeComponent('$key[]')}=${Uri.encodeComponent(item)}',
          );
        }
      } else if (value != null) {
        query.add('${Uri.encodeComponent(key)}=${Uri.encodeComponent(value)}');
      }
    });

    final Uri endpoint = Uri.parse(client.endPoint);
    final Uri url = Uri(
      scheme: endpoint.scheme,
      host: endpoint.host,
      port: endpoint.port,
      path: endpoint.path + apiPath,
      query: query.join('&'),
    );

    return client.webAuth(url, callbackUrlScheme: success);
  }

  /// Start signing in with a passkey. No email or user ID is needed: pass the
  /// returned `publicKey` options to `navigator.credentials.get()` and the user
  /// picks one of their passkeys. Then call [Update passkey
  /// token](/docs/references/cloud/client-web/account#updatePasskeyToken) with
  /// the credential to receive a token, and exchange it with [Create
  /// session](/docs/references/cloud/client-web/account#createSession). The
  /// challenge expires after 5 minutes.
  Future<models.PasskeyChallenge> createPasskeyToken() async {
    final String apiPath = '/account/tokens/passkey';

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.PasskeyChallenge.fromMap(res.data);
  }

  /// Complete a passkey sign-in started with [Create passkey
  /// token](/docs/references/cloud/client-web/account#createPasskeyToken). Pass
  /// the challenge ID and the JSON form of the credential returned by
  /// `navigator.credentials.get()`, for example `credential.toJSON()`. The
  /// returned token includes its secret and expires after 1 minute: exchange it
  /// for a session with [Create
  /// session](/docs/references/cloud/client-web/account#createSession). Passkeys
  /// require user verification, so the session also satisfies MFA. Each
  /// challenge can only be used once.
  Future<models.TokenSecret> updatePasskeyToken({
    required String challengeId,
    required Map credential,
  }) async {
    final String apiPath = '/account/tokens/passkey';

    final Map<String, dynamic> apiParams = {
      'challengeId': challengeId,
      'credential': credential,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.TokenSecret.fromMap(res.data);
  }

  /// Sends the user an SMS with a secret key for creating a session. If the
  /// phone number has never been used, a new user is created with the provided
  /// `userId`. Otherwise, the existing account keeps its own ID, and the
  /// response doesn't reveal whether the number has an account. Pass the
  /// returned token's `$id` as **tokenId**, with the secret, in a request to the
  /// [POST
  /// /v1/account/sessions/token](https://appwrite.io/docs/references/cloud/client-web/account#createSession)
  /// endpoint to complete the login process. The secret sent to the user's phone
  /// is valid for 15 minutes.
  ///
  /// A user is limited to 10 active sessions at a time by default. [Learn more
  /// about session
  /// limits](https://appwrite.io/docs/authentication-security#limits).
  Future<models.Token> createPhoneToken({
    required String userId,
    required String phone,
  }) async {
    final String apiPath = '/account/tokens/phone';

    final Map<String, dynamic> apiParams = {
      'userId': userId,
      'phone': phone,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Token.fromMap(res.data);
  }

  /// Sign in through one of a team's identity providers, as listed by
  /// `listSSOProviders` for the user's email, from an app that keeps the session
  /// itself, such as one rendered on a server. The user is redirected to the
  /// identity provider and back to the success URL with the `tokenId` and
  /// `secret` query parameters, which you pass to `createSession` to get the
  /// session, as with an OAuth2 token. The user joins the team with the identity
  /// provider's roles. In the Console the team is an organization.
  Future createSSOToken({
    required String providerId,
    String? success,
    String? failure,
    String? state,
  }) async {
    final String apiPath = '/account/tokens/sso';

    final Map<String, dynamic> params = {
      'providerId': providerId,
      if (success != null) 'success': success,
      if (failure != null) 'failure': failure,
      if (state != null) 'state': state,
      'project': client.config['project'],
    };
    if ((client.config['environment'] ?? '').isNotEmpty) {
      params['environment'] = client.config['environment'];
    }

    final List query = [];

    params.forEach((key, value) {
      if (value is List) {
        for (var item in value) {
          query.add(
            '${Uri.encodeComponent('$key[]')}=${Uri.encodeComponent(item)}',
          );
        }
      } else if (value != null) {
        query.add('${Uri.encodeComponent(key)}=${Uri.encodeComponent(value)}');
      }
    });

    final Uri endpoint = Uri.parse(client.endPoint);
    final Uri url = Uri(
      scheme: endpoint.scheme,
      host: endpoint.host,
      port: endpoint.port,
      path: endpoint.path + apiPath,
      query: query.join('&'),
    );

    return client.webAuth(url, callbackUrlScheme: success);
  }

  /// Use this endpoint to send a verification message to your user email address
  /// to confirm they are the valid owners of that address. Both the **userId**
  /// and **secret** arguments will be passed as query parameters to the URL you
  /// have provided to be attached to the verification email. The provided URL
  /// should redirect the user back to your app and allow you to complete the
  /// verification process by verifying both the **userId** and **secret**
  /// parameters. Learn more about how to [complete the verification
  /// process](https://appwrite.io/docs/references/cloud/client-web/account#updateVerification).
  /// The verification link sent to the user's email address is valid for 7 days.
  ///
  /// Please note that in order to avoid a [Redirect
  /// Attack](https://github.com/OWASP/CheatSheetSeries/blob/master/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.md),
  /// the only valid redirect URLs are the ones from domains you have set when
  /// adding your platforms in the console interface.
  Future<models.Token> createEmailVerification({
    required String url,
  }) async {
    final String apiPath = '/account/verifications/email';

    final Map<String, dynamic> apiParams = {
      'url': url,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Token.fromMap(res.data);
  }

  /// Use this endpoint to send a verification message to your user email address
  /// to confirm they are the valid owners of that address. Both the **userId**
  /// and **secret** arguments will be passed as query parameters to the URL you
  /// have provided to be attached to the verification email. The provided URL
  /// should redirect the user back to your app and allow you to complete the
  /// verification process by verifying both the **userId** and **secret**
  /// parameters. Learn more about how to [complete the verification
  /// process](https://appwrite.io/docs/references/cloud/client-web/account#updateVerification).
  /// The verification link sent to the user's email address is valid for 7 days.
  ///
  /// Please note that in order to avoid a [Redirect
  /// Attack](https://github.com/OWASP/CheatSheetSeries/blob/master/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.md),
  /// the only valid redirect URLs are the ones from domains you have set when
  /// adding your platforms in the console interface.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Account.createEmailVerification` instead.',
  )
  Future<models.Token> createVerification({
    required String url,
  }) async {
    final String apiPath = '/account/verifications/email';

    final Map<String, dynamic> apiParams = {
      'url': url,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Token.fromMap(res.data);
  }

  /// Use this endpoint to complete the user email verification process. Use both
  /// the **userId** and **secret** parameters that were attached to your app URL
  /// to verify the user email ownership. If confirmed this route will return a
  /// 200 status code.
  Future<models.Token> updateEmailVerification({
    required String userId,
    required String secret,
  }) async {
    final String apiPath = '/account/verifications/email';

    final Map<String, dynamic> apiParams = {
      'userId': userId,
      'secret': secret,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Token.fromMap(res.data);
  }

  /// Use this endpoint to complete the user email verification process. Use both
  /// the **userId** and **secret** parameters that were attached to your app URL
  /// to verify the user email ownership. If confirmed this route will return a
  /// 200 status code.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Account.updateEmailVerification` instead.',
  )
  Future<models.Token> updateVerification({
    required String userId,
    required String secret,
  }) async {
    final String apiPath = '/account/verifications/email';

    final Map<String, dynamic> apiParams = {
      'userId': userId,
      'secret': secret,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Token.fromMap(res.data);
  }

  /// Use this endpoint to send a 6-digit verification code to the currently
  /// logged in user's email address. Unlike
  /// [createEmailVerification](https://appwrite.io/docs/references/cloud/client-web/account#createEmailVerification),
  /// this method requires no redirect URL, which makes it suitable for mobile
  /// and desktop apps that cannot host a verification page. Learn more about how
  /// to [complete the verification
  /// process](https://appwrite.io/docs/references/cloud/client-web/account#updateEmailVerificationOTP).
  /// The code sent to the user's email address is valid for 15 minutes.
  ///
  /// Enable the **phrase** parameter to include a randomly generated security
  /// phrase in both the email and the response. Showing that phrase in your app
  /// lets the user confirm the email genuinely came from your request, which
  /// helps protect against phishing.
  Future<models.Token> createEmailVerificationOTP({
    bool? phrase,
  }) async {
    final String apiPath = '/account/verifications/email/otp';

    final Map<String, dynamic> apiParams = {
      if (phrase != null) 'phrase': phrase,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Token.fromMap(res.data);
  }

  /// Use this endpoint to complete the user email verification process using the
  /// 6-digit code that was emailed by
  /// [createEmailVerificationOTP](https://appwrite.io/docs/references/cloud/client-web/account#createEmailVerificationOTP).
  /// Pass the **userId** of the user being verified along with the **secret**
  /// code from the email. If confirmed, this route will return a 200 status code
  /// and the code is consumed.
  Future<models.Token> updateEmailVerificationOTP({
    required String userId,
    required String secret,
  }) async {
    final String apiPath = '/account/verifications/email/otp';

    final Map<String, dynamic> apiParams = {
      'userId': userId,
      'secret': secret,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Token.fromMap(res.data);
  }

  /// Use this endpoint to send a verification SMS to the currently logged in
  /// user. This endpoint is meant for use after updating a user's phone number
  /// using the
  /// [accountUpdatePhone](https://appwrite.io/docs/references/cloud/client-web/account#updatePhone)
  /// endpoint. Learn more about how to [complete the verification
  /// process](https://appwrite.io/docs/references/cloud/client-web/account#updatePhoneVerification).
  /// The verification code sent to the user's phone number is valid for 15
  /// minutes.
  Future<models.Token> createPhoneVerification() async {
    final String apiPath = '/account/verifications/phone';

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Token.fromMap(res.data);
  }

  /// Use this endpoint to complete the user phone verification process. Use the
  /// **userId** and **secret** that were sent to your user's phone number to
  /// verify the user email ownership. If confirmed this route will return a 200
  /// status code.
  Future<models.Token> updatePhoneVerification({
    required String userId,
    required String secret,
  }) async {
    final String apiPath = '/account/verifications/phone';

    final Map<String, dynamic> apiParams = {
      'userId': userId,
      'secret': secret,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Token.fromMap(res.data);
  }

  /// List the identity providers the user can sign in through, from their email:
  /// the enabled identity providers of the team that verified the email's
  /// domain. Pass the chosen identity provider's ID to `createSSOToken`, or to
  /// `createSSOSession` in an app that runs in the browser.
  Future<models.SsoSignInProviderList> listSSOProviders({
    required String email,
  }) async {
    final String apiPath = '/account/sessions/sso/providers';

    final Map<String, dynamic> apiParams = {
      'email': email,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.SsoSignInProviderList.fromMap(res.data);
  }
}
