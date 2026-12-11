// import 'dart:convert';
// import 'dart:io';
// import 'package:http/http.dart' as http;

// class ApiServices {
//   final String baseURL = 'https://my-notes-psi-snowy.vercel.app/api';

//   // get notes

//   Future<List<dynamic>> getNotesData() async {
//     try {
//       final res = await http.get(Uri.parse('$baseURL/getNotes'));

//       if (res.statusCode == 200) {
//         final decoded = jsonDecode(res.body);

//         return decoded["data"];
//       } else {
//         throw Exception("Failed to load Notes data: ${res.statusCode}");
//       }
//     } catch (e) {
//       throw Exception("Error : $e");
//     }
//   }

//   Future<List<dynamic>> getNotesDataList() async {
//     try {
//       final res = await http.get(Uri.parse('$baseURL/getNotes-list'));

//       if (res.statusCode == 200) {
//         final decoded = jsonDecode(res.body);

//         return decoded["data"];
//       } else {
//         throw Exception("Failed to load Notes data: ${res.statusCode}");
//       }
//     } catch (e) {
//       throw Exception("Error : $e");
//     }
//   }

// // Update Notes Layout
// Future<Map<String, dynamic>> updateNotesLayoutAPI({
//   required int notesId,
//   required Map<String, dynamic> layout,
// }) async {
//   try {
//     final Uri uri = Uri.parse(
//       "$baseURL/notes/$notesId/layout",
//     );

//     final response = await http.put(
//       uri,
//       headers: {
//         "Content-Type": "application/json",
//       },
//       body: jsonEncode({
//         "layout": layout,
//       }),
//     );

//     print("UPDATE LAYOUT STATUS: ${response.statusCode}");
//     print("UPDATE LAYOUT RESPONSE: ${response.body}");

//     if (response.statusCode >= 200 &&
//         response.statusCode < 300) {
//       final dynamic decodedData =
//           jsonDecode(response.body);

//       return Map<String, dynamic>.from(decodedData);
//     }

//     String errorMessage;

//     try {
//       final dynamic decodedError =
//           jsonDecode(response.body);

//       errorMessage =
//           decodedError["message"]?.toString() ??
//               "Failed to update note layout";
//     } catch (e) {
//       errorMessage = response.body.isNotEmpty
//           ? response.body
//           : "Server error occurred";
//     }

//     throw Exception(
//       "Error ${response.statusCode}: $errorMessage",
//     );
//   } catch (e) {
//     throw Exception(
//       "Update layout error: $e",
//     );
//   }
// }

//   // login
//   Future<Map<String, dynamic>> loginApi(String email, String password) async {
//     try {
//       final res = await http.post(
//         Uri.parse('$baseURL/login'),

//         headers: {'Content-Type': 'application/json'},

//         body: jsonEncode({'email': email, 'password': password}),
//       );

//       if (res.statusCode == 200) {
//         final decoded = jsonDecode(res.body);

//         return decoded;
//       } else {
//         throw Exception('Login failed: ${res.statusCode}');
//       }
//     } catch (e) {
//       throw Exception('Login error: $e');
//     }
//   }

//   // Register
//   Future<Map<String, dynamic>> RegisterAPI(
//     String firstname,
//     String lastname,
//     String email,
//     String password,
//   ) async {
//     try {
//       final res = await http.post(
//         Uri.parse('$baseURL/register'),
//         headers: {'Content-Type': 'application/json'},
//         body: jsonEncode({
//           'firstname': firstname,
//           'lastname': lastname,
//           'email': email,
//           'password': password,
//         }),
//       );

//       print("Register Status: ${res.statusCode}");
//       print("Register Response: ${res.body}");

//       if (res.statusCode == 200 || res.statusCode == 201) {
//         final decoded = jsonDecode(res.body);
//         return decoded;
//       } else {
//         throw Exception('Register failed: ${res.statusCode}\n${res.body}');
//       }
//     } catch (e) {
//       throw Exception('Register error: $e');
//     }
//   }

// // // Add Topic
// // Future<Map<String, dynamic>> addTopicAPI(
// //   String name,
// //   String description,
// //   String coverImage,
// //   String status,
// // ) async {
// //   try {
// //     final res = await http.post(
// //       Uri.parse('$baseURL/topics'),
// //       headers: {
// //         'Content-Type': 'application/json',
// //       },
// //       body: jsonEncode({
// //         'name': name,
// //         'description': description,
// //         'coverImage': coverImage,
// //         'status': status,
// //       }),
// //     );

// //     print("Topic Status: ${res.statusCode}");
// //     print("Topic Response: ${res.body}");

// //     if (res.statusCode == 200 || res.statusCode == 201) {
// //       final decoded = jsonDecode(res.body);

// //       return decoded;
// //     } else {
// //       throw Exception(
// //         'Topic add failed: ${res.statusCode}\n${res.body}',
// //       );
// //     }
// //   } catch (e) {
// //     throw Exception("Error: $e");
// //   }
// // }

// Future<Map<String, dynamic>> addTopicAPI({
//   required String name,
//   required String description,
//   required String status,
//   String? imageUrl,
//   File? imageFile,
// }) async {
//   final uri = Uri.parse("$baseURL/topics");

//   final request = http.MultipartRequest(
//     "POST",
//     uri,
//   );

//   request.fields["name"] = name;
//   request.fields["description"] = description;
//   request.fields["status"] = status.toLowerCase();

//   // URL option
//   if (imageFile == null &&
//       imageUrl != null &&
//       imageUrl.trim().isNotEmpty) {
//     request.fields["coverImageUrl"] = imageUrl.trim();
//   }

//   // Gallery file option
//   if (imageFile != null) {
//     request.files.add(
//       await http.MultipartFile.fromPath(
//         "coverImage",
//         imageFile.path,
//       ),
//     );
//   }

//   final streamedResponse = await request.send();

//   final response = await http.Response.fromStream(
//     streamedResponse,
//   );

//   // Debugging
//   print("STATUS CODE: ${response.statusCode}");
//   print("RESPONSE BODY: ${response.body}");

//   // Success response
//   if (response.statusCode >= 200 &&
//       response.statusCode < 300) {
//     try {
//       final data = jsonDecode(response.body);

//       return Map<String, dynamic>.from(data);
//     } catch (e) {
//       throw Exception(
//         "Invalid JSON response: ${response.body}",
//       );
//     }
//   }

//   // Error response
//   String errorMessage;

//   try {
//     final errorData = jsonDecode(response.body);

//     errorMessage = errorData["message"]?.toString() ??
//         "Failed to add topic";
//   } catch (e) {
//     errorMessage = response.body.isNotEmpty
//         ? response.body
//         : "Server error occurred";
//   }

//   throw Exception(
//     "Error ${response.statusCode}: $errorMessage",
//   );
// }

//   // getTopic

//   Future<List<dynamic>> getTopicsAPI() async {
//     try {
//       final res = await http.get(Uri.parse('$baseURL/getTopic'));

//       if (res.statusCode == 200) {
//         final decoded = jsonDecode(res.body);
//         return decoded["data"];
//       } else {
//         throw Exception("Failed to load Topics data: ${res.statusCode}");
//       }
//     } catch (e) {
//       throw Exception("Error: $e");
//     }
//   }

//   // get User

//   Future<List<dynamic>> getUserAPI() async {
//     try {
//       final res = await http.get(Uri.parse('$baseURL/user'));

//       if (res.statusCode == 200) {
//         final decoded = jsonDecode(res.body);
//         return decoded["data"];
//       } else {
//         throw Exception("Failed to load Usre data: ${res.statusCode}");
//       }
//     } catch (e) {
//       throw Exception("Error: $e");
//     }
//   }

