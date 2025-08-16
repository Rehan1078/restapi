import 'package:restapi/models/CommentsModel.dart';
import 'package:http/http.dart' as hp;
class RemoteService{
  Future<List<CommentsModel>?> getComments() async{
    var url = "https://jsonplaceholder.typicode.com/comments";
    var client = hp.Client();
    var uri = Uri.parse(url);
    var response = await client.get(uri);

    // try {
      if (response.statusCode == 200) {
        var json = response.body;
        return commentsModelFromJson(json);
      }
    // } finally{
    //   client.close();
    // }

  }
}