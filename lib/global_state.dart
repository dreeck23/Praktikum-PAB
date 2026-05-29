import 'package:flutter/material.dart';

class GlobalState {
  // Menggunakan ValueNotifier agar list janji bersifat reaktif
  static final ValueNotifier<List<Map<String, dynamic>>> appointments = ValueNotifier([
    {'doctor': 'dr. Siti Aminah', 'spesialis': 'Dokter Gigi', 'waktu': '12 Jun 2026, 14:00 WIB', 'isDone': true},
  ]);

  static void addAppointment(String doctor, String spesialis, String waktu) {
    // Membuat list baru berdasarkan data lama, lalu menambahkan janji baru di awal
    final newList = List<Map<String, dynamic>>.from(appointments.value);
    newList.insert(0, {'doctor': doctor, 'spesialis': spesialis, 'waktu': waktu, 'isDone': false});
    
    // Memberitahu listener bahwa ada perubahan data
    appointments.value = newList;
  }
}
