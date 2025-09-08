 import 'dart:convert';

import 'package:bus_ticket_reservation/core/error/failures.dart';
import 'package:http/http.dart' as http;


class SeatLayoutRemoteDataSource {
  final http.Client client;
  SeatLayoutRemoteDataSource(this.client);


  Future<List<dynamic>> fetchRaw(String url) async {
    try {
      final res = await client.get(Uri.parse(url));
      if (res.statusCode != 200) {
        throw Failure('HTTP ${res.statusCode}: Failed to load');
      }
      final decoded = json.decode(res.body);
      final data = decoded['record']?['data'];
      if (data is! List) {
        throw Failure('Malformed JSON: record.data is not a List');
      }
      return data;
    } catch (e) {
      if (e is Failure) rethrow;
      throw Failure('Network/Parsing error: $e');
    }
  }
}