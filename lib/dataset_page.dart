import 'package:flutter/material.dart';
import 'camera_page.dart';

class DatasetPage extends StatefulWidget {
  const DatasetPage({super.key});

  @override
  State<DatasetPage> createState() => _DatasetPageState();
}

class _DatasetPageState extends State<DatasetPage> {
  List<String> datasets = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,

            end: Alignment.bottomCenter,

            colors: [Color(0xFF0288D1), Color(0xFF81D4FA)],
          ),
        ),

        child: SafeArea(
          child: Column(
            children: [
              // 🔥 APPBAR MODERN
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },

                          child: Container(
                            padding: const EdgeInsets.all(10),

                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.25),

                              borderRadius: BorderRadius.circular(15),
                            ),

                            child: const Icon(
                              Icons.arrow_back,

                              color: Colors.white,

                              size: 28,
                            ),
                          ),
                        ),

                        const SizedBox(width: 15),

                        const Text(
                          "Dataset Wajah",

                          style: TextStyle(
                            fontSize: 30,

                            fontWeight: FontWeight.bold,

                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),

                    Container(
                      padding: const EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.25),

                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: const Icon(
                        Icons.dataset,

                        color: Colors.white,

                        size: 28,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🔥 HEADER CARD
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),

                padding: const EdgeInsets.all(25),

                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),

                  borderRadius: BorderRadius.circular(30),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),

                      blurRadius: 15,
                    ),
                  ],
                ),

                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(18),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.face_retouching_natural,

                        size: 45,

                        color: Color(0xFF0288D1),
                      ),
                    ),

                    const SizedBox(width: 20),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          const Text(
                            "AI Dataset Manager",

                            style: TextStyle(
                              fontSize: 24,

                              fontWeight: FontWeight.bold,

                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            "${datasets.length} wajah tersimpan",

                            style: const TextStyle(
                              fontSize: 16,

                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // 🔥 TITLE LIST
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),

                child: Row(
                  children: const [
                    Icon(Icons.storage, color: Colors.white, size: 28),

                    SizedBox(width: 10),

                    Text(
                      "Saved Dataset",

                      style: TextStyle(
                        fontSize: 22,

                        fontWeight: FontWeight.bold,

                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🔥 LIST DATASET
              Expanded(
                child: datasets.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: const [
                            Icon(
                              Icons.face_unlock_outlined,

                              size: 100,

                              color: Colors.white70,
                            ),

                            SizedBox(height: 20),

                            Text(
                              "Belum ada dataset",

                              style: TextStyle(
                                fontSize: 22,

                                fontWeight: FontWeight.bold,

                                color: Colors.white,
                              ),
                            ),

                            SizedBox(height: 10),

                            Text(
                              "Tambahkan wajah baru",

                              style: TextStyle(
                                fontSize: 16,

                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 20),

                        itemCount: datasets.length,

                        itemBuilder: (context, index) {
                          return Container(
                            margin: const EdgeInsets.only(bottom: 15),

                            padding: const EdgeInsets.all(18),

                            decoration: BoxDecoration(
                              color: Colors.white,

                              borderRadius: BorderRadius.circular(25),

                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),

                                  blurRadius: 10,
                                ),
                              ],
                            ),

                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),

                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF03A9F4),

                                        Color(0xFF81D4FA),
                                      ],
                                    ),

                                    shape: BoxShape.circle,
                                  ),

                                  child: const Icon(
                                    Icons.face,

                                    color: Colors.white,

                                    size: 30,
                                  ),
                                ),

                                const SizedBox(width: 18),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,

                                    children: [
                                      Text(
                                        datasets[index],

                                        style: const TextStyle(
                                          fontSize: 20,

                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      const SizedBox(height: 5),

                                      const Text(
                                        "Face dataset saved",

                                        style: TextStyle(color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                ),

                                const Icon(
                                  Icons.verified,

                                  color: Colors.green,

                                  size: 30,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),

              const SizedBox(height: 90),
            ],
          ),
        ),
      ),

      // 🔥 FLOATING BUTTON MODERN
      floatingActionButton: FloatingActionButton.extended(
        elevation: 15,

        backgroundColor: Colors.black,

        foregroundColor: Colors.white,

        onPressed: () async {
          final result = await Navigator.push(
            context,

            MaterialPageRoute(builder: (_) => const CameraPage()),
          );

          if (result != null) {
            setState(() {
              datasets.add(result);
            });
          }
        },

        icon: const Icon(Icons.camera_alt, size: 28),

        label: const Text(
          "Scan Dataset",

          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
