import 'package:flutter/material.dart';
import 'package:ii/aceuil.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  final controllerlogin = TextEditingController();
  final controllerpassword = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 5, 5, 5), Color.fromARGB(255, 12, 12, 12)],
          ),
        ),
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
            width: 400,
            height: 350,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 217, 217, 222),
              borderRadius: BorderRadius.circular(40.0),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 15,
                )
              ],
            ),
            child: Column(
              children: [
                const Text(
                  'Connexion',
                  style: TextStyle(
                    fontSize: 28,
                    color: Color.fromARGB(255, 6, 8, 62),
                  ),
                ),
                const SizedBox(height: 30),
                TextField(
                  controller: controllerlogin,
                  decoration: InputDecoration(
                    hintText: "identifiant",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: controllerpassword,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText:  'Mot de passe',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      if((controllerlogin.text == 'admin') && (controllerpassword.text == 'admin123')){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const CatalogPage()),
                        );
                      }else{
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Identifiant ou mot de passe incorrect')),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 243, 244, 243),
                      foregroundColor: const Color.fromARGB(255, 5, 81, 63),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 10,
                    ),
                    child: const Text(
                      'SE CONNECTER',
                      style: TextStyle(
                        fontWeight: FontWeight.bold, 
                        fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
