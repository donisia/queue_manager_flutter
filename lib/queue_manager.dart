import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QueueManager extends ChangeNotifier {
  // --- Available departments
  final Map<String, List<String>> departments = {
    'Customer Service': [],
    'Accounts': [],
    'Sales': [],
    'IT Support': [],
    'Human Resources': [],
    'Reception': [],
    'Security': [],
    'Management': [],
  };

  String? selectedDepartment;
  String? userTicket;
  final AudioPlayer _player = AudioPlayer();

  QueueManager() {
    _loadUserTicket();
  }

  // --- Set the department
  void setDepartment(String department) {
    selectedDepartment = department;
    notifyListeners();
  }

  // --- Generate new ticket
  void generateTicket(String department) async {
    final ticketNumber = (departments[department]!.length + 1).toString().padLeft(3, '0');
    final ticket = '$department-$ticketNumber';

    departments[department]!.add(ticket);
    userTicket = ticket;

    _saveUserTicket(ticket, department);
    _playBeep();

    notifyListeners();
  }

  // --- Serve next ticket (simulate admin)
  void serveNext(String department) {
    if (departments[department]!.isNotEmpty) {
      departments[department]!.removeAt(0);
      _playBeep();
      notifyListeners();
    }
  }

  // --- Reset current ticket
  void resetTicket() async {
    userTicket = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('userTicket');
    await prefs.remove('userDepartment');
    notifyListeners();
  }

  // --- Save ticket locally
  Future<void> _saveUserTicket(String ticket, String department) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userTicket', ticket);
    await prefs.setString('userDepartment', department);
  }

  // --- Load saved ticket
  Future<void> _loadUserTicket() async {
    final prefs = await SharedPreferences.getInstance();
    userTicket = prefs.getString('userTicket');
    selectedDepartment = prefs.getString('userDepartment');
    notifyListeners();
  }

  // --- Beep sound alert
  Future<void> _playBeep() async {
    try {
      await _player.play(AssetSource('beep.mp3'));
    } catch (e) {
      debugPrint('Beep sound failed: $e');
    }
  }
}
