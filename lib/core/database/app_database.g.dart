// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $MessesTable extends Messes with TableInfo<$MessesTable, Mess> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MessesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('INR'),
  );
  static const VerificationMeta _timezoneMeta = const VerificationMeta(
    'timezone',
  );
  @override
  late final GeneratedColumn<String> timezone = GeneratedColumn<String>(
    'timezone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Asia/Kolkata'),
  );
  static const VerificationMeta _originMessIdMeta = const VerificationMeta(
    'originMessId',
  );
  @override
  late final GeneratedColumn<String> originMessId = GeneratedColumn<String>(
    'origin_mess_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceRevisionMeta = const VerificationMeta(
    'sourceRevision',
  );
  @override
  late final GeneratedColumn<int> sourceRevision = GeneratedColumn<int>(
    'source_revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _isImportedMeta = const VerificationMeta(
    'isImported',
  );
  @override
  late final GeneratedColumn<bool> isImported = GeneratedColumn<bool>(
    'is_imported',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_imported" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _creatorLabelMeta = const VerificationMeta(
    'creatorLabel',
  );
  @override
  late final GeneratedColumn<String> creatorLabel = GeneratedColumn<String>(
    'creator_label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastImportedAtUtcMeta = const VerificationMeta(
    'lastImportedAtUtc',
  );
  @override
  late final GeneratedColumn<int> lastImportedAtUtc = GeneratedColumn<int>(
    'last_imported_at_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    location,
    currencyCode,
    timezone,
    originMessId,
    sourceRevision,
    isImported,
    isArchived,
    creatorLabel,
    notes,
    createdAtUtc,
    updatedAtUtc,
    lastImportedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'messes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Mess> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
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
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    }
    if (data.containsKey('timezone')) {
      context.handle(
        _timezoneMeta,
        timezone.isAcceptableOrUnknown(data['timezone']!, _timezoneMeta),
      );
    }
    if (data.containsKey('origin_mess_id')) {
      context.handle(
        _originMessIdMeta,
        originMessId.isAcceptableOrUnknown(
          data['origin_mess_id']!,
          _originMessIdMeta,
        ),
      );
    }
    if (data.containsKey('source_revision')) {
      context.handle(
        _sourceRevisionMeta,
        sourceRevision.isAcceptableOrUnknown(
          data['source_revision']!,
          _sourceRevisionMeta,
        ),
      );
    }
    if (data.containsKey('is_imported')) {
      context.handle(
        _isImportedMeta,
        isImported.isAcceptableOrUnknown(data['is_imported']!, _isImportedMeta),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    if (data.containsKey('creator_label')) {
      context.handle(
        _creatorLabelMeta,
        creatorLabel.isAcceptableOrUnknown(
          data['creator_label']!,
          _creatorLabelMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('last_imported_at_utc')) {
      context.handle(
        _lastImportedAtUtcMeta,
        lastImportedAtUtc.isAcceptableOrUnknown(
          data['last_imported_at_utc']!,
          _lastImportedAtUtcMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Mess map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Mess(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      timezone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timezone'],
      )!,
      originMessId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin_mess_id'],
      ),
      sourceRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_revision'],
      )!,
      isImported: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_imported'],
      )!,
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
      )!,
      creatorLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creator_label'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      lastImportedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_imported_at_utc'],
      ),
    );
  }

  @override
  $MessesTable createAlias(String alias) {
    return $MessesTable(attachedDatabase, alias);
  }
}

class Mess extends DataClass implements Insertable<Mess> {
  final String id;
  final String name;
  final String description;
  final String location;
  final String currencyCode;
  final String timezone;
  final String? originMessId;
  final int sourceRevision;
  final bool isImported;
  final bool isArchived;
  final String? creatorLabel;
  final String notes;
  final int createdAtUtc;
  final int updatedAtUtc;
  final int? lastImportedAtUtc;
  const Mess({
    required this.id,
    required this.name,
    required this.description,
    required this.location,
    required this.currencyCode,
    required this.timezone,
    this.originMessId,
    required this.sourceRevision,
    required this.isImported,
    required this.isArchived,
    this.creatorLabel,
    required this.notes,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    this.lastImportedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    map['location'] = Variable<String>(location);
    map['currency_code'] = Variable<String>(currencyCode);
    map['timezone'] = Variable<String>(timezone);
    if (!nullToAbsent || originMessId != null) {
      map['origin_mess_id'] = Variable<String>(originMessId);
    }
    map['source_revision'] = Variable<int>(sourceRevision);
    map['is_imported'] = Variable<bool>(isImported);
    map['is_archived'] = Variable<bool>(isArchived);
    if (!nullToAbsent || creatorLabel != null) {
      map['creator_label'] = Variable<String>(creatorLabel);
    }
    map['notes'] = Variable<String>(notes);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    if (!nullToAbsent || lastImportedAtUtc != null) {
      map['last_imported_at_utc'] = Variable<int>(lastImportedAtUtc);
    }
    return map;
  }

  MessesCompanion toCompanion(bool nullToAbsent) {
    return MessesCompanion(
      id: Value(id),
      name: Value(name),
      description: Value(description),
      location: Value(location),
      currencyCode: Value(currencyCode),
      timezone: Value(timezone),
      originMessId: originMessId == null && nullToAbsent
          ? const Value.absent()
          : Value(originMessId),
      sourceRevision: Value(sourceRevision),
      isImported: Value(isImported),
      isArchived: Value(isArchived),
      creatorLabel: creatorLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(creatorLabel),
      notes: Value(notes),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      lastImportedAtUtc: lastImportedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(lastImportedAtUtc),
    );
  }

  factory Mess.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Mess(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      location: serializer.fromJson<String>(json['location']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      timezone: serializer.fromJson<String>(json['timezone']),
      originMessId: serializer.fromJson<String?>(json['originMessId']),
      sourceRevision: serializer.fromJson<int>(json['sourceRevision']),
      isImported: serializer.fromJson<bool>(json['isImported']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      creatorLabel: serializer.fromJson<String?>(json['creatorLabel']),
      notes: serializer.fromJson<String>(json['notes']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      lastImportedAtUtc: serializer.fromJson<int?>(json['lastImportedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'location': serializer.toJson<String>(location),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'timezone': serializer.toJson<String>(timezone),
      'originMessId': serializer.toJson<String?>(originMessId),
      'sourceRevision': serializer.toJson<int>(sourceRevision),
      'isImported': serializer.toJson<bool>(isImported),
      'isArchived': serializer.toJson<bool>(isArchived),
      'creatorLabel': serializer.toJson<String?>(creatorLabel),
      'notes': serializer.toJson<String>(notes),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'lastImportedAtUtc': serializer.toJson<int?>(lastImportedAtUtc),
    };
  }

  Mess copyWith({
    String? id,
    String? name,
    String? description,
    String? location,
    String? currencyCode,
    String? timezone,
    Value<String?> originMessId = const Value.absent(),
    int? sourceRevision,
    bool? isImported,
    bool? isArchived,
    Value<String?> creatorLabel = const Value.absent(),
    String? notes,
    int? createdAtUtc,
    int? updatedAtUtc,
    Value<int?> lastImportedAtUtc = const Value.absent(),
  }) => Mess(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    location: location ?? this.location,
    currencyCode: currencyCode ?? this.currencyCode,
    timezone: timezone ?? this.timezone,
    originMessId: originMessId.present ? originMessId.value : this.originMessId,
    sourceRevision: sourceRevision ?? this.sourceRevision,
    isImported: isImported ?? this.isImported,
    isArchived: isArchived ?? this.isArchived,
    creatorLabel: creatorLabel.present ? creatorLabel.value : this.creatorLabel,
    notes: notes ?? this.notes,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    lastImportedAtUtc: lastImportedAtUtc.present
        ? lastImportedAtUtc.value
        : this.lastImportedAtUtc,
  );
  Mess copyWithCompanion(MessesCompanion data) {
    return Mess(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      location: data.location.present ? data.location.value : this.location,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      timezone: data.timezone.present ? data.timezone.value : this.timezone,
      originMessId: data.originMessId.present
          ? data.originMessId.value
          : this.originMessId,
      sourceRevision: data.sourceRevision.present
          ? data.sourceRevision.value
          : this.sourceRevision,
      isImported: data.isImported.present
          ? data.isImported.value
          : this.isImported,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
      creatorLabel: data.creatorLabel.present
          ? data.creatorLabel.value
          : this.creatorLabel,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      lastImportedAtUtc: data.lastImportedAtUtc.present
          ? data.lastImportedAtUtc.value
          : this.lastImportedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Mess(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('location: $location, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('timezone: $timezone, ')
          ..write('originMessId: $originMessId, ')
          ..write('sourceRevision: $sourceRevision, ')
          ..write('isImported: $isImported, ')
          ..write('isArchived: $isArchived, ')
          ..write('creatorLabel: $creatorLabel, ')
          ..write('notes: $notes, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('lastImportedAtUtc: $lastImportedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    description,
    location,
    currencyCode,
    timezone,
    originMessId,
    sourceRevision,
    isImported,
    isArchived,
    creatorLabel,
    notes,
    createdAtUtc,
    updatedAtUtc,
    lastImportedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Mess &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.location == this.location &&
          other.currencyCode == this.currencyCode &&
          other.timezone == this.timezone &&
          other.originMessId == this.originMessId &&
          other.sourceRevision == this.sourceRevision &&
          other.isImported == this.isImported &&
          other.isArchived == this.isArchived &&
          other.creatorLabel == this.creatorLabel &&
          other.notes == this.notes &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.lastImportedAtUtc == this.lastImportedAtUtc);
}

class MessesCompanion extends UpdateCompanion<Mess> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> description;
  final Value<String> location;
  final Value<String> currencyCode;
  final Value<String> timezone;
  final Value<String?> originMessId;
  final Value<int> sourceRevision;
  final Value<bool> isImported;
  final Value<bool> isArchived;
  final Value<String?> creatorLabel;
  final Value<String> notes;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<int?> lastImportedAtUtc;
  final Value<int> rowid;
  const MessesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.location = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.timezone = const Value.absent(),
    this.originMessId = const Value.absent(),
    this.sourceRevision = const Value.absent(),
    this.isImported = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.creatorLabel = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.lastImportedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MessesCompanion.insert({
    required String id,
    required String name,
    this.description = const Value.absent(),
    this.location = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.timezone = const Value.absent(),
    this.originMessId = const Value.absent(),
    this.sourceRevision = const Value.absent(),
    this.isImported = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.creatorLabel = const Value.absent(),
    this.notes = const Value.absent(),
    required int createdAtUtc,
    required int updatedAtUtc,
    this.lastImportedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<Mess> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? location,
    Expression<String>? currencyCode,
    Expression<String>? timezone,
    Expression<String>? originMessId,
    Expression<int>? sourceRevision,
    Expression<bool>? isImported,
    Expression<bool>? isArchived,
    Expression<String>? creatorLabel,
    Expression<String>? notes,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<int>? lastImportedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (location != null) 'location': location,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (timezone != null) 'timezone': timezone,
      if (originMessId != null) 'origin_mess_id': originMessId,
      if (sourceRevision != null) 'source_revision': sourceRevision,
      if (isImported != null) 'is_imported': isImported,
      if (isArchived != null) 'is_archived': isArchived,
      if (creatorLabel != null) 'creator_label': creatorLabel,
      if (notes != null) 'notes': notes,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (lastImportedAtUtc != null) 'last_imported_at_utc': lastImportedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MessesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? description,
    Value<String>? location,
    Value<String>? currencyCode,
    Value<String>? timezone,
    Value<String?>? originMessId,
    Value<int>? sourceRevision,
    Value<bool>? isImported,
    Value<bool>? isArchived,
    Value<String?>? creatorLabel,
    Value<String>? notes,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<int?>? lastImportedAtUtc,
    Value<int>? rowid,
  }) {
    return MessesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      location: location ?? this.location,
      currencyCode: currencyCode ?? this.currencyCode,
      timezone: timezone ?? this.timezone,
      originMessId: originMessId ?? this.originMessId,
      sourceRevision: sourceRevision ?? this.sourceRevision,
      isImported: isImported ?? this.isImported,
      isArchived: isArchived ?? this.isArchived,
      creatorLabel: creatorLabel ?? this.creatorLabel,
      notes: notes ?? this.notes,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      lastImportedAtUtc: lastImportedAtUtc ?? this.lastImportedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (timezone.present) {
      map['timezone'] = Variable<String>(timezone.value);
    }
    if (originMessId.present) {
      map['origin_mess_id'] = Variable<String>(originMessId.value);
    }
    if (sourceRevision.present) {
      map['source_revision'] = Variable<int>(sourceRevision.value);
    }
    if (isImported.present) {
      map['is_imported'] = Variable<bool>(isImported.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (creatorLabel.present) {
      map['creator_label'] = Variable<String>(creatorLabel.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (lastImportedAtUtc.present) {
      map['last_imported_at_utc'] = Variable<int>(lastImportedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('location: $location, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('timezone: $timezone, ')
          ..write('originMessId: $originMessId, ')
          ..write('sourceRevision: $sourceRevision, ')
          ..write('isImported: $isImported, ')
          ..write('isArchived: $isArchived, ')
          ..write('creatorLabel: $creatorLabel, ')
          ..write('notes: $notes, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('lastImportedAtUtc: $lastImportedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MenuCategoriesTable extends MenuCategories
    with TableInfo<$MenuCategoriesTable, MenuCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MenuCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messIdMeta = const VerificationMeta('messId');
  @override
  late final GeneratedColumn<String> messId = GeneratedColumn<String>(
    'mess_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES messes (id) ON DELETE RESTRICT',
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
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _displayOrderMeta = const VerificationMeta(
    'displayOrder',
  );
  @override
  late final GeneratedColumn<int> displayOrder = GeneratedColumn<int>(
    'display_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    messId,
    name,
    description,
    displayOrder,
    isArchived,
    createdAtUtc,
    updatedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'menu_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<MenuCategory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('mess_id')) {
      context.handle(
        _messIdMeta,
        messId.isAcceptableOrUnknown(data['mess_id']!, _messIdMeta),
      );
    } else if (isInserting) {
      context.missing(_messIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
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
    if (data.containsKey('display_order')) {
      context.handle(
        _displayOrderMeta,
        displayOrder.isAcceptableOrUnknown(
          data['display_order']!,
          _displayOrderMeta,
        ),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MenuCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MenuCategory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      messId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mess_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      displayOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}display_order'],
      )!,
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
    );
  }

  @override
  $MenuCategoriesTable createAlias(String alias) {
    return $MenuCategoriesTable(attachedDatabase, alias);
  }
}

class MenuCategory extends DataClass implements Insertable<MenuCategory> {
  final String id;
  final String messId;
  final String name;
  final String description;
  final int displayOrder;
  final bool isArchived;
  final int createdAtUtc;
  final int updatedAtUtc;
  const MenuCategory({
    required this.id,
    required this.messId,
    required this.name,
    required this.description,
    required this.displayOrder,
    required this.isArchived,
    required this.createdAtUtc,
    required this.updatedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['mess_id'] = Variable<String>(messId);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    map['display_order'] = Variable<int>(displayOrder);
    map['is_archived'] = Variable<bool>(isArchived);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    return map;
  }

  MenuCategoriesCompanion toCompanion(bool nullToAbsent) {
    return MenuCategoriesCompanion(
      id: Value(id),
      messId: Value(messId),
      name: Value(name),
      description: Value(description),
      displayOrder: Value(displayOrder),
      isArchived: Value(isArchived),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
    );
  }

  factory MenuCategory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MenuCategory(
      id: serializer.fromJson<String>(json['id']),
      messId: serializer.fromJson<String>(json['messId']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      displayOrder: serializer.fromJson<int>(json['displayOrder']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'messId': serializer.toJson<String>(messId),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'displayOrder': serializer.toJson<int>(displayOrder),
      'isArchived': serializer.toJson<bool>(isArchived),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
    };
  }

  MenuCategory copyWith({
    String? id,
    String? messId,
    String? name,
    String? description,
    int? displayOrder,
    bool? isArchived,
    int? createdAtUtc,
    int? updatedAtUtc,
  }) => MenuCategory(
    id: id ?? this.id,
    messId: messId ?? this.messId,
    name: name ?? this.name,
    description: description ?? this.description,
    displayOrder: displayOrder ?? this.displayOrder,
    isArchived: isArchived ?? this.isArchived,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
  );
  MenuCategory copyWithCompanion(MenuCategoriesCompanion data) {
    return MenuCategory(
      id: data.id.present ? data.id.value : this.id,
      messId: data.messId.present ? data.messId.value : this.messId,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      displayOrder: data.displayOrder.present
          ? data.displayOrder.value
          : this.displayOrder,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MenuCategory(')
          ..write('id: $id, ')
          ..write('messId: $messId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('displayOrder: $displayOrder, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    messId,
    name,
    description,
    displayOrder,
    isArchived,
    createdAtUtc,
    updatedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MenuCategory &&
          other.id == this.id &&
          other.messId == this.messId &&
          other.name == this.name &&
          other.description == this.description &&
          other.displayOrder == this.displayOrder &&
          other.isArchived == this.isArchived &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc);
}

class MenuCategoriesCompanion extends UpdateCompanion<MenuCategory> {
  final Value<String> id;
  final Value<String> messId;
  final Value<String> name;
  final Value<String> description;
  final Value<int> displayOrder;
  final Value<bool> isArchived;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<int> rowid;
  const MenuCategoriesCompanion({
    this.id = const Value.absent(),
    this.messId = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.displayOrder = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MenuCategoriesCompanion.insert({
    required String id,
    required String messId,
    required String name,
    this.description = const Value.absent(),
    this.displayOrder = const Value.absent(),
    this.isArchived = const Value.absent(),
    required int createdAtUtc,
    required int updatedAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       messId = Value(messId),
       name = Value(name),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<MenuCategory> custom({
    Expression<String>? id,
    Expression<String>? messId,
    Expression<String>? name,
    Expression<String>? description,
    Expression<int>? displayOrder,
    Expression<bool>? isArchived,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (messId != null) 'mess_id': messId,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (displayOrder != null) 'display_order': displayOrder,
      if (isArchived != null) 'is_archived': isArchived,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MenuCategoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? messId,
    Value<String>? name,
    Value<String>? description,
    Value<int>? displayOrder,
    Value<bool>? isArchived,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<int>? rowid,
  }) {
    return MenuCategoriesCompanion(
      id: id ?? this.id,
      messId: messId ?? this.messId,
      name: name ?? this.name,
      description: description ?? this.description,
      displayOrder: displayOrder ?? this.displayOrder,
      isArchived: isArchived ?? this.isArchived,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (messId.present) {
      map['mess_id'] = Variable<String>(messId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (displayOrder.present) {
      map['display_order'] = Variable<int>(displayOrder.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MenuCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('messId: $messId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('displayOrder: $displayOrder, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MenuItemsTable extends MenuItems
    with TableInfo<$MenuItemsTable, MenuItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MenuItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messIdMeta = const VerificationMeta('messId');
  @override
  late final GeneratedColumn<String> messId = GeneratedColumn<String>(
    'mess_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES messes (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES menu_categories (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _defaultUnitMeta = const VerificationMeta(
    'defaultUnit',
  );
  @override
  late final GeneratedColumn<String> defaultUnit = GeneratedColumn<String>(
    'default_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('plate'),
  );
  static const VerificationMeta _displayOrderMeta = const VerificationMeta(
    'displayOrder',
  );
  @override
  late final GeneratedColumn<int> displayOrder = GeneratedColumn<int>(
    'display_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _archivedAtUtcMeta = const VerificationMeta(
    'archivedAtUtc',
  );
  @override
  late final GeneratedColumn<int> archivedAtUtc = GeneratedColumn<int>(
    'archived_at_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    messId,
    categoryId,
    itemName,
    description,
    defaultUnit,
    displayOrder,
    isActive,
    createdAtUtc,
    updatedAtUtc,
    archivedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'menu_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<MenuItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('mess_id')) {
      context.handle(
        _messIdMeta,
        messId.isAcceptableOrUnknown(data['mess_id']!, _messIdMeta),
      );
    } else if (isInserting) {
      context.missing(_messIdMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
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
    if (data.containsKey('default_unit')) {
      context.handle(
        _defaultUnitMeta,
        defaultUnit.isAcceptableOrUnknown(
          data['default_unit']!,
          _defaultUnitMeta,
        ),
      );
    }
    if (data.containsKey('display_order')) {
      context.handle(
        _displayOrderMeta,
        displayOrder.isAcceptableOrUnknown(
          data['display_order']!,
          _displayOrderMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('archived_at_utc')) {
      context.handle(
        _archivedAtUtcMeta,
        archivedAtUtc.isAcceptableOrUnknown(
          data['archived_at_utc']!,
          _archivedAtUtcMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MenuItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MenuItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      messId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mess_id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      defaultUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_unit'],
      )!,
      displayOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}display_order'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      archivedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}archived_at_utc'],
      ),
    );
  }

  @override
  $MenuItemsTable createAlias(String alias) {
    return $MenuItemsTable(attachedDatabase, alias);
  }
}

class MenuItem extends DataClass implements Insertable<MenuItem> {
  final String id;
  final String messId;
  final String categoryId;
  final String itemName;
  final String description;
  final String defaultUnit;
  final int displayOrder;
  final bool isActive;
  final int createdAtUtc;
  final int updatedAtUtc;
  final int? archivedAtUtc;
  const MenuItem({
    required this.id,
    required this.messId,
    required this.categoryId,
    required this.itemName,
    required this.description,
    required this.defaultUnit,
    required this.displayOrder,
    required this.isActive,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    this.archivedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['mess_id'] = Variable<String>(messId);
    map['category_id'] = Variable<String>(categoryId);
    map['item_name'] = Variable<String>(itemName);
    map['description'] = Variable<String>(description);
    map['default_unit'] = Variable<String>(defaultUnit);
    map['display_order'] = Variable<int>(displayOrder);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    if (!nullToAbsent || archivedAtUtc != null) {
      map['archived_at_utc'] = Variable<int>(archivedAtUtc);
    }
    return map;
  }

  MenuItemsCompanion toCompanion(bool nullToAbsent) {
    return MenuItemsCompanion(
      id: Value(id),
      messId: Value(messId),
      categoryId: Value(categoryId),
      itemName: Value(itemName),
      description: Value(description),
      defaultUnit: Value(defaultUnit),
      displayOrder: Value(displayOrder),
      isActive: Value(isActive),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      archivedAtUtc: archivedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAtUtc),
    );
  }

  factory MenuItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MenuItem(
      id: serializer.fromJson<String>(json['id']),
      messId: serializer.fromJson<String>(json['messId']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      description: serializer.fromJson<String>(json['description']),
      defaultUnit: serializer.fromJson<String>(json['defaultUnit']),
      displayOrder: serializer.fromJson<int>(json['displayOrder']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      archivedAtUtc: serializer.fromJson<int?>(json['archivedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'messId': serializer.toJson<String>(messId),
      'categoryId': serializer.toJson<String>(categoryId),
      'itemName': serializer.toJson<String>(itemName),
      'description': serializer.toJson<String>(description),
      'defaultUnit': serializer.toJson<String>(defaultUnit),
      'displayOrder': serializer.toJson<int>(displayOrder),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'archivedAtUtc': serializer.toJson<int?>(archivedAtUtc),
    };
  }

  MenuItem copyWith({
    String? id,
    String? messId,
    String? categoryId,
    String? itemName,
    String? description,
    String? defaultUnit,
    int? displayOrder,
    bool? isActive,
    int? createdAtUtc,
    int? updatedAtUtc,
    Value<int?> archivedAtUtc = const Value.absent(),
  }) => MenuItem(
    id: id ?? this.id,
    messId: messId ?? this.messId,
    categoryId: categoryId ?? this.categoryId,
    itemName: itemName ?? this.itemName,
    description: description ?? this.description,
    defaultUnit: defaultUnit ?? this.defaultUnit,
    displayOrder: displayOrder ?? this.displayOrder,
    isActive: isActive ?? this.isActive,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    archivedAtUtc: archivedAtUtc.present
        ? archivedAtUtc.value
        : this.archivedAtUtc,
  );
  MenuItem copyWithCompanion(MenuItemsCompanion data) {
    return MenuItem(
      id: data.id.present ? data.id.value : this.id,
      messId: data.messId.present ? data.messId.value : this.messId,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      description: data.description.present
          ? data.description.value
          : this.description,
      defaultUnit: data.defaultUnit.present
          ? data.defaultUnit.value
          : this.defaultUnit,
      displayOrder: data.displayOrder.present
          ? data.displayOrder.value
          : this.displayOrder,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      archivedAtUtc: data.archivedAtUtc.present
          ? data.archivedAtUtc.value
          : this.archivedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MenuItem(')
          ..write('id: $id, ')
          ..write('messId: $messId, ')
          ..write('categoryId: $categoryId, ')
          ..write('itemName: $itemName, ')
          ..write('description: $description, ')
          ..write('defaultUnit: $defaultUnit, ')
          ..write('displayOrder: $displayOrder, ')
          ..write('isActive: $isActive, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('archivedAtUtc: $archivedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    messId,
    categoryId,
    itemName,
    description,
    defaultUnit,
    displayOrder,
    isActive,
    createdAtUtc,
    updatedAtUtc,
    archivedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MenuItem &&
          other.id == this.id &&
          other.messId == this.messId &&
          other.categoryId == this.categoryId &&
          other.itemName == this.itemName &&
          other.description == this.description &&
          other.defaultUnit == this.defaultUnit &&
          other.displayOrder == this.displayOrder &&
          other.isActive == this.isActive &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.archivedAtUtc == this.archivedAtUtc);
}

class MenuItemsCompanion extends UpdateCompanion<MenuItem> {
  final Value<String> id;
  final Value<String> messId;
  final Value<String> categoryId;
  final Value<String> itemName;
  final Value<String> description;
  final Value<String> defaultUnit;
  final Value<int> displayOrder;
  final Value<bool> isActive;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<int?> archivedAtUtc;
  final Value<int> rowid;
  const MenuItemsCompanion({
    this.id = const Value.absent(),
    this.messId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.description = const Value.absent(),
    this.defaultUnit = const Value.absent(),
    this.displayOrder = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.archivedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MenuItemsCompanion.insert({
    required String id,
    required String messId,
    required String categoryId,
    required String itemName,
    this.description = const Value.absent(),
    this.defaultUnit = const Value.absent(),
    this.displayOrder = const Value.absent(),
    this.isActive = const Value.absent(),
    required int createdAtUtc,
    required int updatedAtUtc,
    this.archivedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       messId = Value(messId),
       categoryId = Value(categoryId),
       itemName = Value(itemName),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<MenuItem> custom({
    Expression<String>? id,
    Expression<String>? messId,
    Expression<String>? categoryId,
    Expression<String>? itemName,
    Expression<String>? description,
    Expression<String>? defaultUnit,
    Expression<int>? displayOrder,
    Expression<bool>? isActive,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<int>? archivedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (messId != null) 'mess_id': messId,
      if (categoryId != null) 'category_id': categoryId,
      if (itemName != null) 'item_name': itemName,
      if (description != null) 'description': description,
      if (defaultUnit != null) 'default_unit': defaultUnit,
      if (displayOrder != null) 'display_order': displayOrder,
      if (isActive != null) 'is_active': isActive,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (archivedAtUtc != null) 'archived_at_utc': archivedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MenuItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? messId,
    Value<String>? categoryId,
    Value<String>? itemName,
    Value<String>? description,
    Value<String>? defaultUnit,
    Value<int>? displayOrder,
    Value<bool>? isActive,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<int?>? archivedAtUtc,
    Value<int>? rowid,
  }) {
    return MenuItemsCompanion(
      id: id ?? this.id,
      messId: messId ?? this.messId,
      categoryId: categoryId ?? this.categoryId,
      itemName: itemName ?? this.itemName,
      description: description ?? this.description,
      defaultUnit: defaultUnit ?? this.defaultUnit,
      displayOrder: displayOrder ?? this.displayOrder,
      isActive: isActive ?? this.isActive,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      archivedAtUtc: archivedAtUtc ?? this.archivedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (messId.present) {
      map['mess_id'] = Variable<String>(messId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (defaultUnit.present) {
      map['default_unit'] = Variable<String>(defaultUnit.value);
    }
    if (displayOrder.present) {
      map['display_order'] = Variable<int>(displayOrder.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (archivedAtUtc.present) {
      map['archived_at_utc'] = Variable<int>(archivedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MenuItemsCompanion(')
          ..write('id: $id, ')
          ..write('messId: $messId, ')
          ..write('categoryId: $categoryId, ')
          ..write('itemName: $itemName, ')
          ..write('description: $description, ')
          ..write('defaultUnit: $defaultUnit, ')
          ..write('displayOrder: $displayOrder, ')
          ..write('isActive: $isActive, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('archivedAtUtc: $archivedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MenuItemPriceHistoryTable extends MenuItemPriceHistory
    with TableInfo<$MenuItemPriceHistoryTable, MenuItemPriceHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MenuItemPriceHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messIdMeta = const VerificationMeta('messId');
  @override
  late final GeneratedColumn<String> messId = GeneratedColumn<String>(
    'mess_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES messes (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _menuItemIdMeta = const VerificationMeta(
    'menuItemId',
  );
  @override
  late final GeneratedColumn<String> menuItemId = GeneratedColumn<String>(
    'menu_item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES menu_items (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _priceInPaiseMeta = const VerificationMeta(
    'priceInPaise',
  );
  @override
  late final GeneratedColumn<int> priceInPaise = GeneratedColumn<int>(
    'price_in_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _effectiveFromUtcMeta = const VerificationMeta(
    'effectiveFromUtc',
  );
  @override
  late final GeneratedColumn<int> effectiveFromUtc = GeneratedColumn<int>(
    'effective_from_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _effectiveUntilUtcMeta = const VerificationMeta(
    'effectiveUntilUtc',
  );
  @override
  late final GeneratedColumn<int> effectiveUntilUtc = GeneratedColumn<int>(
    'effective_until_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priceRevisionMeta = const VerificationMeta(
    'priceRevision',
  );
  @override
  late final GeneratedColumn<int> priceRevision = GeneratedColumn<int>(
    'price_revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    messId,
    menuItemId,
    priceInPaise,
    effectiveFromUtc,
    effectiveUntilUtc,
    priceRevision,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'menu_item_price_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<MenuItemPriceHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('mess_id')) {
      context.handle(
        _messIdMeta,
        messId.isAcceptableOrUnknown(data['mess_id']!, _messIdMeta),
      );
    } else if (isInserting) {
      context.missing(_messIdMeta);
    }
    if (data.containsKey('menu_item_id')) {
      context.handle(
        _menuItemIdMeta,
        menuItemId.isAcceptableOrUnknown(
          data['menu_item_id']!,
          _menuItemIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_menuItemIdMeta);
    }
    if (data.containsKey('price_in_paise')) {
      context.handle(
        _priceInPaiseMeta,
        priceInPaise.isAcceptableOrUnknown(
          data['price_in_paise']!,
          _priceInPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_priceInPaiseMeta);
    }
    if (data.containsKey('effective_from_utc')) {
      context.handle(
        _effectiveFromUtcMeta,
        effectiveFromUtc.isAcceptableOrUnknown(
          data['effective_from_utc']!,
          _effectiveFromUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_effectiveFromUtcMeta);
    }
    if (data.containsKey('effective_until_utc')) {
      context.handle(
        _effectiveUntilUtcMeta,
        effectiveUntilUtc.isAcceptableOrUnknown(
          data['effective_until_utc']!,
          _effectiveUntilUtcMeta,
        ),
      );
    }
    if (data.containsKey('price_revision')) {
      context.handle(
        _priceRevisionMeta,
        priceRevision.isAcceptableOrUnknown(
          data['price_revision']!,
          _priceRevisionMeta,
        ),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MenuItemPriceHistoryData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MenuItemPriceHistoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      messId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mess_id'],
      )!,
      menuItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}menu_item_id'],
      )!,
      priceInPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_in_paise'],
      )!,
      effectiveFromUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}effective_from_utc'],
      )!,
      effectiveUntilUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}effective_until_utc'],
      ),
      priceRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_revision'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $MenuItemPriceHistoryTable createAlias(String alias) {
    return $MenuItemPriceHistoryTable(attachedDatabase, alias);
  }
}

class MenuItemPriceHistoryData extends DataClass
    implements Insertable<MenuItemPriceHistoryData> {
  final String id;
  final String messId;
  final String menuItemId;
  final int priceInPaise;
  final int effectiveFromUtc;
  final int? effectiveUntilUtc;
  final int priceRevision;
  final int createdAtUtc;
  const MenuItemPriceHistoryData({
    required this.id,
    required this.messId,
    required this.menuItemId,
    required this.priceInPaise,
    required this.effectiveFromUtc,
    this.effectiveUntilUtc,
    required this.priceRevision,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['mess_id'] = Variable<String>(messId);
    map['menu_item_id'] = Variable<String>(menuItemId);
    map['price_in_paise'] = Variable<int>(priceInPaise);
    map['effective_from_utc'] = Variable<int>(effectiveFromUtc);
    if (!nullToAbsent || effectiveUntilUtc != null) {
      map['effective_until_utc'] = Variable<int>(effectiveUntilUtc);
    }
    map['price_revision'] = Variable<int>(priceRevision);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    return map;
  }

  MenuItemPriceHistoryCompanion toCompanion(bool nullToAbsent) {
    return MenuItemPriceHistoryCompanion(
      id: Value(id),
      messId: Value(messId),
      menuItemId: Value(menuItemId),
      priceInPaise: Value(priceInPaise),
      effectiveFromUtc: Value(effectiveFromUtc),
      effectiveUntilUtc: effectiveUntilUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(effectiveUntilUtc),
      priceRevision: Value(priceRevision),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory MenuItemPriceHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MenuItemPriceHistoryData(
      id: serializer.fromJson<String>(json['id']),
      messId: serializer.fromJson<String>(json['messId']),
      menuItemId: serializer.fromJson<String>(json['menuItemId']),
      priceInPaise: serializer.fromJson<int>(json['priceInPaise']),
      effectiveFromUtc: serializer.fromJson<int>(json['effectiveFromUtc']),
      effectiveUntilUtc: serializer.fromJson<int?>(json['effectiveUntilUtc']),
      priceRevision: serializer.fromJson<int>(json['priceRevision']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'messId': serializer.toJson<String>(messId),
      'menuItemId': serializer.toJson<String>(menuItemId),
      'priceInPaise': serializer.toJson<int>(priceInPaise),
      'effectiveFromUtc': serializer.toJson<int>(effectiveFromUtc),
      'effectiveUntilUtc': serializer.toJson<int?>(effectiveUntilUtc),
      'priceRevision': serializer.toJson<int>(priceRevision),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
    };
  }

  MenuItemPriceHistoryData copyWith({
    String? id,
    String? messId,
    String? menuItemId,
    int? priceInPaise,
    int? effectiveFromUtc,
    Value<int?> effectiveUntilUtc = const Value.absent(),
    int? priceRevision,
    int? createdAtUtc,
  }) => MenuItemPriceHistoryData(
    id: id ?? this.id,
    messId: messId ?? this.messId,
    menuItemId: menuItemId ?? this.menuItemId,
    priceInPaise: priceInPaise ?? this.priceInPaise,
    effectiveFromUtc: effectiveFromUtc ?? this.effectiveFromUtc,
    effectiveUntilUtc: effectiveUntilUtc.present
        ? effectiveUntilUtc.value
        : this.effectiveUntilUtc,
    priceRevision: priceRevision ?? this.priceRevision,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  MenuItemPriceHistoryData copyWithCompanion(
    MenuItemPriceHistoryCompanion data,
  ) {
    return MenuItemPriceHistoryData(
      id: data.id.present ? data.id.value : this.id,
      messId: data.messId.present ? data.messId.value : this.messId,
      menuItemId: data.menuItemId.present
          ? data.menuItemId.value
          : this.menuItemId,
      priceInPaise: data.priceInPaise.present
          ? data.priceInPaise.value
          : this.priceInPaise,
      effectiveFromUtc: data.effectiveFromUtc.present
          ? data.effectiveFromUtc.value
          : this.effectiveFromUtc,
      effectiveUntilUtc: data.effectiveUntilUtc.present
          ? data.effectiveUntilUtc.value
          : this.effectiveUntilUtc,
      priceRevision: data.priceRevision.present
          ? data.priceRevision.value
          : this.priceRevision,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MenuItemPriceHistoryData(')
          ..write('id: $id, ')
          ..write('messId: $messId, ')
          ..write('menuItemId: $menuItemId, ')
          ..write('priceInPaise: $priceInPaise, ')
          ..write('effectiveFromUtc: $effectiveFromUtc, ')
          ..write('effectiveUntilUtc: $effectiveUntilUtc, ')
          ..write('priceRevision: $priceRevision, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    messId,
    menuItemId,
    priceInPaise,
    effectiveFromUtc,
    effectiveUntilUtc,
    priceRevision,
    createdAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MenuItemPriceHistoryData &&
          other.id == this.id &&
          other.messId == this.messId &&
          other.menuItemId == this.menuItemId &&
          other.priceInPaise == this.priceInPaise &&
          other.effectiveFromUtc == this.effectiveFromUtc &&
          other.effectiveUntilUtc == this.effectiveUntilUtc &&
          other.priceRevision == this.priceRevision &&
          other.createdAtUtc == this.createdAtUtc);
}

class MenuItemPriceHistoryCompanion
    extends UpdateCompanion<MenuItemPriceHistoryData> {
  final Value<String> id;
  final Value<String> messId;
  final Value<String> menuItemId;
  final Value<int> priceInPaise;
  final Value<int> effectiveFromUtc;
  final Value<int?> effectiveUntilUtc;
  final Value<int> priceRevision;
  final Value<int> createdAtUtc;
  final Value<int> rowid;
  const MenuItemPriceHistoryCompanion({
    this.id = const Value.absent(),
    this.messId = const Value.absent(),
    this.menuItemId = const Value.absent(),
    this.priceInPaise = const Value.absent(),
    this.effectiveFromUtc = const Value.absent(),
    this.effectiveUntilUtc = const Value.absent(),
    this.priceRevision = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MenuItemPriceHistoryCompanion.insert({
    required String id,
    required String messId,
    required String menuItemId,
    required int priceInPaise,
    required int effectiveFromUtc,
    this.effectiveUntilUtc = const Value.absent(),
    this.priceRevision = const Value.absent(),
    required int createdAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       messId = Value(messId),
       menuItemId = Value(menuItemId),
       priceInPaise = Value(priceInPaise),
       effectiveFromUtc = Value(effectiveFromUtc),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<MenuItemPriceHistoryData> custom({
    Expression<String>? id,
    Expression<String>? messId,
    Expression<String>? menuItemId,
    Expression<int>? priceInPaise,
    Expression<int>? effectiveFromUtc,
    Expression<int>? effectiveUntilUtc,
    Expression<int>? priceRevision,
    Expression<int>? createdAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (messId != null) 'mess_id': messId,
      if (menuItemId != null) 'menu_item_id': menuItemId,
      if (priceInPaise != null) 'price_in_paise': priceInPaise,
      if (effectiveFromUtc != null) 'effective_from_utc': effectiveFromUtc,
      if (effectiveUntilUtc != null) 'effective_until_utc': effectiveUntilUtc,
      if (priceRevision != null) 'price_revision': priceRevision,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MenuItemPriceHistoryCompanion copyWith({
    Value<String>? id,
    Value<String>? messId,
    Value<String>? menuItemId,
    Value<int>? priceInPaise,
    Value<int>? effectiveFromUtc,
    Value<int?>? effectiveUntilUtc,
    Value<int>? priceRevision,
    Value<int>? createdAtUtc,
    Value<int>? rowid,
  }) {
    return MenuItemPriceHistoryCompanion(
      id: id ?? this.id,
      messId: messId ?? this.messId,
      menuItemId: menuItemId ?? this.menuItemId,
      priceInPaise: priceInPaise ?? this.priceInPaise,
      effectiveFromUtc: effectiveFromUtc ?? this.effectiveFromUtc,
      effectiveUntilUtc: effectiveUntilUtc ?? this.effectiveUntilUtc,
      priceRevision: priceRevision ?? this.priceRevision,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (messId.present) {
      map['mess_id'] = Variable<String>(messId.value);
    }
    if (menuItemId.present) {
      map['menu_item_id'] = Variable<String>(menuItemId.value);
    }
    if (priceInPaise.present) {
      map['price_in_paise'] = Variable<int>(priceInPaise.value);
    }
    if (effectiveFromUtc.present) {
      map['effective_from_utc'] = Variable<int>(effectiveFromUtc.value);
    }
    if (effectiveUntilUtc.present) {
      map['effective_until_utc'] = Variable<int>(effectiveUntilUtc.value);
    }
    if (priceRevision.present) {
      map['price_revision'] = Variable<int>(priceRevision.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MenuItemPriceHistoryCompanion(')
          ..write('id: $id, ')
          ..write('messId: $messId, ')
          ..write('menuItemId: $menuItemId, ')
          ..write('priceInPaise: $priceInPaise, ')
          ..write('effectiveFromUtc: $effectiveFromUtc, ')
          ..write('effectiveUntilUtc: $effectiveUntilUtc, ')
          ..write('priceRevision: $priceRevision, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealPackagesTable extends MealPackages
    with TableInfo<$MealPackagesTable, MealPackage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealPackagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messIdMeta = const VerificationMeta('messId');
  @override
  late final GeneratedColumn<String> messId = GeneratedColumn<String>(
    'mess_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES messes (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _packageNameMeta = const VerificationMeta(
    'packageName',
  );
  @override
  late final GeneratedColumn<String> packageName = GeneratedColumn<String>(
    'package_name',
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _archivedAtUtcMeta = const VerificationMeta(
    'archivedAtUtc',
  );
  @override
  late final GeneratedColumn<int> archivedAtUtc = GeneratedColumn<int>(
    'archived_at_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    messId,
    packageName,
    description,
    isActive,
    createdAtUtc,
    updatedAtUtc,
    archivedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_packages';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealPackage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('mess_id')) {
      context.handle(
        _messIdMeta,
        messId.isAcceptableOrUnknown(data['mess_id']!, _messIdMeta),
      );
    } else if (isInserting) {
      context.missing(_messIdMeta);
    }
    if (data.containsKey('package_name')) {
      context.handle(
        _packageNameMeta,
        packageName.isAcceptableOrUnknown(
          data['package_name']!,
          _packageNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageNameMeta);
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
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('archived_at_utc')) {
      context.handle(
        _archivedAtUtcMeta,
        archivedAtUtc.isAcceptableOrUnknown(
          data['archived_at_utc']!,
          _archivedAtUtcMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealPackage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealPackage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      messId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mess_id'],
      )!,
      packageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      archivedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}archived_at_utc'],
      ),
    );
  }

  @override
  $MealPackagesTable createAlias(String alias) {
    return $MealPackagesTable(attachedDatabase, alias);
  }
}

class MealPackage extends DataClass implements Insertable<MealPackage> {
  final String id;
  final String messId;
  final String packageName;
  final String description;
  final bool isActive;
  final int createdAtUtc;
  final int updatedAtUtc;
  final int? archivedAtUtc;
  const MealPackage({
    required this.id,
    required this.messId,
    required this.packageName,
    required this.description,
    required this.isActive,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    this.archivedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['mess_id'] = Variable<String>(messId);
    map['package_name'] = Variable<String>(packageName);
    map['description'] = Variable<String>(description);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    if (!nullToAbsent || archivedAtUtc != null) {
      map['archived_at_utc'] = Variable<int>(archivedAtUtc);
    }
    return map;
  }

  MealPackagesCompanion toCompanion(bool nullToAbsent) {
    return MealPackagesCompanion(
      id: Value(id),
      messId: Value(messId),
      packageName: Value(packageName),
      description: Value(description),
      isActive: Value(isActive),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      archivedAtUtc: archivedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAtUtc),
    );
  }

  factory MealPackage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealPackage(
      id: serializer.fromJson<String>(json['id']),
      messId: serializer.fromJson<String>(json['messId']),
      packageName: serializer.fromJson<String>(json['packageName']),
      description: serializer.fromJson<String>(json['description']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      archivedAtUtc: serializer.fromJson<int?>(json['archivedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'messId': serializer.toJson<String>(messId),
      'packageName': serializer.toJson<String>(packageName),
      'description': serializer.toJson<String>(description),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'archivedAtUtc': serializer.toJson<int?>(archivedAtUtc),
    };
  }

  MealPackage copyWith({
    String? id,
    String? messId,
    String? packageName,
    String? description,
    bool? isActive,
    int? createdAtUtc,
    int? updatedAtUtc,
    Value<int?> archivedAtUtc = const Value.absent(),
  }) => MealPackage(
    id: id ?? this.id,
    messId: messId ?? this.messId,
    packageName: packageName ?? this.packageName,
    description: description ?? this.description,
    isActive: isActive ?? this.isActive,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    archivedAtUtc: archivedAtUtc.present
        ? archivedAtUtc.value
        : this.archivedAtUtc,
  );
  MealPackage copyWithCompanion(MealPackagesCompanion data) {
    return MealPackage(
      id: data.id.present ? data.id.value : this.id,
      messId: data.messId.present ? data.messId.value : this.messId,
      packageName: data.packageName.present
          ? data.packageName.value
          : this.packageName,
      description: data.description.present
          ? data.description.value
          : this.description,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      archivedAtUtc: data.archivedAtUtc.present
          ? data.archivedAtUtc.value
          : this.archivedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealPackage(')
          ..write('id: $id, ')
          ..write('messId: $messId, ')
          ..write('packageName: $packageName, ')
          ..write('description: $description, ')
          ..write('isActive: $isActive, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('archivedAtUtc: $archivedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    messId,
    packageName,
    description,
    isActive,
    createdAtUtc,
    updatedAtUtc,
    archivedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealPackage &&
          other.id == this.id &&
          other.messId == this.messId &&
          other.packageName == this.packageName &&
          other.description == this.description &&
          other.isActive == this.isActive &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.archivedAtUtc == this.archivedAtUtc);
}

class MealPackagesCompanion extends UpdateCompanion<MealPackage> {
  final Value<String> id;
  final Value<String> messId;
  final Value<String> packageName;
  final Value<String> description;
  final Value<bool> isActive;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<int?> archivedAtUtc;
  final Value<int> rowid;
  const MealPackagesCompanion({
    this.id = const Value.absent(),
    this.messId = const Value.absent(),
    this.packageName = const Value.absent(),
    this.description = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.archivedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealPackagesCompanion.insert({
    required String id,
    required String messId,
    required String packageName,
    this.description = const Value.absent(),
    this.isActive = const Value.absent(),
    required int createdAtUtc,
    required int updatedAtUtc,
    this.archivedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       messId = Value(messId),
       packageName = Value(packageName),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<MealPackage> custom({
    Expression<String>? id,
    Expression<String>? messId,
    Expression<String>? packageName,
    Expression<String>? description,
    Expression<bool>? isActive,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<int>? archivedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (messId != null) 'mess_id': messId,
      if (packageName != null) 'package_name': packageName,
      if (description != null) 'description': description,
      if (isActive != null) 'is_active': isActive,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (archivedAtUtc != null) 'archived_at_utc': archivedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealPackagesCompanion copyWith({
    Value<String>? id,
    Value<String>? messId,
    Value<String>? packageName,
    Value<String>? description,
    Value<bool>? isActive,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<int?>? archivedAtUtc,
    Value<int>? rowid,
  }) {
    return MealPackagesCompanion(
      id: id ?? this.id,
      messId: messId ?? this.messId,
      packageName: packageName ?? this.packageName,
      description: description ?? this.description,
      isActive: isActive ?? this.isActive,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      archivedAtUtc: archivedAtUtc ?? this.archivedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (messId.present) {
      map['mess_id'] = Variable<String>(messId.value);
    }
    if (packageName.present) {
      map['package_name'] = Variable<String>(packageName.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (archivedAtUtc.present) {
      map['archived_at_utc'] = Variable<int>(archivedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealPackagesCompanion(')
          ..write('id: $id, ')
          ..write('messId: $messId, ')
          ..write('packageName: $packageName, ')
          ..write('description: $description, ')
          ..write('isActive: $isActive, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('archivedAtUtc: $archivedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealPackageComponentsTable extends MealPackageComponents
    with TableInfo<$MealPackageComponentsTable, MealPackageComponent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealPackageComponentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _packageIdMeta = const VerificationMeta(
    'packageId',
  );
  @override
  late final GeneratedColumn<String> packageId = GeneratedColumn<String>(
    'package_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES meal_packages (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _menuItemIdMeta = const VerificationMeta(
    'menuItemId',
  );
  @override
  late final GeneratedColumn<String> menuItemId = GeneratedColumn<String>(
    'menu_item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES menu_items (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _defaultQuantityMilliMeta =
      const VerificationMeta('defaultQuantityMilli');
  @override
  late final GeneratedColumn<int> defaultQuantityMilli = GeneratedColumn<int>(
    'default_quantity_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitSnapshotMeta = const VerificationMeta(
    'unitSnapshot',
  );
  @override
  late final GeneratedColumn<String> unitSnapshot = GeneratedColumn<String>(
    'unit_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    packageId,
    menuItemId,
    defaultQuantityMilli,
    unitSnapshot,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_package_components';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealPackageComponent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('package_id')) {
      context.handle(
        _packageIdMeta,
        packageId.isAcceptableOrUnknown(data['package_id']!, _packageIdMeta),
      );
    } else if (isInserting) {
      context.missing(_packageIdMeta);
    }
    if (data.containsKey('menu_item_id')) {
      context.handle(
        _menuItemIdMeta,
        menuItemId.isAcceptableOrUnknown(
          data['menu_item_id']!,
          _menuItemIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_menuItemIdMeta);
    }
    if (data.containsKey('default_quantity_milli')) {
      context.handle(
        _defaultQuantityMilliMeta,
        defaultQuantityMilli.isAcceptableOrUnknown(
          data['default_quantity_milli']!,
          _defaultQuantityMilliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_defaultQuantityMilliMeta);
    }
    if (data.containsKey('unit_snapshot')) {
      context.handle(
        _unitSnapshotMeta,
        unitSnapshot.isAcceptableOrUnknown(
          data['unit_snapshot']!,
          _unitSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unitSnapshotMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealPackageComponent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealPackageComponent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      packageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_id'],
      )!,
      menuItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}menu_item_id'],
      )!,
      defaultQuantityMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_quantity_milli'],
      )!,
      unitSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_snapshot'],
      )!,
    );
  }

  @override
  $MealPackageComponentsTable createAlias(String alias) {
    return $MealPackageComponentsTable(attachedDatabase, alias);
  }
}

class MealPackageComponent extends DataClass
    implements Insertable<MealPackageComponent> {
  final String id;
  final String packageId;
  final String menuItemId;
  final int defaultQuantityMilli;
  final String unitSnapshot;
  const MealPackageComponent({
    required this.id,
    required this.packageId,
    required this.menuItemId,
    required this.defaultQuantityMilli,
    required this.unitSnapshot,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['package_id'] = Variable<String>(packageId);
    map['menu_item_id'] = Variable<String>(menuItemId);
    map['default_quantity_milli'] = Variable<int>(defaultQuantityMilli);
    map['unit_snapshot'] = Variable<String>(unitSnapshot);
    return map;
  }

  MealPackageComponentsCompanion toCompanion(bool nullToAbsent) {
    return MealPackageComponentsCompanion(
      id: Value(id),
      packageId: Value(packageId),
      menuItemId: Value(menuItemId),
      defaultQuantityMilli: Value(defaultQuantityMilli),
      unitSnapshot: Value(unitSnapshot),
    );
  }

  factory MealPackageComponent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealPackageComponent(
      id: serializer.fromJson<String>(json['id']),
      packageId: serializer.fromJson<String>(json['packageId']),
      menuItemId: serializer.fromJson<String>(json['menuItemId']),
      defaultQuantityMilli: serializer.fromJson<int>(
        json['defaultQuantityMilli'],
      ),
      unitSnapshot: serializer.fromJson<String>(json['unitSnapshot']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'packageId': serializer.toJson<String>(packageId),
      'menuItemId': serializer.toJson<String>(menuItemId),
      'defaultQuantityMilli': serializer.toJson<int>(defaultQuantityMilli),
      'unitSnapshot': serializer.toJson<String>(unitSnapshot),
    };
  }

  MealPackageComponent copyWith({
    String? id,
    String? packageId,
    String? menuItemId,
    int? defaultQuantityMilli,
    String? unitSnapshot,
  }) => MealPackageComponent(
    id: id ?? this.id,
    packageId: packageId ?? this.packageId,
    menuItemId: menuItemId ?? this.menuItemId,
    defaultQuantityMilli: defaultQuantityMilli ?? this.defaultQuantityMilli,
    unitSnapshot: unitSnapshot ?? this.unitSnapshot,
  );
  MealPackageComponent copyWithCompanion(MealPackageComponentsCompanion data) {
    return MealPackageComponent(
      id: data.id.present ? data.id.value : this.id,
      packageId: data.packageId.present ? data.packageId.value : this.packageId,
      menuItemId: data.menuItemId.present
          ? data.menuItemId.value
          : this.menuItemId,
      defaultQuantityMilli: data.defaultQuantityMilli.present
          ? data.defaultQuantityMilli.value
          : this.defaultQuantityMilli,
      unitSnapshot: data.unitSnapshot.present
          ? data.unitSnapshot.value
          : this.unitSnapshot,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealPackageComponent(')
          ..write('id: $id, ')
          ..write('packageId: $packageId, ')
          ..write('menuItemId: $menuItemId, ')
          ..write('defaultQuantityMilli: $defaultQuantityMilli, ')
          ..write('unitSnapshot: $unitSnapshot')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    packageId,
    menuItemId,
    defaultQuantityMilli,
    unitSnapshot,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealPackageComponent &&
          other.id == this.id &&
          other.packageId == this.packageId &&
          other.menuItemId == this.menuItemId &&
          other.defaultQuantityMilli == this.defaultQuantityMilli &&
          other.unitSnapshot == this.unitSnapshot);
}

class MealPackageComponentsCompanion
    extends UpdateCompanion<MealPackageComponent> {
  final Value<String> id;
  final Value<String> packageId;
  final Value<String> menuItemId;
  final Value<int> defaultQuantityMilli;
  final Value<String> unitSnapshot;
  final Value<int> rowid;
  const MealPackageComponentsCompanion({
    this.id = const Value.absent(),
    this.packageId = const Value.absent(),
    this.menuItemId = const Value.absent(),
    this.defaultQuantityMilli = const Value.absent(),
    this.unitSnapshot = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealPackageComponentsCompanion.insert({
    required String id,
    required String packageId,
    required String menuItemId,
    required int defaultQuantityMilli,
    required String unitSnapshot,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       packageId = Value(packageId),
       menuItemId = Value(menuItemId),
       defaultQuantityMilli = Value(defaultQuantityMilli),
       unitSnapshot = Value(unitSnapshot);
  static Insertable<MealPackageComponent> custom({
    Expression<String>? id,
    Expression<String>? packageId,
    Expression<String>? menuItemId,
    Expression<int>? defaultQuantityMilli,
    Expression<String>? unitSnapshot,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (packageId != null) 'package_id': packageId,
      if (menuItemId != null) 'menu_item_id': menuItemId,
      if (defaultQuantityMilli != null)
        'default_quantity_milli': defaultQuantityMilli,
      if (unitSnapshot != null) 'unit_snapshot': unitSnapshot,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealPackageComponentsCompanion copyWith({
    Value<String>? id,
    Value<String>? packageId,
    Value<String>? menuItemId,
    Value<int>? defaultQuantityMilli,
    Value<String>? unitSnapshot,
    Value<int>? rowid,
  }) {
    return MealPackageComponentsCompanion(
      id: id ?? this.id,
      packageId: packageId ?? this.packageId,
      menuItemId: menuItemId ?? this.menuItemId,
      defaultQuantityMilli: defaultQuantityMilli ?? this.defaultQuantityMilli,
      unitSnapshot: unitSnapshot ?? this.unitSnapshot,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (packageId.present) {
      map['package_id'] = Variable<String>(packageId.value);
    }
    if (menuItemId.present) {
      map['menu_item_id'] = Variable<String>(menuItemId.value);
    }
    if (defaultQuantityMilli.present) {
      map['default_quantity_milli'] = Variable<int>(defaultQuantityMilli.value);
    }
    if (unitSnapshot.present) {
      map['unit_snapshot'] = Variable<String>(unitSnapshot.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealPackageComponentsCompanion(')
          ..write('id: $id, ')
          ..write('packageId: $packageId, ')
          ..write('menuItemId: $menuItemId, ')
          ..write('defaultQuantityMilli: $defaultQuantityMilli, ')
          ..write('unitSnapshot: $unitSnapshot, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealPackagePriceHistoryTable extends MealPackagePriceHistory
    with TableInfo<$MealPackagePriceHistoryTable, MealPackagePriceHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealPackagePriceHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messIdMeta = const VerificationMeta('messId');
  @override
  late final GeneratedColumn<String> messId = GeneratedColumn<String>(
    'mess_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES messes (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _packageIdMeta = const VerificationMeta(
    'packageId',
  );
  @override
  late final GeneratedColumn<String> packageId = GeneratedColumn<String>(
    'package_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES meal_packages (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _priceInPaiseMeta = const VerificationMeta(
    'priceInPaise',
  );
  @override
  late final GeneratedColumn<int> priceInPaise = GeneratedColumn<int>(
    'price_in_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _effectiveFromUtcMeta = const VerificationMeta(
    'effectiveFromUtc',
  );
  @override
  late final GeneratedColumn<int> effectiveFromUtc = GeneratedColumn<int>(
    'effective_from_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _effectiveUntilUtcMeta = const VerificationMeta(
    'effectiveUntilUtc',
  );
  @override
  late final GeneratedColumn<int> effectiveUntilUtc = GeneratedColumn<int>(
    'effective_until_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priceRevisionMeta = const VerificationMeta(
    'priceRevision',
  );
  @override
  late final GeneratedColumn<int> priceRevision = GeneratedColumn<int>(
    'price_revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    messId,
    packageId,
    priceInPaise,
    effectiveFromUtc,
    effectiveUntilUtc,
    priceRevision,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_package_price_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealPackagePriceHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('mess_id')) {
      context.handle(
        _messIdMeta,
        messId.isAcceptableOrUnknown(data['mess_id']!, _messIdMeta),
      );
    } else if (isInserting) {
      context.missing(_messIdMeta);
    }
    if (data.containsKey('package_id')) {
      context.handle(
        _packageIdMeta,
        packageId.isAcceptableOrUnknown(data['package_id']!, _packageIdMeta),
      );
    } else if (isInserting) {
      context.missing(_packageIdMeta);
    }
    if (data.containsKey('price_in_paise')) {
      context.handle(
        _priceInPaiseMeta,
        priceInPaise.isAcceptableOrUnknown(
          data['price_in_paise']!,
          _priceInPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_priceInPaiseMeta);
    }
    if (data.containsKey('effective_from_utc')) {
      context.handle(
        _effectiveFromUtcMeta,
        effectiveFromUtc.isAcceptableOrUnknown(
          data['effective_from_utc']!,
          _effectiveFromUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_effectiveFromUtcMeta);
    }
    if (data.containsKey('effective_until_utc')) {
      context.handle(
        _effectiveUntilUtcMeta,
        effectiveUntilUtc.isAcceptableOrUnknown(
          data['effective_until_utc']!,
          _effectiveUntilUtcMeta,
        ),
      );
    }
    if (data.containsKey('price_revision')) {
      context.handle(
        _priceRevisionMeta,
        priceRevision.isAcceptableOrUnknown(
          data['price_revision']!,
          _priceRevisionMeta,
        ),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealPackagePriceHistoryData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealPackagePriceHistoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      messId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mess_id'],
      )!,
      packageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_id'],
      )!,
      priceInPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_in_paise'],
      )!,
      effectiveFromUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}effective_from_utc'],
      )!,
      effectiveUntilUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}effective_until_utc'],
      ),
      priceRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_revision'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $MealPackagePriceHistoryTable createAlias(String alias) {
    return $MealPackagePriceHistoryTable(attachedDatabase, alias);
  }
}

class MealPackagePriceHistoryData extends DataClass
    implements Insertable<MealPackagePriceHistoryData> {
  final String id;
  final String messId;
  final String packageId;
  final int priceInPaise;
  final int effectiveFromUtc;
  final int? effectiveUntilUtc;
  final int priceRevision;
  final int createdAtUtc;
  const MealPackagePriceHistoryData({
    required this.id,
    required this.messId,
    required this.packageId,
    required this.priceInPaise,
    required this.effectiveFromUtc,
    this.effectiveUntilUtc,
    required this.priceRevision,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['mess_id'] = Variable<String>(messId);
    map['package_id'] = Variable<String>(packageId);
    map['price_in_paise'] = Variable<int>(priceInPaise);
    map['effective_from_utc'] = Variable<int>(effectiveFromUtc);
    if (!nullToAbsent || effectiveUntilUtc != null) {
      map['effective_until_utc'] = Variable<int>(effectiveUntilUtc);
    }
    map['price_revision'] = Variable<int>(priceRevision);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    return map;
  }

  MealPackagePriceHistoryCompanion toCompanion(bool nullToAbsent) {
    return MealPackagePriceHistoryCompanion(
      id: Value(id),
      messId: Value(messId),
      packageId: Value(packageId),
      priceInPaise: Value(priceInPaise),
      effectiveFromUtc: Value(effectiveFromUtc),
      effectiveUntilUtc: effectiveUntilUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(effectiveUntilUtc),
      priceRevision: Value(priceRevision),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory MealPackagePriceHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealPackagePriceHistoryData(
      id: serializer.fromJson<String>(json['id']),
      messId: serializer.fromJson<String>(json['messId']),
      packageId: serializer.fromJson<String>(json['packageId']),
      priceInPaise: serializer.fromJson<int>(json['priceInPaise']),
      effectiveFromUtc: serializer.fromJson<int>(json['effectiveFromUtc']),
      effectiveUntilUtc: serializer.fromJson<int?>(json['effectiveUntilUtc']),
      priceRevision: serializer.fromJson<int>(json['priceRevision']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'messId': serializer.toJson<String>(messId),
      'packageId': serializer.toJson<String>(packageId),
      'priceInPaise': serializer.toJson<int>(priceInPaise),
      'effectiveFromUtc': serializer.toJson<int>(effectiveFromUtc),
      'effectiveUntilUtc': serializer.toJson<int?>(effectiveUntilUtc),
      'priceRevision': serializer.toJson<int>(priceRevision),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
    };
  }

  MealPackagePriceHistoryData copyWith({
    String? id,
    String? messId,
    String? packageId,
    int? priceInPaise,
    int? effectiveFromUtc,
    Value<int?> effectiveUntilUtc = const Value.absent(),
    int? priceRevision,
    int? createdAtUtc,
  }) => MealPackagePriceHistoryData(
    id: id ?? this.id,
    messId: messId ?? this.messId,
    packageId: packageId ?? this.packageId,
    priceInPaise: priceInPaise ?? this.priceInPaise,
    effectiveFromUtc: effectiveFromUtc ?? this.effectiveFromUtc,
    effectiveUntilUtc: effectiveUntilUtc.present
        ? effectiveUntilUtc.value
        : this.effectiveUntilUtc,
    priceRevision: priceRevision ?? this.priceRevision,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  MealPackagePriceHistoryData copyWithCompanion(
    MealPackagePriceHistoryCompanion data,
  ) {
    return MealPackagePriceHistoryData(
      id: data.id.present ? data.id.value : this.id,
      messId: data.messId.present ? data.messId.value : this.messId,
      packageId: data.packageId.present ? data.packageId.value : this.packageId,
      priceInPaise: data.priceInPaise.present
          ? data.priceInPaise.value
          : this.priceInPaise,
      effectiveFromUtc: data.effectiveFromUtc.present
          ? data.effectiveFromUtc.value
          : this.effectiveFromUtc,
      effectiveUntilUtc: data.effectiveUntilUtc.present
          ? data.effectiveUntilUtc.value
          : this.effectiveUntilUtc,
      priceRevision: data.priceRevision.present
          ? data.priceRevision.value
          : this.priceRevision,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealPackagePriceHistoryData(')
          ..write('id: $id, ')
          ..write('messId: $messId, ')
          ..write('packageId: $packageId, ')
          ..write('priceInPaise: $priceInPaise, ')
          ..write('effectiveFromUtc: $effectiveFromUtc, ')
          ..write('effectiveUntilUtc: $effectiveUntilUtc, ')
          ..write('priceRevision: $priceRevision, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    messId,
    packageId,
    priceInPaise,
    effectiveFromUtc,
    effectiveUntilUtc,
    priceRevision,
    createdAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealPackagePriceHistoryData &&
          other.id == this.id &&
          other.messId == this.messId &&
          other.packageId == this.packageId &&
          other.priceInPaise == this.priceInPaise &&
          other.effectiveFromUtc == this.effectiveFromUtc &&
          other.effectiveUntilUtc == this.effectiveUntilUtc &&
          other.priceRevision == this.priceRevision &&
          other.createdAtUtc == this.createdAtUtc);
}

class MealPackagePriceHistoryCompanion
    extends UpdateCompanion<MealPackagePriceHistoryData> {
  final Value<String> id;
  final Value<String> messId;
  final Value<String> packageId;
  final Value<int> priceInPaise;
  final Value<int> effectiveFromUtc;
  final Value<int?> effectiveUntilUtc;
  final Value<int> priceRevision;
  final Value<int> createdAtUtc;
  final Value<int> rowid;
  const MealPackagePriceHistoryCompanion({
    this.id = const Value.absent(),
    this.messId = const Value.absent(),
    this.packageId = const Value.absent(),
    this.priceInPaise = const Value.absent(),
    this.effectiveFromUtc = const Value.absent(),
    this.effectiveUntilUtc = const Value.absent(),
    this.priceRevision = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealPackagePriceHistoryCompanion.insert({
    required String id,
    required String messId,
    required String packageId,
    required int priceInPaise,
    required int effectiveFromUtc,
    this.effectiveUntilUtc = const Value.absent(),
    this.priceRevision = const Value.absent(),
    required int createdAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       messId = Value(messId),
       packageId = Value(packageId),
       priceInPaise = Value(priceInPaise),
       effectiveFromUtc = Value(effectiveFromUtc),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<MealPackagePriceHistoryData> custom({
    Expression<String>? id,
    Expression<String>? messId,
    Expression<String>? packageId,
    Expression<int>? priceInPaise,
    Expression<int>? effectiveFromUtc,
    Expression<int>? effectiveUntilUtc,
    Expression<int>? priceRevision,
    Expression<int>? createdAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (messId != null) 'mess_id': messId,
      if (packageId != null) 'package_id': packageId,
      if (priceInPaise != null) 'price_in_paise': priceInPaise,
      if (effectiveFromUtc != null) 'effective_from_utc': effectiveFromUtc,
      if (effectiveUntilUtc != null) 'effective_until_utc': effectiveUntilUtc,
      if (priceRevision != null) 'price_revision': priceRevision,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealPackagePriceHistoryCompanion copyWith({
    Value<String>? id,
    Value<String>? messId,
    Value<String>? packageId,
    Value<int>? priceInPaise,
    Value<int>? effectiveFromUtc,
    Value<int?>? effectiveUntilUtc,
    Value<int>? priceRevision,
    Value<int>? createdAtUtc,
    Value<int>? rowid,
  }) {
    return MealPackagePriceHistoryCompanion(
      id: id ?? this.id,
      messId: messId ?? this.messId,
      packageId: packageId ?? this.packageId,
      priceInPaise: priceInPaise ?? this.priceInPaise,
      effectiveFromUtc: effectiveFromUtc ?? this.effectiveFromUtc,
      effectiveUntilUtc: effectiveUntilUtc ?? this.effectiveUntilUtc,
      priceRevision: priceRevision ?? this.priceRevision,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (messId.present) {
      map['mess_id'] = Variable<String>(messId.value);
    }
    if (packageId.present) {
      map['package_id'] = Variable<String>(packageId.value);
    }
    if (priceInPaise.present) {
      map['price_in_paise'] = Variable<int>(priceInPaise.value);
    }
    if (effectiveFromUtc.present) {
      map['effective_from_utc'] = Variable<int>(effectiveFromUtc.value);
    }
    if (effectiveUntilUtc.present) {
      map['effective_until_utc'] = Variable<int>(effectiveUntilUtc.value);
    }
    if (priceRevision.present) {
      map['price_revision'] = Variable<int>(priceRevision.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealPackagePriceHistoryCompanion(')
          ..write('id: $id, ')
          ..write('messId: $messId, ')
          ..write('packageId: $packageId, ')
          ..write('priceInPaise: $priceInPaise, ')
          ..write('effectiveFromUtc: $effectiveFromUtc, ')
          ..write('effectiveUntilUtc: $effectiveUntilUtc, ')
          ..write('priceRevision: $priceRevision, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealSessionsTable extends MealSessions
    with TableInfo<$MealSessionsTable, MealSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _displayOrderMeta = const VerificationMeta(
    'displayOrder',
  );
  @override
  late final GeneratedColumn<int> displayOrder = GeneratedColumn<int>(
    'display_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isDefaultMeta = const VerificationMeta(
    'isDefault',
  );
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
    'is_default',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_default" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    displayOrder,
    isDefault,
    isArchived,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('display_order')) {
      context.handle(
        _displayOrderMeta,
        displayOrder.isAcceptableOrUnknown(
          data['display_order']!,
          _displayOrderMeta,
        ),
      );
    }
    if (data.containsKey('is_default')) {
      context.handle(
        _isDefaultMeta,
        isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      displayOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}display_order'],
      )!,
      isDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_default'],
      )!,
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $MealSessionsTable createAlias(String alias) {
    return $MealSessionsTable(attachedDatabase, alias);
  }
}

class MealSession extends DataClass implements Insertable<MealSession> {
  final String id;
  final String name;
  final int displayOrder;
  final bool isDefault;
  final bool isArchived;
  final int createdAtUtc;
  const MealSession({
    required this.id,
    required this.name,
    required this.displayOrder,
    required this.isDefault,
    required this.isArchived,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['display_order'] = Variable<int>(displayOrder);
    map['is_default'] = Variable<bool>(isDefault);
    map['is_archived'] = Variable<bool>(isArchived);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    return map;
  }

  MealSessionsCompanion toCompanion(bool nullToAbsent) {
    return MealSessionsCompanion(
      id: Value(id),
      name: Value(name),
      displayOrder: Value(displayOrder),
      isDefault: Value(isDefault),
      isArchived: Value(isArchived),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory MealSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealSession(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      displayOrder: serializer.fromJson<int>(json['displayOrder']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'displayOrder': serializer.toJson<int>(displayOrder),
      'isDefault': serializer.toJson<bool>(isDefault),
      'isArchived': serializer.toJson<bool>(isArchived),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
    };
  }

  MealSession copyWith({
    String? id,
    String? name,
    int? displayOrder,
    bool? isDefault,
    bool? isArchived,
    int? createdAtUtc,
  }) => MealSession(
    id: id ?? this.id,
    name: name ?? this.name,
    displayOrder: displayOrder ?? this.displayOrder,
    isDefault: isDefault ?? this.isDefault,
    isArchived: isArchived ?? this.isArchived,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  MealSession copyWithCompanion(MealSessionsCompanion data) {
    return MealSession(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      displayOrder: data.displayOrder.present
          ? data.displayOrder.value
          : this.displayOrder,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealSession(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('displayOrder: $displayOrder, ')
          ..write('isDefault: $isDefault, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, displayOrder, isDefault, isArchived, createdAtUtc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealSession &&
          other.id == this.id &&
          other.name == this.name &&
          other.displayOrder == this.displayOrder &&
          other.isDefault == this.isDefault &&
          other.isArchived == this.isArchived &&
          other.createdAtUtc == this.createdAtUtc);
}

class MealSessionsCompanion extends UpdateCompanion<MealSession> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> displayOrder;
  final Value<bool> isDefault;
  final Value<bool> isArchived;
  final Value<int> createdAtUtc;
  final Value<int> rowid;
  const MealSessionsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.displayOrder = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealSessionsCompanion.insert({
    required String id,
    required String name,
    this.displayOrder = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.isArchived = const Value.absent(),
    required int createdAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<MealSession> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? displayOrder,
    Expression<bool>? isDefault,
    Expression<bool>? isArchived,
    Expression<int>? createdAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (displayOrder != null) 'display_order': displayOrder,
      if (isDefault != null) 'is_default': isDefault,
      if (isArchived != null) 'is_archived': isArchived,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? displayOrder,
    Value<bool>? isDefault,
    Value<bool>? isArchived,
    Value<int>? createdAtUtc,
    Value<int>? rowid,
  }) {
    return MealSessionsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      displayOrder: displayOrder ?? this.displayOrder,
      isDefault: isDefault ?? this.isDefault,
      isArchived: isArchived ?? this.isArchived,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (displayOrder.present) {
      map['display_order'] = Variable<int>(displayOrder.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealSessionsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('displayOrder: $displayOrder, ')
          ..write('isDefault: $isDefault, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ConsumptionTransactionsTable extends ConsumptionTransactions
    with TableInfo<$ConsumptionTransactionsTable, ConsumptionTransaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConsumptionTransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messIdMeta = const VerificationMeta('messId');
  @override
  late final GeneratedColumn<String> messId = GeneratedColumn<String>(
    'mess_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES messes (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _transactionTypeMeta = const VerificationMeta(
    'transactionType',
  );
  @override
  late final GeneratedColumn<String> transactionType = GeneratedColumn<String>(
    'transaction_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _menuItemIdMeta = const VerificationMeta(
    'menuItemId',
  );
  @override
  late final GeneratedColumn<String> menuItemId = GeneratedColumn<String>(
    'menu_item_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES menu_items (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _mealPackageIdMeta = const VerificationMeta(
    'mealPackageId',
  );
  @override
  late final GeneratedColumn<String> mealPackageId = GeneratedColumn<String>(
    'meal_package_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES meal_packages (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _mealSessionIdMeta = const VerificationMeta(
    'mealSessionId',
  );
  @override
  late final GeneratedColumn<String> mealSessionId = GeneratedColumn<String>(
    'meal_session_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES meal_sessions (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _mealSessionNameSnapshotMeta =
      const VerificationMeta('mealSessionNameSnapshot');
  @override
  late final GeneratedColumn<String> mealSessionNameSnapshot =
      GeneratedColumn<String>(
        'meal_session_name_snapshot',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _itemNameSnapshotMeta = const VerificationMeta(
    'itemNameSnapshot',
  );
  @override
  late final GeneratedColumn<String> itemNameSnapshot = GeneratedColumn<String>(
    'item_name_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryNameSnapshotMeta =
      const VerificationMeta('categoryNameSnapshot');
  @override
  late final GeneratedColumn<String> categoryNameSnapshot =
      GeneratedColumn<String>(
        'category_name_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _packageNameSnapshotMeta =
      const VerificationMeta('packageNameSnapshot');
  @override
  late final GeneratedColumn<String> packageNameSnapshot =
      GeneratedColumn<String>(
        'package_name_snapshot',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _quantityMilliMeta = const VerificationMeta(
    'quantityMilli',
  );
  @override
  late final GeneratedColumn<int> quantityMilli = GeneratedColumn<int>(
    'quantity_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitSnapshotMeta = const VerificationMeta(
    'unitSnapshot',
  );
  @override
  late final GeneratedColumn<String> unitSnapshot = GeneratedColumn<String>(
    'unit_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitPricePaiseMeta = const VerificationMeta(
    'unitPricePaise',
  );
  @override
  late final GeneratedColumn<int> unitPricePaise = GeneratedColumn<int>(
    'unit_price_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalPricePaiseMeta = const VerificationMeta(
    'totalPricePaise',
  );
  @override
  late final GeneratedColumn<int> totalPricePaise = GeneratedColumn<int>(
    'total_price_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceSourceMeta = const VerificationMeta(
    'priceSource',
  );
  @override
  late final GeneratedColumn<String> priceSource = GeneratedColumn<String>(
    'price_source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceRevisionMeta = const VerificationMeta(
    'priceRevision',
  );
  @override
  late final GeneratedColumn<int> priceRevision = GeneratedColumn<int>(
    'price_revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _consumedAtUtcMeta = const VerificationMeta(
    'consumedAtUtc',
  );
  @override
  late final GeneratedColumn<int> consumedAtUtc = GeneratedColumn<int>(
    'consumed_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localTimezoneMeta = const VerificationMeta(
    'localTimezone',
  );
  @override
  late final GeneratedColumn<String> localTimezone = GeneratedColumn<String>(
    'local_timezone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Asia/Kolkata'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _transactionStatusMeta = const VerificationMeta(
    'transactionStatus',
  );
  @override
  late final GeneratedColumn<String> transactionStatus =
      GeneratedColumn<String>(
        'transaction_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('ACTIVE'),
      );
  static const VerificationMeta _supersededByTransactionIdMeta =
      const VerificationMeta('supersededByTransactionId');
  @override
  late final GeneratedColumn<String> supersededByTransactionId =
      GeneratedColumn<String>(
        'superseded_by_transaction_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _correctionReasonMeta = const VerificationMeta(
    'correctionReason',
  );
  @override
  late final GeneratedColumn<String> correctionReason = GeneratedColumn<String>(
    'correction_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _importStatusMeta = const VerificationMeta(
    'importStatus',
  );
  @override
  late final GeneratedColumn<String> importStatus = GeneratedColumn<String>(
    'import_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('LOCAL'),
  );
  static const VerificationMeta _idempotencyKeyMeta = const VerificationMeta(
    'idempotencyKey',
  );
  @override
  late final GeneratedColumn<String> idempotencyKey = GeneratedColumn<String>(
    'idempotency_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    messId,
    transactionType,
    menuItemId,
    mealPackageId,
    mealSessionId,
    mealSessionNameSnapshot,
    itemNameSnapshot,
    categoryNameSnapshot,
    packageNameSnapshot,
    quantityMilli,
    unitSnapshot,
    unitPricePaise,
    totalPricePaise,
    priceSource,
    priceRevision,
    consumedAtUtc,
    localTimezone,
    notes,
    transactionStatus,
    supersededByTransactionId,
    correctionReason,
    importStatus,
    idempotencyKey,
    createdAtUtc,
    updatedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'consumption_transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConsumptionTransaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('mess_id')) {
      context.handle(
        _messIdMeta,
        messId.isAcceptableOrUnknown(data['mess_id']!, _messIdMeta),
      );
    } else if (isInserting) {
      context.missing(_messIdMeta);
    }
    if (data.containsKey('transaction_type')) {
      context.handle(
        _transactionTypeMeta,
        transactionType.isAcceptableOrUnknown(
          data['transaction_type']!,
          _transactionTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionTypeMeta);
    }
    if (data.containsKey('menu_item_id')) {
      context.handle(
        _menuItemIdMeta,
        menuItemId.isAcceptableOrUnknown(
          data['menu_item_id']!,
          _menuItemIdMeta,
        ),
      );
    }
    if (data.containsKey('meal_package_id')) {
      context.handle(
        _mealPackageIdMeta,
        mealPackageId.isAcceptableOrUnknown(
          data['meal_package_id']!,
          _mealPackageIdMeta,
        ),
      );
    }
    if (data.containsKey('meal_session_id')) {
      context.handle(
        _mealSessionIdMeta,
        mealSessionId.isAcceptableOrUnknown(
          data['meal_session_id']!,
          _mealSessionIdMeta,
        ),
      );
    }
    if (data.containsKey('meal_session_name_snapshot')) {
      context.handle(
        _mealSessionNameSnapshotMeta,
        mealSessionNameSnapshot.isAcceptableOrUnknown(
          data['meal_session_name_snapshot']!,
          _mealSessionNameSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('item_name_snapshot')) {
      context.handle(
        _itemNameSnapshotMeta,
        itemNameSnapshot.isAcceptableOrUnknown(
          data['item_name_snapshot']!,
          _itemNameSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_itemNameSnapshotMeta);
    }
    if (data.containsKey('category_name_snapshot')) {
      context.handle(
        _categoryNameSnapshotMeta,
        categoryNameSnapshot.isAcceptableOrUnknown(
          data['category_name_snapshot']!,
          _categoryNameSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('package_name_snapshot')) {
      context.handle(
        _packageNameSnapshotMeta,
        packageNameSnapshot.isAcceptableOrUnknown(
          data['package_name_snapshot']!,
          _packageNameSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('quantity_milli')) {
      context.handle(
        _quantityMilliMeta,
        quantityMilli.isAcceptableOrUnknown(
          data['quantity_milli']!,
          _quantityMilliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_quantityMilliMeta);
    }
    if (data.containsKey('unit_snapshot')) {
      context.handle(
        _unitSnapshotMeta,
        unitSnapshot.isAcceptableOrUnknown(
          data['unit_snapshot']!,
          _unitSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unitSnapshotMeta);
    }
    if (data.containsKey('unit_price_paise')) {
      context.handle(
        _unitPricePaiseMeta,
        unitPricePaise.isAcceptableOrUnknown(
          data['unit_price_paise']!,
          _unitPricePaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unitPricePaiseMeta);
    }
    if (data.containsKey('total_price_paise')) {
      context.handle(
        _totalPricePaiseMeta,
        totalPricePaise.isAcceptableOrUnknown(
          data['total_price_paise']!,
          _totalPricePaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalPricePaiseMeta);
    }
    if (data.containsKey('price_source')) {
      context.handle(
        _priceSourceMeta,
        priceSource.isAcceptableOrUnknown(
          data['price_source']!,
          _priceSourceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_priceSourceMeta);
    }
    if (data.containsKey('price_revision')) {
      context.handle(
        _priceRevisionMeta,
        priceRevision.isAcceptableOrUnknown(
          data['price_revision']!,
          _priceRevisionMeta,
        ),
      );
    }
    if (data.containsKey('consumed_at_utc')) {
      context.handle(
        _consumedAtUtcMeta,
        consumedAtUtc.isAcceptableOrUnknown(
          data['consumed_at_utc']!,
          _consumedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_consumedAtUtcMeta);
    }
    if (data.containsKey('local_timezone')) {
      context.handle(
        _localTimezoneMeta,
        localTimezone.isAcceptableOrUnknown(
          data['local_timezone']!,
          _localTimezoneMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('transaction_status')) {
      context.handle(
        _transactionStatusMeta,
        transactionStatus.isAcceptableOrUnknown(
          data['transaction_status']!,
          _transactionStatusMeta,
        ),
      );
    }
    if (data.containsKey('superseded_by_transaction_id')) {
      context.handle(
        _supersededByTransactionIdMeta,
        supersededByTransactionId.isAcceptableOrUnknown(
          data['superseded_by_transaction_id']!,
          _supersededByTransactionIdMeta,
        ),
      );
    }
    if (data.containsKey('correction_reason')) {
      context.handle(
        _correctionReasonMeta,
        correctionReason.isAcceptableOrUnknown(
          data['correction_reason']!,
          _correctionReasonMeta,
        ),
      );
    }
    if (data.containsKey('import_status')) {
      context.handle(
        _importStatusMeta,
        importStatus.isAcceptableOrUnknown(
          data['import_status']!,
          _importStatusMeta,
        ),
      );
    }
    if (data.containsKey('idempotency_key')) {
      context.handle(
        _idempotencyKeyMeta,
        idempotencyKey.isAcceptableOrUnknown(
          data['idempotency_key']!,
          _idempotencyKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idempotencyKeyMeta);
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ConsumptionTransaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConsumptionTransaction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      messId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mess_id'],
      )!,
      transactionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_type'],
      )!,
      menuItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}menu_item_id'],
      ),
      mealPackageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_package_id'],
      ),
      mealSessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_session_id'],
      ),
      mealSessionNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_session_name_snapshot'],
      ),
      itemNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name_snapshot'],
      )!,
      categoryNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_name_snapshot'],
      )!,
      packageNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_name_snapshot'],
      ),
      quantityMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity_milli'],
      )!,
      unitSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_snapshot'],
      )!,
      unitPricePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unit_price_paise'],
      )!,
      totalPricePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_price_paise'],
      )!,
      priceSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}price_source'],
      )!,
      priceRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_revision'],
      )!,
      consumedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}consumed_at_utc'],
      )!,
      localTimezone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_timezone'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      transactionStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_status'],
      )!,
      supersededByTransactionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}superseded_by_transaction_id'],
      ),
      correctionReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}correction_reason'],
      ),
      importStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}import_status'],
      )!,
      idempotencyKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}idempotency_key'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
    );
  }

  @override
  $ConsumptionTransactionsTable createAlias(String alias) {
    return $ConsumptionTransactionsTable(attachedDatabase, alias);
  }
}

class ConsumptionTransaction extends DataClass
    implements Insertable<ConsumptionTransaction> {
  final String id;
  final String messId;
  final String transactionType;
  final String? menuItemId;
  final String? mealPackageId;
  final String? mealSessionId;
  final String? mealSessionNameSnapshot;
  final String itemNameSnapshot;
  final String categoryNameSnapshot;
  final String? packageNameSnapshot;
  final int quantityMilli;
  final String unitSnapshot;
  final int unitPricePaise;
  final int totalPricePaise;
  final String priceSource;
  final int priceRevision;
  final int consumedAtUtc;
  final String localTimezone;
  final String notes;
  final String transactionStatus;
  final String? supersededByTransactionId;
  final String? correctionReason;
  final String importStatus;
  final String idempotencyKey;
  final int createdAtUtc;
  final int updatedAtUtc;
  const ConsumptionTransaction({
    required this.id,
    required this.messId,
    required this.transactionType,
    this.menuItemId,
    this.mealPackageId,
    this.mealSessionId,
    this.mealSessionNameSnapshot,
    required this.itemNameSnapshot,
    required this.categoryNameSnapshot,
    this.packageNameSnapshot,
    required this.quantityMilli,
    required this.unitSnapshot,
    required this.unitPricePaise,
    required this.totalPricePaise,
    required this.priceSource,
    required this.priceRevision,
    required this.consumedAtUtc,
    required this.localTimezone,
    required this.notes,
    required this.transactionStatus,
    this.supersededByTransactionId,
    this.correctionReason,
    required this.importStatus,
    required this.idempotencyKey,
    required this.createdAtUtc,
    required this.updatedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['mess_id'] = Variable<String>(messId);
    map['transaction_type'] = Variable<String>(transactionType);
    if (!nullToAbsent || menuItemId != null) {
      map['menu_item_id'] = Variable<String>(menuItemId);
    }
    if (!nullToAbsent || mealPackageId != null) {
      map['meal_package_id'] = Variable<String>(mealPackageId);
    }
    if (!nullToAbsent || mealSessionId != null) {
      map['meal_session_id'] = Variable<String>(mealSessionId);
    }
    if (!nullToAbsent || mealSessionNameSnapshot != null) {
      map['meal_session_name_snapshot'] = Variable<String>(
        mealSessionNameSnapshot,
      );
    }
    map['item_name_snapshot'] = Variable<String>(itemNameSnapshot);
    map['category_name_snapshot'] = Variable<String>(categoryNameSnapshot);
    if (!nullToAbsent || packageNameSnapshot != null) {
      map['package_name_snapshot'] = Variable<String>(packageNameSnapshot);
    }
    map['quantity_milli'] = Variable<int>(quantityMilli);
    map['unit_snapshot'] = Variable<String>(unitSnapshot);
    map['unit_price_paise'] = Variable<int>(unitPricePaise);
    map['total_price_paise'] = Variable<int>(totalPricePaise);
    map['price_source'] = Variable<String>(priceSource);
    map['price_revision'] = Variable<int>(priceRevision);
    map['consumed_at_utc'] = Variable<int>(consumedAtUtc);
    map['local_timezone'] = Variable<String>(localTimezone);
    map['notes'] = Variable<String>(notes);
    map['transaction_status'] = Variable<String>(transactionStatus);
    if (!nullToAbsent || supersededByTransactionId != null) {
      map['superseded_by_transaction_id'] = Variable<String>(
        supersededByTransactionId,
      );
    }
    if (!nullToAbsent || correctionReason != null) {
      map['correction_reason'] = Variable<String>(correctionReason);
    }
    map['import_status'] = Variable<String>(importStatus);
    map['idempotency_key'] = Variable<String>(idempotencyKey);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    return map;
  }

  ConsumptionTransactionsCompanion toCompanion(bool nullToAbsent) {
    return ConsumptionTransactionsCompanion(
      id: Value(id),
      messId: Value(messId),
      transactionType: Value(transactionType),
      menuItemId: menuItemId == null && nullToAbsent
          ? const Value.absent()
          : Value(menuItemId),
      mealPackageId: mealPackageId == null && nullToAbsent
          ? const Value.absent()
          : Value(mealPackageId),
      mealSessionId: mealSessionId == null && nullToAbsent
          ? const Value.absent()
          : Value(mealSessionId),
      mealSessionNameSnapshot: mealSessionNameSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(mealSessionNameSnapshot),
      itemNameSnapshot: Value(itemNameSnapshot),
      categoryNameSnapshot: Value(categoryNameSnapshot),
      packageNameSnapshot: packageNameSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(packageNameSnapshot),
      quantityMilli: Value(quantityMilli),
      unitSnapshot: Value(unitSnapshot),
      unitPricePaise: Value(unitPricePaise),
      totalPricePaise: Value(totalPricePaise),
      priceSource: Value(priceSource),
      priceRevision: Value(priceRevision),
      consumedAtUtc: Value(consumedAtUtc),
      localTimezone: Value(localTimezone),
      notes: Value(notes),
      transactionStatus: Value(transactionStatus),
      supersededByTransactionId:
          supersededByTransactionId == null && nullToAbsent
          ? const Value.absent()
          : Value(supersededByTransactionId),
      correctionReason: correctionReason == null && nullToAbsent
          ? const Value.absent()
          : Value(correctionReason),
      importStatus: Value(importStatus),
      idempotencyKey: Value(idempotencyKey),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
    );
  }

  factory ConsumptionTransaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConsumptionTransaction(
      id: serializer.fromJson<String>(json['id']),
      messId: serializer.fromJson<String>(json['messId']),
      transactionType: serializer.fromJson<String>(json['transactionType']),
      menuItemId: serializer.fromJson<String?>(json['menuItemId']),
      mealPackageId: serializer.fromJson<String?>(json['mealPackageId']),
      mealSessionId: serializer.fromJson<String?>(json['mealSessionId']),
      mealSessionNameSnapshot: serializer.fromJson<String?>(
        json['mealSessionNameSnapshot'],
      ),
      itemNameSnapshot: serializer.fromJson<String>(json['itemNameSnapshot']),
      categoryNameSnapshot: serializer.fromJson<String>(
        json['categoryNameSnapshot'],
      ),
      packageNameSnapshot: serializer.fromJson<String?>(
        json['packageNameSnapshot'],
      ),
      quantityMilli: serializer.fromJson<int>(json['quantityMilli']),
      unitSnapshot: serializer.fromJson<String>(json['unitSnapshot']),
      unitPricePaise: serializer.fromJson<int>(json['unitPricePaise']),
      totalPricePaise: serializer.fromJson<int>(json['totalPricePaise']),
      priceSource: serializer.fromJson<String>(json['priceSource']),
      priceRevision: serializer.fromJson<int>(json['priceRevision']),
      consumedAtUtc: serializer.fromJson<int>(json['consumedAtUtc']),
      localTimezone: serializer.fromJson<String>(json['localTimezone']),
      notes: serializer.fromJson<String>(json['notes']),
      transactionStatus: serializer.fromJson<String>(json['transactionStatus']),
      supersededByTransactionId: serializer.fromJson<String?>(
        json['supersededByTransactionId'],
      ),
      correctionReason: serializer.fromJson<String?>(json['correctionReason']),
      importStatus: serializer.fromJson<String>(json['importStatus']),
      idempotencyKey: serializer.fromJson<String>(json['idempotencyKey']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'messId': serializer.toJson<String>(messId),
      'transactionType': serializer.toJson<String>(transactionType),
      'menuItemId': serializer.toJson<String?>(menuItemId),
      'mealPackageId': serializer.toJson<String?>(mealPackageId),
      'mealSessionId': serializer.toJson<String?>(mealSessionId),
      'mealSessionNameSnapshot': serializer.toJson<String?>(
        mealSessionNameSnapshot,
      ),
      'itemNameSnapshot': serializer.toJson<String>(itemNameSnapshot),
      'categoryNameSnapshot': serializer.toJson<String>(categoryNameSnapshot),
      'packageNameSnapshot': serializer.toJson<String?>(packageNameSnapshot),
      'quantityMilli': serializer.toJson<int>(quantityMilli),
      'unitSnapshot': serializer.toJson<String>(unitSnapshot),
      'unitPricePaise': serializer.toJson<int>(unitPricePaise),
      'totalPricePaise': serializer.toJson<int>(totalPricePaise),
      'priceSource': serializer.toJson<String>(priceSource),
      'priceRevision': serializer.toJson<int>(priceRevision),
      'consumedAtUtc': serializer.toJson<int>(consumedAtUtc),
      'localTimezone': serializer.toJson<String>(localTimezone),
      'notes': serializer.toJson<String>(notes),
      'transactionStatus': serializer.toJson<String>(transactionStatus),
      'supersededByTransactionId': serializer.toJson<String?>(
        supersededByTransactionId,
      ),
      'correctionReason': serializer.toJson<String?>(correctionReason),
      'importStatus': serializer.toJson<String>(importStatus),
      'idempotencyKey': serializer.toJson<String>(idempotencyKey),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
    };
  }

  ConsumptionTransaction copyWith({
    String? id,
    String? messId,
    String? transactionType,
    Value<String?> menuItemId = const Value.absent(),
    Value<String?> mealPackageId = const Value.absent(),
    Value<String?> mealSessionId = const Value.absent(),
    Value<String?> mealSessionNameSnapshot = const Value.absent(),
    String? itemNameSnapshot,
    String? categoryNameSnapshot,
    Value<String?> packageNameSnapshot = const Value.absent(),
    int? quantityMilli,
    String? unitSnapshot,
    int? unitPricePaise,
    int? totalPricePaise,
    String? priceSource,
    int? priceRevision,
    int? consumedAtUtc,
    String? localTimezone,
    String? notes,
    String? transactionStatus,
    Value<String?> supersededByTransactionId = const Value.absent(),
    Value<String?> correctionReason = const Value.absent(),
    String? importStatus,
    String? idempotencyKey,
    int? createdAtUtc,
    int? updatedAtUtc,
  }) => ConsumptionTransaction(
    id: id ?? this.id,
    messId: messId ?? this.messId,
    transactionType: transactionType ?? this.transactionType,
    menuItemId: menuItemId.present ? menuItemId.value : this.menuItemId,
    mealPackageId: mealPackageId.present
        ? mealPackageId.value
        : this.mealPackageId,
    mealSessionId: mealSessionId.present
        ? mealSessionId.value
        : this.mealSessionId,
    mealSessionNameSnapshot: mealSessionNameSnapshot.present
        ? mealSessionNameSnapshot.value
        : this.mealSessionNameSnapshot,
    itemNameSnapshot: itemNameSnapshot ?? this.itemNameSnapshot,
    categoryNameSnapshot: categoryNameSnapshot ?? this.categoryNameSnapshot,
    packageNameSnapshot: packageNameSnapshot.present
        ? packageNameSnapshot.value
        : this.packageNameSnapshot,
    quantityMilli: quantityMilli ?? this.quantityMilli,
    unitSnapshot: unitSnapshot ?? this.unitSnapshot,
    unitPricePaise: unitPricePaise ?? this.unitPricePaise,
    totalPricePaise: totalPricePaise ?? this.totalPricePaise,
    priceSource: priceSource ?? this.priceSource,
    priceRevision: priceRevision ?? this.priceRevision,
    consumedAtUtc: consumedAtUtc ?? this.consumedAtUtc,
    localTimezone: localTimezone ?? this.localTimezone,
    notes: notes ?? this.notes,
    transactionStatus: transactionStatus ?? this.transactionStatus,
    supersededByTransactionId: supersededByTransactionId.present
        ? supersededByTransactionId.value
        : this.supersededByTransactionId,
    correctionReason: correctionReason.present
        ? correctionReason.value
        : this.correctionReason,
    importStatus: importStatus ?? this.importStatus,
    idempotencyKey: idempotencyKey ?? this.idempotencyKey,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
  );
  ConsumptionTransaction copyWithCompanion(
    ConsumptionTransactionsCompanion data,
  ) {
    return ConsumptionTransaction(
      id: data.id.present ? data.id.value : this.id,
      messId: data.messId.present ? data.messId.value : this.messId,
      transactionType: data.transactionType.present
          ? data.transactionType.value
          : this.transactionType,
      menuItemId: data.menuItemId.present
          ? data.menuItemId.value
          : this.menuItemId,
      mealPackageId: data.mealPackageId.present
          ? data.mealPackageId.value
          : this.mealPackageId,
      mealSessionId: data.mealSessionId.present
          ? data.mealSessionId.value
          : this.mealSessionId,
      mealSessionNameSnapshot: data.mealSessionNameSnapshot.present
          ? data.mealSessionNameSnapshot.value
          : this.mealSessionNameSnapshot,
      itemNameSnapshot: data.itemNameSnapshot.present
          ? data.itemNameSnapshot.value
          : this.itemNameSnapshot,
      categoryNameSnapshot: data.categoryNameSnapshot.present
          ? data.categoryNameSnapshot.value
          : this.categoryNameSnapshot,
      packageNameSnapshot: data.packageNameSnapshot.present
          ? data.packageNameSnapshot.value
          : this.packageNameSnapshot,
      quantityMilli: data.quantityMilli.present
          ? data.quantityMilli.value
          : this.quantityMilli,
      unitSnapshot: data.unitSnapshot.present
          ? data.unitSnapshot.value
          : this.unitSnapshot,
      unitPricePaise: data.unitPricePaise.present
          ? data.unitPricePaise.value
          : this.unitPricePaise,
      totalPricePaise: data.totalPricePaise.present
          ? data.totalPricePaise.value
          : this.totalPricePaise,
      priceSource: data.priceSource.present
          ? data.priceSource.value
          : this.priceSource,
      priceRevision: data.priceRevision.present
          ? data.priceRevision.value
          : this.priceRevision,
      consumedAtUtc: data.consumedAtUtc.present
          ? data.consumedAtUtc.value
          : this.consumedAtUtc,
      localTimezone: data.localTimezone.present
          ? data.localTimezone.value
          : this.localTimezone,
      notes: data.notes.present ? data.notes.value : this.notes,
      transactionStatus: data.transactionStatus.present
          ? data.transactionStatus.value
          : this.transactionStatus,
      supersededByTransactionId: data.supersededByTransactionId.present
          ? data.supersededByTransactionId.value
          : this.supersededByTransactionId,
      correctionReason: data.correctionReason.present
          ? data.correctionReason.value
          : this.correctionReason,
      importStatus: data.importStatus.present
          ? data.importStatus.value
          : this.importStatus,
      idempotencyKey: data.idempotencyKey.present
          ? data.idempotencyKey.value
          : this.idempotencyKey,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConsumptionTransaction(')
          ..write('id: $id, ')
          ..write('messId: $messId, ')
          ..write('transactionType: $transactionType, ')
          ..write('menuItemId: $menuItemId, ')
          ..write('mealPackageId: $mealPackageId, ')
          ..write('mealSessionId: $mealSessionId, ')
          ..write('mealSessionNameSnapshot: $mealSessionNameSnapshot, ')
          ..write('itemNameSnapshot: $itemNameSnapshot, ')
          ..write('categoryNameSnapshot: $categoryNameSnapshot, ')
          ..write('packageNameSnapshot: $packageNameSnapshot, ')
          ..write('quantityMilli: $quantityMilli, ')
          ..write('unitSnapshot: $unitSnapshot, ')
          ..write('unitPricePaise: $unitPricePaise, ')
          ..write('totalPricePaise: $totalPricePaise, ')
          ..write('priceSource: $priceSource, ')
          ..write('priceRevision: $priceRevision, ')
          ..write('consumedAtUtc: $consumedAtUtc, ')
          ..write('localTimezone: $localTimezone, ')
          ..write('notes: $notes, ')
          ..write('transactionStatus: $transactionStatus, ')
          ..write('supersededByTransactionId: $supersededByTransactionId, ')
          ..write('correctionReason: $correctionReason, ')
          ..write('importStatus: $importStatus, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    messId,
    transactionType,
    menuItemId,
    mealPackageId,
    mealSessionId,
    mealSessionNameSnapshot,
    itemNameSnapshot,
    categoryNameSnapshot,
    packageNameSnapshot,
    quantityMilli,
    unitSnapshot,
    unitPricePaise,
    totalPricePaise,
    priceSource,
    priceRevision,
    consumedAtUtc,
    localTimezone,
    notes,
    transactionStatus,
    supersededByTransactionId,
    correctionReason,
    importStatus,
    idempotencyKey,
    createdAtUtc,
    updatedAtUtc,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConsumptionTransaction &&
          other.id == this.id &&
          other.messId == this.messId &&
          other.transactionType == this.transactionType &&
          other.menuItemId == this.menuItemId &&
          other.mealPackageId == this.mealPackageId &&
          other.mealSessionId == this.mealSessionId &&
          other.mealSessionNameSnapshot == this.mealSessionNameSnapshot &&
          other.itemNameSnapshot == this.itemNameSnapshot &&
          other.categoryNameSnapshot == this.categoryNameSnapshot &&
          other.packageNameSnapshot == this.packageNameSnapshot &&
          other.quantityMilli == this.quantityMilli &&
          other.unitSnapshot == this.unitSnapshot &&
          other.unitPricePaise == this.unitPricePaise &&
          other.totalPricePaise == this.totalPricePaise &&
          other.priceSource == this.priceSource &&
          other.priceRevision == this.priceRevision &&
          other.consumedAtUtc == this.consumedAtUtc &&
          other.localTimezone == this.localTimezone &&
          other.notes == this.notes &&
          other.transactionStatus == this.transactionStatus &&
          other.supersededByTransactionId == this.supersededByTransactionId &&
          other.correctionReason == this.correctionReason &&
          other.importStatus == this.importStatus &&
          other.idempotencyKey == this.idempotencyKey &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc);
}

class ConsumptionTransactionsCompanion
    extends UpdateCompanion<ConsumptionTransaction> {
  final Value<String> id;
  final Value<String> messId;
  final Value<String> transactionType;
  final Value<String?> menuItemId;
  final Value<String?> mealPackageId;
  final Value<String?> mealSessionId;
  final Value<String?> mealSessionNameSnapshot;
  final Value<String> itemNameSnapshot;
  final Value<String> categoryNameSnapshot;
  final Value<String?> packageNameSnapshot;
  final Value<int> quantityMilli;
  final Value<String> unitSnapshot;
  final Value<int> unitPricePaise;
  final Value<int> totalPricePaise;
  final Value<String> priceSource;
  final Value<int> priceRevision;
  final Value<int> consumedAtUtc;
  final Value<String> localTimezone;
  final Value<String> notes;
  final Value<String> transactionStatus;
  final Value<String?> supersededByTransactionId;
  final Value<String?> correctionReason;
  final Value<String> importStatus;
  final Value<String> idempotencyKey;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<int> rowid;
  const ConsumptionTransactionsCompanion({
    this.id = const Value.absent(),
    this.messId = const Value.absent(),
    this.transactionType = const Value.absent(),
    this.menuItemId = const Value.absent(),
    this.mealPackageId = const Value.absent(),
    this.mealSessionId = const Value.absent(),
    this.mealSessionNameSnapshot = const Value.absent(),
    this.itemNameSnapshot = const Value.absent(),
    this.categoryNameSnapshot = const Value.absent(),
    this.packageNameSnapshot = const Value.absent(),
    this.quantityMilli = const Value.absent(),
    this.unitSnapshot = const Value.absent(),
    this.unitPricePaise = const Value.absent(),
    this.totalPricePaise = const Value.absent(),
    this.priceSource = const Value.absent(),
    this.priceRevision = const Value.absent(),
    this.consumedAtUtc = const Value.absent(),
    this.localTimezone = const Value.absent(),
    this.notes = const Value.absent(),
    this.transactionStatus = const Value.absent(),
    this.supersededByTransactionId = const Value.absent(),
    this.correctionReason = const Value.absent(),
    this.importStatus = const Value.absent(),
    this.idempotencyKey = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ConsumptionTransactionsCompanion.insert({
    required String id,
    required String messId,
    required String transactionType,
    this.menuItemId = const Value.absent(),
    this.mealPackageId = const Value.absent(),
    this.mealSessionId = const Value.absent(),
    this.mealSessionNameSnapshot = const Value.absent(),
    required String itemNameSnapshot,
    this.categoryNameSnapshot = const Value.absent(),
    this.packageNameSnapshot = const Value.absent(),
    required int quantityMilli,
    required String unitSnapshot,
    required int unitPricePaise,
    required int totalPricePaise,
    required String priceSource,
    this.priceRevision = const Value.absent(),
    required int consumedAtUtc,
    this.localTimezone = const Value.absent(),
    this.notes = const Value.absent(),
    this.transactionStatus = const Value.absent(),
    this.supersededByTransactionId = const Value.absent(),
    this.correctionReason = const Value.absent(),
    this.importStatus = const Value.absent(),
    required String idempotencyKey,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       messId = Value(messId),
       transactionType = Value(transactionType),
       itemNameSnapshot = Value(itemNameSnapshot),
       quantityMilli = Value(quantityMilli),
       unitSnapshot = Value(unitSnapshot),
       unitPricePaise = Value(unitPricePaise),
       totalPricePaise = Value(totalPricePaise),
       priceSource = Value(priceSource),
       consumedAtUtc = Value(consumedAtUtc),
       idempotencyKey = Value(idempotencyKey),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<ConsumptionTransaction> custom({
    Expression<String>? id,
    Expression<String>? messId,
    Expression<String>? transactionType,
    Expression<String>? menuItemId,
    Expression<String>? mealPackageId,
    Expression<String>? mealSessionId,
    Expression<String>? mealSessionNameSnapshot,
    Expression<String>? itemNameSnapshot,
    Expression<String>? categoryNameSnapshot,
    Expression<String>? packageNameSnapshot,
    Expression<int>? quantityMilli,
    Expression<String>? unitSnapshot,
    Expression<int>? unitPricePaise,
    Expression<int>? totalPricePaise,
    Expression<String>? priceSource,
    Expression<int>? priceRevision,
    Expression<int>? consumedAtUtc,
    Expression<String>? localTimezone,
    Expression<String>? notes,
    Expression<String>? transactionStatus,
    Expression<String>? supersededByTransactionId,
    Expression<String>? correctionReason,
    Expression<String>? importStatus,
    Expression<String>? idempotencyKey,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (messId != null) 'mess_id': messId,
      if (transactionType != null) 'transaction_type': transactionType,
      if (menuItemId != null) 'menu_item_id': menuItemId,
      if (mealPackageId != null) 'meal_package_id': mealPackageId,
      if (mealSessionId != null) 'meal_session_id': mealSessionId,
      if (mealSessionNameSnapshot != null)
        'meal_session_name_snapshot': mealSessionNameSnapshot,
      if (itemNameSnapshot != null) 'item_name_snapshot': itemNameSnapshot,
      if (categoryNameSnapshot != null)
        'category_name_snapshot': categoryNameSnapshot,
      if (packageNameSnapshot != null)
        'package_name_snapshot': packageNameSnapshot,
      if (quantityMilli != null) 'quantity_milli': quantityMilli,
      if (unitSnapshot != null) 'unit_snapshot': unitSnapshot,
      if (unitPricePaise != null) 'unit_price_paise': unitPricePaise,
      if (totalPricePaise != null) 'total_price_paise': totalPricePaise,
      if (priceSource != null) 'price_source': priceSource,
      if (priceRevision != null) 'price_revision': priceRevision,
      if (consumedAtUtc != null) 'consumed_at_utc': consumedAtUtc,
      if (localTimezone != null) 'local_timezone': localTimezone,
      if (notes != null) 'notes': notes,
      if (transactionStatus != null) 'transaction_status': transactionStatus,
      if (supersededByTransactionId != null)
        'superseded_by_transaction_id': supersededByTransactionId,
      if (correctionReason != null) 'correction_reason': correctionReason,
      if (importStatus != null) 'import_status': importStatus,
      if (idempotencyKey != null) 'idempotency_key': idempotencyKey,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ConsumptionTransactionsCompanion copyWith({
    Value<String>? id,
    Value<String>? messId,
    Value<String>? transactionType,
    Value<String?>? menuItemId,
    Value<String?>? mealPackageId,
    Value<String?>? mealSessionId,
    Value<String?>? mealSessionNameSnapshot,
    Value<String>? itemNameSnapshot,
    Value<String>? categoryNameSnapshot,
    Value<String?>? packageNameSnapshot,
    Value<int>? quantityMilli,
    Value<String>? unitSnapshot,
    Value<int>? unitPricePaise,
    Value<int>? totalPricePaise,
    Value<String>? priceSource,
    Value<int>? priceRevision,
    Value<int>? consumedAtUtc,
    Value<String>? localTimezone,
    Value<String>? notes,
    Value<String>? transactionStatus,
    Value<String?>? supersededByTransactionId,
    Value<String?>? correctionReason,
    Value<String>? importStatus,
    Value<String>? idempotencyKey,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<int>? rowid,
  }) {
    return ConsumptionTransactionsCompanion(
      id: id ?? this.id,
      messId: messId ?? this.messId,
      transactionType: transactionType ?? this.transactionType,
      menuItemId: menuItemId ?? this.menuItemId,
      mealPackageId: mealPackageId ?? this.mealPackageId,
      mealSessionId: mealSessionId ?? this.mealSessionId,
      mealSessionNameSnapshot:
          mealSessionNameSnapshot ?? this.mealSessionNameSnapshot,
      itemNameSnapshot: itemNameSnapshot ?? this.itemNameSnapshot,
      categoryNameSnapshot: categoryNameSnapshot ?? this.categoryNameSnapshot,
      packageNameSnapshot: packageNameSnapshot ?? this.packageNameSnapshot,
      quantityMilli: quantityMilli ?? this.quantityMilli,
      unitSnapshot: unitSnapshot ?? this.unitSnapshot,
      unitPricePaise: unitPricePaise ?? this.unitPricePaise,
      totalPricePaise: totalPricePaise ?? this.totalPricePaise,
      priceSource: priceSource ?? this.priceSource,
      priceRevision: priceRevision ?? this.priceRevision,
      consumedAtUtc: consumedAtUtc ?? this.consumedAtUtc,
      localTimezone: localTimezone ?? this.localTimezone,
      notes: notes ?? this.notes,
      transactionStatus: transactionStatus ?? this.transactionStatus,
      supersededByTransactionId:
          supersededByTransactionId ?? this.supersededByTransactionId,
      correctionReason: correctionReason ?? this.correctionReason,
      importStatus: importStatus ?? this.importStatus,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (messId.present) {
      map['mess_id'] = Variable<String>(messId.value);
    }
    if (transactionType.present) {
      map['transaction_type'] = Variable<String>(transactionType.value);
    }
    if (menuItemId.present) {
      map['menu_item_id'] = Variable<String>(menuItemId.value);
    }
    if (mealPackageId.present) {
      map['meal_package_id'] = Variable<String>(mealPackageId.value);
    }
    if (mealSessionId.present) {
      map['meal_session_id'] = Variable<String>(mealSessionId.value);
    }
    if (mealSessionNameSnapshot.present) {
      map['meal_session_name_snapshot'] = Variable<String>(
        mealSessionNameSnapshot.value,
      );
    }
    if (itemNameSnapshot.present) {
      map['item_name_snapshot'] = Variable<String>(itemNameSnapshot.value);
    }
    if (categoryNameSnapshot.present) {
      map['category_name_snapshot'] = Variable<String>(
        categoryNameSnapshot.value,
      );
    }
    if (packageNameSnapshot.present) {
      map['package_name_snapshot'] = Variable<String>(
        packageNameSnapshot.value,
      );
    }
    if (quantityMilli.present) {
      map['quantity_milli'] = Variable<int>(quantityMilli.value);
    }
    if (unitSnapshot.present) {
      map['unit_snapshot'] = Variable<String>(unitSnapshot.value);
    }
    if (unitPricePaise.present) {
      map['unit_price_paise'] = Variable<int>(unitPricePaise.value);
    }
    if (totalPricePaise.present) {
      map['total_price_paise'] = Variable<int>(totalPricePaise.value);
    }
    if (priceSource.present) {
      map['price_source'] = Variable<String>(priceSource.value);
    }
    if (priceRevision.present) {
      map['price_revision'] = Variable<int>(priceRevision.value);
    }
    if (consumedAtUtc.present) {
      map['consumed_at_utc'] = Variable<int>(consumedAtUtc.value);
    }
    if (localTimezone.present) {
      map['local_timezone'] = Variable<String>(localTimezone.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (transactionStatus.present) {
      map['transaction_status'] = Variable<String>(transactionStatus.value);
    }
    if (supersededByTransactionId.present) {
      map['superseded_by_transaction_id'] = Variable<String>(
        supersededByTransactionId.value,
      );
    }
    if (correctionReason.present) {
      map['correction_reason'] = Variable<String>(correctionReason.value);
    }
    if (importStatus.present) {
      map['import_status'] = Variable<String>(importStatus.value);
    }
    if (idempotencyKey.present) {
      map['idempotency_key'] = Variable<String>(idempotencyKey.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConsumptionTransactionsCompanion(')
          ..write('id: $id, ')
          ..write('messId: $messId, ')
          ..write('transactionType: $transactionType, ')
          ..write('menuItemId: $menuItemId, ')
          ..write('mealPackageId: $mealPackageId, ')
          ..write('mealSessionId: $mealSessionId, ')
          ..write('mealSessionNameSnapshot: $mealSessionNameSnapshot, ')
          ..write('itemNameSnapshot: $itemNameSnapshot, ')
          ..write('categoryNameSnapshot: $categoryNameSnapshot, ')
          ..write('packageNameSnapshot: $packageNameSnapshot, ')
          ..write('quantityMilli: $quantityMilli, ')
          ..write('unitSnapshot: $unitSnapshot, ')
          ..write('unitPricePaise: $unitPricePaise, ')
          ..write('totalPricePaise: $totalPricePaise, ')
          ..write('priceSource: $priceSource, ')
          ..write('priceRevision: $priceRevision, ')
          ..write('consumedAtUtc: $consumedAtUtc, ')
          ..write('localTimezone: $localTimezone, ')
          ..write('notes: $notes, ')
          ..write('transactionStatus: $transactionStatus, ')
          ..write('supersededByTransactionId: $supersededByTransactionId, ')
          ..write('correctionReason: $correctionReason, ')
          ..write('importStatus: $importStatus, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PackageConsumptionComponentsTable extends PackageConsumptionComponents
    with
        TableInfo<
          $PackageConsumptionComponentsTable,
          PackageConsumptionComponent
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PackageConsumptionComponentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _packageTransactionIdMeta =
      const VerificationMeta('packageTransactionId');
  @override
  late final GeneratedColumn<String> packageTransactionId =
      GeneratedColumn<String>(
        'package_transaction_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES consumption_transactions (id) ON DELETE RESTRICT',
        ),
      );
  static const VerificationMeta _menuItemOriginIdMeta = const VerificationMeta(
    'menuItemOriginId',
  );
  @override
  late final GeneratedColumn<String> menuItemOriginId = GeneratedColumn<String>(
    'menu_item_origin_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _itemNameSnapshotMeta = const VerificationMeta(
    'itemNameSnapshot',
  );
  @override
  late final GeneratedColumn<String> itemNameSnapshot = GeneratedColumn<String>(
    'item_name_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMilliMeta = const VerificationMeta(
    'quantityMilli',
  );
  @override
  late final GeneratedColumn<int> quantityMilli = GeneratedColumn<int>(
    'quantity_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitSnapshotMeta = const VerificationMeta(
    'unitSnapshot',
  );
  @override
  late final GeneratedColumn<String> unitSnapshot = GeneratedColumn<String>(
    'unit_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    packageTransactionId,
    menuItemOriginId,
    itemNameSnapshot,
    quantityMilli,
    unitSnapshot,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'package_consumption_components';
  @override
  VerificationContext validateIntegrity(
    Insertable<PackageConsumptionComponent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('package_transaction_id')) {
      context.handle(
        _packageTransactionIdMeta,
        packageTransactionId.isAcceptableOrUnknown(
          data['package_transaction_id']!,
          _packageTransactionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageTransactionIdMeta);
    }
    if (data.containsKey('menu_item_origin_id')) {
      context.handle(
        _menuItemOriginIdMeta,
        menuItemOriginId.isAcceptableOrUnknown(
          data['menu_item_origin_id']!,
          _menuItemOriginIdMeta,
        ),
      );
    }
    if (data.containsKey('item_name_snapshot')) {
      context.handle(
        _itemNameSnapshotMeta,
        itemNameSnapshot.isAcceptableOrUnknown(
          data['item_name_snapshot']!,
          _itemNameSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_itemNameSnapshotMeta);
    }
    if (data.containsKey('quantity_milli')) {
      context.handle(
        _quantityMilliMeta,
        quantityMilli.isAcceptableOrUnknown(
          data['quantity_milli']!,
          _quantityMilliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_quantityMilliMeta);
    }
    if (data.containsKey('unit_snapshot')) {
      context.handle(
        _unitSnapshotMeta,
        unitSnapshot.isAcceptableOrUnknown(
          data['unit_snapshot']!,
          _unitSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unitSnapshotMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PackageConsumptionComponent map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PackageConsumptionComponent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      packageTransactionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_transaction_id'],
      )!,
      menuItemOriginId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}menu_item_origin_id'],
      ),
      itemNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name_snapshot'],
      )!,
      quantityMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity_milli'],
      )!,
      unitSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_snapshot'],
      )!,
    );
  }

  @override
  $PackageConsumptionComponentsTable createAlias(String alias) {
    return $PackageConsumptionComponentsTable(attachedDatabase, alias);
  }
}

class PackageConsumptionComponent extends DataClass
    implements Insertable<PackageConsumptionComponent> {
  final String id;
  final String packageTransactionId;
  final String? menuItemOriginId;
  final String itemNameSnapshot;
  final int quantityMilli;
  final String unitSnapshot;
  const PackageConsumptionComponent({
    required this.id,
    required this.packageTransactionId,
    this.menuItemOriginId,
    required this.itemNameSnapshot,
    required this.quantityMilli,
    required this.unitSnapshot,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['package_transaction_id'] = Variable<String>(packageTransactionId);
    if (!nullToAbsent || menuItemOriginId != null) {
      map['menu_item_origin_id'] = Variable<String>(menuItemOriginId);
    }
    map['item_name_snapshot'] = Variable<String>(itemNameSnapshot);
    map['quantity_milli'] = Variable<int>(quantityMilli);
    map['unit_snapshot'] = Variable<String>(unitSnapshot);
    return map;
  }

  PackageConsumptionComponentsCompanion toCompanion(bool nullToAbsent) {
    return PackageConsumptionComponentsCompanion(
      id: Value(id),
      packageTransactionId: Value(packageTransactionId),
      menuItemOriginId: menuItemOriginId == null && nullToAbsent
          ? const Value.absent()
          : Value(menuItemOriginId),
      itemNameSnapshot: Value(itemNameSnapshot),
      quantityMilli: Value(quantityMilli),
      unitSnapshot: Value(unitSnapshot),
    );
  }

  factory PackageConsumptionComponent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PackageConsumptionComponent(
      id: serializer.fromJson<String>(json['id']),
      packageTransactionId: serializer.fromJson<String>(
        json['packageTransactionId'],
      ),
      menuItemOriginId: serializer.fromJson<String?>(json['menuItemOriginId']),
      itemNameSnapshot: serializer.fromJson<String>(json['itemNameSnapshot']),
      quantityMilli: serializer.fromJson<int>(json['quantityMilli']),
      unitSnapshot: serializer.fromJson<String>(json['unitSnapshot']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'packageTransactionId': serializer.toJson<String>(packageTransactionId),
      'menuItemOriginId': serializer.toJson<String?>(menuItemOriginId),
      'itemNameSnapshot': serializer.toJson<String>(itemNameSnapshot),
      'quantityMilli': serializer.toJson<int>(quantityMilli),
      'unitSnapshot': serializer.toJson<String>(unitSnapshot),
    };
  }

  PackageConsumptionComponent copyWith({
    String? id,
    String? packageTransactionId,
    Value<String?> menuItemOriginId = const Value.absent(),
    String? itemNameSnapshot,
    int? quantityMilli,
    String? unitSnapshot,
  }) => PackageConsumptionComponent(
    id: id ?? this.id,
    packageTransactionId: packageTransactionId ?? this.packageTransactionId,
    menuItemOriginId: menuItemOriginId.present
        ? menuItemOriginId.value
        : this.menuItemOriginId,
    itemNameSnapshot: itemNameSnapshot ?? this.itemNameSnapshot,
    quantityMilli: quantityMilli ?? this.quantityMilli,
    unitSnapshot: unitSnapshot ?? this.unitSnapshot,
  );
  PackageConsumptionComponent copyWithCompanion(
    PackageConsumptionComponentsCompanion data,
  ) {
    return PackageConsumptionComponent(
      id: data.id.present ? data.id.value : this.id,
      packageTransactionId: data.packageTransactionId.present
          ? data.packageTransactionId.value
          : this.packageTransactionId,
      menuItemOriginId: data.menuItemOriginId.present
          ? data.menuItemOriginId.value
          : this.menuItemOriginId,
      itemNameSnapshot: data.itemNameSnapshot.present
          ? data.itemNameSnapshot.value
          : this.itemNameSnapshot,
      quantityMilli: data.quantityMilli.present
          ? data.quantityMilli.value
          : this.quantityMilli,
      unitSnapshot: data.unitSnapshot.present
          ? data.unitSnapshot.value
          : this.unitSnapshot,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PackageConsumptionComponent(')
          ..write('id: $id, ')
          ..write('packageTransactionId: $packageTransactionId, ')
          ..write('menuItemOriginId: $menuItemOriginId, ')
          ..write('itemNameSnapshot: $itemNameSnapshot, ')
          ..write('quantityMilli: $quantityMilli, ')
          ..write('unitSnapshot: $unitSnapshot')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    packageTransactionId,
    menuItemOriginId,
    itemNameSnapshot,
    quantityMilli,
    unitSnapshot,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PackageConsumptionComponent &&
          other.id == this.id &&
          other.packageTransactionId == this.packageTransactionId &&
          other.menuItemOriginId == this.menuItemOriginId &&
          other.itemNameSnapshot == this.itemNameSnapshot &&
          other.quantityMilli == this.quantityMilli &&
          other.unitSnapshot == this.unitSnapshot);
}

class PackageConsumptionComponentsCompanion
    extends UpdateCompanion<PackageConsumptionComponent> {
  final Value<String> id;
  final Value<String> packageTransactionId;
  final Value<String?> menuItemOriginId;
  final Value<String> itemNameSnapshot;
  final Value<int> quantityMilli;
  final Value<String> unitSnapshot;
  final Value<int> rowid;
  const PackageConsumptionComponentsCompanion({
    this.id = const Value.absent(),
    this.packageTransactionId = const Value.absent(),
    this.menuItemOriginId = const Value.absent(),
    this.itemNameSnapshot = const Value.absent(),
    this.quantityMilli = const Value.absent(),
    this.unitSnapshot = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PackageConsumptionComponentsCompanion.insert({
    required String id,
    required String packageTransactionId,
    this.menuItemOriginId = const Value.absent(),
    required String itemNameSnapshot,
    required int quantityMilli,
    required String unitSnapshot,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       packageTransactionId = Value(packageTransactionId),
       itemNameSnapshot = Value(itemNameSnapshot),
       quantityMilli = Value(quantityMilli),
       unitSnapshot = Value(unitSnapshot);
  static Insertable<PackageConsumptionComponent> custom({
    Expression<String>? id,
    Expression<String>? packageTransactionId,
    Expression<String>? menuItemOriginId,
    Expression<String>? itemNameSnapshot,
    Expression<int>? quantityMilli,
    Expression<String>? unitSnapshot,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (packageTransactionId != null)
        'package_transaction_id': packageTransactionId,
      if (menuItemOriginId != null) 'menu_item_origin_id': menuItemOriginId,
      if (itemNameSnapshot != null) 'item_name_snapshot': itemNameSnapshot,
      if (quantityMilli != null) 'quantity_milli': quantityMilli,
      if (unitSnapshot != null) 'unit_snapshot': unitSnapshot,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PackageConsumptionComponentsCompanion copyWith({
    Value<String>? id,
    Value<String>? packageTransactionId,
    Value<String?>? menuItemOriginId,
    Value<String>? itemNameSnapshot,
    Value<int>? quantityMilli,
    Value<String>? unitSnapshot,
    Value<int>? rowid,
  }) {
    return PackageConsumptionComponentsCompanion(
      id: id ?? this.id,
      packageTransactionId: packageTransactionId ?? this.packageTransactionId,
      menuItemOriginId: menuItemOriginId ?? this.menuItemOriginId,
      itemNameSnapshot: itemNameSnapshot ?? this.itemNameSnapshot,
      quantityMilli: quantityMilli ?? this.quantityMilli,
      unitSnapshot: unitSnapshot ?? this.unitSnapshot,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (packageTransactionId.present) {
      map['package_transaction_id'] = Variable<String>(
        packageTransactionId.value,
      );
    }
    if (menuItemOriginId.present) {
      map['menu_item_origin_id'] = Variable<String>(menuItemOriginId.value);
    }
    if (itemNameSnapshot.present) {
      map['item_name_snapshot'] = Variable<String>(itemNameSnapshot.value);
    }
    if (quantityMilli.present) {
      map['quantity_milli'] = Variable<int>(quantityMilli.value);
    }
    if (unitSnapshot.present) {
      map['unit_snapshot'] = Variable<String>(unitSnapshot.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PackageConsumptionComponentsCompanion(')
          ..write('id: $id, ')
          ..write('packageTransactionId: $packageTransactionId, ')
          ..write('menuItemOriginId: $menuItemOriginId, ')
          ..write('itemNameSnapshot: $itemNameSnapshot, ')
          ..write('quantityMilli: $quantityMilli, ')
          ..write('unitSnapshot: $unitSnapshot, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AuditLogsTable extends AuditLogs
    with TableInfo<$AuditLogsTable, AuditLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actionTypeMeta = const VerificationMeta(
    'actionType',
  );
  @override
  late final GeneratedColumn<String> actionType = GeneratedColumn<String>(
    'action_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _oldValueJsonMeta = const VerificationMeta(
    'oldValueJson',
  );
  @override
  late final GeneratedColumn<String> oldValueJson = GeneratedColumn<String>(
    'old_value_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _newValueJsonMeta = const VerificationMeta(
    'newValueJson',
  );
  @override
  late final GeneratedColumn<String> newValueJson = GeneratedColumn<String>(
    'new_value_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _previousEntryHashMeta = const VerificationMeta(
    'previousEntryHash',
  );
  @override
  late final GeneratedColumn<String> previousEntryHash =
      GeneratedColumn<String>(
        'previous_entry_hash',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _entryHashMeta = const VerificationMeta(
    'entryHash',
  );
  @override
  late final GeneratedColumn<String> entryHash = GeneratedColumn<String>(
    'entry_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _performedAtUtcMeta = const VerificationMeta(
    'performedAtUtc',
  );
  @override
  late final GeneratedColumn<int> performedAtUtc = GeneratedColumn<int>(
    'performed_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entityType,
    entityId,
    actionType,
    oldValueJson,
    newValueJson,
    reason,
    previousEntryHash,
    entryHash,
    performedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuditLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('action_type')) {
      context.handle(
        _actionTypeMeta,
        actionType.isAcceptableOrUnknown(data['action_type']!, _actionTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_actionTypeMeta);
    }
    if (data.containsKey('old_value_json')) {
      context.handle(
        _oldValueJsonMeta,
        oldValueJson.isAcceptableOrUnknown(
          data['old_value_json']!,
          _oldValueJsonMeta,
        ),
      );
    }
    if (data.containsKey('new_value_json')) {
      context.handle(
        _newValueJsonMeta,
        newValueJson.isAcceptableOrUnknown(
          data['new_value_json']!,
          _newValueJsonMeta,
        ),
      );
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    if (data.containsKey('previous_entry_hash')) {
      context.handle(
        _previousEntryHashMeta,
        previousEntryHash.isAcceptableOrUnknown(
          data['previous_entry_hash']!,
          _previousEntryHashMeta,
        ),
      );
    }
    if (data.containsKey('entry_hash')) {
      context.handle(
        _entryHashMeta,
        entryHash.isAcceptableOrUnknown(data['entry_hash']!, _entryHashMeta),
      );
    } else if (isInserting) {
      context.missing(_entryHashMeta);
    }
    if (data.containsKey('performed_at_utc')) {
      context.handle(
        _performedAtUtcMeta,
        performedAtUtc.isAcceptableOrUnknown(
          data['performed_at_utc']!,
          _performedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_performedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      actionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action_type'],
      )!,
      oldValueJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}old_value_json'],
      ),
      newValueJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}new_value_json'],
      ),
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
      previousEntryHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}previous_entry_hash'],
      ),
      entryHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_hash'],
      )!,
      performedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}performed_at_utc'],
      )!,
    );
  }

  @override
  $AuditLogsTable createAlias(String alias) {
    return $AuditLogsTable(attachedDatabase, alias);
  }
}

class AuditLog extends DataClass implements Insertable<AuditLog> {
  final String id;
  final String entityType;
  final String entityId;
  final String actionType;
  final String? oldValueJson;
  final String? newValueJson;
  final String? reason;
  final String? previousEntryHash;
  final String entryHash;
  final int performedAtUtc;
  const AuditLog({
    required this.id,
    required this.entityType,
    required this.entityId,
    required this.actionType,
    this.oldValueJson,
    this.newValueJson,
    this.reason,
    this.previousEntryHash,
    required this.entryHash,
    required this.performedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['action_type'] = Variable<String>(actionType);
    if (!nullToAbsent || oldValueJson != null) {
      map['old_value_json'] = Variable<String>(oldValueJson);
    }
    if (!nullToAbsent || newValueJson != null) {
      map['new_value_json'] = Variable<String>(newValueJson);
    }
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    if (!nullToAbsent || previousEntryHash != null) {
      map['previous_entry_hash'] = Variable<String>(previousEntryHash);
    }
    map['entry_hash'] = Variable<String>(entryHash);
    map['performed_at_utc'] = Variable<int>(performedAtUtc);
    return map;
  }

  AuditLogsCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsCompanion(
      id: Value(id),
      entityType: Value(entityType),
      entityId: Value(entityId),
      actionType: Value(actionType),
      oldValueJson: oldValueJson == null && nullToAbsent
          ? const Value.absent()
          : Value(oldValueJson),
      newValueJson: newValueJson == null && nullToAbsent
          ? const Value.absent()
          : Value(newValueJson),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
      previousEntryHash: previousEntryHash == null && nullToAbsent
          ? const Value.absent()
          : Value(previousEntryHash),
      entryHash: Value(entryHash),
      performedAtUtc: Value(performedAtUtc),
    );
  }

  factory AuditLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLog(
      id: serializer.fromJson<String>(json['id']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      actionType: serializer.fromJson<String>(json['actionType']),
      oldValueJson: serializer.fromJson<String?>(json['oldValueJson']),
      newValueJson: serializer.fromJson<String?>(json['newValueJson']),
      reason: serializer.fromJson<String?>(json['reason']),
      previousEntryHash: serializer.fromJson<String?>(
        json['previousEntryHash'],
      ),
      entryHash: serializer.fromJson<String>(json['entryHash']),
      performedAtUtc: serializer.fromJson<int>(json['performedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'actionType': serializer.toJson<String>(actionType),
      'oldValueJson': serializer.toJson<String?>(oldValueJson),
      'newValueJson': serializer.toJson<String?>(newValueJson),
      'reason': serializer.toJson<String?>(reason),
      'previousEntryHash': serializer.toJson<String?>(previousEntryHash),
      'entryHash': serializer.toJson<String>(entryHash),
      'performedAtUtc': serializer.toJson<int>(performedAtUtc),
    };
  }

  AuditLog copyWith({
    String? id,
    String? entityType,
    String? entityId,
    String? actionType,
    Value<String?> oldValueJson = const Value.absent(),
    Value<String?> newValueJson = const Value.absent(),
    Value<String?> reason = const Value.absent(),
    Value<String?> previousEntryHash = const Value.absent(),
    String? entryHash,
    int? performedAtUtc,
  }) => AuditLog(
    id: id ?? this.id,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    actionType: actionType ?? this.actionType,
    oldValueJson: oldValueJson.present ? oldValueJson.value : this.oldValueJson,
    newValueJson: newValueJson.present ? newValueJson.value : this.newValueJson,
    reason: reason.present ? reason.value : this.reason,
    previousEntryHash: previousEntryHash.present
        ? previousEntryHash.value
        : this.previousEntryHash,
    entryHash: entryHash ?? this.entryHash,
    performedAtUtc: performedAtUtc ?? this.performedAtUtc,
  );
  AuditLog copyWithCompanion(AuditLogsCompanion data) {
    return AuditLog(
      id: data.id.present ? data.id.value : this.id,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      actionType: data.actionType.present
          ? data.actionType.value
          : this.actionType,
      oldValueJson: data.oldValueJson.present
          ? data.oldValueJson.value
          : this.oldValueJson,
      newValueJson: data.newValueJson.present
          ? data.newValueJson.value
          : this.newValueJson,
      reason: data.reason.present ? data.reason.value : this.reason,
      previousEntryHash: data.previousEntryHash.present
          ? data.previousEntryHash.value
          : this.previousEntryHash,
      entryHash: data.entryHash.present ? data.entryHash.value : this.entryHash,
      performedAtUtc: data.performedAtUtc.present
          ? data.performedAtUtc.value
          : this.performedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLog(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('actionType: $actionType, ')
          ..write('oldValueJson: $oldValueJson, ')
          ..write('newValueJson: $newValueJson, ')
          ..write('reason: $reason, ')
          ..write('previousEntryHash: $previousEntryHash, ')
          ..write('entryHash: $entryHash, ')
          ..write('performedAtUtc: $performedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entityType,
    entityId,
    actionType,
    oldValueJson,
    newValueJson,
    reason,
    previousEntryHash,
    entryHash,
    performedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLog &&
          other.id == this.id &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.actionType == this.actionType &&
          other.oldValueJson == this.oldValueJson &&
          other.newValueJson == this.newValueJson &&
          other.reason == this.reason &&
          other.previousEntryHash == this.previousEntryHash &&
          other.entryHash == this.entryHash &&
          other.performedAtUtc == this.performedAtUtc);
}

class AuditLogsCompanion extends UpdateCompanion<AuditLog> {
  final Value<String> id;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> actionType;
  final Value<String?> oldValueJson;
  final Value<String?> newValueJson;
  final Value<String?> reason;
  final Value<String?> previousEntryHash;
  final Value<String> entryHash;
  final Value<int> performedAtUtc;
  final Value<int> rowid;
  const AuditLogsCompanion({
    this.id = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.actionType = const Value.absent(),
    this.oldValueJson = const Value.absent(),
    this.newValueJson = const Value.absent(),
    this.reason = const Value.absent(),
    this.previousEntryHash = const Value.absent(),
    this.entryHash = const Value.absent(),
    this.performedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuditLogsCompanion.insert({
    required String id,
    required String entityType,
    required String entityId,
    required String actionType,
    this.oldValueJson = const Value.absent(),
    this.newValueJson = const Value.absent(),
    this.reason = const Value.absent(),
    this.previousEntryHash = const Value.absent(),
    required String entryHash,
    required int performedAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       entityType = Value(entityType),
       entityId = Value(entityId),
       actionType = Value(actionType),
       entryHash = Value(entryHash),
       performedAtUtc = Value(performedAtUtc);
  static Insertable<AuditLog> custom({
    Expression<String>? id,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? actionType,
    Expression<String>? oldValueJson,
    Expression<String>? newValueJson,
    Expression<String>? reason,
    Expression<String>? previousEntryHash,
    Expression<String>? entryHash,
    Expression<int>? performedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (actionType != null) 'action_type': actionType,
      if (oldValueJson != null) 'old_value_json': oldValueJson,
      if (newValueJson != null) 'new_value_json': newValueJson,
      if (reason != null) 'reason': reason,
      if (previousEntryHash != null) 'previous_entry_hash': previousEntryHash,
      if (entryHash != null) 'entry_hash': entryHash,
      if (performedAtUtc != null) 'performed_at_utc': performedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuditLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? actionType,
    Value<String?>? oldValueJson,
    Value<String?>? newValueJson,
    Value<String?>? reason,
    Value<String?>? previousEntryHash,
    Value<String>? entryHash,
    Value<int>? performedAtUtc,
    Value<int>? rowid,
  }) {
    return AuditLogsCompanion(
      id: id ?? this.id,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      actionType: actionType ?? this.actionType,
      oldValueJson: oldValueJson ?? this.oldValueJson,
      newValueJson: newValueJson ?? this.newValueJson,
      reason: reason ?? this.reason,
      previousEntryHash: previousEntryHash ?? this.previousEntryHash,
      entryHash: entryHash ?? this.entryHash,
      performedAtUtc: performedAtUtc ?? this.performedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (actionType.present) {
      map['action_type'] = Variable<String>(actionType.value);
    }
    if (oldValueJson.present) {
      map['old_value_json'] = Variable<String>(oldValueJson.value);
    }
    if (newValueJson.present) {
      map['new_value_json'] = Variable<String>(newValueJson.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (previousEntryHash.present) {
      map['previous_entry_hash'] = Variable<String>(previousEntryHash.value);
    }
    if (entryHash.present) {
      map['entry_hash'] = Variable<String>(entryHash.value);
    }
    if (performedAtUtc.present) {
      map['performed_at_utc'] = Variable<int>(performedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsCompanion(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('actionType: $actionType, ')
          ..write('oldValueJson: $oldValueJson, ')
          ..write('newValueJson: $newValueJson, ')
          ..write('reason: $reason, ')
          ..write('previousEntryHash: $previousEntryHash, ')
          ..write('entryHash: $entryHash, ')
          ..write('performedAtUtc: $performedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BillReconciliationsTable extends BillReconciliations
    with TableInfo<$BillReconciliationsTable, BillReconciliation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BillReconciliationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messIdMeta = const VerificationMeta('messId');
  @override
  late final GeneratedColumn<String> messId = GeneratedColumn<String>(
    'mess_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES messes (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _billingPeriodStartUtcMeta =
      const VerificationMeta('billingPeriodStartUtc');
  @override
  late final GeneratedColumn<int> billingPeriodStartUtc = GeneratedColumn<int>(
    'billing_period_start_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _billingPeriodEndUtcMeta =
      const VerificationMeta('billingPeriodEndUtc');
  @override
  late final GeneratedColumn<int> billingPeriodEndUtc = GeneratedColumn<int>(
    'billing_period_end_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reportedAmountPaiseMeta =
      const VerificationMeta('reportedAmountPaise');
  @override
  late final GeneratedColumn<int> reportedAmountPaise = GeneratedColumn<int>(
    'reported_amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordedConsumptionAmountPaiseMeta =
      const VerificationMeta('recordedConsumptionAmountPaise');
  @override
  late final GeneratedColumn<int> recordedConsumptionAmountPaise =
      GeneratedColumn<int>(
        'recorded_consumption_amount_paise',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _differencePaiseMeta = const VerificationMeta(
    'differencePaise',
  );
  @override
  late final GeneratedColumn<int> differencePaise = GeneratedColumn<int>(
    'difference_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _billDateUtcMeta = const VerificationMeta(
    'billDateUtc',
  );
  @override
  late final GeneratedColumn<int> billDateUtc = GeneratedColumn<int>(
    'bill_date_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    messId,
    billingPeriodStartUtc,
    billingPeriodEndUtc,
    reportedAmountPaise,
    recordedConsumptionAmountPaise,
    differencePaise,
    notes,
    billDateUtc,
    createdAtUtc,
    updatedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bill_reconciliations';
  @override
  VerificationContext validateIntegrity(
    Insertable<BillReconciliation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('mess_id')) {
      context.handle(
        _messIdMeta,
        messId.isAcceptableOrUnknown(data['mess_id']!, _messIdMeta),
      );
    } else if (isInserting) {
      context.missing(_messIdMeta);
    }
    if (data.containsKey('billing_period_start_utc')) {
      context.handle(
        _billingPeriodStartUtcMeta,
        billingPeriodStartUtc.isAcceptableOrUnknown(
          data['billing_period_start_utc']!,
          _billingPeriodStartUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_billingPeriodStartUtcMeta);
    }
    if (data.containsKey('billing_period_end_utc')) {
      context.handle(
        _billingPeriodEndUtcMeta,
        billingPeriodEndUtc.isAcceptableOrUnknown(
          data['billing_period_end_utc']!,
          _billingPeriodEndUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_billingPeriodEndUtcMeta);
    }
    if (data.containsKey('reported_amount_paise')) {
      context.handle(
        _reportedAmountPaiseMeta,
        reportedAmountPaise.isAcceptableOrUnknown(
          data['reported_amount_paise']!,
          _reportedAmountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reportedAmountPaiseMeta);
    }
    if (data.containsKey('recorded_consumption_amount_paise')) {
      context.handle(
        _recordedConsumptionAmountPaiseMeta,
        recordedConsumptionAmountPaise.isAcceptableOrUnknown(
          data['recorded_consumption_amount_paise']!,
          _recordedConsumptionAmountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recordedConsumptionAmountPaiseMeta);
    }
    if (data.containsKey('difference_paise')) {
      context.handle(
        _differencePaiseMeta,
        differencePaise.isAcceptableOrUnknown(
          data['difference_paise']!,
          _differencePaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_differencePaiseMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('bill_date_utc')) {
      context.handle(
        _billDateUtcMeta,
        billDateUtc.isAcceptableOrUnknown(
          data['bill_date_utc']!,
          _billDateUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_billDateUtcMeta);
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BillReconciliation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BillReconciliation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      messId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mess_id'],
      )!,
      billingPeriodStartUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}billing_period_start_utc'],
      )!,
      billingPeriodEndUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}billing_period_end_utc'],
      )!,
      reportedAmountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reported_amount_paise'],
      )!,
      recordedConsumptionAmountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recorded_consumption_amount_paise'],
      )!,
      differencePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}difference_paise'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      billDateUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bill_date_utc'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
    );
  }

  @override
  $BillReconciliationsTable createAlias(String alias) {
    return $BillReconciliationsTable(attachedDatabase, alias);
  }
}

class BillReconciliation extends DataClass
    implements Insertable<BillReconciliation> {
  final String id;
  final String messId;
  final int billingPeriodStartUtc;
  final int billingPeriodEndUtc;
  final int reportedAmountPaise;
  final int recordedConsumptionAmountPaise;
  final int differencePaise;
  final String notes;
  final int billDateUtc;
  final int createdAtUtc;
  final int updatedAtUtc;
  const BillReconciliation({
    required this.id,
    required this.messId,
    required this.billingPeriodStartUtc,
    required this.billingPeriodEndUtc,
    required this.reportedAmountPaise,
    required this.recordedConsumptionAmountPaise,
    required this.differencePaise,
    required this.notes,
    required this.billDateUtc,
    required this.createdAtUtc,
    required this.updatedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['mess_id'] = Variable<String>(messId);
    map['billing_period_start_utc'] = Variable<int>(billingPeriodStartUtc);
    map['billing_period_end_utc'] = Variable<int>(billingPeriodEndUtc);
    map['reported_amount_paise'] = Variable<int>(reportedAmountPaise);
    map['recorded_consumption_amount_paise'] = Variable<int>(
      recordedConsumptionAmountPaise,
    );
    map['difference_paise'] = Variable<int>(differencePaise);
    map['notes'] = Variable<String>(notes);
    map['bill_date_utc'] = Variable<int>(billDateUtc);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    return map;
  }

  BillReconciliationsCompanion toCompanion(bool nullToAbsent) {
    return BillReconciliationsCompanion(
      id: Value(id),
      messId: Value(messId),
      billingPeriodStartUtc: Value(billingPeriodStartUtc),
      billingPeriodEndUtc: Value(billingPeriodEndUtc),
      reportedAmountPaise: Value(reportedAmountPaise),
      recordedConsumptionAmountPaise: Value(recordedConsumptionAmountPaise),
      differencePaise: Value(differencePaise),
      notes: Value(notes),
      billDateUtc: Value(billDateUtc),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
    );
  }

  factory BillReconciliation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BillReconciliation(
      id: serializer.fromJson<String>(json['id']),
      messId: serializer.fromJson<String>(json['messId']),
      billingPeriodStartUtc: serializer.fromJson<int>(
        json['billingPeriodStartUtc'],
      ),
      billingPeriodEndUtc: serializer.fromJson<int>(
        json['billingPeriodEndUtc'],
      ),
      reportedAmountPaise: serializer.fromJson<int>(
        json['reportedAmountPaise'],
      ),
      recordedConsumptionAmountPaise: serializer.fromJson<int>(
        json['recordedConsumptionAmountPaise'],
      ),
      differencePaise: serializer.fromJson<int>(json['differencePaise']),
      notes: serializer.fromJson<String>(json['notes']),
      billDateUtc: serializer.fromJson<int>(json['billDateUtc']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'messId': serializer.toJson<String>(messId),
      'billingPeriodStartUtc': serializer.toJson<int>(billingPeriodStartUtc),
      'billingPeriodEndUtc': serializer.toJson<int>(billingPeriodEndUtc),
      'reportedAmountPaise': serializer.toJson<int>(reportedAmountPaise),
      'recordedConsumptionAmountPaise': serializer.toJson<int>(
        recordedConsumptionAmountPaise,
      ),
      'differencePaise': serializer.toJson<int>(differencePaise),
      'notes': serializer.toJson<String>(notes),
      'billDateUtc': serializer.toJson<int>(billDateUtc),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
    };
  }

  BillReconciliation copyWith({
    String? id,
    String? messId,
    int? billingPeriodStartUtc,
    int? billingPeriodEndUtc,
    int? reportedAmountPaise,
    int? recordedConsumptionAmountPaise,
    int? differencePaise,
    String? notes,
    int? billDateUtc,
    int? createdAtUtc,
    int? updatedAtUtc,
  }) => BillReconciliation(
    id: id ?? this.id,
    messId: messId ?? this.messId,
    billingPeriodStartUtc: billingPeriodStartUtc ?? this.billingPeriodStartUtc,
    billingPeriodEndUtc: billingPeriodEndUtc ?? this.billingPeriodEndUtc,
    reportedAmountPaise: reportedAmountPaise ?? this.reportedAmountPaise,
    recordedConsumptionAmountPaise:
        recordedConsumptionAmountPaise ?? this.recordedConsumptionAmountPaise,
    differencePaise: differencePaise ?? this.differencePaise,
    notes: notes ?? this.notes,
    billDateUtc: billDateUtc ?? this.billDateUtc,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
  );
  BillReconciliation copyWithCompanion(BillReconciliationsCompanion data) {
    return BillReconciliation(
      id: data.id.present ? data.id.value : this.id,
      messId: data.messId.present ? data.messId.value : this.messId,
      billingPeriodStartUtc: data.billingPeriodStartUtc.present
          ? data.billingPeriodStartUtc.value
          : this.billingPeriodStartUtc,
      billingPeriodEndUtc: data.billingPeriodEndUtc.present
          ? data.billingPeriodEndUtc.value
          : this.billingPeriodEndUtc,
      reportedAmountPaise: data.reportedAmountPaise.present
          ? data.reportedAmountPaise.value
          : this.reportedAmountPaise,
      recordedConsumptionAmountPaise:
          data.recordedConsumptionAmountPaise.present
          ? data.recordedConsumptionAmountPaise.value
          : this.recordedConsumptionAmountPaise,
      differencePaise: data.differencePaise.present
          ? data.differencePaise.value
          : this.differencePaise,
      notes: data.notes.present ? data.notes.value : this.notes,
      billDateUtc: data.billDateUtc.present
          ? data.billDateUtc.value
          : this.billDateUtc,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BillReconciliation(')
          ..write('id: $id, ')
          ..write('messId: $messId, ')
          ..write('billingPeriodStartUtc: $billingPeriodStartUtc, ')
          ..write('billingPeriodEndUtc: $billingPeriodEndUtc, ')
          ..write('reportedAmountPaise: $reportedAmountPaise, ')
          ..write(
            'recordedConsumptionAmountPaise: $recordedConsumptionAmountPaise, ',
          )
          ..write('differencePaise: $differencePaise, ')
          ..write('notes: $notes, ')
          ..write('billDateUtc: $billDateUtc, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    messId,
    billingPeriodStartUtc,
    billingPeriodEndUtc,
    reportedAmountPaise,
    recordedConsumptionAmountPaise,
    differencePaise,
    notes,
    billDateUtc,
    createdAtUtc,
    updatedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BillReconciliation &&
          other.id == this.id &&
          other.messId == this.messId &&
          other.billingPeriodStartUtc == this.billingPeriodStartUtc &&
          other.billingPeriodEndUtc == this.billingPeriodEndUtc &&
          other.reportedAmountPaise == this.reportedAmountPaise &&
          other.recordedConsumptionAmountPaise ==
              this.recordedConsumptionAmountPaise &&
          other.differencePaise == this.differencePaise &&
          other.notes == this.notes &&
          other.billDateUtc == this.billDateUtc &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc);
}

class BillReconciliationsCompanion extends UpdateCompanion<BillReconciliation> {
  final Value<String> id;
  final Value<String> messId;
  final Value<int> billingPeriodStartUtc;
  final Value<int> billingPeriodEndUtc;
  final Value<int> reportedAmountPaise;
  final Value<int> recordedConsumptionAmountPaise;
  final Value<int> differencePaise;
  final Value<String> notes;
  final Value<int> billDateUtc;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<int> rowid;
  const BillReconciliationsCompanion({
    this.id = const Value.absent(),
    this.messId = const Value.absent(),
    this.billingPeriodStartUtc = const Value.absent(),
    this.billingPeriodEndUtc = const Value.absent(),
    this.reportedAmountPaise = const Value.absent(),
    this.recordedConsumptionAmountPaise = const Value.absent(),
    this.differencePaise = const Value.absent(),
    this.notes = const Value.absent(),
    this.billDateUtc = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BillReconciliationsCompanion.insert({
    required String id,
    required String messId,
    required int billingPeriodStartUtc,
    required int billingPeriodEndUtc,
    required int reportedAmountPaise,
    required int recordedConsumptionAmountPaise,
    required int differencePaise,
    this.notes = const Value.absent(),
    required int billDateUtc,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       messId = Value(messId),
       billingPeriodStartUtc = Value(billingPeriodStartUtc),
       billingPeriodEndUtc = Value(billingPeriodEndUtc),
       reportedAmountPaise = Value(reportedAmountPaise),
       recordedConsumptionAmountPaise = Value(recordedConsumptionAmountPaise),
       differencePaise = Value(differencePaise),
       billDateUtc = Value(billDateUtc),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<BillReconciliation> custom({
    Expression<String>? id,
    Expression<String>? messId,
    Expression<int>? billingPeriodStartUtc,
    Expression<int>? billingPeriodEndUtc,
    Expression<int>? reportedAmountPaise,
    Expression<int>? recordedConsumptionAmountPaise,
    Expression<int>? differencePaise,
    Expression<String>? notes,
    Expression<int>? billDateUtc,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (messId != null) 'mess_id': messId,
      if (billingPeriodStartUtc != null)
        'billing_period_start_utc': billingPeriodStartUtc,
      if (billingPeriodEndUtc != null)
        'billing_period_end_utc': billingPeriodEndUtc,
      if (reportedAmountPaise != null)
        'reported_amount_paise': reportedAmountPaise,
      if (recordedConsumptionAmountPaise != null)
        'recorded_consumption_amount_paise': recordedConsumptionAmountPaise,
      if (differencePaise != null) 'difference_paise': differencePaise,
      if (notes != null) 'notes': notes,
      if (billDateUtc != null) 'bill_date_utc': billDateUtc,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BillReconciliationsCompanion copyWith({
    Value<String>? id,
    Value<String>? messId,
    Value<int>? billingPeriodStartUtc,
    Value<int>? billingPeriodEndUtc,
    Value<int>? reportedAmountPaise,
    Value<int>? recordedConsumptionAmountPaise,
    Value<int>? differencePaise,
    Value<String>? notes,
    Value<int>? billDateUtc,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<int>? rowid,
  }) {
    return BillReconciliationsCompanion(
      id: id ?? this.id,
      messId: messId ?? this.messId,
      billingPeriodStartUtc:
          billingPeriodStartUtc ?? this.billingPeriodStartUtc,
      billingPeriodEndUtc: billingPeriodEndUtc ?? this.billingPeriodEndUtc,
      reportedAmountPaise: reportedAmountPaise ?? this.reportedAmountPaise,
      recordedConsumptionAmountPaise:
          recordedConsumptionAmountPaise ?? this.recordedConsumptionAmountPaise,
      differencePaise: differencePaise ?? this.differencePaise,
      notes: notes ?? this.notes,
      billDateUtc: billDateUtc ?? this.billDateUtc,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (messId.present) {
      map['mess_id'] = Variable<String>(messId.value);
    }
    if (billingPeriodStartUtc.present) {
      map['billing_period_start_utc'] = Variable<int>(
        billingPeriodStartUtc.value,
      );
    }
    if (billingPeriodEndUtc.present) {
      map['billing_period_end_utc'] = Variable<int>(billingPeriodEndUtc.value);
    }
    if (reportedAmountPaise.present) {
      map['reported_amount_paise'] = Variable<int>(reportedAmountPaise.value);
    }
    if (recordedConsumptionAmountPaise.present) {
      map['recorded_consumption_amount_paise'] = Variable<int>(
        recordedConsumptionAmountPaise.value,
      );
    }
    if (differencePaise.present) {
      map['difference_paise'] = Variable<int>(differencePaise.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (billDateUtc.present) {
      map['bill_date_utc'] = Variable<int>(billDateUtc.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BillReconciliationsCompanion(')
          ..write('id: $id, ')
          ..write('messId: $messId, ')
          ..write('billingPeriodStartUtc: $billingPeriodStartUtc, ')
          ..write('billingPeriodEndUtc: $billingPeriodEndUtc, ')
          ..write('reportedAmountPaise: $reportedAmountPaise, ')
          ..write(
            'recordedConsumptionAmountPaise: $recordedConsumptionAmountPaise, ',
          )
          ..write('differencePaise: $differencePaise, ')
          ..write('notes: $notes, ')
          ..write('billDateUtc: $billDateUtc, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BillPaymentsTable extends BillPayments
    with TableInfo<$BillPaymentsTable, BillPayment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BillPaymentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messIdMeta = const VerificationMeta('messId');
  @override
  late final GeneratedColumn<String> messId = GeneratedColumn<String>(
    'mess_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES messes (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _reconciliationIdMeta = const VerificationMeta(
    'reconciliationId',
  );
  @override
  late final GeneratedColumn<String> reconciliationId = GeneratedColumn<String>(
    'reconciliation_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES bill_reconciliations (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta(
    'amountPaise',
  );
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidAtUtcMeta = const VerificationMeta(
    'paidAtUtc',
  );
  @override
  late final GeneratedColumn<int> paidAtUtc = GeneratedColumn<int>(
    'paid_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentMethodMeta = const VerificationMeta(
    'paymentMethod',
  );
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
    'payment_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('UPI'),
  );
  static const VerificationMeta _referenceNoteMeta = const VerificationMeta(
    'referenceNote',
  );
  @override
  late final GeneratedColumn<String> referenceNote = GeneratedColumn<String>(
    'reference_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    messId,
    reconciliationId,
    amountPaise,
    paidAtUtc,
    paymentMethod,
    referenceNote,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bill_payments';
  @override
  VerificationContext validateIntegrity(
    Insertable<BillPayment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('mess_id')) {
      context.handle(
        _messIdMeta,
        messId.isAcceptableOrUnknown(data['mess_id']!, _messIdMeta),
      );
    } else if (isInserting) {
      context.missing(_messIdMeta);
    }
    if (data.containsKey('reconciliation_id')) {
      context.handle(
        _reconciliationIdMeta,
        reconciliationId.isAcceptableOrUnknown(
          data['reconciliation_id']!,
          _reconciliationIdMeta,
        ),
      );
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
        _amountPaiseMeta,
        amountPaise.isAcceptableOrUnknown(
          data['amount_paise']!,
          _amountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('paid_at_utc')) {
      context.handle(
        _paidAtUtcMeta,
        paidAtUtc.isAcceptableOrUnknown(data['paid_at_utc']!, _paidAtUtcMeta),
      );
    } else if (isInserting) {
      context.missing(_paidAtUtcMeta);
    }
    if (data.containsKey('payment_method')) {
      context.handle(
        _paymentMethodMeta,
        paymentMethod.isAcceptableOrUnknown(
          data['payment_method']!,
          _paymentMethodMeta,
        ),
      );
    }
    if (data.containsKey('reference_note')) {
      context.handle(
        _referenceNoteMeta,
        referenceNote.isAcceptableOrUnknown(
          data['reference_note']!,
          _referenceNoteMeta,
        ),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BillPayment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BillPayment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      messId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mess_id'],
      )!,
      reconciliationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reconciliation_id'],
      ),
      amountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paise'],
      )!,
      paidAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paid_at_utc'],
      )!,
      paymentMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_method'],
      )!,
      referenceNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_note'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $BillPaymentsTable createAlias(String alias) {
    return $BillPaymentsTable(attachedDatabase, alias);
  }
}

class BillPayment extends DataClass implements Insertable<BillPayment> {
  final String id;
  final String messId;
  final String? reconciliationId;
  final int amountPaise;
  final int paidAtUtc;
  final String paymentMethod;
  final String referenceNote;
  final int createdAtUtc;
  const BillPayment({
    required this.id,
    required this.messId,
    this.reconciliationId,
    required this.amountPaise,
    required this.paidAtUtc,
    required this.paymentMethod,
    required this.referenceNote,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['mess_id'] = Variable<String>(messId);
    if (!nullToAbsent || reconciliationId != null) {
      map['reconciliation_id'] = Variable<String>(reconciliationId);
    }
    map['amount_paise'] = Variable<int>(amountPaise);
    map['paid_at_utc'] = Variable<int>(paidAtUtc);
    map['payment_method'] = Variable<String>(paymentMethod);
    map['reference_note'] = Variable<String>(referenceNote);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    return map;
  }

  BillPaymentsCompanion toCompanion(bool nullToAbsent) {
    return BillPaymentsCompanion(
      id: Value(id),
      messId: Value(messId),
      reconciliationId: reconciliationId == null && nullToAbsent
          ? const Value.absent()
          : Value(reconciliationId),
      amountPaise: Value(amountPaise),
      paidAtUtc: Value(paidAtUtc),
      paymentMethod: Value(paymentMethod),
      referenceNote: Value(referenceNote),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory BillPayment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BillPayment(
      id: serializer.fromJson<String>(json['id']),
      messId: serializer.fromJson<String>(json['messId']),
      reconciliationId: serializer.fromJson<String?>(json['reconciliationId']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      paidAtUtc: serializer.fromJson<int>(json['paidAtUtc']),
      paymentMethod: serializer.fromJson<String>(json['paymentMethod']),
      referenceNote: serializer.fromJson<String>(json['referenceNote']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'messId': serializer.toJson<String>(messId),
      'reconciliationId': serializer.toJson<String?>(reconciliationId),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'paidAtUtc': serializer.toJson<int>(paidAtUtc),
      'paymentMethod': serializer.toJson<String>(paymentMethod),
      'referenceNote': serializer.toJson<String>(referenceNote),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
    };
  }

  BillPayment copyWith({
    String? id,
    String? messId,
    Value<String?> reconciliationId = const Value.absent(),
    int? amountPaise,
    int? paidAtUtc,
    String? paymentMethod,
    String? referenceNote,
    int? createdAtUtc,
  }) => BillPayment(
    id: id ?? this.id,
    messId: messId ?? this.messId,
    reconciliationId: reconciliationId.present
        ? reconciliationId.value
        : this.reconciliationId,
    amountPaise: amountPaise ?? this.amountPaise,
    paidAtUtc: paidAtUtc ?? this.paidAtUtc,
    paymentMethod: paymentMethod ?? this.paymentMethod,
    referenceNote: referenceNote ?? this.referenceNote,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  BillPayment copyWithCompanion(BillPaymentsCompanion data) {
    return BillPayment(
      id: data.id.present ? data.id.value : this.id,
      messId: data.messId.present ? data.messId.value : this.messId,
      reconciliationId: data.reconciliationId.present
          ? data.reconciliationId.value
          : this.reconciliationId,
      amountPaise: data.amountPaise.present
          ? data.amountPaise.value
          : this.amountPaise,
      paidAtUtc: data.paidAtUtc.present ? data.paidAtUtc.value : this.paidAtUtc,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      referenceNote: data.referenceNote.present
          ? data.referenceNote.value
          : this.referenceNote,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BillPayment(')
          ..write('id: $id, ')
          ..write('messId: $messId, ')
          ..write('reconciliationId: $reconciliationId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('paidAtUtc: $paidAtUtc, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('referenceNote: $referenceNote, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    messId,
    reconciliationId,
    amountPaise,
    paidAtUtc,
    paymentMethod,
    referenceNote,
    createdAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BillPayment &&
          other.id == this.id &&
          other.messId == this.messId &&
          other.reconciliationId == this.reconciliationId &&
          other.amountPaise == this.amountPaise &&
          other.paidAtUtc == this.paidAtUtc &&
          other.paymentMethod == this.paymentMethod &&
          other.referenceNote == this.referenceNote &&
          other.createdAtUtc == this.createdAtUtc);
}

class BillPaymentsCompanion extends UpdateCompanion<BillPayment> {
  final Value<String> id;
  final Value<String> messId;
  final Value<String?> reconciliationId;
  final Value<int> amountPaise;
  final Value<int> paidAtUtc;
  final Value<String> paymentMethod;
  final Value<String> referenceNote;
  final Value<int> createdAtUtc;
  final Value<int> rowid;
  const BillPaymentsCompanion({
    this.id = const Value.absent(),
    this.messId = const Value.absent(),
    this.reconciliationId = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.paidAtUtc = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.referenceNote = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BillPaymentsCompanion.insert({
    required String id,
    required String messId,
    this.reconciliationId = const Value.absent(),
    required int amountPaise,
    required int paidAtUtc,
    this.paymentMethod = const Value.absent(),
    this.referenceNote = const Value.absent(),
    required int createdAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       messId = Value(messId),
       amountPaise = Value(amountPaise),
       paidAtUtc = Value(paidAtUtc),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<BillPayment> custom({
    Expression<String>? id,
    Expression<String>? messId,
    Expression<String>? reconciliationId,
    Expression<int>? amountPaise,
    Expression<int>? paidAtUtc,
    Expression<String>? paymentMethod,
    Expression<String>? referenceNote,
    Expression<int>? createdAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (messId != null) 'mess_id': messId,
      if (reconciliationId != null) 'reconciliation_id': reconciliationId,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (paidAtUtc != null) 'paid_at_utc': paidAtUtc,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (referenceNote != null) 'reference_note': referenceNote,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BillPaymentsCompanion copyWith({
    Value<String>? id,
    Value<String>? messId,
    Value<String?>? reconciliationId,
    Value<int>? amountPaise,
    Value<int>? paidAtUtc,
    Value<String>? paymentMethod,
    Value<String>? referenceNote,
    Value<int>? createdAtUtc,
    Value<int>? rowid,
  }) {
    return BillPaymentsCompanion(
      id: id ?? this.id,
      messId: messId ?? this.messId,
      reconciliationId: reconciliationId ?? this.reconciliationId,
      amountPaise: amountPaise ?? this.amountPaise,
      paidAtUtc: paidAtUtc ?? this.paidAtUtc,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      referenceNote: referenceNote ?? this.referenceNote,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (messId.present) {
      map['mess_id'] = Variable<String>(messId.value);
    }
    if (reconciliationId.present) {
      map['reconciliation_id'] = Variable<String>(reconciliationId.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (paidAtUtc.present) {
      map['paid_at_utc'] = Variable<int>(paidAtUtc.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (referenceNote.present) {
      map['reference_note'] = Variable<String>(referenceNote.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BillPaymentsCompanion(')
          ..write('id: $id, ')
          ..write('messId: $messId, ')
          ..write('reconciliationId: $reconciliationId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('paidAtUtc: $paidAtUtc, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('referenceNote: $referenceNote, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BudgetsTable extends Budgets with TableInfo<$BudgetsTable, Budget> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BudgetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scopeTypeMeta = const VerificationMeta(
    'scopeType',
  );
  @override
  late final GeneratedColumn<String> scopeType = GeneratedColumn<String>(
    'scope_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messIdMeta = const VerificationMeta('messId');
  @override
  late final GeneratedColumn<String> messId = GeneratedColumn<String>(
    'mess_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES messes (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES menu_categories (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _monthlyLimitPaiseMeta = const VerificationMeta(
    'monthlyLimitPaise',
  );
  @override
  late final GeneratedColumn<int> monthlyLimitPaise = GeneratedColumn<int>(
    'monthly_limit_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _warningThresholdPercentMeta =
      const VerificationMeta('warningThresholdPercent');
  @override
  late final GeneratedColumn<int> warningThresholdPercent =
      GeneratedColumn<int>(
        'warning_threshold_percent',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(80),
      );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    scopeType,
    messId,
    categoryId,
    monthlyLimitPaise,
    warningThresholdPercent,
    isActive,
    createdAtUtc,
    updatedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'budgets';
  @override
  VerificationContext validateIntegrity(
    Insertable<Budget> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('scope_type')) {
      context.handle(
        _scopeTypeMeta,
        scopeType.isAcceptableOrUnknown(data['scope_type']!, _scopeTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeTypeMeta);
    }
    if (data.containsKey('mess_id')) {
      context.handle(
        _messIdMeta,
        messId.isAcceptableOrUnknown(data['mess_id']!, _messIdMeta),
      );
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('monthly_limit_paise')) {
      context.handle(
        _monthlyLimitPaiseMeta,
        monthlyLimitPaise.isAcceptableOrUnknown(
          data['monthly_limit_paise']!,
          _monthlyLimitPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_monthlyLimitPaiseMeta);
    }
    if (data.containsKey('warning_threshold_percent')) {
      context.handle(
        _warningThresholdPercentMeta,
        warningThresholdPercent.isAcceptableOrUnknown(
          data['warning_threshold_percent']!,
          _warningThresholdPercentMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Budget map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Budget(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      scopeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope_type'],
      )!,
      messId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mess_id'],
      ),
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      ),
      monthlyLimitPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monthly_limit_paise'],
      )!,
      warningThresholdPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}warning_threshold_percent'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
    );
  }

  @override
  $BudgetsTable createAlias(String alias) {
    return $BudgetsTable(attachedDatabase, alias);
  }
}

class Budget extends DataClass implements Insertable<Budget> {
  final String id;
  final String scopeType;
  final String? messId;
  final String? categoryId;
  final int monthlyLimitPaise;
  final int warningThresholdPercent;
  final bool isActive;
  final int createdAtUtc;
  final int updatedAtUtc;
  const Budget({
    required this.id,
    required this.scopeType,
    this.messId,
    this.categoryId,
    required this.monthlyLimitPaise,
    required this.warningThresholdPercent,
    required this.isActive,
    required this.createdAtUtc,
    required this.updatedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['scope_type'] = Variable<String>(scopeType);
    if (!nullToAbsent || messId != null) {
      map['mess_id'] = Variable<String>(messId);
    }
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<String>(categoryId);
    }
    map['monthly_limit_paise'] = Variable<int>(monthlyLimitPaise);
    map['warning_threshold_percent'] = Variable<int>(warningThresholdPercent);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    return map;
  }

  BudgetsCompanion toCompanion(bool nullToAbsent) {
    return BudgetsCompanion(
      id: Value(id),
      scopeType: Value(scopeType),
      messId: messId == null && nullToAbsent
          ? const Value.absent()
          : Value(messId),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      monthlyLimitPaise: Value(monthlyLimitPaise),
      warningThresholdPercent: Value(warningThresholdPercent),
      isActive: Value(isActive),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
    );
  }

  factory Budget.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Budget(
      id: serializer.fromJson<String>(json['id']),
      scopeType: serializer.fromJson<String>(json['scopeType']),
      messId: serializer.fromJson<String?>(json['messId']),
      categoryId: serializer.fromJson<String?>(json['categoryId']),
      monthlyLimitPaise: serializer.fromJson<int>(json['monthlyLimitPaise']),
      warningThresholdPercent: serializer.fromJson<int>(
        json['warningThresholdPercent'],
      ),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'scopeType': serializer.toJson<String>(scopeType),
      'messId': serializer.toJson<String?>(messId),
      'categoryId': serializer.toJson<String?>(categoryId),
      'monthlyLimitPaise': serializer.toJson<int>(monthlyLimitPaise),
      'warningThresholdPercent': serializer.toJson<int>(
        warningThresholdPercent,
      ),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
    };
  }

  Budget copyWith({
    String? id,
    String? scopeType,
    Value<String?> messId = const Value.absent(),
    Value<String?> categoryId = const Value.absent(),
    int? monthlyLimitPaise,
    int? warningThresholdPercent,
    bool? isActive,
    int? createdAtUtc,
    int? updatedAtUtc,
  }) => Budget(
    id: id ?? this.id,
    scopeType: scopeType ?? this.scopeType,
    messId: messId.present ? messId.value : this.messId,
    categoryId: categoryId.present ? categoryId.value : this.categoryId,
    monthlyLimitPaise: monthlyLimitPaise ?? this.monthlyLimitPaise,
    warningThresholdPercent:
        warningThresholdPercent ?? this.warningThresholdPercent,
    isActive: isActive ?? this.isActive,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
  );
  Budget copyWithCompanion(BudgetsCompanion data) {
    return Budget(
      id: data.id.present ? data.id.value : this.id,
      scopeType: data.scopeType.present ? data.scopeType.value : this.scopeType,
      messId: data.messId.present ? data.messId.value : this.messId,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      monthlyLimitPaise: data.monthlyLimitPaise.present
          ? data.monthlyLimitPaise.value
          : this.monthlyLimitPaise,
      warningThresholdPercent: data.warningThresholdPercent.present
          ? data.warningThresholdPercent.value
          : this.warningThresholdPercent,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Budget(')
          ..write('id: $id, ')
          ..write('scopeType: $scopeType, ')
          ..write('messId: $messId, ')
          ..write('categoryId: $categoryId, ')
          ..write('monthlyLimitPaise: $monthlyLimitPaise, ')
          ..write('warningThresholdPercent: $warningThresholdPercent, ')
          ..write('isActive: $isActive, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    scopeType,
    messId,
    categoryId,
    monthlyLimitPaise,
    warningThresholdPercent,
    isActive,
    createdAtUtc,
    updatedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Budget &&
          other.id == this.id &&
          other.scopeType == this.scopeType &&
          other.messId == this.messId &&
          other.categoryId == this.categoryId &&
          other.monthlyLimitPaise == this.monthlyLimitPaise &&
          other.warningThresholdPercent == this.warningThresholdPercent &&
          other.isActive == this.isActive &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc);
}

class BudgetsCompanion extends UpdateCompanion<Budget> {
  final Value<String> id;
  final Value<String> scopeType;
  final Value<String?> messId;
  final Value<String?> categoryId;
  final Value<int> monthlyLimitPaise;
  final Value<int> warningThresholdPercent;
  final Value<bool> isActive;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<int> rowid;
  const BudgetsCompanion({
    this.id = const Value.absent(),
    this.scopeType = const Value.absent(),
    this.messId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.monthlyLimitPaise = const Value.absent(),
    this.warningThresholdPercent = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BudgetsCompanion.insert({
    required String id,
    required String scopeType,
    this.messId = const Value.absent(),
    this.categoryId = const Value.absent(),
    required int monthlyLimitPaise,
    this.warningThresholdPercent = const Value.absent(),
    this.isActive = const Value.absent(),
    required int createdAtUtc,
    required int updatedAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       scopeType = Value(scopeType),
       monthlyLimitPaise = Value(monthlyLimitPaise),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<Budget> custom({
    Expression<String>? id,
    Expression<String>? scopeType,
    Expression<String>? messId,
    Expression<String>? categoryId,
    Expression<int>? monthlyLimitPaise,
    Expression<int>? warningThresholdPercent,
    Expression<bool>? isActive,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scopeType != null) 'scope_type': scopeType,
      if (messId != null) 'mess_id': messId,
      if (categoryId != null) 'category_id': categoryId,
      if (monthlyLimitPaise != null) 'monthly_limit_paise': monthlyLimitPaise,
      if (warningThresholdPercent != null)
        'warning_threshold_percent': warningThresholdPercent,
      if (isActive != null) 'is_active': isActive,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BudgetsCompanion copyWith({
    Value<String>? id,
    Value<String>? scopeType,
    Value<String?>? messId,
    Value<String?>? categoryId,
    Value<int>? monthlyLimitPaise,
    Value<int>? warningThresholdPercent,
    Value<bool>? isActive,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<int>? rowid,
  }) {
    return BudgetsCompanion(
      id: id ?? this.id,
      scopeType: scopeType ?? this.scopeType,
      messId: messId ?? this.messId,
      categoryId: categoryId ?? this.categoryId,
      monthlyLimitPaise: monthlyLimitPaise ?? this.monthlyLimitPaise,
      warningThresholdPercent:
          warningThresholdPercent ?? this.warningThresholdPercent,
      isActive: isActive ?? this.isActive,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (scopeType.present) {
      map['scope_type'] = Variable<String>(scopeType.value);
    }
    if (messId.present) {
      map['mess_id'] = Variable<String>(messId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (monthlyLimitPaise.present) {
      map['monthly_limit_paise'] = Variable<int>(monthlyLimitPaise.value);
    }
    if (warningThresholdPercent.present) {
      map['warning_threshold_percent'] = Variable<int>(
        warningThresholdPercent.value,
      );
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BudgetsCompanion(')
          ..write('id: $id, ')
          ..write('scopeType: $scopeType, ')
          ..write('messId: $messId, ')
          ..write('categoryId: $categoryId, ')
          ..write('monthlyLimitPaise: $monthlyLimitPaise, ')
          ..write('warningThresholdPercent: $warningThresholdPercent, ')
          ..write('isActive: $isActive, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MenuImportRecordsTable extends MenuImportRecords
    with TableInfo<$MenuImportRecordsTable, MenuImportRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MenuImportRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messIdMeta = const VerificationMeta('messId');
  @override
  late final GeneratedColumn<String> messId = GeneratedColumn<String>(
    'mess_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES messes (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _originMessIdMeta = const VerificationMeta(
    'originMessId',
  );
  @override
  late final GeneratedColumn<String> originMessId = GeneratedColumn<String>(
    'origin_mess_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importedRevisionMeta = const VerificationMeta(
    'importedRevision',
  );
  @override
  late final GeneratedColumn<int> importedRevision = GeneratedColumn<int>(
    'imported_revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadChecksumMeta = const VerificationMeta(
    'payloadChecksum',
  );
  @override
  late final GeneratedColumn<String> payloadChecksum = GeneratedColumn<String>(
    'payload_checksum',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creatorLabelMeta = const VerificationMeta(
    'creatorLabel',
  );
  @override
  late final GeneratedColumn<String> creatorLabel = GeneratedColumn<String>(
    'creator_label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creatorFingerprintMeta =
      const VerificationMeta('creatorFingerprint');
  @override
  late final GeneratedColumn<String> creatorFingerprint =
      GeneratedColumn<String>(
        'creator_fingerprint',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _signatureStatusMeta = const VerificationMeta(
    'signatureStatus',
  );
  @override
  late final GeneratedColumn<String> signatureStatus = GeneratedColumn<String>(
    'signature_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('UNSIGNED'),
  );
  static const VerificationMeta _importedAtUtcMeta = const VerificationMeta(
    'importedAtUtc',
  );
  @override
  late final GeneratedColumn<int> importedAtUtc = GeneratedColumn<int>(
    'imported_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    messId,
    originMessId,
    importedRevision,
    payloadChecksum,
    creatorLabel,
    creatorFingerprint,
    signatureStatus,
    importedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'menu_import_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<MenuImportRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('mess_id')) {
      context.handle(
        _messIdMeta,
        messId.isAcceptableOrUnknown(data['mess_id']!, _messIdMeta),
      );
    } else if (isInserting) {
      context.missing(_messIdMeta);
    }
    if (data.containsKey('origin_mess_id')) {
      context.handle(
        _originMessIdMeta,
        originMessId.isAcceptableOrUnknown(
          data['origin_mess_id']!,
          _originMessIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_originMessIdMeta);
    }
    if (data.containsKey('imported_revision')) {
      context.handle(
        _importedRevisionMeta,
        importedRevision.isAcceptableOrUnknown(
          data['imported_revision']!,
          _importedRevisionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_importedRevisionMeta);
    }
    if (data.containsKey('payload_checksum')) {
      context.handle(
        _payloadChecksumMeta,
        payloadChecksum.isAcceptableOrUnknown(
          data['payload_checksum']!,
          _payloadChecksumMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadChecksumMeta);
    }
    if (data.containsKey('creator_label')) {
      context.handle(
        _creatorLabelMeta,
        creatorLabel.isAcceptableOrUnknown(
          data['creator_label']!,
          _creatorLabelMeta,
        ),
      );
    }
    if (data.containsKey('creator_fingerprint')) {
      context.handle(
        _creatorFingerprintMeta,
        creatorFingerprint.isAcceptableOrUnknown(
          data['creator_fingerprint']!,
          _creatorFingerprintMeta,
        ),
      );
    }
    if (data.containsKey('signature_status')) {
      context.handle(
        _signatureStatusMeta,
        signatureStatus.isAcceptableOrUnknown(
          data['signature_status']!,
          _signatureStatusMeta,
        ),
      );
    }
    if (data.containsKey('imported_at_utc')) {
      context.handle(
        _importedAtUtcMeta,
        importedAtUtc.isAcceptableOrUnknown(
          data['imported_at_utc']!,
          _importedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_importedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MenuImportRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MenuImportRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      messId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mess_id'],
      )!,
      originMessId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin_mess_id'],
      )!,
      importedRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_revision'],
      )!,
      payloadChecksum: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_checksum'],
      )!,
      creatorLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creator_label'],
      ),
      creatorFingerprint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creator_fingerprint'],
      ),
      signatureStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}signature_status'],
      )!,
      importedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_at_utc'],
      )!,
    );
  }

  @override
  $MenuImportRecordsTable createAlias(String alias) {
    return $MenuImportRecordsTable(attachedDatabase, alias);
  }
}

class MenuImportRecord extends DataClass
    implements Insertable<MenuImportRecord> {
  final String id;
  final String messId;
  final String originMessId;
  final int importedRevision;
  final String payloadChecksum;
  final String? creatorLabel;
  final String? creatorFingerprint;
  final String signatureStatus;
  final int importedAtUtc;
  const MenuImportRecord({
    required this.id,
    required this.messId,
    required this.originMessId,
    required this.importedRevision,
    required this.payloadChecksum,
    this.creatorLabel,
    this.creatorFingerprint,
    required this.signatureStatus,
    required this.importedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['mess_id'] = Variable<String>(messId);
    map['origin_mess_id'] = Variable<String>(originMessId);
    map['imported_revision'] = Variable<int>(importedRevision);
    map['payload_checksum'] = Variable<String>(payloadChecksum);
    if (!nullToAbsent || creatorLabel != null) {
      map['creator_label'] = Variable<String>(creatorLabel);
    }
    if (!nullToAbsent || creatorFingerprint != null) {
      map['creator_fingerprint'] = Variable<String>(creatorFingerprint);
    }
    map['signature_status'] = Variable<String>(signatureStatus);
    map['imported_at_utc'] = Variable<int>(importedAtUtc);
    return map;
  }

  MenuImportRecordsCompanion toCompanion(bool nullToAbsent) {
    return MenuImportRecordsCompanion(
      id: Value(id),
      messId: Value(messId),
      originMessId: Value(originMessId),
      importedRevision: Value(importedRevision),
      payloadChecksum: Value(payloadChecksum),
      creatorLabel: creatorLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(creatorLabel),
      creatorFingerprint: creatorFingerprint == null && nullToAbsent
          ? const Value.absent()
          : Value(creatorFingerprint),
      signatureStatus: Value(signatureStatus),
      importedAtUtc: Value(importedAtUtc),
    );
  }

  factory MenuImportRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MenuImportRecord(
      id: serializer.fromJson<String>(json['id']),
      messId: serializer.fromJson<String>(json['messId']),
      originMessId: serializer.fromJson<String>(json['originMessId']),
      importedRevision: serializer.fromJson<int>(json['importedRevision']),
      payloadChecksum: serializer.fromJson<String>(json['payloadChecksum']),
      creatorLabel: serializer.fromJson<String?>(json['creatorLabel']),
      creatorFingerprint: serializer.fromJson<String?>(
        json['creatorFingerprint'],
      ),
      signatureStatus: serializer.fromJson<String>(json['signatureStatus']),
      importedAtUtc: serializer.fromJson<int>(json['importedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'messId': serializer.toJson<String>(messId),
      'originMessId': serializer.toJson<String>(originMessId),
      'importedRevision': serializer.toJson<int>(importedRevision),
      'payloadChecksum': serializer.toJson<String>(payloadChecksum),
      'creatorLabel': serializer.toJson<String?>(creatorLabel),
      'creatorFingerprint': serializer.toJson<String?>(creatorFingerprint),
      'signatureStatus': serializer.toJson<String>(signatureStatus),
      'importedAtUtc': serializer.toJson<int>(importedAtUtc),
    };
  }

  MenuImportRecord copyWith({
    String? id,
    String? messId,
    String? originMessId,
    int? importedRevision,
    String? payloadChecksum,
    Value<String?> creatorLabel = const Value.absent(),
    Value<String?> creatorFingerprint = const Value.absent(),
    String? signatureStatus,
    int? importedAtUtc,
  }) => MenuImportRecord(
    id: id ?? this.id,
    messId: messId ?? this.messId,
    originMessId: originMessId ?? this.originMessId,
    importedRevision: importedRevision ?? this.importedRevision,
    payloadChecksum: payloadChecksum ?? this.payloadChecksum,
    creatorLabel: creatorLabel.present ? creatorLabel.value : this.creatorLabel,
    creatorFingerprint: creatorFingerprint.present
        ? creatorFingerprint.value
        : this.creatorFingerprint,
    signatureStatus: signatureStatus ?? this.signatureStatus,
    importedAtUtc: importedAtUtc ?? this.importedAtUtc,
  );
  MenuImportRecord copyWithCompanion(MenuImportRecordsCompanion data) {
    return MenuImportRecord(
      id: data.id.present ? data.id.value : this.id,
      messId: data.messId.present ? data.messId.value : this.messId,
      originMessId: data.originMessId.present
          ? data.originMessId.value
          : this.originMessId,
      importedRevision: data.importedRevision.present
          ? data.importedRevision.value
          : this.importedRevision,
      payloadChecksum: data.payloadChecksum.present
          ? data.payloadChecksum.value
          : this.payloadChecksum,
      creatorLabel: data.creatorLabel.present
          ? data.creatorLabel.value
          : this.creatorLabel,
      creatorFingerprint: data.creatorFingerprint.present
          ? data.creatorFingerprint.value
          : this.creatorFingerprint,
      signatureStatus: data.signatureStatus.present
          ? data.signatureStatus.value
          : this.signatureStatus,
      importedAtUtc: data.importedAtUtc.present
          ? data.importedAtUtc.value
          : this.importedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MenuImportRecord(')
          ..write('id: $id, ')
          ..write('messId: $messId, ')
          ..write('originMessId: $originMessId, ')
          ..write('importedRevision: $importedRevision, ')
          ..write('payloadChecksum: $payloadChecksum, ')
          ..write('creatorLabel: $creatorLabel, ')
          ..write('creatorFingerprint: $creatorFingerprint, ')
          ..write('signatureStatus: $signatureStatus, ')
          ..write('importedAtUtc: $importedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    messId,
    originMessId,
    importedRevision,
    payloadChecksum,
    creatorLabel,
    creatorFingerprint,
    signatureStatus,
    importedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MenuImportRecord &&
          other.id == this.id &&
          other.messId == this.messId &&
          other.originMessId == this.originMessId &&
          other.importedRevision == this.importedRevision &&
          other.payloadChecksum == this.payloadChecksum &&
          other.creatorLabel == this.creatorLabel &&
          other.creatorFingerprint == this.creatorFingerprint &&
          other.signatureStatus == this.signatureStatus &&
          other.importedAtUtc == this.importedAtUtc);
}

class MenuImportRecordsCompanion extends UpdateCompanion<MenuImportRecord> {
  final Value<String> id;
  final Value<String> messId;
  final Value<String> originMessId;
  final Value<int> importedRevision;
  final Value<String> payloadChecksum;
  final Value<String?> creatorLabel;
  final Value<String?> creatorFingerprint;
  final Value<String> signatureStatus;
  final Value<int> importedAtUtc;
  final Value<int> rowid;
  const MenuImportRecordsCompanion({
    this.id = const Value.absent(),
    this.messId = const Value.absent(),
    this.originMessId = const Value.absent(),
    this.importedRevision = const Value.absent(),
    this.payloadChecksum = const Value.absent(),
    this.creatorLabel = const Value.absent(),
    this.creatorFingerprint = const Value.absent(),
    this.signatureStatus = const Value.absent(),
    this.importedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MenuImportRecordsCompanion.insert({
    required String id,
    required String messId,
    required String originMessId,
    required int importedRevision,
    required String payloadChecksum,
    this.creatorLabel = const Value.absent(),
    this.creatorFingerprint = const Value.absent(),
    this.signatureStatus = const Value.absent(),
    required int importedAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       messId = Value(messId),
       originMessId = Value(originMessId),
       importedRevision = Value(importedRevision),
       payloadChecksum = Value(payloadChecksum),
       importedAtUtc = Value(importedAtUtc);
  static Insertable<MenuImportRecord> custom({
    Expression<String>? id,
    Expression<String>? messId,
    Expression<String>? originMessId,
    Expression<int>? importedRevision,
    Expression<String>? payloadChecksum,
    Expression<String>? creatorLabel,
    Expression<String>? creatorFingerprint,
    Expression<String>? signatureStatus,
    Expression<int>? importedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (messId != null) 'mess_id': messId,
      if (originMessId != null) 'origin_mess_id': originMessId,
      if (importedRevision != null) 'imported_revision': importedRevision,
      if (payloadChecksum != null) 'payload_checksum': payloadChecksum,
      if (creatorLabel != null) 'creator_label': creatorLabel,
      if (creatorFingerprint != null) 'creator_fingerprint': creatorFingerprint,
      if (signatureStatus != null) 'signature_status': signatureStatus,
      if (importedAtUtc != null) 'imported_at_utc': importedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MenuImportRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? messId,
    Value<String>? originMessId,
    Value<int>? importedRevision,
    Value<String>? payloadChecksum,
    Value<String?>? creatorLabel,
    Value<String?>? creatorFingerprint,
    Value<String>? signatureStatus,
    Value<int>? importedAtUtc,
    Value<int>? rowid,
  }) {
    return MenuImportRecordsCompanion(
      id: id ?? this.id,
      messId: messId ?? this.messId,
      originMessId: originMessId ?? this.originMessId,
      importedRevision: importedRevision ?? this.importedRevision,
      payloadChecksum: payloadChecksum ?? this.payloadChecksum,
      creatorLabel: creatorLabel ?? this.creatorLabel,
      creatorFingerprint: creatorFingerprint ?? this.creatorFingerprint,
      signatureStatus: signatureStatus ?? this.signatureStatus,
      importedAtUtc: importedAtUtc ?? this.importedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (messId.present) {
      map['mess_id'] = Variable<String>(messId.value);
    }
    if (originMessId.present) {
      map['origin_mess_id'] = Variable<String>(originMessId.value);
    }
    if (importedRevision.present) {
      map['imported_revision'] = Variable<int>(importedRevision.value);
    }
    if (payloadChecksum.present) {
      map['payload_checksum'] = Variable<String>(payloadChecksum.value);
    }
    if (creatorLabel.present) {
      map['creator_label'] = Variable<String>(creatorLabel.value);
    }
    if (creatorFingerprint.present) {
      map['creator_fingerprint'] = Variable<String>(creatorFingerprint.value);
    }
    if (signatureStatus.present) {
      map['signature_status'] = Variable<String>(signatureStatus.value);
    }
    if (importedAtUtc.present) {
      map['imported_at_utc'] = Variable<int>(importedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MenuImportRecordsCompanion(')
          ..write('id: $id, ')
          ..write('messId: $messId, ')
          ..write('originMessId: $originMessId, ')
          ..write('importedRevision: $importedRevision, ')
          ..write('payloadChecksum: $payloadChecksum, ')
          ..write('creatorLabel: $creatorLabel, ')
          ..write('creatorFingerprint: $creatorFingerprint, ')
          ..write('signatureStatus: $signatureStatus, ')
          ..write('importedAtUtc: $importedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MessesTable messes = $MessesTable(this);
  late final $MenuCategoriesTable menuCategories = $MenuCategoriesTable(this);
  late final $MenuItemsTable menuItems = $MenuItemsTable(this);
  late final $MenuItemPriceHistoryTable menuItemPriceHistory =
      $MenuItemPriceHistoryTable(this);
  late final $MealPackagesTable mealPackages = $MealPackagesTable(this);
  late final $MealPackageComponentsTable mealPackageComponents =
      $MealPackageComponentsTable(this);
  late final $MealPackagePriceHistoryTable mealPackagePriceHistory =
      $MealPackagePriceHistoryTable(this);
  late final $MealSessionsTable mealSessions = $MealSessionsTable(this);
  late final $ConsumptionTransactionsTable consumptionTransactions =
      $ConsumptionTransactionsTable(this);
  late final $PackageConsumptionComponentsTable packageConsumptionComponents =
      $PackageConsumptionComponentsTable(this);
  late final $AuditLogsTable auditLogs = $AuditLogsTable(this);
  late final $BillReconciliationsTable billReconciliations =
      $BillReconciliationsTable(this);
  late final $BillPaymentsTable billPayments = $BillPaymentsTable(this);
  late final $BudgetsTable budgets = $BudgetsTable(this);
  late final $MenuImportRecordsTable menuImportRecords =
      $MenuImportRecordsTable(this);
  late final Index idxMessesArchived = Index(
    'idx_messes_archived',
    'CREATE INDEX idx_messes_archived ON messes (is_archived)',
  );
  late final Index idxMessesOrigin = Index(
    'idx_messes_origin',
    'CREATE INDEX idx_messes_origin ON messes (origin_mess_id)',
  );
  late final Index idxCategoriesMessOrder = Index(
    'idx_categories_mess_order',
    'CREATE INDEX idx_categories_mess_order ON menu_categories (mess_id, display_order)',
  );
  late final Index idxItemsMessCatActive = Index(
    'idx_items_mess_cat_active',
    'CREATE INDEX idx_items_mess_cat_active ON menu_items (mess_id, category_id, is_active)',
  );
  late final Index idxItemPriceLookup = Index(
    'idx_item_price_lookup',
    'CREATE INDEX idx_item_price_lookup ON menu_item_price_history (menu_item_id, effective_from_utc, effective_until_utc)',
  );
  late final Index idxItemPriceMess = Index(
    'idx_item_price_mess',
    'CREATE INDEX idx_item_price_mess ON menu_item_price_history (mess_id)',
  );
  late final Index idxPackagesMessActive = Index(
    'idx_packages_mess_active',
    'CREATE INDEX idx_packages_mess_active ON meal_packages (mess_id, is_active)',
  );
  late final Index idxPkgCompPackage = Index(
    'idx_pkg_comp_package',
    'CREATE INDEX idx_pkg_comp_package ON meal_package_components (package_id)',
  );
  late final Index idxPkgPriceLookup = Index(
    'idx_pkg_price_lookup',
    'CREATE INDEX idx_pkg_price_lookup ON meal_package_price_history (package_id, effective_from_utc, effective_until_utc)',
  );
  late final Index idxPkgPriceMess = Index(
    'idx_pkg_price_mess',
    'CREATE INDEX idx_pkg_price_mess ON meal_package_price_history (mess_id)',
  );
  late final Index idxTxMessConsumed = Index(
    'idx_tx_mess_consumed',
    'CREATE INDEX idx_tx_mess_consumed ON consumption_transactions (mess_id, consumed_at_utc)',
  );
  late final Index idxTxMessStatusConsumed = Index(
    'idx_tx_mess_status_consumed',
    'CREATE INDEX idx_tx_mess_status_consumed ON consumption_transactions (mess_id, transaction_status, consumed_at_utc)',
  );
  late final Index idxTxConsumedAt = Index(
    'idx_tx_consumed_at',
    'CREATE INDEX idx_tx_consumed_at ON consumption_transactions (consumed_at_utc)',
  );
  late final Index idxTxItem = Index(
    'idx_tx_item',
    'CREATE INDEX idx_tx_item ON consumption_transactions (menu_item_id)',
  );
  late final Index idxTxPackage = Index(
    'idx_tx_package',
    'CREATE INDEX idx_tx_package ON consumption_transactions (meal_package_id)',
  );
  late final Index idxPkgTxCompTx = Index(
    'idx_pkg_tx_comp_tx',
    'CREATE INDEX idx_pkg_tx_comp_tx ON package_consumption_components (package_transaction_id)',
  );
  late final Index idxAuditEntity = Index(
    'idx_audit_entity',
    'CREATE INDEX idx_audit_entity ON audit_logs (entity_type, entity_id)',
  );
  late final Index idxAuditTime = Index(
    'idx_audit_time',
    'CREATE INDEX idx_audit_time ON audit_logs (performed_at_utc)',
  );
  late final Index idxReconMessPeriod = Index(
    'idx_recon_mess_period',
    'CREATE INDEX idx_recon_mess_period ON bill_reconciliations (mess_id, billing_period_start_utc, billing_period_end_utc)',
  );
  late final Index idxPaymentsMessDate = Index(
    'idx_payments_mess_date',
    'CREATE INDEX idx_payments_mess_date ON bill_payments (mess_id, paid_at_utc)',
  );
  late final Index idxPaymentsRecon = Index(
    'idx_payments_recon',
    'CREATE INDEX idx_payments_recon ON bill_payments (reconciliation_id)',
  );
  late final Index idxBudgetsScopeMess = Index(
    'idx_budgets_scope_mess',
    'CREATE INDEX idx_budgets_scope_mess ON budgets (scope_type, mess_id)',
  );
  late final Index idxImportsMessRev = Index(
    'idx_imports_mess_rev',
    'CREATE INDEX idx_imports_mess_rev ON menu_import_records (mess_id, imported_revision)',
  );
  late final AuditDao auditDao = AuditDao(this as AppDatabase);
  late final MessDao messDao = MessDao(this as AppDatabase);
  late final MenuDao menuDao = MenuDao(this as AppDatabase);
  late final MealPackageDao mealPackageDao = MealPackageDao(
    this as AppDatabase,
  );
  late final ConsumptionDao consumptionDao = ConsumptionDao(
    this as AppDatabase,
  );
  late final ReconciliationDao reconciliationDao = ReconciliationDao(
    this as AppDatabase,
  );
  late final BudgetDao budgetDao = BudgetDao(this as AppDatabase);
  late final SharingDao sharingDao = SharingDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    messes,
    menuCategories,
    menuItems,
    menuItemPriceHistory,
    mealPackages,
    mealPackageComponents,
    mealPackagePriceHistory,
    mealSessions,
    consumptionTransactions,
    packageConsumptionComponents,
    auditLogs,
    billReconciliations,
    billPayments,
    budgets,
    menuImportRecords,
    idxMessesArchived,
    idxMessesOrigin,
    idxCategoriesMessOrder,
    idxItemsMessCatActive,
    idxItemPriceLookup,
    idxItemPriceMess,
    idxPackagesMessActive,
    idxPkgCompPackage,
    idxPkgPriceLookup,
    idxPkgPriceMess,
    idxTxMessConsumed,
    idxTxMessStatusConsumed,
    idxTxConsumedAt,
    idxTxItem,
    idxTxPackage,
    idxPkgTxCompTx,
    idxAuditEntity,
    idxAuditTime,
    idxReconMessPeriod,
    idxPaymentsMessDate,
    idxPaymentsRecon,
    idxBudgetsScopeMess,
    idxImportsMessRev,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'meal_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('consumption_transactions', kind: UpdateKind.update),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'bill_reconciliations',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('bill_payments', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$MessesTableCreateCompanionBuilder = MessesCompanion Function({
  required String id,
  required String name,
  Value<String> description,
  Value<String> location,
  Value<String> currencyCode,
  Value<String> timezone,
  Value<String?> originMessId,
  Value<int> sourceRevision,
  Value<bool> isImported,
  Value<bool> isArchived,
  Value<String?> creatorLabel,
  Value<String> notes,
  required int createdAtUtc,
  required int updatedAtUtc,
  Value<int?> lastImportedAtUtc,
  Value<int> rowid,
});
typedef $$MessesTableUpdateCompanionBuilder = MessesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> description,
  Value<String> location,
  Value<String> currencyCode,
  Value<String> timezone,
  Value<String?> originMessId,
  Value<int> sourceRevision,
  Value<bool> isImported,
  Value<bool> isArchived,
  Value<String?> creatorLabel,
  Value<String> notes,
  Value<int> createdAtUtc,
  Value<int> updatedAtUtc,
  Value<int?> lastImportedAtUtc,
  Value<int> rowid,
});

final class $$MessesTableReferences
    extends BaseReferences<_$AppDatabase, $MessesTable, Mess> {
  $$MessesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MenuCategoriesTable, List<MenuCategory>>
  _menuCategoriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.menuCategories,
    aliasName: 'messes__id__menu_categories__mess_id',
  );

  $$MenuCategoriesTableProcessedTableManager get menuCategoriesRefs {
    final manager = $$MenuCategoriesTableTableManager(
      $_db,
      $_db.menuCategories,
    ).filter((f) => f.messId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_menuCategoriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MenuItemsTable, List<MenuItem>>
  _menuItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.menuItems,
    aliasName: 'messes__id__menu_items__mess_id',
  );

  $$MenuItemsTableProcessedTableManager get menuItemsRefs {
    final manager = $$MenuItemsTableTableManager(
      $_db,
      $_db.menuItems,
    ).filter((f) => f.messId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_menuItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MenuItemPriceHistoryTable,
    List<MenuItemPriceHistoryData>
  >
  _menuItemPriceHistoryRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.menuItemPriceHistory,
        aliasName: 'messes__id__menu_item_price_history__mess_id',
      );

  $$MenuItemPriceHistoryTableProcessedTableManager
  get menuItemPriceHistoryRefs {
    final manager = $$MenuItemPriceHistoryTableTableManager(
      $_db,
      $_db.menuItemPriceHistory,
    ).filter((f) => f.messId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _menuItemPriceHistoryRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MealPackagesTable, List<MealPackage>>
  _mealPackagesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mealPackages,
    aliasName: 'messes__id__meal_packages__mess_id',
  );

  $$MealPackagesTableProcessedTableManager get mealPackagesRefs {
    final manager = $$MealPackagesTableTableManager(
      $_db,
      $_db.mealPackages,
    ).filter((f) => f.messId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mealPackagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MealPackagePriceHistoryTable,
    List<MealPackagePriceHistoryData>
  >
  _mealPackagePriceHistoryRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.mealPackagePriceHistory,
        aliasName: 'messes__id__meal_package_price_history__mess_id',
      );

  $$MealPackagePriceHistoryTableProcessedTableManager
  get mealPackagePriceHistoryRefs {
    final manager = $$MealPackagePriceHistoryTableTableManager(
      $_db,
      $_db.mealPackagePriceHistory,
    ).filter((f) => f.messId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _mealPackagePriceHistoryRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ConsumptionTransactionsTable,
    List<ConsumptionTransaction>
  >
  _consumptionTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.consumptionTransactions,
        aliasName: 'messes__id__consumption_transactions__mess_id',
      );

  $$ConsumptionTransactionsTableProcessedTableManager
  get consumptionTransactionsRefs {
    final manager = $$ConsumptionTransactionsTableTableManager(
      $_db,
      $_db.consumptionTransactions,
    ).filter((f) => f.messId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _consumptionTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $BillReconciliationsTable,
    List<BillReconciliation>
  >
  _billReconciliationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.billReconciliations,
        aliasName: 'messes__id__bill_reconciliations__mess_id',
      );

  $$BillReconciliationsTableProcessedTableManager get billReconciliationsRefs {
    final manager = $$BillReconciliationsTableTableManager(
      $_db,
      $_db.billReconciliations,
    ).filter((f) => f.messId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _billReconciliationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BillPaymentsTable, List<BillPayment>>
  _billPaymentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.billPayments,
    aliasName: 'messes__id__bill_payments__mess_id',
  );

  $$BillPaymentsTableProcessedTableManager get billPaymentsRefs {
    final manager = $$BillPaymentsTableTableManager(
      $_db,
      $_db.billPayments,
    ).filter((f) => f.messId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_billPaymentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BudgetsTable, List<Budget>> _budgetsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.budgets,
    aliasName: 'messes__id__budgets__mess_id',
  );

  $$BudgetsTableProcessedTableManager get budgetsRefs {
    final manager = $$BudgetsTableTableManager(
      $_db,
      $_db.budgets,
    ).filter((f) => f.messId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_budgetsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MenuImportRecordsTable, List<MenuImportRecord>>
  _menuImportRecordsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.menuImportRecords,
        aliasName: 'messes__id__menu_import_records__mess_id',
      );

  $$MenuImportRecordsTableProcessedTableManager get menuImportRecordsRefs {
    final manager = $$MenuImportRecordsTableTableManager(
      $_db,
      $_db.menuImportRecords,
    ).filter((f) => f.messId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _menuImportRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MessesTableFilterComposer
    extends Composer<_$AppDatabase, $MessesTable> {
  $$MessesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timezone => $composableBuilder(
    column: $table.timezone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originMessId => $composableBuilder(
    column: $table.originMessId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceRevision => $composableBuilder(
    column: $table.sourceRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isImported => $composableBuilder(
    column: $table.isImported,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creatorLabel => $composableBuilder(
    column: $table.creatorLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastImportedAtUtc => $composableBuilder(
    column: $table.lastImportedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> menuCategoriesRefs(
    Expression<bool> Function($$MenuCategoriesTableFilterComposer f) f,
  ) {
    final $$MenuCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.menuCategories,
      getReferencedColumn: (t) => t.messId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.menuCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> menuItemsRefs(
    Expression<bool> Function($$MenuItemsTableFilterComposer f) f,
  ) {
    final $$MenuItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.menuItems,
      getReferencedColumn: (t) => t.messId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuItemsTableFilterComposer(
            $db: $db,
            $table: $db.menuItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> menuItemPriceHistoryRefs(
    Expression<bool> Function($$MenuItemPriceHistoryTableFilterComposer f) f,
  ) {
    final $$MenuItemPriceHistoryTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.menuItemPriceHistory,
      getReferencedColumn: (t) => t.messId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuItemPriceHistoryTableFilterComposer(
            $db: $db,
            $table: $db.menuItemPriceHistory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> mealPackagesRefs(
    Expression<bool> Function($$MealPackagesTableFilterComposer f) f,
  ) {
    final $$MealPackagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealPackages,
      getReferencedColumn: (t) => t.messId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPackagesTableFilterComposer(
            $db: $db,
            $table: $db.mealPackages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> mealPackagePriceHistoryRefs(
    Expression<bool> Function($$MealPackagePriceHistoryTableFilterComposer f) f,
  ) {
    final $$MealPackagePriceHistoryTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.mealPackagePriceHistory,
          getReferencedColumn: (t) => t.messId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MealPackagePriceHistoryTableFilterComposer(
                $db: $db,
                $table: $db.mealPackagePriceHistory,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> consumptionTransactionsRefs(
    Expression<bool> Function($$ConsumptionTransactionsTableFilterComposer f) f,
  ) {
    final $$ConsumptionTransactionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.consumptionTransactions,
          getReferencedColumn: (t) => t.messId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConsumptionTransactionsTableFilterComposer(
                $db: $db,
                $table: $db.consumptionTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> billReconciliationsRefs(
    Expression<bool> Function($$BillReconciliationsTableFilterComposer f) f,
  ) {
    final $$BillReconciliationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.billReconciliations,
      getReferencedColumn: (t) => t.messId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BillReconciliationsTableFilterComposer(
            $db: $db,
            $table: $db.billReconciliations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> billPaymentsRefs(
    Expression<bool> Function($$BillPaymentsTableFilterComposer f) f,
  ) {
    final $$BillPaymentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.billPayments,
      getReferencedColumn: (t) => t.messId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BillPaymentsTableFilterComposer(
            $db: $db,
            $table: $db.billPayments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> budgetsRefs(
    Expression<bool> Function($$BudgetsTableFilterComposer f) f,
  ) {
    final $$BudgetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.budgets,
      getReferencedColumn: (t) => t.messId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BudgetsTableFilterComposer(
            $db: $db,
            $table: $db.budgets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> menuImportRecordsRefs(
    Expression<bool> Function($$MenuImportRecordsTableFilterComposer f) f,
  ) {
    final $$MenuImportRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.menuImportRecords,
      getReferencedColumn: (t) => t.messId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuImportRecordsTableFilterComposer(
            $db: $db,
            $table: $db.menuImportRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MessesTableOrderingComposer
    extends Composer<_$AppDatabase, $MessesTable> {
  $$MessesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timezone => $composableBuilder(
    column: $table.timezone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originMessId => $composableBuilder(
    column: $table.originMessId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceRevision => $composableBuilder(
    column: $table.sourceRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isImported => $composableBuilder(
    column: $table.isImported,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creatorLabel => $composableBuilder(
    column: $table.creatorLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastImportedAtUtc => $composableBuilder(
    column: $table.lastImportedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MessesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MessesTable> {
  $$MessesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get timezone =>
      $composableBuilder(column: $table.timezone, builder: (column) => column);

  GeneratedColumn<String> get originMessId => $composableBuilder(
    column: $table.originMessId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sourceRevision => $composableBuilder(
    column: $table.sourceRevision,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isImported => $composableBuilder(
    column: $table.isImported,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  GeneratedColumn<String> get creatorLabel => $composableBuilder(
    column: $table.creatorLabel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastImportedAtUtc => $composableBuilder(
    column: $table.lastImportedAtUtc,
    builder: (column) => column,
  );

  Expression<T> menuCategoriesRefs<T extends Object>(
    Expression<T> Function($$MenuCategoriesTableAnnotationComposer a) f,
  ) {
    final $$MenuCategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.menuCategories,
      getReferencedColumn: (t) => t.messId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuCategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.menuCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> menuItemsRefs<T extends Object>(
    Expression<T> Function($$MenuItemsTableAnnotationComposer a) f,
  ) {
    final $$MenuItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.menuItems,
      getReferencedColumn: (t) => t.messId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.menuItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> menuItemPriceHistoryRefs<T extends Object>(
    Expression<T> Function($$MenuItemPriceHistoryTableAnnotationComposer a) f,
  ) {
    final $$MenuItemPriceHistoryTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.menuItemPriceHistory,
          getReferencedColumn: (t) => t.messId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MenuItemPriceHistoryTableAnnotationComposer(
                $db: $db,
                $table: $db.menuItemPriceHistory,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> mealPackagesRefs<T extends Object>(
    Expression<T> Function($$MealPackagesTableAnnotationComposer a) f,
  ) {
    final $$MealPackagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealPackages,
      getReferencedColumn: (t) => t.messId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPackagesTableAnnotationComposer(
            $db: $db,
            $table: $db.mealPackages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> mealPackagePriceHistoryRefs<T extends Object>(
    Expression<T> Function($$MealPackagePriceHistoryTableAnnotationComposer a)
    f,
  ) {
    final $$MealPackagePriceHistoryTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.mealPackagePriceHistory,
          getReferencedColumn: (t) => t.messId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MealPackagePriceHistoryTableAnnotationComposer(
                $db: $db,
                $table: $db.mealPackagePriceHistory,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> consumptionTransactionsRefs<T extends Object>(
    Expression<T> Function($$ConsumptionTransactionsTableAnnotationComposer a)
    f,
  ) {
    final $$ConsumptionTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.consumptionTransactions,
          getReferencedColumn: (t) => t.messId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConsumptionTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.consumptionTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> billReconciliationsRefs<T extends Object>(
    Expression<T> Function($$BillReconciliationsTableAnnotationComposer a) f,
  ) {
    final $$BillReconciliationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.billReconciliations,
          getReferencedColumn: (t) => t.messId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$BillReconciliationsTableAnnotationComposer(
                $db: $db,
                $table: $db.billReconciliations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> billPaymentsRefs<T extends Object>(
    Expression<T> Function($$BillPaymentsTableAnnotationComposer a) f,
  ) {
    final $$BillPaymentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.billPayments,
      getReferencedColumn: (t) => t.messId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BillPaymentsTableAnnotationComposer(
            $db: $db,
            $table: $db.billPayments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> budgetsRefs<T extends Object>(
    Expression<T> Function($$BudgetsTableAnnotationComposer a) f,
  ) {
    final $$BudgetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.budgets,
      getReferencedColumn: (t) => t.messId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BudgetsTableAnnotationComposer(
            $db: $db,
            $table: $db.budgets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> menuImportRecordsRefs<T extends Object>(
    Expression<T> Function($$MenuImportRecordsTableAnnotationComposer a) f,
  ) {
    final $$MenuImportRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.menuImportRecords,
          getReferencedColumn: (t) => t.messId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MenuImportRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.menuImportRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MessesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MessesTable,
          Mess,
          $$MessesTableFilterComposer,
          $$MessesTableOrderingComposer,
          $$MessesTableAnnotationComposer,
          $$MessesTableCreateCompanionBuilder,
          $$MessesTableUpdateCompanionBuilder,
          (Mess, $$MessesTableReferences),
          Mess,
          PrefetchHooks Function({
            bool menuCategoriesRefs,
            bool menuItemsRefs,
            bool menuItemPriceHistoryRefs,
            bool mealPackagesRefs,
            bool mealPackagePriceHistoryRefs,
            bool consumptionTransactionsRefs,
            bool billReconciliationsRefs,
            bool billPaymentsRefs,
            bool budgetsRefs,
            bool menuImportRecordsRefs,
          })
        > {
  $$MessesTableTableManager(_$AppDatabase db, $MessesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MessesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MessesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MessesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> location = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String> timezone = const Value.absent(),
                Value<String?> originMessId = const Value.absent(),
                Value<int> sourceRevision = const Value.absent(),
                Value<bool> isImported = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<String?> creatorLabel = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<int?> lastImportedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MessesCompanion(
                id: id,
                name: name,
                description: description,
                location: location,
                currencyCode: currencyCode,
                timezone: timezone,
                originMessId: originMessId,
                sourceRevision: sourceRevision,
                isImported: isImported,
                isArchived: isArchived,
                creatorLabel: creatorLabel,
                notes: notes,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                lastImportedAtUtc: lastImportedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> description = const Value.absent(),
                Value<String> location = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String> timezone = const Value.absent(),
                Value<String?> originMessId = const Value.absent(),
                Value<int> sourceRevision = const Value.absent(),
                Value<bool> isImported = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<String?> creatorLabel = const Value.absent(),
                Value<String> notes = const Value.absent(),
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<int?> lastImportedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MessesCompanion.insert(
                id: id,
                name: name,
                description: description,
                location: location,
                currencyCode: currencyCode,
                timezone: timezone,
                originMessId: originMessId,
                sourceRevision: sourceRevision,
                isImported: isImported,
                isArchived: isArchived,
                creatorLabel: creatorLabel,
                notes: notes,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                lastImportedAtUtc: lastImportedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MessesTable, Mess>(table),
                  $$MessesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                menuCategoriesRefs = false,
                menuItemsRefs = false,
                menuItemPriceHistoryRefs = false,
                mealPackagesRefs = false,
                mealPackagePriceHistoryRefs = false,
                consumptionTransactionsRefs = false,
                billReconciliationsRefs = false,
                billPaymentsRefs = false,
                budgetsRefs = false,
                menuImportRecordsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (menuCategoriesRefs) db.menuCategories,
                    if (menuItemsRefs) db.menuItems,
                    if (menuItemPriceHistoryRefs) db.menuItemPriceHistory,
                    if (mealPackagesRefs) db.mealPackages,
                    if (mealPackagePriceHistoryRefs) db.mealPackagePriceHistory,
                    if (consumptionTransactionsRefs) db.consumptionTransactions,
                    if (billReconciliationsRefs) db.billReconciliations,
                    if (billPaymentsRefs) db.billPayments,
                    if (budgetsRefs) db.budgets,
                    if (menuImportRecordsRefs) db.menuImportRecords,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (menuCategoriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Mess,
                          $MessesTable,
                          MenuCategory,
                          $MenuCategoriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$MessesTableReferences
                              ._menuCategoriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MessesTableReferences(
                                db,
                                table,
                                p0,
                              ).menuCategoriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mess_id',
                          typedResults: items,
                        ),
                      if (menuItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Mess,
                          $MessesTable,
                          MenuItem,
                          $MenuItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MessesTableReferences
                              ._menuItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MessesTableReferences(
                                db,
                                table,
                                p0,
                              ).menuItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mess_id',
                          typedResults: items,
                        ),
                      if (menuItemPriceHistoryRefs)
                        await $_getPrefetchedDataByColumns<
                          Mess,
                          $MessesTable,
                          MenuItemPriceHistoryData,
                          $MenuItemPriceHistoryTable
                        >(
                          currentTable: table,
                          referencedTable: $$MessesTableReferences
                              ._menuItemPriceHistoryRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MessesTableReferences(
                                db,
                                table,
                                p0,
                              ).menuItemPriceHistoryRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mess_id',
                          typedResults: items,
                        ),
                      if (mealPackagesRefs)
                        await $_getPrefetchedDataByColumns<
                          Mess,
                          $MessesTable,
                          MealPackage,
                          $MealPackagesTable
                        >(
                          currentTable: table,
                          referencedTable: $$MessesTableReferences
                              ._mealPackagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MessesTableReferences(
                                db,
                                table,
                                p0,
                              ).mealPackagesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mess_id',
                          typedResults: items,
                        ),
                      if (mealPackagePriceHistoryRefs)
                        await $_getPrefetchedDataByColumns<
                          Mess,
                          $MessesTable,
                          MealPackagePriceHistoryData,
                          $MealPackagePriceHistoryTable
                        >(
                          currentTable: table,
                          referencedTable: $$MessesTableReferences
                              ._mealPackagePriceHistoryRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MessesTableReferences(
                                db,
                                table,
                                p0,
                              ).mealPackagePriceHistoryRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mess_id',
                          typedResults: items,
                        ),
                      if (consumptionTransactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Mess,
                          $MessesTable,
                          ConsumptionTransaction,
                          $ConsumptionTransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MessesTableReferences
                              ._consumptionTransactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MessesTableReferences(
                                db,
                                table,
                                p0,
                              ).consumptionTransactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mess_id',
                          typedResults: items,
                        ),
                      if (billReconciliationsRefs)
                        await $_getPrefetchedDataByColumns<
                          Mess,
                          $MessesTable,
                          BillReconciliation,
                          $BillReconciliationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MessesTableReferences
                              ._billReconciliationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MessesTableReferences(
                                db,
                                table,
                                p0,
                              ).billReconciliationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mess_id',
                          typedResults: items,
                        ),
                      if (billPaymentsRefs)
                        await $_getPrefetchedDataByColumns<
                          Mess,
                          $MessesTable,
                          BillPayment,
                          $BillPaymentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MessesTableReferences
                              ._billPaymentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MessesTableReferences(
                                db,
                                table,
                                p0,
                              ).billPaymentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mess_id',
                          typedResults: items,
                        ),
                      if (budgetsRefs)
                        await $_getPrefetchedDataByColumns<
                          Mess,
                          $MessesTable,
                          Budget,
                          $BudgetsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MessesTableReferences
                              ._budgetsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MessesTableReferences(
                                db,
                                table,
                                p0,
                              ).budgetsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mess_id',
                          typedResults: items,
                        ),
                      if (menuImportRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          Mess,
                          $MessesTable,
                          MenuImportRecord,
                          $MenuImportRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MessesTableReferences
                              ._menuImportRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MessesTableReferences(
                                db,
                                table,
                                p0,
                              ).menuImportRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mess_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MessesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MessesTable,
      Mess,
      $$MessesTableFilterComposer,
      $$MessesTableOrderingComposer,
      $$MessesTableAnnotationComposer,
      $$MessesTableCreateCompanionBuilder,
      $$MessesTableUpdateCompanionBuilder,
      (Mess, $$MessesTableReferences),
      Mess,
      PrefetchHooks Function({
        bool menuCategoriesRefs,
        bool menuItemsRefs,
        bool menuItemPriceHistoryRefs,
        bool mealPackagesRefs,
        bool mealPackagePriceHistoryRefs,
        bool consumptionTransactionsRefs,
        bool billReconciliationsRefs,
        bool billPaymentsRefs,
        bool budgetsRefs,
        bool menuImportRecordsRefs,
      })
    >;
typedef $$MenuCategoriesTableCreateCompanionBuilder =
    MenuCategoriesCompanion Function({
      required String id,
      required String messId,
      required String name,
      Value<String> description,
      Value<int> displayOrder,
      Value<bool> isArchived,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<int> rowid,
    });
typedef $$MenuCategoriesTableUpdateCompanionBuilder =
    MenuCategoriesCompanion Function({
      Value<String> id,
      Value<String> messId,
      Value<String> name,
      Value<String> description,
      Value<int> displayOrder,
      Value<bool> isArchived,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<int> rowid,
    });

final class $$MenuCategoriesTableReferences
    extends BaseReferences<_$AppDatabase, $MenuCategoriesTable, MenuCategory> {
  $$MenuCategoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MessesTable _messIdTable(_$AppDatabase db) =>
      db.messes.createAlias('menu_categories__mess_id__messes__id');

  $$MessesTableProcessedTableManager get messId {
    final $_column = $_itemColumn<String>('mess_id')!;

    final manager = $$MessesTableTableManager(
      $_db,
      $_db.messes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_messIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MenuItemsTable, List<MenuItem>>
  _menuItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.menuItems,
    aliasName: 'menu_categories__id__menu_items__category_id',
  );

  $$MenuItemsTableProcessedTableManager get menuItemsRefs {
    final manager = $$MenuItemsTableTableManager(
      $_db,
      $_db.menuItems,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_menuItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BudgetsTable, List<Budget>> _budgetsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.budgets,
    aliasName: 'menu_categories__id__budgets__category_id',
  );

  $$BudgetsTableProcessedTableManager get budgetsRefs {
    final manager = $$BudgetsTableTableManager(
      $_db,
      $_db.budgets,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_budgetsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MenuCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $MenuCategoriesTable> {
  $$MenuCategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$MessesTableFilterComposer get messId {
    final $$MessesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableFilterComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> menuItemsRefs(
    Expression<bool> Function($$MenuItemsTableFilterComposer f) f,
  ) {
    final $$MenuItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.menuItems,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuItemsTableFilterComposer(
            $db: $db,
            $table: $db.menuItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> budgetsRefs(
    Expression<bool> Function($$BudgetsTableFilterComposer f) f,
  ) {
    final $$BudgetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.budgets,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BudgetsTableFilterComposer(
            $db: $db,
            $table: $db.budgets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MenuCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $MenuCategoriesTable> {
  $$MenuCategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$MessesTableOrderingComposer get messId {
    final $$MessesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableOrderingComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MenuCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MenuCategoriesTable> {
  $$MenuCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  $$MessesTableAnnotationComposer get messId {
    final $$MessesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableAnnotationComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> menuItemsRefs<T extends Object>(
    Expression<T> Function($$MenuItemsTableAnnotationComposer a) f,
  ) {
    final $$MenuItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.menuItems,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.menuItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> budgetsRefs<T extends Object>(
    Expression<T> Function($$BudgetsTableAnnotationComposer a) f,
  ) {
    final $$BudgetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.budgets,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BudgetsTableAnnotationComposer(
            $db: $db,
            $table: $db.budgets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MenuCategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MenuCategoriesTable,
          MenuCategory,
          $$MenuCategoriesTableFilterComposer,
          $$MenuCategoriesTableOrderingComposer,
          $$MenuCategoriesTableAnnotationComposer,
          $$MenuCategoriesTableCreateCompanionBuilder,
          $$MenuCategoriesTableUpdateCompanionBuilder,
          (MenuCategory, $$MenuCategoriesTableReferences),
          MenuCategory,
          PrefetchHooks Function({
            bool messId,
            bool menuItemsRefs,
            bool budgetsRefs,
          })
        > {
  $$MenuCategoriesTableTableManager(
    _$AppDatabase db,
    $MenuCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MenuCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MenuCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MenuCategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> messId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> displayOrder = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MenuCategoriesCompanion(
                id: id,
                messId: messId,
                name: name,
                description: description,
                displayOrder: displayOrder,
                isArchived: isArchived,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String messId,
                required String name,
                Value<String> description = const Value.absent(),
                Value<int> displayOrder = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => MenuCategoriesCompanion.insert(
                id: id,
                messId: messId,
                name: name,
                description: description,
                displayOrder: displayOrder,
                isArchived: isArchived,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MenuCategoriesTable, MenuCategory>(table),
                  $$MenuCategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({messId = false, menuItemsRefs = false, budgetsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (menuItemsRefs) db.menuItems,
                    if (budgetsRefs) db.budgets,
                  ],
                  addJoins:
                      <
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
                          dynamic
                        >
                      >(state) {
                        if (messId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.messId,
                            referencedTable: $$MenuCategoriesTableReferences
                                ._messIdTable(db),
                            referencedColumn: $$MenuCategoriesTableReferences
                                ._messIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (menuItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          MenuCategory,
                          $MenuCategoriesTable,
                          MenuItem,
                          $MenuItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MenuCategoriesTableReferences
                              ._menuItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MenuCategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).menuItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'category_id',
                          typedResults: items,
                        ),
                      if (budgetsRefs)
                        await $_getPrefetchedDataByColumns<
                          MenuCategory,
                          $MenuCategoriesTable,
                          Budget,
                          $BudgetsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MenuCategoriesTableReferences
                              ._budgetsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MenuCategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).budgetsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'category_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MenuCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MenuCategoriesTable,
      MenuCategory,
      $$MenuCategoriesTableFilterComposer,
      $$MenuCategoriesTableOrderingComposer,
      $$MenuCategoriesTableAnnotationComposer,
      $$MenuCategoriesTableCreateCompanionBuilder,
      $$MenuCategoriesTableUpdateCompanionBuilder,
      (MenuCategory, $$MenuCategoriesTableReferences),
      MenuCategory,
      PrefetchHooks Function({
        bool messId,
        bool menuItemsRefs,
        bool budgetsRefs,
      })
    >;
typedef $$MenuItemsTableCreateCompanionBuilder = MenuItemsCompanion Function({
  required String id,
  required String messId,
  required String categoryId,
  required String itemName,
  Value<String> description,
  Value<String> defaultUnit,
  Value<int> displayOrder,
  Value<bool> isActive,
  required int createdAtUtc,
  required int updatedAtUtc,
  Value<int?> archivedAtUtc,
  Value<int> rowid,
});
typedef $$MenuItemsTableUpdateCompanionBuilder = MenuItemsCompanion Function({
  Value<String> id,
  Value<String> messId,
  Value<String> categoryId,
  Value<String> itemName,
  Value<String> description,
  Value<String> defaultUnit,
  Value<int> displayOrder,
  Value<bool> isActive,
  Value<int> createdAtUtc,
  Value<int> updatedAtUtc,
  Value<int?> archivedAtUtc,
  Value<int> rowid,
});

final class $$MenuItemsTableReferences
    extends BaseReferences<_$AppDatabase, $MenuItemsTable, MenuItem> {
  $$MenuItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MessesTable _messIdTable(_$AppDatabase db) =>
      db.messes.createAlias('menu_items__mess_id__messes__id');

  $$MessesTableProcessedTableManager get messId {
    final $_column = $_itemColumn<String>('mess_id')!;

    final manager = $$MessesTableTableManager(
      $_db,
      $_db.messes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_messIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MenuCategoriesTable _categoryIdTable(_$AppDatabase db) => db
      .menuCategories
      .createAlias('menu_items__category_id__menu_categories__id');

  $$MenuCategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<String>('category_id')!;

    final manager = $$MenuCategoriesTableTableManager(
      $_db,
      $_db.menuCategories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $MenuItemPriceHistoryTable,
    List<MenuItemPriceHistoryData>
  >
  _menuItemPriceHistoryRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.menuItemPriceHistory,
        aliasName: 'menu_items__id__menu_item_price_history__menu_item_id',
      );

  $$MenuItemPriceHistoryTableProcessedTableManager
  get menuItemPriceHistoryRefs {
    final manager = $$MenuItemPriceHistoryTableTableManager(
      $_db,
      $_db.menuItemPriceHistory,
    ).filter((f) => f.menuItemId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _menuItemPriceHistoryRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MealPackageComponentsTable,
    List<MealPackageComponent>
  >
  _mealPackageComponentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.mealPackageComponents,
        aliasName: 'menu_items__id__meal_package_components__menu_item_id',
      );

  $$MealPackageComponentsTableProcessedTableManager
  get mealPackageComponentsRefs {
    final manager = $$MealPackageComponentsTableTableManager(
      $_db,
      $_db.mealPackageComponents,
    ).filter((f) => f.menuItemId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _mealPackageComponentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ConsumptionTransactionsTable,
    List<ConsumptionTransaction>
  >
  _consumptionTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.consumptionTransactions,
        aliasName: 'menu_items__id__consumption_transactions__menu_item_id',
      );

  $$ConsumptionTransactionsTableProcessedTableManager
  get consumptionTransactionsRefs {
    final manager = $$ConsumptionTransactionsTableTableManager(
      $_db,
      $_db.consumptionTransactions,
    ).filter((f) => f.menuItemId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _consumptionTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MenuItemsTableFilterComposer
    extends Composer<_$AppDatabase, $MenuItemsTable> {
  $$MenuItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defaultUnit => $composableBuilder(
    column: $table.defaultUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get archivedAtUtc => $composableBuilder(
    column: $table.archivedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$MessesTableFilterComposer get messId {
    final $$MessesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableFilterComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MenuCategoriesTableFilterComposer get categoryId {
    final $$MenuCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.menuCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.menuCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> menuItemPriceHistoryRefs(
    Expression<bool> Function($$MenuItemPriceHistoryTableFilterComposer f) f,
  ) {
    final $$MenuItemPriceHistoryTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.menuItemPriceHistory,
      getReferencedColumn: (t) => t.menuItemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuItemPriceHistoryTableFilterComposer(
            $db: $db,
            $table: $db.menuItemPriceHistory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> mealPackageComponentsRefs(
    Expression<bool> Function($$MealPackageComponentsTableFilterComposer f) f,
  ) {
    final $$MealPackageComponentsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.mealPackageComponents,
          getReferencedColumn: (t) => t.menuItemId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MealPackageComponentsTableFilterComposer(
                $db: $db,
                $table: $db.mealPackageComponents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> consumptionTransactionsRefs(
    Expression<bool> Function($$ConsumptionTransactionsTableFilterComposer f) f,
  ) {
    final $$ConsumptionTransactionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.consumptionTransactions,
          getReferencedColumn: (t) => t.menuItemId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConsumptionTransactionsTableFilterComposer(
                $db: $db,
                $table: $db.consumptionTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MenuItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $MenuItemsTable> {
  $$MenuItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultUnit => $composableBuilder(
    column: $table.defaultUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get archivedAtUtc => $composableBuilder(
    column: $table.archivedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$MessesTableOrderingComposer get messId {
    final $$MessesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableOrderingComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MenuCategoriesTableOrderingComposer get categoryId {
    final $$MenuCategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.menuCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuCategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.menuCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MenuItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MenuItemsTable> {
  $$MenuItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get defaultUnit => $composableBuilder(
    column: $table.defaultUnit,
    builder: (column) => column,
  );

  GeneratedColumn<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get archivedAtUtc => $composableBuilder(
    column: $table.archivedAtUtc,
    builder: (column) => column,
  );

  $$MessesTableAnnotationComposer get messId {
    final $$MessesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableAnnotationComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MenuCategoriesTableAnnotationComposer get categoryId {
    final $$MenuCategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.menuCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuCategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.menuCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> menuItemPriceHistoryRefs<T extends Object>(
    Expression<T> Function($$MenuItemPriceHistoryTableAnnotationComposer a) f,
  ) {
    final $$MenuItemPriceHistoryTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.menuItemPriceHistory,
          getReferencedColumn: (t) => t.menuItemId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MenuItemPriceHistoryTableAnnotationComposer(
                $db: $db,
                $table: $db.menuItemPriceHistory,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> mealPackageComponentsRefs<T extends Object>(
    Expression<T> Function($$MealPackageComponentsTableAnnotationComposer a) f,
  ) {
    final $$MealPackageComponentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.mealPackageComponents,
          getReferencedColumn: (t) => t.menuItemId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MealPackageComponentsTableAnnotationComposer(
                $db: $db,
                $table: $db.mealPackageComponents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> consumptionTransactionsRefs<T extends Object>(
    Expression<T> Function($$ConsumptionTransactionsTableAnnotationComposer a)
    f,
  ) {
    final $$ConsumptionTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.consumptionTransactions,
          getReferencedColumn: (t) => t.menuItemId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConsumptionTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.consumptionTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MenuItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MenuItemsTable,
          MenuItem,
          $$MenuItemsTableFilterComposer,
          $$MenuItemsTableOrderingComposer,
          $$MenuItemsTableAnnotationComposer,
          $$MenuItemsTableCreateCompanionBuilder,
          $$MenuItemsTableUpdateCompanionBuilder,
          (MenuItem, $$MenuItemsTableReferences),
          MenuItem,
          PrefetchHooks Function({
            bool messId,
            bool categoryId,
            bool menuItemPriceHistoryRefs,
            bool mealPackageComponentsRefs,
            bool consumptionTransactionsRefs,
          })
        > {
  $$MenuItemsTableTableManager(_$AppDatabase db, $MenuItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MenuItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MenuItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MenuItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> messId = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> defaultUnit = const Value.absent(),
                Value<int> displayOrder = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<int?> archivedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MenuItemsCompanion(
                id: id,
                messId: messId,
                categoryId: categoryId,
                itemName: itemName,
                description: description,
                defaultUnit: defaultUnit,
                displayOrder: displayOrder,
                isActive: isActive,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                archivedAtUtc: archivedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String messId,
                required String categoryId,
                required String itemName,
                Value<String> description = const Value.absent(),
                Value<String> defaultUnit = const Value.absent(),
                Value<int> displayOrder = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<int?> archivedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MenuItemsCompanion.insert(
                id: id,
                messId: messId,
                categoryId: categoryId,
                itemName: itemName,
                description: description,
                defaultUnit: defaultUnit,
                displayOrder: displayOrder,
                isActive: isActive,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                archivedAtUtc: archivedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MenuItemsTable, MenuItem>(table),
                  $$MenuItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                messId = false,
                categoryId = false,
                menuItemPriceHistoryRefs = false,
                mealPackageComponentsRefs = false,
                consumptionTransactionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (menuItemPriceHistoryRefs) db.menuItemPriceHistory,
                    if (mealPackageComponentsRefs) db.mealPackageComponents,
                    if (consumptionTransactionsRefs) db.consumptionTransactions,
                  ],
                  addJoins:
                      <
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
                          dynamic
                        >
                      >(state) {
                        if (messId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.messId,
                            referencedTable: $$MenuItemsTableReferences
                                ._messIdTable(db),
                            referencedColumn: $$MenuItemsTableReferences
                                ._messIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (categoryId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.categoryId,
                            referencedTable: $$MenuItemsTableReferences
                                ._categoryIdTable(db),
                            referencedColumn: $$MenuItemsTableReferences
                                ._categoryIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (menuItemPriceHistoryRefs)
                        await $_getPrefetchedDataByColumns<
                          MenuItem,
                          $MenuItemsTable,
                          MenuItemPriceHistoryData,
                          $MenuItemPriceHistoryTable
                        >(
                          currentTable: table,
                          referencedTable: $$MenuItemsTableReferences
                              ._menuItemPriceHistoryRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MenuItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).menuItemPriceHistoryRefs,
                          currentColumn: 'id',
                          referencedColumn: 'menu_item_id',
                          typedResults: items,
                        ),
                      if (mealPackageComponentsRefs)
                        await $_getPrefetchedDataByColumns<
                          MenuItem,
                          $MenuItemsTable,
                          MealPackageComponent,
                          $MealPackageComponentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MenuItemsTableReferences
                              ._mealPackageComponentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MenuItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).mealPackageComponentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'menu_item_id',
                          typedResults: items,
                        ),
                      if (consumptionTransactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          MenuItem,
                          $MenuItemsTable,
                          ConsumptionTransaction,
                          $ConsumptionTransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MenuItemsTableReferences
                              ._consumptionTransactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MenuItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).consumptionTransactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'menu_item_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MenuItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MenuItemsTable,
      MenuItem,
      $$MenuItemsTableFilterComposer,
      $$MenuItemsTableOrderingComposer,
      $$MenuItemsTableAnnotationComposer,
      $$MenuItemsTableCreateCompanionBuilder,
      $$MenuItemsTableUpdateCompanionBuilder,
      (MenuItem, $$MenuItemsTableReferences),
      MenuItem,
      PrefetchHooks Function({
        bool messId,
        bool categoryId,
        bool menuItemPriceHistoryRefs,
        bool mealPackageComponentsRefs,
        bool consumptionTransactionsRefs,
      })
    >;
typedef $$MenuItemPriceHistoryTableCreateCompanionBuilder =
    MenuItemPriceHistoryCompanion Function({
      required String id,
      required String messId,
      required String menuItemId,
      required int priceInPaise,
      required int effectiveFromUtc,
      Value<int?> effectiveUntilUtc,
      Value<int> priceRevision,
      required int createdAtUtc,
      Value<int> rowid,
    });
typedef $$MenuItemPriceHistoryTableUpdateCompanionBuilder =
    MenuItemPriceHistoryCompanion Function({
      Value<String> id,
      Value<String> messId,
      Value<String> menuItemId,
      Value<int> priceInPaise,
      Value<int> effectiveFromUtc,
      Value<int?> effectiveUntilUtc,
      Value<int> priceRevision,
      Value<int> createdAtUtc,
      Value<int> rowid,
    });

final class $$MenuItemPriceHistoryTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MenuItemPriceHistoryTable,
          MenuItemPriceHistoryData
        > {
  $$MenuItemPriceHistoryTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MessesTable _messIdTable(_$AppDatabase db) =>
      db.messes.createAlias('menu_item_price_history__mess_id__messes__id');

  $$MessesTableProcessedTableManager get messId {
    final $_column = $_itemColumn<String>('mess_id')!;

    final manager = $$MessesTableTableManager(
      $_db,
      $_db.messes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_messIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MenuItemsTable _menuItemIdTable(_$AppDatabase db) => db.menuItems
      .createAlias('menu_item_price_history__menu_item_id__menu_items__id');

  $$MenuItemsTableProcessedTableManager get menuItemId {
    final $_column = $_itemColumn<String>('menu_item_id')!;

    final manager = $$MenuItemsTableTableManager(
      $_db,
      $_db.menuItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_menuItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MenuItemPriceHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $MenuItemPriceHistoryTable> {
  $$MenuItemPriceHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priceInPaise => $composableBuilder(
    column: $table.priceInPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get effectiveFromUtc => $composableBuilder(
    column: $table.effectiveFromUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get effectiveUntilUtc => $composableBuilder(
    column: $table.effectiveUntilUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priceRevision => $composableBuilder(
    column: $table.priceRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$MessesTableFilterComposer get messId {
    final $$MessesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableFilterComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MenuItemsTableFilterComposer get menuItemId {
    final $$MenuItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.menuItemId,
      referencedTable: $db.menuItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuItemsTableFilterComposer(
            $db: $db,
            $table: $db.menuItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MenuItemPriceHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $MenuItemPriceHistoryTable> {
  $$MenuItemPriceHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priceInPaise => $composableBuilder(
    column: $table.priceInPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get effectiveFromUtc => $composableBuilder(
    column: $table.effectiveFromUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get effectiveUntilUtc => $composableBuilder(
    column: $table.effectiveUntilUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priceRevision => $composableBuilder(
    column: $table.priceRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$MessesTableOrderingComposer get messId {
    final $$MessesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableOrderingComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MenuItemsTableOrderingComposer get menuItemId {
    final $$MenuItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.menuItemId,
      referencedTable: $db.menuItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuItemsTableOrderingComposer(
            $db: $db,
            $table: $db.menuItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MenuItemPriceHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $MenuItemPriceHistoryTable> {
  $$MenuItemPriceHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get priceInPaise => $composableBuilder(
    column: $table.priceInPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get effectiveFromUtc => $composableBuilder(
    column: $table.effectiveFromUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get effectiveUntilUtc => $composableBuilder(
    column: $table.effectiveUntilUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get priceRevision => $composableBuilder(
    column: $table.priceRevision,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  $$MessesTableAnnotationComposer get messId {
    final $$MessesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableAnnotationComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MenuItemsTableAnnotationComposer get menuItemId {
    final $$MenuItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.menuItemId,
      referencedTable: $db.menuItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.menuItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MenuItemPriceHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MenuItemPriceHistoryTable,
          MenuItemPriceHistoryData,
          $$MenuItemPriceHistoryTableFilterComposer,
          $$MenuItemPriceHistoryTableOrderingComposer,
          $$MenuItemPriceHistoryTableAnnotationComposer,
          $$MenuItemPriceHistoryTableCreateCompanionBuilder,
          $$MenuItemPriceHistoryTableUpdateCompanionBuilder,
          (MenuItemPriceHistoryData, $$MenuItemPriceHistoryTableReferences),
          MenuItemPriceHistoryData,
          PrefetchHooks Function({bool messId, bool menuItemId})
        > {
  $$MenuItemPriceHistoryTableTableManager(
    _$AppDatabase db,
    $MenuItemPriceHistoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MenuItemPriceHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MenuItemPriceHistoryTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MenuItemPriceHistoryTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> messId = const Value.absent(),
                Value<String> menuItemId = const Value.absent(),
                Value<int> priceInPaise = const Value.absent(),
                Value<int> effectiveFromUtc = const Value.absent(),
                Value<int?> effectiveUntilUtc = const Value.absent(),
                Value<int> priceRevision = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MenuItemPriceHistoryCompanion(
                id: id,
                messId: messId,
                menuItemId: menuItemId,
                priceInPaise: priceInPaise,
                effectiveFromUtc: effectiveFromUtc,
                effectiveUntilUtc: effectiveUntilUtc,
                priceRevision: priceRevision,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String messId,
                required String menuItemId,
                required int priceInPaise,
                required int effectiveFromUtc,
                Value<int?> effectiveUntilUtc = const Value.absent(),
                Value<int> priceRevision = const Value.absent(),
                required int createdAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => MenuItemPriceHistoryCompanion.insert(
                id: id,
                messId: messId,
                menuItemId: menuItemId,
                priceInPaise: priceInPaise,
                effectiveFromUtc: effectiveFromUtc,
                effectiveUntilUtc: effectiveUntilUtc,
                priceRevision: priceRevision,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MenuItemPriceHistoryTable,
                    MenuItemPriceHistoryData
                  >(table),
                  $$MenuItemPriceHistoryTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({messId = false, menuItemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (messId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.messId,
                        referencedTable: $$MenuItemPriceHistoryTableReferences
                            ._messIdTable(db),
                        referencedColumn: $$MenuItemPriceHistoryTableReferences
                            ._messIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (menuItemId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.menuItemId,
                        referencedTable: $$MenuItemPriceHistoryTableReferences
                            ._menuItemIdTable(db),
                        referencedColumn: $$MenuItemPriceHistoryTableReferences
                            ._menuItemIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MenuItemPriceHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MenuItemPriceHistoryTable,
      MenuItemPriceHistoryData,
      $$MenuItemPriceHistoryTableFilterComposer,
      $$MenuItemPriceHistoryTableOrderingComposer,
      $$MenuItemPriceHistoryTableAnnotationComposer,
      $$MenuItemPriceHistoryTableCreateCompanionBuilder,
      $$MenuItemPriceHistoryTableUpdateCompanionBuilder,
      (MenuItemPriceHistoryData, $$MenuItemPriceHistoryTableReferences),
      MenuItemPriceHistoryData,
      PrefetchHooks Function({bool messId, bool menuItemId})
    >;
typedef $$MealPackagesTableCreateCompanionBuilder =
    MealPackagesCompanion Function({
      required String id,
      required String messId,
      required String packageName,
      Value<String> description,
      Value<bool> isActive,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<int?> archivedAtUtc,
      Value<int> rowid,
    });
typedef $$MealPackagesTableUpdateCompanionBuilder =
    MealPackagesCompanion Function({
      Value<String> id,
      Value<String> messId,
      Value<String> packageName,
      Value<String> description,
      Value<bool> isActive,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<int?> archivedAtUtc,
      Value<int> rowid,
    });

final class $$MealPackagesTableReferences
    extends BaseReferences<_$AppDatabase, $MealPackagesTable, MealPackage> {
  $$MealPackagesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MessesTable _messIdTable(_$AppDatabase db) =>
      db.messes.createAlias('meal_packages__mess_id__messes__id');

  $$MessesTableProcessedTableManager get messId {
    final $_column = $_itemColumn<String>('mess_id')!;

    final manager = $$MessesTableTableManager(
      $_db,
      $_db.messes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_messIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $MealPackageComponentsTable,
    List<MealPackageComponent>
  >
  _mealPackageComponentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.mealPackageComponents,
        aliasName: 'meal_packages__id__meal_package_components__package_id',
      );

  $$MealPackageComponentsTableProcessedTableManager
  get mealPackageComponentsRefs {
    final manager = $$MealPackageComponentsTableTableManager(
      $_db,
      $_db.mealPackageComponents,
    ).filter((f) => f.packageId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _mealPackageComponentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MealPackagePriceHistoryTable,
    List<MealPackagePriceHistoryData>
  >
  _mealPackagePriceHistoryRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.mealPackagePriceHistory,
        aliasName: 'meal_packages__id__meal_package_price_history__package_id',
      );

  $$MealPackagePriceHistoryTableProcessedTableManager
  get mealPackagePriceHistoryRefs {
    final manager = $$MealPackagePriceHistoryTableTableManager(
      $_db,
      $_db.mealPackagePriceHistory,
    ).filter((f) => f.packageId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _mealPackagePriceHistoryRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ConsumptionTransactionsTable,
    List<ConsumptionTransaction>
  >
  _consumptionTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.consumptionTransactions,
        aliasName:
            'meal_packages__id__consumption_transactions__meal_package_id',
      );

  $$ConsumptionTransactionsTableProcessedTableManager
  get consumptionTransactionsRefs {
    final manager = $$ConsumptionTransactionsTableTableManager(
      $_db,
      $_db.consumptionTransactions,
    ).filter((f) => f.mealPackageId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _consumptionTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MealPackagesTableFilterComposer
    extends Composer<_$AppDatabase, $MealPackagesTable> {
  $$MealPackagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get archivedAtUtc => $composableBuilder(
    column: $table.archivedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$MessesTableFilterComposer get messId {
    final $$MessesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableFilterComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> mealPackageComponentsRefs(
    Expression<bool> Function($$MealPackageComponentsTableFilterComposer f) f,
  ) {
    final $$MealPackageComponentsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.mealPackageComponents,
          getReferencedColumn: (t) => t.packageId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MealPackageComponentsTableFilterComposer(
                $db: $db,
                $table: $db.mealPackageComponents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> mealPackagePriceHistoryRefs(
    Expression<bool> Function($$MealPackagePriceHistoryTableFilterComposer f) f,
  ) {
    final $$MealPackagePriceHistoryTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.mealPackagePriceHistory,
          getReferencedColumn: (t) => t.packageId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MealPackagePriceHistoryTableFilterComposer(
                $db: $db,
                $table: $db.mealPackagePriceHistory,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> consumptionTransactionsRefs(
    Expression<bool> Function($$ConsumptionTransactionsTableFilterComposer f) f,
  ) {
    final $$ConsumptionTransactionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.consumptionTransactions,
          getReferencedColumn: (t) => t.mealPackageId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConsumptionTransactionsTableFilterComposer(
                $db: $db,
                $table: $db.consumptionTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MealPackagesTableOrderingComposer
    extends Composer<_$AppDatabase, $MealPackagesTable> {
  $$MealPackagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get archivedAtUtc => $composableBuilder(
    column: $table.archivedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$MessesTableOrderingComposer get messId {
    final $$MessesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableOrderingComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealPackagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealPackagesTable> {
  $$MealPackagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get archivedAtUtc => $composableBuilder(
    column: $table.archivedAtUtc,
    builder: (column) => column,
  );

  $$MessesTableAnnotationComposer get messId {
    final $$MessesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableAnnotationComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> mealPackageComponentsRefs<T extends Object>(
    Expression<T> Function($$MealPackageComponentsTableAnnotationComposer a) f,
  ) {
    final $$MealPackageComponentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.mealPackageComponents,
          getReferencedColumn: (t) => t.packageId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MealPackageComponentsTableAnnotationComposer(
                $db: $db,
                $table: $db.mealPackageComponents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> mealPackagePriceHistoryRefs<T extends Object>(
    Expression<T> Function($$MealPackagePriceHistoryTableAnnotationComposer a)
    f,
  ) {
    final $$MealPackagePriceHistoryTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.mealPackagePriceHistory,
          getReferencedColumn: (t) => t.packageId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MealPackagePriceHistoryTableAnnotationComposer(
                $db: $db,
                $table: $db.mealPackagePriceHistory,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> consumptionTransactionsRefs<T extends Object>(
    Expression<T> Function($$ConsumptionTransactionsTableAnnotationComposer a)
    f,
  ) {
    final $$ConsumptionTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.consumptionTransactions,
          getReferencedColumn: (t) => t.mealPackageId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConsumptionTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.consumptionTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MealPackagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealPackagesTable,
          MealPackage,
          $$MealPackagesTableFilterComposer,
          $$MealPackagesTableOrderingComposer,
          $$MealPackagesTableAnnotationComposer,
          $$MealPackagesTableCreateCompanionBuilder,
          $$MealPackagesTableUpdateCompanionBuilder,
          (MealPackage, $$MealPackagesTableReferences),
          MealPackage,
          PrefetchHooks Function({
            bool messId,
            bool mealPackageComponentsRefs,
            bool mealPackagePriceHistoryRefs,
            bool consumptionTransactionsRefs,
          })
        > {
  $$MealPackagesTableTableManager(_$AppDatabase db, $MealPackagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealPackagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealPackagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealPackagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> messId = const Value.absent(),
                Value<String> packageName = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<int?> archivedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealPackagesCompanion(
                id: id,
                messId: messId,
                packageName: packageName,
                description: description,
                isActive: isActive,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                archivedAtUtc: archivedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String messId,
                required String packageName,
                Value<String> description = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<int?> archivedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealPackagesCompanion.insert(
                id: id,
                messId: messId,
                packageName: packageName,
                description: description,
                isActive: isActive,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                archivedAtUtc: archivedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MealPackagesTable, MealPackage>(table),
                  $$MealPackagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                messId = false,
                mealPackageComponentsRefs = false,
                mealPackagePriceHistoryRefs = false,
                consumptionTransactionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (mealPackageComponentsRefs) db.mealPackageComponents,
                    if (mealPackagePriceHistoryRefs) db.mealPackagePriceHistory,
                    if (consumptionTransactionsRefs) db.consumptionTransactions,
                  ],
                  addJoins:
                      <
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
                          dynamic
                        >
                      >(state) {
                        if (messId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.messId,
                            referencedTable: $$MealPackagesTableReferences
                                ._messIdTable(db),
                            referencedColumn: $$MealPackagesTableReferences
                                ._messIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (mealPackageComponentsRefs)
                        await $_getPrefetchedDataByColumns<
                          MealPackage,
                          $MealPackagesTable,
                          MealPackageComponent,
                          $MealPackageComponentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MealPackagesTableReferences
                              ._mealPackageComponentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MealPackagesTableReferences(
                                db,
                                table,
                                p0,
                              ).mealPackageComponentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'package_id',
                          typedResults: items,
                        ),
                      if (mealPackagePriceHistoryRefs)
                        await $_getPrefetchedDataByColumns<
                          MealPackage,
                          $MealPackagesTable,
                          MealPackagePriceHistoryData,
                          $MealPackagePriceHistoryTable
                        >(
                          currentTable: table,
                          referencedTable: $$MealPackagesTableReferences
                              ._mealPackagePriceHistoryRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MealPackagesTableReferences(
                                db,
                                table,
                                p0,
                              ).mealPackagePriceHistoryRefs,
                          currentColumn: 'id',
                          referencedColumn: 'package_id',
                          typedResults: items,
                        ),
                      if (consumptionTransactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          MealPackage,
                          $MealPackagesTable,
                          ConsumptionTransaction,
                          $ConsumptionTransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MealPackagesTableReferences
                              ._consumptionTransactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MealPackagesTableReferences(
                                db,
                                table,
                                p0,
                              ).consumptionTransactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'meal_package_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MealPackagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealPackagesTable,
      MealPackage,
      $$MealPackagesTableFilterComposer,
      $$MealPackagesTableOrderingComposer,
      $$MealPackagesTableAnnotationComposer,
      $$MealPackagesTableCreateCompanionBuilder,
      $$MealPackagesTableUpdateCompanionBuilder,
      (MealPackage, $$MealPackagesTableReferences),
      MealPackage,
      PrefetchHooks Function({
        bool messId,
        bool mealPackageComponentsRefs,
        bool mealPackagePriceHistoryRefs,
        bool consumptionTransactionsRefs,
      })
    >;
typedef $$MealPackageComponentsTableCreateCompanionBuilder =
    MealPackageComponentsCompanion Function({
      required String id,
      required String packageId,
      required String menuItemId,
      required int defaultQuantityMilli,
      required String unitSnapshot,
      Value<int> rowid,
    });
typedef $$MealPackageComponentsTableUpdateCompanionBuilder =
    MealPackageComponentsCompanion Function({
      Value<String> id,
      Value<String> packageId,
      Value<String> menuItemId,
      Value<int> defaultQuantityMilli,
      Value<String> unitSnapshot,
      Value<int> rowid,
    });

final class $$MealPackageComponentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MealPackageComponentsTable,
          MealPackageComponent
        > {
  $$MealPackageComponentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MealPackagesTable _packageIdTable(_$AppDatabase db) => db.mealPackages
      .createAlias('meal_package_components__package_id__meal_packages__id');

  $$MealPackagesTableProcessedTableManager get packageId {
    final $_column = $_itemColumn<String>('package_id')!;

    final manager = $$MealPackagesTableTableManager(
      $_db,
      $_db.mealPackages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_packageIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MenuItemsTable _menuItemIdTable(_$AppDatabase db) => db.menuItems
      .createAlias('meal_package_components__menu_item_id__menu_items__id');

  $$MenuItemsTableProcessedTableManager get menuItemId {
    final $_column = $_itemColumn<String>('menu_item_id')!;

    final manager = $$MenuItemsTableTableManager(
      $_db,
      $_db.menuItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_menuItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MealPackageComponentsTableFilterComposer
    extends Composer<_$AppDatabase, $MealPackageComponentsTable> {
  $$MealPackageComponentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultQuantityMilli => $composableBuilder(
    column: $table.defaultQuantityMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitSnapshot => $composableBuilder(
    column: $table.unitSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  $$MealPackagesTableFilterComposer get packageId {
    final $$MealPackagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.packageId,
      referencedTable: $db.mealPackages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPackagesTableFilterComposer(
            $db: $db,
            $table: $db.mealPackages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MenuItemsTableFilterComposer get menuItemId {
    final $$MenuItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.menuItemId,
      referencedTable: $db.menuItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuItemsTableFilterComposer(
            $db: $db,
            $table: $db.menuItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealPackageComponentsTableOrderingComposer
    extends Composer<_$AppDatabase, $MealPackageComponentsTable> {
  $$MealPackageComponentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultQuantityMilli => $composableBuilder(
    column: $table.defaultQuantityMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitSnapshot => $composableBuilder(
    column: $table.unitSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  $$MealPackagesTableOrderingComposer get packageId {
    final $$MealPackagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.packageId,
      referencedTable: $db.mealPackages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPackagesTableOrderingComposer(
            $db: $db,
            $table: $db.mealPackages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MenuItemsTableOrderingComposer get menuItemId {
    final $$MenuItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.menuItemId,
      referencedTable: $db.menuItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuItemsTableOrderingComposer(
            $db: $db,
            $table: $db.menuItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealPackageComponentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealPackageComponentsTable> {
  $$MealPackageComponentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get defaultQuantityMilli => $composableBuilder(
    column: $table.defaultQuantityMilli,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unitSnapshot => $composableBuilder(
    column: $table.unitSnapshot,
    builder: (column) => column,
  );

  $$MealPackagesTableAnnotationComposer get packageId {
    final $$MealPackagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.packageId,
      referencedTable: $db.mealPackages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPackagesTableAnnotationComposer(
            $db: $db,
            $table: $db.mealPackages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MenuItemsTableAnnotationComposer get menuItemId {
    final $$MenuItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.menuItemId,
      referencedTable: $db.menuItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.menuItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealPackageComponentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealPackageComponentsTable,
          MealPackageComponent,
          $$MealPackageComponentsTableFilterComposer,
          $$MealPackageComponentsTableOrderingComposer,
          $$MealPackageComponentsTableAnnotationComposer,
          $$MealPackageComponentsTableCreateCompanionBuilder,
          $$MealPackageComponentsTableUpdateCompanionBuilder,
          (MealPackageComponent, $$MealPackageComponentsTableReferences),
          MealPackageComponent,
          PrefetchHooks Function({bool packageId, bool menuItemId})
        > {
  $$MealPackageComponentsTableTableManager(
    _$AppDatabase db,
    $MealPackageComponentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealPackageComponentsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MealPackageComponentsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MealPackageComponentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> packageId = const Value.absent(),
                Value<String> menuItemId = const Value.absent(),
                Value<int> defaultQuantityMilli = const Value.absent(),
                Value<String> unitSnapshot = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealPackageComponentsCompanion(
                id: id,
                packageId: packageId,
                menuItemId: menuItemId,
                defaultQuantityMilli: defaultQuantityMilli,
                unitSnapshot: unitSnapshot,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String packageId,
                required String menuItemId,
                required int defaultQuantityMilli,
                required String unitSnapshot,
                Value<int> rowid = const Value.absent(),
              }) => MealPackageComponentsCompanion.insert(
                id: id,
                packageId: packageId,
                menuItemId: menuItemId,
                defaultQuantityMilli: defaultQuantityMilli,
                unitSnapshot: unitSnapshot,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MealPackageComponentsTable,
                    MealPackageComponent
                  >(table),
                  $$MealPackageComponentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({packageId = false, menuItemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (packageId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.packageId,
                        referencedTable: $$MealPackageComponentsTableReferences
                            ._packageIdTable(db),
                        referencedColumn: $$MealPackageComponentsTableReferences
                            ._packageIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (menuItemId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.menuItemId,
                        referencedTable: $$MealPackageComponentsTableReferences
                            ._menuItemIdTable(db),
                        referencedColumn: $$MealPackageComponentsTableReferences
                            ._menuItemIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MealPackageComponentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealPackageComponentsTable,
      MealPackageComponent,
      $$MealPackageComponentsTableFilterComposer,
      $$MealPackageComponentsTableOrderingComposer,
      $$MealPackageComponentsTableAnnotationComposer,
      $$MealPackageComponentsTableCreateCompanionBuilder,
      $$MealPackageComponentsTableUpdateCompanionBuilder,
      (MealPackageComponent, $$MealPackageComponentsTableReferences),
      MealPackageComponent,
      PrefetchHooks Function({bool packageId, bool menuItemId})
    >;
typedef $$MealPackagePriceHistoryTableCreateCompanionBuilder =
    MealPackagePriceHistoryCompanion Function({
      required String id,
      required String messId,
      required String packageId,
      required int priceInPaise,
      required int effectiveFromUtc,
      Value<int?> effectiveUntilUtc,
      Value<int> priceRevision,
      required int createdAtUtc,
      Value<int> rowid,
    });
typedef $$MealPackagePriceHistoryTableUpdateCompanionBuilder =
    MealPackagePriceHistoryCompanion Function({
      Value<String> id,
      Value<String> messId,
      Value<String> packageId,
      Value<int> priceInPaise,
      Value<int> effectiveFromUtc,
      Value<int?> effectiveUntilUtc,
      Value<int> priceRevision,
      Value<int> createdAtUtc,
      Value<int> rowid,
    });

final class $$MealPackagePriceHistoryTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MealPackagePriceHistoryTable,
          MealPackagePriceHistoryData
        > {
  $$MealPackagePriceHistoryTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MessesTable _messIdTable(_$AppDatabase db) =>
      db.messes.createAlias('meal_package_price_history__mess_id__messes__id');

  $$MessesTableProcessedTableManager get messId {
    final $_column = $_itemColumn<String>('mess_id')!;

    final manager = $$MessesTableTableManager(
      $_db,
      $_db.messes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_messIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MealPackagesTable _packageIdTable(_$AppDatabase db) => db.mealPackages
      .createAlias('meal_package_price_history__package_id__meal_packages__id');

  $$MealPackagesTableProcessedTableManager get packageId {
    final $_column = $_itemColumn<String>('package_id')!;

    final manager = $$MealPackagesTableTableManager(
      $_db,
      $_db.mealPackages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_packageIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MealPackagePriceHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $MealPackagePriceHistoryTable> {
  $$MealPackagePriceHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priceInPaise => $composableBuilder(
    column: $table.priceInPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get effectiveFromUtc => $composableBuilder(
    column: $table.effectiveFromUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get effectiveUntilUtc => $composableBuilder(
    column: $table.effectiveUntilUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priceRevision => $composableBuilder(
    column: $table.priceRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$MessesTableFilterComposer get messId {
    final $$MessesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableFilterComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MealPackagesTableFilterComposer get packageId {
    final $$MealPackagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.packageId,
      referencedTable: $db.mealPackages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPackagesTableFilterComposer(
            $db: $db,
            $table: $db.mealPackages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealPackagePriceHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $MealPackagePriceHistoryTable> {
  $$MealPackagePriceHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priceInPaise => $composableBuilder(
    column: $table.priceInPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get effectiveFromUtc => $composableBuilder(
    column: $table.effectiveFromUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get effectiveUntilUtc => $composableBuilder(
    column: $table.effectiveUntilUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priceRevision => $composableBuilder(
    column: $table.priceRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$MessesTableOrderingComposer get messId {
    final $$MessesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableOrderingComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MealPackagesTableOrderingComposer get packageId {
    final $$MealPackagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.packageId,
      referencedTable: $db.mealPackages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPackagesTableOrderingComposer(
            $db: $db,
            $table: $db.mealPackages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealPackagePriceHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealPackagePriceHistoryTable> {
  $$MealPackagePriceHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get priceInPaise => $composableBuilder(
    column: $table.priceInPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get effectiveFromUtc => $composableBuilder(
    column: $table.effectiveFromUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get effectiveUntilUtc => $composableBuilder(
    column: $table.effectiveUntilUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get priceRevision => $composableBuilder(
    column: $table.priceRevision,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  $$MessesTableAnnotationComposer get messId {
    final $$MessesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableAnnotationComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MealPackagesTableAnnotationComposer get packageId {
    final $$MealPackagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.packageId,
      referencedTable: $db.mealPackages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPackagesTableAnnotationComposer(
            $db: $db,
            $table: $db.mealPackages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealPackagePriceHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealPackagePriceHistoryTable,
          MealPackagePriceHistoryData,
          $$MealPackagePriceHistoryTableFilterComposer,
          $$MealPackagePriceHistoryTableOrderingComposer,
          $$MealPackagePriceHistoryTableAnnotationComposer,
          $$MealPackagePriceHistoryTableCreateCompanionBuilder,
          $$MealPackagePriceHistoryTableUpdateCompanionBuilder,
          (
            MealPackagePriceHistoryData,
            $$MealPackagePriceHistoryTableReferences,
          ),
          MealPackagePriceHistoryData,
          PrefetchHooks Function({bool messId, bool packageId})
        > {
  $$MealPackagePriceHistoryTableTableManager(
    _$AppDatabase db,
    $MealPackagePriceHistoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealPackagePriceHistoryTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MealPackagePriceHistoryTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MealPackagePriceHistoryTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> messId = const Value.absent(),
                Value<String> packageId = const Value.absent(),
                Value<int> priceInPaise = const Value.absent(),
                Value<int> effectiveFromUtc = const Value.absent(),
                Value<int?> effectiveUntilUtc = const Value.absent(),
                Value<int> priceRevision = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealPackagePriceHistoryCompanion(
                id: id,
                messId: messId,
                packageId: packageId,
                priceInPaise: priceInPaise,
                effectiveFromUtc: effectiveFromUtc,
                effectiveUntilUtc: effectiveUntilUtc,
                priceRevision: priceRevision,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String messId,
                required String packageId,
                required int priceInPaise,
                required int effectiveFromUtc,
                Value<int?> effectiveUntilUtc = const Value.absent(),
                Value<int> priceRevision = const Value.absent(),
                required int createdAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => MealPackagePriceHistoryCompanion.insert(
                id: id,
                messId: messId,
                packageId: packageId,
                priceInPaise: priceInPaise,
                effectiveFromUtc: effectiveFromUtc,
                effectiveUntilUtc: effectiveUntilUtc,
                priceRevision: priceRevision,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MealPackagePriceHistoryTable,
                    MealPackagePriceHistoryData
                  >(table),
                  $$MealPackagePriceHistoryTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({messId = false, packageId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (messId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.messId,
                        referencedTable:
                            $$MealPackagePriceHistoryTableReferences
                                ._messIdTable(db),
                        referencedColumn:
                            $$MealPackagePriceHistoryTableReferences
                                ._messIdTable(db)
                                .id,
                      ) as T;
                    }
                    if (packageId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.packageId,
                        referencedTable:
                            $$MealPackagePriceHistoryTableReferences
                                ._packageIdTable(db),
                        referencedColumn:
                            $$MealPackagePriceHistoryTableReferences
                                ._packageIdTable(db)
                                .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MealPackagePriceHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealPackagePriceHistoryTable,
      MealPackagePriceHistoryData,
      $$MealPackagePriceHistoryTableFilterComposer,
      $$MealPackagePriceHistoryTableOrderingComposer,
      $$MealPackagePriceHistoryTableAnnotationComposer,
      $$MealPackagePriceHistoryTableCreateCompanionBuilder,
      $$MealPackagePriceHistoryTableUpdateCompanionBuilder,
      (MealPackagePriceHistoryData, $$MealPackagePriceHistoryTableReferences),
      MealPackagePriceHistoryData,
      PrefetchHooks Function({bool messId, bool packageId})
    >;
typedef $$MealSessionsTableCreateCompanionBuilder =
    MealSessionsCompanion Function({
      required String id,
      required String name,
      Value<int> displayOrder,
      Value<bool> isDefault,
      Value<bool> isArchived,
      required int createdAtUtc,
      Value<int> rowid,
    });
typedef $$MealSessionsTableUpdateCompanionBuilder =
    MealSessionsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> displayOrder,
      Value<bool> isDefault,
      Value<bool> isArchived,
      Value<int> createdAtUtc,
      Value<int> rowid,
    });

final class $$MealSessionsTableReferences
    extends BaseReferences<_$AppDatabase, $MealSessionsTable, MealSession> {
  $$MealSessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $ConsumptionTransactionsTable,
    List<ConsumptionTransaction>
  >
  _consumptionTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.consumptionTransactions,
        aliasName:
            'meal_sessions__id__consumption_transactions__meal_session_id',
      );

  $$ConsumptionTransactionsTableProcessedTableManager
  get consumptionTransactionsRefs {
    final manager = $$ConsumptionTransactionsTableTableManager(
      $_db,
      $_db.consumptionTransactions,
    ).filter((f) => f.mealSessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _consumptionTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MealSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $MealSessionsTable> {
  $$MealSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> consumptionTransactionsRefs(
    Expression<bool> Function($$ConsumptionTransactionsTableFilterComposer f) f,
  ) {
    final $$ConsumptionTransactionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.consumptionTransactions,
          getReferencedColumn: (t) => t.mealSessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConsumptionTransactionsTableFilterComposer(
                $db: $db,
                $table: $db.consumptionTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MealSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $MealSessionsTable> {
  $$MealSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MealSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealSessionsTable> {
  $$MealSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  Expression<T> consumptionTransactionsRefs<T extends Object>(
    Expression<T> Function($$ConsumptionTransactionsTableAnnotationComposer a)
    f,
  ) {
    final $$ConsumptionTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.consumptionTransactions,
          getReferencedColumn: (t) => t.mealSessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConsumptionTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.consumptionTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MealSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealSessionsTable,
          MealSession,
          $$MealSessionsTableFilterComposer,
          $$MealSessionsTableOrderingComposer,
          $$MealSessionsTableAnnotationComposer,
          $$MealSessionsTableCreateCompanionBuilder,
          $$MealSessionsTableUpdateCompanionBuilder,
          (MealSession, $$MealSessionsTableReferences),
          MealSession,
          PrefetchHooks Function({bool consumptionTransactionsRefs})
        > {
  $$MealSessionsTableTableManager(_$AppDatabase db, $MealSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> displayOrder = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealSessionsCompanion(
                id: id,
                name: name,
                displayOrder: displayOrder,
                isDefault: isDefault,
                isArchived: isArchived,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<int> displayOrder = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                required int createdAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => MealSessionsCompanion.insert(
                id: id,
                name: name,
                displayOrder: displayOrder,
                isDefault: isDefault,
                isArchived: isArchived,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MealSessionsTable, MealSession>(table),
                  $$MealSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({consumptionTransactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (consumptionTransactionsRefs) db.consumptionTransactions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (consumptionTransactionsRefs)
                    await $_getPrefetchedDataByColumns<
                      MealSession,
                      $MealSessionsTable,
                      ConsumptionTransaction,
                      $ConsumptionTransactionsTable
                    >(
                      currentTable: table,
                      referencedTable: $$MealSessionsTableReferences
                          ._consumptionTransactionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MealSessionsTableReferences(
                            db,
                            table,
                            p0,
                          ).consumptionTransactionsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'meal_session_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MealSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealSessionsTable,
      MealSession,
      $$MealSessionsTableFilterComposer,
      $$MealSessionsTableOrderingComposer,
      $$MealSessionsTableAnnotationComposer,
      $$MealSessionsTableCreateCompanionBuilder,
      $$MealSessionsTableUpdateCompanionBuilder,
      (MealSession, $$MealSessionsTableReferences),
      MealSession,
      PrefetchHooks Function({bool consumptionTransactionsRefs})
    >;
typedef $$ConsumptionTransactionsTableCreateCompanionBuilder =
    ConsumptionTransactionsCompanion Function({
      required String id,
      required String messId,
      required String transactionType,
      Value<String?> menuItemId,
      Value<String?> mealPackageId,
      Value<String?> mealSessionId,
      Value<String?> mealSessionNameSnapshot,
      required String itemNameSnapshot,
      Value<String> categoryNameSnapshot,
      Value<String?> packageNameSnapshot,
      required int quantityMilli,
      required String unitSnapshot,
      required int unitPricePaise,
      required int totalPricePaise,
      required String priceSource,
      Value<int> priceRevision,
      required int consumedAtUtc,
      Value<String> localTimezone,
      Value<String> notes,
      Value<String> transactionStatus,
      Value<String?> supersededByTransactionId,
      Value<String?> correctionReason,
      Value<String> importStatus,
      required String idempotencyKey,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<int> rowid,
    });
typedef $$ConsumptionTransactionsTableUpdateCompanionBuilder =
    ConsumptionTransactionsCompanion Function({
      Value<String> id,
      Value<String> messId,
      Value<String> transactionType,
      Value<String?> menuItemId,
      Value<String?> mealPackageId,
      Value<String?> mealSessionId,
      Value<String?> mealSessionNameSnapshot,
      Value<String> itemNameSnapshot,
      Value<String> categoryNameSnapshot,
      Value<String?> packageNameSnapshot,
      Value<int> quantityMilli,
      Value<String> unitSnapshot,
      Value<int> unitPricePaise,
      Value<int> totalPricePaise,
      Value<String> priceSource,
      Value<int> priceRevision,
      Value<int> consumedAtUtc,
      Value<String> localTimezone,
      Value<String> notes,
      Value<String> transactionStatus,
      Value<String?> supersededByTransactionId,
      Value<String?> correctionReason,
      Value<String> importStatus,
      Value<String> idempotencyKey,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<int> rowid,
    });

final class $$ConsumptionTransactionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ConsumptionTransactionsTable,
          ConsumptionTransaction
        > {
  $$ConsumptionTransactionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MessesTable _messIdTable(_$AppDatabase db) =>
      db.messes.createAlias('consumption_transactions__mess_id__messes__id');

  $$MessesTableProcessedTableManager get messId {
    final $_column = $_itemColumn<String>('mess_id')!;

    final manager = $$MessesTableTableManager(
      $_db,
      $_db.messes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_messIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MenuItemsTable _menuItemIdTable(_$AppDatabase db) => db.menuItems
      .createAlias('consumption_transactions__menu_item_id__menu_items__id');

  $$MenuItemsTableProcessedTableManager? get menuItemId {
    final $_column = $_itemColumn<String>('menu_item_id');
    if ($_column == null) return null;
    final manager = $$MenuItemsTableTableManager(
      $_db,
      $_db.menuItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_menuItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MealPackagesTable _mealPackageIdTable(_$AppDatabase db) =>
      db.mealPackages.createAlias(
        'consumption_transactions__meal_package_id__meal_packages__id',
      );

  $$MealPackagesTableProcessedTableManager? get mealPackageId {
    final $_column = $_itemColumn<String>('meal_package_id');
    if ($_column == null) return null;
    final manager = $$MealPackagesTableTableManager(
      $_db,
      $_db.mealPackages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mealPackageIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MealSessionsTable _mealSessionIdTable(_$AppDatabase db) =>
      db.mealSessions.createAlias(
        'consumption_transactions__meal_session_id__meal_sessions__id',
      );

  $$MealSessionsTableProcessedTableManager? get mealSessionId {
    final $_column = $_itemColumn<String>('meal_session_id');
    if ($_column == null) return null;
    final manager = $$MealSessionsTableTableManager(
      $_db,
      $_db.mealSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mealSessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $PackageConsumptionComponentsTable,
    List<PackageConsumptionComponent>
  >
  _packageConsumptionComponentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.packageConsumptionComponents,
        aliasName: 'consumption_transactions__id__package_consumption_components__package_transaction_id',
      );

  $$PackageConsumptionComponentsTableProcessedTableManager
  get packageConsumptionComponentsRefs {
    final manager =
        $$PackageConsumptionComponentsTableTableManager(
          $_db,
          $_db.packageConsumptionComponents,
        ).filter(
          (f) =>
              f.packageTransactionId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _packageConsumptionComponentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ConsumptionTransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $ConsumptionTransactionsTable> {
  $$ConsumptionTransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mealSessionNameSnapshot => $composableBuilder(
    column: $table.mealSessionNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemNameSnapshot => $composableBuilder(
    column: $table.itemNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryNameSnapshot => $composableBuilder(
    column: $table.categoryNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packageNameSnapshot => $composableBuilder(
    column: $table.packageNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitSnapshot => $composableBuilder(
    column: $table.unitSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitPricePaise => $composableBuilder(
    column: $table.unitPricePaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalPricePaise => $composableBuilder(
    column: $table.totalPricePaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priceSource => $composableBuilder(
    column: $table.priceSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priceRevision => $composableBuilder(
    column: $table.priceRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get consumedAtUtc => $composableBuilder(
    column: $table.consumedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localTimezone => $composableBuilder(
    column: $table.localTimezone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionStatus => $composableBuilder(
    column: $table.transactionStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get supersededByTransactionId => $composableBuilder(
    column: $table.supersededByTransactionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get correctionReason => $composableBuilder(
    column: $table.correctionReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get importStatus => $composableBuilder(
    column: $table.importStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$MessesTableFilterComposer get messId {
    final $$MessesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableFilterComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MenuItemsTableFilterComposer get menuItemId {
    final $$MenuItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.menuItemId,
      referencedTable: $db.menuItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuItemsTableFilterComposer(
            $db: $db,
            $table: $db.menuItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MealPackagesTableFilterComposer get mealPackageId {
    final $$MealPackagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealPackageId,
      referencedTable: $db.mealPackages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPackagesTableFilterComposer(
            $db: $db,
            $table: $db.mealPackages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MealSessionsTableFilterComposer get mealSessionId {
    final $$MealSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealSessionId,
      referencedTable: $db.mealSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealSessionsTableFilterComposer(
            $db: $db,
            $table: $db.mealSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> packageConsumptionComponentsRefs(
    Expression<bool> Function(
      $$PackageConsumptionComponentsTableFilterComposer f,
    )
    f,
  ) {
    final $$PackageConsumptionComponentsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.packageConsumptionComponents,
          getReferencedColumn: (t) => t.packageTransactionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackageConsumptionComponentsTableFilterComposer(
                $db: $db,
                $table: $db.packageConsumptionComponents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ConsumptionTransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $ConsumptionTransactionsTable> {
  $$ConsumptionTransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mealSessionNameSnapshot => $composableBuilder(
    column: $table.mealSessionNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemNameSnapshot => $composableBuilder(
    column: $table.itemNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryNameSnapshot => $composableBuilder(
    column: $table.categoryNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packageNameSnapshot => $composableBuilder(
    column: $table.packageNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitSnapshot => $composableBuilder(
    column: $table.unitSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitPricePaise => $composableBuilder(
    column: $table.unitPricePaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalPricePaise => $composableBuilder(
    column: $table.totalPricePaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priceSource => $composableBuilder(
    column: $table.priceSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priceRevision => $composableBuilder(
    column: $table.priceRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get consumedAtUtc => $composableBuilder(
    column: $table.consumedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localTimezone => $composableBuilder(
    column: $table.localTimezone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionStatus => $composableBuilder(
    column: $table.transactionStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get supersededByTransactionId => $composableBuilder(
    column: $table.supersededByTransactionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get correctionReason => $composableBuilder(
    column: $table.correctionReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get importStatus => $composableBuilder(
    column: $table.importStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$MessesTableOrderingComposer get messId {
    final $$MessesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableOrderingComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MenuItemsTableOrderingComposer get menuItemId {
    final $$MenuItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.menuItemId,
      referencedTable: $db.menuItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuItemsTableOrderingComposer(
            $db: $db,
            $table: $db.menuItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MealPackagesTableOrderingComposer get mealPackageId {
    final $$MealPackagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealPackageId,
      referencedTable: $db.mealPackages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPackagesTableOrderingComposer(
            $db: $db,
            $table: $db.mealPackages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MealSessionsTableOrderingComposer get mealSessionId {
    final $$MealSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealSessionId,
      referencedTable: $db.mealSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.mealSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ConsumptionTransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConsumptionTransactionsTable> {
  $$ConsumptionTransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mealSessionNameSnapshot => $composableBuilder(
    column: $table.mealSessionNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemNameSnapshot => $composableBuilder(
    column: $table.itemNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get categoryNameSnapshot => $composableBuilder(
    column: $table.categoryNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get packageNameSnapshot => $composableBuilder(
    column: $table.packageNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unitSnapshot => $composableBuilder(
    column: $table.unitSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unitPricePaise => $composableBuilder(
    column: $table.unitPricePaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalPricePaise => $composableBuilder(
    column: $table.totalPricePaise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get priceSource => $composableBuilder(
    column: $table.priceSource,
    builder: (column) => column,
  );

  GeneratedColumn<int> get priceRevision => $composableBuilder(
    column: $table.priceRevision,
    builder: (column) => column,
  );

  GeneratedColumn<int> get consumedAtUtc => $composableBuilder(
    column: $table.consumedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localTimezone => $composableBuilder(
    column: $table.localTimezone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get transactionStatus => $composableBuilder(
    column: $table.transactionStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get supersededByTransactionId => $composableBuilder(
    column: $table.supersededByTransactionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get correctionReason => $composableBuilder(
    column: $table.correctionReason,
    builder: (column) => column,
  );

  GeneratedColumn<String> get importStatus => $composableBuilder(
    column: $table.importStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  $$MessesTableAnnotationComposer get messId {
    final $$MessesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableAnnotationComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MenuItemsTableAnnotationComposer get menuItemId {
    final $$MenuItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.menuItemId,
      referencedTable: $db.menuItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.menuItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MealPackagesTableAnnotationComposer get mealPackageId {
    final $$MealPackagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealPackageId,
      referencedTable: $db.mealPackages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPackagesTableAnnotationComposer(
            $db: $db,
            $table: $db.mealPackages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MealSessionsTableAnnotationComposer get mealSessionId {
    final $$MealSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealSessionId,
      referencedTable: $db.mealSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.mealSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> packageConsumptionComponentsRefs<T extends Object>(
    Expression<T> Function(
      $$PackageConsumptionComponentsTableAnnotationComposer a,
    )
    f,
  ) {
    final $$PackageConsumptionComponentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.packageConsumptionComponents,
          getReferencedColumn: (t) => t.packageTransactionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackageConsumptionComponentsTableAnnotationComposer(
                $db: $db,
                $table: $db.packageConsumptionComponents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ConsumptionTransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConsumptionTransactionsTable,
          ConsumptionTransaction,
          $$ConsumptionTransactionsTableFilterComposer,
          $$ConsumptionTransactionsTableOrderingComposer,
          $$ConsumptionTransactionsTableAnnotationComposer,
          $$ConsumptionTransactionsTableCreateCompanionBuilder,
          $$ConsumptionTransactionsTableUpdateCompanionBuilder,
          (ConsumptionTransaction, $$ConsumptionTransactionsTableReferences),
          ConsumptionTransaction,
          PrefetchHooks Function({
            bool messId,
            bool menuItemId,
            bool mealPackageId,
            bool mealSessionId,
            bool packageConsumptionComponentsRefs,
          })
        > {
  $$ConsumptionTransactionsTableTableManager(
    _$AppDatabase db,
    $ConsumptionTransactionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConsumptionTransactionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ConsumptionTransactionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ConsumptionTransactionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> messId = const Value.absent(),
                Value<String> transactionType = const Value.absent(),
                Value<String?> menuItemId = const Value.absent(),
                Value<String?> mealPackageId = const Value.absent(),
                Value<String?> mealSessionId = const Value.absent(),
                Value<String?> mealSessionNameSnapshot = const Value.absent(),
                Value<String> itemNameSnapshot = const Value.absent(),
                Value<String> categoryNameSnapshot = const Value.absent(),
                Value<String?> packageNameSnapshot = const Value.absent(),
                Value<int> quantityMilli = const Value.absent(),
                Value<String> unitSnapshot = const Value.absent(),
                Value<int> unitPricePaise = const Value.absent(),
                Value<int> totalPricePaise = const Value.absent(),
                Value<String> priceSource = const Value.absent(),
                Value<int> priceRevision = const Value.absent(),
                Value<int> consumedAtUtc = const Value.absent(),
                Value<String> localTimezone = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> transactionStatus = const Value.absent(),
                Value<String?> supersededByTransactionId = const Value.absent(),
                Value<String?> correctionReason = const Value.absent(),
                Value<String> importStatus = const Value.absent(),
                Value<String> idempotencyKey = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConsumptionTransactionsCompanion(
                id: id,
                messId: messId,
                transactionType: transactionType,
                menuItemId: menuItemId,
                mealPackageId: mealPackageId,
                mealSessionId: mealSessionId,
                mealSessionNameSnapshot: mealSessionNameSnapshot,
                itemNameSnapshot: itemNameSnapshot,
                categoryNameSnapshot: categoryNameSnapshot,
                packageNameSnapshot: packageNameSnapshot,
                quantityMilli: quantityMilli,
                unitSnapshot: unitSnapshot,
                unitPricePaise: unitPricePaise,
                totalPricePaise: totalPricePaise,
                priceSource: priceSource,
                priceRevision: priceRevision,
                consumedAtUtc: consumedAtUtc,
                localTimezone: localTimezone,
                notes: notes,
                transactionStatus: transactionStatus,
                supersededByTransactionId: supersededByTransactionId,
                correctionReason: correctionReason,
                importStatus: importStatus,
                idempotencyKey: idempotencyKey,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String messId,
                required String transactionType,
                Value<String?> menuItemId = const Value.absent(),
                Value<String?> mealPackageId = const Value.absent(),
                Value<String?> mealSessionId = const Value.absent(),
                Value<String?> mealSessionNameSnapshot = const Value.absent(),
                required String itemNameSnapshot,
                Value<String> categoryNameSnapshot = const Value.absent(),
                Value<String?> packageNameSnapshot = const Value.absent(),
                required int quantityMilli,
                required String unitSnapshot,
                required int unitPricePaise,
                required int totalPricePaise,
                required String priceSource,
                Value<int> priceRevision = const Value.absent(),
                required int consumedAtUtc,
                Value<String> localTimezone = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> transactionStatus = const Value.absent(),
                Value<String?> supersededByTransactionId = const Value.absent(),
                Value<String?> correctionReason = const Value.absent(),
                Value<String> importStatus = const Value.absent(),
                required String idempotencyKey,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => ConsumptionTransactionsCompanion.insert(
                id: id,
                messId: messId,
                transactionType: transactionType,
                menuItemId: menuItemId,
                mealPackageId: mealPackageId,
                mealSessionId: mealSessionId,
                mealSessionNameSnapshot: mealSessionNameSnapshot,
                itemNameSnapshot: itemNameSnapshot,
                categoryNameSnapshot: categoryNameSnapshot,
                packageNameSnapshot: packageNameSnapshot,
                quantityMilli: quantityMilli,
                unitSnapshot: unitSnapshot,
                unitPricePaise: unitPricePaise,
                totalPricePaise: totalPricePaise,
                priceSource: priceSource,
                priceRevision: priceRevision,
                consumedAtUtc: consumedAtUtc,
                localTimezone: localTimezone,
                notes: notes,
                transactionStatus: transactionStatus,
                supersededByTransactionId: supersededByTransactionId,
                correctionReason: correctionReason,
                importStatus: importStatus,
                idempotencyKey: idempotencyKey,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ConsumptionTransactionsTable,
                    ConsumptionTransaction
                  >(table),
                  $$ConsumptionTransactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                messId = false,
                menuItemId = false,
                mealPackageId = false,
                mealSessionId = false,
                packageConsumptionComponentsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (packageConsumptionComponentsRefs)
                      db.packageConsumptionComponents,
                  ],
                  addJoins:
                      <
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
                          dynamic
                        >
                      >(state) {
                        if (messId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.messId,
                            referencedTable:
                                $$ConsumptionTransactionsTableReferences
                                    ._messIdTable(db),
                            referencedColumn:
                                $$ConsumptionTransactionsTableReferences
                                    ._messIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (menuItemId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.menuItemId,
                            referencedTable:
                                $$ConsumptionTransactionsTableReferences
                                    ._menuItemIdTable(db),
                            referencedColumn:
                                $$ConsumptionTransactionsTableReferences
                                    ._menuItemIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (mealPackageId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.mealPackageId,
                            referencedTable:
                                $$ConsumptionTransactionsTableReferences
                                    ._mealPackageIdTable(db),
                            referencedColumn:
                                $$ConsumptionTransactionsTableReferences
                                    ._mealPackageIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (mealSessionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.mealSessionId,
                            referencedTable:
                                $$ConsumptionTransactionsTableReferences
                                    ._mealSessionIdTable(db),
                            referencedColumn:
                                $$ConsumptionTransactionsTableReferences
                                    ._mealSessionIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (packageConsumptionComponentsRefs)
                        await $_getPrefetchedDataByColumns<
                          ConsumptionTransaction,
                          $ConsumptionTransactionsTable,
                          PackageConsumptionComponent,
                          $PackageConsumptionComponentsTable
                        >(
                          currentTable: table,
                          referencedTable:
                              $$ConsumptionTransactionsTableReferences
                                  ._packageConsumptionComponentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ConsumptionTransactionsTableReferences(
                                db,
                                table,
                                p0,
                              ).packageConsumptionComponentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'package_transaction_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ConsumptionTransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConsumptionTransactionsTable,
      ConsumptionTransaction,
      $$ConsumptionTransactionsTableFilterComposer,
      $$ConsumptionTransactionsTableOrderingComposer,
      $$ConsumptionTransactionsTableAnnotationComposer,
      $$ConsumptionTransactionsTableCreateCompanionBuilder,
      $$ConsumptionTransactionsTableUpdateCompanionBuilder,
      (ConsumptionTransaction, $$ConsumptionTransactionsTableReferences),
      ConsumptionTransaction,
      PrefetchHooks Function({
        bool messId,
        bool menuItemId,
        bool mealPackageId,
        bool mealSessionId,
        bool packageConsumptionComponentsRefs,
      })
    >;
typedef $$PackageConsumptionComponentsTableCreateCompanionBuilder =
    PackageConsumptionComponentsCompanion Function({
      required String id,
      required String packageTransactionId,
      Value<String?> menuItemOriginId,
      required String itemNameSnapshot,
      required int quantityMilli,
      required String unitSnapshot,
      Value<int> rowid,
    });
typedef $$PackageConsumptionComponentsTableUpdateCompanionBuilder =
    PackageConsumptionComponentsCompanion Function({
      Value<String> id,
      Value<String> packageTransactionId,
      Value<String?> menuItemOriginId,
      Value<String> itemNameSnapshot,
      Value<int> quantityMilli,
      Value<String> unitSnapshot,
      Value<int> rowid,
    });

final class $$PackageConsumptionComponentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PackageConsumptionComponentsTable,
          PackageConsumptionComponent
        > {
  $$PackageConsumptionComponentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ConsumptionTransactionsTable _packageTransactionIdTable(
    _$AppDatabase db,
  ) => db.consumptionTransactions.createAlias(
    'package_consumption_components__package_transaction_id__consumption_transactions__id',
  );

  $$ConsumptionTransactionsTableProcessedTableManager get packageTransactionId {
    final $_column = $_itemColumn<String>('package_transaction_id')!;

    final manager = $$ConsumptionTransactionsTableTableManager(
      $_db,
      $_db.consumptionTransactions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _packageTransactionIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PackageConsumptionComponentsTableFilterComposer
    extends Composer<_$AppDatabase, $PackageConsumptionComponentsTable> {
  $$PackageConsumptionComponentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get menuItemOriginId => $composableBuilder(
    column: $table.menuItemOriginId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemNameSnapshot => $composableBuilder(
    column: $table.itemNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitSnapshot => $composableBuilder(
    column: $table.unitSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  $$ConsumptionTransactionsTableFilterComposer get packageTransactionId {
    final $$ConsumptionTransactionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.packageTransactionId,
          referencedTable: $db.consumptionTransactions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConsumptionTransactionsTableFilterComposer(
                $db: $db,
                $table: $db.consumptionTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PackageConsumptionComponentsTableOrderingComposer
    extends Composer<_$AppDatabase, $PackageConsumptionComponentsTable> {
  $$PackageConsumptionComponentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get menuItemOriginId => $composableBuilder(
    column: $table.menuItemOriginId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemNameSnapshot => $composableBuilder(
    column: $table.itemNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitSnapshot => $composableBuilder(
    column: $table.unitSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  $$ConsumptionTransactionsTableOrderingComposer get packageTransactionId {
    final $$ConsumptionTransactionsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.packageTransactionId,
          referencedTable: $db.consumptionTransactions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConsumptionTransactionsTableOrderingComposer(
                $db: $db,
                $table: $db.consumptionTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PackageConsumptionComponentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PackageConsumptionComponentsTable> {
  $$PackageConsumptionComponentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get menuItemOriginId => $composableBuilder(
    column: $table.menuItemOriginId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemNameSnapshot => $composableBuilder(
    column: $table.itemNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unitSnapshot => $composableBuilder(
    column: $table.unitSnapshot,
    builder: (column) => column,
  );

  $$ConsumptionTransactionsTableAnnotationComposer get packageTransactionId {
    final $$ConsumptionTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.packageTransactionId,
          referencedTable: $db.consumptionTransactions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConsumptionTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.consumptionTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PackageConsumptionComponentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PackageConsumptionComponentsTable,
          PackageConsumptionComponent,
          $$PackageConsumptionComponentsTableFilterComposer,
          $$PackageConsumptionComponentsTableOrderingComposer,
          $$PackageConsumptionComponentsTableAnnotationComposer,
          $$PackageConsumptionComponentsTableCreateCompanionBuilder,
          $$PackageConsumptionComponentsTableUpdateCompanionBuilder,
          (
            PackageConsumptionComponent,
            $$PackageConsumptionComponentsTableReferences,
          ),
          PackageConsumptionComponent,
          PrefetchHooks Function({bool packageTransactionId})
        > {
  $$PackageConsumptionComponentsTableTableManager(
    _$AppDatabase db,
    $PackageConsumptionComponentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PackageConsumptionComponentsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PackageConsumptionComponentsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PackageConsumptionComponentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> packageTransactionId = const Value.absent(),
                Value<String?> menuItemOriginId = const Value.absent(),
                Value<String> itemNameSnapshot = const Value.absent(),
                Value<int> quantityMilli = const Value.absent(),
                Value<String> unitSnapshot = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PackageConsumptionComponentsCompanion(
                id: id,
                packageTransactionId: packageTransactionId,
                menuItemOriginId: menuItemOriginId,
                itemNameSnapshot: itemNameSnapshot,
                quantityMilli: quantityMilli,
                unitSnapshot: unitSnapshot,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String packageTransactionId,
                Value<String?> menuItemOriginId = const Value.absent(),
                required String itemNameSnapshot,
                required int quantityMilli,
                required String unitSnapshot,
                Value<int> rowid = const Value.absent(),
              }) => PackageConsumptionComponentsCompanion.insert(
                id: id,
                packageTransactionId: packageTransactionId,
                menuItemOriginId: menuItemOriginId,
                itemNameSnapshot: itemNameSnapshot,
                quantityMilli: quantityMilli,
                unitSnapshot: unitSnapshot,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $PackageConsumptionComponentsTable,
                    PackageConsumptionComponent
                  >(table),
                  $$PackageConsumptionComponentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({packageTransactionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (packageTransactionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.packageTransactionId,
                        referencedTable:
                            $$PackageConsumptionComponentsTableReferences
                                ._packageTransactionIdTable(db),
                        referencedColumn:
                            $$PackageConsumptionComponentsTableReferences
                                ._packageTransactionIdTable(db)
                                .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PackageConsumptionComponentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PackageConsumptionComponentsTable,
      PackageConsumptionComponent,
      $$PackageConsumptionComponentsTableFilterComposer,
      $$PackageConsumptionComponentsTableOrderingComposer,
      $$PackageConsumptionComponentsTableAnnotationComposer,
      $$PackageConsumptionComponentsTableCreateCompanionBuilder,
      $$PackageConsumptionComponentsTableUpdateCompanionBuilder,
      (
        PackageConsumptionComponent,
        $$PackageConsumptionComponentsTableReferences,
      ),
      PackageConsumptionComponent,
      PrefetchHooks Function({bool packageTransactionId})
    >;
typedef $$AuditLogsTableCreateCompanionBuilder = AuditLogsCompanion Function({
  required String id,
  required String entityType,
  required String entityId,
  required String actionType,
  Value<String?> oldValueJson,
  Value<String?> newValueJson,
  Value<String?> reason,
  Value<String?> previousEntryHash,
  required String entryHash,
  required int performedAtUtc,
  Value<int> rowid,
});
typedef $$AuditLogsTableUpdateCompanionBuilder = AuditLogsCompanion Function({
  Value<String> id,
  Value<String> entityType,
  Value<String> entityId,
  Value<String> actionType,
  Value<String?> oldValueJson,
  Value<String?> newValueJson,
  Value<String?> reason,
  Value<String?> previousEntryHash,
  Value<String> entryHash,
  Value<int> performedAtUtc,
  Value<int> rowid,
});

class $$AuditLogsTableFilterComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get oldValueJson => $composableBuilder(
    column: $table.oldValueJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get newValueJson => $composableBuilder(
    column: $table.newValueJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get previousEntryHash => $composableBuilder(
    column: $table.previousEntryHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entryHash => $composableBuilder(
    column: $table.entryHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get performedAtUtc => $composableBuilder(
    column: $table.performedAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AuditLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oldValueJson => $composableBuilder(
    column: $table.oldValueJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get newValueJson => $composableBuilder(
    column: $table.newValueJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get previousEntryHash => $composableBuilder(
    column: $table.previousEntryHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entryHash => $composableBuilder(
    column: $table.entryHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get performedAtUtc => $composableBuilder(
    column: $table.performedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AuditLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get oldValueJson => $composableBuilder(
    column: $table.oldValueJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get newValueJson => $composableBuilder(
    column: $table.newValueJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get previousEntryHash => $composableBuilder(
    column: $table.previousEntryHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entryHash =>
      $composableBuilder(column: $table.entryHash, builder: (column) => column);

  GeneratedColumn<int> get performedAtUtc => $composableBuilder(
    column: $table.performedAtUtc,
    builder: (column) => column,
  );
}

class $$AuditLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuditLogsTable,
          AuditLog,
          $$AuditLogsTableFilterComposer,
          $$AuditLogsTableOrderingComposer,
          $$AuditLogsTableAnnotationComposer,
          $$AuditLogsTableCreateCompanionBuilder,
          $$AuditLogsTableUpdateCompanionBuilder,
          (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
          AuditLog,
          PrefetchHooks Function()
        > {
  $$AuditLogsTableTableManager(_$AppDatabase db, $AuditLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> actionType = const Value.absent(),
                Value<String?> oldValueJson = const Value.absent(),
                Value<String?> newValueJson = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<String?> previousEntryHash = const Value.absent(),
                Value<String> entryHash = const Value.absent(),
                Value<int> performedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuditLogsCompanion(
                id: id,
                entityType: entityType,
                entityId: entityId,
                actionType: actionType,
                oldValueJson: oldValueJson,
                newValueJson: newValueJson,
                reason: reason,
                previousEntryHash: previousEntryHash,
                entryHash: entryHash,
                performedAtUtc: performedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String entityType,
                required String entityId,
                required String actionType,
                Value<String?> oldValueJson = const Value.absent(),
                Value<String?> newValueJson = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<String?> previousEntryHash = const Value.absent(),
                required String entryHash,
                required int performedAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => AuditLogsCompanion.insert(
                id: id,
                entityType: entityType,
                entityId: entityId,
                actionType: actionType,
                oldValueJson: oldValueJson,
                newValueJson: newValueJson,
                reason: reason,
                previousEntryHash: previousEntryHash,
                entryHash: entryHash,
                performedAtUtc: performedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AuditLogsTable, AuditLog>(table),
                  BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AuditLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuditLogsTable,
      AuditLog,
      $$AuditLogsTableFilterComposer,
      $$AuditLogsTableOrderingComposer,
      $$AuditLogsTableAnnotationComposer,
      $$AuditLogsTableCreateCompanionBuilder,
      $$AuditLogsTableUpdateCompanionBuilder,
      (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
      AuditLog,
      PrefetchHooks Function()
    >;
typedef $$BillReconciliationsTableCreateCompanionBuilder =
    BillReconciliationsCompanion Function({
      required String id,
      required String messId,
      required int billingPeriodStartUtc,
      required int billingPeriodEndUtc,
      required int reportedAmountPaise,
      required int recordedConsumptionAmountPaise,
      required int differencePaise,
      Value<String> notes,
      required int billDateUtc,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<int> rowid,
    });
typedef $$BillReconciliationsTableUpdateCompanionBuilder =
    BillReconciliationsCompanion Function({
      Value<String> id,
      Value<String> messId,
      Value<int> billingPeriodStartUtc,
      Value<int> billingPeriodEndUtc,
      Value<int> reportedAmountPaise,
      Value<int> recordedConsumptionAmountPaise,
      Value<int> differencePaise,
      Value<String> notes,
      Value<int> billDateUtc,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<int> rowid,
    });

final class $$BillReconciliationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $BillReconciliationsTable,
          BillReconciliation
        > {
  $$BillReconciliationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MessesTable _messIdTable(_$AppDatabase db) =>
      db.messes.createAlias('bill_reconciliations__mess_id__messes__id');

  $$MessesTableProcessedTableManager get messId {
    final $_column = $_itemColumn<String>('mess_id')!;

    final manager = $$MessesTableTableManager(
      $_db,
      $_db.messes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_messIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$BillPaymentsTable, List<BillPayment>>
  _billPaymentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.billPayments,
    aliasName: 'bill_reconciliations__id__bill_payments__reconciliation_id',
  );

  $$BillPaymentsTableProcessedTableManager get billPaymentsRefs {
    final manager = $$BillPaymentsTableTableManager($_db, $_db.billPayments)
        .filter(
          (f) => f.reconciliationId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(_billPaymentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BillReconciliationsTableFilterComposer
    extends Composer<_$AppDatabase, $BillReconciliationsTable> {
  $$BillReconciliationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get billingPeriodStartUtc => $composableBuilder(
    column: $table.billingPeriodStartUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get billingPeriodEndUtc => $composableBuilder(
    column: $table.billingPeriodEndUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reportedAmountPaise => $composableBuilder(
    column: $table.reportedAmountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordedConsumptionAmountPaise => $composableBuilder(
    column: $table.recordedConsumptionAmountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get differencePaise => $composableBuilder(
    column: $table.differencePaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get billDateUtc => $composableBuilder(
    column: $table.billDateUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$MessesTableFilterComposer get messId {
    final $$MessesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableFilterComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> billPaymentsRefs(
    Expression<bool> Function($$BillPaymentsTableFilterComposer f) f,
  ) {
    final $$BillPaymentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.billPayments,
      getReferencedColumn: (t) => t.reconciliationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BillPaymentsTableFilterComposer(
            $db: $db,
            $table: $db.billPayments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BillReconciliationsTableOrderingComposer
    extends Composer<_$AppDatabase, $BillReconciliationsTable> {
  $$BillReconciliationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get billingPeriodStartUtc => $composableBuilder(
    column: $table.billingPeriodStartUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get billingPeriodEndUtc => $composableBuilder(
    column: $table.billingPeriodEndUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reportedAmountPaise => $composableBuilder(
    column: $table.reportedAmountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordedConsumptionAmountPaise => $composableBuilder(
    column: $table.recordedConsumptionAmountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get differencePaise => $composableBuilder(
    column: $table.differencePaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get billDateUtc => $composableBuilder(
    column: $table.billDateUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$MessesTableOrderingComposer get messId {
    final $$MessesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableOrderingComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BillReconciliationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BillReconciliationsTable> {
  $$BillReconciliationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get billingPeriodStartUtc => $composableBuilder(
    column: $table.billingPeriodStartUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get billingPeriodEndUtc => $composableBuilder(
    column: $table.billingPeriodEndUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reportedAmountPaise => $composableBuilder(
    column: $table.reportedAmountPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get recordedConsumptionAmountPaise => $composableBuilder(
    column: $table.recordedConsumptionAmountPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get differencePaise => $composableBuilder(
    column: $table.differencePaise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get billDateUtc => $composableBuilder(
    column: $table.billDateUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  $$MessesTableAnnotationComposer get messId {
    final $$MessesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableAnnotationComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> billPaymentsRefs<T extends Object>(
    Expression<T> Function($$BillPaymentsTableAnnotationComposer a) f,
  ) {
    final $$BillPaymentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.billPayments,
      getReferencedColumn: (t) => t.reconciliationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BillPaymentsTableAnnotationComposer(
            $db: $db,
            $table: $db.billPayments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BillReconciliationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BillReconciliationsTable,
          BillReconciliation,
          $$BillReconciliationsTableFilterComposer,
          $$BillReconciliationsTableOrderingComposer,
          $$BillReconciliationsTableAnnotationComposer,
          $$BillReconciliationsTableCreateCompanionBuilder,
          $$BillReconciliationsTableUpdateCompanionBuilder,
          (BillReconciliation, $$BillReconciliationsTableReferences),
          BillReconciliation,
          PrefetchHooks Function({bool messId, bool billPaymentsRefs})
        > {
  $$BillReconciliationsTableTableManager(
    _$AppDatabase db,
    $BillReconciliationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BillReconciliationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BillReconciliationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$BillReconciliationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> messId = const Value.absent(),
                Value<int> billingPeriodStartUtc = const Value.absent(),
                Value<int> billingPeriodEndUtc = const Value.absent(),
                Value<int> reportedAmountPaise = const Value.absent(),
                Value<int> recordedConsumptionAmountPaise =
                    const Value.absent(),
                Value<int> differencePaise = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> billDateUtc = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BillReconciliationsCompanion(
                id: id,
                messId: messId,
                billingPeriodStartUtc: billingPeriodStartUtc,
                billingPeriodEndUtc: billingPeriodEndUtc,
                reportedAmountPaise: reportedAmountPaise,
                recordedConsumptionAmountPaise: recordedConsumptionAmountPaise,
                differencePaise: differencePaise,
                notes: notes,
                billDateUtc: billDateUtc,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String messId,
                required int billingPeriodStartUtc,
                required int billingPeriodEndUtc,
                required int reportedAmountPaise,
                required int recordedConsumptionAmountPaise,
                required int differencePaise,
                Value<String> notes = const Value.absent(),
                required int billDateUtc,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => BillReconciliationsCompanion.insert(
                id: id,
                messId: messId,
                billingPeriodStartUtc: billingPeriodStartUtc,
                billingPeriodEndUtc: billingPeriodEndUtc,
                reportedAmountPaise: reportedAmountPaise,
                recordedConsumptionAmountPaise: recordedConsumptionAmountPaise,
                differencePaise: differencePaise,
                notes: notes,
                billDateUtc: billDateUtc,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BillReconciliationsTable, BillReconciliation>(
                    table,
                  ),
                  $$BillReconciliationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({messId = false, billPaymentsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (billPaymentsRefs) db.billPayments],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (messId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.messId,
                        referencedTable: $$BillReconciliationsTableReferences
                            ._messIdTable(db),
                        referencedColumn: $$BillReconciliationsTableReferences
                            ._messIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (billPaymentsRefs)
                    await $_getPrefetchedDataByColumns<
                      BillReconciliation,
                      $BillReconciliationsTable,
                      BillPayment,
                      $BillPaymentsTable
                    >(
                      currentTable: table,
                      referencedTable: $$BillReconciliationsTableReferences
                          ._billPaymentsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$BillReconciliationsTableReferences(
                            db,
                            table,
                            p0,
                          ).billPaymentsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'reconciliation_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$BillReconciliationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BillReconciliationsTable,
      BillReconciliation,
      $$BillReconciliationsTableFilterComposer,
      $$BillReconciliationsTableOrderingComposer,
      $$BillReconciliationsTableAnnotationComposer,
      $$BillReconciliationsTableCreateCompanionBuilder,
      $$BillReconciliationsTableUpdateCompanionBuilder,
      (BillReconciliation, $$BillReconciliationsTableReferences),
      BillReconciliation,
      PrefetchHooks Function({bool messId, bool billPaymentsRefs})
    >;
typedef $$BillPaymentsTableCreateCompanionBuilder =
    BillPaymentsCompanion Function({
      required String id,
      required String messId,
      Value<String?> reconciliationId,
      required int amountPaise,
      required int paidAtUtc,
      Value<String> paymentMethod,
      Value<String> referenceNote,
      required int createdAtUtc,
      Value<int> rowid,
    });
typedef $$BillPaymentsTableUpdateCompanionBuilder =
    BillPaymentsCompanion Function({
      Value<String> id,
      Value<String> messId,
      Value<String?> reconciliationId,
      Value<int> amountPaise,
      Value<int> paidAtUtc,
      Value<String> paymentMethod,
      Value<String> referenceNote,
      Value<int> createdAtUtc,
      Value<int> rowid,
    });

final class $$BillPaymentsTableReferences
    extends BaseReferences<_$AppDatabase, $BillPaymentsTable, BillPayment> {
  $$BillPaymentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MessesTable _messIdTable(_$AppDatabase db) =>
      db.messes.createAlias('bill_payments__mess_id__messes__id');

  $$MessesTableProcessedTableManager get messId {
    final $_column = $_itemColumn<String>('mess_id')!;

    final manager = $$MessesTableTableManager(
      $_db,
      $_db.messes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_messIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $BillReconciliationsTable _reconciliationIdTable(_$AppDatabase db) =>
      db.billReconciliations.createAlias(
        'bill_payments__reconciliation_id__bill_reconciliations__id',
      );

  $$BillReconciliationsTableProcessedTableManager? get reconciliationId {
    final $_column = $_itemColumn<String>('reconciliation_id');
    if ($_column == null) return null;
    final manager = $$BillReconciliationsTableTableManager(
      $_db,
      $_db.billReconciliations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_reconciliationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BillPaymentsTableFilterComposer
    extends Composer<_$AppDatabase, $BillPaymentsTable> {
  $$BillPaymentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paidAtUtc => $composableBuilder(
    column: $table.paidAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referenceNote => $composableBuilder(
    column: $table.referenceNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$MessesTableFilterComposer get messId {
    final $$MessesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableFilterComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BillReconciliationsTableFilterComposer get reconciliationId {
    final $$BillReconciliationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reconciliationId,
      referencedTable: $db.billReconciliations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BillReconciliationsTableFilterComposer(
            $db: $db,
            $table: $db.billReconciliations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BillPaymentsTableOrderingComposer
    extends Composer<_$AppDatabase, $BillPaymentsTable> {
  $$BillPaymentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paidAtUtc => $composableBuilder(
    column: $table.paidAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenceNote => $composableBuilder(
    column: $table.referenceNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$MessesTableOrderingComposer get messId {
    final $$MessesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableOrderingComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BillReconciliationsTableOrderingComposer get reconciliationId {
    final $$BillReconciliationsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.reconciliationId,
          referencedTable: $db.billReconciliations,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$BillReconciliationsTableOrderingComposer(
                $db: $db,
                $table: $db.billReconciliations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$BillPaymentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BillPaymentsTable> {
  $$BillPaymentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get paidAtUtc =>
      $composableBuilder(column: $table.paidAtUtc, builder: (column) => column);

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get referenceNote => $composableBuilder(
    column: $table.referenceNote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  $$MessesTableAnnotationComposer get messId {
    final $$MessesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableAnnotationComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BillReconciliationsTableAnnotationComposer get reconciliationId {
    final $$BillReconciliationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.reconciliationId,
          referencedTable: $db.billReconciliations,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$BillReconciliationsTableAnnotationComposer(
                $db: $db,
                $table: $db.billReconciliations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$BillPaymentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BillPaymentsTable,
          BillPayment,
          $$BillPaymentsTableFilterComposer,
          $$BillPaymentsTableOrderingComposer,
          $$BillPaymentsTableAnnotationComposer,
          $$BillPaymentsTableCreateCompanionBuilder,
          $$BillPaymentsTableUpdateCompanionBuilder,
          (BillPayment, $$BillPaymentsTableReferences),
          BillPayment,
          PrefetchHooks Function({bool messId, bool reconciliationId})
        > {
  $$BillPaymentsTableTableManager(_$AppDatabase db, $BillPaymentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BillPaymentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BillPaymentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BillPaymentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> messId = const Value.absent(),
                Value<String?> reconciliationId = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
                Value<int> paidAtUtc = const Value.absent(),
                Value<String> paymentMethod = const Value.absent(),
                Value<String> referenceNote = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BillPaymentsCompanion(
                id: id,
                messId: messId,
                reconciliationId: reconciliationId,
                amountPaise: amountPaise,
                paidAtUtc: paidAtUtc,
                paymentMethod: paymentMethod,
                referenceNote: referenceNote,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String messId,
                Value<String?> reconciliationId = const Value.absent(),
                required int amountPaise,
                required int paidAtUtc,
                Value<String> paymentMethod = const Value.absent(),
                Value<String> referenceNote = const Value.absent(),
                required int createdAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => BillPaymentsCompanion.insert(
                id: id,
                messId: messId,
                reconciliationId: reconciliationId,
                amountPaise: amountPaise,
                paidAtUtc: paidAtUtc,
                paymentMethod: paymentMethod,
                referenceNote: referenceNote,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BillPaymentsTable, BillPayment>(table),
                  $$BillPaymentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({messId = false, reconciliationId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (messId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.messId,
                        referencedTable: $$BillPaymentsTableReferences
                            ._messIdTable(db),
                        referencedColumn: $$BillPaymentsTableReferences
                            ._messIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (reconciliationId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.reconciliationId,
                        referencedTable: $$BillPaymentsTableReferences
                            ._reconciliationIdTable(db),
                        referencedColumn: $$BillPaymentsTableReferences
                            ._reconciliationIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$BillPaymentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BillPaymentsTable,
      BillPayment,
      $$BillPaymentsTableFilterComposer,
      $$BillPaymentsTableOrderingComposer,
      $$BillPaymentsTableAnnotationComposer,
      $$BillPaymentsTableCreateCompanionBuilder,
      $$BillPaymentsTableUpdateCompanionBuilder,
      (BillPayment, $$BillPaymentsTableReferences),
      BillPayment,
      PrefetchHooks Function({bool messId, bool reconciliationId})
    >;
typedef $$BudgetsTableCreateCompanionBuilder = BudgetsCompanion Function({
  required String id,
  required String scopeType,
  Value<String?> messId,
  Value<String?> categoryId,
  required int monthlyLimitPaise,
  Value<int> warningThresholdPercent,
  Value<bool> isActive,
  required int createdAtUtc,
  required int updatedAtUtc,
  Value<int> rowid,
});
typedef $$BudgetsTableUpdateCompanionBuilder = BudgetsCompanion Function({
  Value<String> id,
  Value<String> scopeType,
  Value<String?> messId,
  Value<String?> categoryId,
  Value<int> monthlyLimitPaise,
  Value<int> warningThresholdPercent,
  Value<bool> isActive,
  Value<int> createdAtUtc,
  Value<int> updatedAtUtc,
  Value<int> rowid,
});

final class $$BudgetsTableReferences
    extends BaseReferences<_$AppDatabase, $BudgetsTable, Budget> {
  $$BudgetsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MessesTable _messIdTable(_$AppDatabase db) =>
      db.messes.createAlias('budgets__mess_id__messes__id');

  $$MessesTableProcessedTableManager? get messId {
    final $_column = $_itemColumn<String>('mess_id');
    if ($_column == null) return null;
    final manager = $$MessesTableTableManager(
      $_db,
      $_db.messes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_messIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MenuCategoriesTable _categoryIdTable(_$AppDatabase db) => db
      .menuCategories
      .createAlias('budgets__category_id__menu_categories__id');

  $$MenuCategoriesTableProcessedTableManager? get categoryId {
    final $_column = $_itemColumn<String>('category_id');
    if ($_column == null) return null;
    final manager = $$MenuCategoriesTableTableManager(
      $_db,
      $_db.menuCategories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BudgetsTableFilterComposer
    extends Composer<_$AppDatabase, $BudgetsTable> {
  $$BudgetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scopeType => $composableBuilder(
    column: $table.scopeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monthlyLimitPaise => $composableBuilder(
    column: $table.monthlyLimitPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get warningThresholdPercent => $composableBuilder(
    column: $table.warningThresholdPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$MessesTableFilterComposer get messId {
    final $$MessesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableFilterComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MenuCategoriesTableFilterComposer get categoryId {
    final $$MenuCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.menuCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.menuCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BudgetsTableOrderingComposer
    extends Composer<_$AppDatabase, $BudgetsTable> {
  $$BudgetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scopeType => $composableBuilder(
    column: $table.scopeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monthlyLimitPaise => $composableBuilder(
    column: $table.monthlyLimitPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get warningThresholdPercent => $composableBuilder(
    column: $table.warningThresholdPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$MessesTableOrderingComposer get messId {
    final $$MessesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableOrderingComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MenuCategoriesTableOrderingComposer get categoryId {
    final $$MenuCategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.menuCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuCategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.menuCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BudgetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BudgetsTable> {
  $$BudgetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get scopeType =>
      $composableBuilder(column: $table.scopeType, builder: (column) => column);

  GeneratedColumn<int> get monthlyLimitPaise => $composableBuilder(
    column: $table.monthlyLimitPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get warningThresholdPercent => $composableBuilder(
    column: $table.warningThresholdPercent,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  $$MessesTableAnnotationComposer get messId {
    final $$MessesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableAnnotationComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MenuCategoriesTableAnnotationComposer get categoryId {
    final $$MenuCategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.menuCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MenuCategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.menuCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BudgetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BudgetsTable,
          Budget,
          $$BudgetsTableFilterComposer,
          $$BudgetsTableOrderingComposer,
          $$BudgetsTableAnnotationComposer,
          $$BudgetsTableCreateCompanionBuilder,
          $$BudgetsTableUpdateCompanionBuilder,
          (Budget, $$BudgetsTableReferences),
          Budget,
          PrefetchHooks Function({bool messId, bool categoryId})
        > {
  $$BudgetsTableTableManager(_$AppDatabase db, $BudgetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BudgetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BudgetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BudgetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> scopeType = const Value.absent(),
                Value<String?> messId = const Value.absent(),
                Value<String?> categoryId = const Value.absent(),
                Value<int> monthlyLimitPaise = const Value.absent(),
                Value<int> warningThresholdPercent = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BudgetsCompanion(
                id: id,
                scopeType: scopeType,
                messId: messId,
                categoryId: categoryId,
                monthlyLimitPaise: monthlyLimitPaise,
                warningThresholdPercent: warningThresholdPercent,
                isActive: isActive,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String scopeType,
                Value<String?> messId = const Value.absent(),
                Value<String?> categoryId = const Value.absent(),
                required int monthlyLimitPaise,
                Value<int> warningThresholdPercent = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => BudgetsCompanion.insert(
                id: id,
                scopeType: scopeType,
                messId: messId,
                categoryId: categoryId,
                monthlyLimitPaise: monthlyLimitPaise,
                warningThresholdPercent: warningThresholdPercent,
                isActive: isActive,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BudgetsTable, Budget>(table),
                  $$BudgetsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({messId = false, categoryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (messId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.messId,
                        referencedTable: $$BudgetsTableReferences._messIdTable(
                          db,
                        ),
                        referencedColumn: $$BudgetsTableReferences
                            ._messIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (categoryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.categoryId,
                        referencedTable: $$BudgetsTableReferences
                            ._categoryIdTable(db),
                        referencedColumn: $$BudgetsTableReferences
                            ._categoryIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$BudgetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BudgetsTable,
      Budget,
      $$BudgetsTableFilterComposer,
      $$BudgetsTableOrderingComposer,
      $$BudgetsTableAnnotationComposer,
      $$BudgetsTableCreateCompanionBuilder,
      $$BudgetsTableUpdateCompanionBuilder,
      (Budget, $$BudgetsTableReferences),
      Budget,
      PrefetchHooks Function({bool messId, bool categoryId})
    >;
typedef $$MenuImportRecordsTableCreateCompanionBuilder =
    MenuImportRecordsCompanion Function({
      required String id,
      required String messId,
      required String originMessId,
      required int importedRevision,
      required String payloadChecksum,
      Value<String?> creatorLabel,
      Value<String?> creatorFingerprint,
      Value<String> signatureStatus,
      required int importedAtUtc,
      Value<int> rowid,
    });
typedef $$MenuImportRecordsTableUpdateCompanionBuilder =
    MenuImportRecordsCompanion Function({
      Value<String> id,
      Value<String> messId,
      Value<String> originMessId,
      Value<int> importedRevision,
      Value<String> payloadChecksum,
      Value<String?> creatorLabel,
      Value<String?> creatorFingerprint,
      Value<String> signatureStatus,
      Value<int> importedAtUtc,
      Value<int> rowid,
    });

final class $$MenuImportRecordsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MenuImportRecordsTable,
          MenuImportRecord
        > {
  $$MenuImportRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MessesTable _messIdTable(_$AppDatabase db) =>
      db.messes.createAlias('menu_import_records__mess_id__messes__id');

  $$MessesTableProcessedTableManager get messId {
    final $_column = $_itemColumn<String>('mess_id')!;

    final manager = $$MessesTableTableManager(
      $_db,
      $_db.messes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_messIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MenuImportRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $MenuImportRecordsTable> {
  $$MenuImportRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originMessId => $composableBuilder(
    column: $table.originMessId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importedRevision => $composableBuilder(
    column: $table.importedRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadChecksum => $composableBuilder(
    column: $table.payloadChecksum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creatorLabel => $composableBuilder(
    column: $table.creatorLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creatorFingerprint => $composableBuilder(
    column: $table.creatorFingerprint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get signatureStatus => $composableBuilder(
    column: $table.signatureStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$MessesTableFilterComposer get messId {
    final $$MessesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableFilterComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MenuImportRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $MenuImportRecordsTable> {
  $$MenuImportRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originMessId => $composableBuilder(
    column: $table.originMessId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importedRevision => $composableBuilder(
    column: $table.importedRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadChecksum => $composableBuilder(
    column: $table.payloadChecksum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creatorLabel => $composableBuilder(
    column: $table.creatorLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creatorFingerprint => $composableBuilder(
    column: $table.creatorFingerprint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get signatureStatus => $composableBuilder(
    column: $table.signatureStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$MessesTableOrderingComposer get messId {
    final $$MessesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableOrderingComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MenuImportRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MenuImportRecordsTable> {
  $$MenuImportRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get originMessId => $composableBuilder(
    column: $table.originMessId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get importedRevision => $composableBuilder(
    column: $table.importedRevision,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payloadChecksum => $composableBuilder(
    column: $table.payloadChecksum,
    builder: (column) => column,
  );

  GeneratedColumn<String> get creatorLabel => $composableBuilder(
    column: $table.creatorLabel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get creatorFingerprint => $composableBuilder(
    column: $table.creatorFingerprint,
    builder: (column) => column,
  );

  GeneratedColumn<String> get signatureStatus => $composableBuilder(
    column: $table.signatureStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get importedAtUtc => $composableBuilder(
    column: $table.importedAtUtc,
    builder: (column) => column,
  );

  $$MessesTableAnnotationComposer get messId {
    final $$MessesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messId,
      referencedTable: $db.messes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessesTableAnnotationComposer(
            $db: $db,
            $table: $db.messes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MenuImportRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MenuImportRecordsTable,
          MenuImportRecord,
          $$MenuImportRecordsTableFilterComposer,
          $$MenuImportRecordsTableOrderingComposer,
          $$MenuImportRecordsTableAnnotationComposer,
          $$MenuImportRecordsTableCreateCompanionBuilder,
          $$MenuImportRecordsTableUpdateCompanionBuilder,
          (MenuImportRecord, $$MenuImportRecordsTableReferences),
          MenuImportRecord,
          PrefetchHooks Function({bool messId})
        > {
  $$MenuImportRecordsTableTableManager(
    _$AppDatabase db,
    $MenuImportRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MenuImportRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MenuImportRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MenuImportRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> messId = const Value.absent(),
                Value<String> originMessId = const Value.absent(),
                Value<int> importedRevision = const Value.absent(),
                Value<String> payloadChecksum = const Value.absent(),
                Value<String?> creatorLabel = const Value.absent(),
                Value<String?> creatorFingerprint = const Value.absent(),
                Value<String> signatureStatus = const Value.absent(),
                Value<int> importedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MenuImportRecordsCompanion(
                id: id,
                messId: messId,
                originMessId: originMessId,
                importedRevision: importedRevision,
                payloadChecksum: payloadChecksum,
                creatorLabel: creatorLabel,
                creatorFingerprint: creatorFingerprint,
                signatureStatus: signatureStatus,
                importedAtUtc: importedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String messId,
                required String originMessId,
                required int importedRevision,
                required String payloadChecksum,
                Value<String?> creatorLabel = const Value.absent(),
                Value<String?> creatorFingerprint = const Value.absent(),
                Value<String> signatureStatus = const Value.absent(),
                required int importedAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => MenuImportRecordsCompanion.insert(
                id: id,
                messId: messId,
                originMessId: originMessId,
                importedRevision: importedRevision,
                payloadChecksum: payloadChecksum,
                creatorLabel: creatorLabel,
                creatorFingerprint: creatorFingerprint,
                signatureStatus: signatureStatus,
                importedAtUtc: importedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MenuImportRecordsTable, MenuImportRecord>(table),
                  $$MenuImportRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({messId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (messId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.messId,
                        referencedTable: $$MenuImportRecordsTableReferences
                            ._messIdTable(db),
                        referencedColumn: $$MenuImportRecordsTableReferences
                            ._messIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MenuImportRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MenuImportRecordsTable,
      MenuImportRecord,
      $$MenuImportRecordsTableFilterComposer,
      $$MenuImportRecordsTableOrderingComposer,
      $$MenuImportRecordsTableAnnotationComposer,
      $$MenuImportRecordsTableCreateCompanionBuilder,
      $$MenuImportRecordsTableUpdateCompanionBuilder,
      (MenuImportRecord, $$MenuImportRecordsTableReferences),
      MenuImportRecord,
      PrefetchHooks Function({bool messId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MessesTableTableManager get messes =>
      $$MessesTableTableManager(_db, _db.messes);
  $$MenuCategoriesTableTableManager get menuCategories =>
      $$MenuCategoriesTableTableManager(_db, _db.menuCategories);
  $$MenuItemsTableTableManager get menuItems =>
      $$MenuItemsTableTableManager(_db, _db.menuItems);
  $$MenuItemPriceHistoryTableTableManager get menuItemPriceHistory =>
      $$MenuItemPriceHistoryTableTableManager(_db, _db.menuItemPriceHistory);
  $$MealPackagesTableTableManager get mealPackages =>
      $$MealPackagesTableTableManager(_db, _db.mealPackages);
  $$MealPackageComponentsTableTableManager get mealPackageComponents =>
      $$MealPackageComponentsTableTableManager(_db, _db.mealPackageComponents);
  $$MealPackagePriceHistoryTableTableManager get mealPackagePriceHistory =>
      $$MealPackagePriceHistoryTableTableManager(
        _db,
        _db.mealPackagePriceHistory,
      );
  $$MealSessionsTableTableManager get mealSessions =>
      $$MealSessionsTableTableManager(_db, _db.mealSessions);
  $$ConsumptionTransactionsTableTableManager get consumptionTransactions =>
      $$ConsumptionTransactionsTableTableManager(
        _db,
        _db.consumptionTransactions,
      );
  $$PackageConsumptionComponentsTableTableManager
  get packageConsumptionComponents =>
      $$PackageConsumptionComponentsTableTableManager(
        _db,
        _db.packageConsumptionComponents,
      );
  $$AuditLogsTableTableManager get auditLogs =>
      $$AuditLogsTableTableManager(_db, _db.auditLogs);
  $$BillReconciliationsTableTableManager get billReconciliations =>
      $$BillReconciliationsTableTableManager(_db, _db.billReconciliations);
  $$BillPaymentsTableTableManager get billPayments =>
      $$BillPaymentsTableTableManager(_db, _db.billPayments);
  $$BudgetsTableTableManager get budgets =>
      $$BudgetsTableTableManager(_db, _db.budgets);
  $$MenuImportRecordsTableTableManager get menuImportRecords =>
      $$MenuImportRecordsTableTableManager(_db, _db.menuImportRecords);
}
