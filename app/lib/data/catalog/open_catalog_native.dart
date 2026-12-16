import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'catalog_database.dart';
import 'catalog_identity.dart';
import 'catalog_native.dart';

Future<CatalogDatabase> openCatalog() async {
  final support = await getApplicationSupportDirectory();
  final location = Directory.fromUri(support.uri.resolve('mnn-p0-catalog/'));
  await location.create(recursive: true);
  return openNativeCatalog(
    File.fromUri(location.uri.resolve('$catalogDatabaseName.sqlite')),
  );
}
