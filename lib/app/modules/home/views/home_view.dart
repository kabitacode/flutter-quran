import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:quranapp/app/data/models/surah.dart';
import 'package:quranapp/app/routes/app_pages.dart';
import 'package:quranapp/app/utils/theme.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        centerTitle: true,
        actions: [
          IconButton(
              onPressed: () => Get.toNamed(Routes.SEARCHS),
              icon: Icon(Icons.search))
        ],
      ),
      body: DefaultTabController(
        length: 3,
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  "Assalamu'alaikum",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient:
                        LinearGradient(colors: [bgColor_1, color_orange])),
                child: Material(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                  child: InkWell(
                    onTap: () => {},
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                        margin: EdgeInsets.only(top: 20),
                        child: Stack(
                          children: [
                            Positioned(
                                bottom: -13,
                                right: 10,
                                child: Opacity(
                                  opacity: 0.8,
                                  child: Container(
                                    width: 120,
                                    height: 120,
                                    child: Image.asset(
                                      "assets/images/quran.png",
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                )),
                            const Padding(
                              padding:
                                  EdgeInsets.only(top: 0, left: 20, bottom: 20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.menu_book_rounded,
                                        color: bgColorDark,
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Text(
                                        "Terakhir Dibaca",
                                        style: TextStyle(
                                            color: colorDefault, fontSize: 14),
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 30),
                                  Text(
                                    'Al-Fatihah',
                                    style: TextStyle(
                                        color: colorDefault,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    'Ayat 1',
                                    style: TextStyle(
                                        color: colorDefault,
                                        fontWeight: FontWeight.w300,
                                        fontSize: 13),
                                  )
                                ],
                              ),
                            )
                          ],
                        )),
                  ),
                ),
              ),
              TabBar(
                indicatorColor: bgColorDark,
                labelColor: Get.isDarkMode ? colorDefault : bgColor_1,
                unselectedLabelColor: Colors.grey,
                tabs: [
                  Tab(
                    child: Text(
                      "Surah",
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                  Tab(
                    child: Text(
                      "Juz",
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                  Tab(
                    child: Text(
                      "Bookmark",
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: <Widget>[
                    FutureBuilder(
                        future: controller.getAllSurah(),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          if (!snapshot.hasData) {
                            return const Center(
                              child: Text('Data is Empty!'),
                            );
                          }

                          return ListView.builder(
                              itemCount: snapshot.data!.length,
                              itemBuilder: (context, index) {
                                SurahData surah = snapshot.data![index];
                                return ListTile(
                                  onTap: () => {
                                    Get.toNamed(Routes.DETAIL_SURAH,
                                        arguments: surah)
                                  },
                                  leading: CircleAvatar(
                                    child: Text(
                                      "${surah.nomor}",
                                      style: TextStyle(
                                          fontSize: 14, color: Colors.white),
                                    ),
                                  ),
                                  title: Text(surah.namaLatin),
                                  subtitle: Text(
                                      "${surah.arti} | ${surah.jumlahAyat} Ayat"),
                                  trailing: Text(surah.nama),
                                );
                              });
                        }),
                    ListView.builder(
                      itemCount: 30,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text("Juz ${index + 1}"),
                        );
                      },
                    ),
                    Center(
                      child: Text("3"),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
          hoverColor: bgColorDark,
          backgroundColor: Get.isDarkMode ? colorDefault : bgColorDark,
          onPressed: () {
            Get.isDarkMode
                ? Get.changeTheme(themeLight)
                : Get.changeTheme(themeDark);
          },
          child: Icon(
            Icons.color_lens_sharp,
            color: bgColor_1,
          )),
    );
  }
}
