

import 'package:flutter_test/flutter_test.dart';
import 'package:app_uesb_academico/models/aluno.dart';
import 'package:app_uesb_academico/services/database_service.dart';

void main() {
  group('Testes do DatabaseService', () {
    test('Deve criar uma única instância (Singleton)', () {
      final servico1 = DatabaseService();
      final servico2 = DatabaseService();

      expect(identical(servico1, servico2), isTrue);
    });

    test('Deve converter aluno para Map e reconstruir o objeto', () {
      final aluno = Aluno(
        nome: 'Maria',
        id: 1234,
        anoLetivo: 2026,
        nota1: 8.0,
        nota2: 6.0,
      );

      final mapa = aluno.toMap();
      final alunoReconstruido = Aluno.fromMap(mapa);

      expect(alunoReconstruido.nome, 'Maria');
      expect(alunoReconstruido.id, 1234);
      expect(alunoReconstruido.ano, 2026);
      expect(alunoReconstruido.media, 7.0);
    });
  });
}