import 'package:material_ui/material_ui.dart';

enum MomentType { photo, note, voice }

class Moment {
  final String title;
  final MomentType type;
  final int day;
  final String place;
  final String altitude;
  final String time;

  const Moment({
    required this.title,
    required this.type,
    required this.day,
    required this.place,
    required this.altitude,
    required this.time,
  });

  IconData get icon {
    switch (type) {
      case MomentType.photo:
        return Icons.photo_camera_outlined;
      case MomentType.note:
        return Icons.notes;
      case MomentType.voice:
        return Icons.mic_none;
    }
  }

  String get subtitle => 'Day $day, $altitude, $place';
}

// Dummy data for now. Later this will come from the phone database and the API.
const List<Moment> dummyMoments = [
  Moment(
    title: 'Prayer flags at Humde',
    type: MomentType.photo,
    day: 5,
    place: 'Humde',
    altitude: '3,330 m',
    time: '10:12',
  ),
  Moment(
    title: 'Notes on the climb',
    type: MomentType.voice,
    day: 5,
    place: 'Near Manang',
    altitude: '3,420 m',
    time: '14:32',
  ),
  Moment(
    title: 'Tea house was full, shared a room',
    type: MomentType.note,
    day: 5,
    place: 'Manang',
    altitude: '3,540 m',
    time: '16:40',
  ),
  Moment(
    title: 'View of Annapurna II',
    type: MomentType.photo,
    day: 4,
    place: 'Pisang',
    altitude: '3,200 m',
    time: '07:45',
  ),
  Moment(
    title: 'Bridge over the Marsyangdi',
    type: MomentType.photo,
    day: 3,
    place: 'Chame',
    altitude: '2,670 m',
    time: '12:05',
  ),
  Moment(
    title: 'Packed lunch by the river',
    type: MomentType.note,
    day: 3,
    place: 'Near Chame',
    altitude: '2,600 m',
    time: '13:20',
  ),
];
