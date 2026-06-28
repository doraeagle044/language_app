import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:language_app/features/cards/data/card_repository.dart';

export 'package:language_app/features/cards/data/card_repository.dart';

final cardRepositoryProvider = Provider<CardRepository>((ref) {
  return CardRepository();
});
