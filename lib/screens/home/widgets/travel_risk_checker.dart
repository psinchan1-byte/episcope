import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/theme/text_styles.dart';

class TravelRiskChecker extends StatefulWidget {
  const TravelRiskChecker({super.key});

  @override
  State<TravelRiskChecker> createState() => _TravelRiskCheckerState();
}

class _TravelRiskCheckerState extends State<TravelRiskChecker> {
  String? fromCountry;
  String? toCountry;
  DateTime? travelDate;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Travel Risk Checker', style: AppTextStyles.subTitle),
            const SizedBox(height: 8),
            const Text(
              'Validate safety protocols and infection risks for inter-jurisdictional transit.',
              style: AppTextStyles.bodyText,
            ),
            const SizedBox(height: 24),
            _buildDropdown('Origin Country', Icons.flight_takeoff),
            const SizedBox(height: 16),
            _buildDropdown('Destination Country', Icons.flight_land),
            const SizedBox(height: 16),
            _buildDatePicker(),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                // Future implementation for travel risk lookup
              },
              child: const Text('CHECK TRAVEL RISK'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown(String label, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textHeading)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: AppColors.primary, size: 20),
            hintText: 'Select a country',
          ),
          items: const [
            DropdownMenuItem(value: 'USA', child: Text('United States')),
            DropdownMenuItem(value: 'CHN', child: Text('China')),
            DropdownMenuItem(value: 'BRA', child: Text('Brazil')),
            DropdownMenuItem(value: 'COG', child: Text('DR Congo')),
          ],
          onChanged: (val) {},
        ),
      ],
    );
  }

  Widget _buildDatePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Travel Date', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textHeading)),
        const SizedBox(height: 8),
        InkWell(
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 365)),
            );
            if (picked != null) setState(() => travelDate = picked);
          },
          child: InputDecorator(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.calendar_today_outlined, color: AppColors.primary, size: 20),
            ),
            child: Text(
              travelDate == null ? 'Select Date' : '${travelDate!.toLocal()}'.split(' ')[0],
              style: const TextStyle(color: AppColors.textHeading, fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }
}
