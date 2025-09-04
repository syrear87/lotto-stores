// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'water_log_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetWaterLogModelCollection on Isar {
  IsarCollection<WaterLogModel> get waterLogModels => this.collection();
}

const WaterLogModelSchema = CollectionSchema(
  name: r'WaterLogModel',
  id: -455289332314453527,
  properties: {
    r'dateTime': PropertySchema(
      id: 0,
      name: r'dateTime',
      type: IsarType.dateTime,
    ),
    r'ml': PropertySchema(
      id: 1,
      name: r'ml',
      type: IsarType.long,
    ),
    r'waterId': PropertySchema(
      id: 2,
      name: r'waterId',
      type: IsarType.string,
    )
  },
  estimateSize: _waterLogModelEstimateSize,
  serialize: _waterLogModelSerialize,
  deserialize: _waterLogModelDeserialize,
  deserializeProp: _waterLogModelDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _waterLogModelGetId,
  getLinks: _waterLogModelGetLinks,
  attach: _waterLogModelAttach,
  version: '3.1.0+1',
);

int _waterLogModelEstimateSize(
  WaterLogModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.waterId.length * 3;
  return bytesCount;
}

void _waterLogModelSerialize(
  WaterLogModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.dateTime);
  writer.writeLong(offsets[1], object.ml);
  writer.writeString(offsets[2], object.waterId);
}

WaterLogModel _waterLogModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = WaterLogModel();
  object.dateTime = reader.readDateTime(offsets[0]);
  object.id = id;
  object.ml = reader.readLong(offsets[1]);
  object.waterId = reader.readString(offsets[2]);
  return object;
}

P _waterLogModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTime(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _waterLogModelGetId(WaterLogModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _waterLogModelGetLinks(WaterLogModel object) {
  return [];
}

void _waterLogModelAttach(
    IsarCollection<dynamic> col, Id id, WaterLogModel object) {
  object.id = id;
}

extension WaterLogModelQueryWhereSort
    on QueryBuilder<WaterLogModel, WaterLogModel, QWhere> {
  QueryBuilder<WaterLogModel, WaterLogModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension WaterLogModelQueryWhere
    on QueryBuilder<WaterLogModel, WaterLogModel, QWhereClause> {
  QueryBuilder<WaterLogModel, WaterLogModel, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterWhereClause> idNotEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension WaterLogModelQueryFilter
    on QueryBuilder<WaterLogModel, WaterLogModel, QFilterCondition> {
  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition>
      dateTimeEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dateTime',
        value: value,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition>
      dateTimeGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'dateTime',
        value: value,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition>
      dateTimeLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'dateTime',
        value: value,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition>
      dateTimeBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'dateTime',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition> mlEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ml',
        value: value,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition>
      mlGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ml',
        value: value,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition> mlLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ml',
        value: value,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition> mlBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ml',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition>
      waterIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'waterId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition>
      waterIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'waterId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition>
      waterIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'waterId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition>
      waterIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'waterId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition>
      waterIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'waterId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition>
      waterIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'waterId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition>
      waterIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'waterId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition>
      waterIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'waterId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition>
      waterIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'waterId',
        value: '',
      ));
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterFilterCondition>
      waterIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'waterId',
        value: '',
      ));
    });
  }
}

extension WaterLogModelQueryObject
    on QueryBuilder<WaterLogModel, WaterLogModel, QFilterCondition> {}

extension WaterLogModelQueryLinks
    on QueryBuilder<WaterLogModel, WaterLogModel, QFilterCondition> {}

extension WaterLogModelQuerySortBy
    on QueryBuilder<WaterLogModel, WaterLogModel, QSortBy> {
  QueryBuilder<WaterLogModel, WaterLogModel, QAfterSortBy> sortByDateTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dateTime', Sort.asc);
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterSortBy>
      sortByDateTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dateTime', Sort.desc);
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterSortBy> sortByMl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ml', Sort.asc);
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterSortBy> sortByMlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ml', Sort.desc);
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterSortBy> sortByWaterId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterId', Sort.asc);
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterSortBy> sortByWaterIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterId', Sort.desc);
    });
  }
}

extension WaterLogModelQuerySortThenBy
    on QueryBuilder<WaterLogModel, WaterLogModel, QSortThenBy> {
  QueryBuilder<WaterLogModel, WaterLogModel, QAfterSortBy> thenByDateTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dateTime', Sort.asc);
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterSortBy>
      thenByDateTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dateTime', Sort.desc);
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterSortBy> thenByMl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ml', Sort.asc);
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterSortBy> thenByMlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ml', Sort.desc);
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterSortBy> thenByWaterId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterId', Sort.asc);
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QAfterSortBy> thenByWaterIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterId', Sort.desc);
    });
  }
}

extension WaterLogModelQueryWhereDistinct
    on QueryBuilder<WaterLogModel, WaterLogModel, QDistinct> {
  QueryBuilder<WaterLogModel, WaterLogModel, QDistinct> distinctByDateTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dateTime');
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QDistinct> distinctByMl() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ml');
    });
  }

  QueryBuilder<WaterLogModel, WaterLogModel, QDistinct> distinctByWaterId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'waterId', caseSensitive: caseSensitive);
    });
  }
}

extension WaterLogModelQueryProperty
    on QueryBuilder<WaterLogModel, WaterLogModel, QQueryProperty> {
  QueryBuilder<WaterLogModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<WaterLogModel, DateTime, QQueryOperations> dateTimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dateTime');
    });
  }

  QueryBuilder<WaterLogModel, int, QQueryOperations> mlProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ml');
    });
  }

  QueryBuilder<WaterLogModel, String, QQueryOperations> waterIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'waterId');
    });
  }
}
