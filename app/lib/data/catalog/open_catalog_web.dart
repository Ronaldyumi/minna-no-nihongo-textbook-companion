import 'catalog_database.dart';
import 'catalog_identity.dart';
import 'catalog_web.dart';

Future<CatalogDatabase> openCatalog() async {
  final result = await openWebCatalog(
    databaseName: catalogDatabaseName,
    assetBase: Uri.base.resolve('./'),
  );
  return result.database;
}
