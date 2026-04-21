import 'package:objectbox/objectbox.dart';

@Entity()
class AppPreferences {
  AppPreferences({this.id = 0, this.onboardingCompleted = false});

  int id;
  bool onboardingCompleted;
}
