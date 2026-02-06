class MessagemModel {
  final String text;
  final String userName;

  MessagemModel({required this.text, required this.userName});
  factory MessagemModel.fromMap(Map<String, dynamic> map) {
    return MessagemModel(
      text: map['text'] ?? '',
      userName: map['userName'] ?? '',
    );
  }
}
