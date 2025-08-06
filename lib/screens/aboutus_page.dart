import 'package:flutter/material.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.red.shade900,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "About Us",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 20),

          // App logo
          Center(
            child: Image.asset(
              'assets/logo/logo_trans.png', // Replace with your asset path
              height: 100,
            ),
          ),

          const SizedBox(height: 20),

          const Center(
            child: Text(
              "KCCS Learning App",
              style: TextStyle(
                color: Colors.amber,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            "Welcome to KCCS Learning – your one-stop platform to prepare for Japan's work and living culture. Our mission is to empower learners with the knowledge and skills needed to thrive in Japan, both professionally and personally.",
            style: TextStyle(color: Colors.white70, fontSize: 16),
            textAlign: TextAlign.justify,
          ),

          const SizedBox(height: 24),

          const Text(
            "📚 What We Offer",
            style: TextStyle(color: Colors.amber, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            "• Japanese language basics\n"
                "• Visa and immigration guidelines\n"
                "• Workplace ethics and safety\n"
                "• Cultural etiquette\n"
                "• Job interview preparation\n"
                "• Free and premium video tutorials",
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),

          const SizedBox(height: 24),

          const Text(
            "🌍 Our Vision",
            style: TextStyle(color: Colors.amber, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            "To bridge the gap between ambition and opportunity by making quality Japanese-prep content accessible and engaging for all aspiring learners.",
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),

          const SizedBox(height: 24),

          const Text(
            "🤝 Contact Us",
            style: TextStyle(color: Colors.amber, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            "📧 Email: support@kccslearning.com\n"
                "🌐 Website: www.kccslearning.com\n"
                "📍 Location: Bhubaneswar, Odisha, India",
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),

          const SizedBox(height: 40),

          const Center(
            child: Text(
              "© 2025 KCCS Learning. All rights reserved.",
              style: TextStyle(color: Colors.white38, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
