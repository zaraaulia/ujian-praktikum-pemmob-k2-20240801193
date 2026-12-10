class RoomBooking {
  final int id;
  final String roomName;
  final String bookerName;
  final String notes;
  final bool isBooked;
  final double latitude;
  final double longitude;

  const RoomBooking({
    required this.id,
    required this.roomName,
    this.bookerName = '',
    this.notes = '',
    this.isBooked = false,
    this.latitude = 0.0,
    this.longitude = 0.0,
  });

  /// Menerima format API (/posts: title, body) maupun format lokal (toJson).
  factory RoomBooking.fromJson(Map<String, dynamic> json) {
    return RoomBooking(
      id: (json['id'] as num?)?.toInt() ?? 0,
      roomName: (json['roomName'] ?? json['title'] ?? '') as String,
      bookerName: (json['bookerName'] ?? '') as String,
      notes: (json['notes'] ?? json['body'] ?? '') as String,
      isBooked: (json['isBooked'] ?? false) as bool,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'roomName': roomName,
        'bookerName': bookerName,
        'notes': notes,
        'isBooked': isBooked,
        'latitude': latitude,
        'longitude': longitude,
      };

  RoomBooking copyWith({
    String? roomName,
    String? bookerName,
    String? notes,
    bool? isBooked,
    double? latitude,
    double? longitude,
  }) {
    return RoomBooking(
      id: id,
      roomName: roomName ?? this.roomName,
      bookerName: bookerName ?? this.bookerName,
      notes: notes ?? this.notes,
      isBooked: isBooked ?? this.isBooked,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}

/// Menghitung jumlah ruang dengan isBooked == true.
int countBooked(Iterable<RoomBooking> rooms) =>
    rooms.where((r) => r.isBooked).length;
