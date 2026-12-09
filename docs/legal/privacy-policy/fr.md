# Politique de confidentialité de KeepSift

[English](en.md) · [Tiếng Việt](vi.md) · [简体中文](zh.md) · [繁體中文](zh_Hant_TW.md) · [日本語](ja.md) · [한국어](ko.md) · [Español](es.md) · **Français** · [Deutsch](de.md) · [Português](pt.md) · [Русский](ru.md) · [العربية](ar.md) · [हिन्दी](hi.md) · [Bahasa Indonesia](id.md) · [ไทย](th.md) · [Bahasa Melayu](ms.md) · [Italiano](it.md) · [Türkçe](tr.md) · [Polski](pl.md) · [Nederlands](nl.md)

Dernière mise à jour : 9 décembre 2026

KeepSift est une application Android qui montre ce qui remplit le stockage de votre téléphone, trouve les doublons et les photos similaires, et vous aide à libérer de l’espace. Cette politique explique quelles données l’application traite, ce qui quitte votre téléphone et les choix dont vous disposez. Ceci est une traduction de la [version anglaise](en.md). En cas de divergence, la version anglaise prévaut.

## En bref

- Vos photos, vidéos, fichiers audio et leurs empreintes sont analysés sur votre téléphone et ne sont jamais envoyés en ligne.
- Il n’y a ni compte ni connexion. Nous n’exploitons aucun serveur propre.
- Les données ne quittent votre téléphone que par des services Google : les publicités de la version gratuite, les achats sur Google Play et, uniquement si vous activez « Envoyer des données anonymes », les statistiques d’utilisation et les rapports de plantage.
- Vous pouvez désactiver « Envoyer des données anonymes » à tout moment dans Paramètres, et modifier vos choix publicitaires dans Paramètres › « Choix de confidentialité des annonces » lorsque cette option est affichée.

## 1. Qui nous sommes

KeepSift est publié par Xocami Studio, le nom commercial de Lê Viết Hùng, développeur individuel établi au Vietnam. Lê Viết Hùng est le responsable du traitement des données personnelles décrites dans cette politique (« nous »).

Contact : [support@xocami.com](mailto:support@xocami.com)

## 2. Les données qui restent sur votre téléphone

### 2.1 Autorisations

- **Photos et vidéos.** Nécessaires pour mesurer l’espace qu’elles occupent, lister les vidéos par taille et trouver les doublons et les photos similaires. Sur Android 14 et versions ultérieures, vous pouvez n’autoriser que certaines photos ; l’application ne travaille alors qu’avec celles-ci. Sur Android 11 et 12, l’application demande à la place l’accès au stockage, qu’elle utilise uniquement pour les fichiers multimédias.
- **Audio.** Demandée uniquement lorsque vous ouvrez la catégorie Audio.
- **Notifications.** Demandée uniquement lorsque vous appuyez sur le bouton de l’écran d’analyse, pour afficher la progression de l’analyse.
- **Position des photos.** Demandée uniquement lorsque vous ouvrez l’écran de compression des photos. L’application l’utilise uniquement pour copier le lieu de prise de vue d’une photo, de la photo originale vers sa copie compressée. La position reste sur votre téléphone et n’est jamais envoyée nulle part. Elle est facultative : si vous refusez, les copies compressées n’ont pas de position et la compression fonctionne quand même.

L’application lit les fichiers uniquement via la bibliothèque multimédia d’Android (MediaStore). Elle ne demande pas l’accès à tous les fichiers, à la position de votre appareil, à vos contacts ni à vos comptes.

### 2.2 Ce que l’application enregistre sur votre téléphone

- Un index de vos médias : l’identifiant dans la bibliothèque multimédia, le type, la taille, la largeur et la hauteur, les dates, le nom de l’album et du dossier, et si un élément est un favori ou une capture d’écran.
- Les empreintes des photos (sommes de contrôle SHA-1 et empreintes perceptuelles), avec des valeurs de netteté et de luminosité, utilisées pour trouver les doublons et les photos similaires.
- Les groupes de doublons, la photo suggérée à conserver et la raison de cette suggestion.
- L’historique du nettoyage : date, action, nombre d’éléments et taille.
- Les enregistrements de compression : de quelle photo originale provient chaque copie compressée, afin que l’application ne suggère pas une photo originale et sa copie comme des doublons et puisse proposer de mettre les originaux à la corbeille. Les copies compressées sont des photos ordinaires enregistrées dans `Pictures/KeepSift/` ; désinstaller l’application ne les supprime pas.
- Les paramètres : si vous avez vu l’écran de bienvenue, l’interrupteur « Envoyer des données anonymes », si KeepSift Pro est débloqué, votre choix de langue et les choix de consentement conservés par le formulaire de consentement de Google.

