import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:menafn/layout/news_app/cubit/cubit.dart';
import 'package:menafn/layout/news_app/cubit/states.dart';

class bottomNav extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => NewsCubit()..initDb(),
      child: BlocConsumer<NewsCubit, NewsStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = NewsCubit.get(context);
          return Scaffold(
            bottomNavigationBar: SafeArea(
              top: false,
              bottom: true,
              child: BottomNavigationBar(
                onTap: (index) {
                  cubit.changeBottomNavBar(index);
                },
                currentIndex: cubit.currentIndex,
                items: cubit.bottomItems,
              ),
            ),
            body: Column(
              children: [
                Container(
                  width: double.infinity,
                  color: const Color(0xff88db52),
                  child: SafeArea(
                    top: true,
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Center(
                        child: Image.asset(
                          'images/menafn_logo.png',
                          height: 31,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: cubit.screen[cubit.currentIndex],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}