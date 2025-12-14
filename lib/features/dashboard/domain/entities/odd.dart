/// Represents a single betting odd with a label/value.
class Odd {
  final String label;
  final double value;
  const Odd({required this.label, required this.value});

  factory Odd.fromJson(Map<String, dynamic> json) {
    return Odd(
      label: json['label'] as String,
      value: (json['value'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'label': label,
        'value': value,
      };

  Odd copyWith({String? label, double? value}) {
    return Odd(
      label: label ?? this.label,
      value: value ?? this.value,
    );
  }
}
