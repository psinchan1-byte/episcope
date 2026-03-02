import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/theme/text_styles.dart';

class SafetyChecklistSection extends StatefulWidget {
  const SafetyChecklistSection({super.key});

  @override
  State<SafetyChecklistSection> createState() => _SafetyChecklistSectionState();
}

class _SafetyChecklistSectionState extends State<SafetyChecklistSection> {
  final List<Map<String, dynamic>> checklist = [
    {'title': 'Carry vaccination proof', 'checked': true},
    {'title': 'Travel insurance', 'checked': true},
    {'title': 'Local emergency numbers', 'checked': false},
    {'title': 'Mask / hygiene kit', 'checked': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Travel Safety Checklist', style: AppTextStyles.subTitle),
        const SizedBox(height: 16),
        Card(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 8),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: checklist.length,
            separatorBuilder: (context, index) => const Divider(height: 1, indent: 24, endIndent: 24),
            itemBuilder: (context, index) {
              return CheckboxListTile(
                controlAffinity: ListTileControlAffinity.leading,
                title: Text(checklist[index]['title'], style: AppTextStyles.bodyText),
                value: checklist[index]['checked'],
                activeColor: AppColors.primary,
                onChanged: (val) {
                  setState(() => checklist[index]['checked'] = val);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
