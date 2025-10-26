import 'package:flutter/material.dart';
import 'package:three_api/Appserveses/Apiservice.dart';

class Postditail extends StatelessWidget {
  final String postId;
  const Postditail({super.key, required this.postId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
        title: Text(postId),
        centerTitle: true,
      ),
      body: FutureBuilder(
          future: ApiServices.getSinglepost(postId),
          builder: (context,snapshot){
            if(snapshot.connectionState == ConnectionState.waiting){
              return Center(
                child: CircularProgressIndicator(),
              );
            }else{
              final post=snapshot.data!;
              return Column(
                children: [
                  Container(
                    height: 80,
                      width: 80,
                      child: Image.network(post.picture)),
                  Text(post.title,style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),),
                  Text(post.description,style: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                  ),),
                  ListTile(
                    title: Text(post.reviews.reviewerName),
                    subtitle: Text(post.reviews.reviewerEmail),
                  )
                ],
              );
            }
          }
      ),

    );
  }
}
