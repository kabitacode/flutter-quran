import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:quranapp/app/data/models/detail_surah.dart' as detail;
import 'package:quranapp/app/data/models/surah.dart';
import 'package:quranapp/app/utils/theme.dart';

import '../controllers/detail_surah_controller.dart';

class DetailSurahView extends GetView<DetailSurahController> {
  const DetailSurahView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final SurahData surah = Get.arguments;
    String surahDesc = surah.deskripsi;

    return Scaffold(
        appBar: AppBar(
          title: Text(
            "${surah.namaLatin}",
            style: const TextStyle(fontSize: 14),
          ),
          centerTitle: true,
        ),
        body: ListView(
          children: [
            Container(
              margin: const EdgeInsets.all(10),
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height * 0.15,
                child: Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0)),
                    color: bgColor,
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.only(top: 20, bottom: 2),
                          child: Text(
                            '${surah.namaLatin}',
                            style: const TextStyle(
                                fontSize: 15, color: Colors.white),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Text(
                            '( ${surah.arti} )',
                            style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Colors.white),
                          ),
                        ),
                        Container(
                          child: Text(
                            '${surah.jumlahAyat} Ayat | ${surah.tempatTurun}',
                            style: const TextStyle(
                                fontSize: 13, color: Colors.white),
                          ),
                        ),
                      ],
                    )),
              ),
            ),
            FutureBuilder(
                future: controller.getDetailSurah(surah.nomor.toString()),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  print(snapshot.data?.data.ayat.length);

                  if (!snapshot.hasData) {
                    return const Center(
                      child: Text('Data Empty'),
                    );
                  }

                  return ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: snapshot.data?.data.ayat.length ?? 0,
                      itemBuilder: (context, index) {
                        if (snapshot.data?.data.ayat?.length == 0) {
                          return SizedBox();
                        }
                        final lastIndex =
                            index == snapshot.data!.data.ayat.length - 1;

                        detail.Ayat? ayat = snapshot.data?.data.ayat?[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 20, left: 20),
                          padding: const EdgeInsets.only(left: 5, right: 20),
                          decoration: !lastIndex
                              ? BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(color: bgColor)))
                              : null,
                          child: Column(
                            children: [
                              Container(
                                margin: EdgeInsets.only(bottom: 10),
                                child: Row(
                                  children: [
                                    Expanded(
                                        flex: 1,
                                        child: CircleAvatar(
                                          backgroundColor: bgColor,
                                          child: Text(
                                            '${ayat?.nomorAyat}',
                                            style: const TextStyle(
                                                fontSize: 14,
                                                color: Colors.white),
                                          ),
                                        )),
                                    const Expanded(flex: 2, child: SizedBox()),
                                    Expanded(
                                        flex: 9,
                                        child: Column(
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.only(
                                                  top: 5, bottom: 10),
                                              alignment: Alignment.topRight,
                                              child: Text(
                                                '${ayat?.teksArab}',
                                                style: const TextStyle(
                                                    fontSize: 14,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    height: 2,
                                                    color: Colors.black87),
                                                textAlign: TextAlign.end,
                                              ),
                                            ),
                                            Container(
                                              alignment: Alignment.topRight,
                                              child: Text(
                                                '${ayat?.teksIndonesia}',
                                                style: const TextStyle(
                                                    fontSize: 10,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    height: 1.5,
                                                    color: Colors.black87),
                                                textAlign: TextAlign.end,
                                              ),
                                            ),
                                          ],
                                        ))
                                  ],
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: <Widget>[
                                  Container(
                                    child: IconButton(
                                        icon: const Icon(Icons.play_arrow),
                                        onPressed: () {}),
                                  ),
                                  Container(
                                    child: IconButton(
                                        icon: const Icon(Icons.bookmark_add),
                                        onPressed: () {}),
                                  ),
                                ],
                              )
                            ],
                          ),
                        );
                      });
                })
          ],
        ));
  }
}
