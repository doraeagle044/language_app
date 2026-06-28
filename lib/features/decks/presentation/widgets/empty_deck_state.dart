import 'package:flutter/material.dart';
import 'package:language_app/core/widgets/empty_state_widget.dart';

class EmptyDeckState extends StatelessWidget {
  final VoidCallback onCreateDeck;
  final bool isSubfolder;

  const EmptyDeckState({
    super.key,
    required this.onCreateDeck,
    this.isSubfolder = false,
  });

  @override
  Widget build(BuildContext context) {
    return EmptyStateWidget(
      icon: isSubfolder ? Icons.folder_open : Icons.style_outlined,
      title: isSubfolder ? 'Здесь еще нет колод' : 'Еще нет колод',
      subtitle: isSubfolder
          ? 'Создайте колоду или вложенную папку для упорядочивания ваших карт'
          : 'Создайте свою первую колоду, чтобы начать обучение',
      actionLabel: 'Создать колоду',
      onAction: onCreateDeck,
    );
  }
}
