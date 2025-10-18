import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile_explorer/view_models/bloc/profiles_bloc.dart';
import 'package:profile_explorer/views/profile_details_view.dart';
import 'package:profile_explorer/widgets/profile_card.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ProfilesBloc, ProfilesState>(
        builder: (context, state) {
          if (state is ProfilesLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is ProfilesError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          if (state is ProfilesLoaded) {
            final profiles = state.profiles;
            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15.0,
                  mainAxisSpacing: 15.0,
                  childAspectRatio: 0.85,
                ),
                itemCount: profiles.length,
                itemBuilder: (context, index) {
                  final profile = profiles[index];
                  final isLiked = state.likedIds.contains(profile.id);
                  return ProfileCard(
                    name: profile.firstName,
                    location: profile.city,
                    imagePath: profile.picture,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              ProfileDetailsView(profile: profile),
                        ),
                      );
                    },
                    isLiked: isLiked,
                    onLikeToggle: () {
                      context.read<ProfilesBloc>().add(
                        ToggleLikes(profile.id),
                      );
                    },
                   
                  );
                },
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
