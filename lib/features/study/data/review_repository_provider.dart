import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:language_app/features/study/data/review_repository.dart';

export 'package:language_app/features/study/data/review_repository.dart';

final reviewRepositoryProvider = Provider<ReviewRepository>((ref) {
  return ReviewRepository();
});
