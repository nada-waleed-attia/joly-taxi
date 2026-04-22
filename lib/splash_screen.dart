import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'choose_role_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  int _page = 0;

  // animation ظهور النص
  late AnimationController _textController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideInAnim;

  // animation السحب لفوق اليسار
  late AnimationController _exitController;
  late Animation<Offset> _exitAnim;
  late Animation<double> _exitFadeAnim;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeIn),
    );
    _slideInAnim =
        Tween<Offset>(begin: const Offset(0.4, 0), end: Offset.zero).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeOutCubic),
    );

    _exitController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _exitAnim =
        Tween<Offset>(begin: Offset.zero, end: const Offset(-0.4, -1.0))
            .animate(
      CurvedAnimation(parent: _exitController, curve: Curves.easeInCubic),
    );
    _exitFadeAnim = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _exitController, curve: Curves.easeIn),
    );

    _startSequence();
  }

  Future<void> _startSequence() async {
    // صفحة أولى - ثانيتين
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _page = 1);
    _textController.forward();

    // صفحة تانية - ثانيتين
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    // animation السحب لفوق اليسار
    _exitController.forward();
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const ChooseRoleScreen(),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    _exitController.dispose();
    super.dispose();
  }

  static const _gradient = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFFDCF3E6), Color(0xFFEFF4CD)],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 500),
      child: _page == 0 ? _buildPage1() : _buildPage2(),
    );
  }

  Widget _buildPage1() {
    return Scaffold(
      key: const ValueKey('page1'),
      body: Container(
        decoration: _gradient,
        child: Center(
          child: Image.asset(
            'assets/images/joly.png',
            width: 200,
            height: 200,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Icon(
                Icons.local_taxi, size: 120, color: Color(0xFF1E8BC3)),
          ),
        ),
      ),
    );
  }

  Widget _buildPage2() {
    return Scaffold(
      key: const ValueKey('page2'),
      body: Container(
        decoration: _gradient,
        child: Center(
          child: AnimatedBuilder(
            animation: _exitController,
            builder: (context, child) {
              return SlideTransition(
                position: _exitAnim,
                child: FadeTransition(
                  opacity: _exitFadeAnim,
                  child: child,
                ),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // صورة التاكسي
                Image.asset(
                  'assets/images/joly.png',
                  width: 160,
                  height: 160,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const Icon(
                      Icons.local_taxi, size: 100, color: Color(0xFF1E8BC3)),
                ),
                const SizedBox(width: 12),

                // النص مع animation ظهور
                FadeTransition(
                  opacity: _fadeAnim,
                  child: SlideTransition(
                    position: _slideInAnim,
                    child: const Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'جولي',
                          style: TextStyle(
                            fontSize: 42,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFFF2B90F),
                            height: 1.1,
                          ),
                        ),
                        Text(
                          'تاكسي',
                          style: TextStyle(
                            fontSize: 42,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF45B4FF),
                            height: 1.1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
