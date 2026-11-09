import 'package:drift/drift.dart';

class EmployeeTable extends Table {
  TextColumn get id => text()();

  TextColumn get name => text()();

  TextColumn get email => text()();

  TextColumn get role => text().withDefault(const Constant('Manager'))();

  BoolColumn get isFromOwner => boolean().withDefault(const Constant(true))();

  TextColumn get shopId => text().nullable()();

  BoolColumn get activeStatus =>
      boolean().nullable().withDefault(const Constant(true))();

  BoolColumn get isLogOut =>
      boolean().nullable().withDefault(const Constant(false))();

  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}
