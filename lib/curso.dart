class Curso {
  String nombre;
  String profesor;
  int inscritos;
  int cuposMaximos;
  bool esCerrado;
  String condicion;

  Curso({
    required this.nombre,
    required this.profesor,
    required this.inscritos,
    required this.cuposMaximos,
    required this.esCerrado,
    this.condicion = "",
  });

  void calcularCondicion(Curso curso) {
    int cuposrestantes = curso.cuposMaximos - curso.inscritos;

    if (curso.inscritos >= curso.cuposMaximos) {
      curso.condicion = "Crítico";
    }
    else if (cuposrestantes <= 3 && cuposrestantes >= 1) {
      curso.condicion = "Alerta";
    }
    else if (curso.esCerrado) {
      curso.condicion = "Bloqueado";
    }
    else {
      curso.condicion = "Normal";
    }
  }

  static List<Curso> organizarCursos(List<Curso> cursos) {
    List<Curso> bloqueado = [];
    List<Curso> critico = [];
    List<Curso> alerta = [];
    List<Curso> normal = [];

    for (var curso in cursos) {
      if (curso.condicion == "Bloqueado") {
        bloqueado.add(curso);
      }
      else if (curso.condicion == "Crítico") {
        critico.add(curso);
      }
      else if (curso.condicion == "Alerta") {
        alerta.add(curso);
      }
      else {
        normal.add(curso);
      }
    }
    List<Curso> resultado = [];

    resultado.addAll(bloqueado);
    resultado.addAll(critico);
    resultado.addAll(alerta);
    resultado.addAll(normal);

    return resultado;
  }

  static final List<Curso> dataset = [
    Curso(
      nombre: 'Creatividad e Innovación',
      profesor: 'Prof. Torres',
      inscritos: 30,
      cuposMaximos: 30,
      esCerrado: false,
    ),
    Curso(
      nombre: 'Teatro universitario',
      profesor: 'Prof. Salas',
      inscritos: 12,
      cuposMaximos: 15,
      esCerrado: false,
    ),
    Curso(
      nombre: 'Francés básico',
      profesor: 'Prof. Jaramillo',
      inscritos: 8,
      cuposMaximos: 25,
      esCerrado: false,
    ),
    Curso(
      nombre: 'Introducción al ajedrez',
      profesor: 'Prof. Quintero',
      inscritos: 18,
      cuposMaximos: 20,
      esCerrado: false,
    ),
    Curso(
      nombre: 'Narrativas transmedia',
      profesor: 'Prof. Rojas',
      inscritos: 14,
      cuposMaximos: 25,
      esCerrado: true,
    ),
    Curso(
      nombre: 'Cultura japonesa',
      profesor: 'Prof. Duarte',
      inscritos: 22,
      cuposMaximos: 24,
      esCerrado: false,
    ),
  ];

}