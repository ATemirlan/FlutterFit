import 'package:intl/intl.dart';
import 'package:reactive/model/muscle.dart';
import 'package:reactive/supproting/constsants.dart';

enum DeviceType { small, big }

class Utils {
  static String readableDateFrom(DateTime date) {
    return DateFormat.yMMMM().format(date);
  }

  static bool isSmall(double height) {
    return height <= 667;
  }

  static String enumToString(String enumValue) {
    return enumValue.split('.').last;
  }

  static String getAssetFromMuscles(List<Muscle> muscles) {
    if (muscles.length > 0) {
      final firstMuscle = muscles.first.name.replaceAll(' ', '').toLowerCase();

      for (final asset in MuscleAssets.assets) {
        final muscleAsset = asset.replaceAll('_', '').toLowerCase();
        if (muscleAsset.contains(firstMuscle)) return asset;
      }
    }

    return MuscleAssets.none;
  }
}
