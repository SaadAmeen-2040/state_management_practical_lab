// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/password_controller.dart';

class PasswordView extends StatelessWidget {
  const PasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final PasswordController controller = Get.put(PasswordController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Password Visibility Example'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Icon(Icons.lock_outline, size: 48, color: Colors.deepPurple),
                    SizedBox(height: 8),
                    Text(
                      'Password Field Toggle',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Toggle obscure and visible password text with GetX state.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            Obx(
              () => TextField(
                obscureText: controller.isObscured.value,
                onChanged: controller.updatePassword,
                decoration: InputDecoration(
                  labelText: 'Enter Password',
                  hintText: 'Type your secret password',
                  prefixIcon: const Icon(Icons.key),
                  suffixIcon: IconButton(
                    icon: Icon(
                      controller.isObscured.value
                          ? Icons.visibility_off
                          : Icons.visibility,
                      color: controller.isObscured.value
                          ? Colors.grey
                          : Theme.of(context).colorScheme.primary,
                    ),
                    onPressed: controller.toggleVisibility,
                    tooltip: controller.isObscured.value
                        ? 'Show Password'
                        : 'Hide Password',
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Card(
              color: Colors.deepPurple.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Current State Info:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Obx(
                      () => Row(
                        children: [
                          const Text('Visibility: '),
                          Chip(
                            avatar: Icon(
                              controller.isObscured.value
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              size: 16,
                            ),
                            label: Text(
                              controller.isObscured.value
                                  ? 'Obscured (Hidden)'
                                  : 'Visible (Shown)',
                            ),
                            backgroundColor: controller.isObscured.value
                                ? Colors.grey.shade200
                                : Colors.green.shade100,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Obx(
                      () => Text(
                        'Actual Password: ${controller.passwordText.value.isEmpty ? "(Empty)" : (controller.isObscured.value ? "••••••••" : controller.passwordText.value)}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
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
}
