// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SparepartsTable extends Spareparts
    with TableInfo<$SparepartsTable, Sparepart> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SparepartsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _kodePartMeta = const VerificationMeta(
    'kodePart',
  );
  @override
  late final GeneratedColumn<String> kodePart = GeneratedColumn<String>(
    'kode_part',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _namaResmiMeta = const VerificationMeta(
    'namaResmi',
  );
  @override
  late final GeneratedColumn<String> namaResmi = GeneratedColumn<String>(
    'nama_resmi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaPasaranMeta = const VerificationMeta(
    'namaPasaran',
  );
  @override
  late final GeneratedColumn<String> namaPasaran = GeneratedColumn<String>(
    'nama_pasaran',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hargaCdnMeta = const VerificationMeta(
    'hargaCdn',
  );
  @override
  late final GeneratedColumn<int> hargaCdn = GeneratedColumn<int>(
    'harga_cdn',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hargaJualMeta = const VerificationMeta(
    'hargaJual',
  );
  @override
  late final GeneratedColumn<int> hargaJual = GeneratedColumn<int>(
    'harga_jual',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _movingMeta = const VerificationMeta('moving');
  @override
  late final GeneratedColumn<String> moving = GeneratedColumn<String>(
    'moving',
    aliasedName,
    false,
    check: () => moving.isIn(const ['fast', 'slow']),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fotoFileMeta = const VerificationMeta(
    'fotoFile',
  );
  @override
  late final GeneratedColumn<String> fotoFile = GeneratedColumn<String>(
    'foto_file',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kodePart,
    namaResmi,
    namaPasaran,
    hargaCdn,
    hargaJual,
    moving,
    catatan,
    fotoFile,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'spareparts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Sparepart> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('kode_part')) {
      context.handle(
        _kodePartMeta,
        kodePart.isAcceptableOrUnknown(data['kode_part']!, _kodePartMeta),
      );
    } else if (isInserting) {
      context.missing(_kodePartMeta);
    }
    if (data.containsKey('nama_resmi')) {
      context.handle(
        _namaResmiMeta,
        namaResmi.isAcceptableOrUnknown(data['nama_resmi']!, _namaResmiMeta),
      );
    } else if (isInserting) {
      context.missing(_namaResmiMeta);
    }
    if (data.containsKey('nama_pasaran')) {
      context.handle(
        _namaPasaranMeta,
        namaPasaran.isAcceptableOrUnknown(
          data['nama_pasaran']!,
          _namaPasaranMeta,
        ),
      );
    }
    if (data.containsKey('harga_cdn')) {
      context.handle(
        _hargaCdnMeta,
        hargaCdn.isAcceptableOrUnknown(data['harga_cdn']!, _hargaCdnMeta),
      );
    }
    if (data.containsKey('harga_jual')) {
      context.handle(
        _hargaJualMeta,
        hargaJual.isAcceptableOrUnknown(data['harga_jual']!, _hargaJualMeta),
      );
    }
    if (data.containsKey('moving')) {
      context.handle(
        _movingMeta,
        moving.isAcceptableOrUnknown(data['moving']!, _movingMeta),
      );
    } else if (isInserting) {
      context.missing(_movingMeta);
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('foto_file')) {
      context.handle(
        _fotoFileMeta,
        fotoFile.isAcceptableOrUnknown(data['foto_file']!, _fotoFileMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Sparepart map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Sparepart(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      kodePart: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kode_part'],
      )!,
      namaResmi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_resmi'],
      )!,
      namaPasaran: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_pasaran'],
      ),
      hargaCdn: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harga_cdn'],
      ),
      hargaJual: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harga_jual'],
      ),
      moving: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}moving'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
      fotoFile: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foto_file'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SparepartsTable createAlias(String alias) {
    return $SparepartsTable(attachedDatabase, alias);
  }
}

class Sparepart extends DataClass implements Insertable<Sparepart> {
  final int id;
  final String kodePart;
  final String namaResmi;
  final String? namaPasaran;
  final int? hargaCdn;
  final int? hargaJual;
  final String moving;
  final String? catatan;
  final String? fotoFile;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Sparepart({
    required this.id,
    required this.kodePart,
    required this.namaResmi,
    this.namaPasaran,
    this.hargaCdn,
    this.hargaJual,
    required this.moving,
    this.catatan,
    this.fotoFile,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['kode_part'] = Variable<String>(kodePart);
    map['nama_resmi'] = Variable<String>(namaResmi);
    if (!nullToAbsent || namaPasaran != null) {
      map['nama_pasaran'] = Variable<String>(namaPasaran);
    }
    if (!nullToAbsent || hargaCdn != null) {
      map['harga_cdn'] = Variable<int>(hargaCdn);
    }
    if (!nullToAbsent || hargaJual != null) {
      map['harga_jual'] = Variable<int>(hargaJual);
    }
    map['moving'] = Variable<String>(moving);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    if (!nullToAbsent || fotoFile != null) {
      map['foto_file'] = Variable<String>(fotoFile);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SparepartsCompanion toCompanion(bool nullToAbsent) {
    return SparepartsCompanion(
      id: Value(id),
      kodePart: Value(kodePart),
      namaResmi: Value(namaResmi),
      namaPasaran: namaPasaran == null && nullToAbsent
          ? const Value.absent()
          : Value(namaPasaran),
      hargaCdn: hargaCdn == null && nullToAbsent
          ? const Value.absent()
          : Value(hargaCdn),
      hargaJual: hargaJual == null && nullToAbsent
          ? const Value.absent()
          : Value(hargaJual),
      moving: Value(moving),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
      fotoFile: fotoFile == null && nullToAbsent
          ? const Value.absent()
          : Value(fotoFile),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Sparepart.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Sparepart(
      id: serializer.fromJson<int>(json['id']),
      kodePart: serializer.fromJson<String>(json['kodePart']),
      namaResmi: serializer.fromJson<String>(json['namaResmi']),
      namaPasaran: serializer.fromJson<String?>(json['namaPasaran']),
      hargaCdn: serializer.fromJson<int?>(json['hargaCdn']),
      hargaJual: serializer.fromJson<int?>(json['hargaJual']),
      moving: serializer.fromJson<String>(json['moving']),
      catatan: serializer.fromJson<String?>(json['catatan']),
      fotoFile: serializer.fromJson<String?>(json['fotoFile']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'kodePart': serializer.toJson<String>(kodePart),
      'namaResmi': serializer.toJson<String>(namaResmi),
      'namaPasaran': serializer.toJson<String?>(namaPasaran),
      'hargaCdn': serializer.toJson<int?>(hargaCdn),
      'hargaJual': serializer.toJson<int?>(hargaJual),
      'moving': serializer.toJson<String>(moving),
      'catatan': serializer.toJson<String?>(catatan),
      'fotoFile': serializer.toJson<String?>(fotoFile),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Sparepart copyWith({
    int? id,
    String? kodePart,
    String? namaResmi,
    Value<String?> namaPasaran = const Value.absent(),
    Value<int?> hargaCdn = const Value.absent(),
    Value<int?> hargaJual = const Value.absent(),
    String? moving,
    Value<String?> catatan = const Value.absent(),
    Value<String?> fotoFile = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Sparepart(
    id: id ?? this.id,
    kodePart: kodePart ?? this.kodePart,
    namaResmi: namaResmi ?? this.namaResmi,
    namaPasaran: namaPasaran.present ? namaPasaran.value : this.namaPasaran,
    hargaCdn: hargaCdn.present ? hargaCdn.value : this.hargaCdn,
    hargaJual: hargaJual.present ? hargaJual.value : this.hargaJual,
    moving: moving ?? this.moving,
    catatan: catatan.present ? catatan.value : this.catatan,
    fotoFile: fotoFile.present ? fotoFile.value : this.fotoFile,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Sparepart copyWithCompanion(SparepartsCompanion data) {
    return Sparepart(
      id: data.id.present ? data.id.value : this.id,
      kodePart: data.kodePart.present ? data.kodePart.value : this.kodePart,
      namaResmi: data.namaResmi.present ? data.namaResmi.value : this.namaResmi,
      namaPasaran: data.namaPasaran.present
          ? data.namaPasaran.value
          : this.namaPasaran,
      hargaCdn: data.hargaCdn.present ? data.hargaCdn.value : this.hargaCdn,
      hargaJual: data.hargaJual.present ? data.hargaJual.value : this.hargaJual,
      moving: data.moving.present ? data.moving.value : this.moving,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      fotoFile: data.fotoFile.present ? data.fotoFile.value : this.fotoFile,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Sparepart(')
          ..write('id: $id, ')
          ..write('kodePart: $kodePart, ')
          ..write('namaResmi: $namaResmi, ')
          ..write('namaPasaran: $namaPasaran, ')
          ..write('hargaCdn: $hargaCdn, ')
          ..write('hargaJual: $hargaJual, ')
          ..write('moving: $moving, ')
          ..write('catatan: $catatan, ')
          ..write('fotoFile: $fotoFile, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kodePart,
    namaResmi,
    namaPasaran,
    hargaCdn,
    hargaJual,
    moving,
    catatan,
    fotoFile,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Sparepart &&
          other.id == this.id &&
          other.kodePart == this.kodePart &&
          other.namaResmi == this.namaResmi &&
          other.namaPasaran == this.namaPasaran &&
          other.hargaCdn == this.hargaCdn &&
          other.hargaJual == this.hargaJual &&
          other.moving == this.moving &&
          other.catatan == this.catatan &&
          other.fotoFile == this.fotoFile &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SparepartsCompanion extends UpdateCompanion<Sparepart> {
  final Value<int> id;
  final Value<String> kodePart;
  final Value<String> namaResmi;
  final Value<String?> namaPasaran;
  final Value<int?> hargaCdn;
  final Value<int?> hargaJual;
  final Value<String> moving;
  final Value<String?> catatan;
  final Value<String?> fotoFile;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const SparepartsCompanion({
    this.id = const Value.absent(),
    this.kodePart = const Value.absent(),
    this.namaResmi = const Value.absent(),
    this.namaPasaran = const Value.absent(),
    this.hargaCdn = const Value.absent(),
    this.hargaJual = const Value.absent(),
    this.moving = const Value.absent(),
    this.catatan = const Value.absent(),
    this.fotoFile = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SparepartsCompanion.insert({
    this.id = const Value.absent(),
    required String kodePart,
    required String namaResmi,
    this.namaPasaran = const Value.absent(),
    this.hargaCdn = const Value.absent(),
    this.hargaJual = const Value.absent(),
    required String moving,
    this.catatan = const Value.absent(),
    this.fotoFile = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : kodePart = Value(kodePart),
       namaResmi = Value(namaResmi),
       moving = Value(moving);
  static Insertable<Sparepart> custom({
    Expression<int>? id,
    Expression<String>? kodePart,
    Expression<String>? namaResmi,
    Expression<String>? namaPasaran,
    Expression<int>? hargaCdn,
    Expression<int>? hargaJual,
    Expression<String>? moving,
    Expression<String>? catatan,
    Expression<String>? fotoFile,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kodePart != null) 'kode_part': kodePart,
      if (namaResmi != null) 'nama_resmi': namaResmi,
      if (namaPasaran != null) 'nama_pasaran': namaPasaran,
      if (hargaCdn != null) 'harga_cdn': hargaCdn,
      if (hargaJual != null) 'harga_jual': hargaJual,
      if (moving != null) 'moving': moving,
      if (catatan != null) 'catatan': catatan,
      if (fotoFile != null) 'foto_file': fotoFile,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SparepartsCompanion copyWith({
    Value<int>? id,
    Value<String>? kodePart,
    Value<String>? namaResmi,
    Value<String?>? namaPasaran,
    Value<int?>? hargaCdn,
    Value<int?>? hargaJual,
    Value<String>? moving,
    Value<String?>? catatan,
    Value<String?>? fotoFile,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return SparepartsCompanion(
      id: id ?? this.id,
      kodePart: kodePart ?? this.kodePart,
      namaResmi: namaResmi ?? this.namaResmi,
      namaPasaran: namaPasaran ?? this.namaPasaran,
      hargaCdn: hargaCdn ?? this.hargaCdn,
      hargaJual: hargaJual ?? this.hargaJual,
      moving: moving ?? this.moving,
      catatan: catatan ?? this.catatan,
      fotoFile: fotoFile ?? this.fotoFile,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (kodePart.present) {
      map['kode_part'] = Variable<String>(kodePart.value);
    }
    if (namaResmi.present) {
      map['nama_resmi'] = Variable<String>(namaResmi.value);
    }
    if (namaPasaran.present) {
      map['nama_pasaran'] = Variable<String>(namaPasaran.value);
    }
    if (hargaCdn.present) {
      map['harga_cdn'] = Variable<int>(hargaCdn.value);
    }
    if (hargaJual.present) {
      map['harga_jual'] = Variable<int>(hargaJual.value);
    }
    if (moving.present) {
      map['moving'] = Variable<String>(moving.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (fotoFile.present) {
      map['foto_file'] = Variable<String>(fotoFile.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SparepartsCompanion(')
          ..write('id: $id, ')
          ..write('kodePart: $kodePart, ')
          ..write('namaResmi: $namaResmi, ')
          ..write('namaPasaran: $namaPasaran, ')
          ..write('hargaCdn: $hargaCdn, ')
          ..write('hargaJual: $hargaJual, ')
          ..write('moving: $moving, ')
          ..write('catatan: $catatan, ')
          ..write('fotoFile: $fotoFile, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $MotorsTable extends Motors with TableInfo<$MotorsTable, Motor> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MotorsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subVarianMeta = const VerificationMeta(
    'subVarian',
  );
  @override
  late final GeneratedColumn<String> subVarian = GeneratedColumn<String>(
    'sub_varian',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _kodeModelMeta = const VerificationMeta(
    'kodeModel',
  );
  @override
  late final GeneratedColumn<String> kodeModel = GeneratedColumn<String>(
    'kode_model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _tahunMulaiMeta = const VerificationMeta(
    'tahunMulai',
  );
  @override
  late final GeneratedColumn<int> tahunMulai = GeneratedColumn<int>(
    'tahun_mulai',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tahunSelesaiMeta = const VerificationMeta(
    'tahunSelesai',
  );
  @override
  late final GeneratedColumn<int> tahunSelesai = GeneratedColumn<int>(
    'tahun_selesai',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kategoriMeta = const VerificationMeta(
    'kategori',
  );
  @override
  late final GeneratedColumn<String> kategori = GeneratedColumn<String>(
    'kategori',
    aliasedName,
    true,
    check: () => kategori.isIn(const ['matic', 'bebek', 'sport']),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fotoFileMeta = const VerificationMeta(
    'fotoFile',
  );
  @override
  late final GeneratedColumn<String> fotoFile = GeneratedColumn<String>(
    'foto_file',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nama,
    subVarian,
    kodeModel,
    tahunMulai,
    tahunSelesai,
    kategori,
    fotoFile,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'motors';
  @override
  VerificationContext validateIntegrity(
    Insertable<Motor> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('sub_varian')) {
      context.handle(
        _subVarianMeta,
        subVarian.isAcceptableOrUnknown(data['sub_varian']!, _subVarianMeta),
      );
    }
    if (data.containsKey('kode_model')) {
      context.handle(
        _kodeModelMeta,
        kodeModel.isAcceptableOrUnknown(data['kode_model']!, _kodeModelMeta),
      );
    }
    if (data.containsKey('tahun_mulai')) {
      context.handle(
        _tahunMulaiMeta,
        tahunMulai.isAcceptableOrUnknown(data['tahun_mulai']!, _tahunMulaiMeta),
      );
    } else if (isInserting) {
      context.missing(_tahunMulaiMeta);
    }
    if (data.containsKey('tahun_selesai')) {
      context.handle(
        _tahunSelesaiMeta,
        tahunSelesai.isAcceptableOrUnknown(
          data['tahun_selesai']!,
          _tahunSelesaiMeta,
        ),
      );
    }
    if (data.containsKey('kategori')) {
      context.handle(
        _kategoriMeta,
        kategori.isAcceptableOrUnknown(data['kategori']!, _kategoriMeta),
      );
    }
    if (data.containsKey('foto_file')) {
      context.handle(
        _fotoFileMeta,
        fotoFile.isAcceptableOrUnknown(data['foto_file']!, _fotoFileMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {nama, subVarian, kodeModel, tahunMulai},
  ];
  @override
  Motor map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Motor(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      subVarian: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sub_varian'],
      )!,
      kodeModel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kode_model'],
      )!,
      tahunMulai: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tahun_mulai'],
      )!,
      tahunSelesai: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tahun_selesai'],
      ),
      kategori: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kategori'],
      ),
      fotoFile: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foto_file'],
      ),
    );
  }

  @override
  $MotorsTable createAlias(String alias) {
    return $MotorsTable(attachedDatabase, alias);
  }
}

class Motor extends DataClass implements Insertable<Motor> {
  final int id;
  final String nama;
  final String subVarian;
  final String kodeModel;
  final int tahunMulai;
  final int? tahunSelesai;
  final String? kategori;
  final String? fotoFile;
  const Motor({
    required this.id,
    required this.nama,
    required this.subVarian,
    required this.kodeModel,
    required this.tahunMulai,
    this.tahunSelesai,
    this.kategori,
    this.fotoFile,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nama'] = Variable<String>(nama);
    map['sub_varian'] = Variable<String>(subVarian);
    map['kode_model'] = Variable<String>(kodeModel);
    map['tahun_mulai'] = Variable<int>(tahunMulai);
    if (!nullToAbsent || tahunSelesai != null) {
      map['tahun_selesai'] = Variable<int>(tahunSelesai);
    }
    if (!nullToAbsent || kategori != null) {
      map['kategori'] = Variable<String>(kategori);
    }
    if (!nullToAbsent || fotoFile != null) {
      map['foto_file'] = Variable<String>(fotoFile);
    }
    return map;
  }

  MotorsCompanion toCompanion(bool nullToAbsent) {
    return MotorsCompanion(
      id: Value(id),
      nama: Value(nama),
      subVarian: Value(subVarian),
      kodeModel: Value(kodeModel),
      tahunMulai: Value(tahunMulai),
      tahunSelesai: tahunSelesai == null && nullToAbsent
          ? const Value.absent()
          : Value(tahunSelesai),
      kategori: kategori == null && nullToAbsent
          ? const Value.absent()
          : Value(kategori),
      fotoFile: fotoFile == null && nullToAbsent
          ? const Value.absent()
          : Value(fotoFile),
    );
  }

  factory Motor.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Motor(
      id: serializer.fromJson<int>(json['id']),
      nama: serializer.fromJson<String>(json['nama']),
      subVarian: serializer.fromJson<String>(json['subVarian']),
      kodeModel: serializer.fromJson<String>(json['kodeModel']),
      tahunMulai: serializer.fromJson<int>(json['tahunMulai']),
      tahunSelesai: serializer.fromJson<int?>(json['tahunSelesai']),
      kategori: serializer.fromJson<String?>(json['kategori']),
      fotoFile: serializer.fromJson<String?>(json['fotoFile']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nama': serializer.toJson<String>(nama),
      'subVarian': serializer.toJson<String>(subVarian),
      'kodeModel': serializer.toJson<String>(kodeModel),
      'tahunMulai': serializer.toJson<int>(tahunMulai),
      'tahunSelesai': serializer.toJson<int?>(tahunSelesai),
      'kategori': serializer.toJson<String?>(kategori),
      'fotoFile': serializer.toJson<String?>(fotoFile),
    };
  }

  Motor copyWith({
    int? id,
    String? nama,
    String? subVarian,
    String? kodeModel,
    int? tahunMulai,
    Value<int?> tahunSelesai = const Value.absent(),
    Value<String?> kategori = const Value.absent(),
    Value<String?> fotoFile = const Value.absent(),
  }) => Motor(
    id: id ?? this.id,
    nama: nama ?? this.nama,
    subVarian: subVarian ?? this.subVarian,
    kodeModel: kodeModel ?? this.kodeModel,
    tahunMulai: tahunMulai ?? this.tahunMulai,
    tahunSelesai: tahunSelesai.present ? tahunSelesai.value : this.tahunSelesai,
    kategori: kategori.present ? kategori.value : this.kategori,
    fotoFile: fotoFile.present ? fotoFile.value : this.fotoFile,
  );
  Motor copyWithCompanion(MotorsCompanion data) {
    return Motor(
      id: data.id.present ? data.id.value : this.id,
      nama: data.nama.present ? data.nama.value : this.nama,
      subVarian: data.subVarian.present ? data.subVarian.value : this.subVarian,
      kodeModel: data.kodeModel.present ? data.kodeModel.value : this.kodeModel,
      tahunMulai: data.tahunMulai.present
          ? data.tahunMulai.value
          : this.tahunMulai,
      tahunSelesai: data.tahunSelesai.present
          ? data.tahunSelesai.value
          : this.tahunSelesai,
      kategori: data.kategori.present ? data.kategori.value : this.kategori,
      fotoFile: data.fotoFile.present ? data.fotoFile.value : this.fotoFile,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Motor(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('subVarian: $subVarian, ')
          ..write('kodeModel: $kodeModel, ')
          ..write('tahunMulai: $tahunMulai, ')
          ..write('tahunSelesai: $tahunSelesai, ')
          ..write('kategori: $kategori, ')
          ..write('fotoFile: $fotoFile')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nama,
    subVarian,
    kodeModel,
    tahunMulai,
    tahunSelesai,
    kategori,
    fotoFile,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Motor &&
          other.id == this.id &&
          other.nama == this.nama &&
          other.subVarian == this.subVarian &&
          other.kodeModel == this.kodeModel &&
          other.tahunMulai == this.tahunMulai &&
          other.tahunSelesai == this.tahunSelesai &&
          other.kategori == this.kategori &&
          other.fotoFile == this.fotoFile);
}

class MotorsCompanion extends UpdateCompanion<Motor> {
  final Value<int> id;
  final Value<String> nama;
  final Value<String> subVarian;
  final Value<String> kodeModel;
  final Value<int> tahunMulai;
  final Value<int?> tahunSelesai;
  final Value<String?> kategori;
  final Value<String?> fotoFile;
  const MotorsCompanion({
    this.id = const Value.absent(),
    this.nama = const Value.absent(),
    this.subVarian = const Value.absent(),
    this.kodeModel = const Value.absent(),
    this.tahunMulai = const Value.absent(),
    this.tahunSelesai = const Value.absent(),
    this.kategori = const Value.absent(),
    this.fotoFile = const Value.absent(),
  });
  MotorsCompanion.insert({
    this.id = const Value.absent(),
    required String nama,
    this.subVarian = const Value.absent(),
    this.kodeModel = const Value.absent(),
    required int tahunMulai,
    this.tahunSelesai = const Value.absent(),
    this.kategori = const Value.absent(),
    this.fotoFile = const Value.absent(),
  }) : nama = Value(nama),
       tahunMulai = Value(tahunMulai);
  static Insertable<Motor> custom({
    Expression<int>? id,
    Expression<String>? nama,
    Expression<String>? subVarian,
    Expression<String>? kodeModel,
    Expression<int>? tahunMulai,
    Expression<int>? tahunSelesai,
    Expression<String>? kategori,
    Expression<String>? fotoFile,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nama != null) 'nama': nama,
      if (subVarian != null) 'sub_varian': subVarian,
      if (kodeModel != null) 'kode_model': kodeModel,
      if (tahunMulai != null) 'tahun_mulai': tahunMulai,
      if (tahunSelesai != null) 'tahun_selesai': tahunSelesai,
      if (kategori != null) 'kategori': kategori,
      if (fotoFile != null) 'foto_file': fotoFile,
    });
  }

  MotorsCompanion copyWith({
    Value<int>? id,
    Value<String>? nama,
    Value<String>? subVarian,
    Value<String>? kodeModel,
    Value<int>? tahunMulai,
    Value<int?>? tahunSelesai,
    Value<String?>? kategori,
    Value<String?>? fotoFile,
  }) {
    return MotorsCompanion(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      subVarian: subVarian ?? this.subVarian,
      kodeModel: kodeModel ?? this.kodeModel,
      tahunMulai: tahunMulai ?? this.tahunMulai,
      tahunSelesai: tahunSelesai ?? this.tahunSelesai,
      kategori: kategori ?? this.kategori,
      fotoFile: fotoFile ?? this.fotoFile,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (subVarian.present) {
      map['sub_varian'] = Variable<String>(subVarian.value);
    }
    if (kodeModel.present) {
      map['kode_model'] = Variable<String>(kodeModel.value);
    }
    if (tahunMulai.present) {
      map['tahun_mulai'] = Variable<int>(tahunMulai.value);
    }
    if (tahunSelesai.present) {
      map['tahun_selesai'] = Variable<int>(tahunSelesai.value);
    }
    if (kategori.present) {
      map['kategori'] = Variable<String>(kategori.value);
    }
    if (fotoFile.present) {
      map['foto_file'] = Variable<String>(fotoFile.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MotorsCompanion(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('subVarian: $subVarian, ')
          ..write('kodeModel: $kodeModel, ')
          ..write('tahunMulai: $tahunMulai, ')
          ..write('tahunSelesai: $tahunSelesai, ')
          ..write('kategori: $kategori, ')
          ..write('fotoFile: $fotoFile')
          ..write(')'))
        .toString();
  }
}

class $SparepartMotorsTable extends SparepartMotors
    with TableInfo<$SparepartMotorsTable, SparepartMotor> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SparepartMotorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sparepartIdMeta = const VerificationMeta(
    'sparepartId',
  );
  @override
  late final GeneratedColumn<int> sparepartId = GeneratedColumn<int>(
    'sparepart_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES spareparts (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _motorIdMeta = const VerificationMeta(
    'motorId',
  );
  @override
  late final GeneratedColumn<int> motorId = GeneratedColumn<int>(
    'motor_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES motors (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [sparepartId, motorId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sparepart_motor';
  @override
  VerificationContext validateIntegrity(
    Insertable<SparepartMotor> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sparepart_id')) {
      context.handle(
        _sparepartIdMeta,
        sparepartId.isAcceptableOrUnknown(
          data['sparepart_id']!,
          _sparepartIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sparepartIdMeta);
    }
    if (data.containsKey('motor_id')) {
      context.handle(
        _motorIdMeta,
        motorId.isAcceptableOrUnknown(data['motor_id']!, _motorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_motorIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sparepartId, motorId};
  @override
  SparepartMotor map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SparepartMotor(
      sparepartId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sparepart_id'],
      )!,
      motorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}motor_id'],
      )!,
    );
  }

  @override
  $SparepartMotorsTable createAlias(String alias) {
    return $SparepartMotorsTable(attachedDatabase, alias);
  }
}

class SparepartMotor extends DataClass implements Insertable<SparepartMotor> {
  final int sparepartId;
  final int motorId;
  const SparepartMotor({required this.sparepartId, required this.motorId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sparepart_id'] = Variable<int>(sparepartId);
    map['motor_id'] = Variable<int>(motorId);
    return map;
  }

  SparepartMotorsCompanion toCompanion(bool nullToAbsent) {
    return SparepartMotorsCompanion(
      sparepartId: Value(sparepartId),
      motorId: Value(motorId),
    );
  }

  factory SparepartMotor.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SparepartMotor(
      sparepartId: serializer.fromJson<int>(json['sparepartId']),
      motorId: serializer.fromJson<int>(json['motorId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sparepartId': serializer.toJson<int>(sparepartId),
      'motorId': serializer.toJson<int>(motorId),
    };
  }

  SparepartMotor copyWith({int? sparepartId, int? motorId}) => SparepartMotor(
    sparepartId: sparepartId ?? this.sparepartId,
    motorId: motorId ?? this.motorId,
  );
  SparepartMotor copyWithCompanion(SparepartMotorsCompanion data) {
    return SparepartMotor(
      sparepartId: data.sparepartId.present
          ? data.sparepartId.value
          : this.sparepartId,
      motorId: data.motorId.present ? data.motorId.value : this.motorId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SparepartMotor(')
          ..write('sparepartId: $sparepartId, ')
          ..write('motorId: $motorId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(sparepartId, motorId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SparepartMotor &&
          other.sparepartId == this.sparepartId &&
          other.motorId == this.motorId);
}

class SparepartMotorsCompanion extends UpdateCompanion<SparepartMotor> {
  final Value<int> sparepartId;
  final Value<int> motorId;
  final Value<int> rowid;
  const SparepartMotorsCompanion({
    this.sparepartId = const Value.absent(),
    this.motorId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SparepartMotorsCompanion.insert({
    required int sparepartId,
    required int motorId,
    this.rowid = const Value.absent(),
  }) : sparepartId = Value(sparepartId),
       motorId = Value(motorId);
  static Insertable<SparepartMotor> custom({
    Expression<int>? sparepartId,
    Expression<int>? motorId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sparepartId != null) 'sparepart_id': sparepartId,
      if (motorId != null) 'motor_id': motorId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SparepartMotorsCompanion copyWith({
    Value<int>? sparepartId,
    Value<int>? motorId,
    Value<int>? rowid,
  }) {
    return SparepartMotorsCompanion(
      sparepartId: sparepartId ?? this.sparepartId,
      motorId: motorId ?? this.motorId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sparepartId.present) {
      map['sparepart_id'] = Variable<int>(sparepartId.value);
    }
    if (motorId.present) {
      map['motor_id'] = Variable<int>(motorId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SparepartMotorsCompanion(')
          ..write('sparepartId: $sparepartId, ')
          ..write('motorId: $motorId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SparepartsTable spareparts = $SparepartsTable(this);
  late final $MotorsTable motors = $MotorsTable(this);
  late final $SparepartMotorsTable sparepartMotors = $SparepartMotorsTable(
    this,
  );
  late final Index idxSparepartMotorMotor = Index(
    'idx_sparepart_motor_motor',
    'CREATE INDEX idx_sparepart_motor_motor ON sparepart_motor (motor_id)',
  );
  late final SparepartDao sparepartDao = SparepartDao(this as AppDatabase);
  late final MotorDao motorDao = MotorDao(this as AppDatabase);
  late final BackupDao backupDao = BackupDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    spareparts,
    motors,
    sparepartMotors,
    idxSparepartMotorMotor,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'spareparts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sparepart_motor', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'motors',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sparepart_motor', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$SparepartsTableCreateCompanionBuilder = SparepartsCompanion Function({
  Value<int> id,
  required String kodePart,
  required String namaResmi,
  Value<String?> namaPasaran,
  Value<int?> hargaCdn,
  Value<int?> hargaJual,
  required String moving,
  Value<String?> catatan,
  Value<String?> fotoFile,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});
typedef $$SparepartsTableUpdateCompanionBuilder = SparepartsCompanion Function({
  Value<int> id,
  Value<String> kodePart,
  Value<String> namaResmi,
  Value<String?> namaPasaran,
  Value<int?> hargaCdn,
  Value<int?> hargaJual,
  Value<String> moving,
  Value<String?> catatan,
  Value<String?> fotoFile,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$SparepartsTableReferences
    extends BaseReferences<_$AppDatabase, $SparepartsTable, Sparepart> {
  $$SparepartsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SparepartMotorsTable, List<SparepartMotor>>
  _sparepartMotorsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.sparepartMotors,
    aliasName: 'spareparts__id__sparepart_motor__sparepart_id',
  );

  $$SparepartMotorsTableProcessedTableManager get sparepartMotorsRefs {
    final manager = $$SparepartMotorsTableTableManager(
      $_db,
      $_db.sparepartMotors,
    ).filter((f) => f.sparepartId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _sparepartMotorsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SparepartsTableFilterComposer
    extends Composer<_$AppDatabase, $SparepartsTable> {
  $$SparepartsTableFilterComposer({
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

  ColumnFilters<String> get kodePart => $composableBuilder(
    column: $table.kodePart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namaResmi => $composableBuilder(
    column: $table.namaResmi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namaPasaran => $composableBuilder(
    column: $table.namaPasaran,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hargaCdn => $composableBuilder(
    column: $table.hargaCdn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hargaJual => $composableBuilder(
    column: $table.hargaJual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moving => $composableBuilder(
    column: $table.moving,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fotoFile => $composableBuilder(
    column: $table.fotoFile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> sparepartMotorsRefs(
    Expression<bool> Function($$SparepartMotorsTableFilterComposer f) f,
  ) {
    final $$SparepartMotorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sparepartMotors,
      getReferencedColumn: (t) => t.sparepartId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SparepartMotorsTableFilterComposer(
            $db: $db,
            $table: $db.sparepartMotors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SparepartsTableOrderingComposer
    extends Composer<_$AppDatabase, $SparepartsTable> {
  $$SparepartsTableOrderingComposer({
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

  ColumnOrderings<String> get kodePart => $composableBuilder(
    column: $table.kodePart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namaResmi => $composableBuilder(
    column: $table.namaResmi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namaPasaran => $composableBuilder(
    column: $table.namaPasaran,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hargaCdn => $composableBuilder(
    column: $table.hargaCdn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hargaJual => $composableBuilder(
    column: $table.hargaJual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moving => $composableBuilder(
    column: $table.moving,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fotoFile => $composableBuilder(
    column: $table.fotoFile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SparepartsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SparepartsTable> {
  $$SparepartsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kodePart =>
      $composableBuilder(column: $table.kodePart, builder: (column) => column);

  GeneratedColumn<String> get namaResmi =>
      $composableBuilder(column: $table.namaResmi, builder: (column) => column);

  GeneratedColumn<String> get namaPasaran => $composableBuilder(
    column: $table.namaPasaran,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hargaCdn =>
      $composableBuilder(column: $table.hargaCdn, builder: (column) => column);

  GeneratedColumn<int> get hargaJual =>
      $composableBuilder(column: $table.hargaJual, builder: (column) => column);

  GeneratedColumn<String> get moving =>
      $composableBuilder(column: $table.moving, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<String> get fotoFile =>
      $composableBuilder(column: $table.fotoFile, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> sparepartMotorsRefs<T extends Object>(
    Expression<T> Function($$SparepartMotorsTableAnnotationComposer a) f,
  ) {
    final $$SparepartMotorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sparepartMotors,
      getReferencedColumn: (t) => t.sparepartId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SparepartMotorsTableAnnotationComposer(
            $db: $db,
            $table: $db.sparepartMotors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SparepartsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SparepartsTable,
          Sparepart,
          $$SparepartsTableFilterComposer,
          $$SparepartsTableOrderingComposer,
          $$SparepartsTableAnnotationComposer,
          $$SparepartsTableCreateCompanionBuilder,
          $$SparepartsTableUpdateCompanionBuilder,
          (Sparepart, $$SparepartsTableReferences),
          Sparepart,
          PrefetchHooks Function({bool sparepartMotorsRefs})
        > {
  $$SparepartsTableTableManager(_$AppDatabase db, $SparepartsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SparepartsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SparepartsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SparepartsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> kodePart = const Value.absent(),
                Value<String> namaResmi = const Value.absent(),
                Value<String?> namaPasaran = const Value.absent(),
                Value<int?> hargaCdn = const Value.absent(),
                Value<int?> hargaJual = const Value.absent(),
                Value<String> moving = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> fotoFile = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SparepartsCompanion(
                id: id,
                kodePart: kodePart,
                namaResmi: namaResmi,
                namaPasaran: namaPasaran,
                hargaCdn: hargaCdn,
                hargaJual: hargaJual,
                moving: moving,
                catatan: catatan,
                fotoFile: fotoFile,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String kodePart,
                required String namaResmi,
                Value<String?> namaPasaran = const Value.absent(),
                Value<int?> hargaCdn = const Value.absent(),
                Value<int?> hargaJual = const Value.absent(),
                required String moving,
                Value<String?> catatan = const Value.absent(),
                Value<String?> fotoFile = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SparepartsCompanion.insert(
                id: id,
                kodePart: kodePart,
                namaResmi: namaResmi,
                namaPasaran: namaPasaran,
                hargaCdn: hargaCdn,
                hargaJual: hargaJual,
                moving: moving,
                catatan: catatan,
                fotoFile: fotoFile,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SparepartsTable, Sparepart>(table),
                  $$SparepartsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sparepartMotorsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (sparepartMotorsRefs) db.sparepartMotors,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (sparepartMotorsRefs)
                    await $_getPrefetchedDataByColumns<
                      Sparepart,
                      $SparepartsTable,
                      SparepartMotor,
                      $SparepartMotorsTable
                    >(
                      currentTable: table,
                      referencedTable: $$SparepartsTableReferences
                          ._sparepartMotorsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SparepartsTableReferences(
                            db,
                            table,
                            p0,
                          ).sparepartMotorsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'sparepart_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SparepartsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SparepartsTable,
      Sparepart,
      $$SparepartsTableFilterComposer,
      $$SparepartsTableOrderingComposer,
      $$SparepartsTableAnnotationComposer,
      $$SparepartsTableCreateCompanionBuilder,
      $$SparepartsTableUpdateCompanionBuilder,
      (Sparepart, $$SparepartsTableReferences),
      Sparepart,
      PrefetchHooks Function({bool sparepartMotorsRefs})
    >;
typedef $$MotorsTableCreateCompanionBuilder = MotorsCompanion Function({
  Value<int> id,
  required String nama,
  Value<String> subVarian,
  Value<String> kodeModel,
  required int tahunMulai,
  Value<int?> tahunSelesai,
  Value<String?> kategori,
  Value<String?> fotoFile,
});
typedef $$MotorsTableUpdateCompanionBuilder = MotorsCompanion Function({
  Value<int> id,
  Value<String> nama,
  Value<String> subVarian,
  Value<String> kodeModel,
  Value<int> tahunMulai,
  Value<int?> tahunSelesai,
  Value<String?> kategori,
  Value<String?> fotoFile,
});

final class $$MotorsTableReferences
    extends BaseReferences<_$AppDatabase, $MotorsTable, Motor> {
  $$MotorsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SparepartMotorsTable, List<SparepartMotor>>
  _sparepartMotorsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.sparepartMotors,
    aliasName: 'motors__id__sparepart_motor__motor_id',
  );

  $$SparepartMotorsTableProcessedTableManager get sparepartMotorsRefs {
    final manager = $$SparepartMotorsTableTableManager(
      $_db,
      $_db.sparepartMotors,
    ).filter((f) => f.motorId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _sparepartMotorsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MotorsTableFilterComposer
    extends Composer<_$AppDatabase, $MotorsTable> {
  $$MotorsTableFilterComposer({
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

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subVarian => $composableBuilder(
    column: $table.subVarian,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kodeModel => $composableBuilder(
    column: $table.kodeModel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tahunMulai => $composableBuilder(
    column: $table.tahunMulai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tahunSelesai => $composableBuilder(
    column: $table.tahunSelesai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kategori => $composableBuilder(
    column: $table.kategori,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fotoFile => $composableBuilder(
    column: $table.fotoFile,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> sparepartMotorsRefs(
    Expression<bool> Function($$SparepartMotorsTableFilterComposer f) f,
  ) {
    final $$SparepartMotorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sparepartMotors,
      getReferencedColumn: (t) => t.motorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SparepartMotorsTableFilterComposer(
            $db: $db,
            $table: $db.sparepartMotors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MotorsTableOrderingComposer
    extends Composer<_$AppDatabase, $MotorsTable> {
  $$MotorsTableOrderingComposer({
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

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subVarian => $composableBuilder(
    column: $table.subVarian,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kodeModel => $composableBuilder(
    column: $table.kodeModel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tahunMulai => $composableBuilder(
    column: $table.tahunMulai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tahunSelesai => $composableBuilder(
    column: $table.tahunSelesai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kategori => $composableBuilder(
    column: $table.kategori,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fotoFile => $composableBuilder(
    column: $table.fotoFile,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MotorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MotorsTable> {
  $$MotorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get subVarian =>
      $composableBuilder(column: $table.subVarian, builder: (column) => column);

  GeneratedColumn<String> get kodeModel =>
      $composableBuilder(column: $table.kodeModel, builder: (column) => column);

  GeneratedColumn<int> get tahunMulai => $composableBuilder(
    column: $table.tahunMulai,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tahunSelesai => $composableBuilder(
    column: $table.tahunSelesai,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kategori =>
      $composableBuilder(column: $table.kategori, builder: (column) => column);

  GeneratedColumn<String> get fotoFile =>
      $composableBuilder(column: $table.fotoFile, builder: (column) => column);

  Expression<T> sparepartMotorsRefs<T extends Object>(
    Expression<T> Function($$SparepartMotorsTableAnnotationComposer a) f,
  ) {
    final $$SparepartMotorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sparepartMotors,
      getReferencedColumn: (t) => t.motorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SparepartMotorsTableAnnotationComposer(
            $db: $db,
            $table: $db.sparepartMotors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MotorsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MotorsTable,
          Motor,
          $$MotorsTableFilterComposer,
          $$MotorsTableOrderingComposer,
          $$MotorsTableAnnotationComposer,
          $$MotorsTableCreateCompanionBuilder,
          $$MotorsTableUpdateCompanionBuilder,
          (Motor, $$MotorsTableReferences),
          Motor,
          PrefetchHooks Function({bool sparepartMotorsRefs})
        > {
  $$MotorsTableTableManager(_$AppDatabase db, $MotorsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MotorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MotorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MotorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String> subVarian = const Value.absent(),
                Value<String> kodeModel = const Value.absent(),
                Value<int> tahunMulai = const Value.absent(),
                Value<int?> tahunSelesai = const Value.absent(),
                Value<String?> kategori = const Value.absent(),
                Value<String?> fotoFile = const Value.absent(),
              }) => MotorsCompanion(
                id: id,
                nama: nama,
                subVarian: subVarian,
                kodeModel: kodeModel,
                tahunMulai: tahunMulai,
                tahunSelesai: tahunSelesai,
                kategori: kategori,
                fotoFile: fotoFile,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nama,
                Value<String> subVarian = const Value.absent(),
                Value<String> kodeModel = const Value.absent(),
                required int tahunMulai,
                Value<int?> tahunSelesai = const Value.absent(),
                Value<String?> kategori = const Value.absent(),
                Value<String?> fotoFile = const Value.absent(),
              }) => MotorsCompanion.insert(
                id: id,
                nama: nama,
                subVarian: subVarian,
                kodeModel: kodeModel,
                tahunMulai: tahunMulai,
                tahunSelesai: tahunSelesai,
                kategori: kategori,
                fotoFile: fotoFile,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MotorsTable, Motor>(table),
                  $$MotorsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sparepartMotorsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (sparepartMotorsRefs) db.sparepartMotors,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (sparepartMotorsRefs)
                    await $_getPrefetchedDataByColumns<
                      Motor,
                      $MotorsTable,
                      SparepartMotor,
                      $SparepartMotorsTable
                    >(
                      currentTable: table,
                      referencedTable: $$MotorsTableReferences
                          ._sparepartMotorsRefsTable(db),
                      managerFromTypedResult: (p0) => $$MotorsTableReferences(
                        db,
                        table,
                        p0,
                      ).sparepartMotorsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'motor_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MotorsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MotorsTable,
      Motor,
      $$MotorsTableFilterComposer,
      $$MotorsTableOrderingComposer,
      $$MotorsTableAnnotationComposer,
      $$MotorsTableCreateCompanionBuilder,
      $$MotorsTableUpdateCompanionBuilder,
      (Motor, $$MotorsTableReferences),
      Motor,
      PrefetchHooks Function({bool sparepartMotorsRefs})
    >;
typedef $$SparepartMotorsTableCreateCompanionBuilder =
    SparepartMotorsCompanion Function({
      required int sparepartId,
      required int motorId,
      Value<int> rowid,
    });
typedef $$SparepartMotorsTableUpdateCompanionBuilder =
    SparepartMotorsCompanion Function({
      Value<int> sparepartId,
      Value<int> motorId,
      Value<int> rowid,
    });

final class $$SparepartMotorsTableReferences
    extends
        BaseReferences<_$AppDatabase, $SparepartMotorsTable, SparepartMotor> {
  $$SparepartMotorsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SparepartsTable _sparepartIdTable(_$AppDatabase db) => db.spareparts
      .createAlias('sparepart_motor__sparepart_id__spareparts__id');

  $$SparepartsTableProcessedTableManager get sparepartId {
    final $_column = $_itemColumn<int>('sparepart_id')!;

    final manager = $$SparepartsTableTableManager(
      $_db,
      $_db.spareparts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sparepartIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MotorsTable _motorIdTable(_$AppDatabase db) =>
      db.motors.createAlias('sparepart_motor__motor_id__motors__id');

  $$MotorsTableProcessedTableManager get motorId {
    final $_column = $_itemColumn<int>('motor_id')!;

    final manager = $$MotorsTableTableManager(
      $_db,
      $_db.motors,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_motorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SparepartMotorsTableFilterComposer
    extends Composer<_$AppDatabase, $SparepartMotorsTable> {
  $$SparepartMotorsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$SparepartsTableFilterComposer get sparepartId {
    final $$SparepartsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sparepartId,
      referencedTable: $db.spareparts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SparepartsTableFilterComposer(
            $db: $db,
            $table: $db.spareparts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MotorsTableFilterComposer get motorId {
    final $$MotorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.motorId,
      referencedTable: $db.motors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MotorsTableFilterComposer(
            $db: $db,
            $table: $db.motors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SparepartMotorsTableOrderingComposer
    extends Composer<_$AppDatabase, $SparepartMotorsTable> {
  $$SparepartMotorsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$SparepartsTableOrderingComposer get sparepartId {
    final $$SparepartsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sparepartId,
      referencedTable: $db.spareparts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SparepartsTableOrderingComposer(
            $db: $db,
            $table: $db.spareparts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MotorsTableOrderingComposer get motorId {
    final $$MotorsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.motorId,
      referencedTable: $db.motors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MotorsTableOrderingComposer(
            $db: $db,
            $table: $db.motors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SparepartMotorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SparepartMotorsTable> {
  $$SparepartMotorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$SparepartsTableAnnotationComposer get sparepartId {
    final $$SparepartsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sparepartId,
      referencedTable: $db.spareparts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SparepartsTableAnnotationComposer(
            $db: $db,
            $table: $db.spareparts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MotorsTableAnnotationComposer get motorId {
    final $$MotorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.motorId,
      referencedTable: $db.motors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MotorsTableAnnotationComposer(
            $db: $db,
            $table: $db.motors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SparepartMotorsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SparepartMotorsTable,
          SparepartMotor,
          $$SparepartMotorsTableFilterComposer,
          $$SparepartMotorsTableOrderingComposer,
          $$SparepartMotorsTableAnnotationComposer,
          $$SparepartMotorsTableCreateCompanionBuilder,
          $$SparepartMotorsTableUpdateCompanionBuilder,
          (SparepartMotor, $$SparepartMotorsTableReferences),
          SparepartMotor,
          PrefetchHooks Function({bool sparepartId, bool motorId})
        > {
  $$SparepartMotorsTableTableManager(
    _$AppDatabase db,
    $SparepartMotorsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SparepartMotorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SparepartMotorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SparepartMotorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> sparepartId = const Value.absent(),
                Value<int> motorId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SparepartMotorsCompanion(
                sparepartId: sparepartId,
                motorId: motorId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int sparepartId,
                required int motorId,
                Value<int> rowid = const Value.absent(),
              }) => SparepartMotorsCompanion.insert(
                sparepartId: sparepartId,
                motorId: motorId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SparepartMotorsTable, SparepartMotor>(table),
                  $$SparepartMotorsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sparepartId = false, motorId = false}) {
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
                    if (sparepartId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.sparepartId,
                        referencedTable: $$SparepartMotorsTableReferences
                            ._sparepartIdTable(db),
                        referencedColumn: $$SparepartMotorsTableReferences
                            ._sparepartIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (motorId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.motorId,
                        referencedTable: $$SparepartMotorsTableReferences
                            ._motorIdTable(db),
                        referencedColumn: $$SparepartMotorsTableReferences
                            ._motorIdTable(db)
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

typedef $$SparepartMotorsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SparepartMotorsTable,
      SparepartMotor,
      $$SparepartMotorsTableFilterComposer,
      $$SparepartMotorsTableOrderingComposer,
      $$SparepartMotorsTableAnnotationComposer,
      $$SparepartMotorsTableCreateCompanionBuilder,
      $$SparepartMotorsTableUpdateCompanionBuilder,
      (SparepartMotor, $$SparepartMotorsTableReferences),
      SparepartMotor,
      PrefetchHooks Function({bool sparepartId, bool motorId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SparepartsTableTableManager get spareparts =>
      $$SparepartsTableTableManager(_db, _db.spareparts);
  $$MotorsTableTableManager get motors =>
      $$MotorsTableTableManager(_db, _db.motors);
  $$SparepartMotorsTableTableManager get sparepartMotors =>
      $$SparepartMotorsTableTableManager(_db, _db.sparepartMotors);
}
