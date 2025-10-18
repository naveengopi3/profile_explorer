part of 'profiles_bloc.dart';

@immutable
sealed class ProfilesState {}

final class ProfilesInitial extends ProfilesState {}

class ProfilesLoading extends ProfilesState {}

class ProfilesLoaded extends ProfilesState {
  final List<ProfileModel> profiles;
  final Set<String> likedIds;
  ProfilesLoaded({required this.profiles, required this.likedIds});
}

class ProfilesError extends ProfilesState {
  final String message;
  ProfilesError(this.message);
}
