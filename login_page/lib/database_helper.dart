import 'package:mysql1/mysql1.dart';

class DatabaseHelper {
  final String host = 'your_host';
  final int port = 3306;
  final String user = 'root';
  final String password = '';
  final String db = 'FaceRecognitionApp';

  Future<MySqlConnection> _connect() async {
    return await MySqlConnection.connect(ConnectionSettings(
      host: host,
      port: port,
      user: user,
      password: password,
      db: db,
    ));
  }

  // استدعاء الإجراء RegisterUser
  Future<void> registerUser(String username, String email, String fullName, String password) async {
    var conn = await _connect();

    var result = await conn.query(
        'CALL RegisterUser(?, ?, ?, ?)', [username, email, fullName, password]);

    print('User registered with ID: ${result.insertId}');

    await conn.close();
  }

  // استدعاء الإجراء VerifyLogin
  Future<bool> verifyLogin(String username, String password) async {
    var conn = await _connect();

    var results = await conn.query(
        'CALL VerifyLogin(?, ?, @UserID, @IsValid)', [username, password]);

    // الحصول على قيمة الإجراء من المتغيرات
    var userID = await conn.query('SELECT @UserID');
    var isValid = await conn.query('SELECT @IsValid');

    await conn.close();

    // فحص إذا كانت عملية الدخول ناجحة
    return isValid.first[0] == 1; // إذا كانت القيمة 1، يكون الدخول صحيحًا
  }

  // استدعاء الإجراء InsertFaceData
  Future<void> insertFaceData(int userID, String faceEmbedding) async {
    var conn = await _connect();

    await conn.query('CALL InsertFaceData(?, ?)', [userID, faceEmbedding]);

    print('Face data inserted for user ID: $userID');

    await conn.close();
  }
}
