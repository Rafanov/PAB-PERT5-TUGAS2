import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/registrant_model.dart';
import '../providers/registration_provider.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _formKey = GlobalKey<FormState>();

  final nameC = TextEditingController();
  final emailC = TextEditingController();
  final passC = TextEditingController();
  final dateC = TextEditingController();

  bool hidePass = true;
  String gender = 'Laki-laki';
  String? program;
  DateTime? dob;
  bool agree = false;

  final programs = [
    'Teknik Informatika',
    'Sistem Informasi',
    'Teknik Komputer',
    'Data Science',
    'Desain Komunikasi Visual'
  ];

  Future pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2004,1,1),
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        dob = picked;
        dateC.text = '${picked.day}/${picked.month}/${picked.year}';
      });
    }
  }

  void submit() {
    if (!_formKey.currentState!.validate()) return;

    if (!agree) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Setujui syarat terlebih dahulu')));
      return;
    }

    final provider = context.read<RegistrationProvider>();

    if (provider.emailExists(emailC.text)) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Email sudah terdaftar')));
      return;
    }

    final data = Registrant(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: nameC.text,
      email: emailC.text,
      gender: gender,
      program: program!,
      dateOfBirth: dob!,
    );

    provider.addRegistrant(data);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Registrasi Berhasil"),
        content: Text("${data.name} berhasil didaftarkan"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              reset();
            },
            child: const Text("Daftar Lagi"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, "/list");
            },
            child: const Text("Lihat Daftar"),
          )
        ],
      ),
    );
  }

  void reset() {
    _formKey.currentState!.reset();
    nameC.clear();
    emailC.clear();
    passC.clear();
    dateC.clear();
    setState(() {
      gender = 'Laki-laki';
      program = null;
      dob = null;
      agree = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Registrasi Event"),
        actions: [
          Consumer<RegistrationProvider>(
            builder: (_, p, __) {
              return Badge(
                label: Text("${p.count}"),
                isLabelVisible: p.count > 0,
                child: IconButton(
                  icon: const Icon(Icons.people),
                  onPressed: () => Navigator.pushNamed(context, "/list"),
                ),
              );
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [

              TextFormField(
                controller: nameC,
                decoration: const InputDecoration(
                  labelText: "Nama",
                  border: OutlineInputBorder(),
                ),
                validator: (v){
                  if(v==null||v.isEmpty) return "Nama wajib diisi";
                  if(v.length<3) return "Minimal 3 karakter";
                  return null;
                },
              ),

              const SizedBox(height:16),

              TextFormField(
                controller: emailC,
                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
                validator: (v){
                  if(v==null||v.isEmpty) return "Email wajib diisi";
                  if(!v.contains("@")) return "Email tidak valid";
                  return null;
                },
              ),

              const SizedBox(height:16),

              TextFormField(
                controller: passC,
                obscureText: hidePass,
                decoration: InputDecoration(
                  labelText:"Password",
                  border:const OutlineInputBorder(),
                  suffixIcon:IconButton(
                    icon:Icon(hidePass?Icons.visibility_off:Icons.visibility),
                    onPressed:(){
                      setState(()=>hidePass=!hidePass);
                    },
                  ),
                ),
                validator:(v){
                  if(v==null||v.isEmpty) return "Password wajib";
                  if(v.length<8) return "Minimal 8 karakter";
                  return null;
                },
              ),

              const SizedBox(height:16),

              Row(
                children:[
                  Expanded(
                    child:RadioListTile(
                      title:const Text("Laki-laki"),
                      value:"Laki-laki",
                      groupValue:gender,
                      onChanged:(v){
                        setState(()=>gender=v!);
                      },
                    ),
                  ),
                  Expanded(
                    child:RadioListTile(
                      title:const Text("Perempuan"),
                      value:"Perempuan",
                      groupValue:gender,
                      onChanged:(v){
                        setState(()=>gender=v!);
                      },
                    ),
                  )
                ],
              ),

              DropdownButtonFormField<String>(
                value: program,
                items: programs.map((e)=>DropdownMenuItem(value:e,child:Text(e))).toList(),
                onChanged:(v)=>setState(()=>program=v),
                decoration:const InputDecoration(
                  labelText:"Program Studi",
                  border:OutlineInputBorder(),
                ),
                validator:(v){
                  if(v==null) return "Pilih program studi";
                  return null;
                },
              ),

              const SizedBox(height:16),

              TextFormField(
                controller: dateC,
                readOnly:true,
                onTap:pickDate,
                decoration:const InputDecoration(
                  labelText:"Tanggal Lahir",
                  border:OutlineInputBorder(),
                ),
                validator:(v){
                  if(v==null||v.isEmpty) return "Tanggal lahir wajib";
                  return null;
                },
              ),

              CheckboxListTile(
                value:agree,
                onChanged:(v){
                  setState(()=>agree=v??false);
                },
                title:const Text("Saya setuju dengan syarat"),
              ),

              const SizedBox(height:20),

              ElevatedButton(
                onPressed:submit,
                child:const Text("DAFTAR"),
              ),

              OutlinedButton(
                onPressed:reset,
                child:const Text("Reset"),
              )

            ],
          ),
        ),
      ),
    );
  }
}