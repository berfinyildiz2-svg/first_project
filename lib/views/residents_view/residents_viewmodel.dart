import 'package:flutter/foundation.dart';
import 'package:asd/app/locator.dart';
import 'package:asd/models/characters_model.dart';
import 'package:asd/services/api_service.dart';

class ResidentsViewmodel extends ChangeNotifier {
  final _apiService = locator<ApiService>();

  List<CharacterModel> _residents = [];
  List<CharacterModel> get residents => _residents;

  void getResidents(List residentsUrlList) async {
    _residents = await _apiService.getCharactersFromUrlList(
      residentsUrlList.map((e) => e.toString()).toList(),
    );
    notifyListeners();
  }
}
