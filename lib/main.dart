import 'package:flutter/material.dart';

void main() {
  runApp(const MindArtApp());
}

class MindArtApp extends StatelessWidget {
  const MindArtApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MindArtHome(),
    );
  }
}

class MindArtHome extends StatelessWidget {
  const MindArtHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      body: Center(
        child: Container(
          width: 380,   
          height: 800, 
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(45),
            color: Colors.black,
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 25,
                spreadRadius: 6,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(45),
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF6A11CB),
                    Color(0xFF2575FC),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircleAvatar(
                      radius: 60, 
                      backgroundImage:
                          NetworkImage("assets/images/fotoo.jpeg"),
                    ),
                    const SizedBox(height: 25),

                    const Text(
                      "Wahyu Nur Cahyaningsih",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22, //
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      "Sistem Informasi",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 17,
                      ),
                    ),

                    const SizedBox(height: 35),

                    buildInfoCard(Icons.badge, "NIM", "5230311051"),
                    buildInfoCard(Icons.school, "Universitas",
                        "Universitas Teknologi Yogyakarta"),
                    buildInfoCard(Icons.code, "Prodi", "Sistem Informasi"),
                    buildInfoCard(Icons.email, "Email", "wahyunur8868@email.com"),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Widget buildInfoCard(
      IconData icon, String title, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              "$title : $value",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }
}