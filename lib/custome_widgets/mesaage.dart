class Message {
  final String text;
  final bool isSent;
  final DateTime time;

  Message({
    required this.text,
    required this.isSent,
    DateTime? time,
  }) : time = time ?? DateTime.now();
}
