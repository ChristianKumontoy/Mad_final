// lib/providers/ticket_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/ticket_model.dart';

class TicketNotifier extends StateNotifier<List<Ticket>> {
  TicketNotifier() : super([]) {
    _loadTicketsFromStorage();
  }

  // Membaca tiket dari storage HP
  Future<void> _loadTicketsFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? ticketsJson = prefs.getStringList('saved_tickets');

    if (ticketsJson != null) {
      state = ticketsJson.map((ticketString) => Ticket.fromJson(ticketString)).toList();
    }
  }

  // Menambahkan tiket baru
  Future<void> addTicket(Ticket newTicket) async {
    state = [newTicket, ...state];
    await _saveToStorage();
  }

  // MENGHAPUS 1 tiket spesifik berdasarkan ID
  Future<void> deleteTicket(String ticketId) async {
    // Filter/buang tiket yang ID-nya cocok dengan yang mau dihapus
    state = state.where((ticket) => ticket.id != ticketId).toList();
    await _saveToStorage();
  }

  // MENGHAPUS SEMUA tiket sekaligus
  Future<void> clearAllHistory() async {
    state = []; // Kosongkan state
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('saved_tickets'); // Hapus kunci dari memori
  }

  // Helper untuk menyimpan state saat ini ke local storage
  Future<void> _saveToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> ticketsToSave = state.map((ticket) => ticket.toJson()).toList();
    await prefs.setStringList('saved_tickets', ticketsToSave);
  }
}

final ticketProvider = StateNotifierProvider<TicketNotifier, List<Ticket>>((ref) {
  return TicketNotifier();
});