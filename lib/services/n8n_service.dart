import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:http/http.dart' as http;

class N8nService {
  static uploadFile({required File selectedFile}) async {
    log("Run n8n");
    final String webhookUrl =
        "https://huyvu.duckdns.org/webhook/upload_image_flutter";
    // "https://huyvu.duckdns.org/webhook-test/upload_image_flutter";
    final uri = Uri.parse(webhookUrl);
    final request = http.MultipartRequest('POST', uri);

    final now = DateTime.now();
    final randomFileName = "file_${now.millisecondsSinceEpoch}";

    request.files.add(
      await http.MultipartFile.fromPath(
        'file',
        selectedFile.path,
        filename: randomFileName,
      ),
    );

    request.fields['filename'] = randomFileName;
    final response = await request.send();

    final responseBody = await response.stream.bytesToString();
    final data = jsonDecode(responseBody);
    final link = data['link'];
    return link;
  }
}
