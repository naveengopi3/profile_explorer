part of 'profiles_bloc.dart';

@immutable
sealed class ProfilesEvent {}

class LoadProfiles extends ProfilesEvent {}

class ToggleLikes extends ProfilesEvent {
  final String profileId;

  ToggleLikes(this.profileId);
}
