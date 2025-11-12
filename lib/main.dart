import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Initialize Firebase for web/mobile
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: PodcastFirestoreApp(),
  ));
}

class PodcastFirestoreApp extends StatefulWidget {
  @override
  State<PodcastFirestoreApp> createState() => _PodcastFirestoreAppState();
}

class _PodcastFirestoreAppState extends State<PodcastFirestoreApp> {
  final songController = TextEditingController();
  final authorController = TextEditingController();
  final yearController = TextEditingController();

  // Firestore reference
  final CollectionReference podcasts =
      FirebaseFirestore.instance.collection("podcast_ex7");

  void addPodcast() async {
    if (songController.text.isEmpty ||
        authorController.text.isEmpty ||
        yearController.text.isEmpty) return;

    await podcasts.add({
      "song": songController.text,
      "author": authorController.text,
      "year": yearController.text,
    });

    songController.clear();
    authorController.clear();
    yearController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Podcast Player App - Firestore"),
        backgroundColor: Colors.deepPurple,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            /// FORM FIELDS
            TextField(
              controller: songController,
              decoration: InputDecoration(labelText: "Song"),
            ),
            TextField(
              controller: authorController,
              decoration: InputDecoration(labelText: "Author"),
            ),
            TextField(
              controller: yearController,
              decoration: InputDecoration(labelText: "Year"),
              keyboardType: TextInputType.number,
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: addPodcast,
              child: Text("Add Podcast"),
            ),

            SizedBox(height: 20),

            /// ✅ STREAMBUILDER FOR REAL-TIME FETCH
            Expanded(
              child: StreamBuilder(
                stream: podcasts.orderBy("song").snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Text("Error: ${snapshot.error}");
                  }
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }

                  final data = snapshot.data!.docs;

                  return ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      var doc = data[index];

                      return Card(
                        child: ListTile(
                          leading: Icon(Icons.podcasts, color: Colors.deepPurple),
                          title: Text(doc["song"]),
                          subtitle: Text(
                            "Author: ${doc['author']}\nYear: ${doc['year']}",
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
