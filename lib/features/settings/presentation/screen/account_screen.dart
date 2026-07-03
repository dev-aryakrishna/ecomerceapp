import 'package:ecomerceapp/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ecomerceapp/features/auth/presentation/bloc/auth_state.dart';
import 'package:ecomerceapp/router/route_names.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreen();
}

class _AccountScreen extends State<AccountScreen> {
  bool _isEditing = false;
  late TextEditingController _nameController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account'),
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.check : Icons.edit),
            onPressed: () {
              setState(() {
                _isEditing = !_isEditing;
              });
            },
          ),

          IconButton(
            icon:Icon(Icons.settings),
            onPressed:(){
              context.push(RouteNames.settings);
            } )
        ],
      ),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthLoggedOut) {
            context.go(RouteNames.login);
          }
        },
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            String fullName = '';
            String email = '';
            if (state is AuthAuthenticated) {
              _nameController.text = state.fullName ?? '';
              _emailController.text = state.email ?? '';
            }
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
              const SizedBox(height: 16), 
              const CircleAvatar(
                radius : 40,
                child:Icon(Icons.person)
              ),
              
              //name
              const SizedBox(height: 16), 
              _isEditing ? TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  border: OutlineInputBorder()
                ),
              ):ListTile(
                leading: const Icon(Icons.person_2_outlined),
                title: const Text('Full Name'),
                subtitle: Text(fullName.isEmpty?'N/A': fullName),
              ),

              const SizedBox(height: 16,),

              //email
              _isEditing ? TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  border: OutlineInputBorder()
                ),
              ):ListTile(
                leading: const Icon(Icons.email_outlined),
                title: const Text('email'),
                subtitle: Text(email.isEmpty?'N/A': email),
              ),
              const SizedBox(height: 16,),

              //savebutton
              if(_isEditing)
              ElevatedButton(
              onPressed: (){
                setState(() => _isEditing = false);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('profile updated')));
              }, child: Text('save changes')),




              

              

           
              ],
            );
          },
        ),
      ),
    );
  }
}
