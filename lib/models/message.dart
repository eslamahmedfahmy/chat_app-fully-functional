class Message {
  String? toId;
  String? formId;
  String? msg;
  String? read;

  String? sent;
  Type? type;

  Message({
    this.toId,
    this.formId,
    this.msg,
    this.read,
    this.type,
    this.sent,
  });

  Message.fromJson(Map<String, dynamic> json) {
    toId = json['toId'].toString();
    formId = json['formId'].toString();
    msg = json['msg'].toString();
    read = json['read'].toString();
    type = json['type'].toString() == Type.image.name ? Type.image : Type.text;
    sent = json['sent'].toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['toId'] = toId;
    data['formId'] = formId;
    data['msg'] = msg;
    data['read'] = read;
    data['type'] = type!.name;
    data['sent'] = sent;
    return data;
  }
}

enum Type { text, image }
