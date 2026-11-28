import 'package:campus_companion_finals/main.dart';
import 'package:campus_companion_finals/models/random_user.dart';
import 'package:campus_companion_finals/services/random_user_service.dart';

// Earlier navigation/layout tests do not depend on a live API or image.
Future<RandomUser> unavailableCommunityProfile() async =>
    throw const RandomUserException(RandomUserFailure.network);

const testApp = CampusCompanionApp(
  loadCommunityProfile: unavailableCommunityProfile,
);
