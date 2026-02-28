class StatusModel {
  final String name;
  final String time;

  StatusModel({
    required this.name,
    required this.time,
  });
}

final List<StatusModel> statusData = [
  StatusModel(name: 'John Doe', time: '30 minutes ago'),
  StatusModel(name: 'Sarah Smith', time: '1 hour ago'),
  StatusModel(name: 'Mike Johnson', time: '2 hours ago'),
  StatusModel(name: 'Emily Davis', time: 'Today, 8:00 AM'),
  StatusModel(name: 'David Wilson', time: 'Yesterday, 10:30 PM'),
];
