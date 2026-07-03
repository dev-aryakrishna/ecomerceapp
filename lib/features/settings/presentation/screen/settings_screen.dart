import 'package:ecomerceapp/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ecomerceapp/dependency_injection/injection.dart';
import 'package:ecomerceapp/core/themes/theme_service.dart';
import 'package:ecomerceapp/features/auth/presentation/bloc/auth_event.dart';
import 'package:ecomerceapp/features/auth/presentation/bloc/auth_state.dart';
import 'package:ecomerceapp/router/route_names.dart';

class SettingsScreen extends StatelessWidget {
  
  const SettingsScreen({super.key});

  @override 
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings' , 
        style: TextStyle(
              fontSize: 16, 
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 164, 136, 216),
              ),
            ),
      ),
      
      body: BlocListener<AuthBloc , AuthState>(
        listener: (context , State){
          if(State is AuthUnauthenticated){
            context.go(RouteNames.login);
          }
        },
        
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            //Theme section
            const Text('Theme',
            style: TextStyle(
              fontSize: 16, 
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 164, 127, 235),
              ),
            ),

            const SizedBox(height: 15,),

            ListenableBuilder(
            listenable: sl<ThemeService>(), 
            builder: (context , _){

              return Column(
                children: [

                  RadioListTile<ThemeMode>(

                    title: const Text('Light'),
                    value: ThemeMode.light,
                    groupValue: sl<ThemeService>().currentThemeMode,
                    onChanged: (value) {
                      sl<ThemeService>().setThemeMode(ThemeMode.light);
                    },

                  ),
                    RadioListTile<ThemeMode>(

                    title: const Text('Dark'),
                    value: ThemeMode.dark,
                    groupValue: sl<ThemeService>().currentThemeMode,
                    onChanged: (value) {
                      sl<ThemeService>().setThemeMode(ThemeMode.dark);
                    },

                  ),

                    RadioListTile<ThemeMode>(

                    title: const Text('System'),
                    value: ThemeMode.system,
                    groupValue: sl<ThemeService>().currentThemeMode,
                    onChanged: (value) {
                      sl<ThemeService>().setThemeMode(ThemeMode.system);
                    },

                  ),


                  const Divider(height: 35,),

                  //version
                  const ListTile(
                    leading: Icon(Icons.info_outline),
                    title: Text('App version' , style: TextStyle(
                    fontSize: 16, 
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 158, 124, 219),
                    ),),
                    trailing: Text('1.0.0.1'),
                  ),

                  const Divider(),

                  //logout
                  ListTile(
                  leading: Icon(Icons.info_outline),
                  )


                ],
              );

            })
          ],
        ),
        
        )
    ) ;
  }

}