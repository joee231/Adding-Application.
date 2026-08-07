import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../bloc/auth_bloc.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _cpasswordController = TextEditingController();
  final _dobController = TextEditingController();
  final _ageController = TextEditingController();
  final _phoneController = TextEditingController();
  final _bioController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  
  String _role = 'candidate';
  String _gender = 'male';

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _cpasswordController.dispose();
    _dobController.dispose();
    _ageController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.unauthenticated && state.errorMessage == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Account created! Please log in.')),
          );
          Navigator.of(context).pop();
        } else if (state.status == AuthStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage ?? 'Signup failed')),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
            child: Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 500),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    const Text('Join LiveQuiz', style: AppTextStyles.h1),
                    const SizedBox(height: AppSpacing.xs),
                    const Text(
                      'Complete all fields to create your host or candidate account.',
                      style: AppTextStyles.bodyMedium,
                    ),
                      const SizedBox(height: AppSpacing.xl),
                      
                      CustomTextField(
                        label: 'Full Name',
                        hintText: 'e.g. Youssef Usama',
                        controller: _fullNameController,
                        validator: (v) {
                          if (v == null || v.isEmpty) return 'Full name is required';
                          final parts = v.trim().split(' ');
                          if (parts.length < 2) return 'Please enter both first and last name';
                          if (parts.last.length < 3) return 'Last name must be at least 3 characters';
                          return null;
                        },
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      
                      CustomTextField(
                        label: 'Email Address',
                        hintText: 'name@example.com',
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) => (v == null || !v.contains('@')) ? 'Valid email required' : null,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: CustomTextField(
                              label: 'Age',
                              hintText: '21',
                              controller: _ageController,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Gender', style: AppTextStyles.h3.copyWith(fontSize: 14)),
                                const SizedBox(height: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: AppColors.border),
                                    borderRadius: AppRadius.roundedSm,
                                  ),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      value: _gender,
                                      isExpanded: true,
                                      items: const [
                                        DropdownMenuItem(value: 'male', child: Text('Male')),
                                        DropdownMenuItem(value: 'female', child: Text('Female')),
                                      ],
                                      onChanged: (v) => setState(() => _gender = v!),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),

                      CustomTextField(
                        label: 'Date of Birth',
                        hintText: 'YYYY-MM-DD',
                        controller: _dobController,
                        keyboardType: TextInputType.datetime,
                        validator: (v) => v!.isEmpty ? 'DOB is required' : null,
                      ),
                      const SizedBox(height: AppSpacing.lg),

                      CustomTextField(
                        label: 'Phone Number',
                        hintText: '+20...',
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: AppSpacing.lg),

                      CustomTextField(
                        label: 'Bio',
                        hintText: 'Tell us about yourself...',
                        controller: _bioController,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      
                      CustomTextField(
                        label: 'Password',
                        hintText: 'Min 6 characters',
                        controller: _passwordController,
                        obscureText: true,
                        validator: (v) => v!.length < 6 ? 'Password too short' : null,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      
                      CustomTextField(
                        label: 'Confirm Password',
                        hintText: 'Repeat password',
                        controller: _cpasswordController,
                        obscureText: true,
                        validator: (v) => v != _passwordController.text ? 'Passwords do not match' : null,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      
                      Text('I am a:', style: AppTextStyles.h3.copyWith(fontSize: 14)),
                      Row(
                        children: [
                          Radio<String>(
                            value: 'candidate',
                            groupValue: _role,
                            activeColor: AppColors.primary,
                            onChanged: (v) => setState(() => _role = v!),
                          ),
                          const Text('Candidate'),
                          const SizedBox(width: AppSpacing.md),
                          Radio<String>(
                            value: 'host',
                            groupValue: _role,
                            activeColor: AppColors.primary,
                            onChanged: (v) => setState(() => _role = v!),
                          ),
                          const Text('Host'),
                        ],
                      ),
                      
                      const SizedBox(height: AppSpacing.xl),
                      
                      BlocBuilder<AuthBloc, AuthState>(
                        builder: (context, state) {
                          return Column(
                            children: [
                              PrimaryButton(
                                text: 'Create Account',
                                isLoading: state.status == AuthStatus.loading,
                                onPressed: () {
                                  print('DEBUG: Signup button pressed');
                                  if (_formKey.currentState!.validate()) {
                                    print('DEBUG: Validation PASSED - sending SignupRequested event');
                                    context.read<AuthBloc>().add(
                                      SignupRequested(
                                        fullName: _fullNameController.text,
                                        email: _emailController.text,
                                        password: _passwordController.text,
                                        cpassword: _cpasswordController.text,
                                        dob: _dobController.text,
                                        gender: _gender,
                                        age: int.tryParse(_ageController.text),
                                        phone: _phoneController.text,
                                        bio: _bioController.text,
                                        role: _role,
                                      ),
                                    );
                                  } else {
                                    print('DEBUG: Validation FAILED - check form errors');
                                  }
                                },
                              ),
                              if (state.status == AuthStatus.error)
                                Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    state.errorMessage ?? 'Signup failed',
                                    style: const TextStyle(color: AppColors.error),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: AppSpacing.xl),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
