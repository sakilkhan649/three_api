import 'package:flutter/material.dart';
import 'package:three_api/Views/Post_ditails/postditail.dart';
import '../Appserveses/Apiservice.dart';
import '../Models/postModel.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("API1"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: FutureBuilder<List<Factorymodel>?>(
        future: ApiServices.fetcData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text("No data found"));
          }
          final dataList = snapshot.data!;
          return ListView.builder(
            itemCount: dataList.length,
            itemBuilder: (context, index) {
              final data = dataList[index];
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          Postditail(postId: data.id.toString()),
                    ),
                  );
                },
                child: Card(
                  child: ListTile(
                    leading: Image.network(
                      data.picture,
                      height: 50,
                      width: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(data.name),
                    subtitle: Text(data.location),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
