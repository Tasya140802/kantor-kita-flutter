import 'package:flutter/material.dart';
import '../models/office_room.dart';

class OfficeProvider extends ChangeNotifier {
  final List<OfficeRoom> _rooms = dummyOfficeRooms;
  String _searchQuery = '';
  String _selectedFilter = 'Semua';

  String get selectedFilter => _selectedFilter;

  List<String> get filters => [
    'Semua',
    'Meeting Room',
    'Workspace',
    'Focus Pod',
    'Favorit',
  ];

  int get totalRooms => _rooms.length;

  int get availableRoomsCount =>
      _rooms.where((room) => room.status == 'Tersedia').length;

  List<OfficeRoom> get filteredRooms {
    return _rooms.where((room) {
      final query = _searchQuery.trim().toLowerCase();
      final matchesSearch = query.isEmpty ||
          room.name.toLowerCase().contains(query) ||
          room.floorInfo.toLowerCase().contains(query) ||
          room.category.toLowerCase().contains(query);

      if (_selectedFilter == 'Semua') {
        return matchesSearch;
      }
      if (_selectedFilter == 'Favorit') {
        return matchesSearch && room.isFavorite;
      }
      return matchesSearch && room.category == _selectedFilter;
    }).toList();
  }

  void setSearchQuery(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  void setFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }

  void toggleFavorite(String id) {
    final idx = _rooms.indexWhere((room) => room.id == id);
    if (idx != -1) {
      _rooms[idx].isFavorite = !_rooms[idx].isFavorite;
      notifyListeners();
    }
  }
}