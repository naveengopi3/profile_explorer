import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:profile_explorer/models/profile_model.dart';
import 'package:profile_explorer/services/profile_service.dart';

part 'profiles_event.dart';
part 'profiles_state.dart';

class ProfilesBloc extends Bloc<ProfilesEvent, ProfilesState> {
  final ProfileService service = ProfileService();
  final Set<String> _likedIds = {};
  ProfilesBloc() : super(ProfilesInitial()) {
    on<LoadProfiles>((event, emit) async {
      emit(ProfilesLoading());
      try {
        final profiles = await service.fetchProfiles();
        emit(ProfilesLoaded(profiles: profiles, likedIds: Set.from(_likedIds)));
      } catch (e) {
        emit(ProfilesError(e.toString()));
      }
    });

    on<ToggleLikes>((event, emit) {
      if (_likedIds.contains(event.profileId)) {
        _likedIds.remove(event.profileId);
      } else {
        _likedIds.add(event.profileId);
      }
      final current = state;
      if (current is ProfilesLoaded) {
        emit(
          ProfilesLoaded(
            profiles: current.profiles,
            likedIds: Set.from(_likedIds),
          ),
        );
      } else {
        emit(ProfilesLoaded(profiles: [], likedIds: Set.from(_likedIds)));
      }
    });
  }
}
