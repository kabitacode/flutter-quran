import 'package:get/get.dart';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:quranapp/app/data/models/detail_surah.dart' as detail;

class DetailSurahController extends GetxController {
  Future<detail.DetailSurah> getDetailSurah(String id) async {
    Uri url = Uri.parse('https://equran.id/api/v2/surat/${id}');
    var res = await http.get(url);

    if (res.statusCode == 200) {
      Map<String, dynamic> datas = json.decode(res.body);
      return detail.DetailSurah.fromJson(datas);
    } else {
      print('Request failed with status: ${res.statusCode}');
      throw Exception('Failed to load Surah data');
    }
  }
}
