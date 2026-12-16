import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/api/dio_consumer.dart';
import 'package:news_app/shared/cubit/cubit.dart';
import 'package:news_app/shared/cubit/states.dart';

class NewsLayout extends StatelessWidget {
  const NewsLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NewsCubit(api: DioConsumer(dio: Dio())),
      child: BlocConsumer<NewsCubit, NewsStates>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: Text('News App'),
              actions: [
                IconButton(onPressed: () {}, icon: Icon(Icons.search)),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.brightness_4_outlined),
                ),
              ],
            ),
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: context.read<NewsCubit>().currentIndex,
              items: context.read<NewsCubit>().bottomNavigationBarItem,
              onTap: (index) {
                context.read<NewsCubit>().changeBottomNavBar(index);
              },
            ),
            body: context
                .read<NewsCubit>()
                .screens[context.read<NewsCubit>().currentIndex],

            floatingActionButton: FloatingActionButton(
              onPressed: () {
                context.read<NewsCubit>().getData();
              },
              child: Icon(Icons.add),
            ),
          );
        },
      ),
    );
  }
}
