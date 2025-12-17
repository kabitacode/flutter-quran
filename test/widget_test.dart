import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:quranapp/app/data/models/surah.dart';

void main() async {
  Uri url = Uri.parse('https://equran.id/api/v2/surat');
  var res = await http.get(url);

  if (res.statusCode == 200) {
    Map<String, dynamic> datas = json.decode(res.body);
    SurahInfo surahInfos = SurahInfo.fromJson(datas);

    // Contoh mencetak nama surah pertama jika data tersedia
    print("Nama Surah Pertama: ${surahInfos.data[0].nama}");
    } else {
    print('gagal');
  }
}
