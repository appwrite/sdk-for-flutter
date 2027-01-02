```dart
import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart' as models;

Client client = Client()
    .setEndpoint('https://<REGION>.cloud.appwrite.io/v1') // Your API Endpoint

Account account = Account(client);

models.SsoSignInProviderList result = await account.listSSOProviders(
    email: 'email@example.com',
);
```