Rien de tout cela ne nous est envoyé, ni à personne d’autre. L’index, les empreintes, les groupes et l’historique du nettoyage sont exclus de la sauvegarde Android. Si la sauvegarde est activée sur votre appareil, Android peut sauvegarder les paramètres dans votre compte Google, selon les conditions de Google.

### 2.3 Suppression des fichiers

« Mettre à la corbeille » déplace les fichiers vers la corbeille système d’Android, qui les conserve jusqu’à 30 jours ; ils y occupent toujours de l’espace. « Supprimer définitivement » supprime les fichiers de façon permanente. Les deux actions nécessitent votre confirmation dans une boîte de dialogue Android.

La désinstallation de l’application, ou l’effacement de son stockage dans les paramètres Android, supprime toutes les données que l’application enregistre sur votre téléphone. Cela ne supprime pas vos photos, vidéos ni fichiers audio.

## 3. Les données qui quittent votre téléphone

### 3.1 Publicités dans la version gratuite (Google AdMob)

La version gratuite affiche des bannières publicitaires sur certains écrans, comme les résultats d’analyse, et au plus une publicité plein écran par session, une fois un nettoyage terminé. Aucune publicité ne s’affiche pendant une analyse ou un nettoyage. Avec KeepSift Pro, l’application ne charge pas de publicités.

