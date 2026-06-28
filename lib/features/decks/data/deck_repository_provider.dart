import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:language_app/features/decks/data/deck_repository.dart';

export 'package:language_app/features/decks/data/deck_repository.dart';

final deckRepositoryProvider = Provider<DeckRepository>((ref) {
  return DeckRepository();
});
