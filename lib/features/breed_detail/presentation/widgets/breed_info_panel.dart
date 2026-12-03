import 'package:flutter/material.dart';
import '../../../../core/theme/app_border_radius.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/molecules/app_stat_card.dart';
import '../../../breeds/data/models/breed_model.dart';

class BreedInfoPanel extends StatelessWidget {
  final BreedModel breed;

  const BreedInfoPanel({super.key, required this.breed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Header(breed: breed),
          const SizedBox(height: AppSpacing.md),
          _QuickStats(breed: breed),
          if (breed.temperament.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            _TemperamentSection(temperament: breed.temperament),
          ],
          for (final (title, content) in [
            ('Description', breed.description.isEmpty ? null : breed.description),
            ('History', breed.history),
            ('Bred for', breed.bredFor),
            ('Perfect for', breed.perfectFor),
          ])
            if (content != null) ...[
              const SizedBox(height: AppSpacing.md),
              _TextSection(title: title, content: content),
            ],
          const SizedBox(height: AppSpacing.lg),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final BreedModel breed;

  const _Header({required this.breed});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(breed.name, style: Theme.of(context).textTheme.headlineMedium),
        if (breed.altNames != null && breed.altNames!.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(breed.altNames!, style: Theme.of(context).textTheme.bodySmall),
        ],
        if (breed.breedGroup != null) ...[
          const SizedBox(height: AppSpacing.sm),
          _Tag(label: breed.breedGroup!, accent: true),
        ],
      ],
    );
  }
}

class _QuickStats extends StatelessWidget {
  final BreedModel breed;

  const _QuickStats({required this.breed});

  @override
  Widget build(BuildContext context) {
    final origin =
        [breed.origin, breed.countryCode].where((s) => s.isNotEmpty).join(' · ');

    final stats = [
      if (origin.isNotEmpty)
        AppStatCard(
          icon: Icons.location_on_outlined,
          label: 'Origin',
          value: origin,
        ),
      if (breed.lifeSpan.isNotEmpty)
        AppStatCard(
          icon: Icons.timer_outlined,
          label: 'Life span',
          value: '${breed.lifeSpan} yrs',
        ),
      if (breed.weight != null && breed.weight!.isNotEmpty)
        AppStatCard(
          icon: Icons.monitor_weight_outlined,
          label: 'Weight',
          value: _withUnit(breed.weight!, 'kg'),
        ),
      if (breed.height != null && breed.height!.isNotEmpty)
        AppStatCard(
          icon: Icons.height,
          label: 'Height',
          value: _withUnit(breed.height!, 'cm'),
        ),
    ];

    return Column(
      children: [
        for (var i = 0; i < stats.length; i += 2) ...[
          if (i > 0) const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(child: stats[i]),
              if (i + 1 < stats.length) ...[
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: stats[i + 1]),
              ],
            ],
          ),
        ],
      ],
    );
  }
}

String _withUnit(String value, String unit) =>
    RegExp(r'\d').hasMatch(value) ? '$value $unit' : value;

class _TemperamentSection extends StatelessWidget {
  final String temperament;

  const _TemperamentSection({required this.temperament});

  @override
  Widget build(BuildContext context) {
    final traits = temperament.split(', ');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Temperament', style: AppTextStyles.detailSectionLabel),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.xs,
          runSpacing: AppSpacing.xs,
          children: traits.map((t) => _Tag(label: t)).toList(),
        ),
      ],
    );
  }
}

class _Tag extends StatelessWidget {
  final String label;
  final bool accent;

  const _Tag({required this.label, this.accent = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: accent
            ? AppColors.primary.withValues(alpha: 0.12)
            : AppColors.background,
        borderRadius:
            accent ? AppBorderRadius.pillRadius : AppBorderRadius.cardRadius,
        border: Border.all(
          color: accent
              ? AppColors.primary.withValues(alpha: 0.3)
              : AppColors.border,
        ),
      ),
      child: Text(
        label,
        style: accent
            ? AppTextStyles.detailSectionLabel
            : Theme.of(context).textTheme.labelMedium,
      ),
    );
  }
}

class _TextSection extends StatelessWidget {
  final String title;
  final String content;

  const _TextSection({required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.detailSectionLabel),
        const SizedBox(height: AppSpacing.sm),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppBorderRadius.cardRadius,
            border: Border.all(color: AppColors.border),
          ),
          child: Text(content, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ],
    );
  }
}
