enum SleepQuality {
  excellent(name: 'Excellent'),
  veryGood(name: 'Very Good'),
  good(name: 'Good'),
  decent(name: 'Decent'),
  poor(name: 'Poor'),
  terrible(name: 'Terrible');

  const SleepQuality({
    required this.name,
  });

  final String name;
}
