import 'package:flutter/material.dart';

class TextInputDialog {

  final String title;
  final String hintText;

  const TextInputDialog({
    required this.title,
    required this.hintText,
  });

  Future<String?> show(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    return showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(hintText: hintText),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Отмена'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(controller.text);
              },
              child: const Text('ОК'),
            ),
          ],
        );
      },
    );
  }
}