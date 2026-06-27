import 'package:drift/drift.dart';

class Assets extends Table {
  TextColumn get id => text()();
  IntColumn get createdTs => integer()();
  IntColumn get updatedTs => integer()();
  TextColumn get displayName => text()();
  TextColumn get type => text()();
  TextColumn get anchorThumbPath => text()();
  TextColumn get anchorHash => text()();
  BoolColumn get archived => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Events extends Table {
  TextColumn get id => text()();
  IntColumn get createdTs => integer()();
  TextColumn get timezone => text()();
  RealColumn get locationLat => real().nullable()();
  RealColumn get locationLng => real().nullable()();
  RealColumn get locationAcc => real().nullable()();
  TextColumn get eventType => text().nullable()();
  BoolColumn get inUnsorted =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Attachments extends Table {
  TextColumn get id => text()();
  TextColumn get eventId => text().references(Events, #id)();
  IntColumn get createdTs => integer().nullable()();
  TextColumn get type => text()();
  TextColumn get mime => text()();
  TextColumn get localPath => text()();
  TextColumn get sha256 => text()();
  IntColumn get sizeBytes => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class AssetEventLinks extends Table {
  TextColumn get assetId => text().references(Assets, #id)();
  TextColumn get eventId => text().references(Events, #id)();
  IntColumn get linkedTs => integer()();

  @override
  Set<Column<Object>> get primaryKey => {assetId, eventId};
}

class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}
