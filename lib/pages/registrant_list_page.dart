import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/registration_provider.dart';

class RegistrantListPage extends StatelessWidget {
  const RegistrantListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Consumer<RegistrationProvider>(
          builder: (_,p,__){
            return Text("Daftar Peserta (${p.count})");
          },
        ),
      ),
      body: Consumer<RegistrationProvider>(
        builder:(_,p,__){

          if(p.registrants.isEmpty){
            return const Center(
              child:Text("Belum ada pendaftar"),
            );
          }

          return ListView.builder(
            itemCount:p.registrants.length,
            itemBuilder:(ctx,i){

              final r=p.registrants[i];

              return Card(
                child:ListTile(
                  leading:CircleAvatar(
                    child:Text(r.name[0].toUpperCase()),
                  ),
                  title:Text(r.name),
                  subtitle:Text("${r.program} • ${r.email}"),
                  trailing:IconButton(
                    icon:const Icon(Icons.delete,color:Colors.red),
                    onPressed:(){
                      p.removeRegistrant(r.id);
                    },
                  ),
                  onTap:(){
                    Navigator.pushNamed(
                      context,
                      "/detail",
                      arguments:r.id,
                    );
                  },
                ),
              );
            },
          );

        },
      ),
    );
  }
}