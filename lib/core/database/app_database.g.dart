// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AssetsTable extends Assets with TableInfo<$AssetsTable, Asset> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AssetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdTsMeta =
      const VerificationMeta('createdTs');
  @override
  late final GeneratedColumn<int> createdTs = GeneratedColumn<int>(
      'created_ts', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedTsMeta =
      const VerificationMeta('updatedTs');
  @override
  late final GeneratedColumn<int> updatedTs = GeneratedColumn<int>(
      'updated_ts', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _displayNameMeta =
      const VerificationMeta('displayName');
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
      'display_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _anchorThumbPathMeta =
      const VerificationMeta('anchorThumbPath');
  @override
  late final GeneratedColumn<String> anchorThumbPath = GeneratedColumn<String>(
      'anchor_thumb_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _anchorHashMeta =
      const VerificationMeta('anchorHash');
  @override
  late final GeneratedColumn<String> anchorHash = GeneratedColumn<String>(
      'anchor_hash', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _archivedMeta =
      const VerificationMeta('archived');
  @override
  late final GeneratedColumn<bool> archived = GeneratedColumn<bool>(
      'archived', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("archived" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdTs,
        updatedTs,
        displayName,
        type,
        anchorThumbPath,
        anchorHash,
        archived
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'assets';
  @override
  VerificationContext validateIntegrity(Insertable<Asset> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_ts')) {
      context.handle(_createdTsMeta,
          createdTs.isAcceptableOrUnknown(data['created_ts']!, _createdTsMeta));
    } else if (isInserting) {
      context.missing(_createdTsMeta);
    }
    if (data.containsKey('updated_ts')) {
      context.handle(_updatedTsMeta,
          updatedTs.isAcceptableOrUnknown(data['updated_ts']!, _updatedTsMeta));
    } else if (isInserting) {
      context.missing(_updatedTsMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
          _displayNameMeta,
          displayName.isAcceptableOrUnknown(
              data['display_name']!, _displayNameMeta));
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('anchor_thumb_path')) {
      context.handle(
          _anchorThumbPathMeta,
          anchorThumbPath.isAcceptableOrUnknown(
              data['anchor_thumb_path']!, _anchorThumbPathMeta));
    } else if (isInserting) {
      context.missing(_anchorThumbPathMeta);
    }
    if (data.containsKey('anchor_hash')) {
      context.handle(
          _anchorHashMeta,
          anchorHash.isAcceptableOrUnknown(
              data['anchor_hash']!, _anchorHashMeta));
    } else if (isInserting) {
      context.missing(_anchorHashMeta);
    }
    if (data.containsKey('archived')) {
      context.handle(_archivedMeta,
          archived.isAcceptableOrUnknown(data['archived']!, _archivedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Asset map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Asset(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdTs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_ts'])!,
      updatedTs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_ts'])!,
      displayName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}display_name'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      anchorThumbPath: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}anchor_thumb_path'])!,
      anchorHash: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}anchor_hash'])!,
      archived: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}archived'])!,
    );
  }

  @override
  $AssetsTable createAlias(String alias) {
    return $AssetsTable(attachedDatabase, alias);
  }
}

class Asset extends DataClass implements Insertable<Asset> {
  final String id;
  final int createdTs;
  final int updatedTs;
  final String displayName;
  final String type;
  final String anchorThumbPath;
  final String anchorHash;
  final bool archived;
  const Asset(
      {required this.id,
      required this.createdTs,
      required this.updatedTs,
      required this.displayName,
      required this.type,
      required this.anchorThumbPath,
      required this.anchorHash,
      required this.archived});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_ts'] = Variable<int>(createdTs);
    map['updated_ts'] = Variable<int>(updatedTs);
    map['display_name'] = Variable<String>(displayName);
    map['type'] = Variable<String>(type);
    map['anchor_thumb_path'] = Variable<String>(anchorThumbPath);
    map['anchor_hash'] = Variable<String>(anchorHash);
    map['archived'] = Variable<bool>(archived);
    return map;
  }

  AssetsCompanion toCompanion(bool nullToAbsent) {
    return AssetsCompanion(
      id: Value(id),
      createdTs: Value(createdTs),
      updatedTs: Value(updatedTs),
      displayName: Value(displayName),
      type: Value(type),
      anchorThumbPath: Value(anchorThumbPath),
      anchorHash: Value(anchorHash),
      archived: Value(archived),
    );
  }

  factory Asset.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Asset(
      id: serializer.fromJson<String>(json['id']),
      createdTs: serializer.fromJson<int>(json['createdTs']),
      updatedTs: serializer.fromJson<int>(json['updatedTs']),
      displayName: serializer.fromJson<String>(json['displayName']),
      type: serializer.fromJson<String>(json['type']),
      anchorThumbPath: serializer.fromJson<String>(json['anchorThumbPath']),
      anchorHash: serializer.fromJson<String>(json['anchorHash']),
      archived: serializer.fromJson<bool>(json['archived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdTs': serializer.toJson<int>(createdTs),
      'updatedTs': serializer.toJson<int>(updatedTs),
      'displayName': serializer.toJson<String>(displayName),
      'type': serializer.toJson<String>(type),
      'anchorThumbPath': serializer.toJson<String>(anchorThumbPath),
      'anchorHash': serializer.toJson<String>(anchorHash),
      'archived': serializer.toJson<bool>(archived),
    };
  }

  Asset copyWith(
          {String? id,
          int? createdTs,
          int? updatedTs,
          String? displayName,
          String? type,
          String? anchorThumbPath,
          String? anchorHash,
          bool? archived}) =>
      Asset(
        id: id ?? this.id,
        createdTs: createdTs ?? this.createdTs,
        updatedTs: updatedTs ?? this.updatedTs,
        displayName: displayName ?? this.displayName,
        type: type ?? this.type,
        anchorThumbPath: anchorThumbPath ?? this.anchorThumbPath,
        anchorHash: anchorHash ?? this.anchorHash,
        archived: archived ?? this.archived,
      );
  Asset copyWithCompanion(AssetsCompanion data) {
    return Asset(
      id: data.id.present ? data.id.value : this.id,
      createdTs: data.createdTs.present ? data.createdTs.value : this.createdTs,
      updatedTs: data.updatedTs.present ? data.updatedTs.value : this.updatedTs,
      displayName:
          data.displayName.present ? data.displayName.value : this.displayName,
      type: data.type.present ? data.type.value : this.type,
      anchorThumbPath: data.anchorThumbPath.present
          ? data.anchorThumbPath.value
          : this.anchorThumbPath,
      anchorHash:
          data.anchorHash.present ? data.anchorHash.value : this.anchorHash,
      archived: data.archived.present ? data.archived.value : this.archived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Asset(')
          ..write('id: $id, ')
          ..write('createdTs: $createdTs, ')
          ..write('updatedTs: $updatedTs, ')
          ..write('displayName: $displayName, ')
          ..write('type: $type, ')
          ..write('anchorThumbPath: $anchorThumbPath, ')
          ..write('anchorHash: $anchorHash, ')
          ..write('archived: $archived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdTs, updatedTs, displayName, type,
      anchorThumbPath, anchorHash, archived);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Asset &&
          other.id == this.id &&
          other.createdTs == this.createdTs &&
          other.updatedTs == this.updatedTs &&
          other.displayName == this.displayName &&
          other.type == this.type &&
          other.anchorThumbPath == this.anchorThumbPath &&
          other.anchorHash == this.anchorHash &&
          other.archived == this.archived);
}

class AssetsCompanion extends UpdateCompanion<Asset> {
  final Value<String> id;
  final Value<int> createdTs;
  final Value<int> updatedTs;
  final Value<String> displayName;
  final Value<String> type;
  final Value<String> anchorThumbPath;
  final Value<String> anchorHash;
  final Value<bool> archived;
  final Value<int> rowid;
  const AssetsCompanion({
    this.id = const Value.absent(),
    this.createdTs = const Value.absent(),
    this.updatedTs = const Value.absent(),
    this.displayName = const Value.absent(),
    this.type = const Value.absent(),
    this.anchorThumbPath = const Value.absent(),
    this.anchorHash = const Value.absent(),
    this.archived = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AssetsCompanion.insert({
    required String id,
    required int createdTs,
    required int updatedTs,
    required String displayName,
    required String type,
    required String anchorThumbPath,
    required String anchorHash,
    this.archived = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        createdTs = Value(createdTs),
        updatedTs = Value(updatedTs),
        displayName = Value(displayName),
        type = Value(type),
        anchorThumbPath = Value(anchorThumbPath),
        anchorHash = Value(anchorHash);
  static Insertable<Asset> custom({
    Expression<String>? id,
    Expression<int>? createdTs,
    Expression<int>? updatedTs,
    Expression<String>? displayName,
    Expression<String>? type,
    Expression<String>? anchorThumbPath,
    Expression<String>? anchorHash,
    Expression<bool>? archived,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdTs != null) 'created_ts': createdTs,
      if (updatedTs != null) 'updated_ts': updatedTs,
      if (displayName != null) 'display_name': displayName,
      if (type != null) 'type': type,
      if (anchorThumbPath != null) 'anchor_thumb_path': anchorThumbPath,
      if (anchorHash != null) 'anchor_hash': anchorHash,
      if (archived != null) 'archived': archived,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AssetsCompanion copyWith(
      {Value<String>? id,
      Value<int>? createdTs,
      Value<int>? updatedTs,
      Value<String>? displayName,
      Value<String>? type,
      Value<String>? anchorThumbPath,
      Value<String>? anchorHash,
      Value<bool>? archived,
      Value<int>? rowid}) {
    return AssetsCompanion(
      id: id ?? this.id,
      createdTs: createdTs ?? this.createdTs,
      updatedTs: updatedTs ?? this.updatedTs,
      displayName: displayName ?? this.displayName,
      type: type ?? this.type,
      anchorThumbPath: anchorThumbPath ?? this.anchorThumbPath,
      anchorHash: anchorHash ?? this.anchorHash,
      archived: archived ?? this.archived,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdTs.present) {
      map['created_ts'] = Variable<int>(createdTs.value);
    }
    if (updatedTs.present) {
      map['updated_ts'] = Variable<int>(updatedTs.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (anchorThumbPath.present) {
      map['anchor_thumb_path'] = Variable<String>(anchorThumbPath.value);
    }
    if (anchorHash.present) {
      map['anchor_hash'] = Variable<String>(anchorHash.value);
    }
    if (archived.present) {
      map['archived'] = Variable<bool>(archived.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AssetsCompanion(')
          ..write('id: $id, ')
          ..write('createdTs: $createdTs, ')
          ..write('updatedTs: $updatedTs, ')
          ..write('displayName: $displayName, ')
          ..write('type: $type, ')
          ..write('anchorThumbPath: $anchorThumbPath, ')
          ..write('anchorHash: $anchorHash, ')
          ..write('archived: $archived, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EventsTable extends Events with TableInfo<$EventsTable, Event> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdTsMeta =
      const VerificationMeta('createdTs');
  @override
  late final GeneratedColumn<int> createdTs = GeneratedColumn<int>(
      'created_ts', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _timezoneMeta =
      const VerificationMeta('timezone');
  @override
  late final GeneratedColumn<String> timezone = GeneratedColumn<String>(
      'timezone', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _locationLatMeta =
      const VerificationMeta('locationLat');
  @override
  late final GeneratedColumn<double> locationLat = GeneratedColumn<double>(
      'location_lat', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _locationLngMeta =
      const VerificationMeta('locationLng');
  @override
  late final GeneratedColumn<double> locationLng = GeneratedColumn<double>(
      'location_lng', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _locationAccMeta =
      const VerificationMeta('locationAcc');
  @override
  late final GeneratedColumn<double> locationAcc = GeneratedColumn<double>(
      'location_acc', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _eventTypeMeta =
      const VerificationMeta('eventType');
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
      'event_type', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _inUnsortedMeta =
      const VerificationMeta('inUnsorted');
  @override
  late final GeneratedColumn<bool> inUnsorted = GeneratedColumn<bool>(
      'in_unsorted', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("in_unsorted" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdTs,
        timezone,
        locationLat,
        locationLng,
        locationAcc,
        eventType,
        inUnsorted
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'events';
  @override
  VerificationContext validateIntegrity(Insertable<Event> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_ts')) {
      context.handle(_createdTsMeta,
          createdTs.isAcceptableOrUnknown(data['created_ts']!, _createdTsMeta));
    } else if (isInserting) {
      context.missing(_createdTsMeta);
    }
    if (data.containsKey('timezone')) {
      context.handle(_timezoneMeta,
          timezone.isAcceptableOrUnknown(data['timezone']!, _timezoneMeta));
    } else if (isInserting) {
      context.missing(_timezoneMeta);
    }
    if (data.containsKey('location_lat')) {
      context.handle(
          _locationLatMeta,
          locationLat.isAcceptableOrUnknown(
              data['location_lat']!, _locationLatMeta));
    }
    if (data.containsKey('location_lng')) {
      context.handle(
          _locationLngMeta,
          locationLng.isAcceptableOrUnknown(
              data['location_lng']!, _locationLngMeta));
    }
    if (data.containsKey('location_acc')) {
      context.handle(
          _locationAccMeta,
          locationAcc.isAcceptableOrUnknown(
              data['location_acc']!, _locationAccMeta));
    }
    if (data.containsKey('event_type')) {
      context.handle(_eventTypeMeta,
          eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta));
    }
    if (data.containsKey('in_unsorted')) {
      context.handle(
          _inUnsortedMeta,
          inUnsorted.isAcceptableOrUnknown(
              data['in_unsorted']!, _inUnsortedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Event map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Event(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdTs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_ts'])!,
      timezone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}timezone'])!,
      locationLat: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}location_lat']),
      locationLng: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}location_lng']),
      locationAcc: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}location_acc']),
      eventType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}event_type']),
      inUnsorted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}in_unsorted'])!,
    );
  }

  @override
  $EventsTable createAlias(String alias) {
    return $EventsTable(attachedDatabase, alias);
  }
}

class Event extends DataClass implements Insertable<Event> {
  final String id;
  final int createdTs;
  final String timezone;
  final double? locationLat;
  final double? locationLng;
  final double? locationAcc;
  final String? eventType;
  final bool inUnsorted;
  const Event(
      {required this.id,
      required this.createdTs,
      required this.timezone,
      this.locationLat,
      this.locationLng,
      this.locationAcc,
      this.eventType,
      required this.inUnsorted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_ts'] = Variable<int>(createdTs);
    map['timezone'] = Variable<String>(timezone);
    if (!nullToAbsent || locationLat != null) {
      map['location_lat'] = Variable<double>(locationLat);
    }
    if (!nullToAbsent || locationLng != null) {
      map['location_lng'] = Variable<double>(locationLng);
    }
    if (!nullToAbsent || locationAcc != null) {
      map['location_acc'] = Variable<double>(locationAcc);
    }
    if (!nullToAbsent || eventType != null) {
      map['event_type'] = Variable<String>(eventType);
    }
    map['in_unsorted'] = Variable<bool>(inUnsorted);
    return map;
  }

  EventsCompanion toCompanion(bool nullToAbsent) {
    return EventsCompanion(
      id: Value(id),
      createdTs: Value(createdTs),
      timezone: Value(timezone),
      locationLat: locationLat == null && nullToAbsent
          ? const Value.absent()
          : Value(locationLat),
      locationLng: locationLng == null && nullToAbsent
          ? const Value.absent()
          : Value(locationLng),
      locationAcc: locationAcc == null && nullToAbsent
          ? const Value.absent()
          : Value(locationAcc),
      eventType: eventType == null && nullToAbsent
          ? const Value.absent()
          : Value(eventType),
      inUnsorted: Value(inUnsorted),
    );
  }

  factory Event.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Event(
      id: serializer.fromJson<String>(json['id']),
      createdTs: serializer.fromJson<int>(json['createdTs']),
      timezone: serializer.fromJson<String>(json['timezone']),
      locationLat: serializer.fromJson<double?>(json['locationLat']),
      locationLng: serializer.fromJson<double?>(json['locationLng']),
      locationAcc: serializer.fromJson<double?>(json['locationAcc']),
      eventType: serializer.fromJson<String?>(json['eventType']),
      inUnsorted: serializer.fromJson<bool>(json['inUnsorted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdTs': serializer.toJson<int>(createdTs),
      'timezone': serializer.toJson<String>(timezone),
      'locationLat': serializer.toJson<double?>(locationLat),
      'locationLng': serializer.toJson<double?>(locationLng),
      'locationAcc': serializer.toJson<double?>(locationAcc),
      'eventType': serializer.toJson<String?>(eventType),
      'inUnsorted': serializer.toJson<bool>(inUnsorted),
    };
  }

  Event copyWith(
          {String? id,
          int? createdTs,
          String? timezone,
          Value<double?> locationLat = const Value.absent(),
          Value<double?> locationLng = const Value.absent(),
          Value<double?> locationAcc = const Value.absent(),
          Value<String?> eventType = const Value.absent(),
          bool? inUnsorted}) =>
      Event(
        id: id ?? this.id,
        createdTs: createdTs ?? this.createdTs,
        timezone: timezone ?? this.timezone,
        locationLat: locationLat.present ? locationLat.value : this.locationLat,
        locationLng: locationLng.present ? locationLng.value : this.locationLng,
        locationAcc: locationAcc.present ? locationAcc.value : this.locationAcc,
        eventType: eventType.present ? eventType.value : this.eventType,
        inUnsorted: inUnsorted ?? this.inUnsorted,
      );
  Event copyWithCompanion(EventsCompanion data) {
    return Event(
      id: data.id.present ? data.id.value : this.id,
      createdTs: data.createdTs.present ? data.createdTs.value : this.createdTs,
      timezone: data.timezone.present ? data.timezone.value : this.timezone,
      locationLat:
          data.locationLat.present ? data.locationLat.value : this.locationLat,
      locationLng:
          data.locationLng.present ? data.locationLng.value : this.locationLng,
      locationAcc:
          data.locationAcc.present ? data.locationAcc.value : this.locationAcc,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      inUnsorted:
          data.inUnsorted.present ? data.inUnsorted.value : this.inUnsorted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Event(')
          ..write('id: $id, ')
          ..write('createdTs: $createdTs, ')
          ..write('timezone: $timezone, ')
          ..write('locationLat: $locationLat, ')
          ..write('locationLng: $locationLng, ')
          ..write('locationAcc: $locationAcc, ')
          ..write('eventType: $eventType, ')
          ..write('inUnsorted: $inUnsorted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdTs, timezone, locationLat,
      locationLng, locationAcc, eventType, inUnsorted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Event &&
          other.id == this.id &&
          other.createdTs == this.createdTs &&
          other.timezone == this.timezone &&
          other.locationLat == this.locationLat &&
          other.locationLng == this.locationLng &&
          other.locationAcc == this.locationAcc &&
          other.eventType == this.eventType &&
          other.inUnsorted == this.inUnsorted);
}

class EventsCompanion extends UpdateCompanion<Event> {
  final Value<String> id;
  final Value<int> createdTs;
  final Value<String> timezone;
  final Value<double?> locationLat;
  final Value<double?> locationLng;
  final Value<double?> locationAcc;
  final Value<String?> eventType;
  final Value<bool> inUnsorted;
  final Value<int> rowid;
  const EventsCompanion({
    this.id = const Value.absent(),
    this.createdTs = const Value.absent(),
    this.timezone = const Value.absent(),
    this.locationLat = const Value.absent(),
    this.locationLng = const Value.absent(),
    this.locationAcc = const Value.absent(),
    this.eventType = const Value.absent(),
    this.inUnsorted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EventsCompanion.insert({
    required String id,
    required int createdTs,
    required String timezone,
    this.locationLat = const Value.absent(),
    this.locationLng = const Value.absent(),
    this.locationAcc = const Value.absent(),
    this.eventType = const Value.absent(),
    this.inUnsorted = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        createdTs = Value(createdTs),
        timezone = Value(timezone);
  static Insertable<Event> custom({
    Expression<String>? id,
    Expression<int>? createdTs,
    Expression<String>? timezone,
    Expression<double>? locationLat,
    Expression<double>? locationLng,
    Expression<double>? locationAcc,
    Expression<String>? eventType,
    Expression<bool>? inUnsorted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdTs != null) 'created_ts': createdTs,
      if (timezone != null) 'timezone': timezone,
      if (locationLat != null) 'location_lat': locationLat,
      if (locationLng != null) 'location_lng': locationLng,
      if (locationAcc != null) 'location_acc': locationAcc,
      if (eventType != null) 'event_type': eventType,
      if (inUnsorted != null) 'in_unsorted': inUnsorted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EventsCompanion copyWith(
      {Value<String>? id,
      Value<int>? createdTs,
      Value<String>? timezone,
      Value<double?>? locationLat,
      Value<double?>? locationLng,
      Value<double?>? locationAcc,
      Value<String?>? eventType,
      Value<bool>? inUnsorted,
      Value<int>? rowid}) {
    return EventsCompanion(
      id: id ?? this.id,
      createdTs: createdTs ?? this.createdTs,
      timezone: timezone ?? this.timezone,
      locationLat: locationLat ?? this.locationLat,
      locationLng: locationLng ?? this.locationLng,
      locationAcc: locationAcc ?? this.locationAcc,
      eventType: eventType ?? this.eventType,
      inUnsorted: inUnsorted ?? this.inUnsorted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdTs.present) {
      map['created_ts'] = Variable<int>(createdTs.value);
    }
    if (timezone.present) {
      map['timezone'] = Variable<String>(timezone.value);
    }
    if (locationLat.present) {
      map['location_lat'] = Variable<double>(locationLat.value);
    }
    if (locationLng.present) {
      map['location_lng'] = Variable<double>(locationLng.value);
    }
    if (locationAcc.present) {
      map['location_acc'] = Variable<double>(locationAcc.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (inUnsorted.present) {
      map['in_unsorted'] = Variable<bool>(inUnsorted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EventsCompanion(')
          ..write('id: $id, ')
          ..write('createdTs: $createdTs, ')
          ..write('timezone: $timezone, ')
          ..write('locationLat: $locationLat, ')
          ..write('locationLng: $locationLng, ')
          ..write('locationAcc: $locationAcc, ')
          ..write('eventType: $eventType, ')
          ..write('inUnsorted: $inUnsorted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AttachmentsTable extends Attachments
    with TableInfo<$AttachmentsTable, Attachment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttachmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _eventIdMeta =
      const VerificationMeta('eventId');
  @override
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
      'event_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES events (id)'));
  static const VerificationMeta _createdTsMeta =
      const VerificationMeta('createdTs');
  @override
  late final GeneratedColumn<int> createdTs = GeneratedColumn<int>(
      'created_ts', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _mimeMeta = const VerificationMeta('mime');
  @override
  late final GeneratedColumn<String> mime = GeneratedColumn<String>(
      'mime', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _localPathMeta =
      const VerificationMeta('localPath');
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
      'local_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sha256Meta = const VerificationMeta('sha256');
  @override
  late final GeneratedColumn<String> sha256 = GeneratedColumn<String>(
      'sha256', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sizeBytesMeta =
      const VerificationMeta('sizeBytes');
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
      'size_bytes', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, eventId, createdTs, type, mime, localPath, sha256, sizeBytes];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attachments';
  @override
  VerificationContext validateIntegrity(Insertable<Attachment> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('event_id')) {
      context.handle(_eventIdMeta,
          eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta));
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('created_ts')) {
      context.handle(_createdTsMeta,
          createdTs.isAcceptableOrUnknown(data['created_ts']!, _createdTsMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('mime')) {
      context.handle(
          _mimeMeta, mime.isAcceptableOrUnknown(data['mime']!, _mimeMeta));
    } else if (isInserting) {
      context.missing(_mimeMeta);
    }
    if (data.containsKey('local_path')) {
      context.handle(_localPathMeta,
          localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta));
    } else if (isInserting) {
      context.missing(_localPathMeta);
    }
    if (data.containsKey('sha256')) {
      context.handle(_sha256Meta,
          sha256.isAcceptableOrUnknown(data['sha256']!, _sha256Meta));
    } else if (isInserting) {
      context.missing(_sha256Meta);
    }
    if (data.containsKey('size_bytes')) {
      context.handle(_sizeBytesMeta,
          sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta));
    } else if (isInserting) {
      context.missing(_sizeBytesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Attachment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Attachment(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      eventId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}event_id'])!,
      createdTs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_ts']),
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      mime: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mime'])!,
      localPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_path'])!,
      sha256: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sha256'])!,
      sizeBytes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}size_bytes'])!,
    );
  }

  @override
  $AttachmentsTable createAlias(String alias) {
    return $AttachmentsTable(attachedDatabase, alias);
  }
}

class Attachment extends DataClass implements Insertable<Attachment> {
  final String id;
  final String eventId;
  final int? createdTs;
  final String type;
  final String mime;
  final String localPath;
  final String sha256;
  final int sizeBytes;
  const Attachment(
      {required this.id,
      required this.eventId,
      this.createdTs,
      required this.type,
      required this.mime,
      required this.localPath,
      required this.sha256,
      required this.sizeBytes});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['event_id'] = Variable<String>(eventId);
    if (!nullToAbsent || createdTs != null) {
      map['created_ts'] = Variable<int>(createdTs);
    }
    map['type'] = Variable<String>(type);
    map['mime'] = Variable<String>(mime);
    map['local_path'] = Variable<String>(localPath);
    map['sha256'] = Variable<String>(sha256);
    map['size_bytes'] = Variable<int>(sizeBytes);
    return map;
  }

  AttachmentsCompanion toCompanion(bool nullToAbsent) {
    return AttachmentsCompanion(
      id: Value(id),
      eventId: Value(eventId),
      createdTs: createdTs == null && nullToAbsent
          ? const Value.absent()
          : Value(createdTs),
      type: Value(type),
      mime: Value(mime),
      localPath: Value(localPath),
      sha256: Value(sha256),
      sizeBytes: Value(sizeBytes),
    );
  }

  factory Attachment.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Attachment(
      id: serializer.fromJson<String>(json['id']),
      eventId: serializer.fromJson<String>(json['eventId']),
      createdTs: serializer.fromJson<int?>(json['createdTs']),
      type: serializer.fromJson<String>(json['type']),
      mime: serializer.fromJson<String>(json['mime']),
      localPath: serializer.fromJson<String>(json['localPath']),
      sha256: serializer.fromJson<String>(json['sha256']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'eventId': serializer.toJson<String>(eventId),
      'createdTs': serializer.toJson<int?>(createdTs),
      'type': serializer.toJson<String>(type),
      'mime': serializer.toJson<String>(mime),
      'localPath': serializer.toJson<String>(localPath),
      'sha256': serializer.toJson<String>(sha256),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
    };
  }

  Attachment copyWith(
          {String? id,
          String? eventId,
          Value<int?> createdTs = const Value.absent(),
          String? type,
          String? mime,
          String? localPath,
          String? sha256,
          int? sizeBytes}) =>
      Attachment(
        id: id ?? this.id,
        eventId: eventId ?? this.eventId,
        createdTs: createdTs.present ? createdTs.value : this.createdTs,
        type: type ?? this.type,
        mime: mime ?? this.mime,
        localPath: localPath ?? this.localPath,
        sha256: sha256 ?? this.sha256,
        sizeBytes: sizeBytes ?? this.sizeBytes,
      );
  Attachment copyWithCompanion(AttachmentsCompanion data) {
    return Attachment(
      id: data.id.present ? data.id.value : this.id,
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      createdTs: data.createdTs.present ? data.createdTs.value : this.createdTs,
      type: data.type.present ? data.type.value : this.type,
      mime: data.mime.present ? data.mime.value : this.mime,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      sha256: data.sha256.present ? data.sha256.value : this.sha256,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Attachment(')
          ..write('id: $id, ')
          ..write('eventId: $eventId, ')
          ..write('createdTs: $createdTs, ')
          ..write('type: $type, ')
          ..write('mime: $mime, ')
          ..write('localPath: $localPath, ')
          ..write('sha256: $sha256, ')
          ..write('sizeBytes: $sizeBytes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, eventId, createdTs, type, mime, localPath, sha256, sizeBytes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Attachment &&
          other.id == this.id &&
          other.eventId == this.eventId &&
          other.createdTs == this.createdTs &&
          other.type == this.type &&
          other.mime == this.mime &&
          other.localPath == this.localPath &&
          other.sha256 == this.sha256 &&
          other.sizeBytes == this.sizeBytes);
}

class AttachmentsCompanion extends UpdateCompanion<Attachment> {
  final Value<String> id;
  final Value<String> eventId;
  final Value<int?> createdTs;
  final Value<String> type;
  final Value<String> mime;
  final Value<String> localPath;
  final Value<String> sha256;
  final Value<int> sizeBytes;
  final Value<int> rowid;
  const AttachmentsCompanion({
    this.id = const Value.absent(),
    this.eventId = const Value.absent(),
    this.createdTs = const Value.absent(),
    this.type = const Value.absent(),
    this.mime = const Value.absent(),
    this.localPath = const Value.absent(),
    this.sha256 = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AttachmentsCompanion.insert({
    required String id,
    required String eventId,
    this.createdTs = const Value.absent(),
    required String type,
    required String mime,
    required String localPath,
    required String sha256,
    required int sizeBytes,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        eventId = Value(eventId),
        type = Value(type),
        mime = Value(mime),
        localPath = Value(localPath),
        sha256 = Value(sha256),
        sizeBytes = Value(sizeBytes);
  static Insertable<Attachment> custom({
    Expression<String>? id,
    Expression<String>? eventId,
    Expression<int>? createdTs,
    Expression<String>? type,
    Expression<String>? mime,
    Expression<String>? localPath,
    Expression<String>? sha256,
    Expression<int>? sizeBytes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (eventId != null) 'event_id': eventId,
      if (createdTs != null) 'created_ts': createdTs,
      if (type != null) 'type': type,
      if (mime != null) 'mime': mime,
      if (localPath != null) 'local_path': localPath,
      if (sha256 != null) 'sha256': sha256,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AttachmentsCompanion copyWith(
      {Value<String>? id,
      Value<String>? eventId,
      Value<int?>? createdTs,
      Value<String>? type,
      Value<String>? mime,
      Value<String>? localPath,
      Value<String>? sha256,
      Value<int>? sizeBytes,
      Value<int>? rowid}) {
    return AttachmentsCompanion(
      id: id ?? this.id,
      eventId: eventId ?? this.eventId,
      createdTs: createdTs ?? this.createdTs,
      type: type ?? this.type,
      mime: mime ?? this.mime,
      localPath: localPath ?? this.localPath,
      sha256: sha256 ?? this.sha256,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (createdTs.present) {
      map['created_ts'] = Variable<int>(createdTs.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (mime.present) {
      map['mime'] = Variable<String>(mime.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (sha256.present) {
      map['sha256'] = Variable<String>(sha256.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttachmentsCompanion(')
          ..write('id: $id, ')
          ..write('eventId: $eventId, ')
          ..write('createdTs: $createdTs, ')
          ..write('type: $type, ')
          ..write('mime: $mime, ')
          ..write('localPath: $localPath, ')
          ..write('sha256: $sha256, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AssetEventLinksTable extends AssetEventLinks
    with TableInfo<$AssetEventLinksTable, AssetEventLink> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AssetEventLinksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _assetIdMeta =
      const VerificationMeta('assetId');
  @override
  late final GeneratedColumn<String> assetId = GeneratedColumn<String>(
      'asset_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES assets (id)'));
  static const VerificationMeta _eventIdMeta =
      const VerificationMeta('eventId');
  @override
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
      'event_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES events (id)'));
  static const VerificationMeta _linkedTsMeta =
      const VerificationMeta('linkedTs');
  @override
  late final GeneratedColumn<int> linkedTs = GeneratedColumn<int>(
      'linked_ts', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [assetId, eventId, linkedTs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'asset_event_links';
  @override
  VerificationContext validateIntegrity(Insertable<AssetEventLink> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('asset_id')) {
      context.handle(_assetIdMeta,
          assetId.isAcceptableOrUnknown(data['asset_id']!, _assetIdMeta));
    } else if (isInserting) {
      context.missing(_assetIdMeta);
    }
    if (data.containsKey('event_id')) {
      context.handle(_eventIdMeta,
          eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta));
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('linked_ts')) {
      context.handle(_linkedTsMeta,
          linkedTs.isAcceptableOrUnknown(data['linked_ts']!, _linkedTsMeta));
    } else if (isInserting) {
      context.missing(_linkedTsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {assetId, eventId};
  @override
  AssetEventLink map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AssetEventLink(
      assetId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}asset_id'])!,
      eventId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}event_id'])!,
      linkedTs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}linked_ts'])!,
    );
  }

  @override
  $AssetEventLinksTable createAlias(String alias) {
    return $AssetEventLinksTable(attachedDatabase, alias);
  }
}

class AssetEventLink extends DataClass implements Insertable<AssetEventLink> {
  final String assetId;
  final String eventId;
  final int linkedTs;
  const AssetEventLink(
      {required this.assetId, required this.eventId, required this.linkedTs});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['asset_id'] = Variable<String>(assetId);
    map['event_id'] = Variable<String>(eventId);
    map['linked_ts'] = Variable<int>(linkedTs);
    return map;
  }

  AssetEventLinksCompanion toCompanion(bool nullToAbsent) {
    return AssetEventLinksCompanion(
      assetId: Value(assetId),
      eventId: Value(eventId),
      linkedTs: Value(linkedTs),
    );
  }

  factory AssetEventLink.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AssetEventLink(
      assetId: serializer.fromJson<String>(json['assetId']),
      eventId: serializer.fromJson<String>(json['eventId']),
      linkedTs: serializer.fromJson<int>(json['linkedTs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'assetId': serializer.toJson<String>(assetId),
      'eventId': serializer.toJson<String>(eventId),
      'linkedTs': serializer.toJson<int>(linkedTs),
    };
  }

  AssetEventLink copyWith({String? assetId, String? eventId, int? linkedTs}) =>
      AssetEventLink(
        assetId: assetId ?? this.assetId,
        eventId: eventId ?? this.eventId,
        linkedTs: linkedTs ?? this.linkedTs,
      );
  AssetEventLink copyWithCompanion(AssetEventLinksCompanion data) {
    return AssetEventLink(
      assetId: data.assetId.present ? data.assetId.value : this.assetId,
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      linkedTs: data.linkedTs.present ? data.linkedTs.value : this.linkedTs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AssetEventLink(')
          ..write('assetId: $assetId, ')
          ..write('eventId: $eventId, ')
          ..write('linkedTs: $linkedTs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(assetId, eventId, linkedTs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AssetEventLink &&
          other.assetId == this.assetId &&
          other.eventId == this.eventId &&
          other.linkedTs == this.linkedTs);
}

class AssetEventLinksCompanion extends UpdateCompanion<AssetEventLink> {
  final Value<String> assetId;
  final Value<String> eventId;
  final Value<int> linkedTs;
  final Value<int> rowid;
  const AssetEventLinksCompanion({
    this.assetId = const Value.absent(),
    this.eventId = const Value.absent(),
    this.linkedTs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AssetEventLinksCompanion.insert({
    required String assetId,
    required String eventId,
    required int linkedTs,
    this.rowid = const Value.absent(),
  })  : assetId = Value(assetId),
        eventId = Value(eventId),
        linkedTs = Value(linkedTs);
  static Insertable<AssetEventLink> custom({
    Expression<String>? assetId,
    Expression<String>? eventId,
    Expression<int>? linkedTs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (assetId != null) 'asset_id': assetId,
      if (eventId != null) 'event_id': eventId,
      if (linkedTs != null) 'linked_ts': linkedTs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AssetEventLinksCompanion copyWith(
      {Value<String>? assetId,
      Value<String>? eventId,
      Value<int>? linkedTs,
      Value<int>? rowid}) {
    return AssetEventLinksCompanion(
      assetId: assetId ?? this.assetId,
      eventId: eventId ?? this.eventId,
      linkedTs: linkedTs ?? this.linkedTs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (assetId.present) {
      map['asset_id'] = Variable<String>(assetId.value);
    }
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (linkedTs.present) {
      map['linked_ts'] = Variable<int>(linkedTs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AssetEventLinksCompanion(')
          ..write('assetId: $assetId, ')
          ..write('eventId: $eventId, ')
          ..write('linkedTs: $linkedTs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings with TableInfo<$SettingsTable, Setting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(Insertable<Setting> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
          _keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  Setting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Setting(
      key: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class Setting extends DataClass implements Insertable<Setting> {
  final String key;
  final String value;
  const Setting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(
      key: Value(key),
      value: Value(value),
    );
  }

  factory Setting.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Setting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  Setting copyWith({String? key, String? value}) => Setting(
        key: key ?? this.key,
        value: value ?? this.value,
      );
  Setting copyWithCompanion(SettingsCompanion data) {
    return Setting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Setting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Setting && other.key == this.key && other.value == this.value);
}

class SettingsCompanion extends UpdateCompanion<Setting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  })  : key = Value(key),
        value = Value(value);
  static Insertable<Setting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsCompanion copyWith(
      {Value<String>? key, Value<String>? value, Value<int>? rowid}) {
    return SettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AssetsTable assets = $AssetsTable(this);
  late final $EventsTable events = $EventsTable(this);
  late final $AttachmentsTable attachments = $AttachmentsTable(this);
  late final $AssetEventLinksTable assetEventLinks =
      $AssetEventLinksTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [assets, events, attachments, assetEventLinks, settings];
}

typedef $$AssetsTableCreateCompanionBuilder = AssetsCompanion Function({
  required String id,
  required int createdTs,
  required int updatedTs,
  required String displayName,
  required String type,
  required String anchorThumbPath,
  required String anchorHash,
  Value<bool> archived,
  Value<int> rowid,
});
typedef $$AssetsTableUpdateCompanionBuilder = AssetsCompanion Function({
  Value<String> id,
  Value<int> createdTs,
  Value<int> updatedTs,
  Value<String> displayName,
  Value<String> type,
  Value<String> anchorThumbPath,
  Value<String> anchorHash,
  Value<bool> archived,
  Value<int> rowid,
});

final class $$AssetsTableReferences
    extends BaseReferences<_$AppDatabase, $AssetsTable, Asset> {
  $$AssetsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AssetEventLinksTable, List<AssetEventLink>>
      _assetEventLinksRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.assetEventLinks,
              aliasName: $_aliasNameGenerator(
                  db.assets.id, db.assetEventLinks.assetId));

  $$AssetEventLinksTableProcessedTableManager get assetEventLinksRefs {
    final manager =
        $$AssetEventLinksTableTableManager($_db, $_db.assetEventLinks)
            .filter((f) => f.assetId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_assetEventLinksRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$AssetsTableFilterComposer
    extends Composer<_$AppDatabase, $AssetsTable> {
  $$AssetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdTs => $composableBuilder(
      column: $table.createdTs, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedTs => $composableBuilder(
      column: $table.updatedTs, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get anchorThumbPath => $composableBuilder(
      column: $table.anchorThumbPath,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get anchorHash => $composableBuilder(
      column: $table.anchorHash, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get archived => $composableBuilder(
      column: $table.archived, builder: (column) => ColumnFilters(column));

  Expression<bool> assetEventLinksRefs(
      Expression<bool> Function($$AssetEventLinksTableFilterComposer f) f) {
    final $$AssetEventLinksTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.assetEventLinks,
        getReferencedColumn: (t) => t.assetId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AssetEventLinksTableFilterComposer(
              $db: $db,
              $table: $db.assetEventLinks,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$AssetsTableOrderingComposer
    extends Composer<_$AppDatabase, $AssetsTable> {
  $$AssetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdTs => $composableBuilder(
      column: $table.createdTs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedTs => $composableBuilder(
      column: $table.updatedTs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get anchorThumbPath => $composableBuilder(
      column: $table.anchorThumbPath,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get anchorHash => $composableBuilder(
      column: $table.anchorHash, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get archived => $composableBuilder(
      column: $table.archived, builder: (column) => ColumnOrderings(column));
}

class $$AssetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AssetsTable> {
  $$AssetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get createdTs =>
      $composableBuilder(column: $table.createdTs, builder: (column) => column);

  GeneratedColumn<int> get updatedTs =>
      $composableBuilder(column: $table.updatedTs, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get anchorThumbPath => $composableBuilder(
      column: $table.anchorThumbPath, builder: (column) => column);

  GeneratedColumn<String> get anchorHash => $composableBuilder(
      column: $table.anchorHash, builder: (column) => column);

  GeneratedColumn<bool> get archived =>
      $composableBuilder(column: $table.archived, builder: (column) => column);

  Expression<T> assetEventLinksRefs<T extends Object>(
      Expression<T> Function($$AssetEventLinksTableAnnotationComposer a) f) {
    final $$AssetEventLinksTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.assetEventLinks,
        getReferencedColumn: (t) => t.assetId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AssetEventLinksTableAnnotationComposer(
              $db: $db,
              $table: $db.assetEventLinks,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$AssetsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AssetsTable,
    Asset,
    $$AssetsTableFilterComposer,
    $$AssetsTableOrderingComposer,
    $$AssetsTableAnnotationComposer,
    $$AssetsTableCreateCompanionBuilder,
    $$AssetsTableUpdateCompanionBuilder,
    (Asset, $$AssetsTableReferences),
    Asset,
    PrefetchHooks Function({bool assetEventLinksRefs})> {
  $$AssetsTableTableManager(_$AppDatabase db, $AssetsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AssetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AssetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AssetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<int> createdTs = const Value.absent(),
            Value<int> updatedTs = const Value.absent(),
            Value<String> displayName = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<String> anchorThumbPath = const Value.absent(),
            Value<String> anchorHash = const Value.absent(),
            Value<bool> archived = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AssetsCompanion(
            id: id,
            createdTs: createdTs,
            updatedTs: updatedTs,
            displayName: displayName,
            type: type,
            anchorThumbPath: anchorThumbPath,
            anchorHash: anchorHash,
            archived: archived,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required int createdTs,
            required int updatedTs,
            required String displayName,
            required String type,
            required String anchorThumbPath,
            required String anchorHash,
            Value<bool> archived = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AssetsCompanion.insert(
            id: id,
            createdTs: createdTs,
            updatedTs: updatedTs,
            displayName: displayName,
            type: type,
            anchorThumbPath: anchorThumbPath,
            anchorHash: anchorHash,
            archived: archived,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$AssetsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({assetEventLinksRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (assetEventLinksRefs) db.assetEventLinks
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (assetEventLinksRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$AssetsTableReferences
                            ._assetEventLinksRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$AssetsTableReferences(db, table, p0)
                                .assetEventLinksRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.assetId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$AssetsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AssetsTable,
    Asset,
    $$AssetsTableFilterComposer,
    $$AssetsTableOrderingComposer,
    $$AssetsTableAnnotationComposer,
    $$AssetsTableCreateCompanionBuilder,
    $$AssetsTableUpdateCompanionBuilder,
    (Asset, $$AssetsTableReferences),
    Asset,
    PrefetchHooks Function({bool assetEventLinksRefs})>;
typedef $$EventsTableCreateCompanionBuilder = EventsCompanion Function({
  required String id,
  required int createdTs,
  required String timezone,
  Value<double?> locationLat,
  Value<double?> locationLng,
  Value<double?> locationAcc,
  Value<String?> eventType,
  Value<bool> inUnsorted,
  Value<int> rowid,
});
typedef $$EventsTableUpdateCompanionBuilder = EventsCompanion Function({
  Value<String> id,
  Value<int> createdTs,
  Value<String> timezone,
  Value<double?> locationLat,
  Value<double?> locationLng,
  Value<double?> locationAcc,
  Value<String?> eventType,
  Value<bool> inUnsorted,
  Value<int> rowid,
});

final class $$EventsTableReferences
    extends BaseReferences<_$AppDatabase, $EventsTable, Event> {
  $$EventsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AttachmentsTable, List<Attachment>>
      _attachmentsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.attachments,
              aliasName:
                  $_aliasNameGenerator(db.events.id, db.attachments.eventId));

  $$AttachmentsTableProcessedTableManager get attachmentsRefs {
    final manager = $$AttachmentsTableTableManager($_db, $_db.attachments)
        .filter((f) => f.eventId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_attachmentsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$AssetEventLinksTable, List<AssetEventLink>>
      _assetEventLinksRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.assetEventLinks,
              aliasName: $_aliasNameGenerator(
                  db.events.id, db.assetEventLinks.eventId));

  $$AssetEventLinksTableProcessedTableManager get assetEventLinksRefs {
    final manager =
        $$AssetEventLinksTableTableManager($_db, $_db.assetEventLinks)
            .filter((f) => f.eventId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_assetEventLinksRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$EventsTableFilterComposer
    extends Composer<_$AppDatabase, $EventsTable> {
  $$EventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdTs => $composableBuilder(
      column: $table.createdTs, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get timezone => $composableBuilder(
      column: $table.timezone, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get locationLat => $composableBuilder(
      column: $table.locationLat, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get locationLng => $composableBuilder(
      column: $table.locationLng, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get locationAcc => $composableBuilder(
      column: $table.locationAcc, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get eventType => $composableBuilder(
      column: $table.eventType, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get inUnsorted => $composableBuilder(
      column: $table.inUnsorted, builder: (column) => ColumnFilters(column));

  Expression<bool> attachmentsRefs(
      Expression<bool> Function($$AttachmentsTableFilterComposer f) f) {
    final $$AttachmentsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.attachments,
        getReferencedColumn: (t) => t.eventId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AttachmentsTableFilterComposer(
              $db: $db,
              $table: $db.attachments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> assetEventLinksRefs(
      Expression<bool> Function($$AssetEventLinksTableFilterComposer f) f) {
    final $$AssetEventLinksTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.assetEventLinks,
        getReferencedColumn: (t) => t.eventId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AssetEventLinksTableFilterComposer(
              $db: $db,
              $table: $db.assetEventLinks,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$EventsTableOrderingComposer
    extends Composer<_$AppDatabase, $EventsTable> {
  $$EventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdTs => $composableBuilder(
      column: $table.createdTs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get timezone => $composableBuilder(
      column: $table.timezone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get locationLat => $composableBuilder(
      column: $table.locationLat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get locationLng => $composableBuilder(
      column: $table.locationLng, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get locationAcc => $composableBuilder(
      column: $table.locationAcc, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get eventType => $composableBuilder(
      column: $table.eventType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get inUnsorted => $composableBuilder(
      column: $table.inUnsorted, builder: (column) => ColumnOrderings(column));
}

class $$EventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EventsTable> {
  $$EventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get createdTs =>
      $composableBuilder(column: $table.createdTs, builder: (column) => column);

  GeneratedColumn<String> get timezone =>
      $composableBuilder(column: $table.timezone, builder: (column) => column);

  GeneratedColumn<double> get locationLat => $composableBuilder(
      column: $table.locationLat, builder: (column) => column);

  GeneratedColumn<double> get locationLng => $composableBuilder(
      column: $table.locationLng, builder: (column) => column);

  GeneratedColumn<double> get locationAcc => $composableBuilder(
      column: $table.locationAcc, builder: (column) => column);

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<bool> get inUnsorted => $composableBuilder(
      column: $table.inUnsorted, builder: (column) => column);

  Expression<T> attachmentsRefs<T extends Object>(
      Expression<T> Function($$AttachmentsTableAnnotationComposer a) f) {
    final $$AttachmentsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.attachments,
        getReferencedColumn: (t) => t.eventId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AttachmentsTableAnnotationComposer(
              $db: $db,
              $table: $db.attachments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> assetEventLinksRefs<T extends Object>(
      Expression<T> Function($$AssetEventLinksTableAnnotationComposer a) f) {
    final $$AssetEventLinksTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.assetEventLinks,
        getReferencedColumn: (t) => t.eventId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AssetEventLinksTableAnnotationComposer(
              $db: $db,
              $table: $db.assetEventLinks,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$EventsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $EventsTable,
    Event,
    $$EventsTableFilterComposer,
    $$EventsTableOrderingComposer,
    $$EventsTableAnnotationComposer,
    $$EventsTableCreateCompanionBuilder,
    $$EventsTableUpdateCompanionBuilder,
    (Event, $$EventsTableReferences),
    Event,
    PrefetchHooks Function({bool attachmentsRefs, bool assetEventLinksRefs})> {
  $$EventsTableTableManager(_$AppDatabase db, $EventsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<int> createdTs = const Value.absent(),
            Value<String> timezone = const Value.absent(),
            Value<double?> locationLat = const Value.absent(),
            Value<double?> locationLng = const Value.absent(),
            Value<double?> locationAcc = const Value.absent(),
            Value<String?> eventType = const Value.absent(),
            Value<bool> inUnsorted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EventsCompanion(
            id: id,
            createdTs: createdTs,
            timezone: timezone,
            locationLat: locationLat,
            locationLng: locationLng,
            locationAcc: locationAcc,
            eventType: eventType,
            inUnsorted: inUnsorted,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required int createdTs,
            required String timezone,
            Value<double?> locationLat = const Value.absent(),
            Value<double?> locationLng = const Value.absent(),
            Value<double?> locationAcc = const Value.absent(),
            Value<String?> eventType = const Value.absent(),
            Value<bool> inUnsorted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EventsCompanion.insert(
            id: id,
            createdTs: createdTs,
            timezone: timezone,
            locationLat: locationLat,
            locationLng: locationLng,
            locationAcc: locationAcc,
            eventType: eventType,
            inUnsorted: inUnsorted,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$EventsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {attachmentsRefs = false, assetEventLinksRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (attachmentsRefs) db.attachments,
                if (assetEventLinksRefs) db.assetEventLinks
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (attachmentsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$EventsTableReferences._attachmentsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$EventsTableReferences(db, table, p0)
                                .attachmentsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.eventId == item.id),
                        typedResults: items),
                  if (assetEventLinksRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$EventsTableReferences
                            ._assetEventLinksRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$EventsTableReferences(db, table, p0)
                                .assetEventLinksRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.eventId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$EventsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $EventsTable,
    Event,
    $$EventsTableFilterComposer,
    $$EventsTableOrderingComposer,
    $$EventsTableAnnotationComposer,
    $$EventsTableCreateCompanionBuilder,
    $$EventsTableUpdateCompanionBuilder,
    (Event, $$EventsTableReferences),
    Event,
    PrefetchHooks Function({bool attachmentsRefs, bool assetEventLinksRefs})>;
typedef $$AttachmentsTableCreateCompanionBuilder = AttachmentsCompanion
    Function({
  required String id,
  required String eventId,
  Value<int?> createdTs,
  required String type,
  required String mime,
  required String localPath,
  required String sha256,
  required int sizeBytes,
  Value<int> rowid,
});
typedef $$AttachmentsTableUpdateCompanionBuilder = AttachmentsCompanion
    Function({
  Value<String> id,
  Value<String> eventId,
  Value<int?> createdTs,
  Value<String> type,
  Value<String> mime,
  Value<String> localPath,
  Value<String> sha256,
  Value<int> sizeBytes,
  Value<int> rowid,
});

final class $$AttachmentsTableReferences
    extends BaseReferences<_$AppDatabase, $AttachmentsTable, Attachment> {
  $$AttachmentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $EventsTable _eventIdTable(_$AppDatabase db) => db.events
      .createAlias($_aliasNameGenerator(db.attachments.eventId, db.events.id));

  $$EventsTableProcessedTableManager get eventId {
    final manager = $$EventsTableTableManager($_db, $_db.events)
        .filter((f) => f.id($_item.eventId));
    final item = $_typedResult.readTableOrNull(_eventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$AttachmentsTableFilterComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdTs => $composableBuilder(
      column: $table.createdTs, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mime => $composableBuilder(
      column: $table.mime, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get localPath => $composableBuilder(
      column: $table.localPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sha256 => $composableBuilder(
      column: $table.sha256, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sizeBytes => $composableBuilder(
      column: $table.sizeBytes, builder: (column) => ColumnFilters(column));

  $$EventsTableFilterComposer get eventId {
    final $$EventsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.eventId,
        referencedTable: $db.events,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EventsTableFilterComposer(
              $db: $db,
              $table: $db.events,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AttachmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdTs => $composableBuilder(
      column: $table.createdTs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mime => $composableBuilder(
      column: $table.mime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get localPath => $composableBuilder(
      column: $table.localPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sha256 => $composableBuilder(
      column: $table.sha256, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
      column: $table.sizeBytes, builder: (column) => ColumnOrderings(column));

  $$EventsTableOrderingComposer get eventId {
    final $$EventsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.eventId,
        referencedTable: $db.events,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EventsTableOrderingComposer(
              $db: $db,
              $table: $db.events,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AttachmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get createdTs =>
      $composableBuilder(column: $table.createdTs, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get mime =>
      $composableBuilder(column: $table.mime, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<String> get sha256 =>
      $composableBuilder(column: $table.sha256, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  $$EventsTableAnnotationComposer get eventId {
    final $$EventsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.eventId,
        referencedTable: $db.events,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EventsTableAnnotationComposer(
              $db: $db,
              $table: $db.events,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AttachmentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AttachmentsTable,
    Attachment,
    $$AttachmentsTableFilterComposer,
    $$AttachmentsTableOrderingComposer,
    $$AttachmentsTableAnnotationComposer,
    $$AttachmentsTableCreateCompanionBuilder,
    $$AttachmentsTableUpdateCompanionBuilder,
    (Attachment, $$AttachmentsTableReferences),
    Attachment,
    PrefetchHooks Function({bool eventId})> {
  $$AttachmentsTableTableManager(_$AppDatabase db, $AttachmentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttachmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttachmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttachmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> eventId = const Value.absent(),
            Value<int?> createdTs = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<String> mime = const Value.absent(),
            Value<String> localPath = const Value.absent(),
            Value<String> sha256 = const Value.absent(),
            Value<int> sizeBytes = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AttachmentsCompanion(
            id: id,
            eventId: eventId,
            createdTs: createdTs,
            type: type,
            mime: mime,
            localPath: localPath,
            sha256: sha256,
            sizeBytes: sizeBytes,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String eventId,
            Value<int?> createdTs = const Value.absent(),
            required String type,
            required String mime,
            required String localPath,
            required String sha256,
            required int sizeBytes,
            Value<int> rowid = const Value.absent(),
          }) =>
              AttachmentsCompanion.insert(
            id: id,
            eventId: eventId,
            createdTs: createdTs,
            type: type,
            mime: mime,
            localPath: localPath,
            sha256: sha256,
            sizeBytes: sizeBytes,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$AttachmentsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({eventId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (eventId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.eventId,
                    referencedTable:
                        $$AttachmentsTableReferences._eventIdTable(db),
                    referencedColumn:
                        $$AttachmentsTableReferences._eventIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$AttachmentsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AttachmentsTable,
    Attachment,
    $$AttachmentsTableFilterComposer,
    $$AttachmentsTableOrderingComposer,
    $$AttachmentsTableAnnotationComposer,
    $$AttachmentsTableCreateCompanionBuilder,
    $$AttachmentsTableUpdateCompanionBuilder,
    (Attachment, $$AttachmentsTableReferences),
    Attachment,
    PrefetchHooks Function({bool eventId})>;
typedef $$AssetEventLinksTableCreateCompanionBuilder = AssetEventLinksCompanion
    Function({
  required String assetId,
  required String eventId,
  required int linkedTs,
  Value<int> rowid,
});
typedef $$AssetEventLinksTableUpdateCompanionBuilder = AssetEventLinksCompanion
    Function({
  Value<String> assetId,
  Value<String> eventId,
  Value<int> linkedTs,
  Value<int> rowid,
});

final class $$AssetEventLinksTableReferences extends BaseReferences<
    _$AppDatabase, $AssetEventLinksTable, AssetEventLink> {
  $$AssetEventLinksTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $AssetsTable _assetIdTable(_$AppDatabase db) => db.assets.createAlias(
      $_aliasNameGenerator(db.assetEventLinks.assetId, db.assets.id));

  $$AssetsTableProcessedTableManager get assetId {
    final manager = $$AssetsTableTableManager($_db, $_db.assets)
        .filter((f) => f.id($_item.assetId));
    final item = $_typedResult.readTableOrNull(_assetIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $EventsTable _eventIdTable(_$AppDatabase db) => db.events.createAlias(
      $_aliasNameGenerator(db.assetEventLinks.eventId, db.events.id));

  $$EventsTableProcessedTableManager get eventId {
    final manager = $$EventsTableTableManager($_db, $_db.events)
        .filter((f) => f.id($_item.eventId));
    final item = $_typedResult.readTableOrNull(_eventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$AssetEventLinksTableFilterComposer
    extends Composer<_$AppDatabase, $AssetEventLinksTable> {
  $$AssetEventLinksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get linkedTs => $composableBuilder(
      column: $table.linkedTs, builder: (column) => ColumnFilters(column));

  $$AssetsTableFilterComposer get assetId {
    final $$AssetsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.assetId,
        referencedTable: $db.assets,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AssetsTableFilterComposer(
              $db: $db,
              $table: $db.assets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$EventsTableFilterComposer get eventId {
    final $$EventsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.eventId,
        referencedTable: $db.events,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EventsTableFilterComposer(
              $db: $db,
              $table: $db.events,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AssetEventLinksTableOrderingComposer
    extends Composer<_$AppDatabase, $AssetEventLinksTable> {
  $$AssetEventLinksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get linkedTs => $composableBuilder(
      column: $table.linkedTs, builder: (column) => ColumnOrderings(column));

  $$AssetsTableOrderingComposer get assetId {
    final $$AssetsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.assetId,
        referencedTable: $db.assets,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AssetsTableOrderingComposer(
              $db: $db,
              $table: $db.assets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$EventsTableOrderingComposer get eventId {
    final $$EventsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.eventId,
        referencedTable: $db.events,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EventsTableOrderingComposer(
              $db: $db,
              $table: $db.events,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AssetEventLinksTableAnnotationComposer
    extends Composer<_$AppDatabase, $AssetEventLinksTable> {
  $$AssetEventLinksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get linkedTs =>
      $composableBuilder(column: $table.linkedTs, builder: (column) => column);

  $$AssetsTableAnnotationComposer get assetId {
    final $$AssetsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.assetId,
        referencedTable: $db.assets,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AssetsTableAnnotationComposer(
              $db: $db,
              $table: $db.assets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$EventsTableAnnotationComposer get eventId {
    final $$EventsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.eventId,
        referencedTable: $db.events,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EventsTableAnnotationComposer(
              $db: $db,
              $table: $db.events,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AssetEventLinksTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AssetEventLinksTable,
    AssetEventLink,
    $$AssetEventLinksTableFilterComposer,
    $$AssetEventLinksTableOrderingComposer,
    $$AssetEventLinksTableAnnotationComposer,
    $$AssetEventLinksTableCreateCompanionBuilder,
    $$AssetEventLinksTableUpdateCompanionBuilder,
    (AssetEventLink, $$AssetEventLinksTableReferences),
    AssetEventLink,
    PrefetchHooks Function({bool assetId, bool eventId})> {
  $$AssetEventLinksTableTableManager(
      _$AppDatabase db, $AssetEventLinksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AssetEventLinksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AssetEventLinksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AssetEventLinksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> assetId = const Value.absent(),
            Value<String> eventId = const Value.absent(),
            Value<int> linkedTs = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AssetEventLinksCompanion(
            assetId: assetId,
            eventId: eventId,
            linkedTs: linkedTs,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String assetId,
            required String eventId,
            required int linkedTs,
            Value<int> rowid = const Value.absent(),
          }) =>
              AssetEventLinksCompanion.insert(
            assetId: assetId,
            eventId: eventId,
            linkedTs: linkedTs,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$AssetEventLinksTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({assetId = false, eventId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (assetId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.assetId,
                    referencedTable:
                        $$AssetEventLinksTableReferences._assetIdTable(db),
                    referencedColumn:
                        $$AssetEventLinksTableReferences._assetIdTable(db).id,
                  ) as T;
                }
                if (eventId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.eventId,
                    referencedTable:
                        $$AssetEventLinksTableReferences._eventIdTable(db),
                    referencedColumn:
                        $$AssetEventLinksTableReferences._eventIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$AssetEventLinksTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AssetEventLinksTable,
    AssetEventLink,
    $$AssetEventLinksTableFilterComposer,
    $$AssetEventLinksTableOrderingComposer,
    $$AssetEventLinksTableAnnotationComposer,
    $$AssetEventLinksTableCreateCompanionBuilder,
    $$AssetEventLinksTableUpdateCompanionBuilder,
    (AssetEventLink, $$AssetEventLinksTableReferences),
    AssetEventLink,
    PrefetchHooks Function({bool assetId, bool eventId})>;
typedef $$SettingsTableCreateCompanionBuilder = SettingsCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$SettingsTableUpdateCompanionBuilder = SettingsCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SettingsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SettingsTable,
    Setting,
    $$SettingsTableFilterComposer,
    $$SettingsTableOrderingComposer,
    $$SettingsTableAnnotationComposer,
    $$SettingsTableCreateCompanionBuilder,
    $$SettingsTableUpdateCompanionBuilder,
    (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
    Setting,
    PrefetchHooks Function()> {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SettingsCompanion(
            key: key,
            value: value,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) =>
              SettingsCompanion.insert(
            key: key,
            value: value,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SettingsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SettingsTable,
    Setting,
    $$SettingsTableFilterComposer,
    $$SettingsTableOrderingComposer,
    $$SettingsTableAnnotationComposer,
    $$SettingsTableCreateCompanionBuilder,
    $$SettingsTableUpdateCompanionBuilder,
    (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
    Setting,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AssetsTableTableManager get assets =>
      $$AssetsTableTableManager(_db, _db.assets);
  $$EventsTableTableManager get events =>
      $$EventsTableTableManager(_db, _db.events);
  $$AttachmentsTableTableManager get attachments =>
      $$AttachmentsTableTableManager(_db, _db.attachments);
  $$AssetEventLinksTableTableManager get assetEventLinks =>
      $$AssetEventLinksTableTableManager(_db, _db.assetEventLinks);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
}
