class DetailSurah {
  int code;
  String message;
  Data data;

  DetailSurah({required this.code, required this.message, required this.data});

  factory DetailSurah.fromJson(Map<String, dynamic> json) {
    return DetailSurah(
      code: json['code'],
      message: json['message'],
      data: Data.fromJson(json['data']),
    );
  }
}

class Data {
  int nomor;
  String nama;
  String namaLatin;
  int jumlahAyat;
  String tempatTurun;
  String arti;
  String deskripsi;
  AudioFull audioFull;
  List<Ayat> ayat;

  Data({
    required this.nomor,
    required this.nama,
    required this.namaLatin,
    required this.jumlahAyat,
    required this.tempatTurun,
    required this.arti,
    required this.deskripsi,
    required this.audioFull,
    required this.ayat,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
        nomor: json['nomor'] ?? '',
        nama: json['nama'] ?? '',
        namaLatin: json['namaLatin'] ?? '',
        jumlahAyat: json['jumlahAyat'] ?? '',
        tempatTurun: json['tempatTurun'] ?? '',
        arti: json['arti'] ?? '',
        deskripsi: json['deskripsi'] ?? '',
        audioFull: AudioFull.fromJson(json['audioFull']),
        ayat: json['ayat'] == null
            ? []
            : List<Ayat>.from(json['ayat'].map((x) => Ayat.fromJson(x))));
  }
}

class AudioFull {
  Map<String, String> audioLinks;

  AudioFull({required this.audioLinks});

  factory AudioFull.fromJson(Map<String, dynamic> json) {
    return AudioFull(
      audioLinks: Map<String, String>.from(json),
    );
  }
}

class Ayat {
  int nomorAyat;
  String teksArab;
  String teksLatin;
  String teksIndonesia;
  AudioFull audio;

  Ayat({
    required this.nomorAyat,
    required this.teksArab,
    required this.teksLatin,
    required this.teksIndonesia,
    required this.audio,
  });

  factory Ayat.fromJson(Map<String, dynamic> json) {
    return Ayat(
      nomorAyat: json['nomorAyat'],
      teksArab: json['teksArab'],
      teksLatin: json['teksLatin'],
      teksIndonesia: json['teksIndonesia'],
      audio: AudioFull.fromJson(json['audio']),
    );
  }
}
