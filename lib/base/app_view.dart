import 'package:api_project/presentation/home/bloc/products_bloc.dart';
import 'package:api_project/presentation/home/cubit/theme_cubit.dart';
import 'package:api_project/presentation/home/cubit/theme_state.dart';
import 'package:api_project/presentation/login/bloc/login_bloc.dart';
import 'package:api_project/presentation/profile/bloc/logout_bloc.dart';
import 'package:api_project/presentation/splash/splash_view.dart';
import 'package:api_project/route_generator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class AppView extends StatelessWidget {
  const AppView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => LoginBloc(),),
        BlocProvider(create: (context) => ThemeCubit(),),
        BlocProvider(create: (context) => LogoutBloc(),),
        BlocProvider(create: (context) => ProductsBloc(),),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          return MaterialApp(
            initialRoute: SplashView.id,
            onGenerateRoute: RouteGenerator.generateRoutes,
            debugShowCheckedModeBanner: false,
            theme: ThemeData.light(),
            darkTheme: ThemeData.dark(),
            themeMode: state.isDark ? ThemeMode.dark : ThemeMode.light,
          );
        },
      ),
    );
  }
}
