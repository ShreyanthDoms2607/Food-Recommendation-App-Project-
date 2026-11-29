import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/email_service.dart';
import '../utils/otp_generator.dart';
/// Called from RegisterScreen after the user fills in their details.
/// Receives the OTP that was "sent" so it can verify on this screen.
/// On success, calls [onVerified].
class OtpScreen extends StatefulWidget {
  final String email;
  final String otp;           // the generated OTP passed in
  final VoidCallback onVerified; // called when the user enters the correct OTP

  const OtpScreen({
    Key? key,
    required this.email,
    required this.otp,
    required this.onVerified,
  }) : super(key: key);

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  int _secondsLeft = 60;
  Timer? _timer;
  String? _error;
  bool _verified = false;
  String? _newOtp;   // holds a resent OTP

  @override
  void initState() {
    super.initState();
    _newOtp = widget.otp;
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _controllers) c.dispose();
    for (final f in _focusNodes) f.dispose();
    super.dispose();
  }

  // ── Timer ──────────────────────────────────────────────────────────
  void _startTimer() {
    _timer?.cancel();
    setState(() => _secondsLeft = 60);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsLeft == 0) {
        t.cancel();
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }
Future<void> _resendOtp() async {
  _newOtp = generateOtp();

  await EmailService.sendOtp(
    email: widget.email,
    otp: _newOtp!,
  );

  // rest of your code...

 
    for (final c in _controllers) c.clear();
    _focusNodes.first.requestFocus();
    setState(() => _error = null);
    _startTimer();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('New OTP sent to ${widget.email}  (demo: $_newOtp)'),
        backgroundColor: Colors.deepOrange,
        duration: const Duration(seconds: 4),
      ),
    );
  }

  // ── Verify ─────────────────────────────────────────────────────────
  void _verify() {
    final entered = _controllers.map((c) => c.text).join();
    if (entered.length < 6) {
      setState(() => _error = 'Please enter all 6 digits');
      return;
    }
    if (entered == _newOtp) {
      setState(() {
        _verified = true;
        _error = null;
      });
      Future.delayed(const Duration(milliseconds: 600), widget.onVerified);
    } else {
      setState(() => _error = 'Incorrect OTP. Please try again.');
      for (final c in _controllers) c.clear();
      _focusNodes.first.requestFocus();
    }
  }

  // ── Build ──────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange.shade400, Colors.deepOrange.shade600],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Icon + header
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    child: _verified
                        ? const Icon(Icons.check_circle,
                            key: ValueKey('check'), size: 80, color: Colors.white)
                        : const Icon(Icons.mark_email_read_outlined,
                            key: ValueKey('email'), size: 80, color: Colors.white),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    _verified ? 'Verified!' : 'Verify Your Email',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _verified
                        ? 'Taking you to the app…'
                        : 'We sent a 6-digit code to\n${widget.email}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 14, color: Colors.white70),
                  ),

                  // Demo hint
                  if (!_verified) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Demo OTP: ${_newOtp ?? widget.otp}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ],

                  const SizedBox(height: 40),

                  // OTP boxes
                  if (!_verified)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(6, (i) {
                        return Container(
                          width: 46,
                          height: 56,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: _error != null
                                  ? Colors.red.shade300
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: TextField(
                            controller: _controllers[i],
                            focusNode: _focusNodes[i],
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            maxLength: 1,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepOrange,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            decoration: const InputDecoration(
                              counterText: '',
                              border: InputBorder.none,
                            ),
                            onChanged: (val) {
                              if (val.isNotEmpty && i < 5) {
                                _focusNodes[i + 1].requestFocus();
                              }
                              if (val.isEmpty && i > 0) {
                                _focusNodes[i - 1].requestFocus();
                              }
                              // Auto-verify when all 6 filled
                              final all = _controllers
                                  .map((c) => c.text)
                                  .join();
                              if (all.length == 6) _verify();
                            },
                          ),
                        );
                      }),
                    ),

                  // Error
                  if (_error != null) ...[
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.red.shade200,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _error!,
                        style: TextStyle(color: Colors.red.shade900),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],

                  const SizedBox(height: 28),

                  // Verify button
                  if (!_verified)
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _verify,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Verify OTP',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange,
                          ),
                        ),
                      ),
                    ),

                  const SizedBox(height: 20),

                  // Resend row
                  if (!_verified)
                    _secondsLeft > 0
                        ? Text(
                            'Resend code in 0:${_secondsLeft.toString().padLeft(2, '0')}',
                            style: const TextStyle(color: Colors.white70),
                          )
                        : GestureDetector(
                            onTap: _resendOtp,
                            child: const Text(
                              'Resend OTP',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Utility: generate a random 6-digit OTP string
