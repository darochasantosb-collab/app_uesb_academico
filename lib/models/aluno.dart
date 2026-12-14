
/// 1. CLASSE ABSTRATA:
/// Funciona como um contrato ou molde base da hierarquia de entidades.
/// Não pode ser instanciada diretamente por Pessoa().
abstract class Pessoa {
  /// Atributo privado indicado pelo prefixo underscore '_'.
  late int _id;

  /// Atributo público de instância.
  String nome;

  /// Construtor posicional.
  Pessoa(this.nome);

  /// GETTER: permite ler o atributo privado.
  int get id => _id;

  /// SETTER: valida o identificador antes de guardar.
  set id(int novoId) {
    if (novoId > 0) {
      _id = novoId;
    } else {
      throw ArgumentError(
        'O identificador deve ser estritamente positivo.',
      );
    }
  }
}

/// 2. MIXIN:
/// Permite reutilizar atributos e métodos em outras classes.
mixin Ano {
  late int _ano;

  int get ano => _ano;

  set ano(int novoAno) {
    if (novoAno >= 2020 &&
        novoAno <= DateTime.now().year + 1) {
      _ano = novoAno;
    } else {
      throw ArgumentError(
        'Ano letivo inválido (deve estar entre 2020 e o próximo ano).',
      );
    }
  }
}

/// 3. SUBCLASSE CONCRETA:
/// Herda Pessoa e incorpora o mixin Ano.
class Aluno extends Pessoa with Ano {
  double nota1;
  double nota2;

  /// Construtor com parâmetros nomeados.
  Aluno({
    required String nome,
    required int id,
    required int anoLetivo,
    this.nota1 = 0.0,
    this.nota2 = 0.0,
  }) : super(nome) {
    this.id = id;
    ano = anoLetivo;
  }

  /// GETTER: calcula a média aritmética.
  double get media => (nota1 + nota2) / 2;

  /// Converte o objeto em Map para o Firestore.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'ano': ano,
      'nota1': nota1,
      'nota2': nota2,
      'media': media,
    };
  }

  /// FACTORY: reconstrói um Aluno a partir de um Map.
  factory Aluno.fromMap(Map<String, dynamic> map) {
    return Aluno(
      nome: map['nome'] as String? ?? 'Sem nome',
      id: (map['id'] as num?)?.toInt() ?? 1,
      anoLetivo:
          (map['ano'] as num?)?.toInt() ?? DateTime.now().year,
      nota1: (map['nota1'] as num?)?.toDouble() ?? 0.0,
      nota2: (map['nota2'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
