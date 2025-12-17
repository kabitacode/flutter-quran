import 'package:get/get.dart';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:quranapp/app/data/models/surah.dart';

class HomeController extends GetxController {
  //TODO: Implement HomeController

  final count = 0.obs;



  Future<List<SurahData>> getAllSurah() async {
    Uri url = Uri.parse('https://equran.id/api/v2/surat');
    var res = await http.get(url);

    if (res.statusCode == 200) {
      Map<String, dynamic> datas = json.decode(res.body);
      SurahInfo surahInfos = SurahInfo.fromJson(datas);

      if (surahInfos.data != null) {
        return surahInfos.data;
      } else {
        print('gagal');
        return [];
      }
    } else {
      print('Request failed with status: ${res.statusCode}');
      throw Exception('Failed to load Surah data');
    }
  }

  void increment() => count.value++;
}
