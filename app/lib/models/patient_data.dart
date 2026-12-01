class PatientData {
  final String gender; // 'Female' | 'Male'
  final int age;
  final bool hypertension;
  final bool heartDisease;
  final String smokingHistory;
  final double bmi;
  final double hba1c;
  final double bloodGlucose;

  const PatientData({
    required this.gender,
    required this.age,
    required this.hypertension,
    required this.heartDisease,
    required this.smokingHistory,
    required this.bmi,
    required this.hba1c,
    required this.bloodGlucose,
  });

  /// JSON sent to the model API. Adjust key names to match the model.
  Map<String, dynamic> toJson() => {
        'gender': gender,
        'age': age,
        'hypertension': hypertension ? 1 : 0,
        'heart_disease': heartDisease ? 1 : 0,
        'smoking_history': smokingHistory,
        'bmi': bmi,
        'HbA1c_level': hba1c,
        'blood_glucose_level': bloodGlucose,
      };
}
