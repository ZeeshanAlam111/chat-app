import 'package:flutter/material.dart';
import 'bubble.dart';

class MessageBubble extends StatelessWidget {
  final String message;
  final String userName;
  final String userImage;
  final bool isMe;
  final Key? key;

  const MessageBubble(
      this.userName,
      this.userImage,
      this.message,
      this.isMe, {
        this.key,
      }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final secondaryColor = Theme.of(context).colorScheme.secondary;
    final textColor = isMe ? Colors.black : Theme.of(context).textTheme.titleMedium?.color ?? Colors.white;

    return Row(
      mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
          child: BubbleMessage(
            painter: BubblePainter(
              isMe ? Colors.grey[300]! : secondaryColor,
              isMe,
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                Positioned(
                  top: -15,
                  left: isMe ? -25 : null,
                  right: isMe ? null : -25,
                  child: CircleAvatar(
                    backgroundColor: isMe ? Colors.grey[300] : secondaryColor,
                    backgroundImage: NetworkImage(userImage),
                    radius: 19,
                  ),
                ),
                Container(
                  constraints: const BoxConstraints(
                    maxWidth: 250.0,
                    minWidth: 50.0,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 6.0),
                  child: Column(
                    crossAxisAlignment:
                    isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        userName,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      Text(
                        message,
                        style: TextStyle(
                          color: textColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
