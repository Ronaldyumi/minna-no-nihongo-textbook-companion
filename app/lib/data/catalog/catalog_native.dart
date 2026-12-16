import 'dart:io';

import 'package:drift/native.dart';

import 'catalog_database.dart';

CatalogDatabase openNativeCatalog(File file) =>
    CatalogDatabase(NativeDatabase.createInBackground(file));
