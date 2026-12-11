
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class UserProfile {
  static final UserProfile _instance = UserProfile._internal();
  factory UserProfile() => _instance;
  UserProfile._internal();

  String name = '';
  String email = '';
  String bio = '';
  Uint8List? imageBytes;

  final ValueNotifier<int> changeNotifier = ValueNotifier<int>(0);

  void notifyProfileChanged() {
    changeNotifier.value++;
  }

  Widget buildAvatar({double size = 40, Border? border}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFFF0EDE7),
        border: border ??
            Border.all(
              color: const Color(0xFFD4A373),
              width: 2,
            ),
      ),
      child: ClipOval(
        child: imageBytes != null && imageBytes!.isNotEmpty
            ? Image.memory(
          imageBytes!,
          width: size,
          height: size,
          fit: BoxFit.cover,
        )
            : Icon(
          Icons.person_rounded,
          size: size * 0.6,
          color: const Color(0xFF9A8B7A),
        ),
      ),
    );
  }
}
