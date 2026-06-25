import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

import 'package:supabase_flutter/supabase_flutter.dart' hide AuthException;

import 'core/navigation/app_routes.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/sign_up_screen.dart';
import 'services/auth_service.dart';
import 'widgets/custom_app_bar.dart';

class PhishingGuardApp extends StatelessWidget {
  const PhishingGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: _onGenerateRoute,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color.fromARGB(255, 13, 20, 42),
        primaryColor: Colors.blueAccent,
        cardColor: const Color(0xFF112139),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0F233B),
          elevation: 0,
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFF15253F),
          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  static Route<dynamic> _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return _materialPage(const SplashScreen(), settings);
      case AppRoutes.onboarding:
        return _materialPage(const OnboardingScreen(), settings);
      case AppRoutes.login:
        return _materialPage(const LoginScreen(), settings);
      case AppRoutes.signUp:
        return _materialPage(const SignUpScreen(), settings);
      case AppRoutes.forgotPassword:
        return _materialPage(const ForgotPasswordScreen(), settings);
      case AppRoutes.otp:
        return _materialPage(const OTPScreen(), settings);
      case AppRoutes.resetPassword:
        return _materialPage(const ResetPasswordScreen(), settings);
      case AppRoutes.main:
        return _materialPage(const MainNavigation(), settings);
      default:
        return _materialPage(const SplashScreen(), settings);
    }
  }

  static MaterialPageRoute<dynamic> _materialPage(
    Widget child,
    RouteSettings settings,
  ) {
    return MaterialPageRoute<dynamic>(
      settings: settings,
      builder: (_) => child,
    );
  }
}

// 1. Logo Screen
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(
      const Duration(seconds: 3),
      () {
        if (!mounted) return;
        final hasSession =
            Supabase.instance.client.auth.currentSession != null;
        Navigator.pushReplacementNamed(
          context,
          hasSession ? AppRoutes.main : AppRoutes.onboarding,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          'lib/assets/images/welcome_logo.jpeg',
          width: 150,
        ),
      ),
    );
  }
}

// 2. Onboarding Screens
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  OnboardingScreenState createState() => OnboardingScreenState();
}

class OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _pages = [
    {
      'image': 'lib/assets/images/welcome_phishing.jpeg',
      'title': 'Protect Yourself from Phishing',
      'subtitle': 'See fake websites and unsafe links before they hurt you.',
    },
    {
      'image': 'lib/assets/images/welcome_ai.jpeg',
      'title': 'Smart Protection',
      'subtitle': 'Use intelligent checks to keep your accounts secure.',
    },
    {
      'image': 'lib/assets/images/onboarding_scan.jpeg',
      'title': 'Scan Links Instantly',
      'subtitle':
          'Paste suspicious URLs and get a fast safe or dangerous verdict.',
    },
  ];

  void _onNext() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) =>
                    setState(() => _currentPage = index),
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24.0, vertical: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 2,
                          child: Image.asset(
                            page['image']!,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          page['title']!,
                          style: const TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          page['subtitle']!,
                          style: const TextStyle(
                              fontSize: 16, color: Colors.white70),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 4.0, vertical: 16.0),
                  width: _currentPage == index ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? Colors.white
                        : Colors.white24,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 24.0, vertical: 16.0),
              child: Row(
                children: [
                  if (_currentPage < _pages.length - 1)
                    TextButton(
                      onPressed: () => Navigator.pushReplacementNamed(
                        context,
                        AppRoutes.login,
                      ),
                      child: const Text(
                        'Skip',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: _onNext,
                    child: Text(
                      _currentPage == _pages.length - 1
                          ? 'Get Started'
                          : 'Next',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 3. Forgot Password Flow
class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Forgot Password',
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: Image.asset('lib/assets/images/update_password.jpeg', height: 220, fit: BoxFit.cover),
            ),
            const SizedBox(height: 24),
            const Text('Reset your password securely.', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text('Enter your account email and we will send you a verification code to continue.', style: TextStyle(fontSize: 16, color: Colors.white70)),
            const SizedBox(height: 24),
            Card(
              color: const Color(0xFF122039),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: const TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'Email Address',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () =>
                  AppNavigation.pushNamed(context, AppRoutes.otp),
              child: const Text('Send Verification Code'),
            ),
          ],
        ),
      ),
    );
  }
}

