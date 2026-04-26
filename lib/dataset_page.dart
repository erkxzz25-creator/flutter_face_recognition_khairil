import 'package:flutter/material.dart';
import 'camera_page.dart';

class DatasetPage extends StatefulWidget {
  const DatasetPage({super.key});

  @override
  State<DatasetPage> createState() => _DatasetPageState();
}

class _DatasetPageState extends State<DatasetPage> {
  List<Map<String, dynamic>> dataset = [];

  void addFace(String name, dynamic faceData) {
    setState(() {
      dataset.add({"name": name, "face": faceData});
    });
  }

  void openCamera() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CameraPage()),
    );

    if (result != null) {
      showDialog(
        context: context,
        builder: (context) {
          TextEditingController controller = TextEditingController();

          return AlertDialog(
            title: const Text("Masukkan Nama"),
            content: TextField(controller: controller),
            actions: [
              TextButton(
                onPressed: () {
                  addFace(controller.text, result);
                  Navigator.pop(context);
                },
                child: const Text("Simpan"),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dataset Wajah")),
      floatingActionButton: FloatingActionButton(
        onPressed: openCamera,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: dataset.length,
        itemBuilder: (context, index) {
          return ListTile(title: Text(dataset[index]["name"]));
        },
      ),
    );
  }
}
