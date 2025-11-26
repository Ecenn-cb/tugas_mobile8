import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tugasmobile8/models/theme_provider.dart';
import 'package:provider/provider.dart';

class ThemeSetting extends StatefulWidget {
  const ThemeSetting({super.key});

  @override
  State<ThemeSetting> createState() => _ThemeSettingState();

}

class _ThemeSettingState extends State<ThemeSetting>{
  //ini controller buat ngatur teks yang diketik 
  final TextEditingController _controller = TextEditingController();
  //ini List yang menyimpan nama tipdat String pake List
  List<String> daftarNama = [];

  void _simpanData() async{
    final pref = await SharedPreferences.getInstance();
    pref.setStringList("daftarNama", daftarNama);
  }

  void _muatData() async {
    final pref = await SharedPreferences.getInstance();
    final data = pref.getStringList("daftarNama");

    if(data != null){
      setState(() {
        daftarNama = data;
      });
    }
  }

  void initState(){
    super.initState();
    _muatData();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Pengaturan Tema'), centerTitle: true),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    themeProvider.isDarkMode ? 'Tema Gelap' : 'Tema Terang',
                  ),
                  SizedBox(width: 20),
                  Switch(
                    value: themeProvider.isDarkMode,
                    onChanged: (value) {
                      Provider.of<ThemeProvider>(
                        context,
                        listen: false,
                      ).toggleTheme(value);
                    },
                  ),
                ],
              ),

              SizedBox(height: 20),

              TextField(
                controller: _controller,
                decoration: InputDecoration(
                  labelText: 'Masukkan nama',
                  border: OutlineInputBorder(),
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    daftarNama.add(_controller.text);
                  });

                  _simpanData();
                  _controller.clear();
                },
                child: Text('Tambah Nama'),
              ),

              Expanded(
                child: ListView.builder(
                  itemCount: daftarNama.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(daftarNama[index]),
                      trailing: IconButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                title: Text('Hapus Nama'),
                                content: Text('Yakin mau hapus?'),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      setState(() {
                                        daftarNama.removeAt(index);
                                      });

                                      _simpanData();
                                      Navigator.pop(context);
                                    },
                                    child: Text('Hapus'),
                                  )
                                ],
                              );
                            },
                          );
                        },
                        icon: Icon(Icons.delete)
                      ),
                    );
                  },
                )
              ),
            ],
          ),
        ),
      ),
    );
  }

}

