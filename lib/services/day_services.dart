import 'dart:convert';
import 'dart:developer';
import 'package:get_storage/get_storage.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../utils/const.dart';

class DayService {
  final GetStorage box = GetStorage();
  RxList<Map<String, dynamic>> detailsList = <Map<String, dynamic>>[].obs;
  Future<void> getSpecificDay(String dayId) async {
    final token = box.read('authToken');

    try {
      final response = await http.get(
        Uri.parse('$server_url/user/days/$dayId'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        log(responseBody.toString(), name: 'Fetched Day Details Response');

        detailsList.clear();
        final dayData = responseBody['data']['day'];
        detailsList.add(dayData);
      } else {
        log('Failed to fetch specific day: ${response.body}');
        // showCustomSnackbar(
        //   'Error',
        //   'Failed to fetch specific day: ${response.body}',
        // );
      }
    } catch (e) {
      log('Error fetching day details: $e');
      // showCustomSnackbar(
      //   'Error',
      //   'Something went wrong: $e',
      // );
    }
  }

  Future<Map<String, dynamic>?> addDay({
    required DateTime date,
    required int dayStatus,
    required List<String> emotions,
    required String sleep,
    String? notes,
    required List<String> social,
  }) async {
    final token = box.read('authToken');

    try {
      final response = await http.post(
        Uri.parse('$server_url/user/days/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'date': date.toIso8601String(),
          'dayStatus': dayStatus,
          'emotions': emotions,
          'sleep': sleep,
          'notes': notes ?? '',
          'social': social,
        }),
      );

      if (response.statusCode == 201) {
        final responseBody = jsonDecode(response.body);
        // showCustomSnackbar('Success', responseBody['message'],
        //     backgroundColor: kSecondaryColor);
        log(responseBody.toString(), name: 'Day Added Response');
        return responseBody['data']['day'];
      } else {
        log('Failed to add day: ${response.body}');
        // showCustomSnackbar(
        //   'Error',
        //   'Day with given date already exists',
        // );
        return null;
      }
    } catch (e) {
      log('Something went wrong: $e');
      // showCustomSnackbar(
      //   'Error',
      //   'Something went wrong: $e',
      // );
      return null;
    }
  }

  Future<List<Map<String, dynamic>>?> fetchDays() async {
    final token = box.read('authToken');

    try {
      final response = await http.get(
        Uri.parse('$server_url/user/days/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        log(responseBody.toString(), name: 'Fetched Days Response');
        final List<dynamic> days = responseBody['data']['days'];

        return days.map((day) {
          return {
            'id': day['_id'],
            'date': day['date'],
            'emotions': day['emotions'],
            'sleep': day['sleep'],
            'notes': day['notes'] ?? '',
            'social': day['social'],
            'mood': day['mood'],
          };
        }).toList();
      } else {
        log('Failed to fetch days: ${response.body}');
        // showCustomSnackbar(
        //   'Error',
        //   'Failed to fetch days: ${response.body}',
        // );
      }
    } catch (e) {
      log('Something went wrong: $e');
      // showCustomSnackbar(
      //   'Error',
      //   'Something went wrong: $e',
      // );
    }

    return null;
  }

  Future<void> editDay({
    required String id,
    required String date,
    required int dayStatus,
    required List<String> emotions,
    required String sleep,
    required String notes,
    required List<String> social,
  }) async {
    final token = box.read('authToken');
    final url = Uri.parse('$server_url/user/days/$id');
    final response = await http.put(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'date': date,
        'dayStatus': dayStatus,
        'emotions': emotions,
        'sleep': sleep,
        'notes': notes,
        'social': social,
      }),
    );

    if (response.statusCode == 200) {
      log('Updated successfully');
      // showCustomSnackbar('Success', 'Daily log has been updated successfully!!',
      //     backgroundColor: kSecondaryColor);
      Get.close(1);
    } else {
      // showCustomSnackbar('Error', 'Failed to update day: ${response.body}');
      throw Exception('Failed to update day: ${response.body}');
    }
  }

  Future<Map<String, dynamic>?> getMonthlyAnalytics({
  required int year,
  required int month,
}) async {
    final token = box.read('authToken');

    try {
      final response = await http.get(
        // Uri.parse('$server_url/user/monthly-record'),
        Uri.parse('$server_url/user/monthly-record?year=$year&month=$month'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        log(responseBody.toString(), name: 'Monthly Data Response');
        return responseBody['data'];
      } else {
        log('Failed to fetch monthly data: ${response.body}');
        
      }
    } catch (e) {
      log('Something went wrong: $e');
    
    }

    return null;
  }

  Future<List<Map<String, dynamic>>?> getAnnualAnalytics() async {
    final token = box.read('authToken');

    try {
      final response = await http.get(
        Uri.parse('$server_url/user/annually-record/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        log(responseBody.toString(), name: 'Annual Data Response');
        return List<Map<String, dynamic>>.from(responseBody['data']);
      } else {
        log('Failed to fetch annual data: ${response.body}');
      }
    } catch (e) {
      log('Something went wrong: $e');
    }

    return null;
  }
}