class OTPScreen extends StatelessWidget {
  const OTPScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Verify Code',
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset('lib/assets/images/otp_verify.jpeg', height: 220, fit: BoxFit.cover),
            ),
            const SizedBox(height: 24),
            const Text('Verification code', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text('Enter the 5-digit code we sent to your email to continue.', style: TextStyle(fontSize: 16, color: Colors.white70)),
            const SizedBox(height: 24),
            const TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Verification Code', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => AppNavigation.pushNamed(
                context,
                AppRoutes.resetPassword,
              ),
              child: const Text('Continue'),
            ),
          ],
        ),
      ),
    );
  }
}

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Reset Password',
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset('lib/assets/images/update_password.jpeg', height: 220, fit: BoxFit.cover),
            ),
            const SizedBox(height: 24),
            const Text('Set a new secure password.', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text('Choose a strong password and confirm it to finish resetting your account.', style: TextStyle(fontSize: 16, color: Colors.white70)),
            const SizedBox(height: 24),
            const TextField(obscureText: true, decoration: InputDecoration(labelText: 'New Password', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            const TextField(obscureText: true, decoration: InputDecoration(labelText: 'Confirm Password', border: OutlineInputBorder())),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil(
                AppRoutes.login,
                (route) => false,
              ),
              child: const Text('Save New Password'),
            ),
          ],
        ),
      ),
    );
  }
}

// --- Main Navigation (Bottom Bar) ---
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  final List<Widget> _screens = const [
    HomeScreen(),
    URLScanScreen(showBackButton: true),
    ToolsScreen(showBackButton: true),
  ];

  void goToScanTab() {
    setState(() => _currentIndex = 1);
  }

  void goToHomeTab() {
    setState(() => _currentIndex = 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF0D1B2A),
        currentIndex: _currentIndex,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.white70,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.link), label: 'Scan'),
          BottomNavigationBarItem(icon: Icon(Icons.build), label: 'Tools'),
        ],
      ),
    );
  }
}

// 6. Home Screen
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _signOut(BuildContext context) async {
    final authService = AuthService();
    try {
      await authService.signOut();
      if (!context.mounted) return;
      AppNavigation.pushNamedAndRemoveUntil(context, AppRoutes.login);
    } on AuthException catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Dashboard',
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Sign out',
            onPressed: () => _signOut(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24.0),
                child: Image.asset('lib/assets/images/home_dashboard.jpeg', fit: BoxFit.cover, height: 320),
              ),
              const SizedBox(height: 24),
              Card(
                color: const Color(0xFF15253F),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text('Scan Now', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      const Text('Check any suspicious link and get an instant verdict.'),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          final mainState = context
                              .findAncestorStateOfType<_MainNavigationState>();
                          mainState?.goToScanTab();
                        },
                        child: const Text('Scan Link Now'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  _StatCard(title: 'Scanned', value: '24'),
                  _StatCard(title: 'Safe', value: '18'),
                  _StatCard(title: 'Danger', value: '6'),
                ],
              ),
              const SizedBox(height: 20),
              Card(
                color: const Color(0xFF15253F),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Quick Security Tip', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      SizedBox(height: 12),
                      Text('Always verify the sender address and avoid clicking links from unknown sources.'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  const _StatCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        color: const Color(0xFF0A1626),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 12.0),
          child: Column(
            children: [
              Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(title, style: const TextStyle(color: Colors.white70)),
            ],
          ),
        ),
      ),
    );
  }
}

// 7. URL Scan Screen
class URLScanScreen extends StatefulWidget {
  const URLScanScreen({super.key, this.showBackButton = true});

  final bool showBackButton;

  @override
  State<URLScanScreen> createState() => _URLScanScreenState();
}

class _URLScanScreenState extends State<URLScanScreen> {
  final TextEditingController _urlController = TextEditingController();
  String _result = '';
  Color _resultColor = Colors.white;