Pour afficher des publicités, Google AdMob collecte des données sur votre appareil : l’adresse IP (dont on peut déduire une position approximative), l’identifiant publicitaire et l’identifiant de groupe d’applications, les interactions avec les publicités, ainsi que les données de diagnostic et de plantage du logiciel publicitaire. Google utilise ces données pour afficher et mesurer les publicités, prévenir la fraude et, si vous l’autorisez, personnaliser les publicités. Google agit en tant que responsable du traitement indépendant pour ces données. Voir [comment Google utilise les informations des applications qui utilisent ses services](https://policies.google.com/technologies/partner-sites).

Vos choix :

- **Espace économique européen, Royaume-Uni et Suisse.** Le formulaire de consentement de Google vous demande votre choix avant que les publicités n’utilisent vos données. Si vous ne donnez pas votre consentement, Google peut afficher des publicités limitées ou non personnalisées. Vous pouvez modifier votre choix dans Paramètres › « Choix de confidentialité des annonces ».
- **États américains dotés de lois sur la protection de la vie privée.** Le formulaire de Google vous permet de vous opposer à la « vente » (sale) ou au « partage » (sharing) de vos données pour la publicité personnalisée. Ouvrez-le dans Paramètres › « Choix de confidentialité des annonces ».
- **Partout.** Dans les paramètres Android de votre téléphone, vous pouvez supprimer ou réinitialiser votre identifiant publicitaire, ce qui met fin à la personnalisation des publicités fondée sur celui-ci.

L’application ne démarre le service publicitaire qu’après avoir vérifié votre statut de consentement.

### 3.2 Achats (Google Play)

KeepSift Pro est vendu via Google Play. Google traite le paiement et les informations de votre compte Google conformément aux [Règles de confidentialité de Google](https://policies.google.com/privacy) ; nous ne recevons jamais les informations de votre carte de paiement. L’application demande à Google Play, sur votre téléphone, si vous possédez Pro et enregistre la réponse sur le téléphone. Google nous transmet des informations de commande limitées, comme le numéro de commande, la date, le prix et le pays, que nous utilisons uniquement pour traiter les remboursements et tenir notre comptabilité.

### 3.3 Statistiques d’utilisation et rapports de plantage (Google Firebase), uniquement si vous les activez

L’interrupteur « Envoyer des données anonymes » est désactivé par défaut. Vous pouvez l’activer ou le désactiver sur l’écran de bienvenue et dans Paramètres. Tant qu’il est désactivé, l’application n’envoie aucune statistique d’utilisation ni aucun rapport de plantage.

Tant qu’il est activé, l’application envoie :

- **Événements d’utilisation (Google Analytics for Firebase) :** analyse démarrée et terminée (avec le nombre d’éléments et la durée par tranches), nombre de groupes de doublons trouvés (par tranches), taille d’une sélection (par tranches), nettoyage confirmé (action et nombre d’éléments par tranches), restauration depuis la corbeille, compression de photos (niveau de compression, nombre de copies et part d’espace économisé, par tranches), ouverture de l’écran KeepSift Pro (avec sa provenance), achat effectué, publicité affichée (type) et langue de l’application. Analytics enregistre aussi des événements automatiques, comme la première ouverture, le début de session, la mise à jour de l’application, l’achat intégré et le temps d’engagement, avec le modèle de l’appareil, la version d’Android, la version de l’application et le pays ou la région.
- **Rapports de plantage (Firebase Crashlytics) :** ce qui a échoué dans le code, le modèle de l’appareil, la version d’Android, la version de l’application, la mémoire et le stockage disponibles, et l’heure du plantage.

Les deux services utilisent des identifiants aléatoires créés pour chaque installation de l’application. Les données ne sont pas liées à votre nom ni à votre adresse e-mail, mais du fait de ces identifiants, elles sont pseudonymes plutôt qu’entièrement anonymes. L’application n’envoie jamais par ces services de noms de fichiers, de chemins de dossiers, de photos, d’empreintes, de position ni votre identifiant publicitaire.

Google traite ces données en tant que notre prestataire de services. Nous avons désactivé les paramètres de Google Analytics qui permettraient à Google d’utiliser les données à ses propres fins, et désactivé Google signals. Désactiver l’interrupteur arrête l’envoi à partir de ce moment.

### 3.4 Les e-mails que vous nous envoyez

Si vous nous écrivez par e-mail, par exemple avec « Signaler une erreur de traduction » (qui renseigne la langue et la version de l’application), nous recevons votre adresse e-mail et ce que vous écrivez. Nous l’utilisons uniquement pour vous répondre et corriger les problèmes.

## 4. Bases légales (Espace économique européen, Royaume-Uni et Suisse)

- **Consentement :** statistiques d’utilisation et rapports de plantage ; publicités personnalisées et stockage ou lecture de données publicitaires sur votre appareil, via le formulaire de consentement de Google. Vous pouvez retirer votre consentement à tout moment, comme décrit ci-dessus.
- **Intérêts légitimes :** afficher des publicités limitées ou non personnalisées pour financer la version gratuite, prévenir la fraude publicitaire et répondre à vos e-mails.
- **Contrat :** vente de KeepSift Pro et restauration de votre achat.
- **Obligation légale :** tenue de la comptabilité des achats.

## 5. Destinataires des données

Nous ne vendons pas vos données contre de l’argent. Les données ne quittent votre téléphone que vers Google, pour les finalités décrites à la section 3 : Google AdMob et Google Play en tant que responsables du traitement indépendants, et Google Firebase en tant que notre prestataire de services. Nous pouvons divulguer des données si la loi l’exige.

## 6. Transferts internationaux

Google traite les données sur des serveurs situés aux États-Unis et dans d’autres pays. Lorsque la loi l’exige, ces transferts reposent sur des garanties telles que les clauses contractuelles types. Les e-mails que vous nous envoyez sont traités au Vietnam.

## 7. Durée de conservation des données

| Données | Conservation |
|---|---|
| Données sur votre téléphone (section 2) | Jusqu’à ce que vous les supprimiez, effaciez le stockage de l’application ou désinstalliez l’application |
| Événements d’utilisation (Analytics) | 2 mois ; les rapports de synthèse sans identifiants peuvent être conservés plus longtemps |
| Rapports de plantage (Crashlytics) | 90 jours |
| Données publicitaires (AdMob) | Selon les règles de Google |
| Informations de commande | Aussi longtemps que l’exigent les lois comptables et fiscales |
| E-mails | Aussi longtemps que nécessaire pour traiter votre demande |

## 8. Vos droits

Selon votre lieu de résidence, vous pouvez disposer d’un droit d’accès, de rectification ou d’effacement de vos données personnelles, d’un droit à la limitation du traitement ou d’opposition à celui-ci, d’un droit à la portabilité des données et du droit de retirer votre consentement. Pour les exercer, écrivez-nous par e-mail.

Comme l’application n’a pas de compte, nous ne détenons presque rien qui vous identifie, et il se peut que nous ne puissions pas retrouver les données qui vous concernent dans les services de Google. Les réglages qui agissent immédiatement se trouvent sur votre téléphone : l’interrupteur « Envoyer des données anonymes », « Choix de confidentialité des annonces », les paramètres de votre identifiant publicitaire Android et la désinstallation de l’application.

Nous répondons dans le délai fixé par la loi applicable.

### Espace économique européen, Royaume-Uni et Suisse

Vous avez également le droit d’introduire une réclamation auprès de votre autorité de contrôle de la protection des données.

### États américains dotés de lois sur la protection de la vie privée

Les résidents de Californie et d’autres États dotés de lois sur la protection de la vie privée peuvent avoir le droit de savoir quelles informations personnelles sont collectées, de les supprimer et de les corriger, et de s’opposer à leur « vente », à leur « partage » ou à leur utilisation pour la publicité ciblée (targeted advertising). Nous ne vendons pas d’informations personnelles contre de l’argent, mais les publicités personnalisées de la version gratuite peuvent être considérées comme une « vente », un « partage » ou de la publicité ciblée au sens de ces lois. Pour vous y opposer, utilisez Paramètres › « Choix de confidentialité des annonces » lorsque cette option est affichée, ou supprimez votre identifiant publicitaire dans les paramètres Android. Nous ne vous traiterons pas différemment parce que vous exercez ces droits. Vous pouvez faire appel à un mandataire autorisé.

Au cours des 12 derniers mois, les catégories d’informations personnelles collectées via l’application ont été : les identifiants (identifiant publicitaire, identifiant de groupe d’applications, identifiants d’installation, adresse IP) ; l’activité sur Internet ou un autre réseau (interactions avec l’application et avec les publicités) ; la position approximative (à partir de l’adresse IP) ; et les informations commerciales (achat de KeepSift Pro). Elles proviennent de votre appareil et de Google Play, pour les finalités décrites à la section 3. Nous ne vendons ni ne partageons sciemment les informations personnelles des personnes de moins de 16 ans.

### Vietnam

En vertu de la loi sur la protection des données personnelles n° 91/2025/QH15 et du décret n° 356/2025/ND-CP, vous avez le droit d’être informé, de donner et de retirer votre consentement, d’accéder à vos données, de les rectifier et de les supprimer, de limiter le traitement et de vous y opposer, ainsi que de déposer une réclamation et d’obtenir réparation.

### Autres pays

Vous pouvez avoir des droits en vertu de votre législation locale. Écrivez-nous par e-mail et nous vous aiderons.

## 9. Enfants

KeepSift n’est pas destiné aux enfants. Nous ne collectons pas sciemment de données personnelles auprès d’enfants de moins de 13 ans (moins de 16 ans dans l’Espace économique européen). Si vous pensez qu’un enfant nous a envoyé des données, écrivez-nous par e-mail et nous les supprimerons.

## 10. Sécurité

L’analyse des photos s’effectue sur votre téléphone, dans le bac à sable des applications d’Android. Les données envoyées à Google transitent par des connexions chiffrées. Nous n’exploitons aucun serveur propre qui pourrait être piraté. Aucun système n’est parfaitement sûr, mais nous limitons les données qui quittent votre téléphone au minimum décrit ici.

## 11. Modifications de cette politique

Lorsque nous modifions cette politique, nous publions la nouvelle version à la même adresse, avec une nouvelle date. Si une modification nécessite votre nouveau consentement, par exemple parce que l’application commencerait à collecter un nouveau type de données, l’application vous le demandera avant de les collecter.

## 12. Contact

Questions ou demandes : [support@xocami.com](mailto:support@xocami.com)

Voir aussi les [Conditions d’utilisation](../terms-of-use/fr.md).
