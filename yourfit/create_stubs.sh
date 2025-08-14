#!/bin/bash

# Create API implementation stubs
cat > lib/features/auth/data/auth_api.dart << 'EOFILE'
import 'auth_repository.dart';
import '../domain/models/user.dart';
import '../domain/models/fitness_profile.dart';
import '../../../dio/dio_client.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthApiRepository implements AuthRepository {
  final DioClient dio;
  final FlutterSecureStorage storage;

  AuthApiRepository({required this.dio, required this.storage});

  @override
  Future<({User user, String token})> signUp({
    required String fullName,
    required String email,
    required String password,
    required String passwordConfirm,
    required DateTime dateOfBirth,
    String? phoneNumber,
  }) async {
    final response = await dio.post('/api/auth/signup', data: {
      'fullName': fullName,
      'email': email,
      'password': password,
      'passwordConfirm': passwordConfirm,
      'dateOfBirth': dateOfBirth.toIso8601String(),
      'phoneNumber': phoneNumber,
    });
    
    return (
      user: User.fromJson(response.data['user']),
      token: response.data['token'],
    );
  }

  @override
  Future<({User user, String token, bool profileCompleted})> signIn({
    required String email,
    required String password,
  }) async {
    final response = await dio.post('/api/auth/login', data: {
      'email': email,
      'password': password,
    });
    
    return (
      user: User.fromJson(response.data['user']),
      token: response.data['token'],
      profileCompleted: response.data['profileCompleted'] ?? false,
    );
  }

  @override
  Future<void> signOut() async {
    await clearToken();
  }

  @override
  Future<User?> getCurrentUser() async {
    try {
      final response = await dio.get('/api/user/profile');
      return User.fromJson(response.data);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<bool> isAuthenticated() async {
    final token = await getToken();
    return token != null;
  }

  @override
  Future<bool> getProfileStatus() async {
    try {
      final response = await dio.get('/api/user/profile-status');
      return response.data['profileCompleted'] ?? false;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<FitnessProfile> setupProfile({required FitnessProfile profile}) async {
    final response = await dio.post('/api/user/setup', data: profile.toJson());
    return FitnessProfile.fromJson(response.data['profile']);
  }

  @override
  Future<FitnessProfile> updateProfile({required FitnessProfile profile}) async {
    final response = await dio.put('/api/user/profile', data: profile.toJson());
    return FitnessProfile.fromJson(response.data);
  }

  @override
  Future<void> forgotPassword({required String email}) async {
    await dio.post('/api/auth/forgot-password', data: {'email': email});
  }

  @override
  Future<void> resetPassword({
    required String token,
    required String newPassword,
    required String confirmPassword,
  }) async {
    await dio.post('/api/auth/reset-password', data: {
      'token': token,
      'newPassword': newPassword,
      'confirmPassword': confirmPassword,
    });
  }

  @override
  Future<String?> getToken() async {
    return await storage.read(key: 'auth_token');
  }

  @override
  Future<void> saveToken(String token) async {
    await storage.write(key: 'auth_token', value: token);
  }

  @override
  Future<void> clearToken() async {
    await storage.delete(key: 'auth_token');
  }
}
EOFILE

# Create Login Page
cat > lib/features/auth/presentation/login_page.dart << 'EOFILE'
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.fitness_center,
                    size: 80,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Welcome Back!',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Sign in to continue your fitness journey',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 48),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword ? Icons.visibility : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => context.push('/forgot-password'),
                      child: const Text('Forgot Password?'),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : () => context.go('/dashboard'),
                      child: _isLoading
                          ? const CircularProgressIndicator()
                          : const Text('Sign In'),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account?"),
                      TextButton(
                        onPressed: () => context.push('/signup'),
                        child: const Text('Sign Up'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
EOFILE

# Create other essential pages as stubs
for page in signup_page forgot_password_page; do
  cat > lib/features/auth/presentation/$page.dart << EOFILE
import 'package:flutter/material.dart';

class ${page//_/ }Page extends StatelessWidget {
  const ${page//_/ }Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${page//_/ }')),
      body: const Center(child: Text('${page//_/ } Page')),
    );
  }
}
EOFILE
done

# Create repository interfaces
for repo in hydration nutrition workouts progress; do
  cat > lib/features/$repo/data/${repo}_repository.dart << EOFILE
abstract class ${repo^}Repository {
  // Repository interface for $repo
}
EOFILE
  
  cat > lib/features/$repo/data/${repo}_api.dart << EOFILE
import '${repo}_repository.dart';
import '../../../dio/dio_client.dart';

class ${repo^}ApiRepository implements ${repo^}Repository {
  final DioClient dio;
  ${repo^}ApiRepository({required this.dio});
}
EOFILE
  
  cat > lib/features/$repo/data/mock_${repo}.dart << EOFILE
import '${repo}_repository.dart';

class Mock${repo^}Repository implements ${repo^}Repository {
  // Mock implementation
}
EOFILE
done

# Create main feature pages
cat > lib/features/dashboard/presentation/dashboard_page.dart << 'EOFILE'
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('YourFit'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome back!',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            _buildQuickStats(context),
            const SizedBox(height: 24),
            _buildTodayWorkout(context),
            const SizedBox(height: 24),
            _buildNutritionSummary(context),
            const SizedBox(height: 24),
            _buildHydrationCard(context),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStats(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Today\'s Progress',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(context, '1,850', 'Calories', Icons.local_fire_department),
                _buildStatItem(context, '2.5L', 'Water', Icons.water_drop),
                _buildStatItem(context, '45min', 'Exercise', Icons.fitness_center),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, String value, String label, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 32, color: Theme.of(context).colorScheme.primary),
        const SizedBox(height: 8),
        Text(value, style: Theme.of(context).textTheme.titleMedium),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }

  Widget _buildTodayWorkout(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.fitness_center, size: 40),
        title: const Text('Today\'s Workout'),
        subtitle: const Text('Upper Body Strength'),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => context.go('/workouts'),
      ),
    );
  }

  Widget _buildNutritionSummary(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.restaurant, size: 40),
        title: const Text('Nutrition'),
        subtitle: const Text('1,850 / 2,200 kcal'),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => context.go('/nutrition'),
      ),
    );
  }

  Widget _buildHydrationCard(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.water_drop, size: 40),
        title: const Text('Hydration'),
        subtitle: const Text('2.5 / 3.0 L'),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => context.go('/hydration'),
      ),
    );
  }
}
EOFILE

# Create other main pages
for page in hydration nutrition workouts progress; do
  cat > lib/features/$page/presentation/${page}_page.dart << EOFILE
import 'package:flutter/material.dart';

class ${page^}Page extends StatelessWidget {
  const ${page^}Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${page^}')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.fitness_center, size: 80),
            const SizedBox(height: 24),
            Text('${page^} Feature', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 16),
            const Text('This feature is coming soon!'),
          ],
        ),
      ),
    );
  }
}
EOFILE
done

# Create onboarding and settings pages
cat > lib/features/onboarding/presentation/onboarding_flow.dart << 'EOFILE'
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingFlow extends StatelessWidget {
  const OnboardingFlow({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Complete Your Profile')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person, size: 80),
            const SizedBox(height: 24),
            const Text('Set up your fitness profile'),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => context.go('/dashboard'),
              child: const Text('Complete Profile'),
            ),
          ],
        ),
      ),
    );
  }
}
EOFILE

cat > lib/features/settings/presentation/settings_page.dart << 'EOFILE'
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profile'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text('Notifications'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.security),
            title: const Text('Privacy'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Sign Out'),
            onTap: () => context.go('/login'),
          ),
        ],
      ),
    );
  }
}
EOFILE

echo "Stub files created successfully!"
