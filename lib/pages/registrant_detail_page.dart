import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/registration_provider.dart';

class RegistrantDetailPage extends StatelessWidget {
  const RegistrantDetailPage({super.key});

  @override
  Widget build(BuildContext context) {

    final id=ModalRoute.of(context)!.settings.arguments as String;

    final data=context.read<RegistrationProvider>().findById(id);

    if(data==null){
      return const Scaffold(
        body:Center(child:Text("Data tidak ditemukan")),
      );
    }

    return Scaffold(
      appBar:AppBar(title:Text(data.name)),
      body:Padding(
        padding:const EdgeInsets.all(16),
        child:Column(
          children:[

            CircleAvatar(
              radius:50,
              child:Text(
                data.name[0].toUpperCase(),
                style:const TextStyle(fontSize:36),
              ),
            ),

            const SizedBox(height:20),

            Text(
              data.name,
              style:const TextStyle(fontSize:24,fontWeight:FontWeight.bold),
            ),

            const SizedBox(height:10),

            Text("Terdaftar: ${data.registeredTime}"),

            const SizedBox(height:30),

            ListTile(
              leading:const Icon(Icons.email),
              title:const Text("Email"),
              subtitle:Text(data.email),
            ),

            ListTile(
              leading:const Icon(Icons.person),
              title:const Text("Gender"),
              subtitle:Text(data.gender),
            ),

            ListTile(
              leading:const Icon(Icons.school),
              title:const Text("Program Studi"),
              subtitle:Text(data.program),
            ),

            ListTile(
              leading:const Icon(Icons.cake),
              title:const Text("Tanggal Lahir"),
              subtitle:Text("${data.formattedDob} (${data.age} tahun)"),
            ),

          ],
        ),
      ),
    );
  }
}