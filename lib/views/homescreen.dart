import 'package:flutter/material.dart';
import 'package:restapi/models/CommentsModel.dart';
import 'package:restapi/services/remoteservices.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  List<CommentsModel>? comments;
  var isLoaded = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getData();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Posts'),
      ),
      body: isLoaded
          ? ListView.builder(
        itemCount: comments?.length ?? 0,
        itemBuilder: (context, index) {
          final comment = comments![index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name
                  Text(
                    comment.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Email
                  Text(
                    comment.email,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.blueGrey,
                    ),
                  ),
                  const Divider(height: 16),
                  // Body of the comment
                  Text(
                    comment.body,
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          );
        },
      )
          : const Center(
        child: CircularProgressIndicator(),
      ),

    );
  }

  void getData() async{
    comments = await RemoteService().getComments();
    if(comments!= null){
      setState(() {
        isLoaded= true;
      });
    }

  }
}
