import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pertemuan13_test/main.dart';

void main() {
  testWidgets('Menampilkan pesan kosong saat aplikasi dibuka', (tester) async {
    await tester.pumpWidget(const CatatTugasApp());

    expect(find.text('CatatTugas'), findsOneWidget);
    expect(find.text('Belum ada tugas'), findsOneWidget);
  });

  testWidgets('Menolak judul kosong', (tester) async {
    await tester.pumpWidget(const CatatTugasApp());

    await tester.tap(find.text('Tambah'));
    await tester.pump();

    expect(find.text('Judul wajib diisi'), findsOneWidget);
    expect(find.text('Belum ada tugas'), findsOneWidget);
  });

  testWidgets('Menambah, mencentang, dan menghapus tugas', (tester) async {
    await tester.pumpWidget(const CatatTugasApp());

    await tester.enterText(find.byType(TextField), 'Belajar Maestro');
    await tester.tap(find.text('Tambah'));
    await tester.pump();

    expect(find.text('Belajar Maestro'), findsOneWidget);
    expect(find.text('Belum selesai: 1'), findsOneWidget);
    expect(find.text('Belum ada tugas'), findsNothing);

    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    expect(find.text('Belum selesai: 0'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pump();
    expect(find.text('Belajar Maestro'), findsNothing);
    expect(find.text('Belum ada tugas'), findsOneWidget);
  });

  testWidgets('Tombol Hapus semua mengosongkan daftar', (tester) async {
    await tester.pumpWidget(const CatatTugasApp());

    await tester.enterText(find.byType(TextField), 'Tugas 1');
    await tester.tap(find.text('Tambah'));
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'Tugas 2');
    await tester.tap(find.text('Tambah'));
    await tester.pump();

    expect(find.text('Belum selesai: 2'), findsOneWidget);

    await tester.tap(find.text('Hapus semua'));
    await tester.pump();

    expect(find.text('Belum ada tugas'), findsOneWidget);
  });
}
