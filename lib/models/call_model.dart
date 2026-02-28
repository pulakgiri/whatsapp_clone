class CallModel {
  final String name;
  final String time;
  final bool isVideo;
  final bool isIncoming;

  CallModel({
    required this.name,
    required this.time,
    required this.isVideo,
    required this.isIncoming,
  });
}

final List<CallModel> callData = [
  CallModel(
    name: 'John Doe',
    time: 'Today, 10:30 AM',
    isVideo: true,
    isIncoming: false,
  ),
  CallModel(
    name: 'Sarah Smith',
    time: 'Today, 9:15 AM',
    isVideo: false,
    isIncoming: true,
  ),
  CallModel(
    name: 'Mike Johnson',
    time: 'Yesterday, 8:45 PM',
    isVideo: false,
    isIncoming: false,
  ),
  CallModel(
    name: 'Emily Davis',
    time: 'Yesterday, 3:20 PM',
    isVideo: true,
    isIncoming: true,
  ),
  CallModel(
    name: 'David Wilson',
    time: '2 days ago',
    isVideo: false,
    isIncoming: false,
  ),
  CallModel(
    name: 'Lisa Brown',
    time: '3 days ago',
    isVideo: true,
    isIncoming: true,
  ),
];
