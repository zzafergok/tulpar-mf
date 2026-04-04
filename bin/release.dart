import 'dart:io';
import 'package:intl/intl.dart';

void main(List<String> arguments) async {
  print('🚀 Versiyonlama ve Changelog güncelleme işlemi başlatılıyor...');

  // 1. Mevcut sürümü pubspec.yaml'dan oku
  final pubspecFile = File('pubspec.yaml');
  if (!pubspecFile.existsSync()) {
    print('❌ Hata: pubspec.yaml bulunamadı.');
    exit(1);
  }

  final pubspecContent = pubspecFile.readAsStringSync();
  final versionMatch = RegExp(r'^version: (.+)$', multiLine: true).firstMatch(pubspecContent);
  if (versionMatch == null) {
    print('❌ Hata: pubspec.yaml içinde version bulunamadı.');
    exit(1);
  }

  final currentFullVersion = versionMatch.group(1)!;
  final versionParts = currentFullVersion.split('+');
  final currentSemVer = versionParts[0];
  final currentBuildNumber = int.parse(versionParts.length > 1 ? versionParts[1] : '0');

  print('📦 Mevcut sürüm: $currentFullVersion');

  // 2. Git commitlerini analiz et
  // Son tag'i bul
  final lastTagResult = await Process.run('git', ['describe', '--tags', '--abbrev=0']);
  String lastTag = lastTagResult.stdout.toString().trim();
  
  List<String> commits;
  if (lastTag.isEmpty) {
    print('ℹ️  Tag bulunamadı, tüm geçmiş analiz ediliyor...');
    final gitLog = await Process.run('git', ['log', '--pretty=format:%s']);
    commits = gitLog.stdout.toString().split('\n').where((s) => s.isNotEmpty).toList();
  } else {
    print('ℹ️  Son tag: $lastTag. Bu tagden sonraki commitler analiz ediliyor...');
    final gitLog = await Process.run('git', ['log', '$lastTag..HEAD', '--pretty=format:%s']);
    commits = gitLog.stdout.toString().split('\n').where((s) => s.isNotEmpty).toList();
  }

  if (commits.isEmpty) {
    print('⚠️  Yeni commit bulunamadı. İşlem durduruluyor.');
    return;
  }

  // 3. Yeni versiyonu belirle
  int major = int.parse(currentSemVer.split('.')[0]);
  int minor = int.parse(currentSemVer.split('.')[1]);
  int patch = int.parse(currentSemVer.split('.')[2]);

  bool isMajor = false;
  bool isMinor = false;
  bool isPatch = false;

  final Map<String, List<String>> organizedCommits = {
    'Features': [],
    'Fixes': [],
    'Refactors': [],
    'Other': [],
  };

  for (var commit in commits) {
    if (commit.contains('BREAKING CHANGE') || commit.contains('feat!:')) {
      isMajor = true;
      organizedCommits['Features']!.add(commit);
    } else if (commit.startsWith('feat:')) {
      isMinor = true;
      organizedCommits['Features']!.add(commit.replaceFirst('feat:', '').trim());
    } else if (commit.startsWith('fix:')) {
      isPatch = true;
      organizedCommits['Fixes']!.add(commit.replaceFirst('fix:', '').trim());
    } else if (commit.startsWith('refactor:')) {
      isPatch = true;
      organizedCommits['Refactors']!.add(commit.replaceFirst('refactor:', '').trim());
    } else {
      organizedCommits['Other']!.add(commit);
    }
  }

  if (isMajor) {
    major++;
    minor = 0;
    patch = 0;
  } else if (isMinor) {
    minor++;
    patch = 0;
  } else if (isPatch) {
    patch++;
  } else {
    // Hiçbiri yoksa patch artır (veya kullanıcıya sor, biz varsayılan patch artırıyoruz)
    patch++;
  }

  final nextSemVer = '$major.$minor.$patch';
  final nextBuildNumber = currentBuildNumber + 1;
  final nextFullVersion = '$nextSemVer+$nextBuildNumber';

  print('✨ Yeni sürüm: $nextFullVersion');

  // 4. pubspec.yaml güncelle
  final newPubspecContent = pubspecContent.replaceFirst(
    'version: $currentFullVersion',
    'version: $nextFullVersion',
  );
  pubspecFile.writeAsStringSync(newPubspecContent);

  // 5. CHANGELOG.md güncelle
  final changelogFile = File('CHANGELOG.md');
  if (!changelogFile.existsSync()) {
    changelogFile.writeAsStringSync('# Changelog\n\nAll notable changes to this project will be documented in this file.\n');
  }

  final date = DateFormat('yyyy-MM-dd').format(DateTime.now());
  final changelogEntry = StringBuffer();
  changelogEntry.writeln('## [$nextFullVersion] - $date');

  for (var category in organizedCommits.keys) {
    if (organizedCommits[category]!.isNotEmpty) {
      changelogEntry.writeln('### $category');
      for (var commit in organizedCommits[category]!) {
        changelogEntry.writeln('- $commit');
      }
    }
  }
  changelogEntry.writeln();

  final currentChangelog = changelogFile.readAsStringSync();
  final insertIndex = currentChangelog.indexOf('## [');
  String updatedChangelog;
  if (insertIndex == -1) {
    updatedChangelog = '$currentChangelog\n$changelogEntry';
  } else {
    updatedChangelog = currentChangelog.substring(0, insertIndex) + 
                       changelogEntry.toString() + 
                       currentChangelog.substring(insertIndex);
  }
  changelogFile.writeAsStringSync(updatedChangelog);

  // 6. Git komutlarını çalıştır
  print('💾 Git işlemleri gerçekleştiriliyor...');
  
  await _runGit(['add', 'pubspec.yaml', 'CHANGELOG.md']);
  await _runGit(['commit', '-m', 'chore: release $nextFullVersion']);
  await _runGit(['tag', '-a', 'v$nextFullVersion', '-m', 'Release $nextFullVersion']);
  
  print('📤 GitHub\'a push ediliyor...');
  await _runGit(['push', 'origin', '--follow-tags']);

  print('✅ İşlem başarıyla tamamlandı: $nextFullVersion');
}

Future<void> _runGit(List<String> args) async {
  final result = await Process.run('git', args);
  if (result.exitCode != 0) {
    print('❌ Git Hata (${args.join(' ')}): ${result.stderr}');
    // Kritik olmayan hataları (örn: push yetkisi yoksa) görmezden gelmiyoruz ama 
    // kullanıcıya bildiriyoruz.
  } else {
    print('👍 Git: ${args.join(' ')}');
  }
}
