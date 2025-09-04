import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

/// SQLite 데이터베이스 초기화 및 관리
class AppDatabase {
  static Database? _database;
  static const String _databaseName = 'nyam_yam_log.db';
  static const int _databaseVersion = 1;

  /// SQLite 인스턴스 가져오기
  static Future<Database> get instance async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  /// 데이터베이스 초기화
  static Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, _databaseName);

    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
    );
  }

  /// 데이터베이스 생성
  static Future<void> _onCreate(Database db, int version) async {
    // 사용자 프로필 테이블
    await db.execute('''
      CREATE TABLE user_profile (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        sex TEXT NOT NULL,
        birth_year INTEGER,
        height_cm REAL,
        weight_kg REAL,
        activity TEXT,
        kcal_target INTEGER,
        protein_target INTEGER
      )
    ''');

    // 식사 기록 테이블
    await db.execute('''
      CREATE TABLE meal_entry (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        meal_id TEXT NOT NULL UNIQUE,
        date TEXT NOT NULL,
        slot TEXT NOT NULL,
        name TEXT NOT NULL,
        quantity REAL NOT NULL,
        unit TEXT NOT NULL,
        kcal INTEGER NOT NULL,
        carb REAL NOT NULL,
        protein REAL NOT NULL,
        fat REAL NOT NULL,
        photo_path TEXT
      )
    ''');

    // 물 섭취 기록 테이블
    await db.execute('''
      CREATE TABLE water_log (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        water_id TEXT NOT NULL UNIQUE,
        date_time TEXT NOT NULL,
        ml INTEGER NOT NULL
      )
    ''');

    // 체중 기록 테이블
    await db.execute('''
      CREATE TABLE weight_log (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        weight_id TEXT NOT NULL UNIQUE,
        date_time TEXT NOT NULL,
        weight_kg REAL NOT NULL
      )
    ''');

    // 인덱스 생성
    await db.execute('CREATE INDEX idx_meal_entry_date ON meal_entry(date)');
    await db.execute('CREATE INDEX idx_meal_entry_slot ON meal_entry(slot)');
    await db.execute('CREATE INDEX idx_water_log_date ON water_log(date_time)');
    await db.execute(
      'CREATE INDEX idx_weight_log_date ON weight_log(date_time)',
    );
  }

  /// 데이터베이스 닫기
  static Future<void> close() async {
    await _database?.close();
    _database = null;
  }
}
