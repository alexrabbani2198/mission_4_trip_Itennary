import 'dart:convert';
import 'dart:io';

import 'classes/Trip.dart';
import 'classes/ItineraryItem.dart';

void main() {
  stdout.write("Masukkan Nama Trip: ");
  String namaTrip = stdin.readLineSync()!;

  stdout.write("Masukkan Tanggal Mulai: ");
  String tanggalMulai = stdin.readLineSync()!;

  stdout.write("Masukkan Tanggal Akhir: ");
  String tanggalAkhir = stdin.readLineSync()!;

  Trip trip = Trip(
    namaTrip: namaTrip,
    tanggalMulai: tanggalMulai,
    tanggalAkhir: tanggalAkhir,
  );

  String tripJson = jsonEncode(trip.toJson());
  print("\n=== Trip to JSON ===");
  print(tripJson);

  Trip tripFromJson = Trip.fromJson(jsonDecode(tripJson));

  print("\n=== Trip from JSON ===");
  print(tripFromJson.namaTrip);
  print(tripFromJson.tanggalMulai);
  print(tripFromJson.tanggalAkhir);

  stdout.write("\nMasukkan Lokasi: ");
  String lokasi = stdin.readLineSync()!;

  stdout.write("Masukkan Waktu: ");
  String waktu = stdin.readLineSync()!;

  stdout.write("Masukkan Catatan: ");
  String catatan = stdin.readLineSync()!;

  stdout.write("Masukkan ID Trip (No Absen): ");
  String idTrip = stdin.readLineSync()!;

  ItineraryItem item = ItineraryItem(
    lokasi: lokasi,
    waktu: waktu,
    catatan: catatan,
    idTrip: idTrip,
  );

  String itemJson = jsonEncode(item.toJson());
  print("\n=== Itinerary to JSON ===");
  print(itemJson);

  ItineraryItem itemFromJson = ItineraryItem.fromJson(jsonDecode(itemJson));

  print("\n=== Itinerary from JSON ===");
  print(itemFromJson.lokasi);
  print(itemFromJson.waktu);
  print(itemFromJson.catatan);
  print(itemFromJson.idTrip);
}
