import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/mock_data_source.dart';
import 'core/widgets/main_layout.dart';
import 'features/feed/presentation/bloc/feed_bloc.dart';
import 'features/feed/presentation/bloc/feed_event.dart';
import 'features/comments/presentation/bloc/comments_bloc.dart';
import 'features/discover/presentation/bloc/discover_bloc.dart';
import 'features/profile/presentation/bloc/profile_bloc.dart';
import 'features/notifications/presentation/bloc/notifications_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));

  runApp(TikTikApp(dataSource: MockDataSource()));
}

class TikTikApp extends StatelessWidget {
  final MockDataSource dataSource;

  const TikTikApp({super.key, required this.dataSource});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<FeedBloc>(
          create: (_) =>
              FeedBloc(dataSource: dataSource)..add(const LoadVideosEvent()),
        ),
        BlocProvider<CommentsBloc>(
          create: (_) => CommentsBloc(dataSource: dataSource),
        ),
        BlocProvider<DiscoverBloc>(
          create: (_) => DiscoverBloc(dataSource: dataSource),
        ),
        BlocProvider<ProfileBloc>(
          create: (_) => ProfileBloc(dataSource: dataSource),
        ),
        BlocProvider<NotificationsBloc>(
          create: (_) => NotificationsBloc(),
        ),
      ],
      child: MaterialApp(
        title: 'TikTik',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const MainLayout(),
      ),
    );
  }
}
