class ItineraryItem {
  String lokasi;
  String waktu;
  String catatan;
  String idTrip;

  ItineraryItem({
    required this.lokasi,
    required this.waktu,
    required this.catatan,
    required this.idTrip,
  });

  Map<String, dynamic> toJson() {
    return {
      'lokasi': lokasi,
      'waktu': waktu,
      'catatan': catatan,
      'idTrip': idTrip,
    };
  }

  factory ItineraryItem.fromJson(Map<String, dynamic> json) {
    return ItineraryItem(
      lokasi: json['lokasi'],
      waktu: json['waktu'],
      catatan: json['catatan'],
      idTrip: json['idTrip'],
    );
  }
}
