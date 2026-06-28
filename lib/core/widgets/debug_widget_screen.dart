import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/spacing.dart';
import 'app_scaffold.dart';
import 'empty_state_widget.dart';
import 'loading_indicator.dart';
import 'app_snack_bar.dart';
import 'confirm_dialog.dart';

class DebugWidgetScreen extends StatelessWidget {
  const DebugWidgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Предварительный просмотр виджета',
      showBackButton: true,
      body: ListView(
        padding: const EdgeInsets.all(Spacing.lg),
        children: [
          _buildSection(context, 'Пустой виджет состояния', [
            _WidgetPreview(
              label: 'С кнопкой действия',
              height: 300,
              child: EmptyStateWidget(
                icon: Icons.folder_outlined,
                title: 'У вас еще нет колод',
                subtitle: 'Создайте свою первую колоду, чтобы начать обучение',
                actionLabel: 'Создать колоду',
                onAction: () {},
              ),
            ),
            _WidgetPreview(
              label: 'Без действий',
              height: 220,
              child: const EmptyStateWidget(
                icon: Icons.search_off,
                title: 'Результатов не найдеено',
                subtitle: 'Попробуйте ввести другой поисковый запрос',
              ),
            ),
            _WidgetPreview(
              label: 'Minimal',
              height: 200,
              child: const EmptyStateWidget(
                icon: Icons.inbox_outlined,
                title: 'Все схвачено!',
              ),
            ),
          ]),
          _buildSection(context, 'Индикатор загрузки', [
            _WidgetPreview(
              label: 'По умолчанию (32px)',
              height: 80,
              child: const LoadingIndicator(),
            ),
            _WidgetPreview(
              label: 'Маленький (20px)',
              height: 60,
              child: const LoadingIndicator(size: 20),
            ),
            _WidgetPreview(
              label: 'Большой (48px)',
              height: 100,
              child: const LoadingIndicator(size: 48),
            ),
            _WidgetPreview(
              label: 'Пользовательский цвет',
              height: 80,
              child: const LoadingIndicator(color: AppColors.secondary),
            ),
          ]),
          _buildSection(context, 'Диалоговое окно подтверждения', [
            _WidgetPreview(
              label: 'Нажмите для предварительного просмотра',
              height: 100,
              child: Center(
                child: Wrap(
                  spacing: Spacing.md,
                  children: [
                    ElevatedButton(
                      onPressed: () => _showConfirmDialog(context, false),
                      child: const Text('Обычный'),
                    ),
                    ElevatedButton(
                      onPressed: () => _showConfirmDialog(context, true),
                      child: const Text('Разрушительный'),
                    ),
                  ],
                ),
              ),
            ),
          ]),
          _buildSection(context, 'Цвета темы', [
            _WidgetPreview(
              label: 'Основная палитра',
              height: 60,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _ColorDot(AppColors.primaryDark, 'Темный'),
                  _ColorDot(AppColors.primary, 'Основной'),
                  _ColorDot(AppColors.primaryLight, 'Светлый'),
                ],
              ),
            ),
            _WidgetPreview(
              label: 'Вторичная палитра',
              height: 60,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _ColorDot(AppColors.secondaryDark, 'Темный'),
                  _ColorDot(AppColors.secondary, 'Вторичный'),
                  _ColorDot(AppColors.secondaryLight, 'Светлый'),
                ],
              ),
            ),
            _WidgetPreview(
              label: 'Рейтинг цветов',
              height: 60,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _ColorDot(AppColors.ratingAgain, 'Снова'),
                  _ColorDot(AppColors.ratingHard, 'Трудно'),
                  _ColorDot(AppColors.ratingGood, 'Хорошо'),
                  _ColorDot(AppColors.ratingEasy, 'Легко'),
                ],
              ),
            ),
          ]),
          _buildSection(context, 'Кнопки', [
            _WidgetPreview(
              label: 'Стили кнопок',
              height: 120,
              child: Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('Приподнятый'),
                  ),
                  OutlinedButton(
                    onPressed: () {},
                    child: const Text('Упомянутый'),
                  ),
                  TextButton(onPressed: () {}, child: const Text('Текст')),
                ],
              ),
            ),
          ]),
          _buildSection(context, 'Ввод текста', [
            _WidgetPreview(
              label: 'Состояния текстового поля',
              height: 180,
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    TextField(
                      decoration: InputDecoration(hintText: 'Состояние по умолчанию'),
                    ),
                    SizedBox(height: 12),
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'С ярлыком',
                        labelText: 'Название колоды',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ]),
          _buildSection(context, 'Градиент', [
            _WidgetPreview(
              label: 'Линейный градиент (фиолетовый BL → розовый TR)',
              height: 400,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                    colors: [Color(0xBF8B5CF6), Color(0xBFF472B6)],
                  ),
                ),
              ),
            ),
          ]),
          const SizedBox(height: Spacing.xxl),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context,
    String title,
    List<Widget> children,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: Spacing.lg),
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        ...children,
      ],
    );
  }

  Future<void> _showConfirmDialog(
    BuildContext context,
    bool destructive,
  ) async {
    final confirmed = await ConfirmDialog.show(
      context: context,
      title: destructive ? 'Удалить колоду?' : 'Сохранить изменения?',
      message: destructive
          ? 'Это действие невозможно отменить. Все карты из этой колоды будут удалены безвозвратно.'
          : 'Вы хотите сохранить свои изменения перед уходом?',
      confirmLabel: destructive ? 'Удалить' : 'Сохранить',
      cancelLabel: 'Отменить',
      isDestructive: destructive,
    );
    if (context.mounted) {
      AppSnackBar.show(context, confirmed ? 'Подтвержденный' : 'Отмененный');
    }
  }
}

class _WidgetPreview extends StatelessWidget {
  final String label;
  final double height;
  final Widget child;

  const _WidgetPreview({
    required this.label,
    required this.height,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: Spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              Spacing.md,
              Spacing.md,
              Spacing.md,
              Spacing.sm,
            ),
            child: Text(label, style: Theme.of(context).textTheme.labelMedium),
          ),
          SizedBox(height: height, width: double.infinity, child: child),
        ],
      ),
    );
  }
}

class _ColorDot extends StatelessWidget {
  final Color color;
  final String label;

  const _ColorDot(this.color, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: Spacing.xxl,
          height: Spacing.xxl,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(height: Spacing.xs),
        Text(label, style: Theme.of(context).textTheme.labelSmall),
      ],
    );
  }
}