  void _scanUrl() {
    final url = _urlController.text.toLowerCase();
    final phishingWords = ['phish', 'login', 'verify', 'secure', 'bank', 'confirm', 'account'];

    final isDanger = phishingWords.any((word) => url.contains(word)) || url.contains('http://');
    setState(() {
      if (url.isEmpty) {
        _result = 'Enter a URL to scan.';
        _resultColor = Colors.white70;
      } else if (isDanger) {
        _result = 'Dangerous link detected ❌';
        _resultColor = Colors.redAccent;
      } else {
        _result = 'This link looks safe ✅';
        _resultColor = Colors.greenAccent;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'URL Scan',
        leading: widget.showBackButton
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  final mainState = context
                      .findAncestorStateOfType<_MainNavigationState>();
                  if (mainState != null) {
                    mainState.goToHomeTab();
                  } else {
                    Navigator.pop(context);
                  }
                },
              )
            : null,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset('lib/assets/images/url_scan_history.jpeg', height: 200, fit: BoxFit.cover),
            ),
            const SizedBox(height: 20),
            const Text('Paste a suspicious link below and tap Scan.', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            TextField(
              controller: _urlController,
              decoration: const InputDecoration(labelText: 'Enter URL', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _scanUrl, child: const Text('Scan Link')),
            const SizedBox(height: 24),
            if (_result.isNotEmpty)
              Text(_result, style: TextStyle(fontSize: 18, color: _resultColor)),
          ],
        ),
      ),
    );
  }
}

// 8. Tools Screen
class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key, this.showBackButton = true});

  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Tools',
        leading: showBackButton
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  final mainState = context
                      .findAncestorStateOfType<_MainNavigationState>();
                  if (mainState != null) {
                    mainState.goToHomeTab();
                  } else {
                    Navigator.pop(context);
                  }
                },
              )
            : null,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset('lib/assets/images/tools_menu.jpeg', height: 180, fit: BoxFit.cover),
            ),
            const SizedBox(height: 18),
            const Text('Your security toolkit', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _ToolCard(
              image: 'lib/assets/images/password_gen.jpeg',
              title: 'Password Generator',
              description: 'Create a strong password that is hard to guess.',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PasswordGeneratorScreen())),
            ),
            const SizedBox(height: 16),
            _ToolCard(
              image: 'lib/assets/images/password_strength.jpeg',
              title: 'Password Strength',
              description: 'Check if your password is strong enough.',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PasswordTestScreen())),
            ),
          ],
        ),
      ),
    );
  }
}

class _ToolCard extends StatelessWidget {
  final String image;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _ToolCard({required this.image, required this.title, required this.description, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Card(
        color: const Color(0xFF15253F),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(borderRadius: BorderRadius.circular(16), child: Image.asset(image, height: 180, fit: BoxFit.cover)),
              const SizedBox(height: 16),
              Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(description, style: const TextStyle(color: Colors.white70)),
            ],
          ),
        ),
      ),
    );
  }
}

// 10. Password Generator Screen
class PasswordGeneratorScreen extends StatefulWidget {
  const PasswordGeneratorScreen({super.key});

  @override
  State<PasswordGeneratorScreen> createState() => _PasswordGeneratorScreenState();
}

class _PasswordGeneratorScreenState extends State<PasswordGeneratorScreen> {
  String _password = '';

  void _generatePassword() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnpqrstuvwxyz23456789@#%&*?';
    final random = Random.secure();
    final generated = List.generate(16, (index) => chars[random.nextInt(chars.length)]).join();
    setState(() {
      _password = generated;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Password Generator',
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset('lib/assets/images/password_gen.jpeg', height: 220, fit: BoxFit.cover),
            ),
            const SizedBox(height: 24),
            const Text('Generate a strong password in seconds.', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text('Use this tool to create a secure password that is difficult to guess.'),
            const SizedBox(height: 24),
            if (_password.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF112139),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: SelectableText(_password, style: const TextStyle(fontSize: 18, letterSpacing: 1.2)),
              ),
            const SizedBox(height: 18),
            ElevatedButton(onPressed: _generatePassword, child: const Text('Generate Password')),
          ],
        ),
      ),
    );
  }
}

// 11. Password Strength Screen


class PasswordTestScreen extends StatefulWidget {
  const PasswordTestScreen({super.key});

  @override
  State<PasswordTestScreen> createState() => _PasswordTestScreenState();
}

class _PasswordTestScreenState extends State<PasswordTestScreen> {
  late TextEditingController _passwordController;
  String _strengthLevel = '';
  Color _strengthColor = Colors.white70;

  @override
  void initState() {
    super.initState();
    _passwordController = TextEditingController();
    _passwordController.addListener(_evaluatePasswordStrength);
  }

