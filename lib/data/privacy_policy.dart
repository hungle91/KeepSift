/// The published policy (web/IntroductionPage), in the language the app shows.
/// The site maps any locale name, such as `zh_Hant_TW`, to its own language.
Uri privacyPolicyUri(String localeName) =>
    Uri.parse('https://keepsift.xocami.com/privacy/')
        .replace(queryParameters: {'lang': localeName});
