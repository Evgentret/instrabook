//appwrite_service.dart
import 'package:appwrite/appwrite.dart';

class AppwriteService {
  late Client client;
  late Databases databases;
  late Storage storage;

  AppwriteService() {
    client = Client()
        .setEndpoint('http://farm.24setup.ru/v1')
        .setProject('68e34347000a86e66358')
        .setSelfSigned(status: true);
    databases = Databases(client);
    storage = Storage(client);
  }

  // Add methods for database operations
  Future<dynamic> listDocuments({
    required String collectionId,
    List<String>? queries,
  }) async {
    return await databases.listDocuments(
      databaseId: 'ski',
      collectionId: collectionId,
      queries: queries,
    );
  }

  Future<dynamic> createDocument({
    required String collectionId,
    required String documentId,
    required Map<String, dynamic> data,
  }) async {
    return await databases.createDocument(
      databaseId: 'ski',
      collectionId: collectionId,
      documentId: documentId,
      data: data,
    );
  }
}