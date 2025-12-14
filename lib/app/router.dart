import 'package:asd/views/Favourites_view/favourites_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:asd/models/characters_model.dart';
import 'package:asd/models/episode_model.dart';
import 'package:asd/models/location_model.dart';
import 'package:asd/views/app_view.dart';
import 'package:asd/views/character_profile_view/character_profile_view.dart';
import 'package:asd/views/character_profile_view/character_profile_viewmodel.dart';
import 'package:asd/views/character_view/character_view.dart';
import 'package:asd/views/character_view/character_viewmodel.dart';
import 'package:asd/views/favourites_view/favourites_view.dart';
import 'package:asd/views/locations_view/location_viewmodel.dart';
import 'package:asd/views/locations_view/locations_view.dart';
import 'package:asd/views/residents_view/residents_view.dart';
import 'package:asd/views/residents_view/residents_viewmodel.dart';
import 'package:asd/views/section_characters_view/section_characters_view.dart';
import 'package:asd/views/section_characters_view/section_characters_viewmodel.dart';
import 'package:asd/views/sections_view/sections_view.dart';
import 'package:asd/views/sections_view/sections_viewmodel.dart';
import 'package:asd/views/settings_view/settings_view.dart';
import 'package:asd/views/settings_view/settings_viewmodel.dart';

final _routerKey = GlobalKey<NavigatorState>();
final _shellNavigatorCharactersKey =
    GlobalKey<NavigatorState>(debugLabel: 'shellCharacters');
final _shellNavigatorFavouritesKey =
    GlobalKey<NavigatorState>(debugLabel: 'shellFavourites');
final _shellNavigatorLocationsKey =
    GlobalKey<NavigatorState>(debugLabel: 'shellLocations');
final _shellNavigatorSectionsKey =
    GlobalKey<NavigatorState>(debugLabel: 'shellSections');

class AppRoutes {
  AppRoutes._();

  static const String characters = '/';
  static const String favourites = '/favourites';
  static const String locations = '/locations';
  static const String sections = '/sections';
  static const String settings = '/settings';

  static const String profileRoute = 'characterProfile';
  static const String characterProfile = '/characterProfile';

  static const String residentsRoute = 'residents';
  static const String residents = '/locations/residents';

  static const String sectionCharactersRoute = 'characters';
  static const String sectionCharacters = '/sections/characters';
}

final router = GoRouter(
  navigatorKey: _routerKey,
  initialLocation: AppRoutes.characters,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return AppView(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          navigatorKey: _shellNavigatorCharactersKey,
          routes: [
            GoRoute(
              path: AppRoutes.characters,
              builder: (context, state) => ChangeNotifierProvider(
                create: (context) => CharactersViewmodel(),
                child: const CharactersView(),
              ),
              routes: [
                GoRoute(
                  path: AppRoutes.profileRoute,
                  builder: (context, state) => ChangeNotifierProvider(
                    create: (context) => CharacterProfileViewmodel(),
                    child: CharacterProfileView(
                      characterModel: state.extra as CharacterModel,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _shellNavigatorFavouritesKey,
          routes: [
            GoRoute(
              path: AppRoutes.favourites,
              builder: (context, state) => ChangeNotifierProvider(
                create: (context) => FavouritesViewmodel(),
                child: const FavouritesView(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _shellNavigatorLocationsKey,
          routes: [
            GoRoute(
              path: AppRoutes.locations,
              builder: (context, state) => ChangeNotifierProvider(
                create: (context) => LocationViewmodel(),
                child: const LocationsView(),
              ),
              routes: [
                GoRoute(
                  path: AppRoutes.residentsRoute,
                  builder: (context, state) => ChangeNotifierProvider(
                    create: (context) => ResidentsViewmodel(),
                    child: ResidentsView(
                      locationItem: state.extra as LocationItem,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _shellNavigatorSectionsKey,
          routes: [
            GoRoute(
              path: AppRoutes.sections,
              builder: (context, state) => ChangeNotifierProvider(
                create: (context) => SectionsViewmodel(),
                child: const SectionsView(),
              ),
              routes: [
                GoRoute(
                  path: AppRoutes.sectionCharactersRoute,
                  builder: (context, state) => ChangeNotifierProvider(
                    create: (context) => SectionCharactersViewmodel(),
                    child: SectionCharactersView(
                      episodeModel: state.extra as EpisodeModel,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes.settings,
      builder: (context, state) => ChangeNotifierProvider(
        create: (context) => SettingsViewmodel(),
        child: const SettingsView(),
      ),
    ),
  ],
);
