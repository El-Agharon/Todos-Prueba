import "dart:io";
import 'package:flutter/material.dart';
import "package:image_picker/image_picker.dart";
import 'package:gal/gal.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      home: CameraScreeen(),
    );
  }
}


class CameraScreeen extends StatefulWidget {
  const CameraScreeen({super.key});

  @override
  State<CameraScreeen> createState() => _CameraScreeenState();
}

class _CameraScreeenState extends State<CameraScreeen> {

  File? _image;
  final ImagePicker _picker = ImagePicker();  


  Future<void> _takePhoto() async{
    final XFile? photo = await _picker.pickImage(
      source: ImageSource.camera
      );

    if (photo != null){
      final File imageFile = File(photo.path);
      // Guardar en galeria
      final result = await Gal.putImage(imageFile.path);
      
      // Print para el Backend
      // print("Resultado guardado: $result");

      setState(() {
        _image = imageFile;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Imagen Guardada en la Galería")
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Práctica de Cámara"),
        centerTitle: true,
      ),
      body: Center(
        child: _image == null 
          ? const Text("No hay imagen seleccionada")
          : Image.file(_image!),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _takePhoto,
        child: const Icon(Icons.camera_alt),
      ),
    );
  }
}



