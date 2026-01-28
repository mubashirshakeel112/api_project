import 'package:api_project/presentation/home/bloc/products_bloc.dart';
import 'package:api_project/presentation/home/bloc/products_event.dart';
import 'package:api_project/presentation/home/bloc/products_state.dart';
import 'package:api_project/presentation/home/cubit/theme_cubit.dart';
import 'package:api_project/presentation/home/cubit/theme_state.dart';
import 'package:api_project/presentation/home/widgets/products_list_card.dart';
import 'package:api_project/presentation/login/login_view.dart';
import 'package:api_project/presentation/profile/bloc/logout_bloc.dart';
import 'package:api_project/presentation/profile/bloc/logout_event.dart';
import 'package:api_project/presentation/profile/bloc/logout_state.dart';
import 'package:api_project/utilities/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeView extends StatefulWidget {
  static const String id = '/home_view';

  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    _scrollController = ScrollController()..addListener(_onScroll);
    context.read<ProductsBloc>().add(FetchProducts());
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final controller = _scrollController;

    if (!controller.hasClients) return;

    final threshold = 200.0;

    if (controller.position.pixels >=
        controller.position.maxScrollExtent - threshold) {
      context.read<ProductsBloc>().add(const FetchProducts(loadMore: true));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Home'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'theme') {
                context.read<ThemeCubit>().toggleTheme();
              } else if (value == 'logout') {
                context.read<LogoutBloc>().add(Logout());
              }
            },
            itemBuilder: (context) {
              return [
                PopupMenuItem<String>(
                  value: 'theme',
                  child: BlocBuilder<ThemeCubit, ThemeState>(
                    builder: (context, state) {
                      return Row(
                        children: [
                          Icon(
                            state.isDark ? Icons.dark_mode : Icons.light_mode,
                            color: state.isDark ? Colors.white : Colors.black,
                          ),
                          const SizedBox(width: 8),
                          Text(state.isDark ? 'Dark Mode' : 'Light Mode'),
                        ],
                      );
                    },
                  ),
                ),
                PopupMenuItem<String>(
                  value: 'logout',
                  child: BlocBuilder<LogoutBloc, LogoutState>(
                    builder: (context, state) {
                      bool isLoading = state.status == LogoutStatus.loading;
                      return isLoading
                          ? const Row(
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Text('Logging out...'),
                              ],
                            )
                          : const Row(
                              children: [
                                Icon(Icons.logout),
                                SizedBox(width: 8),
                                Text('Logout'),
                              ],
                            );
                    },
                  ),
                ),
              ];
            },
          ),
        ],
      ),
      body: BlocListener<LogoutBloc, LogoutState>(
        listener: (context, state) {
          if (state.status == LogoutStatus.success) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Logout Successfully'),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.pushReplacementNamed(context, LoginView.id);
          }
        },
        child: BlocBuilder<ProductsBloc, ProductsState>(
          builder: (context, state) {
            return state.isLoading
                ? Center(child: CircularProgressIndicator())
                : ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.only(top: 8, bottom: 16),
                    itemCount:
                        state.products.length + (state.isLoadingMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index >= state.products.length) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 24),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }

                      final product = state.products[index];
                      return ProductListCard(product: product);
                    },
                  );
          },
        ),
      ),
    );
  }
}
