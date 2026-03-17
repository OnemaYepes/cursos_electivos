import 'package:flutter/material.dart';
import 'package:cursos_electivos/curso.dart';

class CursoScreen extends StatefulWidget {
  @override
  _CursoScreenState createState() => _CursoScreenState();
}



class _CursoScreenState extends State<CursoScreen> {
  bool _isLoading = true;
  String errorMessage = '';
  List<Curso> cursos = [];

  @override
  void initState() {
    super.initState();
    _loadCursos();
  }

  Future<void> _loadCursos() async {
    setState(() {
      _isLoading = true;
      errorMessage = '';
    });

    try {
      await Future.delayed(Duration(seconds: 2));
      setState(() {
        final List<Curso> cursos = Curso.dataset;
        this.cursos = cursos;


      });
      _isLoading = false;
    } 
    
    catch (e) {
      setState(() {
        errorMessage = 'Error al cargar los datos';
        _isLoading = false;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cursos Electivos'),
        actions: [
          ElevatedButton(onPressed: () {
            setState(() {
              cursos = Curso.organizarCursos(cursos); 
            });
          }, child: Text('Cargar nuevo orden'))
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return CircularProgressIndicator();
    } else if (errorMessage.isNotEmpty) {
      return Text(errorMessage);
    } else {
      return ListView.builder(
        itemCount: cursos.length,
        itemBuilder: (context, index) {
          final curso = cursos[index];
          curso.calcularCondicion(curso);
          return ListTile(
            leading: Text(curso.condicion),
            title: Text(curso.nombre),
            subtitle: Text('Profesor: ${curso.profesor} - Inscritos: ${curso.inscritos}/${curso.cuposMaximos}'),
            trailing: curso.esCerrado ? Icon(Icons.lock) : null,
          );
        },
      );

    }

  }

}


