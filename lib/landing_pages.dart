import 'package:flutter/material.dart';
import 'prediction_form.dart';

class LandingPages extends StatefulWidget {
  @override
  _LandingPagesState createState() => _LandingPagesState();
}

class _LandingPagesState extends State<LandingPages> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final List<Map<String, String>> _pages = [
    {
      "title": "Welcome to Cancer-AI",
      "desc": "An advanced diagnostic tool leveraging Machine Learning to assist in early breast cancer detection.",
      "icon": "🔬"
    },
    {
      "title": "Data-Driven Precision",
      "desc": "Our Random Forest model analyzes 30 specific cell nuclei features with over 97% accuracy.",
      "icon": "📊"
    },
    {
      "title": "Clinical Integration",
      "desc": "Input clinical parameters directly and receive an intelligent diagnostic report in seconds.",
      "icon": "🛡️"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            onPageChanged: (index) => setState(() => _currentIndex = index),
            itemCount: _pages.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(40.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(_pages[index]['icon']!, style: const TextStyle(fontSize: 80)),
                    const SizedBox(height: 40),
                    Text(
                      _pages[index]['title']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      _pages[index]['desc']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              );
            },
          ),
          // Bottom Navigation / Dot Indicator
          Positioned(
            bottom: 50,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () => _controller.jumpToPage(2),
                  child: const Text("SKIP"),
                ),
                Row(
                  children: List.generate(3, (index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: _currentIndex == index ? 24 : 8,
                    decoration: BoxDecoration(
                      color: Colors.teal,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  )),
                ),
                IconButton(
                  onPressed: () {
                    if (_currentIndex < 2) {
                      _controller.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeIn,
                      );
                    } else {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => PredictionForm()),
                      );
                    }
                  },
                  icon: Icon(_currentIndex == 2 ? Icons.check_circle : Icons.arrow_forward),
                  color: Colors.teal,
                  iconSize: 40,
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}