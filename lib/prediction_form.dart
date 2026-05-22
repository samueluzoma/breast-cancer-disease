
import 'package:flutter/material.dart';
import 'service.dart';
import 'model.dart';

class PredictionForm extends StatefulWidget {
  @override
  _PredictionFormState createState() => _PredictionFormState();
}

class _PredictionFormState extends State<PredictionForm> {
  final _service = PredictionService();
  
  // Feature names paired with example values from the dataset to guide the user
  final List<Map<String, String>> _clinicalFeatures = [
    {"label": "Mean Radius", "hint": "e.g., 14.12"},
    {"label": "Mean Texture", "hint": "e.g., 19.29"},
    {"label": "Mean Perimeter", "hint": "e.g., 91.40"},
    {"label": "Mean Area", "hint": "e.g., 654.8"},
    {"label": "Mean Smoothness", "hint": "e.g., 0.096"},
    {"label": "Mean Compactness", "hint": "e.g., 0.104"},
    {"label": "Mean Concavity", "hint": "e.g., 0.088"},
    {"label": "Mean Concave Points", "hint": "e.g., 0.048"},
    {"label": "Mean Symmetry", "hint": "e.g., 0.181"},
    {"label": "Mean Fractal Dimension", "hint": "e.g., 0.062"},
    {"label": "Radius SE (Std Error)", "hint": "e.g., 0.405"},
    {"label": "Texture SE", "hint": "e.g., 1.216"},
    {"label": "Perimeter SE", "hint": "e.g., 2.866"},
    {"label": "Area SE", "hint": "e.g., 40.33"},
    {"label": "Smoothness SE", "hint": "e.g., 0.007"},
    {"label": "Compactness SE", "hint": "e.g., 0.025"},
    {"label": "Concavity SE", "hint": "e.g., 0.031"},
    {"label": "Concave Points SE", "hint": "e.g., 0.011"},
    {"label": "Symmetry SE", "hint": "e.g., 0.020"},
    {"label": "Fractal Dimension SE", "hint": "e.g., 0.003"},
    {"label": "Worst Radius", "hint": "e.g., 16.27"},
    {"label": "Worst Texture", "hint": "e.g., 25.67"},
    {"label": "Worst Perimeter", "hint": "e.g., 107.26"},
    {"label": "Worst Area", "hint": "e.g., 880.5"},
    {"label": "Worst Smoothness", "hint": "e.g., 0.132"},
    {"label": "Worst Compactness", "hint": "e.g., 0.254"},
    {"label": "Worst Concavity", "hint": "e.g., 0.272"},
    {"label": "Worst Concave Points", "hint": "e.g., 0.114"},
    {"label": "Worst Symmetry", "hint": "e.g., 0.290"},
    {"label": "Worst Fractal Dimension", "hint": "e.g., 0.083"},
  ];

  late List<TextEditingController> _controllers;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(30, (i) => TextEditingController());
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _handlePrediction() async {
    if (_controllers.any((c) => c.text.isEmpty)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("All clinical parameters are required for a precise diagnosis.")),
      );
      return;
    }

    setState(() => _isLoading = true);
    
    try {
      List<double> featureValues = _controllers
          .map((c) => double.tryParse(c.text) ?? 0.0)
          .toList();

      final result = await _service.getDiagnosis(featureValues);
      _showResultDialog(result);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error connecting to diagnostic engine: $e")),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showResultDialog(PredictionResponse result) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            CircleAvatar(
              radius: 40,
              backgroundColor: result.classId == 1 ? Colors.red.shade50 : Colors.green.shade50,
              child: Icon(
                result.classId == 1 ? Icons.warning_rounded : Icons.verified_user_rounded,
                size: 50,
                color: result.classId == 1 ? Colors.red : Colors.green,
              ),
            ),
            const SizedBox(height: 20),
            const Text("AI DIAGNOSIS", style: TextStyle(letterSpacing: 1.2, color: Colors.grey)),
            Text(
              result.prediction.toUpperCase(),
              style: TextStyle(
                fontSize: 26, 
                fontWeight: FontWeight.bold,
                color: result.classId == 1 ? Colors.red : Colors.green,
              ),
            ),
            const SizedBox(height: 10),
            Text("Confidence: ${result.confidence}", style: const TextStyle(fontSize: 16)),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 15),
              child: Divider(),
            ),
            const Text(
              "This result is generated based on morphological cell features. Please consult an oncologist for clinical validation.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, color: Colors.black54),
            ),
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              child: const Text("DONE", style: TextStyle(color: Colors.white)),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Intelligent Cancer Classifier"),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 0,
      ),
      body: Stack(
        children: [
          ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 100),
            itemCount: _clinicalFeatures.length,
            itemBuilder: (context, index) {
              return Card(
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.grey.shade200),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: TextFormField(
                    controller: _controllers[index],
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: _clinicalFeatures[index]['label'],
                      hintText: _clinicalFeatures[index]['hint'],
                      hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
                      border: InputBorder.none,
                      prefixIcon: const Icon(Icons.biotech, color: Colors.teal, size: 20),
                    ),
                  ),
                ),
              );
            },
          ),
          if (_isLoading)
            const Center(child: CircularProgressIndicator()),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            minimumSize: const Size.fromHeight(55),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          onPressed: _isLoading ? null : _handlePrediction,
          child: const Text(
            "ANALYZE FEATURES",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),
    );
  }
}