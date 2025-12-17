class SurahInfo {
  final int code;
  final String message;
  final List<SurahData> data;

  SurahInfo({
    required this.code,
    required this.message,
    required this.data,
  });

  factory SurahInfo.fromJson(Map<String, dynamic> json) {
    List<SurahData> surahDataList = [];
    if (json['data'] != null) {
      for (var item in json['data']) {
        surahDataList.add(SurahData.fromJson(item));
      }
    }
    return SurahInfo(
      code: json['code'],
      message: json['message'],
      data: surahDataList,
    );
  }
}

class SurahData {
  final int nomor;
  final String nama;
  final String namaLatin;
  final int jumlahAyat;
  final String tempatTurun;
  final String arti;
  final String deskripsi;
  final Map<String, String> audioFull;

  SurahData({
    required this.nomor,
    required this.nama,
    required this.namaLatin,
    required this.jumlahAyat,
    required this.tempatTurun,
    required this.arti,
    required this.deskripsi,
    required this.audioFull,
  });

  factory SurahData.fromJson(Map<String, dynamic> json) {
    Map<String, String> audioFullMap =
        Map<String, String>.from(json['audioFull']);
    return SurahData(
      nomor: json['nomor'],
      nama: json['nama'],
      namaLatin: json['namaLatin'],
      jumlahAyat: json['jumlahAyat'],
      tempatTurun: json['tempatTurun'],
      arti: json['arti'],
      deskripsi: json['deskripsi'],
      audioFull: audioFullMap,
    );
  }
}
