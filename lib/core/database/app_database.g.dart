// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $HikesTable extends Hikes with TableInfo<$HikesTable, Hike> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HikesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<int> date = GeneratedColumn<int>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parkingAvailableMeta = const VerificationMeta(
    'parkingAvailable',
  );
  @override
  late final GeneratedColumn<bool> parkingAvailable = GeneratedColumn<bool>(
    'parking_available',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("parking_available" IN (0, 1))',
    ),
  );
  static const VerificationMeta _lengthInKmMeta = const VerificationMeta(
    'lengthInKm',
  );
  @override
  late final GeneratedColumn<double> lengthInKm = GeneratedColumn<double>(
    'length_in_km',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _difficultyMeta = const VerificationMeta(
    'difficulty',
  );
  @override
  late final GeneratedColumn<String> difficulty = GeneratedColumn<String>(
    'difficulty',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estimatedDurationMeta = const VerificationMeta(
    'estimatedDuration',
  );
  @override
  late final GeneratedColumn<String> estimatedDuration =
      GeneratedColumn<String>(
        'estimated_duration',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _hikeTypeMeta = const VerificationMeta(
    'hikeType',
  );
  @override
  late final GeneratedColumn<String> hikeType = GeneratedColumn<String>(
    'hike_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    location,
    date,
    parkingAvailable,
    lengthInKm,
    difficulty,
    description,
    estimatedDuration,
    hikeType,
    imageUrl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hikes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Hike> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    } else if (isInserting) {
      context.missing(_locationMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('parking_available')) {
      context.handle(
        _parkingAvailableMeta,
        parkingAvailable.isAcceptableOrUnknown(
          data['parking_available']!,
          _parkingAvailableMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_parkingAvailableMeta);
    }
    if (data.containsKey('length_in_km')) {
      context.handle(
        _lengthInKmMeta,
        lengthInKm.isAcceptableOrUnknown(
          data['length_in_km']!,
          _lengthInKmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lengthInKmMeta);
    }
    if (data.containsKey('difficulty')) {
      context.handle(
        _difficultyMeta,
        difficulty.isAcceptableOrUnknown(data['difficulty']!, _difficultyMeta),
      );
    } else if (isInserting) {
      context.missing(_difficultyMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('estimated_duration')) {
      context.handle(
        _estimatedDurationMeta,
        estimatedDuration.isAcceptableOrUnknown(
          data['estimated_duration']!,
          _estimatedDurationMeta,
        ),
      );
    }
    if (data.containsKey('hike_type')) {
      context.handle(
        _hikeTypeMeta,
        hikeType.isAcceptableOrUnknown(data['hike_type']!, _hikeTypeMeta),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Hike map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Hike(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}date'],
      )!,
      parkingAvailable: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}parking_available'],
      )!,
      lengthInKm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}length_in_km'],
      )!,
      difficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}difficulty'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      estimatedDuration: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estimated_duration'],
      ),
      hikeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hike_type'],
      ),
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
    );
  }

  @override
  $HikesTable createAlias(String alias) {
    return $HikesTable(attachedDatabase, alias);
  }
}

class Hike extends DataClass implements Insertable<Hike> {
  final int id;
  final String name;
  final String location;
  final int date;
  final bool parkingAvailable;
  final double lengthInKm;
  final String difficulty;
  final String? description;
  final String? estimatedDuration;
  final String? hikeType;
  final String? imageUrl;
  const Hike({
    required this.id,
    required this.name,
    required this.location,
    required this.date,
    required this.parkingAvailable,
    required this.lengthInKm,
    required this.difficulty,
    this.description,
    this.estimatedDuration,
    this.hikeType,
    this.imageUrl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['location'] = Variable<String>(location);
    map['date'] = Variable<int>(date);
    map['parking_available'] = Variable<bool>(parkingAvailable);
    map['length_in_km'] = Variable<double>(lengthInKm);
    map['difficulty'] = Variable<String>(difficulty);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || estimatedDuration != null) {
      map['estimated_duration'] = Variable<String>(estimatedDuration);
    }
    if (!nullToAbsent || hikeType != null) {
      map['hike_type'] = Variable<String>(hikeType);
    }
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    return map;
  }

