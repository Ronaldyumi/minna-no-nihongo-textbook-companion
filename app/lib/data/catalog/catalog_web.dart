import 'package:drift/wasm.dart';

import 'catalog_database.dart';

Future<WasmDatabaseResult> openPersistentCatalogConnection({
  required String databaseName,
  required Uri assetBase,
}) async {
  final result = await WasmDatabase.open(
    databaseName: databaseName,
    sqlite3Uri: assetBase.resolve('sqlite3.wasm'),
    driftWorkerUri: assetBase.resolve('drift_worker.js'),
  );
  switch (result.chosenImplementation) {
    case WasmStorageImplementation.opfsShared:
    case WasmStorageImplementation.opfsLocks:
    case WasmStorageImplementation.sharedIndexedDb:
      return result;
    case WasmStorageImplementation.unsafeIndexedDb:
    case WasmStorageImplementation.inMemory:
      await result.resolvedExecutor.close();
      throw UnsupportedError(
        'Safe browser storage unavailable: ${result.chosenImplementation.name}',
      );
  }
}

Future<({CatalogDatabase database, WasmStorageImplementation backend})>
openWebCatalog({required String databaseName, required Uri assetBase}) async {
  final result = await openPersistentCatalogConnection(
    databaseName: databaseName,
    assetBase: assetBase,
  );
  return (
    database: CatalogDatabase(result.resolvedExecutor),
    backend: result.chosenImplementation,
  );
}