  @override
  void dispose() {
    _passwordController.removeListener(_evaluatePasswordStrength);
    _passwordController.dispose();
    super.dispose();
  }

  void _evaluatePasswordStrength() {
    final password = _passwordController.text;
    final strength = _getPasswordStrength(password);

    final strengthMap = {
      'Typing': Colors.blueGrey,
      'Weak': Colors.redAccent,
      'Medium': Colors.orangeAccent,
      'Strong': Colors.greenAccent,
    };

    setState(() {
      _strengthLevel = strength;
      _strengthColor = strengthMap[strength] ?? Colors.white70;
    });
  }

  String _getPasswordStrength(String password) {
    if (password.isEmpty) {
      return '';
    }

    // 🔥 الجديد: حالة الكتابة
    if (password.length < 4) {
      return 'Typing';
    }

    final hasLetters = RegExp(r'[a-zA-Z]').hasMatch(password);
    final hasNumbers = RegExp(r'[0-9]').hasMatch(password);
    final hasSpecialChars =
        RegExp(r'[!@#$%^&*()\-_=+\[\]{}:;,"<>?./\\|`~]').hasMatch(password);

    if (password.length >= 10 &&
        hasLetters &&
        hasNumbers &&
        hasSpecialChars) {
      return 'Strong';
    }

    if (password.length >= 6 && hasLetters && hasNumbers) {
      return 'Medium';
    }

    return 'Weak';
  }

  double _getStrengthValue() {
    switch (_strengthLevel) {
      case 'Typing':
        return 0.1;
      case 'Weak':
        return 0.3;
      case 'Medium':
        return 0.6;
      case 'Strong':
        return 1.0;
      default:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Password Strength',
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                'lib/assets/images/password_strength.jpeg',
                height: 240,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Check how strong your password is.',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Your password will be evaluated in real-time as you type.',
              style: TextStyle(fontSize: 14, color: Colors.white70),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Enter Password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // 🔥 Progress Bar
            if (_strengthLevel.isNotEmpty)
              Column(
                children: [
                  LinearProgressIndicator(
                    value: _getStrengthValue(),
                    color: _strengthColor,
                    backgroundColor: Colors.white12,
                    minHeight: 8,
                  ),
                  const SizedBox(height: 8),
                ],
              ),

            ElevatedButton(
              onPressed: () {
                _evaluatePasswordStrength();
                if (_strengthLevel.isNotEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content:
                          Text('Password Strength: $_strengthLevel'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                }
              },
              child: const Text('Check Strength'),
            ),
            const SizedBox(height: 20),

            if (_strengthLevel.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _strengthColor.withValues(alpha: 0.2),
                  border: Border.all(color: _strengthColor, width: 2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _strengthLevel == 'Strong'
                              ? Icons.check_circle
                              : Icons.info,
                          color: _strengthColor,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Password Strength: $_strengthLevel',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: _strengthColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildStrengthGuidance(),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStrengthGuidance() {
    final hints = <String>[];

    if (_passwordController.text.isEmpty) {
      return const SizedBox.shrink();
    }

    final password = _passwordController.text;

    // 🔥 إضافة hint أثناء الكتابة
    if (password.length < 4) {
      hints.add('• Keep typing...');
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: hints
            .map((hint) => Text(hint,
                style: TextStyle(color: _strengthColor, fontSize: 13)))
            .toList(),
      );
    }

    final hasLetters = RegExp(r'[a-zA-Z]').hasMatch(password);
    final hasNumbers = RegExp(r'[0-9]').hasMatch(password);
    final hasSpecialChars =
        RegExp(r'[!@#$%^&*()\-_=+\[\]{}:;,"<>?./\\|`~]').hasMatch(password);

    if (password.length < 10) {
      hints.add('• Use at least 10 characters');
    }
    if (!hasLetters) {
      hints.add('• Add uppercase and lowercase letters');
    }
    if (!hasNumbers) {
      hints.add('• Add numbers (0-9)');
    }
    if (!hasSpecialChars) {
      hints.add('• Add special characters (!@#\$%^&*)');
    }

    if (hints.isEmpty) {
      hints.add('✓ Great! Your password is strong');
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: hints
          .map((hint) =>
              Text(hint, style: TextStyle(color: _strengthColor, fontSize: 13)))
          .toList(),
    );
  }
}