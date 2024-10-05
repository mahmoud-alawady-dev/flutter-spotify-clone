import 'dart:io';

class ServerConst {
  static String serverURL = //'http://127.0.0.1:8000';

      Platform.isAndroid ? 'http://192.168.1.5:8000' : 'http://127.0.0.1:8000';
}
