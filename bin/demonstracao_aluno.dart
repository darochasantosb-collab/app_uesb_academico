
import '../lib/models/aluno.dart';

void main() {
  // 1. Criando o objeto Aluno Maria.
  final aluno = Aluno(
    nome: 'Maria',
    id: 1234,
    anoLetivo: DateTime.now().year,
    nota1: 8.0,
    nota2: 6.0,
  );

  print('--- DADOS DO ALUNO ---');
  print('Nome: ${aluno.nome}');
  print('Matrícula: ${aluno.id}');
  print('Ano letivo: ${aluno.ano}');
  print('Nota 1: ${aluno.nota1}');
  print('Nota 2: ${aluno.nota2}');

  // 2. Consultando a média.
  print('\n--- MÉDIA ---');
  print('Média: ${aluno.media}');

  // 3. Convertendo o objeto para Map.
  final dadosMap = aluno.toMap();

  print('\n--- OBJETO CONVERTIDO PARA MAP ---');
  print(dadosMap);

  // 4. Reconstruindo um objeto a partir do Map.
  final alunoReconstruido = Aluno.fromMap(dadosMap);

  print('\n--- ALUNO RECONSTRUÍDO ---');
  print('Nome: ${alunoReconstruido.nome}');
  print('Matrícula: ${alunoReconstruido.id}');
  print('Média: ${alunoReconstruido.media}');

  // 5. Testando matrícula inválida.
  print('\n--- TESTE DE MATRÍCULA INVÁLIDA ---');
  try {
    aluno.id = 0;
  } catch (erro) {
    print('Erro esperado: $erro');
  }

  // 6. Testando ano letivo inválido.
  print('\n--- TESTE DE ANO INVÁLIDO ---');
  try {
    aluno.ano = 2019;
  } catch (erro) {
    print('Erro esperado: $erro');
  }
}
