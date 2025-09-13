import 'package:counter_app/constants/app_routes.dart';
import 'package:counter_app/constants/app_texts.dart';
import 'package:counter_app/providers/counter_provider.dart';
import 'package:counter_app/widgets/container_for_counter.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CounterProvider counter = Provider.of<CounterProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(AppTexts.home,style: Theme.of(context).textTheme.titleMedium,),

        actions: [
          IconButton(
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.settingsScreen),
            icon: Icon(Icons.settings_rounded),
          ),
          IconButton(
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.summaryScreen),
            icon: Icon(Icons.info),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("${AppTexts.counter}:",style: Theme.of(context).textTheme.titleMedium,),
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ContainerForCounter(icon: Icons.add, onTap: counter.increment),
              SizedBox(
                width: 60,
                child: Center(child: Text(counter.counter.toString(),style: Theme.of(context).textTheme.titleMedium,)),
              ),
              ContainerForCounter(icon: Icons.remove, onTap: counter.decrement),
            ],
          ),
        ],
      ),
    );
  }
}