//   // add notes

//   // // Add Notes API
//   // Future<Map<String, dynamic>> addNotesAPI({
//   //   required String title,
//   //   required String subtitle,
//   //   required String content,
//   //   required int topicId,
//   //   required String status,
//   //   List<File> images = const [],
//   // }) async {
//   //   final Uri uri = Uri.parse("$baseURL/notes");

//   //   final http.MultipartRequest request =
//   //       http.MultipartRequest(
//   //     "POST",
//   //     uri,
//   //   );

//   //   // Text fields
//   //   request.fields["title"] = title;
//   //   request.fields["subtitle"] = subtitle;
//   //   request.fields["content"] = content;
//   //   request.fields["topicId"] = topicId.toString();
//   //   request.fields["status"] = status.toLowerCase();

//   //   // Multiple images
//   //   for (final File image in images) {
//   //     request.files.add(
//   //       await http.MultipartFile.fromPath(
//   //         "images",
//   //         image.path,
//   //       ),
//   //     );
//   //   }

//   //   final streamedResponse = await request.send();

//   //   final http.Response response =
//   //       await http.Response.fromStream(
//   //     streamedResponse,
//   //   );

//   //   print("STATUS CODE: ${response.statusCode}");
//   //   print("RESPONSE BODY: ${response.body}");

//   //   if (response.statusCode >= 200 &&
//   //       response.statusCode < 300) {
//   //     try {
//   //       final dynamic decodedData =
//   //           jsonDecode(response.body);

//   //       return Map<String, dynamic>.from(decodedData);
//   //     } catch (error) {
//   //       throw Exception(
//   //         "Invalid JSON response: ${response.body}",
//   //       );
//   //     }
//   //   }

//   //   String errorMessage;

//   //   try {
//   //     final dynamic decodedError =
//   //         jsonDecode(response.body);

//   //     errorMessage =
//   //         decodedError["message"]?.toString() ??
//   //             "Failed to create note";
//   //   } catch (error) {
//   //     errorMessage = response.body.isNotEmpty
//   //         ? response.body
//   //         : "Server error occurred";
//   //   }

//   //   throw Exception(
//   //     "Error ${response.statusCode}: $errorMessage",
//   //   );
//   // }

// // // Add Notes API
// // Future<Map<String, dynamic>> addNotesAPI({
// //   required String title,
// //   required String subtitle,
// //   required String content,
// //   required int topicid,
// //   required String status,
// //   List<File> images = const [],
// //   List<String> imageUrls = const []
// //   ,
// // }) async {
// //   final Uri uri = Uri.parse("$baseURL/notes");

// //   final http.MultipartRequest request = http.MultipartRequest(
// //     "POST",
// //     uri,
// //   );

// //   // Text fields
// //   request.fields["title"] = title;
// //   request.fields["subtitle"] = subtitle;
// //   request.fields["content"] = content;
// //   request.fields["topicid"] = topicid.toString();
// //   request.fields["status"] = status.toLowerCase();

// //   // Image URLs send as JSON string
// //   if (imageUrls.isNotEmpty) {
// //     request.fields["imageUrls"] = jsonEncode(imageUrls);
// //   }

// //   // Multiple gallery images
// //   for (final File image in images) {
// //     request.files.add(
// //       await http.MultipartFile.fromPath(
// //         "images",
// //         image.path,
// //       ),
// //     );
// //   }

// //   final streamedResponse = await request.send();

// //   final http.Response response = await http.Response.fromStream(
// //     streamedResponse,
// //   );

// //   print("STATUS CODE: ${response.statusCode}");
// //   print("RESPONSE BODY: ${response.body}");

// //   if (response.statusCode >= 200 &&
// //       response.statusCode < 300) {
// //     try {
// //       final dynamic decodedData = jsonDecode(response.body);

// //       return Map<String, dynamic>.from(decodedData);
// //     } catch (error) {
// //       throw Exception(
// //         "Invalid JSON response: ${response.body}",
// //       );
// //     }
// //   }

// //   String errorMessage;

// //   try {
// //     final dynamic decodedError = jsonDecode(response.body);

// //     errorMessage = decodedError["message"]?.toString() ??
// //         "Failed to create note";
// //   } catch (error) {
// //     errorMessage = response.body.isNotEmpty
// //         ? response.body
// //         : "Server error occurred";
// //   }

// //   throw Exception(
// //     "Error ${response.statusCode}: $errorMessage",
// //   );
// // }

// // create notes

// // Add Notes API
// Future<Map<String, dynamic>> addNotesAPI({
//   required String title,
//   required int topicid,
//   required String status,

//   required List<Map<String, dynamic>> subtitles,
//   required List<Map<String, dynamic>> contents,
//   required List<Map<String, dynamic>> images,
//   required List<Map<String, dynamic>> contentOrder,

//   List<File> imageFiles = const [],
// }) async {
//   final Uri uri = Uri.parse("$baseURL/notes");

//   final http.MultipartRequest request =
//       http.MultipartRequest(
//     "POST",
//     uri,
//   );

//   // ============================================================
//   // FIXED FIELDS
//   // ============================================================

//   request.fields["title"] = title;
//   request.fields["topicid"] = topicid.toString();
//   request.fields["status"] = status.toLowerCase();

//   // ============================================================
//   // DYNAMIC CONTENT
//   // ============================================================

//   request.fields["subtitle"] =
//       jsonEncode(subtitles);

//   request.fields["content"] =
//       jsonEncode(contents);

//   request.fields["images"] =
//       jsonEncode(
//     images,
//   );

//   request.fields["contentOrder"] =
//       jsonEncode(
//     contentOrder,
//   );

//   // ============================================================
//   // IMAGE FILES
//   // ============================================================

//   for (final File image in imageFiles) {
//     request.files.add(
//       await http.MultipartFile.fromPath(
//         "images",
//         image.path,
//       ),
//     );
//   }

//   // ============================================================
//   // SEND REQUEST
//   // ============================================================

//   final streamedResponse =
//       await request.send();

//   final http.Response response =
//       await http.Response.fromStream(
//     streamedResponse,
//   );

//   print(
//     "STATUS CODE: ${response.statusCode}",
//   );

//   print(
//     "RESPONSE BODY: ${response.body}",
//   );

//   // ============================================================
//   // SUCCESS
//   // ============================================================

//   if (response.statusCode >= 200 &&
//       response.statusCode < 300) {
//     try {
//       final dynamic decodedData =
//           jsonDecode(
//         response.body,
//       );

//       return Map<String, dynamic>.from(
//         decodedData,
//       );
//     } catch (error) {
//       throw Exception(
//         "Invalid JSON response: ${response.body}",
//       );
//     }
//   }

//   // ============================================================
//   // ERROR
//   // ============================================================

//   String errorMessage;

//   try {
//     final dynamic decodedError =
//         jsonDecode(
//       response.body,
//     );

//     errorMessage =
//         decodedError["message"]?.toString() ??
//             "Failed to create note";
//   } catch (error) {
//     errorMessage =
//         response.body.isNotEmpty
//             ? response.body
//             : "Server error occurred";
//   }

//   throw Exception(
//     "Error ${response.statusCode}: $errorMessage",
//   );
// }

// }

import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter/foundation.dart';

class ApiServices {
  final String baseURL = 'https://my-notes-psi-snowy.vercel.app/api';

  // logout

  //   Future<bool> isLoggedIn() async {
  //   final prefs = await SharedPreferences.getInstance();

  //   final accessToken = prefs.getString("accessToken");

  //   return accessToken != null && accessToken.isNotEmpty;
  // }

