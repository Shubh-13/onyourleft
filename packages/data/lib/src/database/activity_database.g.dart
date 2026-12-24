// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_database.dart';

// ignore_for_file: type=lint
class $ActivitiesTable extends Activities
    with TableInfo<$ActivitiesTable, ActivityRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActivitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtEpochMsMeta = const VerificationMeta(
    'startedAtEpochMs',
  );
  @override
  late final GeneratedColumn<int> startedAtEpochMs = GeneratedColumn<int>(
    'startedAtEpochMs',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtEpochMsMeta = const VerificationMeta(
    'endedAtEpochMs',
  );
  @override
  late final GeneratedColumn<int> endedAtEpochMs = GeneratedColumn<int>(
    'endedAtEpochMs',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startedTimeZoneIdMeta = const VerificationMeta(
    'startedTimeZoneId',
  );
  @override
  late final GeneratedColumn<String> startedTimeZoneId =
      GeneratedColumn<String>(
        'startedTimeZoneId',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _elapsedDurationMsMeta = const VerificationMeta(
    'elapsedDurationMs',
  );
  @override
  late final GeneratedColumn<int> elapsedDurationMs = GeneratedColumn<int>(
    'elapsedDurationMs',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _movingDurationMsMeta = const VerificationMeta(
    'movingDurationMs',
  );
  @override
  late final GeneratedColumn<int> movingDurationMs = GeneratedColumn<int>(
    'movingDurationMs',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pausedDurationMsMeta = const VerificationMeta(
    'pausedDurationMs',
  );
  @override
  late final GeneratedColumn<int> pausedDurationMs = GeneratedColumn<int>(
    'pausedDurationMs',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _distanceMetersMeta = const VerificationMeta(
    'distanceMeters',
  );
  @override
  late final GeneratedColumn<double> distanceMeters = GeneratedColumn<double>(
    'distanceMeters',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _avgPaceSecPerKmMeta = const VerificationMeta(
    'avgPaceSecPerKm',
  );
  @override
  late final GeneratedColumn<double> avgPaceSecPerKm = GeneratedColumn<double>(
    'avgPaceSecPerKm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _elevationGainMetersMeta =
      const VerificationMeta('elevationGainMeters');
  @override
  late final GeneratedColumn<double> elevationGainMeters =
      GeneratedColumn<double>(
        'elevationGainMeters',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _elevationLossMetersMeta =
      const VerificationMeta('elevationLossMeters');
  @override
  late final GeneratedColumn<double> elevationLossMeters =
      GeneratedColumn<double>(
        'elevationLossMeters',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _avgHeartRateBpmMeta = const VerificationMeta(
    'avgHeartRateBpm',
  );
  @override
  late final GeneratedColumn<int> avgHeartRateBpm = GeneratedColumn<int>(
    'avgHeartRateBpm',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxHeartRateBpmMeta = const VerificationMeta(
    'maxHeartRateBpm',
  );
  @override
  late final GeneratedColumn<int> maxHeartRateBpm = GeneratedColumn<int>(
    'maxHeartRateBpm',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hasElevationDataMeta = const VerificationMeta(
    'hasElevationData',
  );
  @override
  late final GeneratedColumn<int> hasElevationData = GeneratedColumn<int>(
    'hasElevationData',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hasHeartRateDataMeta = const VerificationMeta(
    'hasHeartRateData',
  );
  @override
  late final GeneratedColumn<int> hasHeartRateData = GeneratedColumn<int>(
    'hasHeartRateData',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sampleCountMeta = const VerificationMeta(
    'sampleCount',
  );
  @override
  late final GeneratedColumn<int> sampleCount = GeneratedColumn<int>(
    'sampleCount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSampleSequenceMeta =
      const VerificationMeta('lastSampleSequence');
  @override
  late final GeneratedColumn<int> lastSampleSequence = GeneratedColumn<int>(
    'lastSampleSequence',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentSegmentIndexMeta =
      const VerificationMeta('currentSegmentIndex');
  @override
  late final GeneratedColumn<int> currentSegmentIndex = GeneratedColumn<int>(
    'currentSegmentIndex',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtEpochMsMeta = const VerificationMeta(
    'updatedAtEpochMs',
  );
  @override
  late final GeneratedColumn<int> updatedAtEpochMs = GeneratedColumn<int>(
    'updatedAtEpochMs',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mapSnapshotPathMeta = const VerificationMeta(
    'mapSnapshotPath',
  );
  @override
  late final GeneratedColumn<String> mapSnapshotPath = GeneratedColumn<String>(
    'mapSnapshotPath',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    status,
    startedAtEpochMs,
    endedAtEpochMs,
    startedTimeZoneId,
    elapsedDurationMs,
    movingDurationMs,
    pausedDurationMs,
    distanceMeters,
    avgPaceSecPerKm,
    elevationGainMeters,
    elevationLossMeters,
    avgHeartRateBpm,
    maxHeartRateBpm,
    hasElevationData,
    hasHeartRateData,
    sampleCount,
    lastSampleSequence,
    currentSegmentIndex,
    updatedAtEpochMs,
    title,
    notes,
    mapSnapshotPath,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'activities';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActivityRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('startedAtEpochMs')) {
      context.handle(
        _startedAtEpochMsMeta,
        startedAtEpochMs.isAcceptableOrUnknown(
          data['startedAtEpochMs']!,
          _startedAtEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startedAtEpochMsMeta);
    }
    if (data.containsKey('endedAtEpochMs')) {
      context.handle(
        _endedAtEpochMsMeta,
        endedAtEpochMs.isAcceptableOrUnknown(
          data['endedAtEpochMs']!,
          _endedAtEpochMsMeta,
        ),
      );
    }
    if (data.containsKey('startedTimeZoneId')) {
      context.handle(
        _startedTimeZoneIdMeta,
        startedTimeZoneId.isAcceptableOrUnknown(
          data['startedTimeZoneId']!,
          _startedTimeZoneIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startedTimeZoneIdMeta);
    }
    if (data.containsKey('elapsedDurationMs')) {
      context.handle(
        _elapsedDurationMsMeta,
        elapsedDurationMs.isAcceptableOrUnknown(
          data['elapsedDurationMs']!,
          _elapsedDurationMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_elapsedDurationMsMeta);
    }
    if (data.containsKey('movingDurationMs')) {
      context.handle(
        _movingDurationMsMeta,
        movingDurationMs.isAcceptableOrUnknown(
          data['movingDurationMs']!,
          _movingDurationMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_movingDurationMsMeta);
    }
    if (data.containsKey('pausedDurationMs')) {
      context.handle(
        _pausedDurationMsMeta,
        pausedDurationMs.isAcceptableOrUnknown(
          data['pausedDurationMs']!,
          _pausedDurationMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pausedDurationMsMeta);
    }
    if (data.containsKey('distanceMeters')) {
      context.handle(
        _distanceMetersMeta,
        distanceMeters.isAcceptableOrUnknown(
          data['distanceMeters']!,
          _distanceMetersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_distanceMetersMeta);
    }
    if (data.containsKey('avgPaceSecPerKm')) {
      context.handle(
        _avgPaceSecPerKmMeta,
        avgPaceSecPerKm.isAcceptableOrUnknown(
          data['avgPaceSecPerKm']!,
          _avgPaceSecPerKmMeta,
        ),
      );
    }
    if (data.containsKey('elevationGainMeters')) {
      context.handle(
        _elevationGainMetersMeta,
        elevationGainMeters.isAcceptableOrUnknown(
          data['elevationGainMeters']!,
          _elevationGainMetersMeta,
        ),
      );
    }
    if (data.containsKey('elevationLossMeters')) {
      context.handle(
        _elevationLossMetersMeta,
        elevationLossMeters.isAcceptableOrUnknown(
          data['elevationLossMeters']!,
          _elevationLossMetersMeta,
        ),
      );
    }
    if (data.containsKey('avgHeartRateBpm')) {
      context.handle(
        _avgHeartRateBpmMeta,
        avgHeartRateBpm.isAcceptableOrUnknown(
          data['avgHeartRateBpm']!,
          _avgHeartRateBpmMeta,
        ),
      );
    }
    if (data.containsKey('maxHeartRateBpm')) {
      context.handle(
        _maxHeartRateBpmMeta,
        maxHeartRateBpm.isAcceptableOrUnknown(
          data['maxHeartRateBpm']!,
          _maxHeartRateBpmMeta,
        ),
      );
    }
    if (data.containsKey('hasElevationData')) {
      context.handle(
        _hasElevationDataMeta,
        hasElevationData.isAcceptableOrUnknown(
          data['hasElevationData']!,
          _hasElevationDataMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hasElevationDataMeta);
    }
    if (data.containsKey('hasHeartRateData')) {
      context.handle(
        _hasHeartRateDataMeta,
        hasHeartRateData.isAcceptableOrUnknown(
          data['hasHeartRateData']!,
          _hasHeartRateDataMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hasHeartRateDataMeta);
    }
    if (data.containsKey('sampleCount')) {
      context.handle(
        _sampleCountMeta,
        sampleCount.isAcceptableOrUnknown(
          data['sampleCount']!,
          _sampleCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sampleCountMeta);
    }
    if (data.containsKey('lastSampleSequence')) {
      context.handle(
        _lastSampleSequenceMeta,
        lastSampleSequence.isAcceptableOrUnknown(
          data['lastSampleSequence']!,
          _lastSampleSequenceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastSampleSequenceMeta);
    }
    if (data.containsKey('currentSegmentIndex')) {
      context.handle(
        _currentSegmentIndexMeta,
        currentSegmentIndex.isAcceptableOrUnknown(
          data['currentSegmentIndex']!,
          _currentSegmentIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentSegmentIndexMeta);
    }
    if (data.containsKey('updatedAtEpochMs')) {
      context.handle(
        _updatedAtEpochMsMeta,
        updatedAtEpochMs.isAcceptableOrUnknown(
          data['updatedAtEpochMs']!,
          _updatedAtEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtEpochMsMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('mapSnapshotPath')) {
      context.handle(
        _mapSnapshotPathMeta,
        mapSnapshotPath.isAcceptableOrUnknown(
          data['mapSnapshotPath']!,
          _mapSnapshotPathMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActivityRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActivityRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      startedAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}startedAtEpochMs'],
      )!,
      endedAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}endedAtEpochMs'],
      ),
      startedTimeZoneId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}startedTimeZoneId'],
      )!,
      elapsedDurationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}elapsedDurationMs'],
      )!,
      movingDurationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}movingDurationMs'],
      )!,
      pausedDurationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pausedDurationMs'],
      )!,
      distanceMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distanceMeters'],
      )!,
      avgPaceSecPerKm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}avgPaceSecPerKm'],
      ),
      elevationGainMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}elevationGainMeters'],
      ),
      elevationLossMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}elevationLossMeters'],
      ),
      avgHeartRateBpm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}avgHeartRateBpm'],
      ),
      maxHeartRateBpm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}maxHeartRateBpm'],
      ),
      hasElevationData: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hasElevationData'],
      )!,
      hasHeartRateData: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hasHeartRateData'],
      )!,
      sampleCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sampleCount'],
      )!,
      lastSampleSequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lastSampleSequence'],
      )!,
      currentSegmentIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}currentSegmentIndex'],
      )!,
      updatedAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updatedAtEpochMs'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      mapSnapshotPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mapSnapshotPath'],
      ),
    );
  }

  @override
  $ActivitiesTable createAlias(String alias) {
    return $ActivitiesTable(attachedDatabase, alias);
  }
}

class ActivityRow extends DataClass implements Insertable<ActivityRow> {
  final String id;
  final String type;
  final String status;
  final int startedAtEpochMs;
  final int? endedAtEpochMs;
  final String startedTimeZoneId;
  final int elapsedDurationMs;
  final int movingDurationMs;
  final int pausedDurationMs;
  final double distanceMeters;
  final double? avgPaceSecPerKm;
  final double? elevationGainMeters;
  final double? elevationLossMeters;
  final int? avgHeartRateBpm;
  final int? maxHeartRateBpm;
  final int hasElevationData;
  final int hasHeartRateData;
  final int sampleCount;
  final int lastSampleSequence;
  final int currentSegmentIndex;
  final int updatedAtEpochMs;
  final String? title;
  final String? notes;
  final String? mapSnapshotPath;
  const ActivityRow({
    required this.id,
    required this.type,
    required this.status,
    required this.startedAtEpochMs,
    this.endedAtEpochMs,
    required this.startedTimeZoneId,
    required this.elapsedDurationMs,
    required this.movingDurationMs,
    required this.pausedDurationMs,
    required this.distanceMeters,
    this.avgPaceSecPerKm,
    this.elevationGainMeters,
    this.elevationLossMeters,
    this.avgHeartRateBpm,
    this.maxHeartRateBpm,
    required this.hasElevationData,
    required this.hasHeartRateData,
    required this.sampleCount,
    required this.lastSampleSequence,
    required this.currentSegmentIndex,
    required this.updatedAtEpochMs,
    this.title,
    this.notes,
    this.mapSnapshotPath,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['type'] = Variable<String>(type);
    map['status'] = Variable<String>(status);
    map['startedAtEpochMs'] = Variable<int>(startedAtEpochMs);
    if (!nullToAbsent || endedAtEpochMs != null) {
      map['endedAtEpochMs'] = Variable<int>(endedAtEpochMs);
    }
    map['startedTimeZoneId'] = Variable<String>(startedTimeZoneId);
    map['elapsedDurationMs'] = Variable<int>(elapsedDurationMs);
    map['movingDurationMs'] = Variable<int>(movingDurationMs);
    map['pausedDurationMs'] = Variable<int>(pausedDurationMs);
    map['distanceMeters'] = Variable<double>(distanceMeters);
    if (!nullToAbsent || avgPaceSecPerKm != null) {
      map['avgPaceSecPerKm'] = Variable<double>(avgPaceSecPerKm);
    }
    if (!nullToAbsent || elevationGainMeters != null) {
      map['elevationGainMeters'] = Variable<double>(elevationGainMeters);
    }
    if (!nullToAbsent || elevationLossMeters != null) {
      map['elevationLossMeters'] = Variable<double>(elevationLossMeters);
    }
    if (!nullToAbsent || avgHeartRateBpm != null) {
      map['avgHeartRateBpm'] = Variable<int>(avgHeartRateBpm);
    }
    if (!nullToAbsent || maxHeartRateBpm != null) {
      map['maxHeartRateBpm'] = Variable<int>(maxHeartRateBpm);
    }
    map['hasElevationData'] = Variable<int>(hasElevationData);
    map['hasHeartRateData'] = Variable<int>(hasHeartRateData);
    map['sampleCount'] = Variable<int>(sampleCount);
    map['lastSampleSequence'] = Variable<int>(lastSampleSequence);
    map['currentSegmentIndex'] = Variable<int>(currentSegmentIndex);
    map['updatedAtEpochMs'] = Variable<int>(updatedAtEpochMs);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || mapSnapshotPath != null) {
      map['mapSnapshotPath'] = Variable<String>(mapSnapshotPath);
    }
    return map;
  }

  ActivitiesCompanion toCompanion(bool nullToAbsent) {
    return ActivitiesCompanion(
      id: Value(id),
      type: Value(type),
      status: Value(status),
      startedAtEpochMs: Value(startedAtEpochMs),
      endedAtEpochMs: endedAtEpochMs == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAtEpochMs),
      startedTimeZoneId: Value(startedTimeZoneId),
      elapsedDurationMs: Value(elapsedDurationMs),
      movingDurationMs: Value(movingDurationMs),
      pausedDurationMs: Value(pausedDurationMs),
      distanceMeters: Value(distanceMeters),
      avgPaceSecPerKm: avgPaceSecPerKm == null && nullToAbsent
          ? const Value.absent()
          : Value(avgPaceSecPerKm),
      elevationGainMeters: elevationGainMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(elevationGainMeters),
      elevationLossMeters: elevationLossMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(elevationLossMeters),
      avgHeartRateBpm: avgHeartRateBpm == null && nullToAbsent
          ? const Value.absent()
          : Value(avgHeartRateBpm),
      maxHeartRateBpm: maxHeartRateBpm == null && nullToAbsent
          ? const Value.absent()
          : Value(maxHeartRateBpm),
      hasElevationData: Value(hasElevationData),
      hasHeartRateData: Value(hasHeartRateData),
      sampleCount: Value(sampleCount),
      lastSampleSequence: Value(lastSampleSequence),
      currentSegmentIndex: Value(currentSegmentIndex),
      updatedAtEpochMs: Value(updatedAtEpochMs),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      mapSnapshotPath: mapSnapshotPath == null && nullToAbsent
          ? const Value.absent()
          : Value(mapSnapshotPath),
    );
  }

  factory ActivityRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActivityRow(
      id: serializer.fromJson<String>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      status: serializer.fromJson<String>(json['status']),
      startedAtEpochMs: serializer.fromJson<int>(json['startedAtEpochMs']),
      endedAtEpochMs: serializer.fromJson<int?>(json['endedAtEpochMs']),
      startedTimeZoneId: serializer.fromJson<String>(json['startedTimeZoneId']),
      elapsedDurationMs: serializer.fromJson<int>(json['elapsedDurationMs']),
      movingDurationMs: serializer.fromJson<int>(json['movingDurationMs']),
      pausedDurationMs: serializer.fromJson<int>(json['pausedDurationMs']),
      distanceMeters: serializer.fromJson<double>(json['distanceMeters']),
      avgPaceSecPerKm: serializer.fromJson<double?>(json['avgPaceSecPerKm']),
      elevationGainMeters: serializer.fromJson<double?>(
        json['elevationGainMeters'],
      ),
      elevationLossMeters: serializer.fromJson<double?>(
        json['elevationLossMeters'],
      ),
      avgHeartRateBpm: serializer.fromJson<int?>(json['avgHeartRateBpm']),
      maxHeartRateBpm: serializer.fromJson<int?>(json['maxHeartRateBpm']),
      hasElevationData: serializer.fromJson<int>(json['hasElevationData']),
      hasHeartRateData: serializer.fromJson<int>(json['hasHeartRateData']),
      sampleCount: serializer.fromJson<int>(json['sampleCount']),
      lastSampleSequence: serializer.fromJson<int>(json['lastSampleSequence']),
      currentSegmentIndex: serializer.fromJson<int>(
        json['currentSegmentIndex'],
      ),
      updatedAtEpochMs: serializer.fromJson<int>(json['updatedAtEpochMs']),
      title: serializer.fromJson<String?>(json['title']),
      notes: serializer.fromJson<String?>(json['notes']),
      mapSnapshotPath: serializer.fromJson<String?>(json['mapSnapshotPath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'type': serializer.toJson<String>(type),
      'status': serializer.toJson<String>(status),
      'startedAtEpochMs': serializer.toJson<int>(startedAtEpochMs),
      'endedAtEpochMs': serializer.toJson<int?>(endedAtEpochMs),
      'startedTimeZoneId': serializer.toJson<String>(startedTimeZoneId),
      'elapsedDurationMs': serializer.toJson<int>(elapsedDurationMs),
      'movingDurationMs': serializer.toJson<int>(movingDurationMs),
      'pausedDurationMs': serializer.toJson<int>(pausedDurationMs),
      'distanceMeters': serializer.toJson<double>(distanceMeters),
      'avgPaceSecPerKm': serializer.toJson<double?>(avgPaceSecPerKm),
      'elevationGainMeters': serializer.toJson<double?>(elevationGainMeters),
      'elevationLossMeters': serializer.toJson<double?>(elevationLossMeters),
      'avgHeartRateBpm': serializer.toJson<int?>(avgHeartRateBpm),
      'maxHeartRateBpm': serializer.toJson<int?>(maxHeartRateBpm),
      'hasElevationData': serializer.toJson<int>(hasElevationData),
      'hasHeartRateData': serializer.toJson<int>(hasHeartRateData),
      'sampleCount': serializer.toJson<int>(sampleCount),
      'lastSampleSequence': serializer.toJson<int>(lastSampleSequence),
      'currentSegmentIndex': serializer.toJson<int>(currentSegmentIndex),
      'updatedAtEpochMs': serializer.toJson<int>(updatedAtEpochMs),
      'title': serializer.toJson<String?>(title),
      'notes': serializer.toJson<String?>(notes),
      'mapSnapshotPath': serializer.toJson<String?>(mapSnapshotPath),
    };
  }

  ActivityRow copyWith({
    String? id,
    String? type,
    String? status,
    int? startedAtEpochMs,
    Value<int?> endedAtEpochMs = const Value.absent(),
    String? startedTimeZoneId,
    int? elapsedDurationMs,
    int? movingDurationMs,
    int? pausedDurationMs,
    double? distanceMeters,
    Value<double?> avgPaceSecPerKm = const Value.absent(),
    Value<double?> elevationGainMeters = const Value.absent(),
    Value<double?> elevationLossMeters = const Value.absent(),
    Value<int?> avgHeartRateBpm = const Value.absent(),
    Value<int?> maxHeartRateBpm = const Value.absent(),
    int? hasElevationData,
    int? hasHeartRateData,
    int? sampleCount,
    int? lastSampleSequence,
    int? currentSegmentIndex,
    int? updatedAtEpochMs,
    Value<String?> title = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<String?> mapSnapshotPath = const Value.absent(),
  }) => ActivityRow(
    id: id ?? this.id,
    type: type ?? this.type,
    status: status ?? this.status,
    startedAtEpochMs: startedAtEpochMs ?? this.startedAtEpochMs,
    endedAtEpochMs: endedAtEpochMs.present
        ? endedAtEpochMs.value
        : this.endedAtEpochMs,
    startedTimeZoneId: startedTimeZoneId ?? this.startedTimeZoneId,
    elapsedDurationMs: elapsedDurationMs ?? this.elapsedDurationMs,
    movingDurationMs: movingDurationMs ?? this.movingDurationMs,
    pausedDurationMs: pausedDurationMs ?? this.pausedDurationMs,
    distanceMeters: distanceMeters ?? this.distanceMeters,
    avgPaceSecPerKm: avgPaceSecPerKm.present
        ? avgPaceSecPerKm.value
        : this.avgPaceSecPerKm,
    elevationGainMeters: elevationGainMeters.present
        ? elevationGainMeters.value
        : this.elevationGainMeters,
    elevationLossMeters: elevationLossMeters.present
        ? elevationLossMeters.value
        : this.elevationLossMeters,
    avgHeartRateBpm: avgHeartRateBpm.present
        ? avgHeartRateBpm.value
        : this.avgHeartRateBpm,
    maxHeartRateBpm: maxHeartRateBpm.present
        ? maxHeartRateBpm.value
        : this.maxHeartRateBpm,
    hasElevationData: hasElevationData ?? this.hasElevationData,
    hasHeartRateData: hasHeartRateData ?? this.hasHeartRateData,
    sampleCount: sampleCount ?? this.sampleCount,
    lastSampleSequence: lastSampleSequence ?? this.lastSampleSequence,
    currentSegmentIndex: currentSegmentIndex ?? this.currentSegmentIndex,
    updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
    title: title.present ? title.value : this.title,
    notes: notes.present ? notes.value : this.notes,
    mapSnapshotPath: mapSnapshotPath.present
        ? mapSnapshotPath.value
        : this.mapSnapshotPath,
  );
  ActivityRow copyWithCompanion(ActivitiesCompanion data) {
    return ActivityRow(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      status: data.status.present ? data.status.value : this.status,
      startedAtEpochMs: data.startedAtEpochMs.present
          ? data.startedAtEpochMs.value
          : this.startedAtEpochMs,
      endedAtEpochMs: data.endedAtEpochMs.present
          ? data.endedAtEpochMs.value
          : this.endedAtEpochMs,
      startedTimeZoneId: data.startedTimeZoneId.present
          ? data.startedTimeZoneId.value
          : this.startedTimeZoneId,
      elapsedDurationMs: data.elapsedDurationMs.present
          ? data.elapsedDurationMs.value
          : this.elapsedDurationMs,
      movingDurationMs: data.movingDurationMs.present
          ? data.movingDurationMs.value
          : this.movingDurationMs,
      pausedDurationMs: data.pausedDurationMs.present
          ? data.pausedDurationMs.value
          : this.pausedDurationMs,
      distanceMeters: data.distanceMeters.present
          ? data.distanceMeters.value
          : this.distanceMeters,
      avgPaceSecPerKm: data.avgPaceSecPerKm.present
          ? data.avgPaceSecPerKm.value
          : this.avgPaceSecPerKm,
      elevationGainMeters: data.elevationGainMeters.present
          ? data.elevationGainMeters.value
          : this.elevationGainMeters,
      elevationLossMeters: data.elevationLossMeters.present
          ? data.elevationLossMeters.value
          : this.elevationLossMeters,
      avgHeartRateBpm: data.avgHeartRateBpm.present
          ? data.avgHeartRateBpm.value
          : this.avgHeartRateBpm,
      maxHeartRateBpm: data.maxHeartRateBpm.present
          ? data.maxHeartRateBpm.value
          : this.maxHeartRateBpm,
      hasElevationData: data.hasElevationData.present
          ? data.hasElevationData.value
          : this.hasElevationData,
      hasHeartRateData: data.hasHeartRateData.present
          ? data.hasHeartRateData.value
          : this.hasHeartRateData,
      sampleCount: data.sampleCount.present
          ? data.sampleCount.value
          : this.sampleCount,
      lastSampleSequence: data.lastSampleSequence.present
          ? data.lastSampleSequence.value
          : this.lastSampleSequence,
      currentSegmentIndex: data.currentSegmentIndex.present
          ? data.currentSegmentIndex.value
          : this.currentSegmentIndex,
      updatedAtEpochMs: data.updatedAtEpochMs.present
          ? data.updatedAtEpochMs.value
          : this.updatedAtEpochMs,
      title: data.title.present ? data.title.value : this.title,
      notes: data.notes.present ? data.notes.value : this.notes,
      mapSnapshotPath: data.mapSnapshotPath.present
          ? data.mapSnapshotPath.value
          : this.mapSnapshotPath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActivityRow(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('status: $status, ')
          ..write('startedAtEpochMs: $startedAtEpochMs, ')
          ..write('endedAtEpochMs: $endedAtEpochMs, ')
          ..write('startedTimeZoneId: $startedTimeZoneId, ')
          ..write('elapsedDurationMs: $elapsedDurationMs, ')
          ..write('movingDurationMs: $movingDurationMs, ')
          ..write('pausedDurationMs: $pausedDurationMs, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('avgPaceSecPerKm: $avgPaceSecPerKm, ')
          ..write('elevationGainMeters: $elevationGainMeters, ')
          ..write('elevationLossMeters: $elevationLossMeters, ')
          ..write('avgHeartRateBpm: $avgHeartRateBpm, ')
          ..write('maxHeartRateBpm: $maxHeartRateBpm, ')
          ..write('hasElevationData: $hasElevationData, ')
          ..write('hasHeartRateData: $hasHeartRateData, ')
          ..write('sampleCount: $sampleCount, ')
          ..write('lastSampleSequence: $lastSampleSequence, ')
          ..write('currentSegmentIndex: $currentSegmentIndex, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs, ')
          ..write('title: $title, ')
          ..write('notes: $notes, ')
          ..write('mapSnapshotPath: $mapSnapshotPath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    type,
    status,
    startedAtEpochMs,
    endedAtEpochMs,
    startedTimeZoneId,
    elapsedDurationMs,
    movingDurationMs,
    pausedDurationMs,
    distanceMeters,
    avgPaceSecPerKm,
    elevationGainMeters,
    elevationLossMeters,
    avgHeartRateBpm,
    maxHeartRateBpm,
    hasElevationData,
    hasHeartRateData,
    sampleCount,
    lastSampleSequence,
    currentSegmentIndex,
    updatedAtEpochMs,
    title,
    notes,
    mapSnapshotPath,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActivityRow &&
          other.id == this.id &&
          other.type == this.type &&
          other.status == this.status &&
          other.startedAtEpochMs == this.startedAtEpochMs &&
          other.endedAtEpochMs == this.endedAtEpochMs &&
          other.startedTimeZoneId == this.startedTimeZoneId &&
          other.elapsedDurationMs == this.elapsedDurationMs &&
          other.movingDurationMs == this.movingDurationMs &&
          other.pausedDurationMs == this.pausedDurationMs &&
          other.distanceMeters == this.distanceMeters &&
          other.avgPaceSecPerKm == this.avgPaceSecPerKm &&
          other.elevationGainMeters == this.elevationGainMeters &&
          other.elevationLossMeters == this.elevationLossMeters &&
          other.avgHeartRateBpm == this.avgHeartRateBpm &&
          other.maxHeartRateBpm == this.maxHeartRateBpm &&
          other.hasElevationData == this.hasElevationData &&
          other.hasHeartRateData == this.hasHeartRateData &&
          other.sampleCount == this.sampleCount &&
          other.lastSampleSequence == this.lastSampleSequence &&
          other.currentSegmentIndex == this.currentSegmentIndex &&
          other.updatedAtEpochMs == this.updatedAtEpochMs &&
          other.title == this.title &&
          other.notes == this.notes &&
          other.mapSnapshotPath == this.mapSnapshotPath);
}

class ActivitiesCompanion extends UpdateCompanion<ActivityRow> {
  final Value<String> id;
  final Value<String> type;
  final Value<String> status;
  final Value<int> startedAtEpochMs;
  final Value<int?> endedAtEpochMs;
  final Value<String> startedTimeZoneId;
  final Value<int> elapsedDurationMs;
  final Value<int> movingDurationMs;
  final Value<int> pausedDurationMs;
  final Value<double> distanceMeters;
  final Value<double?> avgPaceSecPerKm;
  final Value<double?> elevationGainMeters;
  final Value<double?> elevationLossMeters;
  final Value<int?> avgHeartRateBpm;
  final Value<int?> maxHeartRateBpm;
  final Value<int> hasElevationData;
  final Value<int> hasHeartRateData;
  final Value<int> sampleCount;
  final Value<int> lastSampleSequence;
  final Value<int> currentSegmentIndex;
  final Value<int> updatedAtEpochMs;
  final Value<String?> title;
  final Value<String?> notes;
  final Value<String?> mapSnapshotPath;
  final Value<int> rowid;
  const ActivitiesCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.status = const Value.absent(),
    this.startedAtEpochMs = const Value.absent(),
    this.endedAtEpochMs = const Value.absent(),
    this.startedTimeZoneId = const Value.absent(),
    this.elapsedDurationMs = const Value.absent(),
    this.movingDurationMs = const Value.absent(),
    this.pausedDurationMs = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.avgPaceSecPerKm = const Value.absent(),
    this.elevationGainMeters = const Value.absent(),
    this.elevationLossMeters = const Value.absent(),
    this.avgHeartRateBpm = const Value.absent(),
    this.maxHeartRateBpm = const Value.absent(),
    this.hasElevationData = const Value.absent(),
    this.hasHeartRateData = const Value.absent(),
    this.sampleCount = const Value.absent(),
    this.lastSampleSequence = const Value.absent(),
    this.currentSegmentIndex = const Value.absent(),
    this.updatedAtEpochMs = const Value.absent(),
    this.title = const Value.absent(),
    this.notes = const Value.absent(),
    this.mapSnapshotPath = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ActivitiesCompanion.insert({
    required String id,
    required String type,
    required String status,
    required int startedAtEpochMs,
    this.endedAtEpochMs = const Value.absent(),
    required String startedTimeZoneId,
    required int elapsedDurationMs,
    required int movingDurationMs,
    required int pausedDurationMs,
    required double distanceMeters,
    this.avgPaceSecPerKm = const Value.absent(),
    this.elevationGainMeters = const Value.absent(),
    this.elevationLossMeters = const Value.absent(),
    this.avgHeartRateBpm = const Value.absent(),
    this.maxHeartRateBpm = const Value.absent(),
    required int hasElevationData,
    required int hasHeartRateData,
    required int sampleCount,
    required int lastSampleSequence,
    required int currentSegmentIndex,
    required int updatedAtEpochMs,
    this.title = const Value.absent(),
    this.notes = const Value.absent(),
    this.mapSnapshotPath = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       type = Value(type),
       status = Value(status),
       startedAtEpochMs = Value(startedAtEpochMs),
       startedTimeZoneId = Value(startedTimeZoneId),
       elapsedDurationMs = Value(elapsedDurationMs),
       movingDurationMs = Value(movingDurationMs),
       pausedDurationMs = Value(pausedDurationMs),
       distanceMeters = Value(distanceMeters),
       hasElevationData = Value(hasElevationData),
       hasHeartRateData = Value(hasHeartRateData),
       sampleCount = Value(sampleCount),
       lastSampleSequence = Value(lastSampleSequence),
       currentSegmentIndex = Value(currentSegmentIndex),
       updatedAtEpochMs = Value(updatedAtEpochMs);
  static Insertable<ActivityRow> custom({
    Expression<String>? id,
    Expression<String>? type,
    Expression<String>? status,
    Expression<int>? startedAtEpochMs,
    Expression<int>? endedAtEpochMs,
    Expression<String>? startedTimeZoneId,
    Expression<int>? elapsedDurationMs,
    Expression<int>? movingDurationMs,
    Expression<int>? pausedDurationMs,
    Expression<double>? distanceMeters,
    Expression<double>? avgPaceSecPerKm,
    Expression<double>? elevationGainMeters,
    Expression<double>? elevationLossMeters,
    Expression<int>? avgHeartRateBpm,
    Expression<int>? maxHeartRateBpm,
    Expression<int>? hasElevationData,
    Expression<int>? hasHeartRateData,
    Expression<int>? sampleCount,
    Expression<int>? lastSampleSequence,
    Expression<int>? currentSegmentIndex,
    Expression<int>? updatedAtEpochMs,
    Expression<String>? title,
    Expression<String>? notes,
    Expression<String>? mapSnapshotPath,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (status != null) 'status': status,
      if (startedAtEpochMs != null) 'startedAtEpochMs': startedAtEpochMs,
      if (endedAtEpochMs != null) 'endedAtEpochMs': endedAtEpochMs,
      if (startedTimeZoneId != null) 'startedTimeZoneId': startedTimeZoneId,
      if (elapsedDurationMs != null) 'elapsedDurationMs': elapsedDurationMs,
      if (movingDurationMs != null) 'movingDurationMs': movingDurationMs,
      if (pausedDurationMs != null) 'pausedDurationMs': pausedDurationMs,
      if (distanceMeters != null) 'distanceMeters': distanceMeters,
      if (avgPaceSecPerKm != null) 'avgPaceSecPerKm': avgPaceSecPerKm,
      if (elevationGainMeters != null)
        'elevationGainMeters': elevationGainMeters,
      if (elevationLossMeters != null)
        'elevationLossMeters': elevationLossMeters,
      if (avgHeartRateBpm != null) 'avgHeartRateBpm': avgHeartRateBpm,
      if (maxHeartRateBpm != null) 'maxHeartRateBpm': maxHeartRateBpm,
      if (hasElevationData != null) 'hasElevationData': hasElevationData,
      if (hasHeartRateData != null) 'hasHeartRateData': hasHeartRateData,
      if (sampleCount != null) 'sampleCount': sampleCount,
      if (lastSampleSequence != null) 'lastSampleSequence': lastSampleSequence,
      if (currentSegmentIndex != null)
        'currentSegmentIndex': currentSegmentIndex,
      if (updatedAtEpochMs != null) 'updatedAtEpochMs': updatedAtEpochMs,
      if (title != null) 'title': title,
      if (notes != null) 'notes': notes,
      if (mapSnapshotPath != null) 'mapSnapshotPath': mapSnapshotPath,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ActivitiesCompanion copyWith({
    Value<String>? id,
    Value<String>? type,
    Value<String>? status,
    Value<int>? startedAtEpochMs,
    Value<int?>? endedAtEpochMs,
    Value<String>? startedTimeZoneId,
    Value<int>? elapsedDurationMs,
    Value<int>? movingDurationMs,
    Value<int>? pausedDurationMs,
    Value<double>? distanceMeters,
    Value<double?>? avgPaceSecPerKm,
    Value<double?>? elevationGainMeters,
    Value<double?>? elevationLossMeters,
    Value<int?>? avgHeartRateBpm,
    Value<int?>? maxHeartRateBpm,
    Value<int>? hasElevationData,
    Value<int>? hasHeartRateData,
    Value<int>? sampleCount,
    Value<int>? lastSampleSequence,
    Value<int>? currentSegmentIndex,
    Value<int>? updatedAtEpochMs,
    Value<String?>? title,
    Value<String?>? notes,
    Value<String?>? mapSnapshotPath,
    Value<int>? rowid,
  }) {
    return ActivitiesCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      status: status ?? this.status,
      startedAtEpochMs: startedAtEpochMs ?? this.startedAtEpochMs,
      endedAtEpochMs: endedAtEpochMs ?? this.endedAtEpochMs,
      startedTimeZoneId: startedTimeZoneId ?? this.startedTimeZoneId,
      elapsedDurationMs: elapsedDurationMs ?? this.elapsedDurationMs,
      movingDurationMs: movingDurationMs ?? this.movingDurationMs,
      pausedDurationMs: pausedDurationMs ?? this.pausedDurationMs,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      avgPaceSecPerKm: avgPaceSecPerKm ?? this.avgPaceSecPerKm,
      elevationGainMeters: elevationGainMeters ?? this.elevationGainMeters,
      elevationLossMeters: elevationLossMeters ?? this.elevationLossMeters,
      avgHeartRateBpm: avgHeartRateBpm ?? this.avgHeartRateBpm,
      maxHeartRateBpm: maxHeartRateBpm ?? this.maxHeartRateBpm,
      hasElevationData: hasElevationData ?? this.hasElevationData,
      hasHeartRateData: hasHeartRateData ?? this.hasHeartRateData,
      sampleCount: sampleCount ?? this.sampleCount,
      lastSampleSequence: lastSampleSequence ?? this.lastSampleSequence,
      currentSegmentIndex: currentSegmentIndex ?? this.currentSegmentIndex,
      updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      mapSnapshotPath: mapSnapshotPath ?? this.mapSnapshotPath,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (startedAtEpochMs.present) {
      map['startedAtEpochMs'] = Variable<int>(startedAtEpochMs.value);
    }
    if (endedAtEpochMs.present) {
      map['endedAtEpochMs'] = Variable<int>(endedAtEpochMs.value);
    }
    if (startedTimeZoneId.present) {
      map['startedTimeZoneId'] = Variable<String>(startedTimeZoneId.value);
    }
    if (elapsedDurationMs.present) {
      map['elapsedDurationMs'] = Variable<int>(elapsedDurationMs.value);
    }
    if (movingDurationMs.present) {
      map['movingDurationMs'] = Variable<int>(movingDurationMs.value);
    }
    if (pausedDurationMs.present) {
      map['pausedDurationMs'] = Variable<int>(pausedDurationMs.value);
    }
    if (distanceMeters.present) {
      map['distanceMeters'] = Variable<double>(distanceMeters.value);
    }
    if (avgPaceSecPerKm.present) {
      map['avgPaceSecPerKm'] = Variable<double>(avgPaceSecPerKm.value);
    }
    if (elevationGainMeters.present) {
      map['elevationGainMeters'] = Variable<double>(elevationGainMeters.value);
    }
    if (elevationLossMeters.present) {
      map['elevationLossMeters'] = Variable<double>(elevationLossMeters.value);
    }
    if (avgHeartRateBpm.present) {
      map['avgHeartRateBpm'] = Variable<int>(avgHeartRateBpm.value);
    }
    if (maxHeartRateBpm.present) {
      map['maxHeartRateBpm'] = Variable<int>(maxHeartRateBpm.value);
    }
    if (hasElevationData.present) {
      map['hasElevationData'] = Variable<int>(hasElevationData.value);
    }
    if (hasHeartRateData.present) {
      map['hasHeartRateData'] = Variable<int>(hasHeartRateData.value);
    }
    if (sampleCount.present) {
      map['sampleCount'] = Variable<int>(sampleCount.value);
    }
    if (lastSampleSequence.present) {
      map['lastSampleSequence'] = Variable<int>(lastSampleSequence.value);
    }
    if (currentSegmentIndex.present) {
      map['currentSegmentIndex'] = Variable<int>(currentSegmentIndex.value);
    }
    if (updatedAtEpochMs.present) {
      map['updatedAtEpochMs'] = Variable<int>(updatedAtEpochMs.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (mapSnapshotPath.present) {
      map['mapSnapshotPath'] = Variable<String>(mapSnapshotPath.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActivitiesCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('status: $status, ')
          ..write('startedAtEpochMs: $startedAtEpochMs, ')
          ..write('endedAtEpochMs: $endedAtEpochMs, ')
          ..write('startedTimeZoneId: $startedTimeZoneId, ')
          ..write('elapsedDurationMs: $elapsedDurationMs, ')
          ..write('movingDurationMs: $movingDurationMs, ')
          ..write('pausedDurationMs: $pausedDurationMs, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('avgPaceSecPerKm: $avgPaceSecPerKm, ')
          ..write('elevationGainMeters: $elevationGainMeters, ')
          ..write('elevationLossMeters: $elevationLossMeters, ')
          ..write('avgHeartRateBpm: $avgHeartRateBpm, ')
          ..write('maxHeartRateBpm: $maxHeartRateBpm, ')
          ..write('hasElevationData: $hasElevationData, ')
          ..write('hasHeartRateData: $hasHeartRateData, ')
          ..write('sampleCount: $sampleCount, ')
          ..write('lastSampleSequence: $lastSampleSequence, ')
          ..write('currentSegmentIndex: $currentSegmentIndex, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs, ')
          ..write('title: $title, ')
          ..write('notes: $notes, ')
          ..write('mapSnapshotPath: $mapSnapshotPath, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocationSamplesTable extends LocationSamples
    with TableInfo<$LocationSamplesTable, LocationSampleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocationSamplesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _activityIdMeta = const VerificationMeta(
    'activityId',
  );
  @override
  late final GeneratedColumn<String> activityId = GeneratedColumn<String>(
    'activityId',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES activities (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sequenceMeta = const VerificationMeta(
    'sequence',
  );
  @override
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>(
    'sequence',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _segmentIndexMeta = const VerificationMeta(
    'segmentIndex',
  );
  @override
  late final GeneratedColumn<int> segmentIndex = GeneratedColumn<int>(
    'segmentIndex',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampEpochMsMeta = const VerificationMeta(
    'timestampEpochMs',
  );
  @override
  late final GeneratedColumn<int> timestampEpochMs = GeneratedColumn<int>(
    'timestampEpochMs',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _elapsedRealtimeNanosMeta =
      const VerificationMeta('elapsedRealtimeNanos');
  @override
  late final GeneratedColumn<int> elapsedRealtimeNanos = GeneratedColumn<int>(
    'elapsedRealtimeNanos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _movingElapsedMsMeta = const VerificationMeta(
    'movingElapsedMs',
  );
  @override
  late final GeneratedColumn<int> movingElapsedMs = GeneratedColumn<int>(
    'movingElapsedMs',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _altitudeMetersMeta = const VerificationMeta(
    'altitudeMeters',
  );
  @override
  late final GeneratedColumn<double> altitudeMeters = GeneratedColumn<double>(
    'altitudeMeters',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _horizontalAccuracyMetersMeta =
      const VerificationMeta('horizontalAccuracyMeters');
  @override
  late final GeneratedColumn<double> horizontalAccuracyMeters =
      GeneratedColumn<double>(
        'horizontalAccuracyMeters',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _verticalAccuracyMetersMeta =
      const VerificationMeta('verticalAccuracyMeters');
  @override
  late final GeneratedColumn<double> verticalAccuracyMeters =
      GeneratedColumn<double>(
        'verticalAccuracyMeters',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _speedMpsMeta = const VerificationMeta(
    'speedMps',
  );
  @override
  late final GeneratedColumn<double> speedMps = GeneratedColumn<double>(
    'speedMps',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bearingDegMeta = const VerificationMeta(
    'bearingDeg',
  );
  @override
  late final GeneratedColumn<double> bearingDeg = GeneratedColumn<double>(
    'bearingDeg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _distanceDeltaMetersMeta =
      const VerificationMeta('distanceDeltaMeters');
  @override
  late final GeneratedColumn<double> distanceDeltaMeters =
      GeneratedColumn<double>(
        'distanceDeltaMeters',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _cumulativeDistanceMetersMeta =
      const VerificationMeta('cumulativeDistanceMeters');
  @override
  late final GeneratedColumn<double> cumulativeDistanceMeters =
      GeneratedColumn<double>(
        'cumulativeDistanceMeters',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    activityId,
    sequence,
    segmentIndex,
    timestampEpochMs,
    elapsedRealtimeNanos,
    movingElapsedMs,
    latitude,
    longitude,
    altitudeMeters,
    horizontalAccuracyMeters,
    verticalAccuracyMeters,
    speedMps,
    bearingDeg,
    distanceDeltaMeters,
    cumulativeDistanceMeters,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'location_samples';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocationSampleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('activityId')) {
      context.handle(
        _activityIdMeta,
        activityId.isAcceptableOrUnknown(data['activityId']!, _activityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_activityIdMeta);
    }
    if (data.containsKey('sequence')) {
      context.handle(
        _sequenceMeta,
        sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta),
      );
    } else if (isInserting) {
      context.missing(_sequenceMeta);
    }
    if (data.containsKey('segmentIndex')) {
      context.handle(
        _segmentIndexMeta,
        segmentIndex.isAcceptableOrUnknown(
          data['segmentIndex']!,
          _segmentIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_segmentIndexMeta);
    }
    if (data.containsKey('timestampEpochMs')) {
      context.handle(
        _timestampEpochMsMeta,
        timestampEpochMs.isAcceptableOrUnknown(
          data['timestampEpochMs']!,
          _timestampEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timestampEpochMsMeta);
    }
    if (data.containsKey('elapsedRealtimeNanos')) {
      context.handle(
        _elapsedRealtimeNanosMeta,
        elapsedRealtimeNanos.isAcceptableOrUnknown(
          data['elapsedRealtimeNanos']!,
          _elapsedRealtimeNanosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_elapsedRealtimeNanosMeta);
    }
    if (data.containsKey('movingElapsedMs')) {
      context.handle(
        _movingElapsedMsMeta,
        movingElapsedMs.isAcceptableOrUnknown(
          data['movingElapsedMs']!,
          _movingElapsedMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_movingElapsedMsMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('altitudeMeters')) {
      context.handle(
        _altitudeMetersMeta,
        altitudeMeters.isAcceptableOrUnknown(
          data['altitudeMeters']!,
          _altitudeMetersMeta,
        ),
      );
    }
    if (data.containsKey('horizontalAccuracyMeters')) {
      context.handle(
        _horizontalAccuracyMetersMeta,
        horizontalAccuracyMeters.isAcceptableOrUnknown(
          data['horizontalAccuracyMeters']!,
          _horizontalAccuracyMetersMeta,
        ),
      );
    }
    if (data.containsKey('verticalAccuracyMeters')) {
      context.handle(
        _verticalAccuracyMetersMeta,
        verticalAccuracyMeters.isAcceptableOrUnknown(
          data['verticalAccuracyMeters']!,
          _verticalAccuracyMetersMeta,
        ),
      );
    }
    if (data.containsKey('speedMps')) {
      context.handle(
        _speedMpsMeta,
        speedMps.isAcceptableOrUnknown(data['speedMps']!, _speedMpsMeta),
      );
    }
    if (data.containsKey('bearingDeg')) {
      context.handle(
        _bearingDegMeta,
        bearingDeg.isAcceptableOrUnknown(data['bearingDeg']!, _bearingDegMeta),
      );
    }
    if (data.containsKey('distanceDeltaMeters')) {
      context.handle(
        _distanceDeltaMetersMeta,
        distanceDeltaMeters.isAcceptableOrUnknown(
          data['distanceDeltaMeters']!,
          _distanceDeltaMetersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_distanceDeltaMetersMeta);
    }
    if (data.containsKey('cumulativeDistanceMeters')) {
      context.handle(
        _cumulativeDistanceMetersMeta,
        cumulativeDistanceMeters.isAcceptableOrUnknown(
          data['cumulativeDistanceMeters']!,
          _cumulativeDistanceMetersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cumulativeDistanceMetersMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {activityId, sequence},
  ];
  @override
  LocationSampleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocationSampleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      activityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activityId'],
      )!,
      sequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sequence'],
      )!,
      segmentIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}segmentIndex'],
      )!,
      timestampEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestampEpochMs'],
      )!,
      elapsedRealtimeNanos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}elapsedRealtimeNanos'],
      )!,
      movingElapsedMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}movingElapsedMs'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      )!,
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      )!,
      altitudeMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}altitudeMeters'],
      ),
      horizontalAccuracyMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}horizontalAccuracyMeters'],
      ),
      verticalAccuracyMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}verticalAccuracyMeters'],
      ),
      speedMps: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}speedMps'],
      ),
      bearingDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bearingDeg'],
      ),
      distanceDeltaMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distanceDeltaMeters'],
      )!,
      cumulativeDistanceMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cumulativeDistanceMeters'],
      )!,
    );
  }

  @override
  $LocationSamplesTable createAlias(String alias) {
    return $LocationSamplesTable(attachedDatabase, alias);
  }
}

class LocationSampleRow extends DataClass
    implements Insertable<LocationSampleRow> {
  final int id;
  final String activityId;
  final int sequence;
  final int segmentIndex;
  final int timestampEpochMs;
  final int elapsedRealtimeNanos;
  final int movingElapsedMs;
  final double latitude;
  final double longitude;
  final double? altitudeMeters;
  final double? horizontalAccuracyMeters;
  final double? verticalAccuracyMeters;
  final double? speedMps;
  final double? bearingDeg;
  final double distanceDeltaMeters;
  final double cumulativeDistanceMeters;
  const LocationSampleRow({
    required this.id,
    required this.activityId,
    required this.sequence,
    required this.segmentIndex,
    required this.timestampEpochMs,
    required this.elapsedRealtimeNanos,
    required this.movingElapsedMs,
    required this.latitude,
    required this.longitude,
    this.altitudeMeters,
    this.horizontalAccuracyMeters,
    this.verticalAccuracyMeters,
    this.speedMps,
    this.bearingDeg,
    required this.distanceDeltaMeters,
    required this.cumulativeDistanceMeters,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['activityId'] = Variable<String>(activityId);
    map['sequence'] = Variable<int>(sequence);
    map['segmentIndex'] = Variable<int>(segmentIndex);
    map['timestampEpochMs'] = Variable<int>(timestampEpochMs);
    map['elapsedRealtimeNanos'] = Variable<int>(elapsedRealtimeNanos);
    map['movingElapsedMs'] = Variable<int>(movingElapsedMs);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    if (!nullToAbsent || altitudeMeters != null) {
      map['altitudeMeters'] = Variable<double>(altitudeMeters);
    }
    if (!nullToAbsent || horizontalAccuracyMeters != null) {
      map['horizontalAccuracyMeters'] = Variable<double>(
        horizontalAccuracyMeters,
      );
    }
    if (!nullToAbsent || verticalAccuracyMeters != null) {
      map['verticalAccuracyMeters'] = Variable<double>(verticalAccuracyMeters);
    }
    if (!nullToAbsent || speedMps != null) {
      map['speedMps'] = Variable<double>(speedMps);
    }
    if (!nullToAbsent || bearingDeg != null) {
      map['bearingDeg'] = Variable<double>(bearingDeg);
    }
    map['distanceDeltaMeters'] = Variable<double>(distanceDeltaMeters);
    map['cumulativeDistanceMeters'] = Variable<double>(
      cumulativeDistanceMeters,
    );
    return map;
  }

  LocationSamplesCompanion toCompanion(bool nullToAbsent) {
    return LocationSamplesCompanion(
      id: Value(id),
      activityId: Value(activityId),
      sequence: Value(sequence),
      segmentIndex: Value(segmentIndex),
      timestampEpochMs: Value(timestampEpochMs),
      elapsedRealtimeNanos: Value(elapsedRealtimeNanos),
      movingElapsedMs: Value(movingElapsedMs),
      latitude: Value(latitude),
      longitude: Value(longitude),
      altitudeMeters: altitudeMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(altitudeMeters),
      horizontalAccuracyMeters: horizontalAccuracyMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(horizontalAccuracyMeters),
      verticalAccuracyMeters: verticalAccuracyMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(verticalAccuracyMeters),
      speedMps: speedMps == null && nullToAbsent
          ? const Value.absent()
          : Value(speedMps),
      bearingDeg: bearingDeg == null && nullToAbsent
          ? const Value.absent()
          : Value(bearingDeg),
      distanceDeltaMeters: Value(distanceDeltaMeters),
      cumulativeDistanceMeters: Value(cumulativeDistanceMeters),
    );
  }

  factory LocationSampleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocationSampleRow(
      id: serializer.fromJson<int>(json['id']),
      activityId: serializer.fromJson<String>(json['activityId']),
      sequence: serializer.fromJson<int>(json['sequence']),
      segmentIndex: serializer.fromJson<int>(json['segmentIndex']),
      timestampEpochMs: serializer.fromJson<int>(json['timestampEpochMs']),
      elapsedRealtimeNanos: serializer.fromJson<int>(
        json['elapsedRealtimeNanos'],
      ),
      movingElapsedMs: serializer.fromJson<int>(json['movingElapsedMs']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      altitudeMeters: serializer.fromJson<double?>(json['altitudeMeters']),
      horizontalAccuracyMeters: serializer.fromJson<double?>(
        json['horizontalAccuracyMeters'],
      ),
      verticalAccuracyMeters: serializer.fromJson<double?>(
        json['verticalAccuracyMeters'],
      ),
      speedMps: serializer.fromJson<double?>(json['speedMps']),
      bearingDeg: serializer.fromJson<double?>(json['bearingDeg']),
      distanceDeltaMeters: serializer.fromJson<double>(
        json['distanceDeltaMeters'],
      ),
      cumulativeDistanceMeters: serializer.fromJson<double>(
        json['cumulativeDistanceMeters'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'activityId': serializer.toJson<String>(activityId),
      'sequence': serializer.toJson<int>(sequence),
      'segmentIndex': serializer.toJson<int>(segmentIndex),
      'timestampEpochMs': serializer.toJson<int>(timestampEpochMs),
      'elapsedRealtimeNanos': serializer.toJson<int>(elapsedRealtimeNanos),
      'movingElapsedMs': serializer.toJson<int>(movingElapsedMs),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'altitudeMeters': serializer.toJson<double?>(altitudeMeters),
      'horizontalAccuracyMeters': serializer.toJson<double?>(
        horizontalAccuracyMeters,
      ),
      'verticalAccuracyMeters': serializer.toJson<double?>(
        verticalAccuracyMeters,
      ),
      'speedMps': serializer.toJson<double?>(speedMps),
      'bearingDeg': serializer.toJson<double?>(bearingDeg),
      'distanceDeltaMeters': serializer.toJson<double>(distanceDeltaMeters),
      'cumulativeDistanceMeters': serializer.toJson<double>(
        cumulativeDistanceMeters,
      ),
    };
  }

  LocationSampleRow copyWith({
    int? id,
    String? activityId,
    int? sequence,
    int? segmentIndex,
    int? timestampEpochMs,
    int? elapsedRealtimeNanos,
    int? movingElapsedMs,
    double? latitude,
    double? longitude,
    Value<double?> altitudeMeters = const Value.absent(),
    Value<double?> horizontalAccuracyMeters = const Value.absent(),
    Value<double?> verticalAccuracyMeters = const Value.absent(),
    Value<double?> speedMps = const Value.absent(),
    Value<double?> bearingDeg = const Value.absent(),
    double? distanceDeltaMeters,
    double? cumulativeDistanceMeters,
  }) => LocationSampleRow(
    id: id ?? this.id,
    activityId: activityId ?? this.activityId,
    sequence: sequence ?? this.sequence,
    segmentIndex: segmentIndex ?? this.segmentIndex,
    timestampEpochMs: timestampEpochMs ?? this.timestampEpochMs,
    elapsedRealtimeNanos: elapsedRealtimeNanos ?? this.elapsedRealtimeNanos,
    movingElapsedMs: movingElapsedMs ?? this.movingElapsedMs,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    altitudeMeters: altitudeMeters.present
        ? altitudeMeters.value
        : this.altitudeMeters,
    horizontalAccuracyMeters: horizontalAccuracyMeters.present
        ? horizontalAccuracyMeters.value
        : this.horizontalAccuracyMeters,
    verticalAccuracyMeters: verticalAccuracyMeters.present
        ? verticalAccuracyMeters.value
        : this.verticalAccuracyMeters,
    speedMps: speedMps.present ? speedMps.value : this.speedMps,
    bearingDeg: bearingDeg.present ? bearingDeg.value : this.bearingDeg,
    distanceDeltaMeters: distanceDeltaMeters ?? this.distanceDeltaMeters,
    cumulativeDistanceMeters:
        cumulativeDistanceMeters ?? this.cumulativeDistanceMeters,
  );
  LocationSampleRow copyWithCompanion(LocationSamplesCompanion data) {
    return LocationSampleRow(
      id: data.id.present ? data.id.value : this.id,
      activityId: data.activityId.present
          ? data.activityId.value
          : this.activityId,
      sequence: data.sequence.present ? data.sequence.value : this.sequence,
      segmentIndex: data.segmentIndex.present
          ? data.segmentIndex.value
          : this.segmentIndex,
      timestampEpochMs: data.timestampEpochMs.present
          ? data.timestampEpochMs.value
          : this.timestampEpochMs,
      elapsedRealtimeNanos: data.elapsedRealtimeNanos.present
          ? data.elapsedRealtimeNanos.value
          : this.elapsedRealtimeNanos,
      movingElapsedMs: data.movingElapsedMs.present
          ? data.movingElapsedMs.value
          : this.movingElapsedMs,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      altitudeMeters: data.altitudeMeters.present
          ? data.altitudeMeters.value
          : this.altitudeMeters,
      horizontalAccuracyMeters: data.horizontalAccuracyMeters.present
          ? data.horizontalAccuracyMeters.value
          : this.horizontalAccuracyMeters,
      verticalAccuracyMeters: data.verticalAccuracyMeters.present
          ? data.verticalAccuracyMeters.value
          : this.verticalAccuracyMeters,
      speedMps: data.speedMps.present ? data.speedMps.value : this.speedMps,
      bearingDeg: data.bearingDeg.present
          ? data.bearingDeg.value
          : this.bearingDeg,
      distanceDeltaMeters: data.distanceDeltaMeters.present
          ? data.distanceDeltaMeters.value
          : this.distanceDeltaMeters,
      cumulativeDistanceMeters: data.cumulativeDistanceMeters.present
          ? data.cumulativeDistanceMeters.value
          : this.cumulativeDistanceMeters,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocationSampleRow(')
          ..write('id: $id, ')
          ..write('activityId: $activityId, ')
          ..write('sequence: $sequence, ')
          ..write('segmentIndex: $segmentIndex, ')
          ..write('timestampEpochMs: $timestampEpochMs, ')
          ..write('elapsedRealtimeNanos: $elapsedRealtimeNanos, ')
          ..write('movingElapsedMs: $movingElapsedMs, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('altitudeMeters: $altitudeMeters, ')
          ..write('horizontalAccuracyMeters: $horizontalAccuracyMeters, ')
          ..write('verticalAccuracyMeters: $verticalAccuracyMeters, ')
          ..write('speedMps: $speedMps, ')
          ..write('bearingDeg: $bearingDeg, ')
          ..write('distanceDeltaMeters: $distanceDeltaMeters, ')
          ..write('cumulativeDistanceMeters: $cumulativeDistanceMeters')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    activityId,
    sequence,
    segmentIndex,
    timestampEpochMs,
    elapsedRealtimeNanos,
    movingElapsedMs,
    latitude,
    longitude,
    altitudeMeters,
    horizontalAccuracyMeters,
    verticalAccuracyMeters,
    speedMps,
    bearingDeg,
    distanceDeltaMeters,
    cumulativeDistanceMeters,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocationSampleRow &&
          other.id == this.id &&
          other.activityId == this.activityId &&
          other.sequence == this.sequence &&
          other.segmentIndex == this.segmentIndex &&
          other.timestampEpochMs == this.timestampEpochMs &&
          other.elapsedRealtimeNanos == this.elapsedRealtimeNanos &&
          other.movingElapsedMs == this.movingElapsedMs &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.altitudeMeters == this.altitudeMeters &&
          other.horizontalAccuracyMeters == this.horizontalAccuracyMeters &&
          other.verticalAccuracyMeters == this.verticalAccuracyMeters &&
          other.speedMps == this.speedMps &&
          other.bearingDeg == this.bearingDeg &&
          other.distanceDeltaMeters == this.distanceDeltaMeters &&
          other.cumulativeDistanceMeters == this.cumulativeDistanceMeters);
}

class LocationSamplesCompanion extends UpdateCompanion<LocationSampleRow> {
  final Value<int> id;
  final Value<String> activityId;
  final Value<int> sequence;
  final Value<int> segmentIndex;
  final Value<int> timestampEpochMs;
  final Value<int> elapsedRealtimeNanos;
  final Value<int> movingElapsedMs;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<double?> altitudeMeters;
  final Value<double?> horizontalAccuracyMeters;
  final Value<double?> verticalAccuracyMeters;
  final Value<double?> speedMps;
  final Value<double?> bearingDeg;
  final Value<double> distanceDeltaMeters;
  final Value<double> cumulativeDistanceMeters;
  const LocationSamplesCompanion({
    this.id = const Value.absent(),
    this.activityId = const Value.absent(),
    this.sequence = const Value.absent(),
    this.segmentIndex = const Value.absent(),
    this.timestampEpochMs = const Value.absent(),
    this.elapsedRealtimeNanos = const Value.absent(),
    this.movingElapsedMs = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.altitudeMeters = const Value.absent(),
    this.horizontalAccuracyMeters = const Value.absent(),
    this.verticalAccuracyMeters = const Value.absent(),
    this.speedMps = const Value.absent(),
    this.bearingDeg = const Value.absent(),
    this.distanceDeltaMeters = const Value.absent(),
    this.cumulativeDistanceMeters = const Value.absent(),
  });
  LocationSamplesCompanion.insert({
    this.id = const Value.absent(),
    required String activityId,
    required int sequence,
    required int segmentIndex,
    required int timestampEpochMs,
    required int elapsedRealtimeNanos,
    required int movingElapsedMs,
    required double latitude,
    required double longitude,
    this.altitudeMeters = const Value.absent(),
    this.horizontalAccuracyMeters = const Value.absent(),
    this.verticalAccuracyMeters = const Value.absent(),
    this.speedMps = const Value.absent(),
    this.bearingDeg = const Value.absent(),
    required double distanceDeltaMeters,
    required double cumulativeDistanceMeters,
  }) : activityId = Value(activityId),
       sequence = Value(sequence),
       segmentIndex = Value(segmentIndex),
       timestampEpochMs = Value(timestampEpochMs),
       elapsedRealtimeNanos = Value(elapsedRealtimeNanos),
       movingElapsedMs = Value(movingElapsedMs),
       latitude = Value(latitude),
       longitude = Value(longitude),
       distanceDeltaMeters = Value(distanceDeltaMeters),
       cumulativeDistanceMeters = Value(cumulativeDistanceMeters);
  static Insertable<LocationSampleRow> custom({
    Expression<int>? id,
    Expression<String>? activityId,
    Expression<int>? sequence,
    Expression<int>? segmentIndex,
    Expression<int>? timestampEpochMs,
    Expression<int>? elapsedRealtimeNanos,
    Expression<int>? movingElapsedMs,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<double>? altitudeMeters,
    Expression<double>? horizontalAccuracyMeters,
    Expression<double>? verticalAccuracyMeters,
    Expression<double>? speedMps,
    Expression<double>? bearingDeg,
    Expression<double>? distanceDeltaMeters,
    Expression<double>? cumulativeDistanceMeters,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (activityId != null) 'activityId': activityId,
      if (sequence != null) 'sequence': sequence,
      if (segmentIndex != null) 'segmentIndex': segmentIndex,
      if (timestampEpochMs != null) 'timestampEpochMs': timestampEpochMs,
      if (elapsedRealtimeNanos != null)
        'elapsedRealtimeNanos': elapsedRealtimeNanos,
      if (movingElapsedMs != null) 'movingElapsedMs': movingElapsedMs,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (altitudeMeters != null) 'altitudeMeters': altitudeMeters,
      if (horizontalAccuracyMeters != null)
        'horizontalAccuracyMeters': horizontalAccuracyMeters,
      if (verticalAccuracyMeters != null)
        'verticalAccuracyMeters': verticalAccuracyMeters,
      if (speedMps != null) 'speedMps': speedMps,
      if (bearingDeg != null) 'bearingDeg': bearingDeg,
      if (distanceDeltaMeters != null)
        'distanceDeltaMeters': distanceDeltaMeters,
      if (cumulativeDistanceMeters != null)
        'cumulativeDistanceMeters': cumulativeDistanceMeters,
    });
  }

  LocationSamplesCompanion copyWith({
    Value<int>? id,
    Value<String>? activityId,
    Value<int>? sequence,
    Value<int>? segmentIndex,
    Value<int>? timestampEpochMs,
    Value<int>? elapsedRealtimeNanos,
    Value<int>? movingElapsedMs,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<double?>? altitudeMeters,
    Value<double?>? horizontalAccuracyMeters,
    Value<double?>? verticalAccuracyMeters,
    Value<double?>? speedMps,
    Value<double?>? bearingDeg,
    Value<double>? distanceDeltaMeters,
    Value<double>? cumulativeDistanceMeters,
  }) {
    return LocationSamplesCompanion(
      id: id ?? this.id,
      activityId: activityId ?? this.activityId,
      sequence: sequence ?? this.sequence,
      segmentIndex: segmentIndex ?? this.segmentIndex,
      timestampEpochMs: timestampEpochMs ?? this.timestampEpochMs,
      elapsedRealtimeNanos: elapsedRealtimeNanos ?? this.elapsedRealtimeNanos,
      movingElapsedMs: movingElapsedMs ?? this.movingElapsedMs,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      altitudeMeters: altitudeMeters ?? this.altitudeMeters,
      horizontalAccuracyMeters:
          horizontalAccuracyMeters ?? this.horizontalAccuracyMeters,
      verticalAccuracyMeters:
          verticalAccuracyMeters ?? this.verticalAccuracyMeters,
      speedMps: speedMps ?? this.speedMps,
      bearingDeg: bearingDeg ?? this.bearingDeg,
      distanceDeltaMeters: distanceDeltaMeters ?? this.distanceDeltaMeters,
      cumulativeDistanceMeters:
          cumulativeDistanceMeters ?? this.cumulativeDistanceMeters,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (activityId.present) {
      map['activityId'] = Variable<String>(activityId.value);
    }
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    if (segmentIndex.present) {
      map['segmentIndex'] = Variable<int>(segmentIndex.value);
    }
    if (timestampEpochMs.present) {
      map['timestampEpochMs'] = Variable<int>(timestampEpochMs.value);
    }
    if (elapsedRealtimeNanos.present) {
      map['elapsedRealtimeNanos'] = Variable<int>(elapsedRealtimeNanos.value);
    }
    if (movingElapsedMs.present) {
      map['movingElapsedMs'] = Variable<int>(movingElapsedMs.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (altitudeMeters.present) {
      map['altitudeMeters'] = Variable<double>(altitudeMeters.value);
    }
    if (horizontalAccuracyMeters.present) {
      map['horizontalAccuracyMeters'] = Variable<double>(
        horizontalAccuracyMeters.value,
      );
    }
    if (verticalAccuracyMeters.present) {
      map['verticalAccuracyMeters'] = Variable<double>(
        verticalAccuracyMeters.value,
      );
    }
    if (speedMps.present) {
      map['speedMps'] = Variable<double>(speedMps.value);
    }
    if (bearingDeg.present) {
      map['bearingDeg'] = Variable<double>(bearingDeg.value);
    }
    if (distanceDeltaMeters.present) {
      map['distanceDeltaMeters'] = Variable<double>(distanceDeltaMeters.value);
    }
    if (cumulativeDistanceMeters.present) {
      map['cumulativeDistanceMeters'] = Variable<double>(
        cumulativeDistanceMeters.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocationSamplesCompanion(')
          ..write('id: $id, ')
          ..write('activityId: $activityId, ')
          ..write('sequence: $sequence, ')
          ..write('segmentIndex: $segmentIndex, ')
          ..write('timestampEpochMs: $timestampEpochMs, ')
          ..write('elapsedRealtimeNanos: $elapsedRealtimeNanos, ')
          ..write('movingElapsedMs: $movingElapsedMs, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('altitudeMeters: $altitudeMeters, ')
          ..write('horizontalAccuracyMeters: $horizontalAccuracyMeters, ')
          ..write('verticalAccuracyMeters: $verticalAccuracyMeters, ')
          ..write('speedMps: $speedMps, ')
          ..write('bearingDeg: $bearingDeg, ')
          ..write('distanceDeltaMeters: $distanceDeltaMeters, ')
          ..write('cumulativeDistanceMeters: $cumulativeDistanceMeters')
          ..write(')'))
        .toString();
  }
}

class $HeartRateSamplesTable extends HeartRateSamples
    with TableInfo<$HeartRateSamplesTable, HeartRateSampleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HeartRateSamplesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _activityIdMeta = const VerificationMeta(
    'activityId',
  );
  @override
  late final GeneratedColumn<String> activityId = GeneratedColumn<String>(
    'activityId',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES activities (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _timestampEpochMsMeta = const VerificationMeta(
    'timestampEpochMs',
  );
  @override
  late final GeneratedColumn<int> timestampEpochMs = GeneratedColumn<int>(
    'timestampEpochMs',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bpmMeta = const VerificationMeta('bpm');
  @override
  late final GeneratedColumn<int> bpm = GeneratedColumn<int>(
    'bpm',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, activityId, timestampEpochMs, bpm];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'heart_rate_samples';
  @override
  VerificationContext validateIntegrity(
    Insertable<HeartRateSampleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('activityId')) {
      context.handle(
        _activityIdMeta,
        activityId.isAcceptableOrUnknown(data['activityId']!, _activityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_activityIdMeta);
    }
    if (data.containsKey('timestampEpochMs')) {
      context.handle(
        _timestampEpochMsMeta,
        timestampEpochMs.isAcceptableOrUnknown(
          data['timestampEpochMs']!,
          _timestampEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timestampEpochMsMeta);
    }
    if (data.containsKey('bpm')) {
      context.handle(
        _bpmMeta,
        bpm.isAcceptableOrUnknown(data['bpm']!, _bpmMeta),
      );
    } else if (isInserting) {
      context.missing(_bpmMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HeartRateSampleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HeartRateSampleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      activityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activityId'],
      )!,
      timestampEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestampEpochMs'],
      )!,
      bpm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bpm'],
      )!,
    );
  }

  @override
  $HeartRateSamplesTable createAlias(String alias) {
    return $HeartRateSamplesTable(attachedDatabase, alias);
  }
}

class HeartRateSampleRow extends DataClass
    implements Insertable<HeartRateSampleRow> {
  final int id;
  final String activityId;
  final int timestampEpochMs;
  final int bpm;
  const HeartRateSampleRow({
    required this.id,
    required this.activityId,
    required this.timestampEpochMs,
    required this.bpm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['activityId'] = Variable<String>(activityId);
    map['timestampEpochMs'] = Variable<int>(timestampEpochMs);
    map['bpm'] = Variable<int>(bpm);
    return map;
  }

  HeartRateSamplesCompanion toCompanion(bool nullToAbsent) {
    return HeartRateSamplesCompanion(
      id: Value(id),
      activityId: Value(activityId),
      timestampEpochMs: Value(timestampEpochMs),
      bpm: Value(bpm),
    );
  }

  factory HeartRateSampleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HeartRateSampleRow(
      id: serializer.fromJson<int>(json['id']),
      activityId: serializer.fromJson<String>(json['activityId']),
      timestampEpochMs: serializer.fromJson<int>(json['timestampEpochMs']),
      bpm: serializer.fromJson<int>(json['bpm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'activityId': serializer.toJson<String>(activityId),
      'timestampEpochMs': serializer.toJson<int>(timestampEpochMs),
      'bpm': serializer.toJson<int>(bpm),
    };
  }

  HeartRateSampleRow copyWith({
    int? id,
    String? activityId,
    int? timestampEpochMs,
    int? bpm,
  }) => HeartRateSampleRow(
    id: id ?? this.id,
    activityId: activityId ?? this.activityId,
    timestampEpochMs: timestampEpochMs ?? this.timestampEpochMs,
    bpm: bpm ?? this.bpm,
  );
  HeartRateSampleRow copyWithCompanion(HeartRateSamplesCompanion data) {
    return HeartRateSampleRow(
      id: data.id.present ? data.id.value : this.id,
      activityId: data.activityId.present
          ? data.activityId.value
          : this.activityId,
      timestampEpochMs: data.timestampEpochMs.present
          ? data.timestampEpochMs.value
          : this.timestampEpochMs,
      bpm: data.bpm.present ? data.bpm.value : this.bpm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HeartRateSampleRow(')
          ..write('id: $id, ')
          ..write('activityId: $activityId, ')
          ..write('timestampEpochMs: $timestampEpochMs, ')
          ..write('bpm: $bpm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, activityId, timestampEpochMs, bpm);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HeartRateSampleRow &&
          other.id == this.id &&
          other.activityId == this.activityId &&
          other.timestampEpochMs == this.timestampEpochMs &&
          other.bpm == this.bpm);
}

class HeartRateSamplesCompanion extends UpdateCompanion<HeartRateSampleRow> {
  final Value<int> id;
  final Value<String> activityId;
  final Value<int> timestampEpochMs;
  final Value<int> bpm;
  const HeartRateSamplesCompanion({
    this.id = const Value.absent(),
    this.activityId = const Value.absent(),
    this.timestampEpochMs = const Value.absent(),
    this.bpm = const Value.absent(),
  });
  HeartRateSamplesCompanion.insert({
    this.id = const Value.absent(),
    required String activityId,
    required int timestampEpochMs,
    required int bpm,
  }) : activityId = Value(activityId),
       timestampEpochMs = Value(timestampEpochMs),
       bpm = Value(bpm);
  static Insertable<HeartRateSampleRow> custom({
    Expression<int>? id,
    Expression<String>? activityId,
    Expression<int>? timestampEpochMs,
    Expression<int>? bpm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (activityId != null) 'activityId': activityId,
      if (timestampEpochMs != null) 'timestampEpochMs': timestampEpochMs,
      if (bpm != null) 'bpm': bpm,
    });
  }

  HeartRateSamplesCompanion copyWith({
    Value<int>? id,
    Value<String>? activityId,
    Value<int>? timestampEpochMs,
    Value<int>? bpm,
  }) {
    return HeartRateSamplesCompanion(
      id: id ?? this.id,
      activityId: activityId ?? this.activityId,
      timestampEpochMs: timestampEpochMs ?? this.timestampEpochMs,
      bpm: bpm ?? this.bpm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (activityId.present) {
      map['activityId'] = Variable<String>(activityId.value);
    }
    if (timestampEpochMs.present) {
      map['timestampEpochMs'] = Variable<int>(timestampEpochMs.value);
    }
    if (bpm.present) {
      map['bpm'] = Variable<int>(bpm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HeartRateSamplesCompanion(')
          ..write('id: $id, ')
          ..write('activityId: $activityId, ')
          ..write('timestampEpochMs: $timestampEpochMs, ')
          ..write('bpm: $bpm')
          ..write(')'))
        .toString();
  }
}

class $PauseIntervalsTable extends PauseIntervals
    with TableInfo<$PauseIntervalsTable, PauseIntervalRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PauseIntervalsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _activityIdMeta = const VerificationMeta(
    'activityId',
  );
  @override
  late final GeneratedColumn<String> activityId = GeneratedColumn<String>(
    'activityId',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES activities (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _pausedAtEpochMsMeta = const VerificationMeta(
    'pausedAtEpochMs',
  );
  @override
  late final GeneratedColumn<int> pausedAtEpochMs = GeneratedColumn<int>(
    'pausedAtEpochMs',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resumedAtEpochMsMeta = const VerificationMeta(
    'resumedAtEpochMs',
  );
  @override
  late final GeneratedColumn<int> resumedAtEpochMs = GeneratedColumn<int>(
    'resumedAtEpochMs',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    activityId,
    pausedAtEpochMs,
    resumedAtEpochMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pause_intervals';
  @override
  VerificationContext validateIntegrity(
    Insertable<PauseIntervalRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('activityId')) {
      context.handle(
        _activityIdMeta,
        activityId.isAcceptableOrUnknown(data['activityId']!, _activityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_activityIdMeta);
    }
    if (data.containsKey('pausedAtEpochMs')) {
      context.handle(
        _pausedAtEpochMsMeta,
        pausedAtEpochMs.isAcceptableOrUnknown(
          data['pausedAtEpochMs']!,
          _pausedAtEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pausedAtEpochMsMeta);
    }
    if (data.containsKey('resumedAtEpochMs')) {
      context.handle(
        _resumedAtEpochMsMeta,
        resumedAtEpochMs.isAcceptableOrUnknown(
          data['resumedAtEpochMs']!,
          _resumedAtEpochMsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PauseIntervalRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PauseIntervalRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      activityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activityId'],
      )!,
      pausedAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pausedAtEpochMs'],
      )!,
      resumedAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}resumedAtEpochMs'],
      ),
    );
  }

  @override
  $PauseIntervalsTable createAlias(String alias) {
    return $PauseIntervalsTable(attachedDatabase, alias);
  }
}

class PauseIntervalRow extends DataClass
    implements Insertable<PauseIntervalRow> {
  final int id;
  final String activityId;
  final int pausedAtEpochMs;
  final int? resumedAtEpochMs;
  const PauseIntervalRow({
    required this.id,
    required this.activityId,
    required this.pausedAtEpochMs,
    this.resumedAtEpochMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['activityId'] = Variable<String>(activityId);
    map['pausedAtEpochMs'] = Variable<int>(pausedAtEpochMs);
    if (!nullToAbsent || resumedAtEpochMs != null) {
      map['resumedAtEpochMs'] = Variable<int>(resumedAtEpochMs);
    }
    return map;
  }

  PauseIntervalsCompanion toCompanion(bool nullToAbsent) {
    return PauseIntervalsCompanion(
      id: Value(id),
      activityId: Value(activityId),
      pausedAtEpochMs: Value(pausedAtEpochMs),
      resumedAtEpochMs: resumedAtEpochMs == null && nullToAbsent
          ? const Value.absent()
          : Value(resumedAtEpochMs),
    );
  }

  factory PauseIntervalRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PauseIntervalRow(
      id: serializer.fromJson<int>(json['id']),
      activityId: serializer.fromJson<String>(json['activityId']),
      pausedAtEpochMs: serializer.fromJson<int>(json['pausedAtEpochMs']),
      resumedAtEpochMs: serializer.fromJson<int?>(json['resumedAtEpochMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'activityId': serializer.toJson<String>(activityId),
      'pausedAtEpochMs': serializer.toJson<int>(pausedAtEpochMs),
      'resumedAtEpochMs': serializer.toJson<int?>(resumedAtEpochMs),
    };
  }

  PauseIntervalRow copyWith({
    int? id,
    String? activityId,
    int? pausedAtEpochMs,
    Value<int?> resumedAtEpochMs = const Value.absent(),
  }) => PauseIntervalRow(
    id: id ?? this.id,
    activityId: activityId ?? this.activityId,
    pausedAtEpochMs: pausedAtEpochMs ?? this.pausedAtEpochMs,
    resumedAtEpochMs: resumedAtEpochMs.present
        ? resumedAtEpochMs.value
        : this.resumedAtEpochMs,
  );
  PauseIntervalRow copyWithCompanion(PauseIntervalsCompanion data) {
    return PauseIntervalRow(
      id: data.id.present ? data.id.value : this.id,
      activityId: data.activityId.present
          ? data.activityId.value
          : this.activityId,
      pausedAtEpochMs: data.pausedAtEpochMs.present
          ? data.pausedAtEpochMs.value
          : this.pausedAtEpochMs,
      resumedAtEpochMs: data.resumedAtEpochMs.present
          ? data.resumedAtEpochMs.value
          : this.resumedAtEpochMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PauseIntervalRow(')
          ..write('id: $id, ')
          ..write('activityId: $activityId, ')
          ..write('pausedAtEpochMs: $pausedAtEpochMs, ')
          ..write('resumedAtEpochMs: $resumedAtEpochMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, activityId, pausedAtEpochMs, resumedAtEpochMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PauseIntervalRow &&
          other.id == this.id &&
          other.activityId == this.activityId &&
          other.pausedAtEpochMs == this.pausedAtEpochMs &&
          other.resumedAtEpochMs == this.resumedAtEpochMs);
}

class PauseIntervalsCompanion extends UpdateCompanion<PauseIntervalRow> {
  final Value<int> id;
  final Value<String> activityId;
  final Value<int> pausedAtEpochMs;
  final Value<int?> resumedAtEpochMs;
  const PauseIntervalsCompanion({
    this.id = const Value.absent(),
    this.activityId = const Value.absent(),
    this.pausedAtEpochMs = const Value.absent(),
    this.resumedAtEpochMs = const Value.absent(),
  });
  PauseIntervalsCompanion.insert({
    this.id = const Value.absent(),
    required String activityId,
    required int pausedAtEpochMs,
    this.resumedAtEpochMs = const Value.absent(),
  }) : activityId = Value(activityId),
       pausedAtEpochMs = Value(pausedAtEpochMs);
  static Insertable<PauseIntervalRow> custom({
    Expression<int>? id,
    Expression<String>? activityId,
    Expression<int>? pausedAtEpochMs,
    Expression<int>? resumedAtEpochMs,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (activityId != null) 'activityId': activityId,
      if (pausedAtEpochMs != null) 'pausedAtEpochMs': pausedAtEpochMs,
      if (resumedAtEpochMs != null) 'resumedAtEpochMs': resumedAtEpochMs,
    });
  }

  PauseIntervalsCompanion copyWith({
    Value<int>? id,
    Value<String>? activityId,
    Value<int>? pausedAtEpochMs,
    Value<int?>? resumedAtEpochMs,
  }) {
    return PauseIntervalsCompanion(
      id: id ?? this.id,
      activityId: activityId ?? this.activityId,
      pausedAtEpochMs: pausedAtEpochMs ?? this.pausedAtEpochMs,
      resumedAtEpochMs: resumedAtEpochMs ?? this.resumedAtEpochMs,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (activityId.present) {
      map['activityId'] = Variable<String>(activityId.value);
    }
    if (pausedAtEpochMs.present) {
      map['pausedAtEpochMs'] = Variable<int>(pausedAtEpochMs.value);
    }
    if (resumedAtEpochMs.present) {
      map['resumedAtEpochMs'] = Variable<int>(resumedAtEpochMs.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PauseIntervalsCompanion(')
          ..write('id: $id, ')
          ..write('activityId: $activityId, ')
          ..write('pausedAtEpochMs: $pausedAtEpochMs, ')
          ..write('resumedAtEpochMs: $resumedAtEpochMs')
          ..write(')'))
        .toString();
  }
}

abstract class _$ActivityDatabase extends GeneratedDatabase {
  _$ActivityDatabase(QueryExecutor e) : super(e);
  $ActivityDatabaseManager get managers => $ActivityDatabaseManager(this);
  late final $ActivitiesTable activities = $ActivitiesTable(this);
  late final $LocationSamplesTable locationSamples = $LocationSamplesTable(
    this,
  );
  late final $HeartRateSamplesTable heartRateSamples = $HeartRateSamplesTable(
    this,
  );
  late final $PauseIntervalsTable pauseIntervals = $PauseIntervalsTable(this);
  late final Index idxActivitiesStatusStarted = Index(
    'idx_activities_status_started',
    'CREATE INDEX idx_activities_status_started ON activities (status, startedAtEpochMs)',
  );
  late final Index idxActivitiesOneActiveSession = Index(
    'idx_activities_one_active_session',
    'CREATE UNIQUE INDEX idx_activities_one_active_session ON activities ((CASE WHEN status IN (\'RECORDING\', \'PAUSED\') THEN 1 END))',
  );
  late final Index idxHeartRateActivityTimestamp = Index(
    'idx_heart_rate_activity_timestamp',
    'CREATE INDEX idx_heart_rate_activity_timestamp ON heart_rate_samples (activityId, timestampEpochMs)',
  );
  late final Index idxPauseActivityPausedAt = Index(
    'idx_pause_activity_paused_at',
    'CREATE INDEX idx_pause_activity_paused_at ON pause_intervals (activityId, pausedAtEpochMs)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    activities,
    locationSamples,
    heartRateSamples,
    pauseIntervals,
    idxActivitiesStatusStarted,
    idxActivitiesOneActiveSession,
    idxHeartRateActivityTimestamp,
    idxPauseActivityPausedAt,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'activities',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('location_samples', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'activities',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('heart_rate_samples', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'activities',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('pause_intervals', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ActivitiesTableCreateCompanionBuilder = ActivitiesCompanion Function({
  required String id,
  required String type,
  required String status,
  required int startedAtEpochMs,
  Value<int?> endedAtEpochMs,
  required String startedTimeZoneId,
  required int elapsedDurationMs,
  required int movingDurationMs,
  required int pausedDurationMs,
  required double distanceMeters,
  Value<double?> avgPaceSecPerKm,
  Value<double?> elevationGainMeters,
  Value<double?> elevationLossMeters,
  Value<int?> avgHeartRateBpm,
  Value<int?> maxHeartRateBpm,
  required int hasElevationData,
  required int hasHeartRateData,
  required int sampleCount,
  required int lastSampleSequence,
  required int currentSegmentIndex,
  required int updatedAtEpochMs,
  Value<String?> title,
  Value<String?> notes,
  Value<String?> mapSnapshotPath,
  Value<int> rowid,
});
typedef $$ActivitiesTableUpdateCompanionBuilder = ActivitiesCompanion Function({
  Value<String> id,
  Value<String> type,
  Value<String> status,
  Value<int> startedAtEpochMs,
  Value<int?> endedAtEpochMs,
  Value<String> startedTimeZoneId,
  Value<int> elapsedDurationMs,
  Value<int> movingDurationMs,
  Value<int> pausedDurationMs,
  Value<double> distanceMeters,
  Value<double?> avgPaceSecPerKm,
  Value<double?> elevationGainMeters,
  Value<double?> elevationLossMeters,
  Value<int?> avgHeartRateBpm,
  Value<int?> maxHeartRateBpm,
  Value<int> hasElevationData,
  Value<int> hasHeartRateData,
  Value<int> sampleCount,
  Value<int> lastSampleSequence,
  Value<int> currentSegmentIndex,
  Value<int> updatedAtEpochMs,
  Value<String?> title,
  Value<String?> notes,
  Value<String?> mapSnapshotPath,
  Value<int> rowid,
});

final class $$ActivitiesTableReferences
    extends BaseReferences<_$ActivityDatabase, $ActivitiesTable, ActivityRow> {
  $$ActivitiesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LocationSamplesTable, List<LocationSampleRow>>
  _locationSamplesRefsTable(_$ActivityDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.locationSamples,
        aliasName: 'activities__id__location_samples__activityId',
      );

  $$LocationSamplesTableProcessedTableManager get locationSamplesRefs {
    final manager = $$LocationSamplesTableTableManager(
      $_db,
      $_db.locationSamples,
    ).filter((f) => f.activityId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _locationSamplesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$HeartRateSamplesTable, List<HeartRateSampleRow>>
  _heartRateSamplesRefsTable(_$ActivityDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.heartRateSamples,
        aliasName: 'activities__id__heart_rate_samples__activityId',
      );

  $$HeartRateSamplesTableProcessedTableManager get heartRateSamplesRefs {
    final manager = $$HeartRateSamplesTableTableManager(
      $_db,
      $_db.heartRateSamples,
    ).filter((f) => f.activityId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _heartRateSamplesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PauseIntervalsTable, List<PauseIntervalRow>>
  _pauseIntervalsRefsTable(_$ActivityDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.pauseIntervals,
        aliasName: 'activities__id__pause_intervals__activityId',
      );

  $$PauseIntervalsTableProcessedTableManager get pauseIntervalsRefs {
    final manager = $$PauseIntervalsTableTableManager(
      $_db,
      $_db.pauseIntervals,
    ).filter((f) => f.activityId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pauseIntervalsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ActivitiesTableFilterComposer
    extends Composer<_$ActivityDatabase, $ActivitiesTable> {
  $$ActivitiesTableFilterComposer({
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

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startedAtEpochMs => $composableBuilder(
    column: $table.startedAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endedAtEpochMs => $composableBuilder(
    column: $table.endedAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startedTimeZoneId => $composableBuilder(
    column: $table.startedTimeZoneId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get elapsedDurationMs => $composableBuilder(
    column: $table.elapsedDurationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get movingDurationMs => $composableBuilder(
    column: $table.movingDurationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pausedDurationMs => $composableBuilder(
    column: $table.pausedDurationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get avgPaceSecPerKm => $composableBuilder(
    column: $table.avgPaceSecPerKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get elevationGainMeters => $composableBuilder(
    column: $table.elevationGainMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get elevationLossMeters => $composableBuilder(
    column: $table.elevationLossMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get avgHeartRateBpm => $composableBuilder(
    column: $table.avgHeartRateBpm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxHeartRateBpm => $composableBuilder(
    column: $table.maxHeartRateBpm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hasElevationData => $composableBuilder(
    column: $table.hasElevationData,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hasHeartRateData => $composableBuilder(
    column: $table.hasHeartRateData,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sampleCount => $composableBuilder(
    column: $table.sampleCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastSampleSequence => $composableBuilder(
    column: $table.lastSampleSequence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentSegmentIndex => $composableBuilder(
    column: $table.currentSegmentIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mapSnapshotPath => $composableBuilder(
    column: $table.mapSnapshotPath,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> locationSamplesRefs(
    Expression<bool> Function($$LocationSamplesTableFilterComposer f) f,
  ) {
    final $$LocationSamplesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.locationSamples,
      getReferencedColumn: (t) => t.activityId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocationSamplesTableFilterComposer(
            $db: $db,
            $table: $db.locationSamples,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> heartRateSamplesRefs(
    Expression<bool> Function($$HeartRateSamplesTableFilterComposer f) f,
  ) {
    final $$HeartRateSamplesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.heartRateSamples,
      getReferencedColumn: (t) => t.activityId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HeartRateSamplesTableFilterComposer(
            $db: $db,
            $table: $db.heartRateSamples,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pauseIntervalsRefs(
    Expression<bool> Function($$PauseIntervalsTableFilterComposer f) f,
  ) {
    final $$PauseIntervalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pauseIntervals,
      getReferencedColumn: (t) => t.activityId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PauseIntervalsTableFilterComposer(
            $db: $db,
            $table: $db.pauseIntervals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ActivitiesTableOrderingComposer
    extends Composer<_$ActivityDatabase, $ActivitiesTable> {
  $$ActivitiesTableOrderingComposer({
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

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startedAtEpochMs => $composableBuilder(
    column: $table.startedAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endedAtEpochMs => $composableBuilder(
    column: $table.endedAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startedTimeZoneId => $composableBuilder(
    column: $table.startedTimeZoneId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get elapsedDurationMs => $composableBuilder(
    column: $table.elapsedDurationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get movingDurationMs => $composableBuilder(
    column: $table.movingDurationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pausedDurationMs => $composableBuilder(
    column: $table.pausedDurationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get avgPaceSecPerKm => $composableBuilder(
    column: $table.avgPaceSecPerKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get elevationGainMeters => $composableBuilder(
    column: $table.elevationGainMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get elevationLossMeters => $composableBuilder(
    column: $table.elevationLossMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get avgHeartRateBpm => $composableBuilder(
    column: $table.avgHeartRateBpm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxHeartRateBpm => $composableBuilder(
    column: $table.maxHeartRateBpm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hasElevationData => $composableBuilder(
    column: $table.hasElevationData,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hasHeartRateData => $composableBuilder(
    column: $table.hasHeartRateData,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sampleCount => $composableBuilder(
    column: $table.sampleCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSampleSequence => $composableBuilder(
    column: $table.lastSampleSequence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentSegmentIndex => $composableBuilder(
    column: $table.currentSegmentIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mapSnapshotPath => $composableBuilder(
    column: $table.mapSnapshotPath,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ActivitiesTableAnnotationComposer
    extends Composer<_$ActivityDatabase, $ActivitiesTable> {
  $$ActivitiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get startedAtEpochMs => $composableBuilder(
    column: $table.startedAtEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endedAtEpochMs => $composableBuilder(
    column: $table.endedAtEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get startedTimeZoneId => $composableBuilder(
    column: $table.startedTimeZoneId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get elapsedDurationMs => $composableBuilder(
    column: $table.elapsedDurationMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get movingDurationMs => $composableBuilder(
    column: $table.movingDurationMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pausedDurationMs => $composableBuilder(
    column: $table.pausedDurationMs,
    builder: (column) => column,
  );

  GeneratedColumn<double> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get avgPaceSecPerKm => $composableBuilder(
    column: $table.avgPaceSecPerKm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get elevationGainMeters => $composableBuilder(
    column: $table.elevationGainMeters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get elevationLossMeters => $composableBuilder(
    column: $table.elevationLossMeters,
    builder: (column) => column,
  );

  GeneratedColumn<int> get avgHeartRateBpm => $composableBuilder(
    column: $table.avgHeartRateBpm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxHeartRateBpm => $composableBuilder(
    column: $table.maxHeartRateBpm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hasElevationData => $composableBuilder(
    column: $table.hasElevationData,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hasHeartRateData => $composableBuilder(
    column: $table.hasHeartRateData,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sampleCount => $composableBuilder(
    column: $table.sampleCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastSampleSequence => $composableBuilder(
    column: $table.lastSampleSequence,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentSegmentIndex => $composableBuilder(
    column: $table.currentSegmentIndex,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get mapSnapshotPath => $composableBuilder(
    column: $table.mapSnapshotPath,
    builder: (column) => column,
  );

  Expression<T> locationSamplesRefs<T extends Object>(
    Expression<T> Function($$LocationSamplesTableAnnotationComposer a) f,
  ) {
    final $$LocationSamplesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.locationSamples,
      getReferencedColumn: (t) => t.activityId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocationSamplesTableAnnotationComposer(
            $db: $db,
            $table: $db.locationSamples,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> heartRateSamplesRefs<T extends Object>(
    Expression<T> Function($$HeartRateSamplesTableAnnotationComposer a) f,
  ) {
    final $$HeartRateSamplesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.heartRateSamples,
      getReferencedColumn: (t) => t.activityId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HeartRateSamplesTableAnnotationComposer(
            $db: $db,
            $table: $db.heartRateSamples,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pauseIntervalsRefs<T extends Object>(
    Expression<T> Function($$PauseIntervalsTableAnnotationComposer a) f,
  ) {
    final $$PauseIntervalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pauseIntervals,
      getReferencedColumn: (t) => t.activityId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PauseIntervalsTableAnnotationComposer(
            $db: $db,
            $table: $db.pauseIntervals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ActivitiesTableTableManager
    extends
        RootTableManager<
          _$ActivityDatabase,
          $ActivitiesTable,
          ActivityRow,
          $$ActivitiesTableFilterComposer,
          $$ActivitiesTableOrderingComposer,
          $$ActivitiesTableAnnotationComposer,
          $$ActivitiesTableCreateCompanionBuilder,
          $$ActivitiesTableUpdateCompanionBuilder,
          (ActivityRow, $$ActivitiesTableReferences),
          ActivityRow,
          PrefetchHooks Function({
            bool locationSamplesRefs,
            bool heartRateSamplesRefs,
            bool pauseIntervalsRefs,
          })
        > {
  $$ActivitiesTableTableManager(_$ActivityDatabase db, $ActivitiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActivitiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActivitiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActivitiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> startedAtEpochMs = const Value.absent(),
                Value<int?> endedAtEpochMs = const Value.absent(),
                Value<String> startedTimeZoneId = const Value.absent(),
                Value<int> elapsedDurationMs = const Value.absent(),
                Value<int> movingDurationMs = const Value.absent(),
                Value<int> pausedDurationMs = const Value.absent(),
                Value<double> distanceMeters = const Value.absent(),
                Value<double?> avgPaceSecPerKm = const Value.absent(),
                Value<double?> elevationGainMeters = const Value.absent(),
                Value<double?> elevationLossMeters = const Value.absent(),
                Value<int?> avgHeartRateBpm = const Value.absent(),
                Value<int?> maxHeartRateBpm = const Value.absent(),
                Value<int> hasElevationData = const Value.absent(),
                Value<int> hasHeartRateData = const Value.absent(),
                Value<int> sampleCount = const Value.absent(),
                Value<int> lastSampleSequence = const Value.absent(),
                Value<int> currentSegmentIndex = const Value.absent(),
                Value<int> updatedAtEpochMs = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> mapSnapshotPath = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ActivitiesCompanion(
                id: id,
                type: type,
                status: status,
                startedAtEpochMs: startedAtEpochMs,
                endedAtEpochMs: endedAtEpochMs,
                startedTimeZoneId: startedTimeZoneId,
                elapsedDurationMs: elapsedDurationMs,
                movingDurationMs: movingDurationMs,
                pausedDurationMs: pausedDurationMs,
                distanceMeters: distanceMeters,
                avgPaceSecPerKm: avgPaceSecPerKm,
                elevationGainMeters: elevationGainMeters,
                elevationLossMeters: elevationLossMeters,
                avgHeartRateBpm: avgHeartRateBpm,
                maxHeartRateBpm: maxHeartRateBpm,
                hasElevationData: hasElevationData,
                hasHeartRateData: hasHeartRateData,
                sampleCount: sampleCount,
                lastSampleSequence: lastSampleSequence,
                currentSegmentIndex: currentSegmentIndex,
                updatedAtEpochMs: updatedAtEpochMs,
                title: title,
                notes: notes,
                mapSnapshotPath: mapSnapshotPath,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String type,
                required String status,
                required int startedAtEpochMs,
                Value<int?> endedAtEpochMs = const Value.absent(),
                required String startedTimeZoneId,
                required int elapsedDurationMs,
                required int movingDurationMs,
                required int pausedDurationMs,
                required double distanceMeters,
                Value<double?> avgPaceSecPerKm = const Value.absent(),
                Value<double?> elevationGainMeters = const Value.absent(),
                Value<double?> elevationLossMeters = const Value.absent(),
                Value<int?> avgHeartRateBpm = const Value.absent(),
                Value<int?> maxHeartRateBpm = const Value.absent(),
                required int hasElevationData,
                required int hasHeartRateData,
                required int sampleCount,
                required int lastSampleSequence,
                required int currentSegmentIndex,
                required int updatedAtEpochMs,
                Value<String?> title = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> mapSnapshotPath = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ActivitiesCompanion.insert(
                id: id,
                type: type,
                status: status,
                startedAtEpochMs: startedAtEpochMs,
                endedAtEpochMs: endedAtEpochMs,
                startedTimeZoneId: startedTimeZoneId,
                elapsedDurationMs: elapsedDurationMs,
                movingDurationMs: movingDurationMs,
                pausedDurationMs: pausedDurationMs,
                distanceMeters: distanceMeters,
                avgPaceSecPerKm: avgPaceSecPerKm,
                elevationGainMeters: elevationGainMeters,
                elevationLossMeters: elevationLossMeters,
                avgHeartRateBpm: avgHeartRateBpm,
                maxHeartRateBpm: maxHeartRateBpm,
                hasElevationData: hasElevationData,
                hasHeartRateData: hasHeartRateData,
                sampleCount: sampleCount,
                lastSampleSequence: lastSampleSequence,
                currentSegmentIndex: currentSegmentIndex,
                updatedAtEpochMs: updatedAtEpochMs,
                title: title,
                notes: notes,
                mapSnapshotPath: mapSnapshotPath,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ActivitiesTable, ActivityRow>(table),
                  $$ActivitiesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                locationSamplesRefs = false,
                heartRateSamplesRefs = false,
                pauseIntervalsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (locationSamplesRefs) db.locationSamples,
                    if (heartRateSamplesRefs) db.heartRateSamples,
                    if (pauseIntervalsRefs) db.pauseIntervals,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (locationSamplesRefs)
                        await $_getPrefetchedDataByColumns<
                          ActivityRow,
                          $ActivitiesTable,
                          LocationSampleRow,
                          $LocationSamplesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ActivitiesTableReferences
                              ._locationSamplesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ActivitiesTableReferences(
                                db,
                                table,
                                p0,
                              ).locationSamplesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'activityId',
                          typedResults: items,
                        ),
                      if (heartRateSamplesRefs)
                        await $_getPrefetchedDataByColumns<
                          ActivityRow,
                          $ActivitiesTable,
                          HeartRateSampleRow,
                          $HeartRateSamplesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ActivitiesTableReferences
                              ._heartRateSamplesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ActivitiesTableReferences(
                                db,
                                table,
                                p0,
                              ).heartRateSamplesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'activityId',
                          typedResults: items,
                        ),
                      if (pauseIntervalsRefs)
                        await $_getPrefetchedDataByColumns<
                          ActivityRow,
                          $ActivitiesTable,
                          PauseIntervalRow,
                          $PauseIntervalsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ActivitiesTableReferences
                              ._pauseIntervalsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ActivitiesTableReferences(
                                db,
                                table,
                                p0,
                              ).pauseIntervalsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'activityId',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ActivitiesTableProcessedTableManager =
    ProcessedTableManager<
      _$ActivityDatabase,
      $ActivitiesTable,
      ActivityRow,
      $$ActivitiesTableFilterComposer,
      $$ActivitiesTableOrderingComposer,
      $$ActivitiesTableAnnotationComposer,
      $$ActivitiesTableCreateCompanionBuilder,
      $$ActivitiesTableUpdateCompanionBuilder,
      (ActivityRow, $$ActivitiesTableReferences),
      ActivityRow,
      PrefetchHooks Function({
        bool locationSamplesRefs,
        bool heartRateSamplesRefs,
        bool pauseIntervalsRefs,
      })
    >;
typedef $$LocationSamplesTableCreateCompanionBuilder =
    LocationSamplesCompanion Function({
      Value<int> id,
      required String activityId,
      required int sequence,
      required int segmentIndex,
      required int timestampEpochMs,
      required int elapsedRealtimeNanos,
      required int movingElapsedMs,
      required double latitude,
      required double longitude,
      Value<double?> altitudeMeters,
      Value<double?> horizontalAccuracyMeters,
      Value<double?> verticalAccuracyMeters,
      Value<double?> speedMps,
      Value<double?> bearingDeg,
      required double distanceDeltaMeters,
      required double cumulativeDistanceMeters,
    });
typedef $$LocationSamplesTableUpdateCompanionBuilder =
    LocationSamplesCompanion Function({
      Value<int> id,
      Value<String> activityId,
      Value<int> sequence,
      Value<int> segmentIndex,
      Value<int> timestampEpochMs,
      Value<int> elapsedRealtimeNanos,
      Value<int> movingElapsedMs,
      Value<double> latitude,
      Value<double> longitude,
      Value<double?> altitudeMeters,
      Value<double?> horizontalAccuracyMeters,
      Value<double?> verticalAccuracyMeters,
      Value<double?> speedMps,
      Value<double?> bearingDeg,
      Value<double> distanceDeltaMeters,
      Value<double> cumulativeDistanceMeters,
    });

final class $$LocationSamplesTableReferences
    extends
        BaseReferences<
          _$ActivityDatabase,
          $LocationSamplesTable,
          LocationSampleRow
        > {
  $$LocationSamplesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ActivitiesTable _activityIdTable(_$ActivityDatabase db) =>
      db.activities.createAlias('location_samples__activityId__activities__id');

  $$ActivitiesTableProcessedTableManager get activityId {
    final $_column = $_itemColumn<String>('activityId')!;

    final manager = $$ActivitiesTableTableManager(
      $_db,
      $_db.activities,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_activityIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LocationSamplesTableFilterComposer
    extends Composer<_$ActivityDatabase, $LocationSamplesTable> {
  $$LocationSamplesTableFilterComposer({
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

  ColumnFilters<int> get sequence => $composableBuilder(
    column: $table.sequence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get segmentIndex => $composableBuilder(
    column: $table.segmentIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timestampEpochMs => $composableBuilder(
    column: $table.timestampEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get elapsedRealtimeNanos => $composableBuilder(
    column: $table.elapsedRealtimeNanos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get movingElapsedMs => $composableBuilder(
    column: $table.movingElapsedMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get altitudeMeters => $composableBuilder(
    column: $table.altitudeMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get horizontalAccuracyMeters => $composableBuilder(
    column: $table.horizontalAccuracyMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get verticalAccuracyMeters => $composableBuilder(
    column: $table.verticalAccuracyMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get speedMps => $composableBuilder(
    column: $table.speedMps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bearingDeg => $composableBuilder(
    column: $table.bearingDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanceDeltaMeters => $composableBuilder(
    column: $table.distanceDeltaMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cumulativeDistanceMeters => $composableBuilder(
    column: $table.cumulativeDistanceMeters,
    builder: (column) => ColumnFilters(column),
  );

  $$ActivitiesTableFilterComposer get activityId {
    final $$ActivitiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activityId,
      referencedTable: $db.activities,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActivitiesTableFilterComposer(
            $db: $db,
            $table: $db.activities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocationSamplesTableOrderingComposer
    extends Composer<_$ActivityDatabase, $LocationSamplesTable> {
  $$LocationSamplesTableOrderingComposer({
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

  ColumnOrderings<int> get sequence => $composableBuilder(
    column: $table.sequence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get segmentIndex => $composableBuilder(
    column: $table.segmentIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timestampEpochMs => $composableBuilder(
    column: $table.timestampEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get elapsedRealtimeNanos => $composableBuilder(
    column: $table.elapsedRealtimeNanos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get movingElapsedMs => $composableBuilder(
    column: $table.movingElapsedMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get altitudeMeters => $composableBuilder(
    column: $table.altitudeMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get horizontalAccuracyMeters => $composableBuilder(
    column: $table.horizontalAccuracyMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get verticalAccuracyMeters => $composableBuilder(
    column: $table.verticalAccuracyMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get speedMps => $composableBuilder(
    column: $table.speedMps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bearingDeg => $composableBuilder(
    column: $table.bearingDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanceDeltaMeters => $composableBuilder(
    column: $table.distanceDeltaMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cumulativeDistanceMeters => $composableBuilder(
    column: $table.cumulativeDistanceMeters,
    builder: (column) => ColumnOrderings(column),
  );

  $$ActivitiesTableOrderingComposer get activityId {
    final $$ActivitiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activityId,
      referencedTable: $db.activities,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActivitiesTableOrderingComposer(
            $db: $db,
            $table: $db.activities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocationSamplesTableAnnotationComposer
    extends Composer<_$ActivityDatabase, $LocationSamplesTable> {
  $$LocationSamplesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sequence =>
      $composableBuilder(column: $table.sequence, builder: (column) => column);

  GeneratedColumn<int> get segmentIndex => $composableBuilder(
    column: $table.segmentIndex,
    builder: (column) => column,
  );

  GeneratedColumn<int> get timestampEpochMs => $composableBuilder(
    column: $table.timestampEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get elapsedRealtimeNanos => $composableBuilder(
    column: $table.elapsedRealtimeNanos,
    builder: (column) => column,
  );

  GeneratedColumn<int> get movingElapsedMs => $composableBuilder(
    column: $table.movingElapsedMs,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<double> get altitudeMeters => $composableBuilder(
    column: $table.altitudeMeters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get horizontalAccuracyMeters => $composableBuilder(
    column: $table.horizontalAccuracyMeters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get verticalAccuracyMeters => $composableBuilder(
    column: $table.verticalAccuracyMeters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get speedMps =>
      $composableBuilder(column: $table.speedMps, builder: (column) => column);

  GeneratedColumn<double> get bearingDeg => $composableBuilder(
    column: $table.bearingDeg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get distanceDeltaMeters => $composableBuilder(
    column: $table.distanceDeltaMeters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cumulativeDistanceMeters => $composableBuilder(
    column: $table.cumulativeDistanceMeters,
    builder: (column) => column,
  );

  $$ActivitiesTableAnnotationComposer get activityId {
    final $$ActivitiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activityId,
      referencedTable: $db.activities,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActivitiesTableAnnotationComposer(
            $db: $db,
            $table: $db.activities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocationSamplesTableTableManager
    extends
        RootTableManager<
          _$ActivityDatabase,
          $LocationSamplesTable,
          LocationSampleRow,
          $$LocationSamplesTableFilterComposer,
          $$LocationSamplesTableOrderingComposer,
          $$LocationSamplesTableAnnotationComposer,
          $$LocationSamplesTableCreateCompanionBuilder,
          $$LocationSamplesTableUpdateCompanionBuilder,
          (LocationSampleRow, $$LocationSamplesTableReferences),
          LocationSampleRow,
          PrefetchHooks Function({bool activityId})
        > {
  $$LocationSamplesTableTableManager(
    _$ActivityDatabase db,
    $LocationSamplesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocationSamplesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocationSamplesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocationSamplesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> activityId = const Value.absent(),
                Value<int> sequence = const Value.absent(),
                Value<int> segmentIndex = const Value.absent(),
                Value<int> timestampEpochMs = const Value.absent(),
                Value<int> elapsedRealtimeNanos = const Value.absent(),
                Value<int> movingElapsedMs = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<double?> altitudeMeters = const Value.absent(),
                Value<double?> horizontalAccuracyMeters = const Value.absent(),
                Value<double?> verticalAccuracyMeters = const Value.absent(),
                Value<double?> speedMps = const Value.absent(),
                Value<double?> bearingDeg = const Value.absent(),
                Value<double> distanceDeltaMeters = const Value.absent(),
                Value<double> cumulativeDistanceMeters = const Value.absent(),
              }) => LocationSamplesCompanion(
                id: id,
                activityId: activityId,
                sequence: sequence,
                segmentIndex: segmentIndex,
                timestampEpochMs: timestampEpochMs,
                elapsedRealtimeNanos: elapsedRealtimeNanos,
                movingElapsedMs: movingElapsedMs,
                latitude: latitude,
                longitude: longitude,
                altitudeMeters: altitudeMeters,
                horizontalAccuracyMeters: horizontalAccuracyMeters,
                verticalAccuracyMeters: verticalAccuracyMeters,
                speedMps: speedMps,
                bearingDeg: bearingDeg,
                distanceDeltaMeters: distanceDeltaMeters,
                cumulativeDistanceMeters: cumulativeDistanceMeters,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String activityId,
                required int sequence,
                required int segmentIndex,
                required int timestampEpochMs,
                required int elapsedRealtimeNanos,
                required int movingElapsedMs,
                required double latitude,
                required double longitude,
                Value<double?> altitudeMeters = const Value.absent(),
                Value<double?> horizontalAccuracyMeters = const Value.absent(),
                Value<double?> verticalAccuracyMeters = const Value.absent(),
                Value<double?> speedMps = const Value.absent(),
                Value<double?> bearingDeg = const Value.absent(),
                required double distanceDeltaMeters,
                required double cumulativeDistanceMeters,
              }) => LocationSamplesCompanion.insert(
                id: id,
                activityId: activityId,
                sequence: sequence,
                segmentIndex: segmentIndex,
                timestampEpochMs: timestampEpochMs,
                elapsedRealtimeNanos: elapsedRealtimeNanos,
                movingElapsedMs: movingElapsedMs,
                latitude: latitude,
                longitude: longitude,
                altitudeMeters: altitudeMeters,
                horizontalAccuracyMeters: horizontalAccuracyMeters,
                verticalAccuracyMeters: verticalAccuracyMeters,
                speedMps: speedMps,
                bearingDeg: bearingDeg,
                distanceDeltaMeters: distanceDeltaMeters,
                cumulativeDistanceMeters: cumulativeDistanceMeters,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocationSamplesTable, LocationSampleRow>(table),
                  $$LocationSamplesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({activityId = false}) {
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
                    if (activityId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.activityId,
                        referencedTable: $$LocationSamplesTableReferences
                            ._activityIdTable(db),
                        referencedColumn: $$LocationSamplesTableReferences
                            ._activityIdTable(db)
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

typedef $$LocationSamplesTableProcessedTableManager =
    ProcessedTableManager<
      _$ActivityDatabase,
      $LocationSamplesTable,
      LocationSampleRow,
      $$LocationSamplesTableFilterComposer,
      $$LocationSamplesTableOrderingComposer,
      $$LocationSamplesTableAnnotationComposer,
      $$LocationSamplesTableCreateCompanionBuilder,
      $$LocationSamplesTableUpdateCompanionBuilder,
      (LocationSampleRow, $$LocationSamplesTableReferences),
      LocationSampleRow,
      PrefetchHooks Function({bool activityId})
    >;
typedef $$HeartRateSamplesTableCreateCompanionBuilder =
    HeartRateSamplesCompanion Function({
      Value<int> id,
      required String activityId,
      required int timestampEpochMs,
      required int bpm,
    });
typedef $$HeartRateSamplesTableUpdateCompanionBuilder =
    HeartRateSamplesCompanion Function({
      Value<int> id,
      Value<String> activityId,
      Value<int> timestampEpochMs,
      Value<int> bpm,
    });

final class $$HeartRateSamplesTableReferences
    extends
        BaseReferences<
          _$ActivityDatabase,
          $HeartRateSamplesTable,
          HeartRateSampleRow
        > {
  $$HeartRateSamplesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ActivitiesTable _activityIdTable(_$ActivityDatabase db) => db
      .activities
      .createAlias('heart_rate_samples__activityId__activities__id');

  $$ActivitiesTableProcessedTableManager get activityId {
    final $_column = $_itemColumn<String>('activityId')!;

    final manager = $$ActivitiesTableTableManager(
      $_db,
      $_db.activities,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_activityIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HeartRateSamplesTableFilterComposer
    extends Composer<_$ActivityDatabase, $HeartRateSamplesTable> {
  $$HeartRateSamplesTableFilterComposer({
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

  ColumnFilters<int> get timestampEpochMs => $composableBuilder(
    column: $table.timestampEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bpm => $composableBuilder(
    column: $table.bpm,
    builder: (column) => ColumnFilters(column),
  );

  $$ActivitiesTableFilterComposer get activityId {
    final $$ActivitiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activityId,
      referencedTable: $db.activities,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActivitiesTableFilterComposer(
            $db: $db,
            $table: $db.activities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HeartRateSamplesTableOrderingComposer
    extends Composer<_$ActivityDatabase, $HeartRateSamplesTable> {
  $$HeartRateSamplesTableOrderingComposer({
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

  ColumnOrderings<int> get timestampEpochMs => $composableBuilder(
    column: $table.timestampEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bpm => $composableBuilder(
    column: $table.bpm,
    builder: (column) => ColumnOrderings(column),
  );

  $$ActivitiesTableOrderingComposer get activityId {
    final $$ActivitiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activityId,
      referencedTable: $db.activities,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActivitiesTableOrderingComposer(
            $db: $db,
            $table: $db.activities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HeartRateSamplesTableAnnotationComposer
    extends Composer<_$ActivityDatabase, $HeartRateSamplesTable> {
  $$HeartRateSamplesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get timestampEpochMs => $composableBuilder(
    column: $table.timestampEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bpm =>
      $composableBuilder(column: $table.bpm, builder: (column) => column);

  $$ActivitiesTableAnnotationComposer get activityId {
    final $$ActivitiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activityId,
      referencedTable: $db.activities,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActivitiesTableAnnotationComposer(
            $db: $db,
            $table: $db.activities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HeartRateSamplesTableTableManager
    extends
        RootTableManager<
          _$ActivityDatabase,
          $HeartRateSamplesTable,
          HeartRateSampleRow,
          $$HeartRateSamplesTableFilterComposer,
          $$HeartRateSamplesTableOrderingComposer,
          $$HeartRateSamplesTableAnnotationComposer,
          $$HeartRateSamplesTableCreateCompanionBuilder,
          $$HeartRateSamplesTableUpdateCompanionBuilder,
          (HeartRateSampleRow, $$HeartRateSamplesTableReferences),
          HeartRateSampleRow,
          PrefetchHooks Function({bool activityId})
        > {
  $$HeartRateSamplesTableTableManager(
    _$ActivityDatabase db,
    $HeartRateSamplesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HeartRateSamplesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HeartRateSamplesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HeartRateSamplesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> activityId = const Value.absent(),
                Value<int> timestampEpochMs = const Value.absent(),
                Value<int> bpm = const Value.absent(),
              }) => HeartRateSamplesCompanion(
                id: id,
                activityId: activityId,
                timestampEpochMs: timestampEpochMs,
                bpm: bpm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String activityId,
                required int timestampEpochMs,
                required int bpm,
              }) => HeartRateSamplesCompanion.insert(
                id: id,
                activityId: activityId,
                timestampEpochMs: timestampEpochMs,
                bpm: bpm,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HeartRateSamplesTable, HeartRateSampleRow>(
                    table,
                  ),
                  $$HeartRateSamplesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({activityId = false}) {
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
                    if (activityId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.activityId,
                        referencedTable: $$HeartRateSamplesTableReferences
                            ._activityIdTable(db),
                        referencedColumn: $$HeartRateSamplesTableReferences
                            ._activityIdTable(db)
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

typedef $$HeartRateSamplesTableProcessedTableManager =
    ProcessedTableManager<
      _$ActivityDatabase,
      $HeartRateSamplesTable,
      HeartRateSampleRow,
      $$HeartRateSamplesTableFilterComposer,
      $$HeartRateSamplesTableOrderingComposer,
      $$HeartRateSamplesTableAnnotationComposer,
      $$HeartRateSamplesTableCreateCompanionBuilder,
      $$HeartRateSamplesTableUpdateCompanionBuilder,
      (HeartRateSampleRow, $$HeartRateSamplesTableReferences),
      HeartRateSampleRow,
      PrefetchHooks Function({bool activityId})
    >;
typedef $$PauseIntervalsTableCreateCompanionBuilder =
    PauseIntervalsCompanion Function({
      Value<int> id,
      required String activityId,
      required int pausedAtEpochMs,
      Value<int?> resumedAtEpochMs,
    });
typedef $$PauseIntervalsTableUpdateCompanionBuilder =
    PauseIntervalsCompanion Function({
      Value<int> id,
      Value<String> activityId,
      Value<int> pausedAtEpochMs,
      Value<int?> resumedAtEpochMs,
    });

final class $$PauseIntervalsTableReferences
    extends
        BaseReferences<
          _$ActivityDatabase,
          $PauseIntervalsTable,
          PauseIntervalRow
        > {
  $$PauseIntervalsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ActivitiesTable _activityIdTable(_$ActivityDatabase db) =>
      db.activities.createAlias('pause_intervals__activityId__activities__id');

  $$ActivitiesTableProcessedTableManager get activityId {
    final $_column = $_itemColumn<String>('activityId')!;

    final manager = $$ActivitiesTableTableManager(
      $_db,
      $_db.activities,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_activityIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PauseIntervalsTableFilterComposer
    extends Composer<_$ActivityDatabase, $PauseIntervalsTable> {
  $$PauseIntervalsTableFilterComposer({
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

  ColumnFilters<int> get pausedAtEpochMs => $composableBuilder(
    column: $table.pausedAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get resumedAtEpochMs => $composableBuilder(
    column: $table.resumedAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  $$ActivitiesTableFilterComposer get activityId {
    final $$ActivitiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activityId,
      referencedTable: $db.activities,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActivitiesTableFilterComposer(
            $db: $db,
            $table: $db.activities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PauseIntervalsTableOrderingComposer
    extends Composer<_$ActivityDatabase, $PauseIntervalsTable> {
  $$PauseIntervalsTableOrderingComposer({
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

  ColumnOrderings<int> get pausedAtEpochMs => $composableBuilder(
    column: $table.pausedAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get resumedAtEpochMs => $composableBuilder(
    column: $table.resumedAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  $$ActivitiesTableOrderingComposer get activityId {
    final $$ActivitiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activityId,
      referencedTable: $db.activities,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActivitiesTableOrderingComposer(
            $db: $db,
            $table: $db.activities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PauseIntervalsTableAnnotationComposer
    extends Composer<_$ActivityDatabase, $PauseIntervalsTable> {
  $$PauseIntervalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get pausedAtEpochMs => $composableBuilder(
    column: $table.pausedAtEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get resumedAtEpochMs => $composableBuilder(
    column: $table.resumedAtEpochMs,
    builder: (column) => column,
  );

  $$ActivitiesTableAnnotationComposer get activityId {
    final $$ActivitiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activityId,
      referencedTable: $db.activities,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActivitiesTableAnnotationComposer(
            $db: $db,
            $table: $db.activities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PauseIntervalsTableTableManager
    extends
        RootTableManager<
          _$ActivityDatabase,
          $PauseIntervalsTable,
          PauseIntervalRow,
          $$PauseIntervalsTableFilterComposer,
          $$PauseIntervalsTableOrderingComposer,
          $$PauseIntervalsTableAnnotationComposer,
          $$PauseIntervalsTableCreateCompanionBuilder,
          $$PauseIntervalsTableUpdateCompanionBuilder,
          (PauseIntervalRow, $$PauseIntervalsTableReferences),
          PauseIntervalRow,
          PrefetchHooks Function({bool activityId})
        > {
  $$PauseIntervalsTableTableManager(
    _$ActivityDatabase db,
    $PauseIntervalsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PauseIntervalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PauseIntervalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PauseIntervalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> activityId = const Value.absent(),
                Value<int> pausedAtEpochMs = const Value.absent(),
                Value<int?> resumedAtEpochMs = const Value.absent(),
              }) => PauseIntervalsCompanion(
                id: id,
                activityId: activityId,
                pausedAtEpochMs: pausedAtEpochMs,
                resumedAtEpochMs: resumedAtEpochMs,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String activityId,
                required int pausedAtEpochMs,
                Value<int?> resumedAtEpochMs = const Value.absent(),
              }) => PauseIntervalsCompanion.insert(
                id: id,
                activityId: activityId,
                pausedAtEpochMs: pausedAtEpochMs,
                resumedAtEpochMs: resumedAtEpochMs,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PauseIntervalsTable, PauseIntervalRow>(table),
                  $$PauseIntervalsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({activityId = false}) {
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
                    if (activityId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.activityId,
                        referencedTable: $$PauseIntervalsTableReferences
                            ._activityIdTable(db),
                        referencedColumn: $$PauseIntervalsTableReferences
                            ._activityIdTable(db)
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

typedef $$PauseIntervalsTableProcessedTableManager =
    ProcessedTableManager<
      _$ActivityDatabase,
      $PauseIntervalsTable,
      PauseIntervalRow,
      $$PauseIntervalsTableFilterComposer,
      $$PauseIntervalsTableOrderingComposer,
      $$PauseIntervalsTableAnnotationComposer,
      $$PauseIntervalsTableCreateCompanionBuilder,
      $$PauseIntervalsTableUpdateCompanionBuilder,
      (PauseIntervalRow, $$PauseIntervalsTableReferences),
      PauseIntervalRow,
      PrefetchHooks Function({bool activityId})
    >;

class $ActivityDatabaseManager {
  final _$ActivityDatabase _db;
  $ActivityDatabaseManager(this._db);
  $$ActivitiesTableTableManager get activities =>
      $$ActivitiesTableTableManager(_db, _db.activities);
  $$LocationSamplesTableTableManager get locationSamples =>
      $$LocationSamplesTableTableManager(_db, _db.locationSamples);
  $$HeartRateSamplesTableTableManager get heartRateSamples =>
      $$HeartRateSamplesTableTableManager(_db, _db.heartRateSamples);
  $$PauseIntervalsTableTableManager get pauseIntervals =>
      $$PauseIntervalsTableTableManager(_db, _db.pauseIntervals);
}
