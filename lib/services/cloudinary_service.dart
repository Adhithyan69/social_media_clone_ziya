import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;
import 'package:sm_clone_ziya/constants/text_constants.dart';

class CloudinaryService {
  Future<String?> uploadImage(File file) async {
    final url = Uri.parse(
      "https://api.cloudinary.com/v1_1/${TextConstants.cloudName}/image/upload",
    );

    final timestamp = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    final signatureRaw =
        "timestamp=$timestamp${TextConstants.cloudinaryApiSecret}";
    final digest = sha1.convert(utf8.encode(signatureRaw)).toString();

    final request = http.MultipartRequest("POST", url);

    request.fields['api_key'] = TextConstants.cloudinaryApiKey;
    request.fields['timestamp'] = timestamp.toString();
    request.fields['signature'] = digest;

    final filePart = await http.MultipartFile.fromPath("file", file.path);
    request.files.add(filePart);

    final response = await request.send();

    if (response.statusCode == 200 || response.statusCode == 201) {
      final res = await http.Response.fromStream(response);
      final data = jsonDecode(res.body);
      return data['secure_url'];
    } else {
      print("Cloudinary upload failed: ${response.statusCode}");
      return null;
    }
  }
}
