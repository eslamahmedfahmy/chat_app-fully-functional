class ChatUser {
  String? image;
  String? name;
  String? about;
  String? createdAt;
  String? lastActive;
  String? id;
  bool? isOnline;
  String? email;
  String? pushToken;

  ChatUser(
      {this.image,
        this.name,
        this.about,
        this.createdAt,
        this.lastActive,
        this.id,
        this.isOnline,
        this.email,
        this.pushToken});

  ChatUser.fromJson(Map<String, dynamic> json) {
    image = json['image'] ?? "";
    name = json['name'] ?? "";
    about = json['about'] ?? "";
    createdAt = json['created_at'] ?? "";
    lastActive = json['last_active'] ?? "";
    id = json['id'] ?? "";
    isOnline = json['is_online'] ?? false;
    email = json['email'] ?? "";
    pushToken = json['push_token'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['image'] = image;
    data['name'] = name;
    data['about'] = about;
    data['created_at'] = createdAt;
    data['last_active'] = lastActive;
    data['id'] = id;
    data['is_online'] = isOnline;
    data['email'] = email;
    data['push_token'] = pushToken;
    return data;
  }
}
