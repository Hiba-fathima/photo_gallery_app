import 'package:flutter/material.dart';
import 'models/photo_model.dart';
import 'services/api_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  late Future<List<PhotoModel>> photos;

  @override
  void initState() {
    super.initState();

    photos = ApiService.fetchPhotos();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Photo Gallery"),
      ),

      body: FutureBuilder<List<PhotoModel>>(

        future: photos,

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {

            return const Center(
              child: Text("Error"),
            );
          }

          final data = snapshot.data!;

          return GridView.builder(

            padding: const EdgeInsets.all(10),

            itemCount: data.length,

            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(

              crossAxisCount: 2,

              crossAxisSpacing: 10,

              mainAxisSpacing: 10,

            ),

            itemBuilder: (context, index) {

              final photo = data[index];

              return Card(

                child: Column(

                  children: [

                    Expanded(

                      child: Image.network(
                        photo.imageUrl,
                        fit: BoxFit.cover,
                      ),
                    ),

                    Padding(

                      padding: const EdgeInsets.all(8.0),

                      child: Text(photo.author),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}