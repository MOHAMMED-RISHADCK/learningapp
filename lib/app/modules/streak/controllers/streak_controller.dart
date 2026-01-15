import 'package:get/get.dart';
import '../../../data/services/api_service.dart';
import '../../../data/models/streak_model.dart'; // Ensure this import manages the new model

class StreakController extends GetxController {
  final ApiService _apiService = ApiService();
  var streakData = Rxn<StreakData>();
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchStreakData();
  }

  void fetchStreakData() async {
    try {
      isLoading.value = true;
      // Simulate API call with the provided JSON data
      await Future.delayed(const Duration(milliseconds: 500));

      final Map<String, dynamic> mockResponse = {
        "current_day": 5,
        "total_days": 8,
        "days": [
          {
            "id": 1,
            "day_number": 1,
            "label": "Day 1",
            "is_completed": true,
            "is_current": false,
            "topic": {
              "title": "Today's Topic",
              "modules": [
                {"name": "Core Module", "description": "Core Module"},
                {"name": "Advanced Module", "description": "Advanced Module"},
              ],
            },
          },
          {
            "id": 2,
            "day_number": 2,
            "label": "Day 2",
            "is_completed": true,
            "is_current": false,
            "topic": {
              "title": "Today's Topic",
              "modules": [
                {"name": "Core Module", "description": "Core Module"},
                {"name": "Advanced Module", "description": "Advanced Module"},
              ],
            },
          },
          {
            "id": 3,
            "day_number": 3,
            "label": "Day 3",
            "is_completed": true,
            "is_current": false,
            "topic": {
              "title": "Today's Topic",
              "modules": [
                {"name": "Core Module", "description": "Core Module"},
                {"name": "Advanced Module", "description": "Advanced Module"},
              ],
            },
          },
          {
            "id": 4,
            "day_number": 4,
            "label": "Day 4",
            "is_completed": true,
            "is_current": false,
            "topic": {
              "title": "Today's Topic",
              "modules": [
                {"name": "Core Module", "description": "Core Module"},
                {"name": "Advanced Module", "description": "Advanced Module"},
              ],
            },
          },
          {
            "id": 5,
            "day_number": 5,
            "label": "Day 5",
            "is_completed": false,
            "is_current": true,
            "topic": {
              "title": "Today's Topic",
              "modules": [
                {"name": "Core Module", "description": "Core Module"},
                {"name": "Advanced Module", "description": "Advanced Module"},
              ],
            },
          },
          {
            "id": 6,
            "day_number": 6,
            "label": "Day 6",
            "is_completed": false,
            "is_current": false,
            "topic": {
              "title": "Today's Topic",
              "modules": [
                {"name": "Core Module", "description": "Core Module"},
                {"name": "Advanced Module", "description": "Advanced Module"},
              ],
            },
          },
          {
            "id": 7,
            "day_number": 7,
            "label": "Day 7",
            "is_completed": false,
            "is_current": false,
            "topic": {
              "title": "Today's Topic",
              "modules": [
                {"name": "Core Module", "description": "Core Module"},
                {"name": "Advanced Module", "description": "Advanced Module"},
              ],
            },
          },
          {
            "id": 8,
            "day_number": 8,
            "label": "Day 8",
            "is_completed": false,
            "is_current": false,
            "topic": {
              "title": "Today's Topic",
              "modules": [
                {"name": "Core Module", "description": "Core Module"},
                {"name": "Advanced Module", "description": "Advanced Module"},
              ],
            },
          },
        ],
      };

      streakData.value = StreakData.fromJson(mockResponse);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load streak data');
    } finally {
      isLoading.value = false;
    }
  }
}
