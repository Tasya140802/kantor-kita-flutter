class OfficeRoom {
  final String id;
  final String name;
  final String category;
  final String floorInfo;
  final String capacity;
  final String status;
  final String imageUrl;
  bool isFavorite;

  OfficeRoom({
    required this.id,
    required this.name,
    required this.category,
    required this.floorInfo,
    required this.capacity,
    required this.status,
    required this.imageUrl,
    this.isFavorite = false,
  });
}

// Data dummy (tidak memakai API / database)
final List<OfficeRoom> dummyOfficeRooms = [
  OfficeRoom(
    id: 'RM-01',
    name: 'Ruang Rapat Merapi',
    category: 'Meeting Room',
    floorInfo: 'Lantai 2 • Zona Kerja A',
    capacity: '10 Orang',
    status: 'Tersedia',
    imageUrl:
    'https://images.unsplash.com/photo-1497366216548-37526070297c?auto=format&fit=crop&w=800&q=80',
    isFavorite: true,
  ),
  OfficeRoom(
    id: 'RM-02',
    name: 'Co-Working Lounge Senja',
    category: 'Workspace',
    floorInfo: 'Lantai 3 • Area Santai',
    capacity: '18 Orang',
    status: 'Tersedia',
    imageUrl:
    'https://images.unsplash.com/photo-1524758631624-e2822e304c36?auto=format&fit=crop&w=800&q=80',
  ),
  OfficeRoom(
    id: 'RM-03',
    name: 'Ruang Presentasi Angkasa',
    category: 'Meeting Room',
    floorInfo: 'Lantai 4 • Sayap Barat',
    capacity: '24 Orang',
    status: 'Digunakan',
    imageUrl:
    'https://images.unsplash.com/photo-1517502884422-41eaead166d4?auto=format&fit=crop&w=800&q=80',
  ),
  OfficeRoom(
    id: 'RM-04',
    name: 'Private Call Pod Bima',
    category: 'Focus Pod',
    floorInfo: 'Lantai 2 • Zona Tenang',
    capacity: '2 Orang',
    status: 'Tersedia',
    imageUrl:
    'https://images.unsplash.com/photo-1497215842964-222b430dc094?auto=format&fit=crop&w=800&q=80',
  ),
];