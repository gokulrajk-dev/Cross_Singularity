import 'package:singularity/all_models/Student.dart';

class StudentFaceRecognizer {
  final int? id;
  final Student? student;
  final String? faceImage;
  final List<dynamic>? faceEmbedding;
  final String? ModelName;
  final double? confidenceScore;
  final bool? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const StudentFaceRecognizer(
      {this.id,
      this.student,
      this.faceImage,
      this.faceEmbedding,
      this.ModelName,
      this.confidenceScore,
      this.isActive,
      this.createdAt,
      this.updatedAt});

  factory StudentFaceRecognizer.fromJson(Map<String, dynamic> j) =>
      StudentFaceRecognizer(
          id: j['id'] ?? 0,
          student: j['student'] is Map
              ? Student.fromJson(Map<String, dynamic>.from(j['student']))
              : null,
          faceImage: j['face_image']?.toString(),
          faceEmbedding: j['face_embedding'] is List
              ? List<dynamic>.from(j['face_embedding'])
              : null,
          ModelName: j['model_name']?.toString(),
          confidenceScore: j['confidence_score'] is num
              ? (j['confidence_score'] as num).toDouble()
              : null,
          isActive: j['is_active'] is bool ? j['is_active'] : null,
          createdAt: j['created_at'] == null
              ? null
              : DateTime.tryParse(j['created_at'].toString()),
          updatedAt: j['updated_at'] == null
              ? null
              : DateTime.tryParse(j['updated_at'].toString()));

  Map<String, dynamic> toJson() => {
        'id': id,
        'student': student?.toJson(),
        'face_image': faceImage,
        'face_embedding': faceEmbedding,
        'model_name': ModelName,
        'confidence_score': confidenceScore,
        'is_active': isActive,
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String()
      };
}
