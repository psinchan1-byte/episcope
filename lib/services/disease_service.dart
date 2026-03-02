import '../models/disease_model.dart';
import 'api_service.dart';
import '../core/constants/api_constants.dart';

class DiseaseService {
  final ApiService _apiService = ApiService();

  Future<List<DiseaseModel>> fetchActivePathogens() async {
    final response = await _apiService.get(ApiConstants.diseasesEndpoint);
    final List list = response['diseases'];
    return list.map((item) => DiseaseModel.fromJson(item)).toList();
  }

  Future<DiseaseModel> getDiseaseDetails(String id) async {
    final response = await _apiService.get('${ApiConstants.diseasesEndpoint}/$id');
    return DiseaseModel.fromJson(response['disease']);
  }
}
