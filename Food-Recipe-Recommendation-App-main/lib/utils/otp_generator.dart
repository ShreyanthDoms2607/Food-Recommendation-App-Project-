import 'dart:math';

String generateOtp() {
  Random random = Random();
  return (100000 + random.nextInt(900000)).toString();
}