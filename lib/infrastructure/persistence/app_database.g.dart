// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ModelosTable extends Modelos with TableInfo<$ModelosTable, Modelo> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ModelosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, nome];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'modelos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Modelo> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Modelo map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Modelo(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
    );
  }

  @override
  $ModelosTable createAlias(String alias) {
    return $ModelosTable(attachedDatabase, alias);
  }
}

class Modelo extends DataClass implements Insertable<Modelo> {
  final String id;
  final String nome;
  const Modelo({required this.id, required this.nome});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nome'] = Variable<String>(nome);
    return map;
  }

  ModelosCompanion toCompanion(bool nullToAbsent) {
    return ModelosCompanion(id: Value(id), nome: Value(nome));
  }

  factory Modelo.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Modelo(
      id: serializer.fromJson<String>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nome': serializer.toJson<String>(nome),
    };
  }

  Modelo copyWith({String? id, String? nome}) =>
      Modelo(id: id ?? this.id, nome: nome ?? this.nome);
  Modelo copyWithCompanion(ModelosCompanion data) {
    return Modelo(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Modelo(')
          ..write('id: $id, ')
          ..write('nome: $nome')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nome);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Modelo && other.id == this.id && other.nome == this.nome);
}

class ModelosCompanion extends UpdateCompanion<Modelo> {
  final Value<String> id;
  final Value<String> nome;
  final Value<int> rowid;
  const ModelosCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ModelosCompanion.insert({
    required String id,
    required String nome,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nome = Value(nome);
  static Insertable<Modelo> custom({
    Expression<String>? id,
    Expression<String>? nome,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ModelosCompanion copyWith({
    Value<String>? id,
    Value<String>? nome,
    Value<int>? rowid,
  }) {
    return ModelosCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ModelosCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ItensModeloTable extends ItensModelo
    with TableInfo<$ItensModeloTable, ItensModeloData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItensModeloTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _modeloIdMeta = const VerificationMeta(
    'modeloId',
  );
  @override
  late final GeneratedColumn<String> modeloId = GeneratedColumn<String>(
    'modelo_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _produtoMeta = const VerificationMeta(
    'produto',
  );
  @override
  late final GeneratedColumn<String> produto = GeneratedColumn<String>(
    'produto',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantidadeMeta = const VerificationMeta(
    'quantidade',
  );
  @override
  late final GeneratedColumn<double> quantidade = GeneratedColumn<double>(
    'quantidade',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unidadeMeta = const VerificationMeta(
    'unidade',
  );
  @override
  late final GeneratedColumn<String> unidade = GeneratedColumn<String>(
    'unidade',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoriaMeta = const VerificationMeta(
    'categoria',
  );
  @override
  late final GeneratedColumn<String> categoria = GeneratedColumn<String>(
    'categoria',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ordemCadastroMeta = const VerificationMeta(
    'ordemCadastro',
  );
  @override
  late final GeneratedColumn<int> ordemCadastro = GeneratedColumn<int>(
    'ordem_cadastro',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    modeloId,
    produto,
    quantidade,
    unidade,
    categoria,
    ordemCadastro,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'itens_modelo';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItensModeloData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('modelo_id')) {
      context.handle(
        _modeloIdMeta,
        modeloId.isAcceptableOrUnknown(data['modelo_id']!, _modeloIdMeta),
      );
    } else if (isInserting) {
      context.missing(_modeloIdMeta);
    }
    if (data.containsKey('produto')) {
      context.handle(
        _produtoMeta,
        produto.isAcceptableOrUnknown(data['produto']!, _produtoMeta),
      );
    } else if (isInserting) {
      context.missing(_produtoMeta);
    }
    if (data.containsKey('quantidade')) {
      context.handle(
        _quantidadeMeta,
        quantidade.isAcceptableOrUnknown(data['quantidade']!, _quantidadeMeta),
      );
    } else if (isInserting) {
      context.missing(_quantidadeMeta);
    }
    if (data.containsKey('unidade')) {
      context.handle(
        _unidadeMeta,
        unidade.isAcceptableOrUnknown(data['unidade']!, _unidadeMeta),
      );
    } else if (isInserting) {
      context.missing(_unidadeMeta);
    }
    if (data.containsKey('categoria')) {
      context.handle(
        _categoriaMeta,
        categoria.isAcceptableOrUnknown(data['categoria']!, _categoriaMeta),
      );
    } else if (isInserting) {
      context.missing(_categoriaMeta);
    }
    if (data.containsKey('ordem_cadastro')) {
      context.handle(
        _ordemCadastroMeta,
        ordemCadastro.isAcceptableOrUnknown(
          data['ordem_cadastro']!,
          _ordemCadastroMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ordemCadastroMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ItensModeloData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItensModeloData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      modeloId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modelo_id'],
      )!,
      produto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}produto'],
      )!,
      quantidade: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantidade'],
      )!,
      unidade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unidade'],
      )!,
      categoria: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}categoria'],
      )!,
      ordemCadastro: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ordem_cadastro'],
      )!,
    );
  }

  @override
  $ItensModeloTable createAlias(String alias) {
    return $ItensModeloTable(attachedDatabase, alias);
  }
}

class ItensModeloData extends DataClass implements Insertable<ItensModeloData> {
  final int id;
  final String modeloId;
  final String produto;
  final double quantidade;
  final String unidade;
  final String categoria;
  final int ordemCadastro;
  const ItensModeloData({
    required this.id,
    required this.modeloId,
    required this.produto,
    required this.quantidade,
    required this.unidade,
    required this.categoria,
    required this.ordemCadastro,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['modelo_id'] = Variable<String>(modeloId);
    map['produto'] = Variable<String>(produto);
    map['quantidade'] = Variable<double>(quantidade);
    map['unidade'] = Variable<String>(unidade);
    map['categoria'] = Variable<String>(categoria);
    map['ordem_cadastro'] = Variable<int>(ordemCadastro);
    return map;
  }

  ItensModeloCompanion toCompanion(bool nullToAbsent) {
    return ItensModeloCompanion(
      id: Value(id),
      modeloId: Value(modeloId),
      produto: Value(produto),
      quantidade: Value(quantidade),
      unidade: Value(unidade),
      categoria: Value(categoria),
      ordemCadastro: Value(ordemCadastro),
    );
  }

  factory ItensModeloData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItensModeloData(
      id: serializer.fromJson<int>(json['id']),
      modeloId: serializer.fromJson<String>(json['modeloId']),
      produto: serializer.fromJson<String>(json['produto']),
      quantidade: serializer.fromJson<double>(json['quantidade']),
      unidade: serializer.fromJson<String>(json['unidade']),
      categoria: serializer.fromJson<String>(json['categoria']),
      ordemCadastro: serializer.fromJson<int>(json['ordemCadastro']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'modeloId': serializer.toJson<String>(modeloId),
      'produto': serializer.toJson<String>(produto),
      'quantidade': serializer.toJson<double>(quantidade),
      'unidade': serializer.toJson<String>(unidade),
      'categoria': serializer.toJson<String>(categoria),
      'ordemCadastro': serializer.toJson<int>(ordemCadastro),
    };
  }

  ItensModeloData copyWith({
    int? id,
    String? modeloId,
    String? produto,
    double? quantidade,
    String? unidade,
    String? categoria,
    int? ordemCadastro,
  }) => ItensModeloData(
    id: id ?? this.id,
    modeloId: modeloId ?? this.modeloId,
    produto: produto ?? this.produto,
    quantidade: quantidade ?? this.quantidade,
    unidade: unidade ?? this.unidade,
    categoria: categoria ?? this.categoria,
    ordemCadastro: ordemCadastro ?? this.ordemCadastro,
  );
  ItensModeloData copyWithCompanion(ItensModeloCompanion data) {
    return ItensModeloData(
      id: data.id.present ? data.id.value : this.id,
      modeloId: data.modeloId.present ? data.modeloId.value : this.modeloId,
      produto: data.produto.present ? data.produto.value : this.produto,
      quantidade: data.quantidade.present
          ? data.quantidade.value
          : this.quantidade,
      unidade: data.unidade.present ? data.unidade.value : this.unidade,
      categoria: data.categoria.present ? data.categoria.value : this.categoria,
      ordemCadastro: data.ordemCadastro.present
          ? data.ordemCadastro.value
          : this.ordemCadastro,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItensModeloData(')
          ..write('id: $id, ')
          ..write('modeloId: $modeloId, ')
          ..write('produto: $produto, ')
          ..write('quantidade: $quantidade, ')
          ..write('unidade: $unidade, ')
          ..write('categoria: $categoria, ')
          ..write('ordemCadastro: $ordemCadastro')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    modeloId,
    produto,
    quantidade,
    unidade,
    categoria,
    ordemCadastro,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItensModeloData &&
          other.id == this.id &&
          other.modeloId == this.modeloId &&
          other.produto == this.produto &&
          other.quantidade == this.quantidade &&
          other.unidade == this.unidade &&
          other.categoria == this.categoria &&
          other.ordemCadastro == this.ordemCadastro);
}

class ItensModeloCompanion extends UpdateCompanion<ItensModeloData> {
  final Value<int> id;
  final Value<String> modeloId;
  final Value<String> produto;
  final Value<double> quantidade;
  final Value<String> unidade;
  final Value<String> categoria;
  final Value<int> ordemCadastro;
  const ItensModeloCompanion({
    this.id = const Value.absent(),
    this.modeloId = const Value.absent(),
    this.produto = const Value.absent(),
    this.quantidade = const Value.absent(),
    this.unidade = const Value.absent(),
    this.categoria = const Value.absent(),
    this.ordemCadastro = const Value.absent(),
  });
  ItensModeloCompanion.insert({
    this.id = const Value.absent(),
    required String modeloId,
    required String produto,
    required double quantidade,
    required String unidade,
    required String categoria,
    required int ordemCadastro,
  }) : modeloId = Value(modeloId),
       produto = Value(produto),
       quantidade = Value(quantidade),
       unidade = Value(unidade),
       categoria = Value(categoria),
       ordemCadastro = Value(ordemCadastro);
  static Insertable<ItensModeloData> custom({
    Expression<int>? id,
    Expression<String>? modeloId,
    Expression<String>? produto,
    Expression<double>? quantidade,
    Expression<String>? unidade,
    Expression<String>? categoria,
    Expression<int>? ordemCadastro,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (modeloId != null) 'modelo_id': modeloId,
      if (produto != null) 'produto': produto,
      if (quantidade != null) 'quantidade': quantidade,
      if (unidade != null) 'unidade': unidade,
      if (categoria != null) 'categoria': categoria,
      if (ordemCadastro != null) 'ordem_cadastro': ordemCadastro,
    });
  }

  ItensModeloCompanion copyWith({
    Value<int>? id,
    Value<String>? modeloId,
    Value<String>? produto,
    Value<double>? quantidade,
    Value<String>? unidade,
    Value<String>? categoria,
    Value<int>? ordemCadastro,
  }) {
    return ItensModeloCompanion(
      id: id ?? this.id,
      modeloId: modeloId ?? this.modeloId,
      produto: produto ?? this.produto,
      quantidade: quantidade ?? this.quantidade,
      unidade: unidade ?? this.unidade,
      categoria: categoria ?? this.categoria,
      ordemCadastro: ordemCadastro ?? this.ordemCadastro,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (modeloId.present) {
      map['modelo_id'] = Variable<String>(modeloId.value);
    }
    if (produto.present) {
      map['produto'] = Variable<String>(produto.value);
    }
    if (quantidade.present) {
      map['quantidade'] = Variable<double>(quantidade.value);
    }
    if (unidade.present) {
      map['unidade'] = Variable<String>(unidade.value);
    }
    if (categoria.present) {
      map['categoria'] = Variable<String>(categoria.value);
    }
    if (ordemCadastro.present) {
      map['ordem_cadastro'] = Variable<int>(ordemCadastro.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItensModeloCompanion(')
          ..write('id: $id, ')
          ..write('modeloId: $modeloId, ')
          ..write('produto: $produto, ')
          ..write('quantidade: $quantidade, ')
          ..write('unidade: $unidade, ')
          ..write('categoria: $categoria, ')
          ..write('ordemCadastro: $ordemCadastro')
          ..write(')'))
        .toString();
  }
}

class $CompraSessaoCabecalhoTable extends CompraSessaoCabecalho
    with TableInfo<$CompraSessaoCabecalhoTable, CompraSessaoCabecalhoData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CompraSessaoCabecalhoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeloIdMeta = const VerificationMeta(
    'modeloId',
  );
  @override
  late final GeneratedColumn<String> modeloId = GeneratedColumn<String>(
    'modelo_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeloNomeMeta = const VerificationMeta(
    'modeloNome',
  );
  @override
  late final GeneratedColumn<String> modeloNome = GeneratedColumn<String>(
    'modelo_nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataCompraEpochMeta = const VerificationMeta(
    'dataCompraEpoch',
  );
  @override
  late final GeneratedColumn<int> dataCompraEpoch = GeneratedColumn<int>(
    'data_compra_epoch',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    modeloId,
    modeloNome,
    dataCompraEpoch,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'compra_sessao_cabecalho';
  @override
  VerificationContext validateIntegrity(
    Insertable<CompraSessaoCabecalhoData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('modelo_id')) {
      context.handle(
        _modeloIdMeta,
        modeloId.isAcceptableOrUnknown(data['modelo_id']!, _modeloIdMeta),
      );
    } else if (isInserting) {
      context.missing(_modeloIdMeta);
    }
    if (data.containsKey('modelo_nome')) {
      context.handle(
        _modeloNomeMeta,
        modeloNome.isAcceptableOrUnknown(data['modelo_nome']!, _modeloNomeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeloNomeMeta);
    }
    if (data.containsKey('data_compra_epoch')) {
      context.handle(
        _dataCompraEpochMeta,
        dataCompraEpoch.isAcceptableOrUnknown(
          data['data_compra_epoch']!,
          _dataCompraEpochMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dataCompraEpochMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CompraSessaoCabecalhoData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CompraSessaoCabecalhoData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      modeloId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modelo_id'],
      )!,
      modeloNome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modelo_nome'],
      )!,
      dataCompraEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}data_compra_epoch'],
      )!,
    );
  }

  @override
  $CompraSessaoCabecalhoTable createAlias(String alias) {
    return $CompraSessaoCabecalhoTable(attachedDatabase, alias);
  }
}

class CompraSessaoCabecalhoData extends DataClass
    implements Insertable<CompraSessaoCabecalhoData> {
  final String id;
  final String modeloId;
  final String modeloNome;
  final int dataCompraEpoch;
  const CompraSessaoCabecalhoData({
    required this.id,
    required this.modeloId,
    required this.modeloNome,
    required this.dataCompraEpoch,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['modelo_id'] = Variable<String>(modeloId);
    map['modelo_nome'] = Variable<String>(modeloNome);
    map['data_compra_epoch'] = Variable<int>(dataCompraEpoch);
    return map;
  }

  CompraSessaoCabecalhoCompanion toCompanion(bool nullToAbsent) {
    return CompraSessaoCabecalhoCompanion(
      id: Value(id),
      modeloId: Value(modeloId),
      modeloNome: Value(modeloNome),
      dataCompraEpoch: Value(dataCompraEpoch),
    );
  }

  factory CompraSessaoCabecalhoData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CompraSessaoCabecalhoData(
      id: serializer.fromJson<String>(json['id']),
      modeloId: serializer.fromJson<String>(json['modeloId']),
      modeloNome: serializer.fromJson<String>(json['modeloNome']),
      dataCompraEpoch: serializer.fromJson<int>(json['dataCompraEpoch']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'modeloId': serializer.toJson<String>(modeloId),
      'modeloNome': serializer.toJson<String>(modeloNome),
      'dataCompraEpoch': serializer.toJson<int>(dataCompraEpoch),
    };
  }

  CompraSessaoCabecalhoData copyWith({
    String? id,
    String? modeloId,
    String? modeloNome,
    int? dataCompraEpoch,
  }) => CompraSessaoCabecalhoData(
    id: id ?? this.id,
    modeloId: modeloId ?? this.modeloId,
    modeloNome: modeloNome ?? this.modeloNome,
    dataCompraEpoch: dataCompraEpoch ?? this.dataCompraEpoch,
  );
  CompraSessaoCabecalhoData copyWithCompanion(
    CompraSessaoCabecalhoCompanion data,
  ) {
    return CompraSessaoCabecalhoData(
      id: data.id.present ? data.id.value : this.id,
      modeloId: data.modeloId.present ? data.modeloId.value : this.modeloId,
      modeloNome: data.modeloNome.present
          ? data.modeloNome.value
          : this.modeloNome,
      dataCompraEpoch: data.dataCompraEpoch.present
          ? data.dataCompraEpoch.value
          : this.dataCompraEpoch,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CompraSessaoCabecalhoData(')
          ..write('id: $id, ')
          ..write('modeloId: $modeloId, ')
          ..write('modeloNome: $modeloNome, ')
          ..write('dataCompraEpoch: $dataCompraEpoch')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, modeloId, modeloNome, dataCompraEpoch);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CompraSessaoCabecalhoData &&
          other.id == this.id &&
          other.modeloId == this.modeloId &&
          other.modeloNome == this.modeloNome &&
          other.dataCompraEpoch == this.dataCompraEpoch);
}

class CompraSessaoCabecalhoCompanion
    extends UpdateCompanion<CompraSessaoCabecalhoData> {
  final Value<String> id;
  final Value<String> modeloId;
  final Value<String> modeloNome;
  final Value<int> dataCompraEpoch;
  final Value<int> rowid;
  const CompraSessaoCabecalhoCompanion({
    this.id = const Value.absent(),
    this.modeloId = const Value.absent(),
    this.modeloNome = const Value.absent(),
    this.dataCompraEpoch = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CompraSessaoCabecalhoCompanion.insert({
    required String id,
    required String modeloId,
    required String modeloNome,
    required int dataCompraEpoch,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       modeloId = Value(modeloId),
       modeloNome = Value(modeloNome),
       dataCompraEpoch = Value(dataCompraEpoch);
  static Insertable<CompraSessaoCabecalhoData> custom({
    Expression<String>? id,
    Expression<String>? modeloId,
    Expression<String>? modeloNome,
    Expression<int>? dataCompraEpoch,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (modeloId != null) 'modelo_id': modeloId,
      if (modeloNome != null) 'modelo_nome': modeloNome,
      if (dataCompraEpoch != null) 'data_compra_epoch': dataCompraEpoch,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CompraSessaoCabecalhoCompanion copyWith({
    Value<String>? id,
    Value<String>? modeloId,
    Value<String>? modeloNome,
    Value<int>? dataCompraEpoch,
    Value<int>? rowid,
  }) {
    return CompraSessaoCabecalhoCompanion(
      id: id ?? this.id,
      modeloId: modeloId ?? this.modeloId,
      modeloNome: modeloNome ?? this.modeloNome,
      dataCompraEpoch: dataCompraEpoch ?? this.dataCompraEpoch,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (modeloId.present) {
      map['modelo_id'] = Variable<String>(modeloId.value);
    }
    if (modeloNome.present) {
      map['modelo_nome'] = Variable<String>(modeloNome.value);
    }
    if (dataCompraEpoch.present) {
      map['data_compra_epoch'] = Variable<int>(dataCompraEpoch.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CompraSessaoCabecalhoCompanion(')
          ..write('id: $id, ')
          ..write('modeloId: $modeloId, ')
          ..write('modeloNome: $modeloNome, ')
          ..write('dataCompraEpoch: $dataCompraEpoch, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CompraSessaoItensTable extends CompraSessaoItens
    with TableInfo<$CompraSessaoItensTable, CompraSessaoIten> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CompraSessaoItensTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sessaoIdMeta = const VerificationMeta(
    'sessaoId',
  );
  @override
  late final GeneratedColumn<String> sessaoId = GeneratedColumn<String>(
    'sessao_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _produtoMeta = const VerificationMeta(
    'produto',
  );
  @override
  late final GeneratedColumn<String> produto = GeneratedColumn<String>(
    'produto',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantidadeMeta = const VerificationMeta(
    'quantidade',
  );
  @override
  late final GeneratedColumn<double> quantidade = GeneratedColumn<double>(
    'quantidade',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unidadeMeta = const VerificationMeta(
    'unidade',
  );
  @override
  late final GeneratedColumn<String> unidade = GeneratedColumn<String>(
    'unidade',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoriaMeta = const VerificationMeta(
    'categoria',
  );
  @override
  late final GeneratedColumn<String> categoria = GeneratedColumn<String>(
    'categoria',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ordemCadastroMeta = const VerificationMeta(
    'ordemCadastro',
  );
  @override
  late final GeneratedColumn<int> ordemCadastro = GeneratedColumn<int>(
    'ordem_cadastro',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _compradoMeta = const VerificationMeta(
    'comprado',
  );
  @override
  late final GeneratedColumn<bool> comprado = GeneratedColumn<bool>(
    'comprado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("comprado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _mercadoMeta = const VerificationMeta(
    'mercado',
  );
  @override
  late final GeneratedColumn<String> mercado = GeneratedColumn<String>(
    'mercado',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<double> valor = GeneratedColumn<double>(
    'valor',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessaoId,
    produto,
    quantidade,
    unidade,
    categoria,
    ordemCadastro,
    comprado,
    mercado,
    valor,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'compra_sessao_itens';
  @override
  VerificationContext validateIntegrity(
    Insertable<CompraSessaoIten> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sessao_id')) {
      context.handle(
        _sessaoIdMeta,
        sessaoId.isAcceptableOrUnknown(data['sessao_id']!, _sessaoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessaoIdMeta);
    }
    if (data.containsKey('produto')) {
      context.handle(
        _produtoMeta,
        produto.isAcceptableOrUnknown(data['produto']!, _produtoMeta),
      );
    } else if (isInserting) {
      context.missing(_produtoMeta);
    }
    if (data.containsKey('quantidade')) {
      context.handle(
        _quantidadeMeta,
        quantidade.isAcceptableOrUnknown(data['quantidade']!, _quantidadeMeta),
      );
    } else if (isInserting) {
      context.missing(_quantidadeMeta);
    }
    if (data.containsKey('unidade')) {
      context.handle(
        _unidadeMeta,
        unidade.isAcceptableOrUnknown(data['unidade']!, _unidadeMeta),
      );
    } else if (isInserting) {
      context.missing(_unidadeMeta);
    }
    if (data.containsKey('categoria')) {
      context.handle(
        _categoriaMeta,
        categoria.isAcceptableOrUnknown(data['categoria']!, _categoriaMeta),
      );
    } else if (isInserting) {
      context.missing(_categoriaMeta);
    }
    if (data.containsKey('ordem_cadastro')) {
      context.handle(
        _ordemCadastroMeta,
        ordemCadastro.isAcceptableOrUnknown(
          data['ordem_cadastro']!,
          _ordemCadastroMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ordemCadastroMeta);
    }
    if (data.containsKey('comprado')) {
      context.handle(
        _compradoMeta,
        comprado.isAcceptableOrUnknown(data['comprado']!, _compradoMeta),
      );
    }
    if (data.containsKey('mercado')) {
      context.handle(
        _mercadoMeta,
        mercado.isAcceptableOrUnknown(data['mercado']!, _mercadoMeta),
      );
    }
    if (data.containsKey('valor')) {
      context.handle(
        _valorMeta,
        valor.isAcceptableOrUnknown(data['valor']!, _valorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CompraSessaoIten map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CompraSessaoIten(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sessaoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sessao_id'],
      )!,
      produto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}produto'],
      )!,
      quantidade: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantidade'],
      )!,
      unidade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unidade'],
      )!,
      categoria: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}categoria'],
      )!,
      ordemCadastro: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ordem_cadastro'],
      )!,
      comprado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}comprado'],
      )!,
      mercado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mercado'],
      ),
      valor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}valor'],
      ),
    );
  }

  @override
  $CompraSessaoItensTable createAlias(String alias) {
    return $CompraSessaoItensTable(attachedDatabase, alias);
  }
}

class CompraSessaoIten extends DataClass
    implements Insertable<CompraSessaoIten> {
  final int id;
  final String sessaoId;
  final String produto;
  final double quantidade;
  final String unidade;
  final String categoria;
  final int ordemCadastro;
  final bool comprado;
  final String? mercado;
  final double? valor;
  const CompraSessaoIten({
    required this.id,
    required this.sessaoId,
    required this.produto,
    required this.quantidade,
    required this.unidade,
    required this.categoria,
    required this.ordemCadastro,
    required this.comprado,
    this.mercado,
    this.valor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['sessao_id'] = Variable<String>(sessaoId);
    map['produto'] = Variable<String>(produto);
    map['quantidade'] = Variable<double>(quantidade);
    map['unidade'] = Variable<String>(unidade);
    map['categoria'] = Variable<String>(categoria);
    map['ordem_cadastro'] = Variable<int>(ordemCadastro);
    map['comprado'] = Variable<bool>(comprado);
    if (!nullToAbsent || mercado != null) {
      map['mercado'] = Variable<String>(mercado);
    }
    if (!nullToAbsent || valor != null) {
      map['valor'] = Variable<double>(valor);
    }
    return map;
  }

  CompraSessaoItensCompanion toCompanion(bool nullToAbsent) {
    return CompraSessaoItensCompanion(
      id: Value(id),
      sessaoId: Value(sessaoId),
      produto: Value(produto),
      quantidade: Value(quantidade),
      unidade: Value(unidade),
      categoria: Value(categoria),
      ordemCadastro: Value(ordemCadastro),
      comprado: Value(comprado),
      mercado: mercado == null && nullToAbsent
          ? const Value.absent()
          : Value(mercado),
      valor: valor == null && nullToAbsent
          ? const Value.absent()
          : Value(valor),
    );
  }

  factory CompraSessaoIten.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CompraSessaoIten(
      id: serializer.fromJson<int>(json['id']),
      sessaoId: serializer.fromJson<String>(json['sessaoId']),
      produto: serializer.fromJson<String>(json['produto']),
      quantidade: serializer.fromJson<double>(json['quantidade']),
      unidade: serializer.fromJson<String>(json['unidade']),
      categoria: serializer.fromJson<String>(json['categoria']),
      ordemCadastro: serializer.fromJson<int>(json['ordemCadastro']),
      comprado: serializer.fromJson<bool>(json['comprado']),
      mercado: serializer.fromJson<String?>(json['mercado']),
      valor: serializer.fromJson<double?>(json['valor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessaoId': serializer.toJson<String>(sessaoId),
      'produto': serializer.toJson<String>(produto),
      'quantidade': serializer.toJson<double>(quantidade),
      'unidade': serializer.toJson<String>(unidade),
      'categoria': serializer.toJson<String>(categoria),
      'ordemCadastro': serializer.toJson<int>(ordemCadastro),
      'comprado': serializer.toJson<bool>(comprado),
      'mercado': serializer.toJson<String?>(mercado),
      'valor': serializer.toJson<double?>(valor),
    };
  }

  CompraSessaoIten copyWith({
    int? id,
    String? sessaoId,
    String? produto,
    double? quantidade,
    String? unidade,
    String? categoria,
    int? ordemCadastro,
    bool? comprado,
    Value<String?> mercado = const Value.absent(),
    Value<double?> valor = const Value.absent(),
  }) => CompraSessaoIten(
    id: id ?? this.id,
    sessaoId: sessaoId ?? this.sessaoId,
    produto: produto ?? this.produto,
    quantidade: quantidade ?? this.quantidade,
    unidade: unidade ?? this.unidade,
    categoria: categoria ?? this.categoria,
    ordemCadastro: ordemCadastro ?? this.ordemCadastro,
    comprado: comprado ?? this.comprado,
    mercado: mercado.present ? mercado.value : this.mercado,
    valor: valor.present ? valor.value : this.valor,
  );
  CompraSessaoIten copyWithCompanion(CompraSessaoItensCompanion data) {
    return CompraSessaoIten(
      id: data.id.present ? data.id.value : this.id,
      sessaoId: data.sessaoId.present ? data.sessaoId.value : this.sessaoId,
      produto: data.produto.present ? data.produto.value : this.produto,
      quantidade: data.quantidade.present
          ? data.quantidade.value
          : this.quantidade,
      unidade: data.unidade.present ? data.unidade.value : this.unidade,
      categoria: data.categoria.present ? data.categoria.value : this.categoria,
      ordemCadastro: data.ordemCadastro.present
          ? data.ordemCadastro.value
          : this.ordemCadastro,
      comprado: data.comprado.present ? data.comprado.value : this.comprado,
      mercado: data.mercado.present ? data.mercado.value : this.mercado,
      valor: data.valor.present ? data.valor.value : this.valor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CompraSessaoIten(')
          ..write('id: $id, ')
          ..write('sessaoId: $sessaoId, ')
          ..write('produto: $produto, ')
          ..write('quantidade: $quantidade, ')
          ..write('unidade: $unidade, ')
          ..write('categoria: $categoria, ')
          ..write('ordemCadastro: $ordemCadastro, ')
          ..write('comprado: $comprado, ')
          ..write('mercado: $mercado, ')
          ..write('valor: $valor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessaoId,
    produto,
    quantidade,
    unidade,
    categoria,
    ordemCadastro,
    comprado,
    mercado,
    valor,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CompraSessaoIten &&
          other.id == this.id &&
          other.sessaoId == this.sessaoId &&
          other.produto == this.produto &&
          other.quantidade == this.quantidade &&
          other.unidade == this.unidade &&
          other.categoria == this.categoria &&
          other.ordemCadastro == this.ordemCadastro &&
          other.comprado == this.comprado &&
          other.mercado == this.mercado &&
          other.valor == this.valor);
}

class CompraSessaoItensCompanion extends UpdateCompanion<CompraSessaoIten> {
  final Value<int> id;
  final Value<String> sessaoId;
  final Value<String> produto;
  final Value<double> quantidade;
  final Value<String> unidade;
  final Value<String> categoria;
  final Value<int> ordemCadastro;
  final Value<bool> comprado;
  final Value<String?> mercado;
  final Value<double?> valor;
  const CompraSessaoItensCompanion({
    this.id = const Value.absent(),
    this.sessaoId = const Value.absent(),
    this.produto = const Value.absent(),
    this.quantidade = const Value.absent(),
    this.unidade = const Value.absent(),
    this.categoria = const Value.absent(),
    this.ordemCadastro = const Value.absent(),
    this.comprado = const Value.absent(),
    this.mercado = const Value.absent(),
    this.valor = const Value.absent(),
  });
  CompraSessaoItensCompanion.insert({
    this.id = const Value.absent(),
    required String sessaoId,
    required String produto,
    required double quantidade,
    required String unidade,
    required String categoria,
    required int ordemCadastro,
    this.comprado = const Value.absent(),
    this.mercado = const Value.absent(),
    this.valor = const Value.absent(),
  }) : sessaoId = Value(sessaoId),
       produto = Value(produto),
       quantidade = Value(quantidade),
       unidade = Value(unidade),
       categoria = Value(categoria),
       ordemCadastro = Value(ordemCadastro);
  static Insertable<CompraSessaoIten> custom({
    Expression<int>? id,
    Expression<String>? sessaoId,
    Expression<String>? produto,
    Expression<double>? quantidade,
    Expression<String>? unidade,
    Expression<String>? categoria,
    Expression<int>? ordemCadastro,
    Expression<bool>? comprado,
    Expression<String>? mercado,
    Expression<double>? valor,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessaoId != null) 'sessao_id': sessaoId,
      if (produto != null) 'produto': produto,
      if (quantidade != null) 'quantidade': quantidade,
      if (unidade != null) 'unidade': unidade,
      if (categoria != null) 'categoria': categoria,
      if (ordemCadastro != null) 'ordem_cadastro': ordemCadastro,
      if (comprado != null) 'comprado': comprado,
      if (mercado != null) 'mercado': mercado,
      if (valor != null) 'valor': valor,
    });
  }

  CompraSessaoItensCompanion copyWith({
    Value<int>? id,
    Value<String>? sessaoId,
    Value<String>? produto,
    Value<double>? quantidade,
    Value<String>? unidade,
    Value<String>? categoria,
    Value<int>? ordemCadastro,
    Value<bool>? comprado,
    Value<String?>? mercado,
    Value<double?>? valor,
  }) {
    return CompraSessaoItensCompanion(
      id: id ?? this.id,
      sessaoId: sessaoId ?? this.sessaoId,
      produto: produto ?? this.produto,
      quantidade: quantidade ?? this.quantidade,
      unidade: unidade ?? this.unidade,
      categoria: categoria ?? this.categoria,
      ordemCadastro: ordemCadastro ?? this.ordemCadastro,
      comprado: comprado ?? this.comprado,
      mercado: mercado ?? this.mercado,
      valor: valor ?? this.valor,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessaoId.present) {
      map['sessao_id'] = Variable<String>(sessaoId.value);
    }
    if (produto.present) {
      map['produto'] = Variable<String>(produto.value);
    }
    if (quantidade.present) {
      map['quantidade'] = Variable<double>(quantidade.value);
    }
    if (unidade.present) {
      map['unidade'] = Variable<String>(unidade.value);
    }
    if (categoria.present) {
      map['categoria'] = Variable<String>(categoria.value);
    }
    if (ordemCadastro.present) {
      map['ordem_cadastro'] = Variable<int>(ordemCadastro.value);
    }
    if (comprado.present) {
      map['comprado'] = Variable<bool>(comprado.value);
    }
    if (mercado.present) {
      map['mercado'] = Variable<String>(mercado.value);
    }
    if (valor.present) {
      map['valor'] = Variable<double>(valor.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CompraSessaoItensCompanion(')
          ..write('id: $id, ')
          ..write('sessaoId: $sessaoId, ')
          ..write('produto: $produto, ')
          ..write('quantidade: $quantidade, ')
          ..write('unidade: $unidade, ')
          ..write('categoria: $categoria, ')
          ..write('ordemCadastro: $ordemCadastro, ')
          ..write('comprado: $comprado, ')
          ..write('mercado: $mercado, ')
          ..write('valor: $valor')
          ..write(')'))
        .toString();
  }
}

class $CompraHistoricoCabecalhoTable extends CompraHistoricoCabecalho
    with
        TableInfo<
          $CompraHistoricoCabecalhoTable,
          CompraHistoricoCabecalhoData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CompraHistoricoCabecalhoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeloNomeMeta = const VerificationMeta(
    'modeloNome',
  );
  @override
  late final GeneratedColumn<String> modeloNome = GeneratedColumn<String>(
    'modelo_nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataCompraEpochMeta = const VerificationMeta(
    'dataCompraEpoch',
  );
  @override
  late final GeneratedColumn<int> dataCompraEpoch = GeneratedColumn<int>(
    'data_compra_epoch',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, modeloNome, dataCompraEpoch];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'compra_historico_cabecalho';
  @override
  VerificationContext validateIntegrity(
    Insertable<CompraHistoricoCabecalhoData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('modelo_nome')) {
      context.handle(
        _modeloNomeMeta,
        modeloNome.isAcceptableOrUnknown(data['modelo_nome']!, _modeloNomeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeloNomeMeta);
    }
    if (data.containsKey('data_compra_epoch')) {
      context.handle(
        _dataCompraEpochMeta,
        dataCompraEpoch.isAcceptableOrUnknown(
          data['data_compra_epoch']!,
          _dataCompraEpochMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dataCompraEpochMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CompraHistoricoCabecalhoData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CompraHistoricoCabecalhoData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      modeloNome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modelo_nome'],
      )!,
      dataCompraEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}data_compra_epoch'],
      )!,
    );
  }

  @override
  $CompraHistoricoCabecalhoTable createAlias(String alias) {
    return $CompraHistoricoCabecalhoTable(attachedDatabase, alias);
  }
}

class CompraHistoricoCabecalhoData extends DataClass
    implements Insertable<CompraHistoricoCabecalhoData> {
  final String id;
  final String modeloNome;
  final int dataCompraEpoch;
  const CompraHistoricoCabecalhoData({
    required this.id,
    required this.modeloNome,
    required this.dataCompraEpoch,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['modelo_nome'] = Variable<String>(modeloNome);
    map['data_compra_epoch'] = Variable<int>(dataCompraEpoch);
    return map;
  }

  CompraHistoricoCabecalhoCompanion toCompanion(bool nullToAbsent) {
    return CompraHistoricoCabecalhoCompanion(
      id: Value(id),
      modeloNome: Value(modeloNome),
      dataCompraEpoch: Value(dataCompraEpoch),
    );
  }

  factory CompraHistoricoCabecalhoData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CompraHistoricoCabecalhoData(
      id: serializer.fromJson<String>(json['id']),
      modeloNome: serializer.fromJson<String>(json['modeloNome']),
      dataCompraEpoch: serializer.fromJson<int>(json['dataCompraEpoch']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'modeloNome': serializer.toJson<String>(modeloNome),
      'dataCompraEpoch': serializer.toJson<int>(dataCompraEpoch),
    };
  }

  CompraHistoricoCabecalhoData copyWith({
    String? id,
    String? modeloNome,
    int? dataCompraEpoch,
  }) => CompraHistoricoCabecalhoData(
    id: id ?? this.id,
    modeloNome: modeloNome ?? this.modeloNome,
    dataCompraEpoch: dataCompraEpoch ?? this.dataCompraEpoch,
  );
  CompraHistoricoCabecalhoData copyWithCompanion(
    CompraHistoricoCabecalhoCompanion data,
  ) {
    return CompraHistoricoCabecalhoData(
      id: data.id.present ? data.id.value : this.id,
      modeloNome: data.modeloNome.present
          ? data.modeloNome.value
          : this.modeloNome,
      dataCompraEpoch: data.dataCompraEpoch.present
          ? data.dataCompraEpoch.value
          : this.dataCompraEpoch,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CompraHistoricoCabecalhoData(')
          ..write('id: $id, ')
          ..write('modeloNome: $modeloNome, ')
          ..write('dataCompraEpoch: $dataCompraEpoch')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, modeloNome, dataCompraEpoch);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CompraHistoricoCabecalhoData &&
          other.id == this.id &&
          other.modeloNome == this.modeloNome &&
          other.dataCompraEpoch == this.dataCompraEpoch);
}

class CompraHistoricoCabecalhoCompanion
    extends UpdateCompanion<CompraHistoricoCabecalhoData> {
  final Value<String> id;
  final Value<String> modeloNome;
  final Value<int> dataCompraEpoch;
  final Value<int> rowid;
  const CompraHistoricoCabecalhoCompanion({
    this.id = const Value.absent(),
    this.modeloNome = const Value.absent(),
    this.dataCompraEpoch = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CompraHistoricoCabecalhoCompanion.insert({
    required String id,
    required String modeloNome,
    required int dataCompraEpoch,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       modeloNome = Value(modeloNome),
       dataCompraEpoch = Value(dataCompraEpoch);
  static Insertable<CompraHistoricoCabecalhoData> custom({
    Expression<String>? id,
    Expression<String>? modeloNome,
    Expression<int>? dataCompraEpoch,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (modeloNome != null) 'modelo_nome': modeloNome,
      if (dataCompraEpoch != null) 'data_compra_epoch': dataCompraEpoch,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CompraHistoricoCabecalhoCompanion copyWith({
    Value<String>? id,
    Value<String>? modeloNome,
    Value<int>? dataCompraEpoch,
    Value<int>? rowid,
  }) {
    return CompraHistoricoCabecalhoCompanion(
      id: id ?? this.id,
      modeloNome: modeloNome ?? this.modeloNome,
      dataCompraEpoch: dataCompraEpoch ?? this.dataCompraEpoch,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (modeloNome.present) {
      map['modelo_nome'] = Variable<String>(modeloNome.value);
    }
    if (dataCompraEpoch.present) {
      map['data_compra_epoch'] = Variable<int>(dataCompraEpoch.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CompraHistoricoCabecalhoCompanion(')
          ..write('id: $id, ')
          ..write('modeloNome: $modeloNome, ')
          ..write('dataCompraEpoch: $dataCompraEpoch, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CompraHistoricoItensTable extends CompraHistoricoItens
    with TableInfo<$CompraHistoricoItensTable, CompraHistoricoIten> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CompraHistoricoItensTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _historicoIdMeta = const VerificationMeta(
    'historicoId',
  );
  @override
  late final GeneratedColumn<String> historicoId = GeneratedColumn<String>(
    'historico_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _produtoMeta = const VerificationMeta(
    'produto',
  );
  @override
  late final GeneratedColumn<String> produto = GeneratedColumn<String>(
    'produto',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantidadeMeta = const VerificationMeta(
    'quantidade',
  );
  @override
  late final GeneratedColumn<double> quantidade = GeneratedColumn<double>(
    'quantidade',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unidadeMeta = const VerificationMeta(
    'unidade',
  );
  @override
  late final GeneratedColumn<String> unidade = GeneratedColumn<String>(
    'unidade',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoriaMeta = const VerificationMeta(
    'categoria',
  );
  @override
  late final GeneratedColumn<String> categoria = GeneratedColumn<String>(
    'categoria',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ordemCadastroMeta = const VerificationMeta(
    'ordemCadastro',
  );
  @override
  late final GeneratedColumn<int> ordemCadastro = GeneratedColumn<int>(
    'ordem_cadastro',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _compradoMeta = const VerificationMeta(
    'comprado',
  );
  @override
  late final GeneratedColumn<bool> comprado = GeneratedColumn<bool>(
    'comprado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("comprado" IN (0, 1))',
    ),
  );
  static const VerificationMeta _mercadoMeta = const VerificationMeta(
    'mercado',
  );
  @override
  late final GeneratedColumn<String> mercado = GeneratedColumn<String>(
    'mercado',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<double> valor = GeneratedColumn<double>(
    'valor',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    historicoId,
    produto,
    quantidade,
    unidade,
    categoria,
    ordemCadastro,
    comprado,
    mercado,
    valor,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'compra_historico_itens';
  @override
  VerificationContext validateIntegrity(
    Insertable<CompraHistoricoIten> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('historico_id')) {
      context.handle(
        _historicoIdMeta,
        historicoId.isAcceptableOrUnknown(
          data['historico_id']!,
          _historicoIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_historicoIdMeta);
    }
    if (data.containsKey('produto')) {
      context.handle(
        _produtoMeta,
        produto.isAcceptableOrUnknown(data['produto']!, _produtoMeta),
      );
    } else if (isInserting) {
      context.missing(_produtoMeta);
    }
    if (data.containsKey('quantidade')) {
      context.handle(
        _quantidadeMeta,
        quantidade.isAcceptableOrUnknown(data['quantidade']!, _quantidadeMeta),
      );
    } else if (isInserting) {
      context.missing(_quantidadeMeta);
    }
    if (data.containsKey('unidade')) {
      context.handle(
        _unidadeMeta,
        unidade.isAcceptableOrUnknown(data['unidade']!, _unidadeMeta),
      );
    } else if (isInserting) {
      context.missing(_unidadeMeta);
    }
    if (data.containsKey('categoria')) {
      context.handle(
        _categoriaMeta,
        categoria.isAcceptableOrUnknown(data['categoria']!, _categoriaMeta),
      );
    } else if (isInserting) {
      context.missing(_categoriaMeta);
    }
    if (data.containsKey('ordem_cadastro')) {
      context.handle(
        _ordemCadastroMeta,
        ordemCadastro.isAcceptableOrUnknown(
          data['ordem_cadastro']!,
          _ordemCadastroMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ordemCadastroMeta);
    }
    if (data.containsKey('comprado')) {
      context.handle(
        _compradoMeta,
        comprado.isAcceptableOrUnknown(data['comprado']!, _compradoMeta),
      );
    } else if (isInserting) {
      context.missing(_compradoMeta);
    }
    if (data.containsKey('mercado')) {
      context.handle(
        _mercadoMeta,
        mercado.isAcceptableOrUnknown(data['mercado']!, _mercadoMeta),
      );
    }
    if (data.containsKey('valor')) {
      context.handle(
        _valorMeta,
        valor.isAcceptableOrUnknown(data['valor']!, _valorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CompraHistoricoIten map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CompraHistoricoIten(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      historicoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}historico_id'],
      )!,
      produto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}produto'],
      )!,
      quantidade: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantidade'],
      )!,
      unidade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unidade'],
      )!,
      categoria: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}categoria'],
      )!,
      ordemCadastro: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ordem_cadastro'],
      )!,
      comprado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}comprado'],
      )!,
      mercado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mercado'],
      ),
      valor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}valor'],
      ),
    );
  }

  @override
  $CompraHistoricoItensTable createAlias(String alias) {
    return $CompraHistoricoItensTable(attachedDatabase, alias);
  }
}

class CompraHistoricoIten extends DataClass
    implements Insertable<CompraHistoricoIten> {
  final int id;
  final String historicoId;
  final String produto;
  final double quantidade;
  final String unidade;
  final String categoria;
  final int ordemCadastro;
  final bool comprado;
  final String? mercado;
  final double? valor;
  const CompraHistoricoIten({
    required this.id,
    required this.historicoId,
    required this.produto,
    required this.quantidade,
    required this.unidade,
    required this.categoria,
    required this.ordemCadastro,
    required this.comprado,
    this.mercado,
    this.valor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['historico_id'] = Variable<String>(historicoId);
    map['produto'] = Variable<String>(produto);
    map['quantidade'] = Variable<double>(quantidade);
    map['unidade'] = Variable<String>(unidade);
    map['categoria'] = Variable<String>(categoria);
    map['ordem_cadastro'] = Variable<int>(ordemCadastro);
    map['comprado'] = Variable<bool>(comprado);
    if (!nullToAbsent || mercado != null) {
      map['mercado'] = Variable<String>(mercado);
    }
    if (!nullToAbsent || valor != null) {
      map['valor'] = Variable<double>(valor);
    }
    return map;
  }

  CompraHistoricoItensCompanion toCompanion(bool nullToAbsent) {
    return CompraHistoricoItensCompanion(
      id: Value(id),
      historicoId: Value(historicoId),
      produto: Value(produto),
      quantidade: Value(quantidade),
      unidade: Value(unidade),
      categoria: Value(categoria),
      ordemCadastro: Value(ordemCadastro),
      comprado: Value(comprado),
      mercado: mercado == null && nullToAbsent
          ? const Value.absent()
          : Value(mercado),
      valor: valor == null && nullToAbsent
          ? const Value.absent()
          : Value(valor),
    );
  }

  factory CompraHistoricoIten.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CompraHistoricoIten(
      id: serializer.fromJson<int>(json['id']),
      historicoId: serializer.fromJson<String>(json['historicoId']),
      produto: serializer.fromJson<String>(json['produto']),
      quantidade: serializer.fromJson<double>(json['quantidade']),
      unidade: serializer.fromJson<String>(json['unidade']),
      categoria: serializer.fromJson<String>(json['categoria']),
      ordemCadastro: serializer.fromJson<int>(json['ordemCadastro']),
      comprado: serializer.fromJson<bool>(json['comprado']),
      mercado: serializer.fromJson<String?>(json['mercado']),
      valor: serializer.fromJson<double?>(json['valor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'historicoId': serializer.toJson<String>(historicoId),
      'produto': serializer.toJson<String>(produto),
      'quantidade': serializer.toJson<double>(quantidade),
      'unidade': serializer.toJson<String>(unidade),
      'categoria': serializer.toJson<String>(categoria),
      'ordemCadastro': serializer.toJson<int>(ordemCadastro),
      'comprado': serializer.toJson<bool>(comprado),
      'mercado': serializer.toJson<String?>(mercado),
      'valor': serializer.toJson<double?>(valor),
    };
  }

  CompraHistoricoIten copyWith({
    int? id,
    String? historicoId,
    String? produto,
    double? quantidade,
    String? unidade,
    String? categoria,
    int? ordemCadastro,
    bool? comprado,
    Value<String?> mercado = const Value.absent(),
    Value<double?> valor = const Value.absent(),
  }) => CompraHistoricoIten(
    id: id ?? this.id,
    historicoId: historicoId ?? this.historicoId,
    produto: produto ?? this.produto,
    quantidade: quantidade ?? this.quantidade,
    unidade: unidade ?? this.unidade,
    categoria: categoria ?? this.categoria,
    ordemCadastro: ordemCadastro ?? this.ordemCadastro,
    comprado: comprado ?? this.comprado,
    mercado: mercado.present ? mercado.value : this.mercado,
    valor: valor.present ? valor.value : this.valor,
  );
  CompraHistoricoIten copyWithCompanion(CompraHistoricoItensCompanion data) {
    return CompraHistoricoIten(
      id: data.id.present ? data.id.value : this.id,
      historicoId: data.historicoId.present
          ? data.historicoId.value
          : this.historicoId,
      produto: data.produto.present ? data.produto.value : this.produto,
      quantidade: data.quantidade.present
          ? data.quantidade.value
          : this.quantidade,
      unidade: data.unidade.present ? data.unidade.value : this.unidade,
      categoria: data.categoria.present ? data.categoria.value : this.categoria,
      ordemCadastro: data.ordemCadastro.present
          ? data.ordemCadastro.value
          : this.ordemCadastro,
      comprado: data.comprado.present ? data.comprado.value : this.comprado,
      mercado: data.mercado.present ? data.mercado.value : this.mercado,
      valor: data.valor.present ? data.valor.value : this.valor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CompraHistoricoIten(')
          ..write('id: $id, ')
          ..write('historicoId: $historicoId, ')
          ..write('produto: $produto, ')
          ..write('quantidade: $quantidade, ')
          ..write('unidade: $unidade, ')
          ..write('categoria: $categoria, ')
          ..write('ordemCadastro: $ordemCadastro, ')
          ..write('comprado: $comprado, ')
          ..write('mercado: $mercado, ')
          ..write('valor: $valor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    historicoId,
    produto,
    quantidade,
    unidade,
    categoria,
    ordemCadastro,
    comprado,
    mercado,
    valor,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CompraHistoricoIten &&
          other.id == this.id &&
          other.historicoId == this.historicoId &&
          other.produto == this.produto &&
          other.quantidade == this.quantidade &&
          other.unidade == this.unidade &&
          other.categoria == this.categoria &&
          other.ordemCadastro == this.ordemCadastro &&
          other.comprado == this.comprado &&
          other.mercado == this.mercado &&
          other.valor == this.valor);
}

class CompraHistoricoItensCompanion
    extends UpdateCompanion<CompraHistoricoIten> {
  final Value<int> id;
  final Value<String> historicoId;
  final Value<String> produto;
  final Value<double> quantidade;
  final Value<String> unidade;
  final Value<String> categoria;
  final Value<int> ordemCadastro;
  final Value<bool> comprado;
  final Value<String?> mercado;
  final Value<double?> valor;
  const CompraHistoricoItensCompanion({
    this.id = const Value.absent(),
    this.historicoId = const Value.absent(),
    this.produto = const Value.absent(),
    this.quantidade = const Value.absent(),
    this.unidade = const Value.absent(),
    this.categoria = const Value.absent(),
    this.ordemCadastro = const Value.absent(),
    this.comprado = const Value.absent(),
    this.mercado = const Value.absent(),
    this.valor = const Value.absent(),
  });
  CompraHistoricoItensCompanion.insert({
    this.id = const Value.absent(),
    required String historicoId,
    required String produto,
    required double quantidade,
    required String unidade,
    required String categoria,
    required int ordemCadastro,
    required bool comprado,
    this.mercado = const Value.absent(),
    this.valor = const Value.absent(),
  }) : historicoId = Value(historicoId),
       produto = Value(produto),
       quantidade = Value(quantidade),
       unidade = Value(unidade),
       categoria = Value(categoria),
       ordemCadastro = Value(ordemCadastro),
       comprado = Value(comprado);
  static Insertable<CompraHistoricoIten> custom({
    Expression<int>? id,
    Expression<String>? historicoId,
    Expression<String>? produto,
    Expression<double>? quantidade,
    Expression<String>? unidade,
    Expression<String>? categoria,
    Expression<int>? ordemCadastro,
    Expression<bool>? comprado,
    Expression<String>? mercado,
    Expression<double>? valor,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (historicoId != null) 'historico_id': historicoId,
      if (produto != null) 'produto': produto,
      if (quantidade != null) 'quantidade': quantidade,
      if (unidade != null) 'unidade': unidade,
      if (categoria != null) 'categoria': categoria,
      if (ordemCadastro != null) 'ordem_cadastro': ordemCadastro,
      if (comprado != null) 'comprado': comprado,
      if (mercado != null) 'mercado': mercado,
      if (valor != null) 'valor': valor,
    });
  }

  CompraHistoricoItensCompanion copyWith({
    Value<int>? id,
    Value<String>? historicoId,
    Value<String>? produto,
    Value<double>? quantidade,
    Value<String>? unidade,
    Value<String>? categoria,
    Value<int>? ordemCadastro,
    Value<bool>? comprado,
    Value<String?>? mercado,
    Value<double?>? valor,
  }) {
    return CompraHistoricoItensCompanion(
      id: id ?? this.id,
      historicoId: historicoId ?? this.historicoId,
      produto: produto ?? this.produto,
      quantidade: quantidade ?? this.quantidade,
      unidade: unidade ?? this.unidade,
      categoria: categoria ?? this.categoria,
      ordemCadastro: ordemCadastro ?? this.ordemCadastro,
      comprado: comprado ?? this.comprado,
      mercado: mercado ?? this.mercado,
      valor: valor ?? this.valor,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (historicoId.present) {
      map['historico_id'] = Variable<String>(historicoId.value);
    }
    if (produto.present) {
      map['produto'] = Variable<String>(produto.value);
    }
    if (quantidade.present) {
      map['quantidade'] = Variable<double>(quantidade.value);
    }
    if (unidade.present) {
      map['unidade'] = Variable<String>(unidade.value);
    }
    if (categoria.present) {
      map['categoria'] = Variable<String>(categoria.value);
    }
    if (ordemCadastro.present) {
      map['ordem_cadastro'] = Variable<int>(ordemCadastro.value);
    }
    if (comprado.present) {
      map['comprado'] = Variable<bool>(comprado.value);
    }
    if (mercado.present) {
      map['mercado'] = Variable<String>(mercado.value);
    }
    if (valor.present) {
      map['valor'] = Variable<double>(valor.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CompraHistoricoItensCompanion(')
          ..write('id: $id, ')
          ..write('historicoId: $historicoId, ')
          ..write('produto: $produto, ')
          ..write('quantidade: $quantidade, ')
          ..write('unidade: $unidade, ')
          ..write('categoria: $categoria, ')
          ..write('ordemCadastro: $ordemCadastro, ')
          ..write('comprado: $comprado, ')
          ..write('mercado: $mercado, ')
          ..write('valor: $valor')
          ..write(')'))
        .toString();
  }
}

class $MercadosCadastroTable extends MercadosCadastro
    with TableInfo<$MercadosCadastroTable, MercadosCadastroData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MercadosCadastroTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enderecoMeta = const VerificationMeta(
    'endereco',
  );
  @override
  late final GeneratedColumn<String> endereco = GeneratedColumn<String>(
    'endereco',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, nome, endereco];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mercados_cadastro';
  @override
  VerificationContext validateIntegrity(
    Insertable<MercadosCadastroData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('endereco')) {
      context.handle(
        _enderecoMeta,
        endereco.isAcceptableOrUnknown(data['endereco']!, _enderecoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MercadosCadastroData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MercadosCadastroData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      endereco: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}endereco'],
      ),
    );
  }

  @override
  $MercadosCadastroTable createAlias(String alias) {
    return $MercadosCadastroTable(attachedDatabase, alias);
  }
}

class MercadosCadastroData extends DataClass
    implements Insertable<MercadosCadastroData> {
  final String id;
  final String nome;
  final String? endereco;
  const MercadosCadastroData({
    required this.id,
    required this.nome,
    this.endereco,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nome'] = Variable<String>(nome);
    if (!nullToAbsent || endereco != null) {
      map['endereco'] = Variable<String>(endereco);
    }
    return map;
  }

  MercadosCadastroCompanion toCompanion(bool nullToAbsent) {
    return MercadosCadastroCompanion(
      id: Value(id),
      nome: Value(nome),
      endereco: endereco == null && nullToAbsent
          ? const Value.absent()
          : Value(endereco),
    );
  }

  factory MercadosCadastroData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MercadosCadastroData(
      id: serializer.fromJson<String>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      endereco: serializer.fromJson<String?>(json['endereco']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nome': serializer.toJson<String>(nome),
      'endereco': serializer.toJson<String?>(endereco),
    };
  }

  MercadosCadastroData copyWith({
    String? id,
    String? nome,
    Value<String?> endereco = const Value.absent(),
  }) => MercadosCadastroData(
    id: id ?? this.id,
    nome: nome ?? this.nome,
    endereco: endereco.present ? endereco.value : this.endereco,
  );
  MercadosCadastroData copyWithCompanion(MercadosCadastroCompanion data) {
    return MercadosCadastroData(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      endereco: data.endereco.present ? data.endereco.value : this.endereco,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MercadosCadastroData(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('endereco: $endereco')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nome, endereco);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MercadosCadastroData &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.endereco == this.endereco);
}

class MercadosCadastroCompanion extends UpdateCompanion<MercadosCadastroData> {
  final Value<String> id;
  final Value<String> nome;
  final Value<String?> endereco;
  final Value<int> rowid;
  const MercadosCadastroCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.endereco = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MercadosCadastroCompanion.insert({
    required String id,
    required String nome,
    this.endereco = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nome = Value(nome);
  static Insertable<MercadosCadastroData> custom({
    Expression<String>? id,
    Expression<String>? nome,
    Expression<String>? endereco,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (endereco != null) 'endereco': endereco,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MercadosCadastroCompanion copyWith({
    Value<String>? id,
    Value<String>? nome,
    Value<String?>? endereco,
    Value<int>? rowid,
  }) {
    return MercadosCadastroCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      endereco: endereco ?? this.endereco,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (endereco.present) {
      map['endereco'] = Variable<String>(endereco.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MercadosCadastroCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('endereco: $endereco, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AgendamentosMercadoTable extends AgendamentosMercado
    with TableInfo<$AgendamentosMercadoTable, AgendamentosMercadoData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AgendamentosMercadoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataHoraEpochMeta = const VerificationMeta(
    'dataHoraEpoch',
  );
  @override
  late final GeneratedColumn<int> dataHoraEpoch = GeneratedColumn<int>(
    'data_hora_epoch',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mercadoIdMeta = const VerificationMeta(
    'mercadoId',
  );
  @override
  late final GeneratedColumn<String> mercadoId = GeneratedColumn<String>(
    'mercado_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mercadoTextoMeta = const VerificationMeta(
    'mercadoTexto',
  );
  @override
  late final GeneratedColumn<String> mercadoTexto = GeneratedColumn<String>(
    'mercado_texto',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modeloIdMeta = const VerificationMeta(
    'modeloId',
  );
  @override
  late final GeneratedColumn<String> modeloId = GeneratedColumn<String>(
    'modelo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modeloNomeMeta = const VerificationMeta(
    'modeloNome',
  );
  @override
  late final GeneratedColumn<String> modeloNome = GeneratedColumn<String>(
    'modelo_nome',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dataHoraEpoch,
    mercadoId,
    mercadoTexto,
    modeloId,
    modeloNome,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'agendamentos_mercado';
  @override
  VerificationContext validateIntegrity(
    Insertable<AgendamentosMercadoData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('data_hora_epoch')) {
      context.handle(
        _dataHoraEpochMeta,
        dataHoraEpoch.isAcceptableOrUnknown(
          data['data_hora_epoch']!,
          _dataHoraEpochMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dataHoraEpochMeta);
    }
    if (data.containsKey('mercado_id')) {
      context.handle(
        _mercadoIdMeta,
        mercadoId.isAcceptableOrUnknown(data['mercado_id']!, _mercadoIdMeta),
      );
    }
    if (data.containsKey('mercado_texto')) {
      context.handle(
        _mercadoTextoMeta,
        mercadoTexto.isAcceptableOrUnknown(
          data['mercado_texto']!,
          _mercadoTextoMeta,
        ),
      );
    }
    if (data.containsKey('modelo_id')) {
      context.handle(
        _modeloIdMeta,
        modeloId.isAcceptableOrUnknown(data['modelo_id']!, _modeloIdMeta),
      );
    }
    if (data.containsKey('modelo_nome')) {
      context.handle(
        _modeloNomeMeta,
        modeloNome.isAcceptableOrUnknown(data['modelo_nome']!, _modeloNomeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AgendamentosMercadoData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AgendamentosMercadoData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dataHoraEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}data_hora_epoch'],
      )!,
      mercadoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mercado_id'],
      ),
      mercadoTexto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mercado_texto'],
      ),
      modeloId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modelo_id'],
      ),
      modeloNome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modelo_nome'],
      ),
    );
  }

  @override
  $AgendamentosMercadoTable createAlias(String alias) {
    return $AgendamentosMercadoTable(attachedDatabase, alias);
  }
}

class AgendamentosMercadoData extends DataClass
    implements Insertable<AgendamentosMercadoData> {
  final String id;
  final int dataHoraEpoch;
  final String? mercadoId;
  final String? mercadoTexto;
  final String? modeloId;
  final String? modeloNome;
  const AgendamentosMercadoData({
    required this.id,
    required this.dataHoraEpoch,
    this.mercadoId,
    this.mercadoTexto,
    this.modeloId,
    this.modeloNome,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['data_hora_epoch'] = Variable<int>(dataHoraEpoch);
    if (!nullToAbsent || mercadoId != null) {
      map['mercado_id'] = Variable<String>(mercadoId);
    }
    if (!nullToAbsent || mercadoTexto != null) {
      map['mercado_texto'] = Variable<String>(mercadoTexto);
    }
    if (!nullToAbsent || modeloId != null) {
      map['modelo_id'] = Variable<String>(modeloId);
    }
    if (!nullToAbsent || modeloNome != null) {
      map['modelo_nome'] = Variable<String>(modeloNome);
    }
    return map;
  }

  AgendamentosMercadoCompanion toCompanion(bool nullToAbsent) {
    return AgendamentosMercadoCompanion(
      id: Value(id),
      dataHoraEpoch: Value(dataHoraEpoch),
      mercadoId: mercadoId == null && nullToAbsent
          ? const Value.absent()
          : Value(mercadoId),
      mercadoTexto: mercadoTexto == null && nullToAbsent
          ? const Value.absent()
          : Value(mercadoTexto),
      modeloId: modeloId == null && nullToAbsent
          ? const Value.absent()
          : Value(modeloId),
      modeloNome: modeloNome == null && nullToAbsent
          ? const Value.absent()
          : Value(modeloNome),
    );
  }

  factory AgendamentosMercadoData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AgendamentosMercadoData(
      id: serializer.fromJson<String>(json['id']),
      dataHoraEpoch: serializer.fromJson<int>(json['dataHoraEpoch']),
      mercadoId: serializer.fromJson<String?>(json['mercadoId']),
      mercadoTexto: serializer.fromJson<String?>(json['mercadoTexto']),
      modeloId: serializer.fromJson<String?>(json['modeloId']),
      modeloNome: serializer.fromJson<String?>(json['modeloNome']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dataHoraEpoch': serializer.toJson<int>(dataHoraEpoch),
      'mercadoId': serializer.toJson<String?>(mercadoId),
      'mercadoTexto': serializer.toJson<String?>(mercadoTexto),
      'modeloId': serializer.toJson<String?>(modeloId),
      'modeloNome': serializer.toJson<String?>(modeloNome),
    };
  }

  AgendamentosMercadoData copyWith({
    String? id,
    int? dataHoraEpoch,
    Value<String?> mercadoId = const Value.absent(),
    Value<String?> mercadoTexto = const Value.absent(),
    Value<String?> modeloId = const Value.absent(),
    Value<String?> modeloNome = const Value.absent(),
  }) => AgendamentosMercadoData(
    id: id ?? this.id,
    dataHoraEpoch: dataHoraEpoch ?? this.dataHoraEpoch,
    mercadoId: mercadoId.present ? mercadoId.value : this.mercadoId,
    mercadoTexto: mercadoTexto.present ? mercadoTexto.value : this.mercadoTexto,
    modeloId: modeloId.present ? modeloId.value : this.modeloId,
    modeloNome: modeloNome.present ? modeloNome.value : this.modeloNome,
  );
  AgendamentosMercadoData copyWithCompanion(AgendamentosMercadoCompanion data) {
    return AgendamentosMercadoData(
      id: data.id.present ? data.id.value : this.id,
      dataHoraEpoch: data.dataHoraEpoch.present
          ? data.dataHoraEpoch.value
          : this.dataHoraEpoch,
      mercadoId: data.mercadoId.present ? data.mercadoId.value : this.mercadoId,
      mercadoTexto: data.mercadoTexto.present
          ? data.mercadoTexto.value
          : this.mercadoTexto,
      modeloId: data.modeloId.present ? data.modeloId.value : this.modeloId,
      modeloNome: data.modeloNome.present
          ? data.modeloNome.value
          : this.modeloNome,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AgendamentosMercadoData(')
          ..write('id: $id, ')
          ..write('dataHoraEpoch: $dataHoraEpoch, ')
          ..write('mercadoId: $mercadoId, ')
          ..write('mercadoTexto: $mercadoTexto, ')
          ..write('modeloId: $modeloId, ')
          ..write('modeloNome: $modeloNome')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dataHoraEpoch,
    mercadoId,
    mercadoTexto,
    modeloId,
    modeloNome,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AgendamentosMercadoData &&
          other.id == this.id &&
          other.dataHoraEpoch == this.dataHoraEpoch &&
          other.mercadoId == this.mercadoId &&
          other.mercadoTexto == this.mercadoTexto &&
          other.modeloId == this.modeloId &&
          other.modeloNome == this.modeloNome);
}

class AgendamentosMercadoCompanion
    extends UpdateCompanion<AgendamentosMercadoData> {
  final Value<String> id;
  final Value<int> dataHoraEpoch;
  final Value<String?> mercadoId;
  final Value<String?> mercadoTexto;
  final Value<String?> modeloId;
  final Value<String?> modeloNome;
  final Value<int> rowid;
  const AgendamentosMercadoCompanion({
    this.id = const Value.absent(),
    this.dataHoraEpoch = const Value.absent(),
    this.mercadoId = const Value.absent(),
    this.mercadoTexto = const Value.absent(),
    this.modeloId = const Value.absent(),
    this.modeloNome = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AgendamentosMercadoCompanion.insert({
    required String id,
    required int dataHoraEpoch,
    this.mercadoId = const Value.absent(),
    this.mercadoTexto = const Value.absent(),
    this.modeloId = const Value.absent(),
    this.modeloNome = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       dataHoraEpoch = Value(dataHoraEpoch);
  static Insertable<AgendamentosMercadoData> custom({
    Expression<String>? id,
    Expression<int>? dataHoraEpoch,
    Expression<String>? mercadoId,
    Expression<String>? mercadoTexto,
    Expression<String>? modeloId,
    Expression<String>? modeloNome,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dataHoraEpoch != null) 'data_hora_epoch': dataHoraEpoch,
      if (mercadoId != null) 'mercado_id': mercadoId,
      if (mercadoTexto != null) 'mercado_texto': mercadoTexto,
      if (modeloId != null) 'modelo_id': modeloId,
      if (modeloNome != null) 'modelo_nome': modeloNome,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AgendamentosMercadoCompanion copyWith({
    Value<String>? id,
    Value<int>? dataHoraEpoch,
    Value<String?>? mercadoId,
    Value<String?>? mercadoTexto,
    Value<String?>? modeloId,
    Value<String?>? modeloNome,
    Value<int>? rowid,
  }) {
    return AgendamentosMercadoCompanion(
      id: id ?? this.id,
      dataHoraEpoch: dataHoraEpoch ?? this.dataHoraEpoch,
      mercadoId: mercadoId ?? this.mercadoId,
      mercadoTexto: mercadoTexto ?? this.mercadoTexto,
      modeloId: modeloId ?? this.modeloId,
      modeloNome: modeloNome ?? this.modeloNome,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dataHoraEpoch.present) {
      map['data_hora_epoch'] = Variable<int>(dataHoraEpoch.value);
    }
    if (mercadoId.present) {
      map['mercado_id'] = Variable<String>(mercadoId.value);
    }
    if (mercadoTexto.present) {
      map['mercado_texto'] = Variable<String>(mercadoTexto.value);
    }
    if (modeloId.present) {
      map['modelo_id'] = Variable<String>(modeloId.value);
    }
    if (modeloNome.present) {
      map['modelo_nome'] = Variable<String>(modeloNome.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AgendamentosMercadoCompanion(')
          ..write('id: $id, ')
          ..write('dataHoraEpoch: $dataHoraEpoch, ')
          ..write('mercadoId: $mercadoId, ')
          ..write('mercadoTexto: $mercadoTexto, ')
          ..write('modeloId: $modeloId, ')
          ..write('modeloNome: $modeloNome, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ModelosTable modelos = $ModelosTable(this);
  late final $ItensModeloTable itensModelo = $ItensModeloTable(this);
  late final $CompraSessaoCabecalhoTable compraSessaoCabecalho =
      $CompraSessaoCabecalhoTable(this);
  late final $CompraSessaoItensTable compraSessaoItens =
      $CompraSessaoItensTable(this);
  late final $CompraHistoricoCabecalhoTable compraHistoricoCabecalho =
      $CompraHistoricoCabecalhoTable(this);
  late final $CompraHistoricoItensTable compraHistoricoItens =
      $CompraHistoricoItensTable(this);
  late final $MercadosCadastroTable mercadosCadastro = $MercadosCadastroTable(
    this,
  );
  late final $AgendamentosMercadoTable agendamentosMercado =
      $AgendamentosMercadoTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    modelos,
    itensModelo,
    compraSessaoCabecalho,
    compraSessaoItens,
    compraHistoricoCabecalho,
    compraHistoricoItens,
    mercadosCadastro,
    agendamentosMercado,
  ];
}

typedef $$ModelosTableCreateCompanionBuilder =
    ModelosCompanion Function({
      required String id,
      required String nome,
      Value<int> rowid,
    });
typedef $$ModelosTableUpdateCompanionBuilder =
    ModelosCompanion Function({
      Value<String> id,
      Value<String> nome,
      Value<int> rowid,
    });

class $$ModelosTableFilterComposer
    extends Composer<_$AppDatabase, $ModelosTable> {
  $$ModelosTableFilterComposer({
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

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ModelosTableOrderingComposer
    extends Composer<_$AppDatabase, $ModelosTable> {
  $$ModelosTableOrderingComposer({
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

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ModelosTableAnnotationComposer
    extends Composer<_$AppDatabase, $ModelosTable> {
  $$ModelosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);
}

class $$ModelosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ModelosTable,
          Modelo,
          $$ModelosTableFilterComposer,
          $$ModelosTableOrderingComposer,
          $$ModelosTableAnnotationComposer,
          $$ModelosTableCreateCompanionBuilder,
          $$ModelosTableUpdateCompanionBuilder,
          (Modelo, BaseReferences<_$AppDatabase, $ModelosTable, Modelo>),
          Modelo,
          PrefetchHooks Function()
        > {
  $$ModelosTableTableManager(_$AppDatabase db, $ModelosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ModelosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ModelosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ModelosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ModelosCompanion(id: id, nome: nome, rowid: rowid),
          createCompanionCallback:
              ({
                required String id,
                required String nome,
                Value<int> rowid = const Value.absent(),
              }) => ModelosCompanion.insert(id: id, nome: nome, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ModelosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ModelosTable,
      Modelo,
      $$ModelosTableFilterComposer,
      $$ModelosTableOrderingComposer,
      $$ModelosTableAnnotationComposer,
      $$ModelosTableCreateCompanionBuilder,
      $$ModelosTableUpdateCompanionBuilder,
      (Modelo, BaseReferences<_$AppDatabase, $ModelosTable, Modelo>),
      Modelo,
      PrefetchHooks Function()
    >;
typedef $$ItensModeloTableCreateCompanionBuilder =
    ItensModeloCompanion Function({
      Value<int> id,
      required String modeloId,
      required String produto,
      required double quantidade,
      required String unidade,
      required String categoria,
      required int ordemCadastro,
    });
typedef $$ItensModeloTableUpdateCompanionBuilder =
    ItensModeloCompanion Function({
      Value<int> id,
      Value<String> modeloId,
      Value<String> produto,
      Value<double> quantidade,
      Value<String> unidade,
      Value<String> categoria,
      Value<int> ordemCadastro,
    });

class $$ItensModeloTableFilterComposer
    extends Composer<_$AppDatabase, $ItensModeloTable> {
  $$ItensModeloTableFilterComposer({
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

  ColumnFilters<String> get modeloId => $composableBuilder(
    column: $table.modeloId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get produto => $composableBuilder(
    column: $table.produto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantidade => $composableBuilder(
    column: $table.quantidade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unidade => $composableBuilder(
    column: $table.unidade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoria => $composableBuilder(
    column: $table.categoria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ordemCadastro => $composableBuilder(
    column: $table.ordemCadastro,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ItensModeloTableOrderingComposer
    extends Composer<_$AppDatabase, $ItensModeloTable> {
  $$ItensModeloTableOrderingComposer({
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

  ColumnOrderings<String> get modeloId => $composableBuilder(
    column: $table.modeloId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get produto => $composableBuilder(
    column: $table.produto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantidade => $composableBuilder(
    column: $table.quantidade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unidade => $composableBuilder(
    column: $table.unidade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoria => $composableBuilder(
    column: $table.categoria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ordemCadastro => $composableBuilder(
    column: $table.ordemCadastro,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ItensModeloTableAnnotationComposer
    extends Composer<_$AppDatabase, $ItensModeloTable> {
  $$ItensModeloTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get modeloId =>
      $composableBuilder(column: $table.modeloId, builder: (column) => column);

  GeneratedColumn<String> get produto =>
      $composableBuilder(column: $table.produto, builder: (column) => column);

  GeneratedColumn<double> get quantidade => $composableBuilder(
    column: $table.quantidade,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unidade =>
      $composableBuilder(column: $table.unidade, builder: (column) => column);

  GeneratedColumn<String> get categoria =>
      $composableBuilder(column: $table.categoria, builder: (column) => column);

  GeneratedColumn<int> get ordemCadastro => $composableBuilder(
    column: $table.ordemCadastro,
    builder: (column) => column,
  );
}

class $$ItensModeloTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ItensModeloTable,
          ItensModeloData,
          $$ItensModeloTableFilterComposer,
          $$ItensModeloTableOrderingComposer,
          $$ItensModeloTableAnnotationComposer,
          $$ItensModeloTableCreateCompanionBuilder,
          $$ItensModeloTableUpdateCompanionBuilder,
          (
            ItensModeloData,
            BaseReferences<_$AppDatabase, $ItensModeloTable, ItensModeloData>,
          ),
          ItensModeloData,
          PrefetchHooks Function()
        > {
  $$ItensModeloTableTableManager(_$AppDatabase db, $ItensModeloTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItensModeloTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ItensModeloTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ItensModeloTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> modeloId = const Value.absent(),
                Value<String> produto = const Value.absent(),
                Value<double> quantidade = const Value.absent(),
                Value<String> unidade = const Value.absent(),
                Value<String> categoria = const Value.absent(),
                Value<int> ordemCadastro = const Value.absent(),
              }) => ItensModeloCompanion(
                id: id,
                modeloId: modeloId,
                produto: produto,
                quantidade: quantidade,
                unidade: unidade,
                categoria: categoria,
                ordemCadastro: ordemCadastro,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String modeloId,
                required String produto,
                required double quantidade,
                required String unidade,
                required String categoria,
                required int ordemCadastro,
              }) => ItensModeloCompanion.insert(
                id: id,
                modeloId: modeloId,
                produto: produto,
                quantidade: quantidade,
                unidade: unidade,
                categoria: categoria,
                ordemCadastro: ordemCadastro,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ItensModeloTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ItensModeloTable,
      ItensModeloData,
      $$ItensModeloTableFilterComposer,
      $$ItensModeloTableOrderingComposer,
      $$ItensModeloTableAnnotationComposer,
      $$ItensModeloTableCreateCompanionBuilder,
      $$ItensModeloTableUpdateCompanionBuilder,
      (
        ItensModeloData,
        BaseReferences<_$AppDatabase, $ItensModeloTable, ItensModeloData>,
      ),
      ItensModeloData,
      PrefetchHooks Function()
    >;
typedef $$CompraSessaoCabecalhoTableCreateCompanionBuilder =
    CompraSessaoCabecalhoCompanion Function({
      required String id,
      required String modeloId,
      required String modeloNome,
      required int dataCompraEpoch,
      Value<int> rowid,
    });
typedef $$CompraSessaoCabecalhoTableUpdateCompanionBuilder =
    CompraSessaoCabecalhoCompanion Function({
      Value<String> id,
      Value<String> modeloId,
      Value<String> modeloNome,
      Value<int> dataCompraEpoch,
      Value<int> rowid,
    });

class $$CompraSessaoCabecalhoTableFilterComposer
    extends Composer<_$AppDatabase, $CompraSessaoCabecalhoTable> {
  $$CompraSessaoCabecalhoTableFilterComposer({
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

  ColumnFilters<String> get modeloId => $composableBuilder(
    column: $table.modeloId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modeloNome => $composableBuilder(
    column: $table.modeloNome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dataCompraEpoch => $composableBuilder(
    column: $table.dataCompraEpoch,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CompraSessaoCabecalhoTableOrderingComposer
    extends Composer<_$AppDatabase, $CompraSessaoCabecalhoTable> {
  $$CompraSessaoCabecalhoTableOrderingComposer({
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

  ColumnOrderings<String> get modeloId => $composableBuilder(
    column: $table.modeloId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modeloNome => $composableBuilder(
    column: $table.modeloNome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dataCompraEpoch => $composableBuilder(
    column: $table.dataCompraEpoch,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CompraSessaoCabecalhoTableAnnotationComposer
    extends Composer<_$AppDatabase, $CompraSessaoCabecalhoTable> {
  $$CompraSessaoCabecalhoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get modeloId =>
      $composableBuilder(column: $table.modeloId, builder: (column) => column);

  GeneratedColumn<String> get modeloNome => $composableBuilder(
    column: $table.modeloNome,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dataCompraEpoch => $composableBuilder(
    column: $table.dataCompraEpoch,
    builder: (column) => column,
  );
}

class $$CompraSessaoCabecalhoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CompraSessaoCabecalhoTable,
          CompraSessaoCabecalhoData,
          $$CompraSessaoCabecalhoTableFilterComposer,
          $$CompraSessaoCabecalhoTableOrderingComposer,
          $$CompraSessaoCabecalhoTableAnnotationComposer,
          $$CompraSessaoCabecalhoTableCreateCompanionBuilder,
          $$CompraSessaoCabecalhoTableUpdateCompanionBuilder,
          (
            CompraSessaoCabecalhoData,
            BaseReferences<
              _$AppDatabase,
              $CompraSessaoCabecalhoTable,
              CompraSessaoCabecalhoData
            >,
          ),
          CompraSessaoCabecalhoData,
          PrefetchHooks Function()
        > {
  $$CompraSessaoCabecalhoTableTableManager(
    _$AppDatabase db,
    $CompraSessaoCabecalhoTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CompraSessaoCabecalhoTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CompraSessaoCabecalhoTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CompraSessaoCabecalhoTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> modeloId = const Value.absent(),
                Value<String> modeloNome = const Value.absent(),
                Value<int> dataCompraEpoch = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CompraSessaoCabecalhoCompanion(
                id: id,
                modeloId: modeloId,
                modeloNome: modeloNome,
                dataCompraEpoch: dataCompraEpoch,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String modeloId,
                required String modeloNome,
                required int dataCompraEpoch,
                Value<int> rowid = const Value.absent(),
              }) => CompraSessaoCabecalhoCompanion.insert(
                id: id,
                modeloId: modeloId,
                modeloNome: modeloNome,
                dataCompraEpoch: dataCompraEpoch,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CompraSessaoCabecalhoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CompraSessaoCabecalhoTable,
      CompraSessaoCabecalhoData,
      $$CompraSessaoCabecalhoTableFilterComposer,
      $$CompraSessaoCabecalhoTableOrderingComposer,
      $$CompraSessaoCabecalhoTableAnnotationComposer,
      $$CompraSessaoCabecalhoTableCreateCompanionBuilder,
      $$CompraSessaoCabecalhoTableUpdateCompanionBuilder,
      (
        CompraSessaoCabecalhoData,
        BaseReferences<
          _$AppDatabase,
          $CompraSessaoCabecalhoTable,
          CompraSessaoCabecalhoData
        >,
      ),
      CompraSessaoCabecalhoData,
      PrefetchHooks Function()
    >;
typedef $$CompraSessaoItensTableCreateCompanionBuilder =
    CompraSessaoItensCompanion Function({
      Value<int> id,
      required String sessaoId,
      required String produto,
      required double quantidade,
      required String unidade,
      required String categoria,
      required int ordemCadastro,
      Value<bool> comprado,
      Value<String?> mercado,
      Value<double?> valor,
    });
typedef $$CompraSessaoItensTableUpdateCompanionBuilder =
    CompraSessaoItensCompanion Function({
      Value<int> id,
      Value<String> sessaoId,
      Value<String> produto,
      Value<double> quantidade,
      Value<String> unidade,
      Value<String> categoria,
      Value<int> ordemCadastro,
      Value<bool> comprado,
      Value<String?> mercado,
      Value<double?> valor,
    });

class $$CompraSessaoItensTableFilterComposer
    extends Composer<_$AppDatabase, $CompraSessaoItensTable> {
  $$CompraSessaoItensTableFilterComposer({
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

  ColumnFilters<String> get sessaoId => $composableBuilder(
    column: $table.sessaoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get produto => $composableBuilder(
    column: $table.produto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantidade => $composableBuilder(
    column: $table.quantidade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unidade => $composableBuilder(
    column: $table.unidade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoria => $composableBuilder(
    column: $table.categoria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ordemCadastro => $composableBuilder(
    column: $table.ordemCadastro,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get comprado => $composableBuilder(
    column: $table.comprado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mercado => $composableBuilder(
    column: $table.mercado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CompraSessaoItensTableOrderingComposer
    extends Composer<_$AppDatabase, $CompraSessaoItensTable> {
  $$CompraSessaoItensTableOrderingComposer({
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

  ColumnOrderings<String> get sessaoId => $composableBuilder(
    column: $table.sessaoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get produto => $composableBuilder(
    column: $table.produto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantidade => $composableBuilder(
    column: $table.quantidade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unidade => $composableBuilder(
    column: $table.unidade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoria => $composableBuilder(
    column: $table.categoria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ordemCadastro => $composableBuilder(
    column: $table.ordemCadastro,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get comprado => $composableBuilder(
    column: $table.comprado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mercado => $composableBuilder(
    column: $table.mercado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CompraSessaoItensTableAnnotationComposer
    extends Composer<_$AppDatabase, $CompraSessaoItensTable> {
  $$CompraSessaoItensTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sessaoId =>
      $composableBuilder(column: $table.sessaoId, builder: (column) => column);

  GeneratedColumn<String> get produto =>
      $composableBuilder(column: $table.produto, builder: (column) => column);

  GeneratedColumn<double> get quantidade => $composableBuilder(
    column: $table.quantidade,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unidade =>
      $composableBuilder(column: $table.unidade, builder: (column) => column);

  GeneratedColumn<String> get categoria =>
      $composableBuilder(column: $table.categoria, builder: (column) => column);

  GeneratedColumn<int> get ordemCadastro => $composableBuilder(
    column: $table.ordemCadastro,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get comprado =>
      $composableBuilder(column: $table.comprado, builder: (column) => column);

  GeneratedColumn<String> get mercado =>
      $composableBuilder(column: $table.mercado, builder: (column) => column);

  GeneratedColumn<double> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);
}

class $$CompraSessaoItensTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CompraSessaoItensTable,
          CompraSessaoIten,
          $$CompraSessaoItensTableFilterComposer,
          $$CompraSessaoItensTableOrderingComposer,
          $$CompraSessaoItensTableAnnotationComposer,
          $$CompraSessaoItensTableCreateCompanionBuilder,
          $$CompraSessaoItensTableUpdateCompanionBuilder,
          (
            CompraSessaoIten,
            BaseReferences<
              _$AppDatabase,
              $CompraSessaoItensTable,
              CompraSessaoIten
            >,
          ),
          CompraSessaoIten,
          PrefetchHooks Function()
        > {
  $$CompraSessaoItensTableTableManager(
    _$AppDatabase db,
    $CompraSessaoItensTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CompraSessaoItensTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CompraSessaoItensTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CompraSessaoItensTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> sessaoId = const Value.absent(),
                Value<String> produto = const Value.absent(),
                Value<double> quantidade = const Value.absent(),
                Value<String> unidade = const Value.absent(),
                Value<String> categoria = const Value.absent(),
                Value<int> ordemCadastro = const Value.absent(),
                Value<bool> comprado = const Value.absent(),
                Value<String?> mercado = const Value.absent(),
                Value<double?> valor = const Value.absent(),
              }) => CompraSessaoItensCompanion(
                id: id,
                sessaoId: sessaoId,
                produto: produto,
                quantidade: quantidade,
                unidade: unidade,
                categoria: categoria,
                ordemCadastro: ordemCadastro,
                comprado: comprado,
                mercado: mercado,
                valor: valor,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String sessaoId,
                required String produto,
                required double quantidade,
                required String unidade,
                required String categoria,
                required int ordemCadastro,
                Value<bool> comprado = const Value.absent(),
                Value<String?> mercado = const Value.absent(),
                Value<double?> valor = const Value.absent(),
              }) => CompraSessaoItensCompanion.insert(
                id: id,
                sessaoId: sessaoId,
                produto: produto,
                quantidade: quantidade,
                unidade: unidade,
                categoria: categoria,
                ordemCadastro: ordemCadastro,
                comprado: comprado,
                mercado: mercado,
                valor: valor,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CompraSessaoItensTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CompraSessaoItensTable,
      CompraSessaoIten,
      $$CompraSessaoItensTableFilterComposer,
      $$CompraSessaoItensTableOrderingComposer,
      $$CompraSessaoItensTableAnnotationComposer,
      $$CompraSessaoItensTableCreateCompanionBuilder,
      $$CompraSessaoItensTableUpdateCompanionBuilder,
      (
        CompraSessaoIten,
        BaseReferences<
          _$AppDatabase,
          $CompraSessaoItensTable,
          CompraSessaoIten
        >,
      ),
      CompraSessaoIten,
      PrefetchHooks Function()
    >;
typedef $$CompraHistoricoCabecalhoTableCreateCompanionBuilder =
    CompraHistoricoCabecalhoCompanion Function({
      required String id,
      required String modeloNome,
      required int dataCompraEpoch,
      Value<int> rowid,
    });
typedef $$CompraHistoricoCabecalhoTableUpdateCompanionBuilder =
    CompraHistoricoCabecalhoCompanion Function({
      Value<String> id,
      Value<String> modeloNome,
      Value<int> dataCompraEpoch,
      Value<int> rowid,
    });

class $$CompraHistoricoCabecalhoTableFilterComposer
    extends Composer<_$AppDatabase, $CompraHistoricoCabecalhoTable> {
  $$CompraHistoricoCabecalhoTableFilterComposer({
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

  ColumnFilters<String> get modeloNome => $composableBuilder(
    column: $table.modeloNome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dataCompraEpoch => $composableBuilder(
    column: $table.dataCompraEpoch,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CompraHistoricoCabecalhoTableOrderingComposer
    extends Composer<_$AppDatabase, $CompraHistoricoCabecalhoTable> {
  $$CompraHistoricoCabecalhoTableOrderingComposer({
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

  ColumnOrderings<String> get modeloNome => $composableBuilder(
    column: $table.modeloNome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dataCompraEpoch => $composableBuilder(
    column: $table.dataCompraEpoch,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CompraHistoricoCabecalhoTableAnnotationComposer
    extends Composer<_$AppDatabase, $CompraHistoricoCabecalhoTable> {
  $$CompraHistoricoCabecalhoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get modeloNome => $composableBuilder(
    column: $table.modeloNome,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dataCompraEpoch => $composableBuilder(
    column: $table.dataCompraEpoch,
    builder: (column) => column,
  );
}

class $$CompraHistoricoCabecalhoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CompraHistoricoCabecalhoTable,
          CompraHistoricoCabecalhoData,
          $$CompraHistoricoCabecalhoTableFilterComposer,
          $$CompraHistoricoCabecalhoTableOrderingComposer,
          $$CompraHistoricoCabecalhoTableAnnotationComposer,
          $$CompraHistoricoCabecalhoTableCreateCompanionBuilder,
          $$CompraHistoricoCabecalhoTableUpdateCompanionBuilder,
          (
            CompraHistoricoCabecalhoData,
            BaseReferences<
              _$AppDatabase,
              $CompraHistoricoCabecalhoTable,
              CompraHistoricoCabecalhoData
            >,
          ),
          CompraHistoricoCabecalhoData,
          PrefetchHooks Function()
        > {
  $$CompraHistoricoCabecalhoTableTableManager(
    _$AppDatabase db,
    $CompraHistoricoCabecalhoTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CompraHistoricoCabecalhoTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CompraHistoricoCabecalhoTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CompraHistoricoCabecalhoTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> modeloNome = const Value.absent(),
                Value<int> dataCompraEpoch = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CompraHistoricoCabecalhoCompanion(
                id: id,
                modeloNome: modeloNome,
                dataCompraEpoch: dataCompraEpoch,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String modeloNome,
                required int dataCompraEpoch,
                Value<int> rowid = const Value.absent(),
              }) => CompraHistoricoCabecalhoCompanion.insert(
                id: id,
                modeloNome: modeloNome,
                dataCompraEpoch: dataCompraEpoch,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CompraHistoricoCabecalhoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CompraHistoricoCabecalhoTable,
      CompraHistoricoCabecalhoData,
      $$CompraHistoricoCabecalhoTableFilterComposer,
      $$CompraHistoricoCabecalhoTableOrderingComposer,
      $$CompraHistoricoCabecalhoTableAnnotationComposer,
      $$CompraHistoricoCabecalhoTableCreateCompanionBuilder,
      $$CompraHistoricoCabecalhoTableUpdateCompanionBuilder,
      (
        CompraHistoricoCabecalhoData,
        BaseReferences<
          _$AppDatabase,
          $CompraHistoricoCabecalhoTable,
          CompraHistoricoCabecalhoData
        >,
      ),
      CompraHistoricoCabecalhoData,
      PrefetchHooks Function()
    >;
typedef $$CompraHistoricoItensTableCreateCompanionBuilder =
    CompraHistoricoItensCompanion Function({
      Value<int> id,
      required String historicoId,
      required String produto,
      required double quantidade,
      required String unidade,
      required String categoria,
      required int ordemCadastro,
      required bool comprado,
      Value<String?> mercado,
      Value<double?> valor,
    });
typedef $$CompraHistoricoItensTableUpdateCompanionBuilder =
    CompraHistoricoItensCompanion Function({
      Value<int> id,
      Value<String> historicoId,
      Value<String> produto,
      Value<double> quantidade,
      Value<String> unidade,
      Value<String> categoria,
      Value<int> ordemCadastro,
      Value<bool> comprado,
      Value<String?> mercado,
      Value<double?> valor,
    });

class $$CompraHistoricoItensTableFilterComposer
    extends Composer<_$AppDatabase, $CompraHistoricoItensTable> {
  $$CompraHistoricoItensTableFilterComposer({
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

  ColumnFilters<String> get historicoId => $composableBuilder(
    column: $table.historicoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get produto => $composableBuilder(
    column: $table.produto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantidade => $composableBuilder(
    column: $table.quantidade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unidade => $composableBuilder(
    column: $table.unidade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoria => $composableBuilder(
    column: $table.categoria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ordemCadastro => $composableBuilder(
    column: $table.ordemCadastro,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get comprado => $composableBuilder(
    column: $table.comprado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mercado => $composableBuilder(
    column: $table.mercado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CompraHistoricoItensTableOrderingComposer
    extends Composer<_$AppDatabase, $CompraHistoricoItensTable> {
  $$CompraHistoricoItensTableOrderingComposer({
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

  ColumnOrderings<String> get historicoId => $composableBuilder(
    column: $table.historicoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get produto => $composableBuilder(
    column: $table.produto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantidade => $composableBuilder(
    column: $table.quantidade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unidade => $composableBuilder(
    column: $table.unidade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoria => $composableBuilder(
    column: $table.categoria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ordemCadastro => $composableBuilder(
    column: $table.ordemCadastro,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get comprado => $composableBuilder(
    column: $table.comprado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mercado => $composableBuilder(
    column: $table.mercado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CompraHistoricoItensTableAnnotationComposer
    extends Composer<_$AppDatabase, $CompraHistoricoItensTable> {
  $$CompraHistoricoItensTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get historicoId => $composableBuilder(
    column: $table.historicoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get produto =>
      $composableBuilder(column: $table.produto, builder: (column) => column);

  GeneratedColumn<double> get quantidade => $composableBuilder(
    column: $table.quantidade,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unidade =>
      $composableBuilder(column: $table.unidade, builder: (column) => column);

  GeneratedColumn<String> get categoria =>
      $composableBuilder(column: $table.categoria, builder: (column) => column);

  GeneratedColumn<int> get ordemCadastro => $composableBuilder(
    column: $table.ordemCadastro,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get comprado =>
      $composableBuilder(column: $table.comprado, builder: (column) => column);

  GeneratedColumn<String> get mercado =>
      $composableBuilder(column: $table.mercado, builder: (column) => column);

  GeneratedColumn<double> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);
}

class $$CompraHistoricoItensTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CompraHistoricoItensTable,
          CompraHistoricoIten,
          $$CompraHistoricoItensTableFilterComposer,
          $$CompraHistoricoItensTableOrderingComposer,
          $$CompraHistoricoItensTableAnnotationComposer,
          $$CompraHistoricoItensTableCreateCompanionBuilder,
          $$CompraHistoricoItensTableUpdateCompanionBuilder,
          (
            CompraHistoricoIten,
            BaseReferences<
              _$AppDatabase,
              $CompraHistoricoItensTable,
              CompraHistoricoIten
            >,
          ),
          CompraHistoricoIten,
          PrefetchHooks Function()
        > {
  $$CompraHistoricoItensTableTableManager(
    _$AppDatabase db,
    $CompraHistoricoItensTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CompraHistoricoItensTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CompraHistoricoItensTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CompraHistoricoItensTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> historicoId = const Value.absent(),
                Value<String> produto = const Value.absent(),
                Value<double> quantidade = const Value.absent(),
                Value<String> unidade = const Value.absent(),
                Value<String> categoria = const Value.absent(),
                Value<int> ordemCadastro = const Value.absent(),
                Value<bool> comprado = const Value.absent(),
                Value<String?> mercado = const Value.absent(),
                Value<double?> valor = const Value.absent(),
              }) => CompraHistoricoItensCompanion(
                id: id,
                historicoId: historicoId,
                produto: produto,
                quantidade: quantidade,
                unidade: unidade,
                categoria: categoria,
                ordemCadastro: ordemCadastro,
                comprado: comprado,
                mercado: mercado,
                valor: valor,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String historicoId,
                required String produto,
                required double quantidade,
                required String unidade,
                required String categoria,
                required int ordemCadastro,
                required bool comprado,
                Value<String?> mercado = const Value.absent(),
                Value<double?> valor = const Value.absent(),
              }) => CompraHistoricoItensCompanion.insert(
                id: id,
                historicoId: historicoId,
                produto: produto,
                quantidade: quantidade,
                unidade: unidade,
                categoria: categoria,
                ordemCadastro: ordemCadastro,
                comprado: comprado,
                mercado: mercado,
                valor: valor,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CompraHistoricoItensTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CompraHistoricoItensTable,
      CompraHistoricoIten,
      $$CompraHistoricoItensTableFilterComposer,
      $$CompraHistoricoItensTableOrderingComposer,
      $$CompraHistoricoItensTableAnnotationComposer,
      $$CompraHistoricoItensTableCreateCompanionBuilder,
      $$CompraHistoricoItensTableUpdateCompanionBuilder,
      (
        CompraHistoricoIten,
        BaseReferences<
          _$AppDatabase,
          $CompraHistoricoItensTable,
          CompraHistoricoIten
        >,
      ),
      CompraHistoricoIten,
      PrefetchHooks Function()
    >;
typedef $$MercadosCadastroTableCreateCompanionBuilder =
    MercadosCadastroCompanion Function({
      required String id,
      required String nome,
      Value<String?> endereco,
      Value<int> rowid,
    });
typedef $$MercadosCadastroTableUpdateCompanionBuilder =
    MercadosCadastroCompanion Function({
      Value<String> id,
      Value<String> nome,
      Value<String?> endereco,
      Value<int> rowid,
    });

class $$MercadosCadastroTableFilterComposer
    extends Composer<_$AppDatabase, $MercadosCadastroTable> {
  $$MercadosCadastroTableFilterComposer({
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

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endereco => $composableBuilder(
    column: $table.endereco,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MercadosCadastroTableOrderingComposer
    extends Composer<_$AppDatabase, $MercadosCadastroTable> {
  $$MercadosCadastroTableOrderingComposer({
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

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endereco => $composableBuilder(
    column: $table.endereco,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MercadosCadastroTableAnnotationComposer
    extends Composer<_$AppDatabase, $MercadosCadastroTable> {
  $$MercadosCadastroTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get endereco =>
      $composableBuilder(column: $table.endereco, builder: (column) => column);
}

class $$MercadosCadastroTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MercadosCadastroTable,
          MercadosCadastroData,
          $$MercadosCadastroTableFilterComposer,
          $$MercadosCadastroTableOrderingComposer,
          $$MercadosCadastroTableAnnotationComposer,
          $$MercadosCadastroTableCreateCompanionBuilder,
          $$MercadosCadastroTableUpdateCompanionBuilder,
          (
            MercadosCadastroData,
            BaseReferences<
              _$AppDatabase,
              $MercadosCadastroTable,
              MercadosCadastroData
            >,
          ),
          MercadosCadastroData,
          PrefetchHooks Function()
        > {
  $$MercadosCadastroTableTableManager(
    _$AppDatabase db,
    $MercadosCadastroTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MercadosCadastroTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MercadosCadastroTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MercadosCadastroTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String?> endereco = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MercadosCadastroCompanion(
                id: id,
                nome: nome,
                endereco: endereco,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nome,
                Value<String?> endereco = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MercadosCadastroCompanion.insert(
                id: id,
                nome: nome,
                endereco: endereco,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MercadosCadastroTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MercadosCadastroTable,
      MercadosCadastroData,
      $$MercadosCadastroTableFilterComposer,
      $$MercadosCadastroTableOrderingComposer,
      $$MercadosCadastroTableAnnotationComposer,
      $$MercadosCadastroTableCreateCompanionBuilder,
      $$MercadosCadastroTableUpdateCompanionBuilder,
      (
        MercadosCadastroData,
        BaseReferences<
          _$AppDatabase,
          $MercadosCadastroTable,
          MercadosCadastroData
        >,
      ),
      MercadosCadastroData,
      PrefetchHooks Function()
    >;
typedef $$AgendamentosMercadoTableCreateCompanionBuilder =
    AgendamentosMercadoCompanion Function({
      required String id,
      required int dataHoraEpoch,
      Value<String?> mercadoId,
      Value<String?> mercadoTexto,
      Value<String?> modeloId,
      Value<String?> modeloNome,
      Value<int> rowid,
    });
typedef $$AgendamentosMercadoTableUpdateCompanionBuilder =
    AgendamentosMercadoCompanion Function({
      Value<String> id,
      Value<int> dataHoraEpoch,
      Value<String?> mercadoId,
      Value<String?> mercadoTexto,
      Value<String?> modeloId,
      Value<String?> modeloNome,
      Value<int> rowid,
    });

class $$AgendamentosMercadoTableFilterComposer
    extends Composer<_$AppDatabase, $AgendamentosMercadoTable> {
  $$AgendamentosMercadoTableFilterComposer({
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

  ColumnFilters<int> get dataHoraEpoch => $composableBuilder(
    column: $table.dataHoraEpoch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mercadoId => $composableBuilder(
    column: $table.mercadoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mercadoTexto => $composableBuilder(
    column: $table.mercadoTexto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modeloId => $composableBuilder(
    column: $table.modeloId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modeloNome => $composableBuilder(
    column: $table.modeloNome,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AgendamentosMercadoTableOrderingComposer
    extends Composer<_$AppDatabase, $AgendamentosMercadoTable> {
  $$AgendamentosMercadoTableOrderingComposer({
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

  ColumnOrderings<int> get dataHoraEpoch => $composableBuilder(
    column: $table.dataHoraEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mercadoId => $composableBuilder(
    column: $table.mercadoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mercadoTexto => $composableBuilder(
    column: $table.mercadoTexto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modeloId => $composableBuilder(
    column: $table.modeloId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modeloNome => $composableBuilder(
    column: $table.modeloNome,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AgendamentosMercadoTableAnnotationComposer
    extends Composer<_$AppDatabase, $AgendamentosMercadoTable> {
  $$AgendamentosMercadoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dataHoraEpoch => $composableBuilder(
    column: $table.dataHoraEpoch,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mercadoId =>
      $composableBuilder(column: $table.mercadoId, builder: (column) => column);

  GeneratedColumn<String> get mercadoTexto => $composableBuilder(
    column: $table.mercadoTexto,
    builder: (column) => column,
  );

  GeneratedColumn<String> get modeloId =>
      $composableBuilder(column: $table.modeloId, builder: (column) => column);

  GeneratedColumn<String> get modeloNome => $composableBuilder(
    column: $table.modeloNome,
    builder: (column) => column,
  );
}

class $$AgendamentosMercadoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AgendamentosMercadoTable,
          AgendamentosMercadoData,
          $$AgendamentosMercadoTableFilterComposer,
          $$AgendamentosMercadoTableOrderingComposer,
          $$AgendamentosMercadoTableAnnotationComposer,
          $$AgendamentosMercadoTableCreateCompanionBuilder,
          $$AgendamentosMercadoTableUpdateCompanionBuilder,
          (
            AgendamentosMercadoData,
            BaseReferences<
              _$AppDatabase,
              $AgendamentosMercadoTable,
              AgendamentosMercadoData
            >,
          ),
          AgendamentosMercadoData,
          PrefetchHooks Function()
        > {
  $$AgendamentosMercadoTableTableManager(
    _$AppDatabase db,
    $AgendamentosMercadoTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AgendamentosMercadoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AgendamentosMercadoTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AgendamentosMercadoTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dataHoraEpoch = const Value.absent(),
                Value<String?> mercadoId = const Value.absent(),
                Value<String?> mercadoTexto = const Value.absent(),
                Value<String?> modeloId = const Value.absent(),
                Value<String?> modeloNome = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AgendamentosMercadoCompanion(
                id: id,
                dataHoraEpoch: dataHoraEpoch,
                mercadoId: mercadoId,
                mercadoTexto: mercadoTexto,
                modeloId: modeloId,
                modeloNome: modeloNome,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int dataHoraEpoch,
                Value<String?> mercadoId = const Value.absent(),
                Value<String?> mercadoTexto = const Value.absent(),
                Value<String?> modeloId = const Value.absent(),
                Value<String?> modeloNome = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AgendamentosMercadoCompanion.insert(
                id: id,
                dataHoraEpoch: dataHoraEpoch,
                mercadoId: mercadoId,
                mercadoTexto: mercadoTexto,
                modeloId: modeloId,
                modeloNome: modeloNome,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AgendamentosMercadoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AgendamentosMercadoTable,
      AgendamentosMercadoData,
      $$AgendamentosMercadoTableFilterComposer,
      $$AgendamentosMercadoTableOrderingComposer,
      $$AgendamentosMercadoTableAnnotationComposer,
      $$AgendamentosMercadoTableCreateCompanionBuilder,
      $$AgendamentosMercadoTableUpdateCompanionBuilder,
      (
        AgendamentosMercadoData,
        BaseReferences<
          _$AppDatabase,
          $AgendamentosMercadoTable,
          AgendamentosMercadoData
        >,
      ),
      AgendamentosMercadoData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ModelosTableTableManager get modelos =>
      $$ModelosTableTableManager(_db, _db.modelos);
  $$ItensModeloTableTableManager get itensModelo =>
      $$ItensModeloTableTableManager(_db, _db.itensModelo);
  $$CompraSessaoCabecalhoTableTableManager get compraSessaoCabecalho =>
      $$CompraSessaoCabecalhoTableTableManager(_db, _db.compraSessaoCabecalho);
  $$CompraSessaoItensTableTableManager get compraSessaoItens =>
      $$CompraSessaoItensTableTableManager(_db, _db.compraSessaoItens);
  $$CompraHistoricoCabecalhoTableTableManager get compraHistoricoCabecalho =>
      $$CompraHistoricoCabecalhoTableTableManager(
        _db,
        _db.compraHistoricoCabecalho,
      );
  $$CompraHistoricoItensTableTableManager get compraHistoricoItens =>
      $$CompraHistoricoItensTableTableManager(_db, _db.compraHistoricoItens);
  $$MercadosCadastroTableTableManager get mercadosCadastro =>
      $$MercadosCadastroTableTableManager(_db, _db.mercadosCadastro);
  $$AgendamentosMercadoTableTableManager get agendamentosMercado =>
      $$AgendamentosMercadoTableTableManager(_db, _db.agendamentosMercado);
}
