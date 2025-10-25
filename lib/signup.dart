import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final _accountController = TextEditingController();
  final _regCodeController = TextEditingController();
  final _mobileController = TextEditingController();
  final _mobileOtpController = TextEditingController();
  final _emailController = TextEditingController();
  final _emailOtpController = TextEditingController();

  bool _mobileVerified = false;
  bool _emailVerified = false;

  bool get _canRegister => _mobileVerified && _emailVerified;

  void _verifyMobileOtp() {
    // Simulate OTP verification
    if (_mobileOtpController.text == "1234") {
      setState(() => _mobileVerified = true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Mobile number verified successfully")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid Mobile OTP")),
      );
    }
  }

  void _verifyEmailOtp() {
    // Simulate OTP verification
    if (_emailOtpController.text == "5678") {
      setState(() => _emailVerified = true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Email verified successfully")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid Email OTP")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF6FF),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 60),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF42A5F5), Color(0xFF2196F3)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: const Center(
                child: Text(
                  'TUBIMO',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // White Card Container
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: Text(
                        'SIGN UP',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2196F3),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    _buildTextField("Account No.", _accountController),
                    const SizedBox(height: 15),

                    _buildTextField("Registration Code", _regCodeController),
                    const Padding(
                      padding: EdgeInsets.only(left: 8.0, top: 4),
                      child: Text(
                        "Code found in your latest billing statement",
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ),
                    const SizedBox(height: 20),

                    _buildTextField("Mobile No.", _mobileController),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _buildTextField(
                            "OTP Code",
                            _mobileOtpController,
                            enabled: !_mobileVerified,
                          ),
                        ),
                        const SizedBox(width: 10),
                        _buildVerifyButton(
                          _mobileVerified ? "Verified" : "Verify OTP",
                          _mobileVerified ? null : _verifyMobileOtp,
                          verified: _mobileVerified,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    _buildTextField("Email Address", _emailController),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _buildTextField(
                            "OTP Code",
                            _emailOtpController,
                            enabled: !_emailVerified,
                          ),
                        ),
                        const SizedBox(width: 10),
                        _buildVerifyButton(
                          _emailVerified ? "Verified" : "Verify OTP",
                          _emailVerified ? null : _verifyEmailOtp,
                          verified: _emailVerified,
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),

                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 100, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          backgroundColor: _canRegister
                              ? const Color(0xFF2196F3)
                              : Colors.grey.shade400,
                        ),
                        onPressed: _canRegister
                            ? () {
                                if (_formKey.currentState!.validate()) {
                                  // handle registration
                                }
                              }
                            : null,
                        child: const Text(
                          'REGISTER',
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),

                    Center(
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Text(
                          "Already have an account? Login",
                          style: TextStyle(
                            color: Color(0xFF2196F3),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {bool enabled = true}) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.grey),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF2196F3)),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF42A5F5), width: 2),
        ),
      ),
      validator: (value) =>
          value == null || value.isEmpty ? 'Please enter $label' : null,
    );
  }

  Widget _buildVerifyButton(String text, VoidCallback? onPressed,
      {bool verified = false}) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        backgroundColor:
            verified ? Colors.green : const Color(0xFF42A5F5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: const TextStyle(fontSize: 13, color: Colors.white),
      ),
    );
  }
}
