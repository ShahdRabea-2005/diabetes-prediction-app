import 'package:flutter/material.dart';
import '../models/patient_data.dart';
import '../services/prediction_service.dart';
import '../theme/app_theme.dart';
import '../widgets/form_row.dart';
import '../widgets/header.dart';
import '../widgets/primary_button.dart';
import '../widgets/toggle_chips.dart';
import 'result_screen.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});
  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _key = GlobalKey<FormState>();
  final _age = TextEditingController();
  final _height = TextEditingController();
  final _weight = TextEditingController();
  final _hba1c = TextEditingController();
  final _glucose = TextEditingController();
  String _gender = 'Female';
  String _hyper = 'No';
  String _heart = 'No';
  String? _smoking;
  bool _loading = false;

  static const smokingOptions = [
    'never',
    'former',
    'current',
    'not current',
    'ever',
    'No Info',
  ];

  @override
  void dispose() {
    _age.dispose();
    _height.dispose();
    _weight.dispose();
    _hba1c.dispose();
    _glucose.dispose();
    super.dispose();
  }

  String? _num(String? v, double min, double max) {
    final n = double.tryParse(v ?? '');
    if (n == null) return 'Required';
    if (n < min || n > max) return '$min - $max';
    return null;
  }

  double? get _bmiValue {
    final h = double.tryParse(_height.text);
    final w = double.tryParse(_weight.text);
    if (h == null || w == null || h <= 0) return null;
    return w / ((h / 100) * (h / 100));
  }

  Future<void> _predict() async {
    if (!_key.currentState!.validate()) return;
    if (_smoking == null) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select smoking history')));
      return;
    }
    setState(() => _loading = true);
    final data = PatientData(
      gender: _gender,
      age: int.parse(_age.text),
      hypertension: _hyper == 'Yes',
      heartDisease: _heart == 'Yes',
      smokingHistory: _smoking!,
      bmi: _bmiValue!,
      hba1c: double.parse(_hba1c.text),
      bloodGlucose: double.parse(_glucose.text),
    );
    final hasDiabetes = await PredictionService.predict(data);
    if (!mounted) return;
    setState(() => _loading = false);
    Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => ResultScreen(hasDiabetes: hasDiabetes)));
  }

  Widget _field(TextEditingController c, String hint, double min, double max,
          {ValueChanged<String>? onChanged}) =>
      TextFormField(
        controller: c,
        onChanged: onChanged,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(hintText: hint),
        validator: (v) => _num(v, min, max),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AppHeader(subtitle: 'Check your risk using AI'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24)),
                child: Form(
                  key: _key,
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                            color: AppColors.light,
                            borderRadius: BorderRadius.circular(14)),
                        child: const Row(children: [
                          Icon(Icons.assignment, color: AppColors.primary),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text('Enter Your Health Information',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: AppColors.text)),
                          ),
                        ]),
                      ),
                      FormRow(
                        icon: Icons.wc,
                        label: 'Gender',
                        child: ToggleChips(
                            options: const ['Female', 'Male'],
                            value: _gender,
                            onChanged: (v) => setState(() => _gender = v)),
                      ),
                      FormRow(
                        icon: Icons.calendar_month,
                        label: 'Age (years)',
                        child: _field(_age, 'e.g. 35', 1, 120),
                      ),
                      FormRow(
                        icon: Icons.water_drop_outlined,
                        label: 'Hypertension',
                        child: ToggleChips(
                            options: const ['Yes', 'No'],
                            value: _hyper,
                            onChanged: (v) => setState(() => _hyper = v)),
                      ),
                      FormRow(
                        icon: Icons.monitor_heart_outlined,
                        label: 'Heart Disease',
                        child: ToggleChips(
                            options: const ['Yes', 'No'],
                            value: _heart,
                            onChanged: (v) => setState(() => _heart = v)),
                      ),
                      FormRow(
                        icon: Icons.smoking_rooms,
                        label: 'Smoking History',
                        child: DropdownButtonFormField<String>(
                          value: _smoking,
                          isExpanded: true,
                          hint: const Text('Select...'),
                          items: smokingOptions
                              .map((s) =>
                                  DropdownMenuItem(value: s, child: Text(s)))
                              .toList(),
                          onChanged: (v) => setState(() => _smoking = v),
                        ),
                      ),
                      FormRow(
                        icon: Icons.height,
                        label: 'Height (cm)',
                        child: _field(_height, 'e.g. 170', 100, 250,
                            onChanged: (_) => setState(() {})),
                      ),
                      FormRow(
                        icon: Icons.monitor_weight_outlined,
                        label: 'Weight (kg)',
                        child: _field(_weight, 'e.g. 70', 20, 300,
                            onChanged: (_) => setState(() {})),
                      ),
                      FormRow(
                        icon: Icons.accessibility_new,
                        label: 'BMI (auto)',
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 16),
                          decoration: BoxDecoration(
                              color: AppColors.light,
                              borderRadius: BorderRadius.circular(14)),
                          child: Text(
                              _bmiValue == null
                                  ? '--'
                                  : _bmiValue!.toStringAsFixed(1),
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: AppColors.primary)),
                        ),
                      ),
                      FormRow(
                        icon: Icons.bloodtype_outlined,
                        label: 'HbA1c Level (%)',
                        child: _field(_hba1c, 'e.g. 6.5', 3, 15),
                      ),
                      FormRow(
                        icon: Icons.science_outlined,
                        label: 'Blood Glucose\nLevel (mg/dL)',
                        child: _field(_glucose, 'e.g. 120', 40, 500),
                      ),
                      const SizedBox(height: 14),
                      PrimaryButton(
                          text: 'Predict',
                          icon: Icons.auto_fix_high,
                          loading: _loading,
                          onPressed: _predict),
                    ],
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.verified_user, color: AppColors.primary),
                  SizedBox(width: 8),
                  Flexible(
                    child: Text('Your health matters',
                        style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
