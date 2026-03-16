// ignore_for_file: public_member_api_docs, sort_constructors_first
class ChatModel {
  String userId;
  String userName;
  String profileImage;
  String message;
  String timestamp;
  bool isRead;
  ChatModel({
    required this.userId,
    required this.userName,
    required this.profileImage,
    required this.message,
    required this.timestamp,
    required this.isRead,
  });

  factory ChatModel.formMap(Map<String, dynamic> chatData) {
    return ChatModel(
      userId: chatData["userId"],
      userName: chatData["userName"],
      profileImage: chatData["profileImage"],
      message: chatData["message"],
      timestamp: chatData["timestamp"],
      isRead: chatData["isRead"],
      // isRead: chatData[""] ?? "No Read",//use for carefull error
    );
  }
}
