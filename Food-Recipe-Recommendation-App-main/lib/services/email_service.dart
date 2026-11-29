import 'dart:convert';
import 'package:http/http.dart' as http;
import '../services/email_service.dart';
import '../utils/otp_generator.dart';
class EmailService {
  static Future<bool> sendOtp({
  required String email,
  required String otp,
}) async {
  const serviceId = 'service_scgailq';
  const templateId = 'template_x4n6ten';
  const publicKey = 'LRK1anXUt9J50QLwA';

  final response = await http.post(
    Uri.parse('https://api.emailjs.com/api/v1.0/email/send'),
    headers: {
      'Content-Type': 'application/json',
    },
    body: jsonEncode({
      'service_id': serviceId,
      'template_id': templateId,
      'user_id': publicKey,
      'template_params': {
        'email': email,
        'passcode': otp,
        'time': '5 minutes',
      }
    }),
  );

  print('STATUS: ${response.statusCode}');
  print('BODY: ${response.body}');

  return response.statusCode == 200;
}
}