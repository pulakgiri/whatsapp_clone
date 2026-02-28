class ChatModel {
  final String name;
  final String message;
  final String time;
  final int unreadCount;

  ChatModel({
    required this.name,
    required this.message,
    required this.time,
    this.unreadCount = 0,
  });
}

final List<ChatModel> chatData = [
  ChatModel(
    name: 'John Doe',
    message: 'Hey! How are you doing?',
    time: '10:30 AM',
    unreadCount: 2,
  ),
  ChatModel(
    name: 'Sarah Smith',
    message: 'See you tomorrow!',
    time: '9:15 AM',
    unreadCount: 0,
  ),
  ChatModel(
    name: 'Mike Johnson',
    message: 'Thanks for your help',
    time: 'Yesterday',
    unreadCount: 1,
  ),
  ChatModel(
    name: 'Emily Davis',
    message: 'Can we meet today?',
    time: 'Yesterday',
    unreadCount: 3,
  ),
  ChatModel(
    name: 'David Wilson',
    message: 'Great work on the project!',
    time: '2 days ago',
    unreadCount: 0,
  ),
  ChatModel(
    name: 'Lisa Brown',
    message: 'Let me know when you\'re free',
    time: '3 days ago',
    unreadCount: 0,
  ),
  ChatModel(
    name: 'Tom Anderson',
    message: 'Did you get my email?',
    time: '4 days ago',
    unreadCount: 0,
  ),
  ChatModel(
    name: 'Anna Martinez',
    message: 'Happy birthday! 🎉',
    time: '5 days ago',
    unreadCount: 0,
  ),
];
