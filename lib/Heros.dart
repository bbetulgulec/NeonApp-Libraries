import 'package:flutter/material.dart';

class Heros extends StatefulWidget {
  const Heros({super.key});

  @override
  State<Heros> createState() => _HerosState();
}

class _HerosState extends State<Heros> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text(
            "Labirente hoş geldiniz",
            style: TextStyle(fontStyle: FontStyle.italic),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Başarılı olursanız, gerçek dünyaya hazırsınız! Butona basarak ilerleyin.",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),

            MaterialButton(
              onPressed: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    transitionDuration: const Duration(seconds: 2),
                    pageBuilder: (_, __, ___) => const MainScreen(),
                  ),
                );
              },
              child: Center(
                child: Hero(
                  tag: "ilerle",
                  createRectTween: (begin, end) {
                    return MaterialRectCenterArcTween(begin: begin, end: end);
                  },
                  child: Image.asset(
                    "assets/images/next_button.png",
                    width: 100,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  void goUp() {
    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 1000),
        pageBuilder: (_, __, ___) => const UpScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return SlideTransition(
            position: Tween(begin: const Offset(0, 1), end: Offset.zero)
                .animate(
                  CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeInOutCubic,
                  ),
                ),
            child: child,
          );
        },
      ),
    );
  }

  void goRight() {
    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 1000),
        pageBuilder: (_, __, ___) => const RightScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return ScaleTransition(
            scale: Tween(begin: 0.6, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
            ),
            child: SlideTransition(
              position: Tween(begin: const Offset(1, 0), end: Offset.zero)
                  .animate(
                    CurvedAnimation(parent: animation, curve: Curves.easeInOut),
                  ),
              child: child,
            ),
          );
        },
      ),
    );
  }

  void goLeft() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const LeftScreen()));
  }

  void goDown() {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black54,
        transitionDuration: const Duration(milliseconds: 900),
        pageBuilder: (_, __, ___) => const DownScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return SlideTransition(
            position: Tween(begin: const Offset(0, -1), end: Offset.zero)
                .animate(
                  CurvedAnimation(parent: animation, curve: Curves.easeInOut),
                ),
            child: FadeTransition(opacity: animation, child: child),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Hero(
            tag: "ilerle",
            flightShuttleBuilder:
                (
                  flightContext,
                  animation,
                  flightDirection,
                  fromHeroContext,
                  toHeroContext,
                ) {
                  final Widget toHero = toHeroContext.widget;
                  return ScaleTransition(
                    scale: CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeInOutCubic,
                    ),
                    child: toHero,
                  );
                },
            child: Image.asset("assets/images/next_button.png", width: 150),
          ),
          const SizedBox(height: 40),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Sol
              GestureDetector(
                onTap: goLeft,
                child: Hero(
                  tag: "leftArrow",
                  child: const Icon(
                    Icons.arrow_left,
                    size: 50,
                    color: Colors.green,
                  ),
                ),
              ),
              Column(
                children: [
                  GestureDetector(
                    onTap: goUp,
                    child: Hero(
                      tag: "upArrow",
                      child: const Icon(
                        Icons.arrow_drop_up,
                        size: 50,
                        color: Colors.orange,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: goDown,
                    child: Hero(
                      tag: "downArrow",
                      child: const Icon(
                        Icons.arrow_drop_down,
                        size: 50,
                        color: Colors.pink,
                      ),
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: goRight,
                child: Hero(
                  tag: "rightArrow",
                  child: const Icon(
                    Icons.arrow_right,
                    size: 50,
                    color: Colors.blue,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class UpScreen extends StatelessWidget {
  const UpScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.orangeAccent,
    body: Center(
      child: Hero(
        tag: "upArrow",
        child: const Icon(Icons.arrow_drop_up, size: 150, color: Colors.orange),
      ),
    ),
  );
}

class RightScreen extends StatelessWidget {
  const RightScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.lightBlueAccent,
    body: Center(
      child: Hero(
        tag: "rightArrow",
        child: const Icon(Icons.arrow_right, size: 150, color: Colors.blue),
      ),
    ),
  );
}

class LeftScreen extends StatelessWidget {
  const LeftScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.greenAccent,
    body: Center(
      child: Hero(
        tag: "leftArrow",
        child: const Icon(Icons.arrow_left, size: 150, color: Colors.green),
      ),
    ),
  );
}

class DownScreen extends StatelessWidget {
  const DownScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.pinkAccent,
    body: Center(
      child: Hero(
        tag: "downArrow",
        child: const Icon(Icons.arrow_drop_down, size: 150, color: Colors.pink),
      ),
    ),
  );
}
