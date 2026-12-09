// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Verificar';

  @override
  String get navHome => 'Início';

  @override
  String get navTrash => 'Lixeira';

  @override
  String get navSettings => 'Configurações';

  @override
  String get reasonGroupExact => 'Idênticas byte a byte.';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos semelhantes.',
      many: '$count de fotos semelhantes.',
      one: '$count foto semelhante.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'A foto mantida é uma favorita.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'A foto mantida é o original em $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'A foto mantida tem a maior resolução.';

  @override
  String reasonKeepSharpest(String size) {
    return 'A foto mantida é a mais nítida, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'A foto mantida é a maior, $size.';
  }

  @override
  String get reasonKeepEarliest => 'A foto mantida é a cópia mais antiga.';

  @override
  String sizeBytes(String value) {
    return '$value B';
  }

  @override
  String sizeKilobytes(String value) {
    return '$value kB';
  }

  @override
  String sizeMegabytes(String value) {
    return '$value MB';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value GB';
  }

  @override
  String reasonLine(String group, String keeper) {
    return '$group $keeper';
  }

  @override
  String reasonGroupBurstSeconds(int count, int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos tiradas em ',
      many: '$count de fotos tiradas em ',
      one: '$count foto tirada em ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds segundos',
      many: '$seconds de segundos',
      one: '$seconds segundo',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos tiradas em ',
      many: '$count de fotos tiradas em ',
      one: '$count foto tirada em ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      many: '$minutes de minutos',
      one: '$minutes minuto',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos tiradas em ',
      many: '$count de fotos tiradas em ',
      one: '$count foto tirada em ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours horas',
      many: '$hours de horas',
      one: '$hours hora',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String storageFree(String size) {
    return '$size livres';
  }

  @override
  String storageUsed(String used, String total) {
    return '$used usados de $total';
  }

  @override
  String get categoryImages => 'Fotos';

  @override
  String get categoryVideos => 'Vídeos';

  @override
  String get categoryAudio => 'Áudio';

  @override
  String get categoryOther => 'Apps, sistema e outros';

  @override
  String get categoryNoPermission => 'Sem permissão';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return 'Fotos $images, vídeos $videos, áudio $audio, outros $other, livre $free';
  }

  @override
  String get rulerAudioNotMeasured => 'não medido';

  @override
  String get storageErrorBanner =>
      'Não foi possível ler o armazenamento. Mostrando os últimos valores.';

  @override
  String get storageErrorTitle => 'Armazenamento ilegível';

  @override
  String get storageErrorBody =>
      'Ocorreu um erro ao ler o armazenamento do celular. Tente novamente.';

  @override
  String get retryButton => 'Tentar novamente';

  @override
  String get loadingLabel => 'Carregando';

  @override
  String get scanTitle => 'Verificando';

  @override
  String get scanPreparing => 'Preparando';

  @override
  String get scanStageIndexing => 'Indexando a biblioteca';

  @override
  String get scanStageQuickHash => 'Comparando conteúdo';

  @override
  String get scanStageFullHash => 'Confirmando fotos idênticas';

  @override
  String get scanStageBurst => 'Procurando rajadas';

  @override
  String get scanStageAnalyze => 'Analisando cada foto';

  @override
  String get scanStageCompare => 'Comparando toda a biblioteca';

  @override
  String get scanBackgroundNotify =>
      'Você pode sair desta tela. A verificação continua e aparece em uma notificação.';

  @override
  String get scanBackground =>
      'Você pode sair desta tela. A verificação continua.';

  @override
  String get scanNotifyButton => 'Mostrar progresso em uma notificação';

  @override
  String get scanCancelButton => 'Cancelar';

  @override
  String get scanNotificationTitle => 'Verificando fotos';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => 'Progresso da verificação';

  @override
  String get compressNotificationTitle => 'Comprimindo fotos';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => 'Progresso da compressão';

  @override
  String get compressCancelButton => 'Cancelar';

  @override
  String get scanErrorTitle => 'Verificação interrompida';

  @override
  String get scanNoAccessBody =>
      'O acesso às fotos foi removido. Nada foi excluído.';

  @override
  String get scanFailedBody =>
      'Ocorreu um erro durante a verificação. Nada foi excluído.';

  @override
  String get scanGrantAccessButton => 'Permitir acesso novamente';

  @override
  String get scanProgressLabel => 'Progresso da verificação';

  @override
  String scanProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$doneString / $totalString';
  }

  @override
  String get onboardingTitle => 'Veja por que seu celular está cheio';

  @override
  String get onboardingPermissionTitle => 'Precisa de acesso a fotos e vídeos';

  @override
  String get onboardingPermissionBody =>
      'Para medir o espaço e encontrar duplicatas.';

  @override
  String get onboardingPrivacyTitle => 'As fotos nunca saem do celular';

  @override
  String get onboardingPrivacyBody => 'Toda a análise roda no celular.';

  @override
  String get onboardingControlTitle => 'Você decide o que excluir';

  @override
  String get onboardingControlBody => 'Nada é excluído sem a sua confirmação.';

  @override
  String get onboardingAnalyticsTitle => 'Enviar dados anônimos';

  @override
  String get onboardingAnalyticsBody =>
      'Número de usos e erros, sem nomes de arquivo nem fotos.';

  @override
  String get onboardingPolicyLink => 'Política de privacidade';

  @override
  String get onboardingLater => 'Mais tarde';

  @override
  String get onboardingAllow => 'Permitir acesso a fotos e vídeos';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grupos de fotos duplicadas · $size',
      many: '$count de grupos de fotos duplicadas · $size',
      one: '$count grupo de fotos duplicadas · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => 'Resultado da última verificação';

  @override
  String suggestionTrashTitle(String size) {
    return 'A lixeira guarda $size';
  }

  @override
  String get suggestionTrashBody =>
      'Continua ocupando espaço até você excluir de vez';

  @override
  String get neverScannedTitle => 'Ainda não verificado';

  @override
  String get neverScannedBody =>
      'Verifique para encontrar fotos duplicadas e rajadas. As fotos nunca saem do seu dispositivo.';

  @override
  String get noDuplicatesTitle => 'Nenhuma duplicata encontrada';

  @override
  String get noDuplicatesBody =>
      'A última verificação não encontrou fotos duplicadas nem rajadas.';

  @override
  String get limitedAccessBanner =>
      'Você permitiu apenas algumas fotos. Números e resultados da verificação estão incompletos.';

  @override
  String get limitedAccessAllowAll => 'Permitir todas';

  @override
  String get resultsTitle => 'Resultados da verificação';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'podem ser liberados de $count grupos',
      many: 'podem ser liberados de $count de grupos',
      one: 'podem ser liberados de $count grupo',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens ilegíveis ignorados',
      many: '$count de itens ilegíveis ignorados',
      one: '$count item ilegível ignorado',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos verificadas',
      many: '$count de fotos verificadas',
      one: '$count foto verificada',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => 'Filtrar grupos';

  @override
  String get filterAll => 'Todos';

  @override
  String get filterExact => '100% idênticas';

  @override
  String get filterBurst => 'Rajadas';

  @override
  String get filterSimilar => 'Semelhantes';

  @override
  String groupTitleExact(String size) {
    return '100% idênticas · libera $size';
  }

  @override
  String groupTitleBurst(String size) {
    return 'Rajada · libera $size';
  }

  @override
  String groupTitleSimilar(String size) {
    return 'Semelhantes · libera $size';
  }

  @override
  String get groupSelectLabel => 'Selecionar todas as fotos, menos a mantida';

  @override
  String get thumbKeep => 'Manter';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Foto $position, mantida, não selecionada',
      'selected': 'Foto $position, selecionada',
      'other': 'Foto $position, não selecionada',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ver mais $count fotos',
      many: 'Ver mais $count de fotos',
      one: 'Ver mais $count foto',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => 'Nenhuma foto duplicada encontrada';

  @override
  String get resultsHomeButton => 'Voltar ao Início';

  @override
  String get adLabel => 'Anúncio';

  @override
  String get resultsErrorBody =>
      'Não foi possível ler o resultado da verificação. Nada foi excluído.';

  @override
  String get resultsRescanButton => 'Verificar de novo';

  @override
  String get resultsFilterEmptyExact => 'Não restam grupos idênticos';

  @override
  String get resultsFilterEmptyBurst => 'Não restam grupos de rajadas';

  @override
  String get resultsFilterEmptyBody => 'Os outros grupos continuam aí.';

  @override
  String get resultsShowAll => 'Mostrar todos';

  @override
  String get resultsSimilarButton =>
      'Encontrar fotos semelhantes na biblioteca';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens selecionados',
      many: '$count de itens selecionados',
      one: '$count item selecionado',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro =>
      'Encontrar fotos semelhantes na biblioteca · Pro';

  @override
  String whatIfTrashNote(String size) {
    return 'Na lixeira, $size continuam ocupando espaço até você excluir de vez.';
  }

  @override
  String get similarTitle => 'Fotos semelhantes';

  @override
  String get whatIfTrashButton =>
      'Mover para a lixeira · desfazer em até 30 dias';

  @override
  String similarSummary(String groups) {
    return '$groups. Nada selecionado ainda.';
  }

  @override
  String whatIfDeleteButton(String size) {
    return 'Excluir de vez · libera $size agora';
  }

  @override
  String get similarEmptyTitle => 'Nenhuma foto semelhante encontrada';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Limpar $count itens',
      many: 'Limpar $count de itens',
      one: 'Limpar $count item',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => 'Voltar aos resultados';

  @override
  String get whatIfBarLabel => 'Itens selecionados';

  @override
  String get whatIfClose => 'Fechar';

  @override
  String get homeNoAccessTitle => 'Sem permissão para ver fotos';

  @override
  String get homeNoAccessBody =>
      'Permita o acesso para encontrar duplicatas. As fotos nunca saem do celular.';

  @override
  String get homeNoAccessButton => 'Permitir acesso';

  @override
  String get audioNotGrantedNote =>
      'A permissão de áudio não foi concedida, então esta parte é contada em “Apps, sistema e outros”.';

  @override
  String get viewProgressButton => 'Ver progresso';

  @override
  String otherSheetTitle(String size) {
    return 'Apps, sistema e outros · $size';
  }

  @override
  String get otherSheetIntro =>
      'É o restante do espaço usado depois de descontar fotos, vídeos e áudio. Inclui:';

  @override
  String get otherSheetApps => 'Apps e os dados deles';

  @override
  String get otherSheetSystem => 'O sistema operacional';

  @override
  String get otherSheetFiles => 'Documentos e outros arquivos';

  @override
  String get otherSheetNoListing =>
      'O KeepSift não pede permissão para listar esta parte.';

  @override
  String get otherSheetLimitedWarning =>
      'Esta parte ainda inclui fotos e áudio que o app não tem permissão para ver.';

  @override
  String get otherSheetPhotosWarning =>
      'Esta parte ainda inclui fotos e vídeos que o app não tem permissão para ver.';

  @override
  String get otherSheetAudioWarning =>
      'Esta parte ainda inclui áudio que o app não tem permissão para ver.';

  @override
  String get otherSheetGotIt => 'Entendi';

  @override
  String compareTitle(int position, int total) {
    return 'Comparar · $position / $total';
  }

  @override
  String get compareTitleSingle => 'Foto';

  @override
  String get comparePrevious => 'Foto anterior';

  @override
  String get compareNext => 'Próxima foto';

  @override
  String get compareErrorTitle => 'Não foi possível abrir a foto';

  @override
  String get compareErrorBody =>
      'O arquivo pode ter sido excluído ou estar danificado.';

  @override
  String get compareBack => 'Voltar';

  @override
  String compareInfoTime(int width, int height, String size, DateTime when) {
    final intl.DateFormat whenDateFormat = intl.DateFormat.Hms(localeName);
    final String whenString = whenDateFormat.format(when);

    return '$width × $height · $size · $whenString';
  }

  @override
  String compareInfoDate(int width, int height, String size, DateTime when) {
    final intl.DateFormat whenDateFormat = intl.DateFormat.yMd(localeName);
    final String whenString = whenDateFormat.format(when);

    return '$width × $height · $size · $whenString';
  }

  @override
  String groupScreenPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos',
      many: '$count de fotos',
      one: '$count foto',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => 'Grupo de fotos';

  @override
  String get groupKeepThis => 'Manter esta foto';

  @override
  String groupSelectPhoto(int position) {
    return 'Selecionar foto $position';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Ver foto $position, mantida',
      'other': 'Ver foto $position',
    });
    return '$_temp0';
  }

  @override
  String groupPhotoInfo(DateTime date, DateTime time, String size) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);
    final intl.DateFormat timeDateFormat = intl.DateFormat.jm(localeName);
    final String timeString = timeDateFormat.format(time);

    return '$dateString $timeString · $size';
  }

  @override
  String groupPhotoInfoFolder(
    DateTime date,
    DateTime time,
    String size,
    String folder,
  ) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);
    final intl.DateFormat timeDateFormat = intl.DateFormat.jm(localeName);
    final String timeString = timeDateFormat.format(time);

    return '$dateString $timeString · $size · $folder';
  }

  @override
  String get groupEmptyTitle => 'Este grupo não existe mais';

  @override
  String get groupEmptyBody =>
      'As fotos foram excluídas ou alteradas em outro lugar.';

  @override
  String get groupEmptyButton => 'Voltar aos resultados';

  @override
  String get groupErrorTitle => 'Não foi possível ler este grupo';

  @override
  String get groupErrorBody => 'Nada foi excluído.';

  @override
  String get compareKeepLower => 'Manter a foto de baixo';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens movidos para a lixeira',
      many: '$count de itens movidos para a lixeira',
      one: '$count item movido para a lixeira',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody =>
      'Nenhum espaço é liberado até você esvaziar a lixeira, ou depois de no máximo 30 dias.';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done itens movidos, ',
      many: '$done de itens movidos, ',
      one: '$done item movido, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'restam $left',
      many: 'restam $left',
      one: 'resta $left',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens não puderam ser movidos e continuam no mesmo lugar.',
      many:
          '$count de itens não puderam ser movidos e continuam no mesmo lugar.',
      one: '$count item não pôde ser movido e continua no mesmo lugar.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => 'Liberado agora';

  @override
  String get cleanupHeldInTrash => 'Ocupado na lixeira';

  @override
  String get cleanupEmptyTrashButton => 'Esvaziar a lixeira';

  @override
  String get cleanupUndoButton => 'Desfazer';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tentar $count itens de novo',
      many: 'Tentar $count de itens de novo',
      one: 'Tentar $count item de novo',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => 'Concluído';

  @override
  String get cleanupTrashing => 'Movendo para a lixeira';

  @override
  String get cleanupTrashFailed =>
      'Nada foi movido para a lixeira. Tente novamente.';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens excluídos permanentemente',
      many: '$count de itens excluídos permanentemente',
      one: '$count item excluído permanentemente',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return '$free livres de $total.';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done itens excluídos, ',
      many: '$done de itens excluídos, ',
      one: '$done item excluído, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'restam $left',
      many: 'restam $left',
      one: 'resta $left',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count itens não puderam ser excluídos e continuam no mesmo lugar.',
      many:
          '$count de itens não puderam ser excluídos e continuam no mesmo lugar.',
      one: '$count item não pôde ser excluído e continua no mesmo lugar.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => 'Excluindo';

  @override
  String get cleanupDeleteFailed =>
      'Algo deu errado ao excluir. Verifique de novo para atualizar a lista.';

  @override
  String get cleanupRestoring => 'Restaurando';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens restaurados',
      many: '$count de itens restaurados',
      one: '$count item restaurado',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done itens restaurados, ',
      many: '$done de itens restaurados, ',
      one: '$done item restaurado, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left continuam na lixeira',
      many: '$left continuam na lixeira',
      one: '$left continua na lixeira',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed =>
      'Não foi possível restaurar. Os itens continuam na lixeira.';

  @override
  String get trashHeldNote =>
      'na lixeira, ainda ocupam espaço. O sistema exclui permanentemente em até 30 dias.';

  @override
  String get historyTitle => 'Histórico de limpeza';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'restam $days dias',
      many: 'restam $days de dias',
      one: 'resta $days dia',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => 'Foto';

  @override
  String get trashItemVideo => 'Vídeo';

  @override
  String get trashEmptyTitle => 'A lixeira está vazia';

  @override
  String get trashEmptyBody =>
      'Os itens movidos para cá podem ser restaurados por 30 dias.';

  @override
  String get trashErrorTitle => 'Não foi possível ler a lixeira';

  @override
  String get trashErrorBody => 'Nada foi alterado.';

  @override
  String get trashNoAccessTitle => 'Acesso a fotos e vídeos desativado';

  @override
  String get trashNoAccessBody =>
      'Permita o acesso para ver o que está na lixeira e quanto espaço ocupa.';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote => 'Ordenado por tamanho, do maior para o menor.';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return 'Selecionar $name';
  }

  @override
  String get categoryEmptyPhotosTitle => 'Ainda não há fotos';

  @override
  String get categoryEmptyPhotosBody =>
      'As fotos deste celular vão aparecer aqui.';

  @override
  String get categoryEmptyVideosTitle => 'Ainda não há vídeos';

  @override
  String get categoryEmptyVideosBody =>
      'Os vídeos deste celular vão aparecer aqui.';

  @override
  String get categoryErrorTitle => 'Não foi possível ler a lista';

  @override
  String get categoryErrorBody => 'Tente novamente daqui a pouco.';

  @override
  String get categoryMoreFailed => 'Não foi possível carregar mais';

  @override
  String get categoryOpenFailed => 'Nenhum app consegue abrir este arquivo.';

  @override
  String get categoryNoAccessBody =>
      'Permita o acesso para listar suas fotos e vídeos por tamanho.';

  @override
  String get categoryAudioNoAccessTitle => 'Acesso ao áudio desativado';

  @override
  String get categoryAudioNoAccessBody =>
      'Usado só para esta lista. O resto do app funciona normalmente.';

  @override
  String get categoryEmptyAudioTitle => 'Ainda não há arquivos de áudio';

  @override
  String get categoryEmptyAudioBody =>
      'Os arquivos de áudio deste celular vão aparecer aqui.';

  @override
  String get categoryItemAudio => 'Arquivo de áudio';

  @override
  String get trashSelectAll => 'Selecionar tudo';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens selecionados',
      many: '$count de itens selecionados',
      one: '$count item selecionado',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => 'Itens selecionados';

  @override
  String get trashRestoreButton => 'Restaurar';

  @override
  String get trashActionsButton => 'Excluir ou restaurar';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens excluídos permanentemente',
      many: '$count de itens excluídos permanentemente',
      one: '$count item excluído permanentemente',
    );
    return '$_temp0 · $size liberados';
  }

  @override
  String get trashDeleteFailed =>
      'Não foi possível excluir. A lista foi lida novamente.';

  @override
  String get historyFreedNote =>
      'liberados ao excluir permanentemente. Mover para a lixeira não conta.';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · $size liberados';
  }

  @override
  String get historyEmptyTitle => 'Nenhuma limpeza ainda';

  @override
  String get historyEmptyBody =>
      'Cada exclusão ou restauração é registrada aqui.';

  @override
  String get historyErrorTitle => 'Não foi possível ler o histórico';

  @override
  String get historyErrorBody => 'Suas fotos não foram afetadas.';

  @override
  String get settingsPolicyOffline =>
      'Sem rede, então ainda não dá para abrir a política de privacidade.';

  @override
  String get settingsAdChoices => 'Opções de privacidade de anúncios';

  @override
  String get settingsAdChoicesOffline =>
      'Sem rede, então ainda não dá para abrir as opções de privacidade de anúncios.';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageSystem => 'Padrão do sistema';

  @override
  String get translationReportTitle => 'Reportar erro de tradução';

  @override
  String get translationReportSubject => 'Erro de tradução no KeepSift';

  @override
  String translationReportBody(String language, String version) {
    return 'Tela:\n\nTexto errado:\n\nTexto sugerido:\n\n---\nIdioma do app: $language\nVersão do app: $version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => 'Compra única, sem assinatura.';

  @override
  String get proColFeature => 'Recurso';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => 'Incluído';

  @override
  String get proFeatureAnalysis => 'Análise de espaço, What-if, motivos';

  @override
  String get proFeatureDuplicates => 'Fotos duplicadas e em rajada';

  @override
  String get proFeatureSimilar => 'Fotos semelhantes em toda a biblioteca';

  @override
  String get proFeatureAds => 'Anúncios';

  @override
  String get proNotIncluded => 'Não incluído';

  @override
  String get proAdsFree => 'Sim';

  @override
  String get proAdsPro => 'Não';

  @override
  String proBuyButton(String price) {
    return 'Comprar uma vez · $price';
  }

  @override
  String get proPriceLoading => 'Obtendo o preço…';

  @override
  String get proPriceError =>
      'Não foi possível obter o preço. Verifique sua conexão de rede.';

  @override
  String get proPending =>
      'Compra pendente. O Pro é ativado quando o Google Play confirmar.';

  @override
  String get proNotFound => 'Nenhuma compra encontrada nesta conta.';

  @override
  String get proRestoreFailed =>
      'Não foi possível acessar o Google Play. Tente novamente.';

  @override
  String get proBuyFailed =>
      'Não foi possível concluir a compra. Tente novamente.';

  @override
  String get proSuccessTitle => 'KeepSift Pro ativado';

  @override
  String get proSuccessBody => 'Os anúncios estão desativados.';

  @override
  String get proContinue => 'Continuar';

  @override
  String get proRestoreButton => 'Restaurar compra';

  @override
  String get proClose => 'Fechar';

  @override
  String get settingsProSubtitle => 'Sem anúncios, compra única';

  @override
  String get settingsProOwned => 'Ativado. Sem anúncios.';

  @override
  String get settingsProPending => 'Aguardando a confirmação do Google Play';

  @override
  String get proRestoredSnack => 'Pro restaurado';

  @override
  String get settingsSensitivityTitle => 'Sensibilidade de fotos semelhantes';

  @override
  String get settingsSensitivityBody => 'Mais rigoroso, menos erros.';

  @override
  String get settingsSensitivityLabel => 'Sensibilidade';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => 'Comprimir fotos';

  @override
  String get compressLevelLabel => 'Nível de compressão';

  @override
  String get compressLevelSafe => 'Seguro';

  @override
  String get compressLevelBalanced => 'Equilibrado';

  @override
  String get compressLevelMax => 'Máximo';

  @override
  String get compressDescSafe =>
      'Mantém a resolução total, a data e os detalhes de cada foto.';

  @override
  String get compressDescBalanced =>
      'Reduz o tamanho de forma moderada e mantém a data e os detalhes de cada foto.';

  @override
  String get compressDescMax =>
      'Gera os menores arquivos e mantém a data e os detalhes de cada foto. Detalhes finos podem ficar mais suaves.';

  @override
  String get compressFilterLabel => 'Estado da compressão';

  @override
  String get compressFilterNot => 'Não comprimidas';

  @override
  String get compressFilterDone => 'Comprimidas';

  @override
  String get compressDoneNote =>
      'Inclui originais comprimidos e suas cópias. Não podem ser comprimidos de novo.';

  @override
  String get compressBadge => 'Comprimida';

  @override
  String compressPhotoDone(int position) {
    return 'Foto $position, comprimida';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → cerca de $after';
  }

  @override
  String get compressKept => 'Suas fotos originais não são alteradas.';

  @override
  String get compressPick => 'Escolha fotos para ver a estimativa.';

  @override
  String get compressEstimating => 'Comprimindo algumas fotos para estimar…';

  @override
  String get compressEstimateFailed => 'Não foi possível estimar a economia.';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Comprimir $count fotos',
      many: 'Comprimir $count fotos',
      one: 'Comprimir $count foto',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning =>
      'Uma verificação está em andamento. Você poderá comprimir quando ela terminar.';

  @override
  String get compressNoLocation =>
      'As cópias comprimidas não manterão onde a foto foi tirada, porque a leitura da localização nas fotos não é permitida.';

  @override
  String get compressAllow => 'Permitir';

  @override
  String get compressEmptyTitle => 'Nenhuma foto para comprimir';

  @override
  String get compressEmptyBody =>
      'Suas fotos já são pequenas ou o acesso não é permitido.';

  @override
  String get compressAllDoneTitle => 'Não há mais fotos para comprimir';

  @override
  String get compressAllDoneBody =>
      'As fotos comprimidas estão em Comprimidas.';

  @override
  String get compressViewDone => 'Ver fotos comprimidas';

  @override
  String get compressErrorTitle => 'Não foi possível ler suas fotos';

  @override
  String get compressErrorBody => 'Nenhum arquivo foi criado ou apagado.';

  @override
  String get compressBusy =>
      'Uma verificação está em andamento. Tente de novo quando terminar.';

  @override
  String get compressStartFailed =>
      'Não foi possível começar a comprimir. Tente de novo.';

  @override
  String get compressRunTitle => 'Comprimindo';

  @override
  String compressProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$doneString / $totalString';
  }

  @override
  String get compressPreparing => 'Preparando';

  @override
  String get compressProgressLabel => 'Progresso da compressão';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cópias comprimidas criadas',
      many: '$count de cópias comprimidas criadas',
      one: '$count cópia comprimida criada',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => 'Salvas em Pictures/KeepSift.';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done fotos comprimidas, ',
      many: '$done de fotos comprimidas, ',
      one: '$done foto comprimida, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped ignoradas',
      many: '$skipped ignoradas',
      one: '$skipped ignorada',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Não foi possível ler $count fotos.',
      many: 'Não foi possível ler $count de fotos.',
      one: 'Não foi possível ler $count foto.',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count fotos já são pequenas o bastante; comprimir não economiza mais nada.',
      many:
          '$count de fotos já são pequenas o bastante; comprimir não economiza mais nada.',
      one:
          '$count foto já é pequena o bastante; comprimir não economiza mais nada.',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Parou após $count fotos',
      many: 'Parou após $count de fotos',
      one: 'Parou após $count foto',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sem espaço após $count fotos',
      many: 'Sem espaço após $count de fotos',
      one: 'Sem espaço após $count foto',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'As $count cópias criadas foram mantidas.',
      many: 'Os $count de cópias criadas foram mantidos.',
      one: 'A cópia criada foi mantida.',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint =>
      'Mova os originais para a lixeira e depois exclua de vez para liberar espaço.';

  @override
  String get compressResultNoAccess => 'O acesso às fotos foi removido.';

  @override
  String get compressResultFailed => 'Algo deu errado ao comprimir.';

  @override
  String get compressResultOriginals => 'Originais, intactos';

  @override
  String get compressResultCopies => 'Cópias novas';

  @override
  String compressResultExtra(String size) {
    return 'Seu celular agora usa $size a mais. O espaço só diminui depois que os originais forem excluídos de vez.';
  }

  @override
  String get compressTrashOriginalsButton => 'Mover originais para a lixeira';

  @override
  String get compressKeepOriginalsButton => 'Manter originais';

  @override
  String get compressCopiesGone =>
      'As cópias comprimidas sumiram ou mudaram, então os originais ficam.';

  @override
  String get compressNoSpaceTitle => 'Sem espaço para as cópias';

  @override
  String get compressNoSpaceBody =>
      'Seus originais não foram alterados. Libere espaço e tente de novo.';

  @override
  String get compressFailedTitle => 'Não foi possível comprimir as fotos';

  @override
  String get compressFailedBody =>
      'Seus originais não foram alterados. Nenhuma cópia foi criada.';

  @override
  String get compressNoAccessBody =>
      'O acesso às fotos foi removido. Seus originais não foram alterados.';

  @override
  String get compressAllSmallTitle => 'As fotos já são pequenas o bastante';

  @override
  String get compressAllSmallBody =>
      'Comprimir não liberaria espaço, então nenhuma cópia foi criada. Seus originais não foram alterados.';

  @override
  String get homeToolsTitle => 'Ferramentas';

  @override
  String get proFeatureCompress => 'Comprimir fotos para economizar espaço';
}
