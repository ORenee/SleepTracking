enum JournalTag {
  health(label: 'Health'),
  family(label: 'Family'),
  school(label: 'School'),
  work(label: 'Work'),
  relationships(label: 'Relationships'),
  news(label: 'News'),
  pets(label: 'Pets'),
  weather(label: 'Weather');

  const JournalTag({
    required this.label
  });

  final String label;
}