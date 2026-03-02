import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/theme/text_styles.dart';

class PlanSafeTripSection extends StatefulWidget {
  const PlanSafeTripSection({super.key});

  @override
  State<PlanSafeTripSection> createState() => _PlanSafeTripSectionState();
}

class _PlanSafeTripSectionState extends State<PlanSafeTripSection> {
  String? destination;
  String? purpose;
  DateTime? startDate;
  DateTime? endDate;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Plan a Safe Trip', style: AppTextStyles.subTitle),
            const SizedBox(height: 24),
            _buildDropdown(
                'Destination Country', Icons.public_outlined, ['Brazil', 'Congo', 'Vietnam', 'USA', 'Thailand']),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildDatePicker('Start Date', startDate, (d) => setState(() => startDate = d))),
                const SizedBox(width: 16),
                Expanded(child: _buildDatePicker('End Date', endDate, (d) => setState(() => endDate = d))),
              ],
            ),
            const SizedBox(height: 16),
            _buildDropdown('Trip Purpose', Icons.category_outlined, ['Tourism', 'Business', 'Education', 'Medical']),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {},
              child: const Text('GENERATE TRAVEL PLAN'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown(String label, IconData icon, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textHeading)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: AppColors.primary, size: 20),
            hintText: 'Select...',
          ),
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: (val) {},
        ),
      ],
    );
  }

  Widget _buildDatePicker(String label, DateTime? date, Function(DateTime) onPicked) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textHeading)),
        const SizedBox(height: 8),
        InkWell(
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: date ?? DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 365)),
            );
            if (picked != null) onPicked(picked);
          },
          child: InputDecorator(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.calendar_today_outlined, color: AppColors.primary, size: 20),
            ),
            child: Text(
              date == null ? 'Date' : '${date.toLocal()}'.split(' ')[0],
              style: const TextStyle(fontSize: 14),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    );
  }
}