  HikesCompanion toCompanion(bool nullToAbsent) {
    return HikesCompanion(
      id: Value(id),
      name: Value(name),
      location: Value(location),
      date: Value(date),
      parkingAvailable: Value(parkingAvailable),
      lengthInKm: Value(lengthInKm),
      difficulty: Value(difficulty),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      estimatedDuration: estimatedDuration == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedDuration),
      hikeType: hikeType == null && nullToAbsent
          ? const Value.absent()
          : Value(hikeType),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
    );
  }

  factory Hike.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Hike(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      location: serializer.fromJson<String>(json['location']),
      date: serializer.fromJson<int>(json['date']),
      parkingAvailable: serializer.fromJson<bool>(json['parkingAvailable']),
      lengthInKm: serializer.fromJson<double>(json['lengthInKm']),
      difficulty: serializer.fromJson<String>(json['difficulty']),
      description: serializer.fromJson<String?>(json['description']),
      estimatedDuration: serializer.fromJson<String?>(
        json['estimatedDuration'],
      ),
      hikeType: serializer.fromJson<String?>(json['hikeType']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'location': serializer.toJson<String>(location),
      'date': serializer.toJson<int>(date),
      'parkingAvailable': serializer.toJson<bool>(parkingAvailable),
      'lengthInKm': serializer.toJson<double>(lengthInKm),
      'difficulty': serializer.toJson<String>(difficulty),
      'description': serializer.toJson<String?>(description),
      'estimatedDuration': serializer.toJson<String?>(estimatedDuration),
      'hikeType': serializer.toJson<String?>(hikeType),
      'imageUrl': serializer.toJson<String?>(imageUrl),
    };
  }

  Hike copyWith({
    int? id,
    String? name,
    String? location,
    int? date,
    bool? parkingAvailable,
    double? lengthInKm,
    String? difficulty,
    Value<String?> description = const Value.absent(),
    Value<String?> estimatedDuration = const Value.absent(),
    Value<String?> hikeType = const Value.absent(),
    Value<String?> imageUrl = const Value.absent(),
  }) => Hike(
    id: id ?? this.id,
    name: name ?? this.name,
    location: location ?? this.location,
    date: date ?? this.date,
    parkingAvailable: parkingAvailable ?? this.parkingAvailable,
    lengthInKm: lengthInKm ?? this.lengthInKm,
    difficulty: difficulty ?? this.difficulty,
    description: description.present ? description.value : this.description,
    estimatedDuration: estimatedDuration.present
        ? estimatedDuration.value
        : this.estimatedDuration,
    hikeType: hikeType.present ? hikeType.value : this.hikeType,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
  );
  Hike copyWithCompanion(HikesCompanion data) {
    return Hike(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      location: data.location.present ? data.location.value : this.location,
      date: data.date.present ? data.date.value : this.date,
      parkingAvailable: data.parkingAvailable.present
          ? data.parkingAvailable.value
          : this.parkingAvailable,
      lengthInKm: data.lengthInKm.present
          ? data.lengthInKm.value
          : this.lengthInKm,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      description: data.description.present
          ? data.description.value
          : this.description,
      estimatedDuration: data.estimatedDuration.present
          ? data.estimatedDuration.value
          : this.estimatedDuration,
      hikeType: data.hikeType.present ? data.hikeType.value : this.hikeType,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Hike(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('location: $location, ')
          ..write('date: $date, ')
          ..write('parkingAvailable: $parkingAvailable, ')
          ..write('lengthInKm: $lengthInKm, ')
          ..write('difficulty: $difficulty, ')
          ..write('description: $description, ')
          ..write('estimatedDuration: $estimatedDuration, ')
          ..write('hikeType: $hikeType, ')
          ..write('imageUrl: $imageUrl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    location,
    date,
    parkingAvailable,
    lengthInKm,
    difficulty,
    description,
    estimatedDuration,
    hikeType,
    imageUrl,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Hike &&
          other.id == this.id &&
          other.name == this.name &&
          other.location == this.location &&
          other.date == this.date &&
          other.parkingAvailable == this.parkingAvailable &&
          other.lengthInKm == this.lengthInKm &&
          other.difficulty == this.difficulty &&
          other.description == this.description &&
          other.estimatedDuration == this.estimatedDuration &&
          other.hikeType == this.hikeType &&
          other.imageUrl == this.imageUrl);
}

class HikesCompanion extends UpdateCompanion<Hike> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> location;
  final Value<int> date;
  final Value<bool> parkingAvailable;
  final Value<double> lengthInKm;
  final Value<String> difficulty;
  final Value<String?> description;
  final Value<String?> estimatedDuration;
  final Value<String?> hikeType;
  final Value<String?> imageUrl;
  const HikesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.location = const Value.absent(),
    this.date = const Value.absent(),
    this.parkingAvailable = const Value.absent(),
    this.lengthInKm = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.description = const Value.absent(),
    this.estimatedDuration = const Value.absent(),
    this.hikeType = const Value.absent(),
    this.imageUrl = const Value.absent(),
  });
  HikesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String location,
    required int date,
    required bool parkingAvailable,
    required double lengthInKm,
    required String difficulty,
    this.description = const Value.absent(),
    this.estimatedDuration = const Value.absent(),
    this.hikeType = const Value.absent(),
    this.imageUrl = const Value.absent(),
  }) : name = Value(name),
       location = Value(location),
       date = Value(date),
       parkingAvailable = Value(parkingAvailable),
       lengthInKm = Value(lengthInKm),
       difficulty = Value(difficulty);
  static Insertable<Hike> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? location,
    Expression<int>? date,
    Expression<bool>? parkingAvailable,
    Expression<double>? lengthInKm,
    Expression<String>? difficulty,
    Expression<String>? description,
    Expression<String>? estimatedDuration,
    Expression<String>? hikeType,
    Expression<String>? imageUrl,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (location != null) 'location': location,
      if (date != null) 'date': date,
      if (parkingAvailable != null) 'parking_available': parkingAvailable,
      if (lengthInKm != null) 'length_in_km': lengthInKm,
      if (difficulty != null) 'difficulty': difficulty,
      if (description != null) 'description': description,
      if (estimatedDuration != null) 'estimated_duration': estimatedDuration,
      if (hikeType != null) 'hike_type': hikeType,
      if (imageUrl != null) 'image_url': imageUrl,
    });
  }

  HikesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? location,
    Value<int>? date,
    Value<bool>? parkingAvailable,
    Value<double>? lengthInKm,
    Value<String>? difficulty,
    Value<String?>? description,
    Value<String?>? estimatedDuration,
    Value<String?>? hikeType,
    Value<String?>? imageUrl,
  }) {
    return HikesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      location: location ?? this.location,
      date: date ?? this.date,
      parkingAvailable: parkingAvailable ?? this.parkingAvailable,
      lengthInKm: lengthInKm ?? this.lengthInKm,
      difficulty: difficulty ?? this.difficulty,
      description: description ?? this.description,
      estimatedDuration: estimatedDuration ?? this.estimatedDuration,
      hikeType: hikeType ?? this.hikeType,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (date.present) {
      map['date'] = Variable<int>(date.value);
    }
    if (parkingAvailable.present) {
      map['parking_available'] = Variable<bool>(parkingAvailable.value);
    }
    if (lengthInKm.present) {
      map['length_in_km'] = Variable<double>(lengthInKm.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<String>(difficulty.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (estimatedDuration.present) {
      map['estimated_duration'] = Variable<String>(estimatedDuration.value);
    }
    if (hikeType.present) {
      map['hike_type'] = Variable<String>(hikeType.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HikesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('location: $location, ')
          ..write('date: $date, ')
          ..write('parkingAvailable: $parkingAvailable, ')
          ..write('lengthInKm: $lengthInKm, ')
          ..write('difficulty: $difficulty, ')
          ..write('description: $description, ')
          ..write('estimatedDuration: $estimatedDuration, ')
          ..write('hikeType: $hikeType, ')
          ..write('imageUrl: $imageUrl')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $HikesTable hikes = $HikesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [hikes];
}

typedef $$HikesTableCreateCompanionBuilder =
    HikesCompanion Function({
      Value<int> id,
      required String name,
      required String location,
      required int date,
      required bool parkingAvailable,
      required double lengthInKm,
      required String difficulty,
      Value<String?> description,
      Value<String?> estimatedDuration,
      Value<String?> hikeType,
      Value<String?> imageUrl,
    });
typedef $$HikesTableUpdateCompanionBuilder =
    HikesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> location,
      Value<int> date,
      Value<bool> parkingAvailable,
      Value<double> lengthInKm,
      Value<String> difficulty,
      Value<String?> description,
      Value<String?> estimatedDuration,
      Value<String?> hikeType,
      Value<String?> imageUrl,
    });

class $$HikesTableFilterComposer extends Composer<_$AppDatabase, $HikesTable> {
  $$HikesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get parkingAvailable => $composableBuilder(
    column: $table.parkingAvailable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lengthInKm => $composableBuilder(
    column: $table.lengthInKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estimatedDuration => $composableBuilder(
    column: $table.estimatedDuration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hikeType => $composableBuilder(
    column: $table.hikeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HikesTableOrderingComposer
    extends Composer<_$AppDatabase, $HikesTable> {
  $$HikesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get parkingAvailable => $composableBuilder(
    column: $table.parkingAvailable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lengthInKm => $composableBuilder(
    column: $table.lengthInKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estimatedDuration => $composableBuilder(
    column: $table.estimatedDuration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hikeType => $composableBuilder(
    column: $table.hikeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HikesTableAnnotationComposer
    extends Composer<_$AppDatabase, $HikesTable> {
  $$HikesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<int> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<bool> get parkingAvailable => $composableBuilder(
    column: $table.parkingAvailable,
    builder: (column) => column,
  );

  GeneratedColumn<double> get lengthInKm => $composableBuilder(
    column: $table.lengthInKm,
    builder: (column) => column,
  );

  GeneratedColumn<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estimatedDuration => $composableBuilder(
    column: $table.estimatedDuration,
    builder: (column) => column,
  );

  GeneratedColumn<String> get hikeType =>
      $composableBuilder(column: $table.hikeType, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);
}

class $$HikesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HikesTable,
          Hike,
          $$HikesTableFilterComposer,
          $$HikesTableOrderingComposer,
          $$HikesTableAnnotationComposer,
          $$HikesTableCreateCompanionBuilder,
          $$HikesTableUpdateCompanionBuilder,
          (Hike, BaseReferences<_$AppDatabase, $HikesTable, Hike>),
          Hike,
          PrefetchHooks Function()
        > {
  $$HikesTableTableManager(_$AppDatabase db, $HikesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HikesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HikesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HikesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> location = const Value.absent(),
                Value<int> date = const Value.absent(),
                Value<bool> parkingAvailable = const Value.absent(),
                Value<double> lengthInKm = const Value.absent(),
                Value<String> difficulty = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> estimatedDuration = const Value.absent(),
                Value<String?> hikeType = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
              }) => HikesCompanion(
                id: id,
                name: name,
                location: location,
                date: date,
                parkingAvailable: parkingAvailable,
                lengthInKm: lengthInKm,
                difficulty: difficulty,
                description: description,
                estimatedDuration: estimatedDuration,
                hikeType: hikeType,
                imageUrl: imageUrl,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String location,
                required int date,
                required bool parkingAvailable,
                required double lengthInKm,
                required String difficulty,
                Value<String?> description = const Value.absent(),
                Value<String?> estimatedDuration = const Value.absent(),
                Value<String?> hikeType = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
              }) => HikesCompanion.insert(
                id: id,
                name: name,
                location: location,
                date: date,
                parkingAvailable: parkingAvailable,
                lengthInKm: lengthInKm,
                difficulty: difficulty,
                description: description,
                estimatedDuration: estimatedDuration,
                hikeType: hikeType,
                imageUrl: imageUrl,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HikesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HikesTable,
      Hike,
      $$HikesTableFilterComposer,
      $$HikesTableOrderingComposer,
      $$HikesTableAnnotationComposer,
      $$HikesTableCreateCompanionBuilder,
      $$HikesTableUpdateCompanionBuilder,
      (Hike, BaseReferences<_$AppDatabase, $HikesTable, Hike>),
      Hike,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$HikesTableTableManager get hikes =>
      $$HikesTableTableManager(_db, _db.hikes);
}
