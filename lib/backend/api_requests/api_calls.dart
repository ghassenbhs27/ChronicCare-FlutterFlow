import 'dart:convert';
import 'dart:typed_data';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show Color, DateTimeRange;
// Redundant when the data-type schema export already re-exports it.
// ignore: unnecessary_import
import 'package:from_css_color/from_css_color.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class UploadImageCall {
  static Future<ApiCallResponse> call({
    FFUploadedFile? image,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'UploadImage',
      apiUrl:
          'https://api.imgbb.com/1/upload?key=YOUR_IMGBB_API_KEY',
      callType: ApiCallType.POST,
      headers: {},
      params: {
        'image': image,
      },
      bodyType: BodyType.MULTIPART,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic imagepath(dynamic response) => getJsonField(
        response,
        r'''$.body.url''',
      );
}

class WeatherAPICall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'WeatherAPI',
      apiUrl: 'https://api.open-meteo.com/v1/forecast',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'latitude': "36.8065",
        'longitude': "10.1815",
        'current_weather': "true",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static double? temperature(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.current_weather.temperature''',
      ));
}

class WeatherCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'Weather',
      apiUrl:
          'https://api.openweathermap.org/data/2.5/weather?lat=36.89947780227715&lon=10.187002702672729&appid=821fca9a116335d6c266e8eb59f670b8',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? main(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.weather[:].main''',
      ));
  static double? temp(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.main.temp''',
      ));
  static int? humidity(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.main.humidity''',
      ));
  static double? wind(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.wind.speed''',
      ));
}

class BrevoMailCall {
  static Future<ApiCallResponse> call({
    String? content = '',
  }) async {
    final ffApiRequestBody = '''
{
  "sender": {
    "name": "ChronicCare",
    "email": "samerbelghith2017@gmail.com"
  },
  "to": [
    {
      "email": "ghassenbenhadjsaid@gmail.com"
    }
  ],
  "subject": "Events Reservation",
  "textContent": ${content == null ? 'null' : '"${escapeStringForJson(content)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'BrevoMail',
      apiUrl: 'https://api.brevo.com/v3/smtp/email',
      callType: ApiCallType.POST,
      headers: {
        'api-key':
            'YOUR_BREVO_API_KEY',
        'content-type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ActivityCaloriesCall {
  static Future<ApiCallResponse> call({
    String? act = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'ActivityCalories',
      apiUrl: 'https://api.api-ninjas.com/v1/caloriesburned?activity=${act}',
      callType: ApiCallType.GET,
      headers: {
        'X-Api-Key': 'YOUR_API_NINJAS_API_KEY',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GrokCall {
  static Future<ApiCallResponse> call({
    String? usermaessage = '',
  }) async {
    final ffApiRequestBody = '''
{
  "model": "llama-3.3-70b-versatile",
  "messages": [
    {
      "role": "system",
      "content": "Tu es un assistant intelligent. RÃ©ponds en franÃ§ais."
    },
    {
      "role": "user",
      "content": ${usermaessage == null ? 'null' : '"${escapeStringForJson(usermaessage)}"'}
    }
  ],
  "max_tokens": 1000
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Grok',
      apiUrl: 'https://api.groq.com/openai/v1/chat/completions',
      callType: ApiCallType.POST,
      headers: {
        'Authorization':
            'bearer YOUR_GROQ_API_KEY',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? answer(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.choices[:].message.content''',
      ));
}

class ApiPDFCall {
  static Future<ApiCallResponse> call({
    String? html = '',
  }) async {
    final ffApiRequestBody = '''
{
  "html": ${html == null ? 'null' : '"${escapeStringForJson(html)}"'},
"options": {
    "format": "A4",
    "landscape": false,
    "margin": "0mm",
    "printBackground": true,
    "preferCSSPageSize": true
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'ApiPDF',
      apiUrl: 'https://apdf.io/api/pdf/file/create',
      callType: ApiCallType.POST,
      headers: {
        'Authorization':
            'Bearer D7888x8HgO4iHkwt29SkAPohnc9HC0AzwySEbYA3031f96a7',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? fileLink(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.file''',
      ));
}

class GeminiCall {
  static Future<ApiCallResponse> call({
    String? prompt = '',
  }) async {
    final ffApiRequestBody = '''
{
  "contents": [
    {
      "parts": [
        {
          "text": ${prompt == null ? 'null' : '"${escapeStringForJson(prompt)}"'}
        }
      ]
    }
  ]
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Gemini',
      apiUrl:
          'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=YOUR_GEMINI_API_KEY',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? answer(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.candidates[:].content.parts[:].text''',
      ));
}

class BMIcalculatorCall {
  static Future<ApiCallResponse> call({
    int? weight,
    int? height,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'BMIcalculator',
      apiUrl: 'https://api.apiverve.com/v1/bmicalculator',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
        'x-api-key': 'YOUR_APIVERVE_API_KEY',
      },
      params: {
        'unit': "metric",
        'weight': weight,
        'height': height,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static double? bmi(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.data.bmi''',
      ));
  static String? category(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.category''',
      ));
}

class NutritionAPICall {
  static Future<ApiCallResponse> call({
    String? plat = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'NutritionAPI',
      apiUrl: 'https://api.api-ninjas.com/v1/nutrition?query=${plat}',
      callType: ApiCallType.GET,
      headers: {
        'X-Api-Key': 'YOUR_API_NINJAS_API_KEY',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? serving(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$[:].serving_size_g''',
      ));
  static double? fats(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$[:].fat_total_g''',
      ));
  static int? sodium(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$[:].sodium_mg''',
      ));
  static int? fiber(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$[:].fiber_g''',
      ));
  static int? sugar(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$[:].sugar_g''',
      ));
  static double? carbs(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$[:].carbohydrates_total_g''',
      ));
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  if (item is DateTime) {
    return item.toIso8601String();
  }
  if (item is Color) {
    return item.toCssString();
  }
  if (item is LatLng) {
    return item.serialize();
  }
  if (item is DateTimeRange) {
    String millis(DateTime d) =>
        '${d.isUtc ? 'u' : 'l'}${d.millisecondsSinceEpoch}';
    return '${millis(item.start)}|${millis(item.end)}';
  }
  if (item is FFPlace) {
    return jsonEncode({
      'latLng': item.latLng.serialize(),
      'name': item.name,
      'address': item.address,
      'city': item.city,
      'state': item.state,
      'country': item.country,
      'zipCode': item.zipCode,
    });
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  final encoded = jsonEncode(input);
  return encoded.substring(1, encoded.length - 1);
}
