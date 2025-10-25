import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geeks_pro/presentation/bloc/cubit/main_cubit.dart';
import 'package:geeks_pro/presentation/widgets/car_item.dart';

class MainSreen extends StatefulWidget {
  const MainSreen({super.key});

  @override
  State<MainSreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainSreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Cars",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
        ),
      ),
      body: SafeArea(
        child: BlocBuilder(
          bloc: MainCubit()..loadCars(),
          builder: (context, state) {
            if (state is Loading) {
              return CircularProgressIndicator();
            } else if (state is Error) {
              return Text(
                "Error: ${state.message}",
                style: TextStyle(color: Colors.red),
              );
            } else if (state is Loaded) {
              return ListView.separated(
                separatorBuilder: (context, index) => Divider(),
                itemCount: state.entities.length,
                itemBuilder: (context, index) {
                  return CarItem(car: state.entities[index]);
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
