import 'package:flutter/material.dart';

class MessageLayout extends StatelessWidget {
  final String text;
  final String time;
  final Color color;
  final TextAlign align;
  final CrossAxisAlignment boxAlignment;
  final MainAxisAlignment boxMainAxisAlignment;
  final String senderName;
  final bool isSender;

  const MessageLayout({
    super.key,
    required this.text,
    required this.time,
    required this.color,
    required this.align,
    required this.boxAlignment,
    required this.boxMainAxisAlignment,
    required this.senderName,
    required this.isSender,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: boxAlignment,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: boxMainAxisAlignment,
          children: [
            if (!isSender) _avatar(),
            Container(
              padding: const EdgeInsets.all(11),
              margin: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(isSender ? 16 : 4),
                  bottomRight: Radius.circular(isSender ? 4 : 16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isSender ? 'Me' : senderName,
                    textAlign: align,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: Text(
                      text,
                      textAlign: align,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                  Text(
                    time,
                    textAlign: align,
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
            if (isSender) _avatar(),
          ],
        ),
      ],
    );
  }

  Widget _avatar() {
    return Container(
      height: 55,
      width: 55,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 2),
        borderRadius: BorderRadius.circular(55),
      ),
      child: Image.asset('assets/profile_default.png'),
    );
  }
}
