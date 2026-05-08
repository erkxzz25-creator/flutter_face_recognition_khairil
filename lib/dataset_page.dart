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
      appBar: AppBar(title: const Text("Dataset Wajah")),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: datasets.length,

              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.face),

                  title: Text(datasets[index]),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),

            child: ElevatedButton(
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

              child: const Text("Ambil Dataset"),
            ),
          ),
        ],
      ),
    );
  }
}
