import 'dart:convert';

import 'package:flick_tv_submission/home/model/home_model.dart';
import 'package:flick_tv_submission/home/model/video_model.dart';
import 'package:flutter/services.dart';

class ReelDataSource {

  Future<HomeData> getReelsData() async {
    final data = await rootBundle.loadString('assets/mock_home.json');
    final jsonData = json.decode(data) as Map<String, dynamic>;
    await Future.delayed(const Duration(seconds: 2));
    return HomeData.fromJson(jsonData);
  }
}
