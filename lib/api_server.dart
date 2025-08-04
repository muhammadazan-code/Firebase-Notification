import 'package:googleapis_auth/auth_io.dart';

class GetServerKey {
  Future<String> serverToken() async {
    final scopes = [
      "https://www.googleapis.com/auth/userinfo.email",
      "https://www.googleapis.com/auth/firebase.database",
      "https://www.googleapis.com/auth/firebase.messaging",
    ];
    final client = await clientViaServiceAccount(
      ServiceAccountCredentials.fromJson({
        "type": "service_account",
        "project_id": "fir-notification-86e9c",
        "private_key_id": "9a5eab5e4ec7be8eedd593996bfc0c75b7e0e8a5",
        "private_key":
            "-----BEGIN PRIVATE KEY-----\nMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQCV4QI1zs7UiZM4\n48keZX9WlWDuTHfmgNqlqHOblQWT9IvN8LccFI9c/w7HnkWmmAYRll2HzO+p/K35\n69xqqdso3hObFzhAi2x64Jd7S4+kHKMAuDRH8a8sHEfHSTajpU++wFO/HJfmdW8I\nYdG3GbtSYDLAul//oGn1z/LVF2YgJYzeuv2JK+pGdrDuucwJWWjibRyYZioQS6gU\nSR6D9upfAliC06CGueO87FXICGAQQevqhIvmUZow0jaV0hMiplTXVgKy9d9y3SNl\n0DIHC74wK3asx2CZ2N6mLM0vXZ9WmucJTq/C+DERHs9nUPFfUjhugQCF5pxy5iPy\n+xWsGNH9AgMBAAECggEAA1g6muXLEs4hJW9b4RxFu7Jor9iwAkpU1saMEehA8BzQ\nc9+PzoYc7ufYNhcvmbihxgmze6DUplf3r/CWAiFZPS+7g0YA4Nvbp2BUsREuGuzy\nrETwEbzwek0FQwq8t+kr/uc+1zB1qVRsjmTUb8AYwI1aBJgEJWm4g55I3n1/r27u\nVrHHO4Sp3i9D8hHRuuocHfMB2LHYdqntW+r20/C6ECwadxPifKaPVgQPVDCU2nHT\nL/UEOMrYmoRzn69NNf87dQOsqhDlNmldjEkhDWvX1HSR8LkZazUhQUavhEq2NYTA\nxCSrt1mk0bxvnVaDf3bQ0VfU3tIl0v3lSaI4pFKvlwKBgQDLWP30qZWlAjOd4N3x\nOvHRD4+Fg7MaoItKuRAbesiVjNzIAA5jlWAhE2cCzT572L1ggT+ABCqP3nBk5WrI\nhWSYihY5i1sPlWRCLB0MOaWo67xQgQl9llKMjHSmy+T/SKugzSxDB1KDY4PlO57s\nesujb169/bpHxDZsyxOmic+FawKBgQC8r9DTyJZKXpUljM5S7qP6L/dx2VOL+lEe\n+xFSWNDbnxe2SdIBPzyH1aZYzMSh9WhtV44CBuZK77xhBnM2bp4qiRc7al+C4U86\nCHtWXi1prFbsh86qgj9CicHQRX+223EEyX4VjtxZgOyvkikTsAunFfNmCfbUcGuT\nLfEDYyt4NwKBgBXvzcW9HbWlXSglAAxsDXY+NX9zy7iNpTk0abZtMoJfpdm1l9fK\nX4px62Tz+0+k/BkTGGSZDnZiysE3tqNXMJj8HJWsoPA3b49r7t5IwcRNWg1dPkbc\nFp+u706nJFcd4dYBDEtW2OHvtGTgX66nOJyzAQeB/byMQErQRZhruYVtAoGAYCTu\nMZv6CLcdJF8VGukCoQ8j9N0aVy8ber/P2bfr5JyyRm5jFcOVIlnZQ1JDt4sGxQBi\nGeJOIkz6Hi5dMpU2/tGQBvRy6ovIBPghcKbYWQo52Jhy1Cs99LehDHD9XL2AX0IU\nfwOmf+zTrbq6N4/ywBbNSWc2YJVQG1TDhEhZ9A0CgYAzFSh/ah8RpZ0ybdJDK56P\nxhY9lm2IIzSa31eHu9vSwfN8iFBZ94j4cFExXX/fNBkeOc2gaUJmq+K5j0Pjcc5i\nB/WFqEvfcsMvAmFVCUBtxCS3h7D7/KQBjA6OtJ66FIIBOpAyniXGGBunCch91P73\np9XWZOngGjbQ4vJ4fzQIgw==\n-----END PRIVATE KEY-----\n",
        "client_email":
            "firebase-adminsdk-fbsvc@fir-notification-86e9c.iam.gserviceaccount.com",
        "client_id": "110625850347372209997",
        "auth_uri": "https://accounts.google.com/o/oauth2/auth",
        "token_uri": "https://oauth2.googleapis.com/token",
        "auth_provider_x509_cert_url":
            "https://www.googleapis.com/oauth2/v1/certs",
        "client_x509_cert_url":
            "https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-fbsvc%40fir-notification-86e9c.iam.gserviceaccount.com",
        "universe_domain": "googleapis.com",
      }),
      scopes,
    );
    final accessServerKey = client.credentials.accessToken.data;
    return accessServerKey;
  }
}