  Future<void> clearTokens() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove("accessToken");
    await prefs.remove("refreshToken");
  }

  // Future<bool> isLoggedIn() async {
  //   final prefs = await SharedPreferences.getInstance();

  //   final accessToken = prefs.getString("accessToken");
  //   final refreshToken = prefs.getString("refreshToken");

  //   // No tokens -> not logged in
  //   if (accessToken == null || accessToken.isEmpty) {
  //     if (refreshToken == null || refreshToken.isEmpty) {
  //       return false;
  //     }

  //     // Access token missing, try refresh
  //     return await refreshAccessToken();
  //   }

  //   // Check whether current access token is still valid
  //   try {
  //     final parts = accessToken.split('.');

  //     if (parts.length != 3) {
  //       return await refreshAccessToken();
  //     }

  //     final payload = jsonDecode(
  //       utf8.decode(
  //         base64Url.decode(
  //           base64Url.normalize(parts[1]),
  //         ),
  //       ),
  //     );

  //     final exp = payload["exp"];

  //     if (exp == null) {
  //       return await refreshAccessToken();
  //     }

  //     final expiryTime =
  //         DateTime.fromMillisecondsSinceEpoch(exp * 1000);

  //     // Token still valid
  //     if (DateTime.now().isBefore(expiryTime)) {
  //       return true;
  //     }

  //     // Access token expired -> refresh
  //     debugPrint("ACCESS TOKEN EXPIRED. REFRESHING...");

  //     final refreshed = await refreshAccessToken();

  //     if (!refreshed) {
  //       await clearTokens();
  //     }

  //     return refreshed;
  //   } catch (e) {
  //     debugPrint("TOKEN CHECK ERROR: $e");

  //     final refreshed = await refreshAccessToken();

  //     if (!refreshed) {
  //       await clearTokens();
  //     }

  //     return refreshed;
  //   }
  // }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();

    final accessToken = prefs.getString("accessToken");
    final refreshToken = prefs.getString("refreshToken");

    debugPrint(
      "ACCESS TOKEN EXISTS: ${accessToken != null && accessToken.isNotEmpty}",
    );
    debugPrint(
      "REFRESH TOKEN EXISTS: ${refreshToken != null && refreshToken.isNotEmpty}",
    );

    if (accessToken == null || accessToken.isEmpty) {
      debugPrint("ACCESS TOKEN MISSING");

      final refreshed = await refreshAccessToken();

      debugPrint("REFRESH RESULT: $refreshed");

      if (!refreshed) {
        await clearTokens();
      }

      return refreshed;
    }

    try {
      final parts = accessToken.split('.');

      if (parts.length != 3) {
        debugPrint("INVALID ACCESS TOKEN FORMAT");

        final refreshed = await refreshAccessToken();

        if (!refreshed) {
          await clearTokens();
        }

        return refreshed;
      }

      final payload = jsonDecode(
        utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
      );

      final exp = payload["exp"];

      final expiryTime = DateTime.fromMillisecondsSinceEpoch(exp * 1000);

      debugPrint("ACCESS TOKEN EXPIRY: $expiryTime");
      debugPrint("CURRENT TIME: ${DateTime.now()}");

      if (DateTime.now().isBefore(expiryTime)) {
        debugPrint("ACCESS TOKEN VALID");
        return true;
      }

      debugPrint("ACCESS TOKEN EXPIRED");
      debugPrint("TRYING REFRESH...");

      final refreshed = await refreshAccessToken();

      debugPrint("REFRESH RESULT: $refreshed");

      if (!refreshed) {
        await clearTokens();
      }

      return refreshed;
    } catch (e) {
      debugPrint("TOKEN CHECK ERROR: $e");

      final refreshed = await refreshAccessToken();

      if (!refreshed) {
        await clearTokens();
      }

      return refreshed;
    }
  }

  // ============================================================
  // TOKEN HELPERS
  // ============================================================

  Future<String?> _getAccessToken() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString("accessToken");
  }

  Future<String?> _getRefreshToken() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString("refreshToken");
  }

  Future<Map<String, String>> _authHeaders() async {
    final token = await _getAccessToken();

    return {"Authorization": "Bearer $token"};
  }

  Future<Map<String, String>> _jsonAuthHeaders() async {
    final token = await _getAccessToken();

    return {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
  }

  // GET request with automatic token refresh and retry
  Future<http.Response> _authorizedGet(
    Uri uri, {
    Map<String, String>? headers,
  }) async {
    Future<Map<String, String>> makeHeaders() async {
      final token = await _getAccessToken();

      return {...?headers, "Authorization": "Bearer ${token ?? ''}"};
    }

    var response = await http.get(uri, headers: await makeHeaders());

    if (response.statusCode == 401) {
      final refreshed = await refreshAccessToken();

      if (refreshed) {
        response = await http.get(uri, headers: await makeHeaders());
      }
    }

    return response;
  }

  // POST request with automatic token refresh and retry
  Future<http.Response> _authorizedPost(
    Uri uri, {
    Map<String, String>? headers,
    Object? body,
  }) async {
    Future<Map<String, String>> makeHeaders() async {
      final token = await _getAccessToken();

      return {...?headers, "Authorization": "Bearer ${token ?? ''}"};
    }

    var response = await http.post(
      uri,
      headers: await makeHeaders(),
      body: body,
    );

    if (response.statusCode == 401) {
      final refreshed = await refreshAccessToken();

      if (refreshed) {
        response = await http.post(
          uri,
          headers: await makeHeaders(),
          body: body,
        );
      }
    }

    return response;
  }

  // ============================================================
  // GET NOTES
  // ============================================================

  // Future<List<dynamic>> getNotesData() async {
  //   try {
  //     final headers = await _authHeaders();

  //     final res = await http.get(
  //       Uri.parse('$baseURL/getNotes'),
  //       headers: headers,
  //     );

  //     if (res.statusCode == 200) {
  //       final decoded = jsonDecode(res.body);

  //       return decoded["data"];
  //     } else {
  //       throw Exception(
  //         "Failed to load Notes data: ${res.statusCode}",
  //       );
  //     }
  //   } catch (e) {
  //     throw Exception("Error : $e");
  //   }
  // }

  Future<List<dynamic>> getNotesData() async {
    try {
      final res = await _authorizedGet(Uri.parse('$baseURL/getNotes'));

      if (res.statusCode == 200) {
        final decoded = jsonDecode(res.body);
        return decoded["data"];
      }

      throw Exception("Failed to load Notes data: ${res.statusCode}");
    } catch (e) {
      throw Exception("Error: $e");
    }
  }

  Future<List<dynamic>> getNotesByTopicAPI(int topicId) async {
    final res = await _authorizedGet(
      Uri.parse('$baseURL/notesbytopic/$topicId'),
    );
    debugPrint("FETCHED NOTES: ${res.body}");
    if (res.statusCode == 200) {
      final decoded = jsonDecode(res.body);

      if (decoded['success'] == true && decoded['data'] is List) {
        return decoded['data'] as List<dynamic>;
      }

      throw Exception('Invalid notes response');
    }

    throw Exception(
      'Failed to load topic notes: ${res.statusCode} - ${res.body}',
    );
  }

  // ============================================================
  // GET NOTES LIST DATA
  // ============================================================

  // Future<List<dynamic>> getNotesDataList() async {
  //   try {
  //     final headers = await _authHeaders();

  //     final res = await http.get(
  //       Uri.parse('$baseURL/getNotes-list'),
  //       headers: headers,
  //     );

  //     if (res.statusCode == 200) {
  //       final decoded = jsonDecode(res.body);

  //       return decoded["data"];
  //     } else {
  //       throw Exception(
  //         "Failed to load Notes data: ${res.statusCode}",
  //       );
  //     }
  //   } catch (e) {
  //     throw Exception("Error : $e");
  //   }
  // }

  // Future<Map<String, dynamic>> getNoteDetailsAPI({
  //   required int notesId,
  // }) async {
  //   try {
  //     final headers = await _authHeaders();

  //     final response = await http.get(
  //       Uri.parse('$baseURL/note-details/$notesId'),
  //       headers: headers,
  //     );

  //     print("NOTE DETAILS STATUS: ${response.statusCode}");
  //     print("NOTE DETAILS RESPONSE: ${response.body}");

  //     if (response.statusCode == 200) {
  //       final decoded = jsonDecode(response.body);

  //       return Map<String, dynamic>.from(
  //         decoded["data"],
  //       );
  //     }

  //     throw Exception(
  //       "Failed to load note details: ${response.statusCode}",
  //     );
  //   } catch (e) {
  //     throw Exception("Note details error: $e");
  //   }
  // }

  Future<Map<String, dynamic>> getNoteDetailsAPI({required int notesId}) async {
    try {
      // final headers = await _authHeaders();

      // final response = await http.get(
      //   Uri.parse('$baseURL/note-details/$notesId'),
      //   headers: headers,
      // );
      final response = await _authorizedGet(
        Uri.parse('$baseURL/note-details/$notesId'),
      );

      print("NOTE DETAILS STATUS: ${response.statusCode}");

      print("NOTE DETAILS RESPONSE: ${response.body}");

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        return Map<String, dynamic>.from(decoded["data"]);
      }

      throw Exception("Failed to load note details: ${response.statusCode}");
    } catch (e) {
      throw Exception("Note details error: $e");
    }
  }

  Future<List<dynamic>> getNotesDataList() async {
    try {
      final headers = await _authHeaders();

      final res = await http.get(
        Uri.parse('$baseURL/getNotes-list'),
        headers: headers,
      );

      print("NOTES LIST STATUS: ${res.statusCode}");
      print("NOTES LIST RESPONSE: ${res.body}");

      debugPrint("NOTES API RESPONSE: ${res.body}");
      debugPrint("FETCHED NOTES: ${res.body}");

      if (res.statusCode == 200) {
        final decoded = jsonDecode(res.body);

        return decoded["data"] ?? [];
      }

      throw Exception("Failed to load Notes data: ${res.statusCode}");
    } catch (e) {
      throw Exception("Error: $e");
    }
  }

  // Delete Note

  Future<bool> deleteNotesAPI(int notesId) async {
    final uri = Uri.parse('$baseURL/delete-notes/$notesId');

    var token = await _getAccessToken();

    if (token == null || token.isEmpty) {
      final refreshed = await refreshAccessToken();

      if (!refreshed) {
        throw Exception('Session expired. Please login again.');
      }

      token = await _getAccessToken();
    }

    var response = await http.delete(
      uri,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 401) {
      final refreshed = await refreshAccessToken();

      if (refreshed) {
        token = await _getAccessToken();

        response = await http.delete(
          uri,
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        );
      }
    }

    final decoded = jsonDecode(response.body);

    if (response.statusCode == 200 && decoded['success'] == true) {
      return true;
    }

    throw Exception(decoded['message'] ?? 'Failed to delete note');
  }

  // ============================================================
  // UPDATE NOTES LAYOUT
  // ============================================================

  // Future<Map<String, dynamic>> updateNotesLayoutAPI({
  //   required int notesId,
  //   required Map<String, dynamic> layout,
  // }) async {
  //   try {
  //     final Uri uri = Uri.parse(
  //       "$baseURL/notes/$notesId/layout",
  //     );

  //     final headers = await _jsonAuthHeaders();

  //     final response = await http.put(
  //       uri,
  //       headers: headers,
  //       body: jsonEncode({
  //         "layout": layout,
  //       }),
  //     );

  //     print(
  //       "UPDATE LAYOUT STATUS: ${response.statusCode}",
  //     );

  //     print(
  //       "UPDATE LAYOUT RESPONSE: ${response.body}",
  //     );

  //     if (response.statusCode >= 200 &&
  //         response.statusCode < 300) {
  //       final dynamic decodedData =
  //           jsonDecode(response.body);

  //       return Map<String, dynamic>.from(
  //         decodedData,
  //       );
  //     }

  //     String errorMessage;

  //     try {
  //       final dynamic decodedError =
  //           jsonDecode(response.body);

  //       errorMessage =
  //           decodedError["message"]?.toString() ??
  //               "Failed to update note layout";
  //     } catch (e) {
  //       errorMessage = response.body.isNotEmpty
  //           ? response.body
  //           : "Server error occurred";
  //     }

  //     throw Exception(
  //       "Error ${response.statusCode}: $errorMessage",
  //     );
  //   } catch (e) {
  //     throw Exception(
  //       "Update layout error: $e",
  //     );
  //   }
  // }

  Future<Map<String, dynamic>> updateNotesLayoutAPI({
    required int notesId,
    required Map<String, dynamic> layout,
  }) async {
    try {
      final Uri uri = Uri.parse("$baseURL/notes/$notesId/layout");

      // First request
      var headers = await _jsonAuthHeaders();

      var response = await http.put(
        uri,
        headers: headers,
        body: jsonEncode({"layout": layout}),
      );

      print("UPDATE LAYOUT STATUS: ${response.statusCode}");

      print("UPDATE LAYOUT RESPONSE: ${response.body}");

      // =========================
      // ACCESS TOKEN EXPIRED
      // =========================
      if (response.statusCode == 401) {
        print("ACCESS TOKEN EXPIRED - TRYING REFRESH");

        final refreshed = await refreshAccessToken();

        if (!refreshed) {
          print("TOKEN REFRESH FAILED");

          throw Exception("Session expired. Please login again.");
        }

        print("TOKEN REFRESH SUCCESSFUL");
        print("RETRYING UPDATE LAYOUT...");

        // Get new access token
        headers = await _jsonAuthHeaders();

        // Retry same request
        response = await http.put(
          uri,
          headers: headers,
          body: jsonEncode({"layout": layout}),
        );

        print("RETRY UPDATE LAYOUT STATUS: ${response.statusCode}");

        print("RETRY UPDATE LAYOUT RESPONSE: ${response.body}");
      }

      // =========================
      // SUCCESS
      // =========================
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final dynamic decodedData = jsonDecode(response.body);

        return Map<String, dynamic>.from(decodedData);
      }

      // =========================
      // ERROR
      // =========================
      String errorMessage;

      try {
        final dynamic decodedError = jsonDecode(response.body);

        errorMessage =
            decodedError["message"]?.toString() ??
            "Failed to update note layout";
      } catch (e) {
        errorMessage = response.body.isNotEmpty
            ? response.body
            : "Server error occurred";
      }

      throw Exception("Error ${response.statusCode}: $errorMessage");
    } catch (e) {
      throw Exception("Update layout error: $e");
    }
  }
  // ============================================================
  // LOGIN
  // ============================================================

  Future<Map<String, dynamic>> loginApi(String email, String password) async {
    try {
      final res = await http.post(
        Uri.parse('$baseURL/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      print("LOGIN STATUS: ${res.statusCode}");
      print("LOGIN RESPONSE: ${res.body}");

      if (res.statusCode == 200) {
        final decoded = jsonDecode(res.body);

        // ------------------------------------------------------
        // SAVE TOKENS
        // ------------------------------------------------------

        final accessToken = decoded["data"]?["accessToken"];

        final refreshToken = decoded["data"]?["refreshToken"];

        if (accessToken != null) {
          final prefs = await SharedPreferences.getInstance();

          await prefs.setString("accessToken", accessToken.toString());

          if (refreshToken != null) {
            await prefs.setString("refreshToken", refreshToken.toString());
          }
        }

        return Map<String, dynamic>.from(decoded);
      } else {
        String message = "Login failed";

        try {
          final decoded = jsonDecode(res.body);

          message = decoded["message"]?.toString() ?? message;
        } catch (_) {}

        throw Exception("$message: ${res.statusCode}");
      }
    } catch (e) {
      throw Exception('Login error: $e');
    }
  }

  // ============================================================
  // REGISTER
  // ============================================================

  Future<Map<String, dynamic>> RegisterAPI(
    String firstname,
    String lastname,
    String email,
    String password,
  ) async {
    try {
      final res = await http.post(
        Uri.parse('$baseURL/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'firstname': firstname,
          'lastname': lastname,
          'email': email,
          'password': password,
        }),
      );

      print("Register Status: ${res.statusCode}");

      print("Register Response: ${res.body}");

      if (res.statusCode == 200 || res.statusCode == 201) {
        final decoded = jsonDecode(res.body);

        return Map<String, dynamic>.from(decoded);
      } else {
        throw Exception('Register failed: ${res.statusCode}\n${res.body}');
      }
    } catch (e) {
      throw Exception('Register error: $e');
    }
  }

  //   Future<bool> refreshAccessToken() async {
  //   try {
  //     final refreshToken = await _getRefreshToken();

  //     if (refreshToken == null || refreshToken.isEmpty) {
  //       return false;
  //     }

  //     final response = await http.post(
  //       Uri.parse('$baseURL/refresh'),
  //       headers: {
  //         "Content-Type": "application/json",
  //       },
  //       body: jsonEncode({
  //         "refreshToken": refreshToken,
  //       }),
  //     );

  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);

  //       final newAccessToken = data["data"]["accessToken"];

  //       if (newAccessToken == null ||
  //           newAccessToken.toString().isEmpty) {
  //         return false;
  //       }

  //       final prefs = await SharedPreferences.getInstance();

  //       await prefs.setString(
  //         "accessToken",
  //         newAccessToken,
  //       );

  //       return true;
  //     }

  //     return false;
  //   } catch (e) {
  //     debugPrint("REFRESH ERROR: $e");
  //     return false;
  //   }
  // }

  // ============================================================
  // VERIFY REGISTRATION OTP
  // ============================================================

  Future<Map<String, dynamic>> verifyRegistrationOTP(
    String email,
    String otp,
  ) async {
    try {
      final res = await http.post(
        Uri.parse('$baseURL/verify-registration-otp'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email.trim().toLowerCase(),
          'otp': otp.trim(),
        }),
      );

      debugPrint("VERIFY OTP STATUS: ${res.statusCode}");
      debugPrint("VERIFY OTP RESPONSE: ${res.body}");

      final decoded = jsonDecode(res.body);

      if (res.statusCode == 200 || res.statusCode == 201) {
        return Map<String, dynamic>.from(decoded);
      } else {
        final message =
            decoded["message"]?.toString() ?? "OTP verification failed";

        throw Exception(message);
      }
    } catch (e) {
      throw Exception("OTP verification error: $e");
    }
  }

  Future<bool> refreshAccessToken() async {
    try {
      final refreshToken = await _getRefreshToken();

      debugPrint(
        "REFRESH TOKEN EXISTS: "
        "${refreshToken != null && refreshToken.isNotEmpty}",
      );

      if (refreshToken == null || refreshToken.isEmpty) {
        debugPrint("REFRESH TOKEN MISSING");
        return false;
      }

      final response = await http.post(
        Uri.parse('$baseURL/refresh'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"refreshToken": refreshToken}),
      );

      debugPrint("REFRESH STATUS: ${response.statusCode}");
      debugPrint("REFRESH RESPONSE: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final newAccessToken = data["data"]["accessToken"];

        if (newAccessToken == null || newAccessToken.toString().isEmpty) {
          debugPrint("NEW ACCESS TOKEN MISSING");
          return false;
        }

        final prefs = await SharedPreferences.getInstance();

        await prefs.setString("accessToken", newAccessToken);

        debugPrint("NEW ACCESS TOKEN SAVED");

        return true;
      }

      debugPrint("REFRESH FAILED: ${response.statusCode}");

      return false;
    } catch (e) {
      debugPrint("REFRESH ERROR: $e");
      return false;
    }
  }

  // ============================================================
  // LOGOUT
  // ============================================================

  Future<Map<String, dynamic>> logoutAPI() async {
    try {
      final token = await _getAccessToken();

      // --------------------------------------------------------
      // If token doesn't exist, simply clear local storage
      // --------------------------------------------------------

      if (token == null || token.isEmpty) {
        final prefs = await SharedPreferences.getInstance();

        await prefs.remove("accessToken");
        await prefs.remove("refreshToken");

        return {"success": true, "message": "Logout successful"};
      }

      // --------------------------------------------------------
      // Call backend logout API
      // --------------------------------------------------------

      final response = await http.post(
        Uri.parse('$baseURL/logout'),
        headers: {"Authorization": "Bearer $token"},
      );

      print("LOGOUT STATUS: ${response.statusCode}");

      print("LOGOUT RESPONSE: ${response.body}");

      // --------------------------------------------------------
      // Always clear local tokens
      // --------------------------------------------------------

      final prefs = await SharedPreferences.getInstance();

      await prefs.remove("accessToken");
      await prefs.remove("refreshToken");

      if (response.statusCode >= 200 && response.statusCode < 300) {
        try {
          final decoded = jsonDecode(response.body);

          return Map<String, dynamic>.from(decoded);
        } catch (_) {
          return {"success": true, "message": "Logout successful"};
        }
      }

      // Even if server logout fails, local session is removed.
      return {"success": true, "message": "Logged out locally"};
    } catch (e) {
      // --------------------------------------------------------
      // Clear tokens even if network/server fails
      // --------------------------------------------------------

      final prefs = await SharedPreferences.getInstance();

      await prefs.remove("accessToken");
      await prefs.remove("refreshToken");

      return {"success": true, "message": "Logged out locally"};
    }
  }

  // ============================================================
  // ADD TOPIC
  // ============================================================

  // Future<Map<String, dynamic>> addTopicAPI({
  //   required String name,
  //   required String description,
  //   required String status,
  //   String? imageUrl,
  //   File? imageFile,
  // }) async {
  //   final uri = Uri.parse(
  //     "$baseURL/topics",
  //   );

  //   final request = http.MultipartRequest(
  //     "POST",
  //     uri,
  //   );

  //   // ----------------------------------------------------------
  //   // AUTHORIZATION
  //   // ----------------------------------------------------------

  //   final token = await _getAccessToken();

  //   if (token == null || token.isEmpty) {
  //     throw Exception(
  //       "Authentication token not found. Please login again.",
  //     );
  //   }

  //   request.headers["Authorization"] =
  //       "Bearer $token";

  //   // ----------------------------------------------------------
  //   // TEXT FIELDS
  //   // ----------------------------------------------------------

  //   request.fields["name"] = name;

  //   request.fields["description"] =
  //       description;

  //   request.fields["status"] =
  //       status.toLowerCase();

  //   // ----------------------------------------------------------
  //   // URL OPTION
  //   // ----------------------------------------------------------

  //   if (imageFile == null &&
  //       imageUrl != null &&
  //       imageUrl.trim().isNotEmpty) {
  //       request.fields["coverImageUrl"] =
  //         imageUrl.trim();
  //   }

  //   // ----------------------------------------------------------
  //   // GALLERY FILE OPTION
  //   // ----------------------------------------------------------

  //   if (imageFile != null) {
  //     request.files.add(
  //       await http.MultipartFile.fromPath(
  //         "coverImage",
  //         imageFile.path,
  //       ),
  //     );
  //   }

  //   // ----------------------------------------------------------
  //   // SEND REQUEST
  //   // ----------------------------------------------------------

  //   final streamedResponse =
  //       await request.send();

  //   final response =
  //       await http.Response.fromStream(
  //     streamedResponse,
  //   );

  //   // ----------------------------------------------------------
  //   // DEBUG
  //   // ----------------------------------------------------------

  //   print(
  //     "STATUS CODE: ${response.statusCode}",
  //   );

  //   print(
  //     "RESPONSE BODY: ${response.body}",
  //   );

  //   // ----------------------------------------------------------
  //   // SUCCESS
  //   // ----------------------------------------------------------

  //   if (response.statusCode >= 200 &&
  //       response.statusCode < 300) {
  //     try {
  //       final data =
  //           jsonDecode(response.body);

  //       return Map<String, dynamic>.from(
  //         data,
  //       );
  //     } catch (e) {
  //       throw Exception(
  //         "Invalid JSON response: ${response.body}",
  //       );
  //     }
  //   }

  //   // ----------------------------------------------------------
  //   // ERROR
  //   // ----------------------------------------------------------

  //   String errorMessage;

  //   try {
  //     final errorData =
  //         jsonDecode(response.body);

  //     errorMessage =
  //         errorData["message"]?.toString() ??
  //             "Failed to add topic";
  //   } catch (e) {
  //     errorMessage = response.body.isNotEmpty
  //         ? response.body
  //         : "Server error occurred";
  //   }

  //   throw Exception(
  //     "Error ${response.statusCode}: $errorMessage",
  //   );
  // }

  Future<Map<String, dynamic>> addTopicAPI({
    required String name,
    required String description,
    required String status,
    String? imageUrl,
    File? imageFile,
  }) async {
    final uri = Uri.parse("$baseURL/topics");

    // Har attempt par nayi multipart request banegi.
    Future<http.Response> sendRequest() async {
      final token = await _getAccessToken();

      if (token == null || token.isEmpty) {
        throw Exception("Access token missing. Please login again.");
      }

      final request = http.MultipartRequest("POST", uri);

      request.headers["Authorization"] = "Bearer $token";

      request.fields["name"] = name;
      request.fields["description"] = description;
      request.fields["status"] = status.toLowerCase();

      if (imageFile == null && imageUrl != null && imageUrl.trim().isNotEmpty) {
        request.fields["coverImageUrl"] = imageUrl.trim();
      }

      if (imageFile != null) {
        request.files.add(
          await http.MultipartFile.fromPath("coverImage", imageFile.path),
        );
      }

      final streamedResponse = await request.send();

      return await http.Response.fromStream(streamedResponse);
    }

    // First attempt
    var response = await sendRequest();

    debugPrint("ADD TOPIC STATUS: ${response.statusCode}");
    debugPrint("ADD TOPIC RESPONSE: ${response.body}");

    // Token expired: refresh and retry once.
    if (response.statusCode == 401) {
      debugPrint("Access token expired. Refreshing token...");

      final refreshed = await refreshAccessToken();

      if (!refreshed) {
        await clearTokens();
        throw Exception("Session expired. Please login again.");
      }

      response = await sendRequest();

      debugPrint("RETRY STATUS: ${response.statusCode}");
      debugPrint("RETRY RESPONSE: ${response.body}");
    }

    // Success
    if (response.statusCode >= 200 && response.statusCode < 300) {
      final data = jsonDecode(response.body);

      return Map<String, dynamic>.from(data);
    }

    // Error handling
    String errorMessage;

    try {
      final errorData = jsonDecode(response.body);
      errorMessage = errorData["message"]?.toString() ?? "Failed to add topic";
    } catch (_) {
      errorMessage = response.body.isNotEmpty
          ? response.body
          : "Server error occurred";
    }

    throw Exception("Error ${response.statusCode}: $errorMessage");
  }

  // ============================================================
  // GET TOPICS
  // ============================================================

  Future<List<dynamic>> getTopicsAPI() async {
    try {
      final headers = await _authHeaders();

      final res = await http.get(
        Uri.parse('$baseURL/getTopic'),
        headers: headers,
      );

      if (res.statusCode == 200) {
        final decoded = jsonDecode(res.body);

        return decoded["data"];
      } else {
        throw Exception("Failed to load Topics data: ${res.statusCode}");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }

  // ============================================================
  // GET TOPIC BY ID
  // ============================================================

  Future<Map<String, dynamic>> getTopicByIdAPI({required int topicId}) async {
    try {
      final response = await _authorizedGet(
        Uri.parse('$baseURL/topic/$topicId'),
      );

      debugPrint("GET TOPIC STATUS: ${response.statusCode}");
      debugPrint("GET TOPIC RESPONSE: ${response.body}");

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        return Map<String, dynamic>.from(decoded["data"]);
      }

      throw Exception("Failed to load topic: ${response.statusCode}");
    } catch (e) {
      throw Exception("Get topic error: $e");
    }
  }

  // ============================================================
  // UPDATE TOPIC
  // ============================================================

  Future<Map<String, dynamic>> updateTopicAPI({
    required int topicId,
    required String name,
    required String description,
    required String status,
    String? imageUrl,
    File? imageFile,
  }) async {
    final uri = Uri.parse('$baseURL/update-topic/$topicId');

    // Fresh multipart request for every attempt.
    Future<http.Response> sendRequest() async {
      final token = await _getAccessToken();

      if (token == null || token.isEmpty) {
        throw Exception("Access token missing. Please login again.");
      }

      final request = http.MultipartRequest("PUT", uri);

      request.headers["Authorization"] = "Bearer $token";

      request.fields["name"] = name;
      request.fields["description"] = description;
      request.fields["status"] = status.toLowerCase();

      if (imageFile != null) {
        request.files.add(
          await http.MultipartFile.fromPath("coverImage", imageFile.path),
        );
      } else if (imageUrl != null && imageUrl.trim().isNotEmpty) {
        request.fields["coverImageUrl"] = imageUrl.trim();
      }

      final streamedResponse = await request.send();

      return await http.Response.fromStream(streamedResponse);
    }

    // First request
    var response = await sendRequest();

    debugPrint("UPDATE TOPIC STATUS: ${response.statusCode}");
    debugPrint("UPDATE TOPIC RESPONSE: ${response.body}");

    // Refresh token and retry once
    if (response.statusCode == 401) {
      final refreshed = await refreshAccessToken();

      if (!refreshed) {
        await clearTokens();

        throw Exception("Session expired. Please login again.");
      }

      response = await sendRequest();

      debugPrint("UPDATE TOPIC RETRY: ${response.statusCode}");
      debugPrint("UPDATE TOPIC RETRY RESPONSE: ${response.body}");
    }

    // Success
    if (response.statusCode >= 200 && response.statusCode < 300) {
      final decoded = jsonDecode(response.body);

      return Map<String, dynamic>.from(decoded);
    }

    // Error
    String errorMessage;

    try {
      final decoded = jsonDecode(response.body);

      errorMessage = decoded["message"]?.toString() ?? "Failed to update topic";
    } catch (_) {
      errorMessage = response.body.isNotEmpty
          ? response.body
          : "Server error occurred";
    }

    throw Exception("Error ${response.statusCode}: $errorMessage");
  }

  // ============================================================
  // GET USER
  // ============================================================

  Future<List<dynamic>> getUserAPI() async {
    try {
      final headers = await _authHeaders();

      final res = await http.get(Uri.parse('$baseURL/user'), headers: headers);

      if (res.statusCode == 200) {
        final decoded = jsonDecode(res.body);

        return decoded["data"];
      } else {
        throw Exception("Failed to load User data: ${res.statusCode}");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }

  //   // Get Profile

  //   Future<Map<String, dynamic>> getProfileAPI() async {
  //   try {

  //  final headers = await _authHeaders();

  // final res = await http.get(
  //   Uri.parse('$baseURL/profile'),
  //   headers: headers,
  // );   // final headers = await _authHeaders();

  //     // final res = await http.get(
  //     //   Uri.parse('$baseURL/profile'),
  //     //   headers: headers,
  //     // );

  //     if (res.statusCode == 200) {
  //       final decoded = jsonDecode(res.body);

  //       return decoded["data"];
  //     } else {
  //       throw Exception(
  //         "Failed to load profile: ${res.statusCode}",
  //       );
  //     }
  //   } catch (e) {
  //     throw Exception(
  //       "Error: $e",
  //     );
  //   }
  // }

  Future<Map<String, dynamic>> getProfileAPI() async {
    try {
      final res = await _authorizedGet(Uri.parse('$baseURL/profile'));

      if (res.statusCode == 200) {
        final decoded = jsonDecode(res.body);

        return Map<String, dynamic>.from(decoded["data"]);
      } else {
        throw Exception("Failed to load profile: ${res.statusCode}");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }

  // Delete Topic

  Future<bool> deleteTopicAPI(int topicId) async {
    final uri = Uri.parse('$baseURL/delete-topic/$topicId');

    var token = await _getAccessToken();

    if (token == null || token.isEmpty) {
      final refreshed = await refreshAccessToken();

      if (!refreshed) {
        throw Exception('Session expired. Please login again.');
      }

      token = await _getAccessToken();
    }

    var response = await http.delete(
      uri,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 401) {
      final refreshed = await refreshAccessToken();

      if (refreshed) {
        token = await _getAccessToken();

        response = await http.delete(
          uri,
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        );
      }
    }

    final decoded = jsonDecode(response.body);

    if (response.statusCode == 200 && decoded['success'] == true) {
      return true;
    }

    throw Exception(decoded['message'] ?? 'Failed to delete topic');
  }

  // ============================================================
  // ADD NOTES WITH ACCESS TOKEN REFRESH
  // ============================================================

  Future<Map<String, dynamic>> addNotesAPI({
    required String title,
    required int topicid,
    required String status,
    required List<Map<String, dynamic>> subtitles,
    required List<Map<String, dynamic>> contents,
    required List<Map<String, dynamic>> images,
    required List<Map<String, dynamic>> contentOrder,
    List<File> imageFiles = const [],
  }) async {
    final Uri uri = Uri.parse("$baseURL/notes");

    // ----------------------------------------------------------
    // CREATE AND SEND A FRESH MULTIPART REQUEST
    // ----------------------------------------------------------

    Future<http.Response> sendRequest(String token) async {
      final request = http.MultipartRequest("POST", uri);

      // Authorization: use the supplied access token.
      request.headers["Authorization"] = "Bearer $token";

      // Fixed fields.
      request.fields["title"] = title;
      request.fields["topicid"] = topicid.toString();
      request.fields["status"] = status.toLowerCase();

      // Dynamic note content.
      request.fields["subtitle"] = jsonEncode(subtitles);
      request.fields["content"] = jsonEncode(contents);
      request.fields["images"] = jsonEncode(images);
      request.fields["contentOrder"] = jsonEncode(contentOrder);

      // Attach image files.
      for (final File image in imageFiles) {
        request.files.add(
          await http.MultipartFile.fromPath("images", image.path),
        );
      }

      final streamedResponse = await request.send();

      return await http.Response.fromStream(streamedResponse);
    }

    // ----------------------------------------------------------
    // 1. GET CURRENT ACCESS TOKEN
    // ----------------------------------------------------------

    String? token = await _getAccessToken();

    if (token == null || token.isEmpty) {
      throw Exception("Authentication token not found. Please login again.");
    }

    // ----------------------------------------------------------
    // 2. SEND FIRST REQUEST
    // ----------------------------------------------------------

    http.Response response = await sendRequest(token);

    print("ADD NOTES STATUS: ${response.statusCode}");
    print("ADD NOTES RESPONSE: ${response.body}");

    // ----------------------------------------------------------
    // 3. IF TOKEN EXPIRED, REFRESH AND RETRY ONCE
    // ----------------------------------------------------------

    if (response.statusCode == 401) {
      print("Access token may be expired. Refreshing token...");

      final bool refreshed = await refreshAccessToken();

      if (!refreshed) {
        throw Exception("Session expired. Please login again.");
      }

      // Read the newly saved access token.
      token = await _getAccessToken();

      if (token == null || token.isEmpty) {
        throw Exception("New access token not found. Please login again.");
      }

      // Retry using a NEW multipart request and new token.
      response = await sendRequest(token);

      print("ADD NOTES RETRY STATUS: ${response.statusCode}");
      print("ADD NOTES RETRY RESPONSE: ${response.body}");
    }

    // ----------------------------------------------------------
    // 4. HANDLE SUCCESS
    // ----------------------------------------------------------

    if (response.statusCode >= 200 && response.statusCode < 300) {
      try {
        final dynamic decodedData = jsonDecode(response.body);

        return Map<String, dynamic>.from(decodedData);
      } catch (_) {
        throw Exception("Invalid JSON response: ${response.body}");
      }
    }

    // ----------------------------------------------------------
    // 5. HANDLE ERRORS
    // ----------------------------------------------------------

    String errorMessage;

    try {
      final dynamic decodedError = jsonDecode(response.body);

      errorMessage =
          decodedError["message"]?.toString() ?? "Failed to create note";
    } catch (_) {
      errorMessage = response.body.isNotEmpty
          ? response.body
          : "Server error occurred";
    }

    if (response.statusCode == 401) {
      throw Exception("Authentication failed. Please login again.");
    }

    throw Exception("Error ${response.statusCode}: $errorMessage");
  }

  // ============================================================
  // UPDATE NOTE STATUS
  // ============================================================

  Future<Map<String, dynamic>> updateNoteStatusAPI({
    required int noteId,
    required bool isPinned,
    required bool isFavorite,
    required bool isArchived,
    required String status,
  }) async {
    try {
      final Uri uri = Uri.parse("$baseURL/update-note-status/$noteId");

      // Request body
      final Map<String, dynamic> requestBody = {
        "is_pinned": isPinned,
        "is_favorite": isFavorite,
        "is_archived": isArchived,
        "status": status.toLowerCase(),
      };

      // --------------------------------------------------------
      // FIRST REQUEST
      // --------------------------------------------------------

      var headers = await _jsonAuthHeaders();

      var response = await http.put(
        uri,
        headers: headers,
        body: jsonEncode(requestBody),
      );

      debugPrint("UPDATE NOTE STATUS: ${response.statusCode}");

      debugPrint("UPDATE NOTE STATUS RESPONSE: ${response.body}");

      // --------------------------------------------------------
      // TOKEN REFRESH AND RETRY
      // --------------------------------------------------------

      if (response.statusCode == 401) {
        debugPrint("ACCESS TOKEN EXPIRED - REFRESHING");

        final bool refreshed = await refreshAccessToken();

        if (!refreshed) {
          throw Exception("Session expired. Please login again.");
        }

        headers = await _jsonAuthHeaders();

        response = await http.put(
          uri,
          headers: headers,
          body: jsonEncode(requestBody),
        );

        debugPrint("RETRY UPDATE NOTE STATUS: ${response.statusCode}");

        debugPrint("RETRY RESPONSE: ${response.body}");
      }

      // --------------------------------------------------------
      // SUCCESS
      // --------------------------------------------------------

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final dynamic decodedData = jsonDecode(response.body);

        return Map<String, dynamic>.from(decodedData);
      }

      // --------------------------------------------------------
      // ERROR
      // --------------------------------------------------------

      String errorMessage;

      try {
        final dynamic decodedError = jsonDecode(response.body);

        errorMessage =
            decodedError["message"]?.toString() ??
            "Failed to update note status";
      } catch (_) {
        errorMessage = response.body.isNotEmpty
            ? response.body
            : "Server error occurred";
      }

      throw Exception("Error ${response.statusCode}: $errorMessage");
    } catch (e) {
      debugPrint("UPDATE NOTE STATUS ERROR: $e");

      throw Exception("Update note status error: $e");
    }
  }

  // ============================================================
  // PUT REQUEST WITH AUTO TOKEN REFRESH
  // ============================================================

  Future<http.Response> _authorizedPut(
    Uri uri, {
    Map<String, String>? headers,
    Object? body,
  }) async {
    Future<Map<String, String>> makeHeaders() async {
      final token = await _getAccessToken();

      return {...?headers, "Authorization": "Bearer ${token ?? ''}"};
    }

    var response = await http.put(
      uri,
      headers: await makeHeaders(),
      body: body,
    );

    // Access token expired
    if (response.statusCode == 401) {
      final refreshed = await refreshAccessToken();

      if (refreshed) {
        response = await http.put(
          uri,
          headers: await makeHeaders(),
          body: body,
        );
      } else {
        await clearTokens();
      }
    }

    return response;
  }

  // ============================================================
  // UPDATE PROFILE API
  // ============================================================

  Future<Map<String, dynamic>> updateProfileAPI({
    required String firstname,
    required String lastname,
  }) async {
    try {
      final response = await _authorizedPut(
        Uri.parse('$baseURL/profile'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "firstname": firstname.trim(),
          "lastname": lastname.trim(),
        }),
      );

      debugPrint("UPDATE PROFILE STATUS: ${response.statusCode}");
      debugPrint("UPDATE PROFILE RESPONSE: ${response.body}");

      final decoded = jsonDecode(response.body);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return Map<String, dynamic>.from(decoded);
      }

      throw Exception(decoded["message"] ?? "Failed to update profile");
    } catch (e) {
      throw Exception("Update profile error: $e");
    }
  }

  // ============================================================
  // REQUEST EMAIL CHANGE API
  // ============================================================

  Future<Map<String, dynamic>> requestEmailChangeAPI({
    required String password,
    required String newEmail,
  }) async {
    try {
      final response = await _authorizedPost(
        Uri.parse('$baseURL/profile/change-email'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "password": password,
          "newEmail": newEmail.trim().toLowerCase(),
        }),
      );

      debugPrint("EMAIL REQUEST STATUS: ${response.statusCode}");
      debugPrint("EMAIL REQUEST RESPONSE: ${response.body}");

      final decoded = jsonDecode(response.body);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return Map<String, dynamic>.from(decoded);
      }

      throw Exception(decoded["message"] ?? "Failed to request email change");
    } catch (e) {
      throw Exception("Email change request error: $e");
    }
  }

  // ============================================================
  // VERIFY EMAIL CHANGE OTP API
  // ============================================================

  Future<Map<String, dynamic>> verifyEmailChangeOTPAPI({
    required String otp,
  }) async {
    try {
      final response = await _authorizedPost(
        Uri.parse('$baseURL/profile/verify-email'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"otp": otp.trim()}),
      );

      debugPrint("VERIFY EMAIL OTP STATUS: ${response.statusCode}");
      debugPrint("VERIFY EMAIL OTP RESPONSE: ${response.body}");

      final decoded = jsonDecode(response.body);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return Map<String, dynamic>.from(decoded);
      }

      throw Exception(decoded["message"] ?? "Email verification failed");
    } catch (e) {
      throw Exception("Email verification error: $e");
    }
  }

  // ============================================================
  // UPDATE NOTES API
  // ============================================================

  Future<Map<String, dynamic>> updateNotesAPI({
    required int notesId,
    required String title,
    required int topicid,
    required List<Map<String, dynamic>> subtitles,
    required List<Map<String, dynamic>> contents,
    required List<Map<String, dynamic>> images,
    required List<Map<String, dynamic>> contentOrder,
    List<File> imageFiles = const [],
  }) async {
    final Uri uri = Uri.parse("$baseURL/notes/$notesId");

    // Create a fresh multipart request for every attempt.
    Future<http.Response> sendRequest(String token) async {
      final request = http.MultipartRequest("PUT", uri);

      request.headers["Authorization"] = "Bearer $token";

      // Note fields
      request.fields["title"] = title;
      request.fields["topicid"] = topicid.toString();

      // Dynamic content
      request.fields["subtitle"] = jsonEncode(subtitles);
      request.fields["content"] = jsonEncode(contents);
      request.fields["images"] = jsonEncode(images);
      request.fields["contentOrder"] = jsonEncode(contentOrder);

      // New image files only
      for (final File image in imageFiles) {
        request.files.add(
          await http.MultipartFile.fromPath("images", image.path),
        );
      }

      final streamedResponse = await request.send();

      return await http.Response.fromStream(streamedResponse);
    }

    // ----------------------------------------------------------
    // 1. GET ACCESS TOKEN
    // ----------------------------------------------------------

    String? token = await _getAccessToken();

    if (token == null || token.isEmpty) {
      throw Exception("Access token not found. Please login again.");
    }

    // ----------------------------------------------------------
    // 2. FIRST REQUEST
    // ----------------------------------------------------------

    http.Response response = await sendRequest(token);

    debugPrint("UPDATE NOTES STATUS: ${response.statusCode}");

    debugPrint("UPDATE NOTES RESPONSE: ${response.body}");

    // ----------------------------------------------------------
    // 3. TOKEN REFRESH AND RETRY
    // ----------------------------------------------------------

    if (response.statusCode == 401) {
      debugPrint("ACCESS TOKEN EXPIRED - REFRESHING");

      final bool refreshed = await refreshAccessToken();

      if (!refreshed) {
        await clearTokens();

        throw Exception("Session expired. Please login again.");
      }

      token = await _getAccessToken();

      if (token == null || token.isEmpty) {
        throw Exception("New access token not found.");
      }

      // Retry with a fresh multipart request
      response = await sendRequest(token);

      debugPrint("UPDATE NOTES RETRY STATUS: ${response.statusCode}");

      debugPrint("UPDATE NOTES RETRY RESPONSE: ${response.body}");
    }

    // ----------------------------------------------------------
    // 4. SUCCESS
    // ----------------------------------------------------------

    if (response.statusCode >= 200 && response.statusCode < 300) {
      try {
        final decoded = jsonDecode(response.body);

        return Map<String, dynamic>.from(decoded);
      } catch (_) {
        throw Exception("Invalid JSON response: ${response.body}");
      }
    }

    // ----------------------------------------------------------
    // 5. ERROR
    // ----------------------------------------------------------

    String errorMessage;

    try {
      final decoded = jsonDecode(response.body);

      errorMessage = decoded["message"]?.toString() ?? "Failed to update note";
    } catch (_) {
      errorMessage = response.body.isNotEmpty
          ? response.body
          : "Server error occurred";
    }

    if (response.statusCode == 401) {
      throw Exception("Authentication failed. Please login again.");
    }

    throw Exception("Error ${response.statusCode}: $errorMessage");
  }
}
