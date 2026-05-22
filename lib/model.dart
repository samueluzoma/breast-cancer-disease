class PredictionRequest {
  final List<double> features;

  PredictionRequest({required this.features});

  Map<String, dynamic> toJson() => {'features': features};
}

class PredictionResponse {
  final String prediction;
  final String confidence;
  final int classId;
  final String status;

  PredictionResponse({
    required this.prediction,
    required this.confidence,
    required this.classId,
    required this.status,
  });

  factory PredictionResponse.fromJson(Map<String, dynamic> json) {
    return PredictionResponse(
      prediction: json['prediction'] ?? 'Unknown',
      confidence: json['confidence'] ?? '0%',
      classId: json['class_id'] ?? 0,
      status: json['status'] ?? 'error',
    );
  }
}