import 'dart:ui';

enum Quality {
  excellent(name: 'Excellent', color: Color.fromRGBO(15, 146, 70, 1)),
  veryGood(name: 'Very Good', color: Color.fromRGBO(125, 187, 66, 1)),
  good(name: 'Good', color: Color.fromRGBO(254, 204, 9, 1)),
  decent(name: 'Decent', color: Color.fromRGBO(246, 142, 31, 1)),
  poor(name: 'Poor', color: Color.fromRGBO(239, 71, 35, 1)),
  terrible(name: 'Terrible', color: Color.fromRGBO(188, 32, 38, 1));

  const Quality({
    required this.name,
    required this.color,
  });

  final String name;
  final Color color;
}
