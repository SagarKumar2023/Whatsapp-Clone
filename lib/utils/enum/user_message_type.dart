enum UserMessageType {
  text('text'),
  image('image'),
  audio('audio'),
  video('video'),
  gif('gif');

  final String type;

  const UserMessageType(this.type);
}

extension ConvertMessage on String {
  UserMessageType toEnum() {
    switch (this) {
      case 'text':
        return UserMessageType.text;
      case 'image':
        return UserMessageType.image;
      case 'audio':
        return UserMessageType.audio;
      case 'video':
        return UserMessageType.video;
      case 'gif':
        return UserMessageType.gif;

      default:
        return UserMessageType.text;
    }
  }
}