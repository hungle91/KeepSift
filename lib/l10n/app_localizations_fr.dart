// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Analyser';

  @override
  String get navHome => 'Accueil';

  @override
  String get navTrash => 'Corbeille';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get reasonGroupExact => 'Identiques octet par octet.';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos similaires.',
      many: '$count de photos similaires.',
      one: '$count photo similaire.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'La photo conservée est un favori.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'La photo conservée est l\'original dans $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'La photo conservée a la meilleure résolution.';

  @override
  String reasonKeepSharpest(String size) {
    return 'La photo conservée est la plus nette, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'La photo conservée est la plus lourde, $size.';
  }

  @override
  String get reasonKeepEarliest =>
      'La photo conservée est la copie la plus ancienne.';

  @override
  String sizeBytes(String value) {
    return '$value o';
  }

  @override
  String sizeKilobytes(String value) {
    return '$value ko';
  }

  @override
  String sizeMegabytes(String value) {
    return '$value Mo';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value Go';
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
      other: '$count photos prises en ',
      many: '$count de photos prises en ',
      one: '$count photo prise en ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds secondes',
      many: '$seconds de secondes',
      one: '$seconds seconde',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos prises en ',
      many: '$count de photos prises en ',
      one: '$count photo prise en ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      many: '$minutes de minutes',
      one: '$minutes minute',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos prises en ',
      many: '$count de photos prises en ',
      one: '$count photo prise en ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures',
      many: '$hours d\'heures',
      one: '$hours heure',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String storageFree(String size) {
    return '$size libres';
  }

  @override
  String storageUsed(String used, String total) {
    return '$used utilisés sur $total';
  }

  @override
  String get categoryImages => 'Photos';

  @override
  String get categoryVideos => 'Vidéos';

  @override
  String get categoryAudio => 'Audio';

  @override
  String get categoryOther => 'Applis, système et autres';

  @override
  String get categoryNoPermission => 'Non autorisé';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return 'Photos $images, vidéos $videos, audio $audio, autres $other, libre $free';
  }

  @override
  String get rulerAudioNotMeasured => 'non mesuré';

  @override
  String get storageErrorBanner =>
      'Impossible de lire le stockage. Affichage des derniers chiffres.';

  @override
  String get storageErrorTitle => 'Stockage illisible';

  @override
  String get storageErrorBody =>
      'Erreur lors de la lecture du stockage du téléphone. Réessayez.';

  @override
  String get retryButton => 'Réessayer';

  @override
  String get loadingLabel => 'Chargement';

  @override
  String get scanTitle => 'Analyse en cours';

  @override
  String get scanPreparing => 'Préparation';

  @override
  String get scanStageIndexing => 'Indexation de la photothèque';

  @override
  String get scanStageQuickHash => 'Comparaison du contenu';

  @override
  String get scanStageFullHash => 'Confirmation des photos identiques';

  @override
  String get scanStageBurst => 'Recherche des rafales';

  @override
  String get scanStageAnalyze => 'Analyse de chaque photo';

  @override
  String get scanStageCompare => 'Comparaison de toute la photothèque';

  @override
  String get scanBackgroundNotify =>
      'Vous pouvez quitter cet écran. L\'analyse continue et s\'affiche dans une notification.';

  @override
  String get scanBackground =>
      'Vous pouvez quitter cet écran. L\'analyse continue.';

  @override
  String get scanNotifyButton => 'Progression dans une notification';

  @override
  String get scanCancelButton => 'Annuler';

  @override
  String get scanNotificationTitle => 'Analyse des photos';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => 'Progression de l\'analyse';

  @override
  String get compressNotificationTitle => 'Compression des photos';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => 'Progression de la compression';

  @override
  String get compressCancelButton => 'Annuler';

  @override
  String get scanErrorTitle => 'Analyse interrompue';

  @override
  String get scanNoAccessBody =>
      'L\'accès aux photos a été retiré. Rien n\'a été supprimé.';

  @override
  String get scanFailedBody =>
      'Une erreur est survenue pendant l\'analyse. Rien n\'a été supprimé.';

  @override
  String get scanGrantAccessButton => 'Réautoriser l\'accès';

  @override
  String get scanProgressLabel => 'Progression de l\'analyse';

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
  String get onboardingTitle => 'Voyez pourquoi votre téléphone est plein';

  @override
  String get onboardingPermissionTitle => 'Accès aux photos et vidéos requis';

  @override
  String get onboardingPermissionBody =>
      'Pour mesurer l\'espace et trouver les doublons.';

  @override
  String get onboardingPrivacyTitle => 'Les photos restent sur le téléphone';

  @override
  String get onboardingPrivacyBody =>
      'Toute l\'analyse se fait sur le téléphone.';

  @override
  String get onboardingControlTitle => 'Vous décidez de ce qui est supprimé';

  @override
  String get onboardingControlBody =>
      'Rien n\'est supprimé sans votre confirmation.';

  @override
  String get onboardingAnalyticsTitle => 'Envoyer des données anonymes';

  @override
  String get onboardingAnalyticsBody =>
      'Usages et erreurs, sans nom de fichier ni photo.';

  @override
  String get onboardingPolicyLink => 'Politique de confidentialité';

  @override
  String get onboardingLater => 'Plus tard';

  @override
  String get onboardingAllow => 'Autoriser l\'accès aux photos et vidéos';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groupes de photos en double · $size',
      many: '$count de groupes de photos en double · $size',
      one: '$count groupe de photos en double · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => 'Résultat de la dernière analyse';

  @override
  String suggestionTrashTitle(String size) {
    return 'La corbeille occupe $size';
  }

  @override
  String get suggestionTrashBody =>
      'Occupe encore de la place jusqu’à la suppression définitive';

  @override
  String get neverScannedTitle => 'Pas encore analysé';

  @override
  String get neverScannedBody =>
      'Lancez une analyse pour trouver les doublons et les rafales. Les photos ne quittent jamais votre appareil.';

  @override
  String get noDuplicatesTitle => 'Aucun doublon trouvé';

  @override
  String get noDuplicatesBody =>
      'La dernière analyse n\'a trouvé ni photo en double ni rafale.';

  @override
  String get limitedAccessBanner =>
      'Vous n\'avez autorisé que certaines photos. Les chiffres et les résultats sont incomplets.';

  @override
  String get limitedAccessAllowAll => 'Tout autoriser';

  @override
  String get resultsTitle => 'Résultats de l’analyse';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'peuvent être libérés dans $count groupes',
      many: 'peuvent être libérés dans $count de groupes',
      one: 'peuvent être libérés dans $count groupe',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments illisibles ignorés',
      many: '$count d’éléments illisibles ignorés',
      one: '$count élément illisible ignoré',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos examinées',
      many: '$count de photos examinées',
      one: '$count photo examinée',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => 'Filtrer les groupes';

  @override
  String get filterAll => 'Tous';

  @override
  String get filterExact => '100 % identiques';

  @override
  String get filterBurst => 'Rafales';

  @override
  String get filterSimilar => 'Similaires';

  @override
  String groupTitleExact(String size) {
    return '100 % identiques · libère $size';
  }

  @override
  String groupTitleBurst(String size) {
    return 'Rafale · libère $size';
  }

  @override
  String groupTitleSimilar(String size) {
    return 'Similaires · libère $size';
  }

  @override
  String get groupSelectLabel =>
      'Sélectionner toutes les photos sauf celle conservée';

  @override
  String get thumbKeep => 'Conserver';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Photo $position, conservée, non sélectionnée',
      'selected': 'Photo $position, sélectionnée',
      'other': 'Photo $position, non sélectionnée',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Voir $count photos de plus',
      many: 'Voir $count de photos de plus',
      one: 'Voir $count photo de plus',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => 'Aucune photo en double trouvée';

  @override
  String get resultsHomeButton => 'Retour à l’accueil';

  @override
  String get adLabel => 'Annonce';

  @override
  String get resultsErrorBody =>
      'Impossible de lire le résultat de l’analyse. Rien n’a été supprimé.';

  @override
  String get resultsRescanButton => 'Analyser à nouveau';

  @override
  String get resultsFilterEmptyExact => 'Plus aucun groupe identique';

  @override
  String get resultsFilterEmptyBurst => 'Plus aucun groupe de rafales';

  @override
  String get resultsFilterEmptyBody => 'Les autres groupes sont toujours là.';

  @override
  String get resultsShowAll => 'Tout afficher';

  @override
  String get resultsSimilarButton =>
      'Trouver les photos similaires de la photothèque';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments sélectionnés',
      many: '$count d’éléments sélectionnés',
      one: '$count élément sélectionné',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro =>
      'Trouver les photos similaires de la photothèque · Pro';

  @override
  String whatIfTrashNote(String size) {
    return 'Dans la corbeille, $size occupe encore de l’espace jusqu’à la suppression définitive.';
  }

  @override
  String get similarTitle => 'Photos similaires';

  @override
  String get whatIfTrashButton =>
      'Mettre à la corbeille · annulation sous 30 jours';

  @override
  String similarSummary(String groups) {
    return '$groups. Rien n’est sélectionné pour l’instant.';
  }

  @override
  String whatIfDeleteButton(String size) {
    return 'Supprimer définitivement · libère $size maintenant';
  }

  @override
  String get similarEmptyTitle => 'Aucune photo similaire trouvée';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nettoyer $count éléments',
      many: 'Nettoyer $count d’éléments',
      one: 'Nettoyer $count élément',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => 'Retour aux résultats';

  @override
  String get whatIfBarLabel => 'Éléments sélectionnés';

  @override
  String get whatIfClose => 'Fermer';

  @override
  String get homeNoAccessTitle => 'Pas d\'accès aux photos';

  @override
  String get homeNoAccessBody =>
      'Autorisez l\'accès pour trouver les doublons. Les photos ne quittent jamais votre téléphone.';

  @override
  String get homeNoAccessButton => 'Autoriser l\'accès';

  @override
  String get audioNotGrantedNote =>
      'L\'accès à l\'audio n\'est pas autorisé : cette part est comptée dans « Applis, système et autres ».';

  @override
  String get viewProgressButton => 'Voir la progression';

  @override
  String otherSheetTitle(String size) {
    return 'Applis, système et autres · $size';
  }

  @override
  String get otherSheetIntro =>
      'Il s\'agit du reste de l\'espace utilisé, après retrait des photos, vidéos et audio. Il comprend :';

  @override
  String get otherSheetApps => 'Applis et leurs données';

  @override
  String get otherSheetSystem => 'Le système d\'exploitation';

  @override
  String get otherSheetFiles => 'Documents et autres fichiers';

  @override
  String get otherSheetNoListing =>
      'KeepSift ne demande pas l\'autorisation de lister cette partie.';

  @override
  String get otherSheetLimitedWarning =>
      'Cette partie comprend encore des photos et de l\'audio que l\'app n\'est pas autorisée à voir.';

  @override
  String get otherSheetPhotosWarning =>
      'Cette partie comprend encore des photos et des vidéos que l\'app n\'est pas autorisée à voir.';

  @override
  String get otherSheetAudioWarning =>
      'Cette partie comprend encore de l\'audio que l\'app n\'est pas autorisée à voir.';

  @override
  String get otherSheetGotIt => 'Compris';

  @override
  String compareTitle(int position, int total) {
    return 'Comparer · $position / $total';
  }

  @override
  String get compareTitleSingle => 'Photo';

  @override
  String get comparePrevious => 'Photo précédente';

  @override
  String get compareNext => 'Photo suivante';

  @override
  String get compareErrorTitle => 'Impossible d’ouvrir la photo';

  @override
  String get compareErrorBody =>
      'Le fichier a peut-être été supprimé ou est endommagé.';

  @override
  String get compareBack => 'Retour';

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
      other: '$count photos',
      many: '$count de photos',
      one: '$count photo',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => 'Groupe de photos';

  @override
  String get groupKeepThis => 'Conserver cette photo';

  @override
  String groupSelectPhoto(int position) {
    return 'Sélectionner la photo $position';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Voir la photo $position, conservée',
      'other': 'Voir la photo $position',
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
  String get groupEmptyTitle => 'Ce groupe n’existe plus';

  @override
  String get groupEmptyBody =>
      'Les photos ont été supprimées ou modifiées ailleurs.';

  @override
  String get groupEmptyButton => 'Retour aux résultats';

  @override
  String get groupErrorTitle => 'Impossible de lire ce groupe';

  @override
  String get groupErrorBody => 'Rien n’a été supprimé.';

  @override
  String get compareKeepLower => 'Conserver la photo du bas à la place';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments mis à la corbeille',
      many: '$count d’éléments mis à la corbeille',
      one: '$count élément mis à la corbeille',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody =>
      'Aucun espace n’est libéré avant que vous vidiez la corbeille, ou au plus tard après 30 jours.';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done éléments déplacés, ',
      many: '$done d’éléments déplacés, ',
      one: '$done élément déplacé, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left restants',
      many: '$left restants',
      one: '$left restant',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count éléments n’ont pas pu être déplacés et restent à leur place.',
      many:
          '$count d’éléments n’ont pas pu être déplacés et restent à leur place.',
      one: '$count élément n’a pas pu être déplacé et reste à sa place.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => 'Libéré maintenant';

  @override
  String get cleanupHeldInTrash => 'Occupé dans la corbeille';

  @override
  String get cleanupEmptyTrashButton => 'Vider la corbeille';

  @override
  String get cleanupUndoButton => 'Annuler';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Réessayer $count éléments',
      many: 'Réessayer $count d’éléments',
      one: 'Réessayer $count élément',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => 'Terminé';

  @override
  String get cleanupTrashing => 'Mise à la corbeille';

  @override
  String get cleanupTrashFailed =>
      'Rien n’a été mis à la corbeille. Réessayez.';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments supprimés définitivement',
      many: '$count d’éléments supprimés définitivement',
      one: '$count élément supprimé définitivement',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return '$free libres sur $total.';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done éléments supprimés, ',
      many: '$done d’éléments supprimés, ',
      one: '$done élément supprimé, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left restants',
      many: '$left restants',
      one: '$left restant',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count éléments n’ont pas pu être supprimés et restent à leur place.',
      many:
          '$count d’éléments n’ont pas pu être supprimés et restent à leur place.',
      one: '$count élément n’a pas pu être supprimé et reste à sa place.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => 'Suppression';

  @override
  String get cleanupDeleteFailed =>
      'Erreur lors de la suppression. Analysez à nouveau pour actualiser la liste.';

  @override
  String get cleanupRestoring => 'Restauration';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments restaurés',
      many: '$count d’éléments restaurés',
      one: '$count élément restauré',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done éléments restaurés, ',
      many: '$done d’éléments restaurés, ',
      one: '$done élément restauré, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left toujours dans la corbeille',
      many: '$left toujours dans la corbeille',
      one: '$left toujours dans la corbeille',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed =>
      'Restauration impossible. Les éléments sont toujours dans la corbeille.';

  @override
  String get trashHeldNote =>
      'dans la corbeille, occupant encore de l’espace. Le système les supprime définitivement après 30 jours au plus.';

  @override
  String get historyTitle => 'Historique du nettoyage';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'encore $days jours',
      many: 'encore $days de jours',
      one: 'encore $days jour',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => 'Photo';

  @override
  String get trashItemVideo => 'Vidéo';

  @override
  String get trashEmptyTitle => 'La corbeille est vide';

  @override
  String get trashEmptyBody =>
      'Les éléments déplacés ici peuvent être restaurés pendant 30 jours.';

  @override
  String get trashErrorTitle => 'Impossible de lire la corbeille';

  @override
  String get trashErrorBody => 'Rien n’a été modifié.';

  @override
  String get trashNoAccessTitle => 'Accès aux photos et vidéos désactivé';

  @override
  String get trashNoAccessBody =>
      'Autorisez l’accès pour voir le contenu de la corbeille et l’espace occupé.';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote =>
      'Triés par taille, du plus grand au plus petit.';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return 'Sélectionner $name';
  }

  @override
  String get categoryEmptyPhotosTitle => 'Aucune photo pour le moment';

  @override
  String get categoryEmptyPhotosBody =>
      'Les photos de ce téléphone apparaîtront ici.';

  @override
  String get categoryEmptyVideosTitle => 'Aucune vidéo pour le moment';

  @override
  String get categoryEmptyVideosBody =>
      'Les vidéos de ce téléphone apparaîtront ici.';

  @override
  String get categoryErrorTitle => 'Impossible de lire la liste';

  @override
  String get categoryErrorBody => 'Réessayez dans un instant.';

  @override
  String get categoryMoreFailed => 'Impossible d’en charger plus';

  @override
  String get categoryOpenFailed =>
      'Aucune application ne peut ouvrir ce fichier.';

  @override
  String get categoryNoAccessBody =>
      'Autorisez l’accès pour lister vos photos et vidéos par taille.';

  @override
  String get categoryAudioNoAccessTitle => 'Accès à l’audio désactivé';

  @override
  String get categoryAudioNoAccessBody =>
      'Utilisé uniquement pour cette liste. Le reste de l’app fonctionne normalement.';

  @override
  String get categoryEmptyAudioTitle => 'Aucun fichier audio';

  @override
  String get categoryEmptyAudioBody =>
      'Les fichiers audio de ce téléphone apparaîtront ici.';

  @override
  String get categoryItemAudio => 'Fichier audio';

  @override
  String get trashSelectAll => 'Tout sélectionner';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments sélectionnés',
      many: '$count d’éléments sélectionnés',
      one: '$count élément sélectionné',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => 'Éléments sélectionnés';

  @override
  String get trashRestoreButton => 'Restaurer';

  @override
  String get trashActionsButton => 'Supprimer ou restaurer';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments supprimés définitivement',
      many: '$count d’éléments supprimés définitivement',
      one: '$count élément supprimé définitivement',
    );
    return '$_temp0 · $size libérés';
  }

  @override
  String get trashDeleteFailed =>
      'Suppression impossible. La liste a été relue.';

  @override
  String get historyFreedNote =>
      'libérés par suppression définitive. Le déplacement vers la corbeille n’est pas compté.';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · $size libérés';
  }

  @override
  String get historyEmptyTitle => 'Aucun nettoyage pour l’instant';

  @override
  String get historyEmptyBody =>
      'Chaque suppression ou restauration est notée ici.';

  @override
  String get historyErrorTitle => 'Impossible de lire l’historique';

  @override
  String get historyErrorBody => 'Vos photos ne sont pas touchées.';

  @override
  String get settingsPolicyOffline =>
      'Pas de réseau : impossible d’ouvrir la politique de confidentialité.';

  @override
  String get settingsAdChoices => 'Choix de confidentialité des annonces';

  @override
  String get settingsAdChoicesOffline =>
      'Pas de réseau : impossible d’ouvrir les choix de confidentialité des annonces.';

  @override
  String get languageTitle => 'Langue';

  @override
  String get languageSystem => 'Langue du système';

  @override
  String get translationReportTitle => 'Signaler une erreur de traduction';

  @override
  String get translationReportSubject => 'Erreur de traduction KeepSift';

  @override
  String translationReportBody(String language, String version) {
    return 'Écran :\n\nTexte erroné :\n\nTexte correct :\n\n---\nLangue de l’app : $language\nVersion de l’app : $version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => 'Un seul achat, sans abonnement.';

  @override
  String get proColFeature => 'Fonction';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => 'Inclus';

  @override
  String get proFeatureAnalysis => 'Analyse de l’espace, What-if, raisons';

  @override
  String get proFeatureDuplicates => 'Photos en double et en rafale';

  @override
  String get proFeatureSimilar => 'Photos similaires de la photothèque';

  @override
  String get proFeatureAds => 'Publicités';

  @override
  String get proNotIncluded => 'Non inclus';

  @override
  String get proAdsFree => 'Oui';

  @override
  String get proAdsPro => 'Non';

  @override
  String proBuyButton(String price) {
    return 'Acheter une fois · $price';
  }

  @override
  String get proPriceLoading => 'Récupération du prix…';

  @override
  String get proPriceError =>
      'Impossible d’obtenir le prix. Vérifiez votre connexion réseau.';

  @override
  String get proPending =>
      'Achat en attente. Pro s’active quand Google Play confirme.';

  @override
  String get proNotFound => 'Aucun achat trouvé sur ce compte.';

  @override
  String get proRestoreFailed =>
      'Impossible de joindre Google Play. Réessayez.';

  @override
  String get proBuyFailed => 'L’achat n’a pas abouti. Réessayez.';

  @override
  String get proSuccessTitle => 'KeepSift Pro est activé';

  @override
  String get proSuccessBody => 'Les publicités sont désactivées.';

  @override
  String get proContinue => 'Continuer';

  @override
  String get proRestoreButton => 'Restaurer l’achat';

  @override
  String get proClose => 'Fermer';

  @override
  String get settingsProSubtitle => 'Sans publicité, achat unique';

  @override
  String get settingsProOwned => 'Activé. Sans publicité.';

  @override
  String get settingsProPending =>
      'En attente de la confirmation de Google Play';

  @override
  String get proRestoredSnack => 'Pro restauré';

  @override
  String get settingsSensitivityTitle => 'Sensibilité des photos similaires';

  @override
  String get settingsSensitivityBody => 'Plus strict, moins d’erreurs.';

  @override
  String get settingsSensitivityLabel => 'Sensibilité';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => 'Compresser les photos';

  @override
  String get compressLevelLabel => 'Niveau de compression';

  @override
  String get compressLevelSafe => 'Sûr';

  @override
  String get compressLevelBalanced => 'Équilibré';

  @override
  String get compressLevelMax => 'Maximum';

  @override
  String get compressDescSafe =>
      'Conserve la résolution d’origine, la date et les détails de chaque photo.';

  @override
  String get compressDescBalanced =>
      'Réduit modérément la taille et conserve la date et les détails de chaque photo.';

  @override
  String get compressDescMax =>
      'Produit les fichiers les plus petits et conserve la date et les détails de chaque photo. Les détails fins peuvent s’adoucir.';

  @override
  String get compressFilterLabel => 'État de compression';

  @override
  String get compressFilterNot => 'Non compressées';

  @override
  String get compressFilterDone => 'Compressées';

  @override
  String get compressDoneNote =>
      'Comprend les originaux compressés et leurs copies. Ils ne peuvent pas être compressés à nouveau.';

  @override
  String get compressBadge => 'Compressée';

  @override
  String compressPhotoDone(int position) {
    return 'Photo $position, compressée';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → environ $after';
  }

  @override
  String get compressKept => 'Vos photos originales restent intactes.';

  @override
  String get compressPick => 'Choisissez des photos pour voir l’estimation.';

  @override
  String get compressEstimating =>
      'Compression de quelques photos pour estimer…';

  @override
  String get compressEstimateFailed => 'Impossible d’estimer le gain.';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Compresser $count photos',
      many: 'Compresser $count photos',
      one: 'Compresser $count photo',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning =>
      'Une analyse est en cours. Vous pourrez compresser à la fin.';

  @override
  String get compressNoLocation =>
      'Les copies compressées ne garderont pas le lieu de prise de vue, car la lecture de la position dans les photos n’est pas autorisée.';

  @override
  String get compressAllow => 'Autoriser';

  @override
  String get compressEmptyTitle => 'Aucune photo à compresser';

  @override
  String get compressEmptyBody =>
      'Vos photos sont déjà petites, ou l’accès n’est pas autorisé.';

  @override
  String get compressAllDoneTitle => 'Plus aucune photo à compresser';

  @override
  String get compressAllDoneBody =>
      'Les photos compressées sont dans Compressées.';

  @override
  String get compressViewDone => 'Voir les photos compressées';

  @override
  String get compressErrorTitle => 'Impossible de lire vos photos';

  @override
  String get compressErrorBody => 'Aucun fichier n’a été créé ni supprimé.';

  @override
  String get compressBusy => 'Une analyse est en cours. Réessayez à la fin.';

  @override
  String get compressStartFailed =>
      'Impossible de lancer la compression. Réessayez.';

  @override
  String get compressRunTitle => 'Compression en cours';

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
  String get compressPreparing => 'Préparation';

  @override
  String get compressProgressLabel => 'Progression de la compression';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count copies compressées créées',
      many: '$count de copies compressées créées',
      one: '$count copie compressée créée',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => 'Enregistrées dans Pictures/KeepSift.';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done photos compressées, ',
      many: '$done de photos compressées, ',
      one: '$done photo compressée, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped ignorées',
      many: '$skipped ignorées',
      one: '$skipped ignorée',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos n’ont pas pu être lues.',
      many: '$count de photos n’ont pas pu être lues.',
      one: '$count photo n’a pas pu être lue.',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count photos sont déjà assez petites ; la compression n’économise rien de plus.',
      many:
          '$count de photos sont déjà assez petites ; la compression n’économise rien de plus.',
      one:
          '$count photo est déjà assez petite ; la compression n’économise rien de plus.',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Arrêt après $count photos',
      many: 'Arrêt après $count de photos',
      one: 'Arrêt après $count photo',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Plus d’espace après $count photos',
      many: 'Plus d’espace après $count de photos',
      one: 'Plus d’espace après $count photo',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les $count copies créées sont conservées.',
      many: 'Les $count de copies créées sont conservées.',
      one: 'La copie créée est conservée.',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint =>
      'Mettez les originaux à la corbeille et supprimez-les définitivement pour libérer l’espace.';

  @override
  String get compressResultNoAccess => 'L’accès aux photos a été retiré.';

  @override
  String get compressResultFailed =>
      'Un problème est survenu pendant la compression.';

  @override
  String get compressResultOriginals => 'Originaux, intacts';

  @override
  String get compressResultCopies => 'Nouvelles copies';

  @override
  String compressResultExtra(String size) {
    return 'Votre téléphone occupe $size de plus. L’espace ne baisse qu’une fois les originaux supprimés définitivement.';
  }

  @override
  String get compressTrashOriginalsButton => 'Originaux à la corbeille';

  @override
  String get compressKeepOriginalsButton => 'Conserver les originaux';

  @override
  String get compressCopiesGone =>
      'Les copies compressées ont disparu ou changé : les originaux sont conservés.';

  @override
  String get compressNoSpaceTitle => 'Pas assez d’espace pour les copies';

  @override
  String get compressNoSpaceBody =>
      'Vos originaux restent intacts. Libérez de l’espace, puis réessayez.';

  @override
  String get compressFailedTitle => 'Impossible de compresser les photos';

  @override
  String get compressFailedBody =>
      'Vos originaux restent intacts. Aucune copie n’a été créée.';

  @override
  String get compressNoAccessBody =>
      'L’accès aux photos a été retiré. Vos originaux restent intacts.';

  @override
  String get compressAllSmallTitle => 'Les photos sont déjà assez petites';

  @override
  String get compressAllSmallBody =>
      'La compression n’apporterait rien : aucune copie n’a été créée. Vos originaux restent intacts.';

  @override
  String get homeToolsTitle => 'Outils';

  @override
  String get proFeatureCompress =>
      'Compresser les photos pour gagner de la place';
}
