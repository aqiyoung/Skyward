// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a fr locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'fr';

  static String m0(count) =>
      "${Intl.plural(count, one: '${count} sélectionnée', other: '${count} sélectionnées')}";

  static String m1(name) => "${name} ajouté aux proxys locaux";

  static String m2(name) => "${name} est déjà dans les proxys locaux";

  static String m3(count, skipped) =>
      "${count} à ajouter, ${skipped} ignorés car déjà présents";

  static String m4(detail) => "Impossible d’effacer les données : ${detail}";

  static String m5(count) => "${count} connexions";

  static String m6(code) =>
      "Windows a refusé d’exécuter SkywardCore.exe (erreur ${code}). Une stratégie de contrôle des applications, telle que Smart App Control ou AppLocker, bloque les programmes non signés ; autorisez Skyward dans cette stratégie ou désactivez-la, puis réessayez.";

  static String m7(name) =>
      "L’app n’a pas réussi à finir de démarrer deux fois de suite. Pour sortir de cette boucle, le profil ${name} a été désélectionné et la configuration automatique a été ignorée. Vous pouvez le sélectionner de nouveau à tout moment.";

  static String m8(url) => "Créer un profil à partir de ${url} ?";

  static String m9(count, label) =>
      "${Intl.plural(count, one: '1 règle SUB-RULE a été abandonnée, car les profils personnalisés ne prennent pas en charge les sous-règles', other: '${label} règles SUB-RULE ont été abandonnées, car les profils personnalisés ne prennent pas en charge les sous-règles')}";

  static String m10(message) =>
      "Le cœur ne peut pas analyser ce proxy : ${message}";

  static String m11(proxy, target) =>
      "${proxy} se connecte via ${target}, qui renvoie à ${proxy} ; la connexion boucle";

  static String m12(name) =>
      "Le nom ${name} est déjà utilisé par un autre proxy ou groupe de proxys";

  static String m13(path) =>
      "Les groupes de proxys se référencent mutuellement en boucle : ${path}";

  static String m14(name) =>
      "Le repli si vide doit être un proxy, mais ${name} n’existe pas ou est un groupe de proxys";

  static String m15(name, message) =>
      "${name} n’est pas une regex valide : ${message}";

  static String m16(name) => "Le proxy de connexion ${name} n’existe pas";

  static String m17(names) =>
      "Ces fournisseurs de proxys n’existent pas : ${names}";

  static String m18(names) =>
      "Ces proxys ou stratégies n’existent pas : ${names}";

  static String m19(name) =>
      "${name} est un nom de stratégie intégré et ne peut pas être utilisé ici";

  static String m20(count) =>
      "${count} éléments posent problème, et l’application de ce profil peut échouer";

  static String m21(count) =>
      "${Intl.plural(count, one: 'il y a 1 jour', other: 'il y a ${count} jours')}";

  static String m22(count) =>
      "${Intl.plural(count, other: 'il y a ${count} j')}";

  static String m23(label) =>
      "Voulez-vous vraiment supprimer les éléments sélectionnés (${label}) ?";

  static String m24(label) =>
      "Voulez-vous vraiment supprimer cet élément (${label}) ?";

  static String m25(label) => "Détails de ${label}";

  static String m26(name) =>
      "La connexion via ${name} renvoie au proxy qui l’utilise ; la connexion a donc été arrêtée";

  static String m27(value, percent) => "Direct ${value} · ${percent}";

  static String m28(days, hours) => "${days} j ${hours} h";

  static String m29(hours, minutes) => "${hours} h ${minutes} min";

  static String m30(count) => "${count} min";

  static String m31(label) => "${label} ne peut pas être vide";

  static String m32(label) => "${label} existe déjà";

  static String m33(count) => "${count} éléments en échec";

  static String m34(label, message) => "${label} : ${message}";

  static String m35(name) => "${name} est déjà à jour";

  static String m36(name) => "${name} mis à jour";

  static String m37(count) =>
      "${Intl.plural(count, one: '1 groupe', other: '${count} groupes')}";

  static String m38(count) => "${count} expirés";

  static String m39(action) =>
      "Déjà utilisé par « ${action} ». L’enregistrer le déplace ici.";

  static String m40(modifiers) =>
      "Incluez au moins l’une de ces touches : ${modifiers}";

  static String m41(count) =>
      "${Intl.plural(count, one: 'il y a 1 heure', other: 'il y a ${count} heures')}";

  static String m42(count) =>
      "${Intl.plural(count, other: 'il y a ${count} h')}";

  static String m43(target) => "${target} n’est pas une stratégie valide";

  static String m44(proxyName) => "${proxyName} n’est pas un proxy valide";

  static String m45(providerName) =>
      "${providerName} n’est pas un fournisseur de proxys valide";

  static String m46(ruleSet) => "${ruleSet} n’est pas un jeu de règles valide";

  static String m47(subRule) => "${subRule} n’est pas un SUB_RULE valide";

  static String m48(count) =>
      "${Intl.plural(count, one: '1 élément', other: '${count} éléments')}";

  static String m49(line, message) => "Ligne ${line} : ${message}";

  static String m50(appName) =>
      "1. Ouvrez Réglages système > Confidentialité et sécurité\n2. Choisissez Service de localisation\n3. Trouvez ${appName} dans la liste et cochez-le\n\nUne fois terminé, revenez dans l’app pour continuer. Merci de votre coopération.";

  static String m51(label, max) =>
      "${label} ne doit pas dépasser ${max} caractères";

  static String m52(size) => "${size} libérés";

  static String m53(count) =>
      "${Intl.plural(count, one: 'il y a 1 minute', other: 'il y a ${count} minutes')}";

  static String m54(count) =>
      "${Intl.plural(count, other: 'il y a ${count} min')}";

  static String m55(count) =>
      "${Intl.plural(count, one: 'il y a 1 mois', other: 'il y a ${count} mois')}";

  static String m56(count) =>
      "${Intl.plural(count, other: 'il y a ${count} m')}";

  static String m57(code) =>
      "Le serveur a refusé l’accès (HTTP ${code}). Le lien a peut-être expiré, ou les identifiants sont incorrects";

  static String m58(code) => "Le serveur a rejeté la requête (HTTP ${code})";

  static String m59(code) =>
      "Rien n’a été trouvé à cette adresse (HTTP ${code}). Vérifiez que l’URL est correcte";

  static String m60(detail) => "Échec de la requête réseau : ${detail}";

  static String m61(code) =>
      "Le serveur a rencontré un problème (HTTP ${code}). Réessayez plus tard";

  static String m62(label) => "Aucun élément (${label}) pour le moment";

  static String m63(label, min, max) =>
      "${label} doit être compris entre ${min} et ${max}";

  static String m64(label) => "${label} doit être un nombre";

  static String m65(label) => "${label} doit être compris entre 1024 et 49151";

  static String m66(port) => "Port ${port}";

  static String m67(days) =>
      "${Intl.plural(days, one: '1 jour restant', other: '${days} jours restants')}";

  static String m68(date, days) =>
      "Expire le ${date}, ${Intl.plural(days, one: '1 jour restant', other: '${days} jours restants')}";

  static String m69(time) => "Mis à jour ${time}";

  static String m70(label, profiles) =>
      "${label} est encore utilisé par ${profiles}, qui ne fonctionneront plus correctement s’il est supprimé. Voulez-vous vraiment le supprimer ?";

  static String m71(count, label) =>
      "${Intl.plural(count, one: '1 proxy', other: '${label} proxys')}";

  static String m72(name, count) => "${name} et autres (${count} proxys)";

  static String m73(removed) =>
      "Ces proxys seront supprimés : ${removed}. Une ligne dont le nom a changé compte comme un nouveau proxy, et les profils personnalisés qui nomment les proxys supprimés les signaleront comme manquants. Appliquer quand même ?";

  static String m74(removed, added) =>
      "Ces proxys seront supprimés : ${removed}. Ceux-ci seront ajoutés : ${added}. Une ligne dont le nom a changé compte comme un nouveau proxy, et les profils personnalisés qui nomment les proxys supprimés les signaleront comme manquants. Appliquer quand même ?";

  static String m75(label) =>
      "${label} est encore nommé par des règles, des groupes de proxys, des proxys de connexion, le DNS ou le NTP de ce profil, qui cesseront de fonctionner s’il est supprimé. Voulez-vous vraiment le supprimer ?";

  static String m76(count, label) =>
      "${Intl.plural(count, one: '1 groupe de proxys', other: '${label} groupes de proxys')}";

  static String m77(value, percent) => "Proxy ${value} · ${percent}";

  static String m78(percent, upload, download) =>
      "${percent} · ↑ ${upload} ↓ ${download}";

  static String m79(pick, now) => "Choisirait ${pick} au lieu de ${now}";

  static String m80(group) => "Ce qu’il choisirait dans ${group}";

  static String m81(pick) => "Garderait ${pick}";

  static String m82(number) => "Condition ${number}";

  static String m83(profile) => "« ${profile} » veut vérifier ces sites";

  static String m84(count) =>
      "${Intl.plural(count, one: '${count} serveur', other: '${count} serveurs')}";

  static String m85(profile) => "Supprimer « ${profile} » ?";

  static String m86(requests, used, cap) =>
      "Vérifications aujourd’hui : ${requests} · ${used} sur ${cap}";

  static String m87(condition) => "sauf ${condition}";

  static String m88(country) => "sortie ${country}";

  static String m89(member) => "Via ${member}";

  static String m90(scenario) => "Du scénario « ${scenario} »";

  static String m91(title) =>
      "« ${title} » ne peut pas être modifié. Vos changements iront dans une copie, qui deviendra le scénario actif.";

  static String m92(mode) =>
      "Les routes s’appliquent en mode règle ; la connexion est en mode ${mode}.";

  static String m93(profile) => "« ${profile} » ajouté";

  static String m94(node) => "${node} ne fonctionne plus";

  static String m95(from, to) => "Mode ${from} → ${to}";

  static String m96(count) =>
      "${Intl.plural(count, one: '${count} serveur correspond', other: '${count} serveurs correspondent')}";

  static String m97(ms) => "moins de ${ms} ms";

  static String m98(text) => "${text} dans le nom";

  static String m99(what) => "pas ${what}";

  static String m100(provider) => "de ${provider}";

  static String m101(number) => "Étape ${number}";

  static String m102(tag) => "tag ${tag}";

  static String m103(line, text) => "Ligne ${line} : ${text}";

  static String m104(check) =>
      "La vérification ${check} n’est jamais utilisée, donc elle ne s’exécute jamais";

  static String m105(hosts) => "Contacte des sites tiers : ${hosts}";

  static String m106(group) =>
      "Cette configuration n\'a pas de groupe ${group}";

  static String m107(group) => "Aucun serveur de ${group} ne passe le filtre";

  static String m108(tag) => "L’étiquette ${tag} n’est jamais utilisée";

  static String m109(tier, group) =>
      "Aucun serveur de ${group} n’est actuellement dans « ${tier} »";

  static String m110(tier, after) =>
      "« ${tier} » répète la condition de « ${after} » ; rien n’y arrive donc";

  static String m111(name, count) => "${name} et ${count} de plus";

  static String m112(keys) =>
      "Repris ; vous avez aussi modifié ces éléments, les vôtres ont donc été conservés : ${keys}";

  static String m113(mode) => "Mode : ${mode}";

  static String m114(node) =>
      "Reste sur ${node} ; ne le quitte qu’en cas de panne et y revient quand il fonctionne à nouveau.";

  static String m115(kind) => "Réseau : ${kind}";

  static String m116(condition) => "seulement ${condition}";

  static String m117(tier) =>
      "peut atteindre « ${tier} » après une vérification";

  static String m118(node) => "Épinglé : ${node}";

  static String m119(error) => "Erreur de comportement : ${error}";

  static String m120(profile) =>
      "Comportement ${profile} introuvable ; le comportement par défaut est utilisé";

  static String m121(error) =>
      "Impossible d’enregistrer l’état du routage : ${error}";

  static String m122(tier) => "Passé à un serveur de « ${tier} »";

  static String m123(from) =>
      "Serveur changé ; ${from} est ignoré pendant 15 minutes";

  static String m124(from) =>
      "${from} ne fonctionne plus ; passage au meilleur serveur de secours";

  static String m125(from, gain) => "Quitté ${from} : ${gain} ms plus rapide";

  static String m126(node) => "Le scénario maintient ${node}";

  static String m127(node) => "${node} n\'est pas dans ce groupe";

  static String m128(limit) =>
      "Limite de changements atteinte (${limit} par heure)";

  static String m129(mode) => "Inutilisé : mode ${mode}";

  static String m130(from) =>
      "${from} ne fait plus partie des serveurs retenus";

  static String m131(kind) =>
      "En pause tant que le réseau est « ${kind} » : rien n’est vérifié ni changé";

  static String m132(route, error) =>
      "Impossible d’appliquer la route « ${route} » : ${error}";

  static String m133(route) =>
      "La route « ${route} » a été ignorée : un groupe porte déjà ce nom.";

  static String m134(route, to) =>
      "La route « ${route} » envoie le trafic vers « ${to} », absent du profil.";

  static String m135(node) => "Le scénario bascule sur ${node}";

  static String m136(node) => "Passé au serveur épinglé ${node}";

  static String m137(node) => "Aucun serveur ne fonctionne ; repli sur ${node}";

  static String m138(scenario) =>
      "Une route du scénario « ${scenario} » a créé ce groupe. Modifiez-la ou supprimez-la là-bas.";

  static String m139(scenario) =>
      "Le scénario « ${scenario} » pilote ce groupe en ce moment.";

  static String m140(count, total) => "${count} sur ${total} correspondent";

  static String m141(node) =>
      "Passera à ${node} dès qu’une vérification le confirme";

  static String m142(node, gain) =>
      "Passera à ${node} s’il reste ${gain} ms plus rapide";

  static String m143(node, minutes) =>
      "Pourra passer à ${node} dans ${minutes} min";

  static String m144(name) => "vérification ${name}";

  static String m145(name) => "diagnostic réseau ${name}";

  static String m146(count) =>
      "${Intl.plural(count, one: 'Il choisit parmi ${count} serveur de ce groupe.', other: 'Il choisit parmi les ${count} serveurs de ce groupe.')}";

  static String m147(count) =>
      "${count} réglages modifiés ; un redémarrage du VPN est requis";

  static String m148(count) => "${count} règles correspondantes";

  static String m149(count, upload, download) =>
      "${count} · ↑ ${upload} ↓ ${download}";

  static String m150(percent, count) =>
      "${percent} du trafic correspondant · ${count}";

  static String m151(count, label) =>
      "${Intl.plural(count, one: '1 règle', other: '${label} règles')}";

  static String m152(appName) => "${appName} (mode sans échec)";

  static String m153(count) =>
      "${Intl.plural(count, one: '1 seconde', other: '${count} secondes')}";

  static String m154(count) => "${count} actifs";

  static String m155(count) =>
      "${Intl.plural(count, one: '1 problème', other: '${count} problèmes')}";

  static String m156(time) => "Vérifié à ${time}";

  static String m157(count) =>
      "${Intl.plural(count, one: '1 réglage', other: '${count} réglages')}";

  static String m158(link) => "Aucun proxy n’a pu être lu dans ${link}";

  static String m159(label) => "${label} doit être un seul élément";

  static String m160(value) => "Pic ${value}";

  static String m161(date, value) => "Pic ${date} · ${value}";

  static String m162(hour, value) => "Pic ${hour}:00 · ${value}";

  static String m163(value) => "Total ${value}";

  static String m164(transport) => "En-têtes ${transport}";

  static String m165(label) => "${label} doit être une URL";

  static String m166(week, year) => "Semaine ${week} de ${year}";

  static String m167(month, day) => "Semaine du ${month}/${day}";

  static String m168(count) =>
      "${Intl.plural(count, one: 'il y a 1 an', other: 'il y a ${count} ans')}";

  static String m169(count) =>
      "${Intl.plural(count, other: 'il y a ${count} a')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("À propos"),
    "accessControl": MessageLookupByLibrary.simpleMessage("Contrôle d’accès"),
    "accessControlAllowDesc": MessageLookupByLibrary.simpleMessage(
      "Seules les apps sélectionnées passent par le VPN",
    ),
    "accessControlDesc": MessageLookupByLibrary.simpleMessage(
      "Le contrôle d’accès choisit les apps qui utilisent le proxy.",
    ),
    "accessControlDisabledDesc": MessageLookupByLibrary.simpleMessage(
      "Le contrôle d’accès des apps est désactivé",
    ),
    "accessControlNotAllowDesc": MessageLookupByLibrary.simpleMessage(
      "Les apps sélectionnées sont exclues du VPN",
    ),
    "accessControlSelectedCount": m0,
    "account": MessageLookupByLibrary.simpleMessage("Compte"),
    "acknowledgments": MessageLookupByLibrary.simpleMessage("Remerciements"),
    "acknowledgmentsDesc": MessageLookupByLibrary.simpleMessage(
      "Skyward est initialement un fork de FlClash par chen08209 et repose sur le noyau mihomo (Clash.Meta) de MetaCubeX. Les deux sont publiés sous licence GPL-3.0.",
    ),
    "action": MessageLookupByLibrary.simpleMessage("Action"),
    "actionDelayTest": MessageLookupByLibrary.simpleMessage(
      "Tester tous les délais",
    ),
    "actionDirectMode": MessageLookupByLibrary.simpleMessage("Mode direct"),
    "actionGlobalMode": MessageLookupByLibrary.simpleMessage("Mode global"),
    "actionMode": MessageLookupByLibrary.simpleMessage("Changer de mode"),
    "actionProxy": MessageLookupByLibrary.simpleMessage("Proxy système"),
    "actionRuleMode": MessageLookupByLibrary.simpleMessage("Mode règles"),
    "actionStart": MessageLookupByLibrary.simpleMessage("Démarrer/Arrêter"),
    "actionTun": MessageLookupByLibrary.simpleMessage("TUN"),
    "actionUpdateProfiles": MessageLookupByLibrary.simpleMessage(
      "Mettre à jour les profils",
    ),
    "actionView": MessageLookupByLibrary.simpleMessage("Afficher/Masquer"),
    "adBlockDescription": MessageLookupByLibrary.simpleMessage(
      "Bloque les domaines publicitaires et de suivi courants, avant les règles de l’abonnement.",
    ),
    "add": MessageLookupByLibrary.simpleMessage("Ajouter"),
    "addCustomProxy": MessageLookupByLibrary.simpleMessage("Ajouter un proxy"),
    "addFilters": MessageLookupByLibrary.simpleMessage("Ajouter des filtres"),
    "addNodes": MessageLookupByLibrary.simpleMessage("Ajouter des nœuds"),
    "addOverrideEntry": MessageLookupByLibrary.simpleMessage(
      "Ajouter une entrée de remplacement",
    ),
    "addProfile": MessageLookupByLibrary.simpleMessage("Ajouter un profil"),
    "addProxyGroup": MessageLookupByLibrary.simpleMessage(
      "Ajouter un groupe de proxys",
    ),
    "addRule": MessageLookupByLibrary.simpleMessage("Ajouter une règle"),
    "addSettingEntry": MessageLookupByLibrary.simpleMessage(
      "Ajouter un réglage",
    ),
    "addSsid": MessageLookupByLibrary.simpleMessage("Ajouter un SSID"),
    "addToLocalProxies": MessageLookupByLibrary.simpleMessage(
      "Ajouter aux proxys locaux",
    ),
    "addedRules": MessageLookupByLibrary.simpleMessage("Règles ajoutées"),
    "addedToLocalProxies": m1,
    "additionalParameters": MessageLookupByLibrary.simpleMessage(
      "Paramètres supplémentaires",
    ),
    "additionalPrefix": MessageLookupByLibrary.simpleMessage("Préfixe du nom"),
    "additionalSuffix": MessageLookupByLibrary.simpleMessage("Suffixe du nom"),
    "address": MessageLookupByLibrary.simpleMessage("Adresse"),
    "addressHelp": MessageLookupByLibrary.simpleMessage(
      "Adresse du serveur WebDAV",
    ),
    "addressTip": MessageLookupByLibrary.simpleMessage(
      "Veuillez saisir une adresse WebDAV valide",
    ),
    "advanced": MessageLookupByLibrary.simpleMessage("Advanced"),
    "advancedConfig": MessageLookupByLibrary.simpleMessage(
      "Configuration avancée",
    ),
    "advancedConfigDesc": MessageLookupByLibrary.simpleMessage(
      "La configuration avancée regroupe le DNS, les règles ajoutées et les scripts.",
    ),
    "advancedHint": MessageLookupByLibrary.simpleMessage("Advanced users only"),
    "ageEncryptedProfile": MessageLookupByLibrary.simpleMessage(
      "Profil chiffré",
    ),
    "ageSecretKey": MessageLookupByLibrary.simpleMessage("Clé secrète age"),
    "ageSecretKeyRequiredTip": MessageLookupByLibrary.simpleMessage(
      "Ce profil est chiffré avec age et nécessite une clé secrète age pour être déchiffré",
    ),
    "agree": MessageLookupByLibrary.simpleMessage("Accepter"),
    "allRecords": MessageLookupByLibrary.simpleMessage("Tous les historiques"),
    "allReferencedProxies": MessageLookupByLibrary.simpleMessage(
      "Tous les proxys référencés",
    ),
    "allReferencedProxyProviders": MessageLookupByLibrary.simpleMessage(
      "Tous les fournisseurs de proxys référencés",
    ),
    "allowBypass": MessageLookupByLibrary.simpleMessage(
      "Autoriser les apps à contourner le VPN",
    ),
    "allowBypassDesc": MessageLookupByLibrary.simpleMessage(
      "Autoriser les applications à monter leur propre VPN et à contourner celui-ci.",
    ),
    "allowLan": MessageLookupByLibrary.simpleMessage("Autoriser l\'accès LAN"),
    "allowedIps": MessageLookupByLibrary.simpleMessage("IP autorisées"),
    "alreadyInLocalProxies": m2,
    "answers": MessageLookupByLibrary.simpleMessage("Réponses"),
    "app": MessageLookupByLibrary.simpleMessage("App"),
    "appAccessControl": MessageLookupByLibrary.simpleMessage(
      "Contrôle d’accès des apps",
    ),
    "appIconDesign": MessageLookupByLibrary.simpleMessage(
      "Conception de l’icône de l’app",
    ),
    "appProxiesEmpty": MessageLookupByLibrary.simpleMessage(
      "Aucun proxy local",
    ),
    "appearance": MessageLookupByLibrary.simpleMessage("Appearance"),
    "appendSystemDns": MessageLookupByLibrary.simpleMessage(
      "Ajouter le DNS du système",
    ),
    "applyRestartVpn": MessageLookupByLibrary.simpleMessage(
      "Apply & restart VPN",
    ),
    "authentication": MessageLookupByLibrary.simpleMessage("Authentification"),
    "authenticationDesc": MessageLookupByLibrary.simpleMessage(
      "L’authentification demande un nom d’utilisateur et un mot de passe sur le port du proxy local.",
    ),
    "authenticationSystemProxyDesc": MessageLookupByLibrary.simpleMessage(
      "Le proxy système n’est pas appliqué tant que l’authentification est activée.",
    ),
    "authorize": MessageLookupByLibrary.simpleMessage("Autoriser"),
    "authorized": MessageLookupByLibrary.simpleMessage("Autorisé"),
    "auto": MessageLookupByLibrary.simpleMessage("Auto"),
    "autoCheckUpdate": MessageLookupByLibrary.simpleMessage(
      "Rechercher les mises à jour automatiquement",
    ),
    "autoCloseConnections": MessageLookupByLibrary.simpleMessage(
      "Fermer les connexions automatiquement",
    ),
    "autoCloseConnectionsDesc": MessageLookupByLibrary.simpleMessage(
      "La fermeture automatique coupe les connexions ouvertes lorsque vous changez de proxy.",
    ),
    "autoInclude": MessageLookupByLibrary.simpleMessage(
      "Inclure automatiquement",
    ),
    "autoLaunch": MessageLookupByLibrary.simpleMessage("Lancement automatique"),
    "autoRun": MessageLookupByLibrary.simpleMessage("Démarrage automatique"),
    "autoRunDesc": MessageLookupByLibrary.simpleMessage(
      "Le démarrage automatique active le proxy à l’ouverture de l’app.",
    ),
    "autoSetSystemDns": MessageLookupByLibrary.simpleMessage(
      "Définir automatiquement le DNS du système",
    ),
    "autoUpdate": MessageLookupByLibrary.simpleMessage(
      "Mise à jour automatique",
    ),
    "autoUpdateInterval": MessageLookupByLibrary.simpleMessage(
      "Intervalle de mise à jour automatique",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Retour"),
    "backgroundBlur": MessageLookupByLibrary.simpleMessage(
      "Flou d’arrière-plan",
    ),
    "backup": MessageLookupByLibrary.simpleMessage("Sauvegarde"),
    "backupAndRestore": MessageLookupByLibrary.simpleMessage(
      "Sauvegarde et restauration",
    ),
    "backupCount": MessageLookupByLibrary.simpleMessage("Sauvegardes"),
    "backupFromNewerVersion": MessageLookupByLibrary.simpleMessage(
      "Cette sauvegarde provient d’une version plus récente de l’app. Mettez l’app à jour avant de la restaurer",
    ),
    "backupFullDesc": MessageLookupByLibrary.simpleMessage(
      "Exporter config, noeuds, abonnements, regles et base de donnees",
    ),
    "backupIntegrityNote": MessageLookupByLibrary.simpleMessage(
      "L\'intégrité est vérifiée avant la création de l\'archive.",
    ),
    "backupIntent": MessageLookupByLibrary.simpleMessage(
      "Les données suivantes seront empaquetées et enregistrées.",
    ),
    "backupName": MessageLookupByLibrary.simpleMessage("Nom de la sauvegarde"),
    "backupRecords": MessageLookupByLibrary.simpleMessage(
      "Historique des sauvegardes",
    ),
    "backupScopeAll": MessageLookupByLibrary.simpleMessage(
      "Toutes les données",
    ),
    "backupScopeAllDesc": MessageLookupByLibrary.simpleMessage(
      "Réglages, profils, abonnements, règles et base de données",
    ),
    "backupScopeConfig": MessageLookupByLibrary.simpleMessage(
      "Réglages de l\'application",
    ),
    "backupScopeConfigDesc": MessageLookupByLibrary.simpleMessage(
      "Préférences et paramètres de configuration",
    ),
    "backupScopeCurrent": MessageLookupByLibrary.simpleMessage(
      "Portée de la sauvegarde",
    ),
    "backupScopeDatabase": MessageLookupByLibrary.simpleMessage(
      "Base de données principale",
    ),
    "backupScopeDatabaseDesc": MessageLookupByLibrary.simpleMessage(
      "Base de données persistante de l\'application",
    ),
    "backupScopeOther": MessageLookupByLibrary.simpleMessage(
      "Autres données persistantes",
    ),
    "backupScopeOtherDesc": MessageLookupByLibrary.simpleMessage(
      "Autres données nécessaires à la restauration",
    ),
    "backupScopeProfiles": MessageLookupByLibrary.simpleMessage("Profils"),
    "backupScopeProfilesDesc": MessageLookupByLibrary.simpleMessage(
      "Configuration des profils et données associées",
    ),
    "backupScopeRules": MessageLookupByLibrary.simpleMessage("Règles"),
    "backupScopeRulesDesc": MessageLookupByLibrary.simpleMessage(
      "Ensembles de règles et règles personnalisées",
    ),
    "backupScopeSubscriptions": MessageLookupByLibrary.simpleMessage(
      "Abonnements",
    ),
    "backupScopeSubscriptionsDesc": MessageLookupByLibrary.simpleMessage(
      "Paramètres d\'abonnement et données enregistrées",
    ),
    "backupSize": MessageLookupByLibrary.simpleMessage(
      "Taille de la sauvegarde",
    ),
    "backupSuccess": MessageLookupByLibrary.simpleMessage("Sauvegarde réussie"),
    "backupTime": MessageLookupByLibrary.simpleMessage("Date de la sauvegarde"),
    "backupType": MessageLookupByLibrary.simpleMessage("Type de sauvegarde"),
    "basicInfo": MessageLookupByLibrary.simpleMessage("Infos de base"),
    "basicStrategy": MessageLookupByLibrary.simpleMessage("Stratégies de base"),
    "batchAdd": MessageLookupByLibrary.simpleMessage("Ajout groupé"),
    "batchImport": MessageLookupByLibrary.simpleMessage("Importation groupée"),
    "batchLinkInputTip": MessageLookupByLibrary.simpleMessage(
      "Un lien par ligne",
    ),
    "batchListInputTip": MessageLookupByLibrary.simpleMessage(
      "Un élément par ligne, ou séparés par des virgules",
    ),
    "batchMapInputTip": MessageLookupByLibrary.simpleMessage(
      "Une entrée par ligne : la clé, un espace, puis la valeur",
    ),
    "batchPreviewTip": m3,
    "batchUrlInputTip": MessageLookupByLibrary.simpleMessage(
      "Une URL par ligne",
    ),
    "batteryOptimizationDesc": MessageLookupByLibrary.simpleMessage(
      "Ignorer l’optimisation de la batterie maintient l’app active en arrière-plan.",
    ),
    "bind": MessageLookupByLibrary.simpleMessage("Lier"),
    "bindWebDAV": MessageLookupByLibrary.simpleMessage("Lier WebDAV"),
    "blacklistMode": MessageLookupByLibrary.simpleMessage("Mode liste noire"),
    "blockConnection": MessageLookupByLibrary.simpleMessage(
      "Bloquer la connexion",
    ),
    "brightness": MessageLookupByLibrary.simpleMessage("Luminosité"),
    "browseRemote": MessageLookupByLibrary.simpleMessage(
      "Parcourir les sauvegardes distantes",
    ),
    "bypassDomain": MessageLookupByLibrary.simpleMessage("Domaines contournés"),
    "bypassDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Les domaines contournés ne s’appliquent que si le proxy système est activé.",
    ),
    "bypassDomainRequiresSystemProxy": MessageLookupByLibrary.simpleMessage(
      "Enable system proxy first",
    ),
    "bypassPrivateRoute": MessageLookupByLibrary.simpleMessage(
      "Contourner les adresses privées",
    ),
    "bypassPrivateRouteDesc": MessageLookupByLibrary.simpleMessage(
      "Avec « Contourner les adresses privées » activé, les adresses LAN, de bouclage et multicast ne passent pas par TUN.",
    ),
    "cache": MessageLookupByLibrary.simpleMessage("Cache"),
    "cacheAlgorithm": MessageLookupByLibrary.simpleMessage(
      "Algorithme de cache",
    ),
    "cacheCorrupt": MessageLookupByLibrary.simpleMessage(
      "Le cache est corrompu. Le vider ?",
    ),
    "cacheMaxSize": MessageLookupByLibrary.simpleMessage("Taille du cache"),
    "cameraPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "Autorisez l’accès à l’appareil photo dans les réglages du système pour scanner des codes QR, ou choisissez une image de code QR dans l’album.",
    ),
    "cameraPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "Autorisation de l’appareil photo requise",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage(
      "Appareil photo indisponible",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Annuler"),
    "cancelSelectAll": MessageLookupByLibrary.simpleMessage(
      "Tout désélectionner",
    ),
    "cannotSave": MessageLookupByLibrary.simpleMessage(
      "Enregistrement impossible",
    ),
    "capsule": MessageLookupByLibrary.simpleMessage("Capsule"),
    "changeProxyFailedTip": MessageLookupByLibrary.simpleMessage(
      "Échec du changement de proxy ; la sélection précédente a été rétablie",
    ),
    "changelogBreaking": MessageLookupByLibrary.simpleMessage(
      "Changements majeurs",
    ),
    "changelogFeatures": MessageLookupByLibrary.simpleMessage("Nouveautés"),
    "changelogFixes": MessageLookupByLibrary.simpleMessage(
      "Corrections de bugs",
    ),
    "changelogPerformance": MessageLookupByLibrary.simpleMessage(
      "Performances",
    ),
    "changelogReverts": MessageLookupByLibrary.simpleMessage("Annulations"),
    "checkCertificate": MessageLookupByLibrary.simpleMessage(
      "Vérifier les certificats TLS",
    ),
    "checkCertificateDesc": MessageLookupByLibrary.simpleMessage(
      "Sans vérification TLS, les abonnements et les sauvegardes sont exposés aux attaques de l’homme du milieu.",
    ),
    "checkUpdate": MessageLookupByLibrary.simpleMessage(
      "Rechercher des mises à jour",
    ),
    "checkUpdateError": MessageLookupByLibrary.simpleMessage(
      "L’app est déjà à jour",
    ),
    "cipher": MessageLookupByLibrary.simpleMessage("Chiffrement"),
    "clearCache": MessageLookupByLibrary.simpleMessage("Vider le cache"),
    "clearData": MessageLookupByLibrary.simpleMessage("Effacer les données"),
    "clearDataAndExitTip": MessageLookupByLibrary.simpleMessage(
      "Cela supprime tous les profils, réglages et données locales, puis ferme l’app. Rouvrez-la pour repartir de zéro.",
    ),
    "clearDataFailed": m4,
    "clearDnsCache": MessageLookupByLibrary.simpleMessage("Vider le cache DNS"),
    "clearDnsCacheFailed": MessageLookupByLibrary.simpleMessage(
      "Échec du vidage du cache DNS",
    ),
    "clearSearch": MessageLookupByLibrary.simpleMessage("Effacer la recherche"),
    "clientFingerprint": MessageLookupByLibrary.simpleMessage(
      "Empreinte client",
    ),
    "clipboardExport": MessageLookupByLibrary.simpleMessage(
      "Exporter vers le presse-papiers",
    ),
    "clipboardImport": MessageLookupByLibrary.simpleMessage(
      "Importer depuis le presse-papiers",
    ),
    "clipboardWriteFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible de copier dans le presse-papiers. La sélection est peut-être trop volumineuse",
    ),
    "close": MessageLookupByLibrary.simpleMessage("Fermer"),
    "closeConnections": MessageLookupByLibrary.simpleMessage(
      "Fermer les connexions",
    ),
    "color": MessageLookupByLibrary.simpleMessage("Couleur"),
    "colorStyle": MessageLookupByLibrary.simpleMessage("Style de couleur"),
    "colorsSection": MessageLookupByLibrary.simpleMessage("Couleurs"),
    "columns": MessageLookupByLibrary.simpleMessage("Colonnes"),
    "compact": MessageLookupByLibrary.simpleMessage("Compact"),
    "compatible": MessageLookupByLibrary.simpleMessage("Mode de compatibilité"),
    "configuration": MessageLookupByLibrary.simpleMessage("Configuration"),
    "confirm": MessageLookupByLibrary.simpleMessage("Confirmer"),
    "confirmClearAllData": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment effacer toutes les données ?",
    ),
    "confirmDeleteProxyGroup": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment supprimer ce groupe de proxys ?",
    ),
    "confirmExitWindow": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment quitter la fenêtre actuelle ?",
    ),
    "confirmForceCrashCore": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment forcer le plantage du cœur ?",
    ),
    "congestionControl": MessageLookupByLibrary.simpleMessage(
      "Contrôle de congestion",
    ),
    "congestionController": MessageLookupByLibrary.simpleMessage(
      "Contrôle de congestion TCP",
    ),
    "congestionControllerDesc": MessageLookupByLibrary.simpleMessage(
      "Le contrôle de congestion TCP ne fonctionne qu’avec la pile mips.",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("Connecté"),
    "connecting": MessageLookupByLibrary.simpleMessage("Connexion…"),
    "connection": MessageLookupByLibrary.simpleMessage("Connexion"),
    "connectionCount": m5,
    "connectionStats": MessageLookupByLibrary.simpleMessage(
      "Statistiques de connexion",
    ),
    "connectionStatsDesc": MessageLookupByLibrary.simpleMessage(
      "Connexions en direct, requêtes récentes et requêtes DNS",
    ),
    "connections": MessageLookupByLibrary.simpleMessage("Connexions"),
    "connectivity": MessageLookupByLibrary.simpleMessage("Connectivité : "),
    "content": MessageLookupByLibrary.simpleMessage("Contenu"),
    "contentNotEmpty": MessageLookupByLibrary.simpleMessage(
      "Le contenu ne peut pas être vide",
    ),
    "controlGlobalAddedRules": MessageLookupByLibrary.simpleMessage(
      "Gérer les règles ajoutées globales",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("Copier"),
    "copyEnvVar": MessageLookupByLibrary.simpleMessage(
      "Copier les variables d’environnement",
    ),
    "copyLink": MessageLookupByLibrary.simpleMessage("Copier le lien"),
    "copySuccess": MessageLookupByLibrary.simpleMessage("Copié avec succès"),
    "core": MessageLookupByLibrary.simpleMessage("Cœur"),
    "coreBlockedByPolicyTip": m6,
    "coreBlockedBySmartAppControlTip": MessageLookupByLibrary.simpleMessage(
      "Windows Smart App Control a bloqué SkywardCore.exe car il n’est pas signé. Ouvrez Sécurité Windows → Contrôle des applications et du navigateur → Paramètres de Smart App Control, choisissez Désactivé, puis relancez Skyward. Smart App Control ne peut pas être réactivé sans réinstaller Windows.",
    ),
    "coreStatus": MessageLookupByLibrary.simpleMessage("État du cœur"),
    "coreVersion": MessageLookupByLibrary.simpleMessage("Version du cœur"),
    "country": MessageLookupByLibrary.simpleMessage("Région"),
    "crashDetected": MessageLookupByLibrary.simpleMessage("Plantage détecté"),
    "crashDetectedTip": m7,
    "crashTest": MessageLookupByLibrary.simpleMessage("Test de plantage"),
    "create": MessageLookupByLibrary.simpleMessage("Créer"),
    "createBackupDesc": MessageLookupByLibrary.simpleMessage(
      "Exporter configuration, nœuds, abonnements, règles et base de données",
    ),
    "createFullBackup": MessageLookupByLibrary.simpleMessage(
      "Créer une sauvegarde complète",
    ),
    "createProfileFromUrlTip": m8,
    "creationTime": MessageLookupByLibrary.simpleMessage("Date de création"),
    "currentOutboundDesc": MessageLookupByLibrary.simpleMessage(
      "Contient le bouton de démarrage et ne peut pas être retiré",
    ),
    "currentVersion": MessageLookupByLibrary.simpleMessage("Version actuelle"),
    "custom": MessageLookupByLibrary.simpleMessage("Personnalisé"),
    "customColor": MessageLookupByLibrary.simpleMessage(
      "Couleur personnalisée",
    ),
    "customImportDroppedSubRules": m9,
    "customIssueCoreRejected": m10,
    "customIssueDialerLoop": m11,
    "customIssueDuplicateName": m12,
    "customIssueEmptyName": MessageLookupByLibrary.simpleMessage(
      "Le nom est vide",
    ),
    "customIssueGroupLoop": m13,
    "customIssueInvalidEmptyFallback": m14,
    "customIssueInvalidFilter": m15,
    "customIssueMissingDialer": m16,
    "customIssueMissingProviders": m17,
    "customIssueMissingProxies": m18,
    "customIssueNoProxySource": MessageLookupByLibrary.simpleMessage(
      "Aucun proxy ni fournisseur de proxys n’est sélectionné ; le cœur rejette donc ce groupe",
    ),
    "customIssueReservedName": m19,
    "customIssuesSummary": m20,
    "customProfile": MessageLookupByLibrary.simpleMessage("Personnalisé"),
    "customProfileDesc": MessageLookupByLibrary.simpleMessage(
      "Assembler des groupes de proxys et des règles à partir des proxys de l’app et d’autres profils",
    ),
    "customProfileResources": MessageLookupByLibrary.simpleMessage(
      "Ressources des profils personnalisés",
    ),
    "customProfileResourcesDesc": MessageLookupByLibrary.simpleMessage(
      "Les ressources des profils personnalisés sont les proxys, fournisseurs de règles, filtres et jeux d’icônes que vous ajoutez vous-même pour les profils personnalisés.",
    ),
    "cut": MessageLookupByLibrary.simpleMessage("Couper"),
    "dark": MessageLookupByLibrary.simpleMessage("Sombre"),
    "dashboard": MessageLookupByLibrary.simpleMessage("Tableau de bord"),
    "dashboardAddableSection": MessageLookupByLibrary.simpleMessage(
      "Disponibles à l’ajout",
    ),
    "dashboardSplitStack": MessageLookupByLibrary.simpleMessage(
      "Séparer la pile",
    ),
    "data": MessageLookupByLibrary.simpleMessage("Data"),
    "dataBackupCenter": MessageLookupByLibrary.simpleMessage(
      "Centre de sauvegarde des données",
    ),
    "dataVersion": MessageLookupByLibrary.simpleMessage("Version des données"),
    "database": MessageLookupByLibrary.simpleMessage("Base de données"),
    "databaseWriteFailedTip": MessageLookupByLibrary.simpleMessage(
      "Échec de l’enregistrement de la modification ; elle a été annulée",
    ),
    "day": MessageLookupByLibrary.simpleMessage("Jour"),
    "daysAgo": m21,
    "daysAgoShort": m22,
    "defaultSelected": MessageLookupByLibrary.simpleMessage(
      "Sélection par défaut",
    ),
    "defaultText": MessageLookupByLibrary.simpleMessage("Par défaut"),
    "definitionNotMap": MessageLookupByLibrary.simpleMessage(
      "La configuration doit être un mappage YAML avec un nom et un type",
    ),
    "delay": MessageLookupByLibrary.simpleMessage("Délai"),
    "delayFailed": MessageLookupByLibrary.simpleMessage("Échec"),
    "delayTest": MessageLookupByLibrary.simpleMessage("Test de délai"),
    "delayTestTimeout": MessageLookupByLibrary.simpleMessage(
      "Délai d’expiration du test de latence",
    ),
    "delete": MessageLookupByLibrary.simpleMessage("Supprimer"),
    "deleteBackup": MessageLookupByLibrary.simpleMessage(
      "Supprimer l\'historique",
    ),
    "deleteBackupConfirm": MessageLookupByLibrary.simpleMessage(
      "Supprimer cet historique ? Le fichier local ne sera pas supprimé.",
    ),
    "deleteMultipTip": m23,
    "deleteTip": m24,
    "desc": MessageLookupByLibrary.simpleMessage(
      "Un client proxy multiplateforme basé sur ClashMeta, simple d’utilisation, open source et sans publicité.",
    ),
    "descRust": MessageLookupByLibrary.simpleMessage(
      "Un client proxy multiplateforme propulsé par un cœur Rust développé en interne, simple d’utilisation, open source et sans publicité.",
    ),
    "destination": MessageLookupByLibrary.simpleMessage("Destination"),
    "destinationGeoIP": MessageLookupByLibrary.simpleMessage(
      "GeoIP de destination",
    ),
    "destinationIPASN": MessageLookupByLibrary.simpleMessage(
      "ASN de l’IP de destination",
    ),
    "details": m25,
    "detectionTip": MessageLookupByLibrary.simpleMessage(
      "Repose sur une API tierce ; à titre indicatif uniquement",
    ),
    "developerMode": MessageLookupByLibrary.simpleMessage("Mode développeur"),
    "developerModeEnableTip": MessageLookupByLibrary.simpleMessage(
      "Le mode développeur est activé.",
    ),
    "diagnostics": MessageLookupByLibrary.simpleMessage("Diagnostics"),
    "dialerProxy": MessageLookupByLibrary.simpleMessage("Proxy de connexion"),
    "dialerProxyDesc": MessageLookupByLibrary.simpleMessage(
      "Le proxy de connexion est la sortie utilisée pour joindre le serveur NTP.",
    ),
    "dialerProxyLoopStopped": m26,
    "direct": MessageLookupByLibrary.simpleMessage("Direct"),
    "directShare": m27,
    "disableIcmpForwarding": MessageLookupByLibrary.simpleMessage(
      "Désactiver le transfert ICMP",
    ),
    "disableIcmpForwardingDesc": MessageLookupByLibrary.simpleMessage(
      "Avec le transfert ICMP désactivé, TUN répond lui-même au ping, qui n’indique donc plus la latence réelle.",
    ),
    "disableKeepAlive": MessageLookupByLibrary.simpleMessage(
      "Désactiver le keep-alive TCP",
    ),
    "disableUDP": MessageLookupByLibrary.simpleMessage("Désactiver UDP"),
    "disabled": MessageLookupByLibrary.simpleMessage("Désactivé"),
    "discardChanges": MessageLookupByLibrary.simpleMessage(
      "Abandonner les modifications ?",
    ),
    "disclaimer": MessageLookupByLibrary.simpleMessage("Avertissement"),
    "disclaimerAcceptContent": MessageLookupByLibrary.simpleMessage(
      "En installant, copiant ou utilisant le Logiciel, vous êtes réputé avoir lu et accepté l’intégralité de cette déclaration. Si vous n’êtes pas d’accord avec l’une de ses conditions, cessez immédiatement d’utiliser le Logiciel et désinstallez-le.",
    ),
    "disclaimerAcceptTitle": MessageLookupByLibrary.simpleMessage(
      "Acceptation",
    ),
    "disclaimerAcknowledgeLabel": MessageLookupByLibrary.simpleMessage(
      "J\'ai lu et compris cette déclaration",
    ),
    "disclaimerAcknowledgeTip": MessageLookupByLibrary.simpleMessage(
      "Pour confirmer que vous avez compris, lisez la déclaration suivante et cochez la case ci-dessous :",
    ),
    "disclaimerAcknowledgeTitle": MessageLookupByLibrary.simpleMessage(
      "Confirmer la déclaration",
    ),
    "disclaimerChangesContent": MessageLookupByLibrary.simpleMessage(
      "Les développeurs peuvent réviser cette déclaration à chaque version, et la révision prend effet à la publication de cette version. Continuer à utiliser le Logiciel après une mise à jour signifie que vous acceptez la déclaration révisée.",
    ),
    "disclaimerChangesTitle": MessageLookupByLibrary.simpleMessage(
      "Modifications de cette déclaration",
    ),
    "disclaimerDesc": MessageLookupByLibrary.simpleMessage(
      "Avant d’utiliser Skyward (« le Logiciel »), veuillez lire attentivement cette déclaration et vous assurer de l’avoir comprise dans son intégralité. Appuyer sur « Accepter » signifie que vous avez lu, compris et accepté chacune des conditions ci-dessous. Si vous n’êtes pas d’accord, appuyez sur « Quitter » et cessez d’utiliser le Logiciel.",
    ),
    "disclaimerLiabilityContent": MessageLookupByLibrary.simpleMessage(
      "Dans toute la mesure permise par la loi applicable, ni les développeurs ni aucun contributeur ne sauraient être tenus responsables de dommages directs, indirects, accessoires, spéciaux, punitifs ou consécutifs résultant de l’utilisation ou de l’impossibilité d’utiliser le Logiciel, y compris, sans s’y limiter, la perte de données, les dommages matériels, les pannes réseau, l’interruption d’activité, le manque à gagner ou tout litige qui en découlerait, même s’ils ont été avertis de la possibilité de tels dommages.",
    ),
    "disclaimerLiabilityTitle": MessageLookupByLibrary.simpleMessage(
      "Limitation de responsabilité",
    ),
    "disclaimerLicenseContent": MessageLookupByLibrary.simpleMessage(
      "Le Logiciel est open source sous licence GPL-3.0. Vous pouvez l’utiliser, le modifier et le distribuer librement tant que vous respectez cette licence, qui exige que les œuvres dérivées soient elles aussi publiées sous GPL-3.0 et que les mentions de droit d’auteur d’origine soient conservées.\n\nLes composants tiers du Logiciel, dont le cœur Clash.Meta, suivent leurs propres licences. Les auteurs d’origine ne sont pas responsables des problèmes liés aux versions modifiées ou redistribuées.",
    ),
    "disclaimerLicenseTitle": MessageLookupByLibrary.simpleMessage(
      "Licence open source",
    ),
    "disclaimerNoServiceStatement": MessageLookupByLibrary.simpleMessage(
      "Le Logiciel ne fournit lui-même aucun serveur proxy, nœud, abonnement ni service d’accès au réseau, et n’a aucun partenariat, mandat ni lien de garantie avec un quelconque fournisseur de tels services.",
    ),
    "disclaimerPrivacyContent": MessageLookupByLibrary.simpleMessage(
      "Le Logiciel ne collecte ni ne transmet vos URL d’abonnement, détails de nœuds, contenus de configuration, sites visités, historiques de connexion, contenus de trafic ou journaux. Ces données restent sur votre appareil et les développeurs n’y ont pas accès.\n\nLe Logiciel n’accède au réseau que lorsque vous utilisez une fonction qui en a besoin, par exemple pour récupérer l’URL d’abonnement que vous avez fournie lors de la mise à jour d’un profil, ou pour contacter GitHub lors de la recherche de mises à jour.\n\nLe Logiciel n’inclut aucun service d’analyse ni de rapport de plantage, sur aucune plateforme.",
    ),
    "disclaimerPrivacyTitle": MessageLookupByLibrary.simpleMessage(
      "Collecte de données et confidentialité",
    ),
    "disclaimerResponsibilityContent": MessageLookupByLibrary.simpleMessage(
      "Il vous incombe de vous assurer que l’utilisation du Logiciel est licite là où vous vivez, et vous assumez seul la responsabilité juridique de tout ce que vous faites avec lui et de ses conséquences.\n\nLes abonnements, nœuds et configurations que vous importez relèvent de votre choix. La licéité de leur source, la sécurité de leur contenu et la fiabilité de leur service sont une affaire entre vous et leurs fournisseurs.",
    ),
    "disclaimerResponsibilityTitle": MessageLookupByLibrary.simpleMessage(
      "Votre responsabilité",
    ),
    "disclaimerRestateHint": MessageLookupByLibrary.simpleMessage(
      "Saisissez la déclaration ci-dessus",
    ),
    "disclaimerRestateMismatch": MessageLookupByLibrary.simpleMessage(
      "Ne correspond pas à la déclaration",
    ),
    "disclaimerRestateTip": MessageLookupByLibrary.simpleMessage(
      "Pour confirmer que vous avez compris, saisissez la déclaration suivante en entier dans le champ ci-dessous :",
    ),
    "disclaimerRestateTitle": MessageLookupByLibrary.simpleMessage(
      "Recopier la déclaration",
    ),
    "disclaimerSoftwareContent": MessageLookupByLibrary.simpleMessage(
      "Le Logiciel est un client proxy réseau open source construit sur le cœur Clash.Meta (mihomo). Il se limite à fournir des outils locaux tels que la gestion de la configuration, le routage par règles et le transfert du trafic.",
    ),
    "disclaimerSoftwareTitle": MessageLookupByLibrary.simpleMessage(
      "Nature du logiciel",
    ),
    "disclaimerThirdPartyContent": MessageLookupByLibrary.simpleMessage(
      "Les liens d’abonnement, fichiers de configuration, jeux de règles, scripts, ressources externes et liens externes sont tous fournis par des tiers. Les développeurs ne peuvent ni ne vont vérifier ou garantir leur légalité, leur exactitude, leur sécurité ou leur disponibilité.\n\nTout vol de données, perte financière, bannissement de compte ou autre dommage causé par un contenu tiers se règle entre vous et le tiers concerné ; les développeurs n’en assument aucune responsabilité.",
    ),
    "disclaimerThirdPartyTitle": MessageLookupByLibrary.simpleMessage(
      "Contenus tiers",
    ),
    "disclaimerUsageContent": MessageLookupByLibrary.simpleMessage(
      "Le Logiciel est destiné uniquement à des usages non commerciaux tels que l’apprentissage, les échanges et la recherche technique. Toute utilisation à des fins commerciales est strictement interdite, y compris, sans s’y limiter, la distribution payante, la vente groupée, l’intégration à un service commercial ou l’exercice d’une activité au nom du Logiciel. Toute activité commerciale est étrangère au Logiciel et à ses développeurs.\n\nIl est strictement interdit d’utiliser le Logiciel à des fins contraires aux lois et règlements de votre pays ou de votre région, y compris, sans s’y limiter, le contournement de restrictions d’accès au réseau légalement imposées, la diffusion de contenus illicites, le lancement d’attaques réseau ou l’atteinte aux droits légitimes d’autrui.",
    ),
    "disclaimerUsageTitle": MessageLookupByLibrary.simpleMessage(
      "Restrictions d’utilisation",
    ),
    "disclaimerWarrantyContent": MessageLookupByLibrary.simpleMessage(
      "Le Logiciel est fourni « tel quel » et « selon disponibilité », sans garantie d’aucune sorte, expresse ou implicite, y compris, sans s’y limiter, les garanties de qualité marchande, d’adéquation à un usage particulier, d’absence de contrefaçon, de disponibilité ininterrompue, d’absence d’erreurs ou d’absence de failles de sécurité.\n\nLes développeurs ne garantissent pas que le Logiciel répondra à vos besoins ni qu’il fonctionnera sans interruption ni erreur.",
    ),
    "disclaimerWarrantyTitle": MessageLookupByLibrary.simpleMessage(
      "Absence de garantie",
    ),
    "disconnected": MessageLookupByLibrary.simpleMessage("Déconnecté"),
    "discoverNewVersion": MessageLookupByLibrary.simpleMessage(
      "Nouvelle version disponible",
    ),
    "dnsCacheCleared": MessageLookupByLibrary.simpleMessage("Cache DNS vidé"),
    "dnsHijackDesc": MessageLookupByLibrary.simpleMessage(
      "Sans cette entrée, TUN détourne toutes les requêtes DNS vers le port 53 (any:53).",
    ),
    "dnsHijacking": MessageLookupByLibrary.simpleMessage("Détournement DNS"),
    "dnsHijackingDesc": MessageLookupByLibrary.simpleMessage(
      "Skyward résout le DNS du tunnel",
    ),
    "dnsLeakAdvice": MessageLookupByLibrary.simpleMessage(
      "Pour les points en échec, activez le VPN et le détournement DNS dans « Avancé → Réseau », désactivez le DNS privé dans les réglages système et remplacez les amonts en clair par DoH dans les substitutions DNS.",
    ),
    "dnsLeakCheck": MessageLookupByLibrary.simpleMessage(
      "Vérification des fuites DNS",
    ),
    "dnsLeakDirect": MessageLookupByLibrary.simpleMessage(
      "Fuite par le port 53",
    ),
    "dnsLeakDirectBad": MessageLookupByLibrary.simpleMessage(
      "Une requête directe à 223.5.5.5 a renvoyé une vraie adresse, donc le DNS clair sort encore",
    ),
    "dnsLeakEncrypted": MessageLookupByLibrary.simpleMessage(
      "Résolution chiffrée",
    ),
    "dnsLeakEncryptedBad": MessageLookupByLibrary.simpleMessage(
      "Le résolveur amont est en DNS clair, donc chaque requête est lisible en chemin",
    ),
    "dnsLeakExternal": MessageLookupByLibrary.simpleMessage(
      "Vérifier dans un navigateur",
    ),
    "dnsLeakFail": MessageLookupByLibrary.simpleMessage("Échec"),
    "dnsLeakFakeIp": MessageLookupByLibrary.simpleMessage("Adresse factice"),
    "dnsLeakFakeIpBad": MessageLookupByLibrary.simpleMessage(
      "La réponse n\'est pas 198.18.x.x, donc cette requête n\'a pas été traitée par le fake-IP",
    ),
    "dnsLeakHijack": MessageLookupByLibrary.simpleMessage("Détournement DNS"),
    "dnsLeakHijackBad": MessageLookupByLibrary.simpleMessage(
      "any:53 n\'est pas défini, donc les requêtes vers d\'autres résolveurs ne sont pas capturées",
    ),
    "dnsLeakIpv6": MessageLookupByLibrary.simpleMessage("IPv6"),
    "dnsLeakIpv6Bad": MessageLookupByLibrary.simpleMessage(
      "Cet appareil détient une adresse IPv6 globale, et le trafic v6 peut contourner une capture IPv4 seule",
    ),
    "dnsLeakPass": MessageLookupByLibrary.simpleMessage("Réussi"),
    "dnsLeakRerun": MessageLookupByLibrary.simpleMessage("Vérifier à nouveau"),
    "dnsLeakRunning": MessageLookupByLibrary.simpleMessage("Vérification"),
    "dnsLeakTunnel": MessageLookupByLibrary.simpleMessage("Capture du trafic"),
    "dnsLeakTunnelBad": MessageLookupByLibrary.simpleMessage(
      "Le cœur est arrêté ou le VPN est coupé, donc les applications résolvent les noms elles-mêmes",
    ),
    "dnsLeakUnknown": MessageLookupByLibrary.simpleMessage("Indéterminé"),
    "dnsLeakWarn": MessageLookupByLibrary.simpleMessage("Attention"),
    "dnsMode": MessageLookupByLibrary.simpleMessage("Mode DNS"),
    "dnsOverride": MessageLookupByLibrary.simpleMessage("Substitution DNS"),
    "dnsOverrideDesc": MessageLookupByLibrary.simpleMessage(
      "Les entrées ajoutées ici remplacent le DNS de tous les profils URL et fichier ; tout ce qui n’est pas ajouté garde le réglage du profil. Les profils personnalisés définissent leur DNS dans leur contenu.",
    ),
    "dnsPolicyReplaced": MessageLookupByLibrary.simpleMessage(
      "Ce profil a ses propres politiques DNS ; les entrées ci-dessous les remplacent entièrement, donc les règles qui n’y figurent pas cessent de s’appliquer.",
    ),
    "dnsQueries": MessageLookupByLibrary.simpleMessage("Requêtes DNS"),
    "dockScale": MessageLookupByLibrary.simpleMessage(
      "Taille de la barre inférieure",
    ),
    "docked": MessageLookupByLibrary.simpleMessage("Ancrée"),
    "domain": MessageLookupByLibrary.simpleMessage("Domaine"),
    "done": MessageLookupByLibrary.simpleMessage("Terminé"),
    "download": MessageLookupByLibrary.simpleMessage("Réception"),
    "downloadBandwidth": MessageLookupByLibrary.simpleMessage(
      "Bande passante de réception",
    ),
    "downloadRestore": MessageLookupByLibrary.simpleMessage(
      "Télécharger et restaurer",
    ),
    "duration": MessageLookupByLibrary.simpleMessage("Durée"),
    "durationDays": m28,
    "durationHours": m29,
    "durationMinutes": m30,
    "edit": MessageLookupByLibrary.simpleMessage("Modifier"),
    "editDashboard": MessageLookupByLibrary.simpleMessage(
      "Modifier le tableau de bord",
    ),
    "editGlobalRules": MessageLookupByLibrary.simpleMessage(
      "Modifier les règles globales",
    ),
    "editProxy": MessageLookupByLibrary.simpleMessage("Modifier le proxy"),
    "editProxyGroup": MessageLookupByLibrary.simpleMessage(
      "Modifier le groupe de proxys",
    ),
    "editRule": MessageLookupByLibrary.simpleMessage("Modifier la règle"),
    "editSsid": MessageLookupByLibrary.simpleMessage("Modifier le SSID"),
    "editorUnavailable": MessageLookupByLibrary.simpleMessage(
      "Éditeur indisponible",
    ),
    "elapsed": MessageLookupByLibrary.simpleMessage("Durée"),
    "emptyFallback": MessageLookupByLibrary.simpleMessage("Repli si vide"),
    "emptyTip": m31,
    "en": MessageLookupByLibrary.simpleMessage("Anglais"),
    "enabled": MessageLookupByLibrary.simpleMessage("Activé"),
    "entries": MessageLookupByLibrary.simpleMessage(" entrées"),
    "error": MessageLookupByLibrary.simpleMessage("Erreur"),
    "errorDetails": MessageLookupByLibrary.simpleMessage("Détails de l’erreur"),
    "es": MessageLookupByLibrary.simpleMessage("Espagnol"),
    "exclude": MessageLookupByLibrary.simpleMessage(
      "Masquer des tâches récentes",
    ),
    "excludeDstPort": MessageLookupByLibrary.simpleMessage(
      "Ports de destination exclus",
    ),
    "excludeDstPortDesc": MessageLookupByLibrary.simpleMessage(
      "Le trafic vers les ports de destination exclus ne passe pas par TUN.",
    ),
    "excludeFilter": MessageLookupByLibrary.simpleMessage("Filtre d’exclusion"),
    "excludeInterface": MessageLookupByLibrary.simpleMessage(
      "Interfaces exclues",
    ),
    "excludeInterfaceDesc": MessageLookupByLibrary.simpleMessage(
      "Le trafic qui arrive sur les interfaces exclues, par exemple docker0, ne passe pas par TUN.",
    ),
    "excludeSrcPort": MessageLookupByLibrary.simpleMessage(
      "Ports source exclus",
    ),
    "excludeSrcPortDesc": MessageLookupByLibrary.simpleMessage(
      "Le trafic issu des ports source exclus ne passe pas par TUN.",
    ),
    "excludeSsids": MessageLookupByLibrary.simpleMessage("SSID exclus"),
    "excludeSsidsDesc": MessageLookupByLibrary.simpleMessage(
      "Lorsque vous êtes connecté à un Wi-Fi dont le SSID est exclu, l’état d’exécution de l’app change automatiquement.",
    ),
    "excludeUid": MessageLookupByLibrary.simpleMessage("ID utilisateur exclus"),
    "excludeUidDesc": MessageLookupByLibrary.simpleMessage(
      "Le trafic des processus des ID utilisateur exclus ne passe pas par TUN.",
    ),
    "existsTip": m32,
    "exit": MessageLookupByLibrary.simpleMessage("Quitter"),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage(
      "Quitter le plein écran",
    ),
    "exitNodes": MessageLookupByLibrary.simpleMessage("Nœuds de sortie"),
    "expectedStatus": MessageLookupByLibrary.simpleMessage("Statut attendu"),
    "expireTime": MessageLookupByLibrary.simpleMessage("Date d’expiration"),
    "exportFile": MessageLookupByLibrary.simpleMessage("Exporter le fichier"),
    "exportLogs": MessageLookupByLibrary.simpleMessage("Exporter les journaux"),
    "exportOrUpload": MessageLookupByLibrary.simpleMessage(
      "Exporter / téléverser",
    ),
    "exportSuccess": MessageLookupByLibrary.simpleMessage(
      "Exportation réussie",
    ),
    "extend": MessageLookupByLibrary.simpleMessage("Extension"),
    "extendMode": MessageLookupByLibrary.simpleMessage("Mode d’extension"),
    "extendScript": MessageLookupByLibrary.simpleMessage("Script d’extension"),
    "externalController": MessageLookupByLibrary.simpleMessage(
      "Contrôleur externe",
    ),
    "externalControllerDesc": MessageLookupByLibrary.simpleMessage(
      "Le contrôleur externe permet de piloter le cœur via le port 9090.",
    ),
    "externalControllerSecret": MessageLookupByLibrary.simpleMessage(
      "Secret du contrôleur externe",
    ),
    "externalLink": MessageLookupByLibrary.simpleMessage("Lien externe"),
    "extraLarge": MessageLookupByLibrary.simpleMessage("Très grande"),
    "fade": MessageLookupByLibrary.simpleMessage("Fondu"),
    "failedCount": m33,
    "failedItem": m34,
    "fakeipFilter": MessageLookupByLibrary.simpleMessage("Filtre Fake-IP"),
    "fakeipFilterMode": MessageLookupByLibrary.simpleMessage(
      "Mode du filtre Fake-IP",
    ),
    "fakeipFilterModeDesc": MessageLookupByLibrary.simpleMessage(
      "En mode filtre Fake-IP, la liste noire exclut les correspondances, la liste blanche ne falsifie que les correspondances, et « rule » les traite comme des règles.",
    ),
    "fakeipRange": MessageLookupByLibrary.simpleMessage("Plage Fake-IP"),
    "fakeipRange6": MessageLookupByLibrary.simpleMessage(
      "Plage Fake-IP (IPv6)",
    ),
    "fakeipTtl": MessageLookupByLibrary.simpleMessage("TTL Fake-IP"),
    "fallbackFilter": MessageLookupByLibrary.simpleMessage("Filtre de repli"),
    "file": MessageLookupByLibrary.simpleMessage("Fichier"),
    "fileDesc": MessageLookupByLibrary.simpleMessage(
      "Importer directement un fichier de profil",
    ),
    "fileIsUpdate": MessageLookupByLibrary.simpleMessage(
      "Le fichier a été modifié. Enregistrer les modifications ?",
    ),
    "filter": MessageLookupByLibrary.simpleMessage("Filtrer"),
    "filters": MessageLookupByLibrary.simpleMessage("Filtres"),
    "findProcessMode": MessageLookupByLibrary.simpleMessage(
      "Recherche de processus",
    ),
    "floating": MessageLookupByLibrary.simpleMessage("Flottante"),
    "followProfile": MessageLookupByLibrary.simpleMessage("Suivre le profil"),
    "followSystem": MessageLookupByLibrary.simpleMessage("Suivre le système"),
    "fontFamily": MessageLookupByLibrary.simpleMessage("Police"),
    "fontSize": MessageLookupByLibrary.simpleMessage("Taille"),
    "forceDnsMapping": MessageLookupByLibrary.simpleMessage(
      "Forcer le mappage DNS",
    ),
    "forceDnsMappingDesc": MessageLookupByLibrary.simpleMessage(
      "Forcer le mappage DNS analyse aussi les connexions dont le domaine provient d’un mappage DNS.",
    ),
    "forceDomain": MessageLookupByLibrary.simpleMessage("Domaines forcés"),
    "forceDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Les domaines forcés sont aussi analysés ; les autres connexions qui ont déjà un domaine sont laissées telles quelles.",
    ),
    "forceRestartCoreTip": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment forcer le redémarrage du cœur ?",
    ),
    "fr": MessageLookupByLibrary.simpleMessage("Français"),
    "general": MessageLookupByLibrary.simpleMessage("Général"),
    "geoResources": MessageLookupByLibrary.simpleMessage("Geo"),
    "geoSkipped": m35,
    "geoUpdated": m36,
    "geodataLoader": MessageLookupByLibrary.simpleMessage(
      "Mode Geo à faible mémoire",
    ),
    "global": MessageLookupByLibrary.simpleMessage("Global"),
    "go": MessageLookupByLibrary.simpleMessage("Aller"),
    "goDownload": MessageLookupByLibrary.simpleMessage("Télécharger"),
    "goToConfigureAddedRules": MessageLookupByLibrary.simpleMessage(
      "Aller à la configuration des règles ajoutées",
    ),
    "goToConfigureScript": MessageLookupByLibrary.simpleMessage(
      "Aller à la configuration du script",
    ),
    "grid": MessageLookupByLibrary.simpleMessage("Grille"),
    "groupCount": m37,
    "groupCountUnit": MessageLookupByLibrary.simpleMessage("groupes"),
    "groupTimeoutCount": m38,
    "hapticFeedback": MessageLookupByLibrary.simpleMessage("Retour haptique"),
    "hapticFeedbackDesc": MessageLookupByLibrary.simpleMessage(
      "Légère vibration lors des appuis dans l\'application.",
    ),
    "hasCacheChange": MessageLookupByLibrary.simpleMessage(
      "Mettre les modifications en cache ?",
    ),
    "hashByInUser": MessageLookupByLibrary.simpleMessage(
      "Hachage par utilisateur entrant",
    ),
    "healthCheck": MessageLookupByLibrary.simpleMessage("Contrôle d’état"),
    "helperCorruptTip": MessageLookupByLibrary.simpleMessage(
      "Service Helper indisponible ; le mode TUN ne peut pas être activé. Réinstallez Skyward pour le rétablir.",
    ),
    "hex": MessageLookupByLibrary.simpleMessage("Hex"),
    "hideFromList": MessageLookupByLibrary.simpleMessage("Masquer de la liste"),
    "hideIp": MessageLookupByLibrary.simpleMessage("Masquer l’IP"),
    "hideLabelOnScroll": MessageLookupByLibrary.simpleMessage(
      "Masquer les libellés pendant le défilement",
    ),
    "hideLabelOnScrollDesc": MessageLookupByLibrary.simpleMessage(
      "Pendant le défilement de la page, la barre inférieure ne garde que ses icônes",
    ),
    "hideNotification": MessageLookupByLibrary.simpleMessage(
      "Masquer la notification permanente",
    ),
    "hideNotificationTip": MessageLookupByLibrary.simpleMessage(
      "Le proxy continue de fonctionner. Android impose une notification de service au premier plan : celle-ci devient silencieuse et n\'apparaît pas sur l\'écran de verrouillage ; les réglages système permettent de la désactiver complètement",
    ),
    "hidePassword": MessageLookupByLibrary.simpleMessage(
      "Masquer le mot de passe",
    ),
    "hideTimeoutProxies": MessageLookupByLibrary.simpleMessage(
      "Masquer les proxys expirés",
    ),
    "hitsUnit": MessageLookupByLibrary.simpleMessage("correspondances"),
    "hopInterval": MessageLookupByLibrary.simpleMessage("Intervalle de saut"),
    "host": MessageLookupByLibrary.simpleMessage("Hôte"),
    "hostname": MessageLookupByLibrary.simpleMessage("Nom d’hôte"),
    "hotkeyConflictWith": m39,
    "hotkeyDesc": MessageLookupByLibrary.simpleMessage(
      "Les raccourcis globaux fonctionnent même lorsque la fenêtre est masquée. Appuyez sur une action pour enregistrer sa combinaison de touches.",
    ),
    "hotkeyManagement": MessageLookupByLibrary.simpleMessage(
      "Gestion des raccourcis",
    ),
    "hotkeyNeedsModifier": m40,
    "hotkeyNotSet": MessageLookupByLibrary.simpleMessage("Non défini"),
    "hotkeyUnavailable": MessageLookupByLibrary.simpleMessage(
      "Non enregistré, il est peut-être pris par une autre app",
    ),
    "hours": MessageLookupByLibrary.simpleMessage("heures"),
    "hoursAgo": m41,
    "hoursAgoShort": m42,
    "hue": MessageLookupByLibrary.simpleMessage("Teinte"),
    "icon": MessageLookupByLibrary.simpleMessage("Icône"),
    "iconRecords": MessageLookupByLibrary.simpleMessage(
      "Historique des icônes",
    ),
    "iconSets": MessageLookupByLibrary.simpleMessage("Jeux d’icônes"),
    "iconSetsEmptyTip": MessageLookupByLibrary.simpleMessage(
      "Aucun jeu d’icônes pour le moment. Ajoutez-en dans Ressources des profils personnalisés → Jeux d’icônes",
    ),
    "iconStyle": MessageLookupByLibrary.simpleMessage("Style des icônes"),
    "iconStyleFilled": MessageLookupByLibrary.simpleMessage("Pleines"),
    "iconStyleHidden": MessageLookupByLibrary.simpleMessage("Masquées"),
    "iconStylePlain": MessageLookupByLibrary.simpleMessage("Simples"),
    "iconUrl": MessageLookupByLibrary.simpleMessage("URL de l’icône"),
    "ignoreBatteryOptimization": MessageLookupByLibrary.simpleMessage(
      "Ignorer l’optimisation de la batterie",
    ),
    "import": MessageLookupByLibrary.simpleMessage("Importer"),
    "importConfigInvalid": MessageLookupByLibrary.simpleMessage(
      "Ce fichier n’est pas une configuration importable",
    ),
    "importConfigReplaceTip": MessageLookupByLibrary.simpleMessage(
      "L’importation remplace les groupes de proxys, les règles et les réglages actuels de ce profil",
    ),
    "importFile": MessageLookupByLibrary.simpleMessage(
      "Importer depuis un fichier",
    ),
    "importFromLink": MessageLookupByLibrary.simpleMessage(
      "Importer depuis un lien",
    ),
    "importUrl": MessageLookupByLibrary.simpleMessage(
      "Importer depuis une URL",
    ),
    "inbound": MessageLookupByLibrary.simpleMessage("Entrant"),
    "includeInterface": MessageLookupByLibrary.simpleMessage(
      "Interfaces incluses",
    ),
    "includeInterfaceDesc": MessageLookupByLibrary.simpleMessage(
      "Seul le trafic arrivant sur les interfaces incluses passe par TUN, et les interfaces exclues ne s’appliquent plus.",
    ),
    "includeUid": MessageLookupByLibrary.simpleMessage("ID utilisateur inclus"),
    "includeUidDesc": MessageLookupByLibrary.simpleMessage(
      "Seul le trafic des processus des ID utilisateur inclus passe par TUN.",
    ),
    "infiniteTime": MessageLookupByLibrary.simpleMessage("N’expire jamais"),
    "init": MessageLookupByLibrary.simpleMessage("Initialisation"),
    "initFailed": MessageLookupByLibrary.simpleMessage("Échec du démarrage"),
    "initFailedTip": MessageLookupByLibrary.simpleMessage(
      "Skyward a rencontré une erreur au démarrage et ne peut pas continuer. Copiez les détails pour signaler le problème. Si cela se reproduit, effacer les données permet généralement de relancer l’app.",
    ),
    "initiator": MessageLookupByLibrary.simpleMessage("Initiateur"),
    "initiatorShort": MessageLookupByLibrary.simpleMessage("De"),
    "inputProxyGroupName": MessageLookupByLibrary.simpleMessage(
      "Saisissez le nom du groupe de proxys",
    ),
    "inputRuleContent": MessageLookupByLibrary.simpleMessage(
      "Saisissez le contenu de la règle",
    ),
    "installedAppsPermissionDeniedMessage":
        MessageLookupByLibrary.simpleMessage(
          "L’autorisation de la liste des apps a été refusée ; les apps installées ne peuvent donc pas être listées. Veuillez l’accorder manuellement dans les réglages du système.",
        ),
    "installedAppsPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "Ce système masque la liste des apps installées tant que l’autorisation n’est pas accordée. Accordez-la pour configurer le proxy par app.",
    ),
    "installedAppsPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "Autorisation de la liste des apps requise",
    ),
    "installedFonts": MessageLookupByLibrary.simpleMessage(
      "Polices installées",
    ),
    "intelligentSelected": MessageLookupByLibrary.simpleMessage(
      "Sélection intelligente",
    ),
    "interfaceName": MessageLookupByLibrary.simpleMessage("Nom de l’interface"),
    "interfaceNameDesc": MessageLookupByLibrary.simpleMessage(
      "Le nom de l’interface est l’interface réseau utilisée par les connexions sortantes.",
    ),
    "interfaceNameMode": MessageLookupByLibrary.simpleMessage(
      "Interface sortante",
    ),
    "interfaceNameModeClear": MessageLookupByLibrary.simpleMessage("Aucune"),
    "interfaceNameModeCustom": MessageLookupByLibrary.simpleMessage(
      "Personnalisée",
    ),
    "interfaceNameModeFollow": MessageLookupByLibrary.simpleMessage(
      "Suivre la configuration",
    ),
    "internet": MessageLookupByLibrary.simpleMessage("Internet"),
    "interval": MessageLookupByLibrary.simpleMessage("Intervalle"),
    "intranetIP": MessageLookupByLibrary.simpleMessage("IP du réseau local"),
    "invalidBackupFile": MessageLookupByLibrary.simpleMessage(
      "Fichier de sauvegarde non valide",
    ),
    "invalidCidrContent": MessageLookupByLibrary.simpleMessage(
      "Saisissez une plage d’IP au format CIDR, par exemple 192.168.0.0/16",
    ),
    "invalidDscpContent": MessageLookupByLibrary.simpleMessage(
      "Une marque DSCP ne peut pas dépasser 63",
    ),
    "invalidHostContent": MessageLookupByLibrary.simpleMessage(
      "Saisissez un domaine ou une adresse IP",
    ),
    "invalidIconSet": MessageLookupByLibrary.simpleMessage(
      "Jeu d’icônes non valide",
    ),
    "invalidLinkTip": MessageLookupByLibrary.simpleMessage(
      "Ce n’est ni un lien d’abonnement ni un lien de partage de proxy",
    ),
    "invalidListenContent": MessageLookupByLibrary.simpleMessage(
      "Saisissez une adresse et un port, par exemple 0.0.0.0:1053",
    ),
    "invalidNetworkContent": MessageLookupByLibrary.simpleMessage(
      "Seuls tcp ou udp sont pris en charge",
    ),
    "invalidPolicy": m43,
    "invalidPortRangeContent": MessageLookupByLibrary.simpleMessage(
      "Saisissez un port ou une plage, par exemple 443 ou 8000-9000",
    ),
    "invalidProfileQrcode": MessageLookupByLibrary.simpleMessage(
      "Ce code QR ne contient pas de lien de profil",
    ),
    "invalidProxy": m44,
    "invalidProxyProvider": m45,
    "invalidRangeContent": MessageLookupByLibrary.simpleMessage(
      "Saisissez des nombres ou des plages tels que 80 ou 8000-9000, séparés par /",
    ),
    "invalidRuleSet": m46,
    "invalidSubRule": m47,
    "ipAddress": MessageLookupByLibrary.simpleMessage("Adresse IP"),
    "ipAsn": MessageLookupByLibrary.simpleMessage("ASN"),
    "ipFlagAbuser": MessageLookupByLibrary.simpleMessage("Antécédents d’abus"),
    "ipFlagProxy": MessageLookupByLibrary.simpleMessage("Proxy"),
    "ipFlagTor": MessageLookupByLibrary.simpleMessage("Tor"),
    "ipFlagVpn": MessageLookupByLibrary.simpleMessage("VPN"),
    "ipFlags": MessageLookupByLibrary.simpleMessage("Indicateurs"),
    "ipOrganization": MessageLookupByLibrary.simpleMessage("Organisation"),
    "ipQualityFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible de déterminer le type de l’IP",
    ),
    "ipQualityGood": MessageLookupByLibrary.simpleMessage("Bonne"),
    "ipQualityLevel": MessageLookupByLibrary.simpleMessage("Niveau"),
    "ipQualityNormal": MessageLookupByLibrary.simpleMessage("Normale"),
    "ipQualityRetry": MessageLookupByLibrary.simpleMessage(
      "Vérifier à nouveau",
    ),
    "ipQualityRisky": MessageLookupByLibrary.simpleMessage("À risque"),
    "ipQualityShort": MessageLookupByLibrary.simpleMessage("Qualité"),
    "ipQualitySource": MessageLookupByLibrary.simpleMessage("Réponse de"),
    "ipQualitySources": MessageLookupByLibrary.simpleMessage("Sources"),
    "ipSourceIpMismatch": MessageLookupByLibrary.simpleMessage(
      "IP sortante différente",
    ),
    "ipSourceNoType": MessageLookupByLibrary.simpleMessage("Aucun type"),
    "ipSourceRateLimited": MessageLookupByLibrary.simpleMessage(
      "Limite de débit atteinte",
    ),
    "ipType": MessageLookupByLibrary.simpleMessage("Type"),
    "ipTypeBusiness": MessageLookupByLibrary.simpleMessage("Entreprise"),
    "ipTypeHosting": MessageLookupByLibrary.simpleMessage("Centre de données"),
    "ipTypeMobile": MessageLookupByLibrary.simpleMessage("Réseau mobile"),
    "ipTypeResidential": MessageLookupByLibrary.simpleMessage("Résidentielle"),
    "ipTypeUnknown": MessageLookupByLibrary.simpleMessage("Type inconnu"),
    "ipVersion": MessageLookupByLibrary.simpleMessage("Version d’IP"),
    "ipv6Desc": MessageLookupByLibrary.simpleMessage(
      "Le trafic IPv6 n’est reçu que si IPv6 est activé.",
    ),
    "ipv6InboundDesc": MessageLookupByLibrary.simpleMessage(
      "Avec IPv6 activé, le VPN autorise le trafic IPv6 entrant.",
    ),
    "ipv6Timeout": MessageLookupByLibrary.simpleMessage(
      "Délai d’expiration IPv6 (ms)",
    ),
    "itemsCount": m48,
    "ja": MessageLookupByLibrary.simpleMessage("Japonais"),
    "justNow": MessageLookupByLibrary.simpleMessage("À l’instant"),
    "keepAliveIdle": MessageLookupByLibrary.simpleMessage(
      "Inactivité keep-alive TCP",
    ),
    "keepAliveIntervalDesc": MessageLookupByLibrary.simpleMessage(
      "Intervalle keep-alive TCP",
    ),
    "key": MessageLookupByLibrary.simpleMessage("Clé"),
    "ko": MessageLookupByLibrary.simpleMessage("Coréen"),
    "label": MessageLookupByLibrary.simpleMessage("Libellé"),
    "language": MessageLookupByLibrary.simpleMessage("Langue"),
    "large": MessageLookupByLibrary.simpleMessage("Grande"),
    "last7Days": MessageLookupByLibrary.simpleMessage("7 derniers jours"),
    "lastUpdated": MessageLookupByLibrary.simpleMessage("Dernière mise à jour"),
    "launchInterrupted": MessageLookupByLibrary.simpleMessage(
      "Démarrage inachevé",
    ),
    "launchInterruptedTip": MessageLookupByLibrary.simpleMessage(
      "L’app s’est arrêtée de façon inattendue lors de son dernier démarrage. La configuration automatique a été ignorée pour ce lancement ; vous pouvez la démarrer manuellement pour réessayer.",
    ),
    "layout": MessageLookupByLibrary.simpleMessage("Disposition"),
    "leakCheck": MessageLookupByLibrary.simpleMessage(
      "Vérification des fuites",
    ),
    "light": MessageLookupByLibrary.simpleMessage("Clair"),
    "lineIssueTip": m49,
    "lineWrap": MessageLookupByLibrary.simpleMessage("Retour à la ligne"),
    "link": MessageLookupByLibrary.simpleMessage("Lien"),
    "linkDesc": MessageLookupByLibrary.simpleMessage(
      "Obtenir un profil depuis un lien d’abonnement ou un lien de partage de proxy",
    ),
    "liquidGlass": MessageLookupByLibrary.simpleMessage("Liquid Glass"),
    "list": MessageLookupByLibrary.simpleMessage("Liste"),
    "listen": MessageLookupByLibrary.simpleMessage("Écoute"),
    "listenRoutingMark": MessageLookupByLibrary.simpleMessage(
      "Marque de routage d’écoute",
    ),
    "listenRoutingMarkDesc": MessageLookupByLibrary.simpleMessage(
      "La marque de routage d’écoute ne fonctionne que sous Linux.",
    ),
    "liveConnections": MessageLookupByLibrary.simpleMessage(
      "Connexions en direct",
    ),
    "loading": MessageLookupByLibrary.simpleMessage("Chargement…"),
    "local": MessageLookupByLibrary.simpleMessage("Local"),
    "localBackupDesc": MessageLookupByLibrary.simpleMessage(
      "Enregistre toutes les données actuelles de Skyward.",
    ),
    "localImage": MessageLookupByLibrary.simpleMessage("Image locale"),
    "localNetwork": MessageLookupByLibrary.simpleMessage("Proxy LAN"),
    "localNetworkDeniedTip": MessageLookupByLibrary.simpleMessage(
      "Autorisation du réseau local refusée : la pile gvisor est utilisée, le LAN est inaccessible.",
    ),
    "localNetworkDesc": MessageLookupByLibrary.simpleMessage(
      "Désactivé, les adresses du réseau local, de bouclage et de multidiffusion ne passent pas par l\'interface virtuelle.",
    ),
    "localProxies": MessageLookupByLibrary.simpleMessage("Proxys locaux"),
    "localStorage": MessageLookupByLibrary.simpleMessage("Stockage local"),
    "locationPermission": MessageLookupByLibrary.simpleMessage(
      "Autorisation de localisation",
    ),
    "locationPermissionDeniedMessage": MessageLookupByLibrary.simpleMessage(
      "L’autorisation de localisation a été refusée ; le nom du Wi-Fi actuel ne peut donc pas être lu. Veuillez l’activer manuellement dans les réglages du système.",
    ),
    "locationPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "Le système exige l’autorisation de localisation pour lire le nom du Wi-Fi. Sur Android, choisissez « Toujours autoriser », sinon le nom du Wi-Fi ne peut pas être lu lorsque l’app est en arrière-plan.",
    ),
    "locationPermissionGuide": m50,
    "locationPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "Autorisation de localisation requise",
    ),
    "log": MessageLookupByLibrary.simpleMessage("Journal"),
    "logLevel": MessageLookupByLibrary.simpleMessage(
      "Niveau de journalisation",
    ),
    "logcat": MessageLookupByLibrary.simpleMessage("Logcat"),
    "logcatDesc": MessageLookupByLibrary.simpleMessage(
      "Désactiver Logcat masque l’entrée Journaux.",
    ),
    "logs": MessageLookupByLibrary.simpleMessage("Journaux"),
    "logsAndDiagnostics": MessageLookupByLibrary.simpleMessage(
      "Journaux et diagnostic",
    ),
    "logsTest": MessageLookupByLibrary.simpleMessage("Test des journaux"),
    "loopback": MessageLookupByLibrary.simpleMessage(
      "Exemption de bouclage UWP",
    ),
    "loose": MessageLookupByLibrary.simpleMessage("Aérée"),
    "manageYourData": MessageLookupByLibrary.simpleMessage(
      "Gérez vos données Skyward",
    ),
    "matchCase": MessageLookupByLibrary.simpleMessage("Respecter la casse"),
    "matchSourceIp": MessageLookupByLibrary.simpleMessage(
      "Faire correspondre l’IP source",
    ),
    "matchTarget": MessageLookupByLibrary.simpleMessage("MATCH-TARGET"),
    "maxFailedTimes": MessageLookupByLibrary.simpleMessage("Échecs maximum"),
    "maxLengthTip": m51,
    "maximize": MessageLookupByLibrary.simpleMessage("Agrandir"),
    "memoryAppResident": MessageLookupByLibrary.simpleMessage(
      "Mémoire résidente",
    ),
    "memoryAppShared": MessageLookupByLibrary.simpleMessage("App et partagée"),
    "memoryCoreBudget": MessageLookupByLibrary.simpleMessage("Plafond du cœur"),
    "memoryCoreHeapIdle": MessageLookupByLibrary.simpleMessage("Tas inactif"),
    "memoryCoreHeapInuse": MessageLookupByLibrary.simpleMessage("Tas utilisé"),
    "memoryCoreNotRunning": MessageLookupByLibrary.simpleMessage(
      "Le cœur n’est pas en cours d’exécution",
    ),
    "memoryCoreRuntime": MessageLookupByLibrary.simpleMessage(
      "Surcharge du runtime",
    ),
    "memoryCoreStack": MessageLookupByLibrary.simpleMessage(
      "Piles de goroutines",
    ),
    "memoryEstimateDesc": MessageLookupByLibrary.simpleMessage(
      "Estimation d’après la mémoire résidente du processus ; elle peut différer de ce qu’indique le système.",
    ),
    "memoryEstimateSharedDesc": MessageLookupByLibrary.simpleMessage(
      "Le cœur s’exécute dans le processus de l’app. Sa part est estimée à partir des statistiques du runtime, et le reste compte comme mémoire de l’app et partagée.",
    ),
    "memoryInfo": MessageLookupByLibrary.simpleMessage("Infos mémoire"),
    "memoryInfoDesc": MessageLookupByLibrary.simpleMessage(
      "Mémoire utilisée par l’app et le cœur",
    ),
    "memoryReleased": MessageLookupByLibrary.simpleMessage("Mémoire libérée"),
    "memoryReleasedSize": m52,
    "messageTest": MessageLookupByLibrary.simpleMessage("Test de message"),
    "messageTestTip": MessageLookupByLibrary.simpleMessage(
      "Ceci est un message.",
    ),
    "mine": MessageLookupByLibrary.simpleMessage("Moi"),
    "minimize": MessageLookupByLibrary.simpleMessage("Réduire"),
    "minimizeOnExit": MessageLookupByLibrary.simpleMessage(
      "Réduire à la fermeture",
    ),
    "minutes": MessageLookupByLibrary.simpleMessage("minutes"),
    "minutesAgo": m53,
    "minutesAgoShort": m54,
    "mixedPort": MessageLookupByLibrary.simpleMessage("Port mixte"),
    "mode": MessageLookupByLibrary.simpleMessage("Mode"),
    "monochromeIcon": MessageLookupByLibrary.simpleMessage("Icône monochrome"),
    "monochromeScheme": MessageLookupByLibrary.simpleMessage("Monochrome"),
    "month": MessageLookupByLibrary.simpleMessage("Mois"),
    "monthsAgo": m55,
    "monthsAgoShort": m56,
    "more": MessageLookupByLibrary.simpleMessage("Plus"),
    "moreThemeSettings": MessageLookupByLibrary.simpleMessage(
      "Plus d\'options de thème",
    ),
    "motionSection": MessageLookupByLibrary.simpleMessage("Animation"),
    "mtuFarAboveHint": MessageLookupByLibrary.simpleMessage(
      "La valeur actuelle dépasse largement les 1500 habituels et peut provoquer des coupures ou des saccades.",
    ),
    "mtuRangeHint": MessageLookupByLibrary.simpleMessage("Suggested 1280–1500"),
    "name": MessageLookupByLibrary.simpleMessage("Nom"),
    "navigationBarStyle": MessageLookupByLibrary.simpleMessage(
      "Barre inférieure",
    ),
    "navigationSection": MessageLookupByLibrary.simpleMessage("Navigation"),
    "network": MessageLookupByLibrary.simpleMessage("Réseau"),
    "networkAccessDeniedError": m57,
    "networkBadResponseError": m58,
    "networkCancelledError": MessageLookupByLibrary.simpleMessage(
      "La requête a été annulée",
    ),
    "networkConnectionError": MessageLookupByLibrary.simpleMessage(
      "Impossible de se connecter au serveur. Vérifiez votre connexion réseau ou vos réglages de proxy",
    ),
    "networkControl": MessageLookupByLibrary.simpleMessage(
      "Contrôle du réseau",
    ),
    "networkHostLookupError": MessageLookupByLibrary.simpleMessage(
      "Impossible de résoudre l’adresse du serveur. Vérifiez que l’URL est correcte et que le DNS fonctionne",
    ),
    "networkName": MessageLookupByLibrary.simpleMessage("Nom du réseau"),
    "networkNotFoundError": m59,
    "networkOverview": MessageLookupByLibrary.simpleMessage("Aperçu du réseau"),
    "networkRateLimitedError": MessageLookupByLibrary.simpleMessage(
      "Trop de requêtes (HTTP 429). Patientez un instant puis réessayez",
    ),
    "networkRequestFailed": m60,
    "networkSecret": MessageLookupByLibrary.simpleMessage("Secret du réseau"),
    "networkServerError": m61,
    "networkSpeed": MessageLookupByLibrary.simpleMessage("Débit réseau"),
    "networkTakeover": MessageLookupByLibrary.simpleMessage(
      "Prise en charge du trafic",
    ),
    "networkTimeoutError": MessageLookupByLibrary.simpleMessage(
      "La requête a expiré. Vérifiez votre réseau ou votre proxy, puis réessayez",
    ),
    "networkTlsError": MessageLookupByLibrary.simpleMessage(
      "Échec de la connexion sécurisée. Le certificat du serveur est peut-être invalide, ou la connexion est interceptée",
    ),
    "networkType": MessageLookupByLibrary.simpleMessage("Type de réseau"),
    "nextMatch": MessageLookupByLibrary.simpleMessage("Résultat suivant"),
    "nextPeriod": MessageLookupByLibrary.simpleMessage("Suivant"),
    "no": MessageLookupByLibrary.simpleMessage("Non"),
    "noBackupRecords": MessageLookupByLibrary.simpleMessage(
      "Aucun historique pour l\'instant",
    ),
    "noBackupRecordsDesc": MessageLookupByLibrary.simpleMessage(
      "Les historiques apparaîtront ici après une sauvegarde.",
    ),
    "noData": MessageLookupByLibrary.simpleMessage("Aucune donnée"),
    "noInfo": MessageLookupByLibrary.simpleMessage("Aucune information"),
    "noLongerRemind": MessageLookupByLibrary.simpleMessage(
      "Ne plus me le rappeler",
    ),
    "noNetwork": MessageLookupByLibrary.simpleMessage("Aucun réseau"),
    "noNetworkApp": MessageLookupByLibrary.simpleMessage("Apps sans réseau"),
    "noResolve": MessageLookupByLibrary.simpleMessage("Ne pas résoudre l’IP"),
    "noResolveHostname": MessageLookupByLibrary.simpleMessage(
      "Ne pas résoudre le nom d’hôte",
    ),
    "noSearchResults": MessageLookupByLibrary.simpleMessage("Aucun résultat"),
    "nodes": MessageLookupByLibrary.simpleMessage("Nœuds"),
    "nonTextProviderFile": MessageLookupByLibrary.simpleMessage(
      "Cette ressource externe n’est pas un fichier texte",
    ),
    "none": MessageLookupByLibrary.simpleMessage("Aucun"),
    "notRunning": MessageLookupByLibrary.simpleMessage("À l’arrêt"),
    "notSelectedTip": MessageLookupByLibrary.simpleMessage(
      "Le groupe de proxys actuel n’est pas sélectionnable",
    ),
    "ntpInterval": MessageLookupByLibrary.simpleMessage(
      "Intervalle de synchronisation (minutes)",
    ),
    "ntpStatusDesc": MessageLookupByLibrary.simpleMessage(
      "NTP récupère l’heure auprès d’un serveur NTP au lieu de l’horloge système.",
    ),
    "nullProfileDesc": MessageLookupByLibrary.simpleMessage(
      "Ajoutez un profil pour commencer",
    ),
    "nullTip": m62,
    "numberRangeTip": m63,
    "numberTip": m64,
    "obfs": MessageLookupByLibrary.simpleMessage("Obfuscation"),
    "obfsHost": MessageLookupByLibrary.simpleMessage("Hôte d’obfuscation"),
    "obfsMode": MessageLookupByLibrary.simpleMessage("Mode d’obfuscation"),
    "obfsParam": MessageLookupByLibrary.simpleMessage(
      "Paramètre d’obfuscation",
    ),
    "obfsPassword": MessageLookupByLibrary.simpleMessage(
      "Mot de passe d’obfuscation",
    ),
    "onDemand": MessageLookupByLibrary.simpleMessage("À la demande"),
    "onDemandDesc": MessageLookupByLibrary.simpleMessage(
      "À la demande met le proxy en pause sur les Wi-Fi exclus.",
    ),
    "onlyStatisticsProxy": MessageLookupByLibrary.simpleMessage(
      "Ne compter que le trafic proxy",
    ),
    "optional": MessageLookupByLibrary.simpleMessage("Facultatif"),
    "options": MessageLookupByLibrary.simpleMessage("Options"),
    "other": MessageLookupByLibrary.simpleMessage("Autre"),
    "otherContributors": MessageLookupByLibrary.simpleMessage(
      "Autres contributeurs",
    ),
    "outbound": MessageLookupByLibrary.simpleMessage("Sortant"),
    "outboundExit": MessageLookupByLibrary.simpleMessage("Sortie"),
    "outboundIp": MessageLookupByLibrary.simpleMessage("IP sortante"),
    "outboundMode": MessageLookupByLibrary.simpleMessage("Mode sortant"),
    "overrideDestination": MessageLookupByLibrary.simpleMessage(
      "Remplacer la destination",
    ),
    "overrideDestinationDesc": MessageLookupByLibrary.simpleMessage(
      "Remplacer la destination se connecte au domaine détecté plutôt qu’à l’adresse d’origine.",
    ),
    "overrideEntries": MessageLookupByLibrary.simpleMessage(
      "Entrées de remplacement",
    ),
    "pagesLabel": MessageLookupByLibrary.simpleMessage("Pages"),
    "parsePureIp": MessageLookupByLibrary.simpleMessage(
      "Analyser les IP seules",
    ),
    "parsePureIpDesc": MessageLookupByLibrary.simpleMessage(
      "Analyser les IP seules inspecte les connexions qui ne portent qu’une adresse IP.",
    ),
    "password": MessageLookupByLibrary.simpleMessage("Mot de passe"),
    "paste": MessageLookupByLibrary.simpleMessage("Coller"),
    "pasteDesc": MessageLookupByLibrary.simpleMessage(
      "Coller un lien d\'abonnement depuis le presse-papiers",
    ),
    "peers": MessageLookupByLibrary.simpleMessage("Pairs"),
    "perApp": MessageLookupByLibrary.simpleMessage("Par application"),
    "perAppDesc": MessageLookupByLibrary.simpleMessage(
      "Choisissez les applications qui utilisent le proxy.",
    ),
    "pickFromAlbum": MessageLookupByLibrary.simpleMessage(
      "Choisir dans l’album",
    ),
    "pinWindow": MessageLookupByLibrary.simpleMessage("Épingler la fenêtre"),
    "pleaseBindWebDAV": MessageLookupByLibrary.simpleMessage(
      "Veuillez lier un WebDAV",
    ),
    "pleaseEnterScriptName": MessageLookupByLibrary.simpleMessage(
      "Veuillez saisir un nom de script",
    ),
    "pleaseUploadValidQrcode": MessageLookupByLibrary.simpleMessage(
      "Veuillez importer un code QR valide",
    ),
    "plugin": MessageLookupByLibrary.simpleMessage("Plugin"),
    "pluginCipher": MessageLookupByLibrary.simpleMessage(
      "Chiffrement du plugin",
    ),
    "pluginHost": MessageLookupByLibrary.simpleMessage("Hôte du plugin"),
    "pluginMode": MessageLookupByLibrary.simpleMessage("Mode du plugin"),
    "pluginPassword": MessageLookupByLibrary.simpleMessage(
      "Mot de passe du plugin",
    ),
    "pluginPath": MessageLookupByLibrary.simpleMessage("Chemin du plugin"),
    "pluginUsername": MessageLookupByLibrary.simpleMessage(
      "Nom d’utilisateur du plugin",
    ),
    "port": MessageLookupByLibrary.simpleMessage("Port"),
    "portConflictTip": MessageLookupByLibrary.simpleMessage(
      "Veuillez saisir un autre port",
    ),
    "portHopping": MessageLookupByLibrary.simpleMessage("Saut de port"),
    "portTip": m65,
    "portValue": m66,
    "ports": MessageLookupByLibrary.simpleMessage("Ports"),
    "preSharedKey": MessageLookupByLibrary.simpleMessage("Clé prépartagée"),
    "preferences": MessageLookupByLibrary.simpleMessage("Préférences"),
    "preferred": MessageLookupByLibrary.simpleMessage("Préféré"),
    "prerequisites": MessageLookupByLibrary.simpleMessage("Prérequis"),
    "pressKeyboard": MessageLookupByLibrary.simpleMessage(
      "Appuyez sur une combinaison de touches",
    ),
    "preview": MessageLookupByLibrary.simpleMessage("Aperçu"),
    "previousMatch": MessageLookupByLibrary.simpleMessage("Résultat précédent"),
    "previousPeriod": MessageLookupByLibrary.simpleMessage("Précédent"),
    "privacy": MessageLookupByLibrary.simpleMessage("Privacy"),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage("Privacy Policy"),
    "privacyPolicyContactContent": MessageLookupByLibrary.simpleMessage(
      "If you have questions about this privacy policy, please open an issue at https://github.com/threely-lab/Skyward.",
    ),
    "privacyPolicyContactTitle": MessageLookupByLibrary.simpleMessage(
      "Contact",
    ),
    "privacyPolicyDataCollectionContent": MessageLookupByLibrary.simpleMessage(
      "Skyward does not collect or upload your subscription URLs, node information, configuration content, visited websites, connection records, traffic content, or logs. All such data is stored only on your device and is never transmitted to the developer.\n\nThe app only accesses the network when you use features that require it, such as updating subscriptions (accessing the subscription URL you provided) or checking for updates (accessing GitHub).",
    ),
    "privacyPolicyDataCollectionTitle": MessageLookupByLibrary.simpleMessage(
      "Data Collection",
    ),
    "privacyPolicyDataRetentionContent": MessageLookupByLibrary.simpleMessage(
      "Data remains on your device until you delete it. Uninstalling the app removes all app data. We retain nothing on any server because we operate no servers that receive your data.",
    ),
    "privacyPolicyDataRetentionTitle": MessageLookupByLibrary.simpleMessage(
      "Data Retention",
    ),
    "privacyPolicyDataSecurityContent": MessageLookupByLibrary.simpleMessage(
      "Your configuration and subscription data is stored in the app\'s private storage on your device, protected by the operating system\'s sandbox. Sensitive items such as the controller secret are stored in the system keystore where available.",
    ),
    "privacyPolicyDataSecurityTitle": MessageLookupByLibrary.simpleMessage(
      "Data Security",
    ),
    "privacyPolicyDataSharingContent": MessageLookupByLibrary.simpleMessage(
      "We do not share, sell, or disclose your data to any third party. There are no analytics SDKs, crash reporting services, or advertising frameworks integrated into the app.",
    ),
    "privacyPolicyDataSharingTitle": MessageLookupByLibrary.simpleMessage(
      "Data Sharing",
    ),
    "privacyPolicyDataUseContent": MessageLookupByLibrary.simpleMessage(
      "All data stays on your device. We use it solely to provide the app\'s functionality: managing your proxy configurations, establishing VPN connections, and displaying network statistics. We do not use your data for advertising, analytics, or any other purpose.",
    ),
    "privacyPolicyDataUseTitle": MessageLookupByLibrary.simpleMessage(
      "How We Use Data",
    ),
    "privateKey": MessageLookupByLibrary.simpleMessage("Clé privée"),
    "privateKeyPassphrase": MessageLookupByLibrary.simpleMessage(
      "Phrase secrète de la clé privée",
    ),
    "process": MessageLookupByLibrary.simpleMessage("Processus"),
    "profile": MessageLookupByLibrary.simpleMessage("Profil"),
    "profileAutoUpdateIntervalInvalidValidationDesc":
        MessageLookupByLibrary.simpleMessage(
          "Veuillez saisir un intervalle valide",
        ),
    "profileAutoUpdateIntervalNullValidationDesc":
        MessageLookupByLibrary.simpleMessage(
          "Veuillez saisir l’intervalle de mise à jour automatique",
        ),
    "profileDaysLeft": m67,
    "profileDnsSettingsDesc": MessageLookupByLibrary.simpleMessage(
      "S’applique uniquement à ce profil et prime sur les entrées de substitution DNS des réglages réseau.",
    ),
    "profileExpiresIn": m68,
    "profileHasUpdate": MessageLookupByLibrary.simpleMessage(
      "Le profil a été modifié. Désactiver la mise à jour automatique ?",
    ),
    "profileNameNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Veuillez saisir le nom du profil",
    ),
    "profileSettingsDesc": MessageLookupByLibrary.simpleMessage(
      "S’applique uniquement à ce profil ; tout ce qui n’est pas ajouté utilise la valeur par défaut.",
    ),
    "profileTunSettingsDesc": MessageLookupByLibrary.simpleMessage(
      "S’applique uniquement à ce profil et prime sur les entrées de remplacement TUN des réglages réseau.",
    ),
    "profileUpdatedAt": m69,
    "profileUrlInvalidValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Veuillez saisir une URL de profil valide",
    ),
    "profileUrlNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Veuillez saisir l’URL du profil",
    ),
    "profiles": MessageLookupByLibrary.simpleMessage("Profils"),
    "profilesSort": MessageLookupByLibrary.simpleMessage("Trier les profils"),
    "project": MessageLookupByLibrary.simpleMessage("Projet"),
    "protocol": MessageLookupByLibrary.simpleMessage("Protocole"),
    "protocolParam": MessageLookupByLibrary.simpleMessage(
      "Paramètre du protocole",
    ),
    "protocolVersion": MessageLookupByLibrary.simpleMessage(
      "Version du protocole",
    ),
    "providerInUse": m70,
    "providerUrlTip": MessageLookupByLibrary.simpleMessage(
      "Seuls les fournisseurs distants sont pris en charge",
    ),
    "providers": MessageLookupByLibrary.simpleMessage("Ressources externes"),
    "proxies": MessageLookupByLibrary.simpleMessage("Proxys"),
    "proxiesCount": m71,
    "proxiesProfileLabel": m72,
    "proxiesRemovedTip": m73,
    "proxiesReplacedTip": m74,
    "proxyChains": MessageLookupByLibrary.simpleMessage("Chaîne de proxys"),
    "proxyGroup": MessageLookupByLibrary.simpleMessage("Groupe de proxys"),
    "proxyGroupEmpty": MessageLookupByLibrary.simpleMessage(
      "Le groupe de proxys est vide",
    ),
    "proxyGroupInUse": m75,
    "proxyGroupsAfterStart": MessageLookupByLibrary.simpleMessage(
      "Les groupes s’affichent ici une fois le cœur démarré",
    ),
    "proxyGroupsCount": m76,
    "proxyProviders": MessageLookupByLibrary.simpleMessage(
      "Fournisseurs de proxys",
    ),
    "proxyShare": m77,
    "proxyType": MessageLookupByLibrary.simpleMessage("Type de proxy"),
    "pruneCache": MessageLookupByLibrary.simpleMessage("Nettoyer le cache"),
    "publicKey": MessageLookupByLibrary.simpleMessage("Clé publique"),
    "pureBlack": MessageLookupByLibrary.simpleMessage("Noir pur"),
    "pureBlackMode": MessageLookupByLibrary.simpleMessage("Mode noir pur"),
    "qrcode": MessageLookupByLibrary.simpleMessage("Code QR"),
    "qrcodeDesc": MessageLookupByLibrary.simpleMessage(
      "Scannez un code QR pour obtenir un profil",
    ),
    "qrcodeTooLongTip": MessageLookupByLibrary.simpleMessage(
      "Ce lien est trop long pour un code QR. Utilisez Copier le lien.",
    ),
    "quickActions": MessageLookupByLibrary.simpleMessage("Actions rapides"),
    "quickEdit": MessageLookupByLibrary.simpleMessage("Modification rapide"),
    "rankDetail": m78,
    "rcxActiveScriptedGroups": MessageLookupByLibrary.simpleMessage(
      "Groupes scriptés actifs",
    ),
    "rcxAddGroup": MessageLookupByLibrary.simpleMessage("Ajouter un groupe"),
    "rcxAddKind": MessageLookupByLibrary.simpleMessage(
      "Ajouter un type de réseau",
    ),
    "rcxAddTag": MessageLookupByLibrary.simpleMessage("Ajouter une étiquette"),
    "rcxAdvanced": MessageLookupByLibrary.simpleMessage("Avancé"),
    "rcxAllGroups": MessageLookupByLibrary.simpleMessage("Tous les groupes"),
    "rcxAnyServer": MessageLookupByLibrary.simpleMessage("N’importe lequel"),
    "rcxBackToAuto": MessageLookupByLibrary.simpleMessage(
      "Revenir en automatique",
    ),
    "rcxBalanced": MessageLookupByLibrary.simpleMessage("Équilibré"),
    "rcxBasedOn": MessageLookupByLibrary.simpleMessage("Basé sur"),
    "rcxBehaviour": MessageLookupByLibrary.simpleMessage("Comportement"),
    "rcxBringChanges": MessageLookupByLibrary.simpleMessage(
      "Reprendre les changements",
    ),
    "rcxBringChangesHint": MessageLookupByLibrary.simpleMessage(
      "Vos modifications sont conservées",
    ),
    "rcxChangeServer": MessageLookupByLibrary.simpleMessage(
      "Changer de serveur",
    ),
    "rcxChangeTo": MessageLookupByLibrary.simpleMessage("Choisir parmi"),
    "rcxCheckDifferent": m79,
    "rcxCheckGroup": MessageLookupByLibrary.simpleMessage("Groupe"),
    "rcxCheckNone": MessageLookupByLibrary.simpleMessage(
      "Ne trouverait aucun serveur",
    ),
    "rcxCheckOn": m80,
    "rcxCheckOpen": MessageLookupByLibrary.simpleMessage(
      "ouvre les sites bloqués",
    ),
    "rcxCheckSame": m81,
    "rcxChecks": MessageLookupByLibrary.simpleMessage(
      "Fréquence des vérifications",
    ),
    "rcxCondAdd": MessageLookupByLibrary.simpleMessage("Ajouter une condition"),
    "rcxCondAll": MessageLookupByLibrary.simpleMessage("Toutes les conditions"),
    "rcxCondAlways": MessageLookupByLibrary.simpleMessage("Toujours"),
    "rcxCondAny": MessageLookupByLibrary.simpleMessage(
      "N’importe quelle condition",
    ),
    "rcxCondAnyServer": MessageLookupByLibrary.simpleMessage(
      "N’importe quel serveur",
    ),
    "rcxCondAtLeast": MessageLookupByLibrary.simpleMessage("est au moins"),
    "rcxCondAtMost": MessageLookupByLibrary.simpleMessage("est au plus"),
    "rcxCondClause": m82,
    "rcxCondCountry": MessageLookupByLibrary.simpleMessage("Pays"),
    "rcxCondField": MessageLookupByLibrary.simpleMessage("Champ"),
    "rcxCondIgnoreCase": MessageLookupByLibrary.simpleMessage(
      "Ignorer la casse",
    ),
    "rcxCondLess": MessageLookupByLibrary.simpleMessage("est inférieur à"),
    "rcxCondMatch": MessageLookupByLibrary.simpleMessage("Correspondance"),
    "rcxCondMore": MessageLookupByLibrary.simpleMessage("est supérieur à"),
    "rcxCondNoNames": MessageLookupByLibrary.simpleMessage("Aucun déclaré"),
    "rcxCondNotPrefix": MessageLookupByLibrary.simpleMessage("non"),
    "rcxCondOp": MessageLookupByLibrary.simpleMessage("Opérateur"),
    "rcxCondPattern": MessageLookupByLibrary.simpleMessage("Motif"),
    "rcxCondText": MessageLookupByLibrary.simpleMessage("En texte"),
    "rcxCondTooComplex": MessageLookupByLibrary.simpleMessage(
      "Cette condition imbrique des groupes ; elle s’édite donc en texte.",
    ),
    "rcxCondValue": MessageLookupByLibrary.simpleMessage("Valeur"),
    "rcxCondValues": MessageLookupByLibrary.simpleMessage(
      "Valeurs séparées par des virgules",
    ),
    "rcxConsentAllow": MessageLookupByLibrary.simpleMessage("Autoriser"),
    "rcxConsentAsk": m83,
    "rcxConsentHint": MessageLookupByLibrary.simpleMessage(
      "Tant que vous ne l’autorisez pas, le groupe utilise le comportement Simple. Les sites ne sont contactés que via vos serveurs ou pour tester le réseau.",
    ),
    "rcxConsentTitle": MessageLookupByLibrary.simpleMessage(
      "Autorisation requise",
    ),
    "rcxContacts": MessageLookupByLibrary.simpleMessage("Sites contactés"),
    "rcxContactsHint": MessageLookupByLibrary.simpleMessage(
      "Les sites tiers n’appartiennent ni à votre fournisseur ni aux comportements intégrés.",
    ),
    "rcxControl": MessageLookupByLibrary.simpleMessage("Contrôle"),
    "rcxCountryAll": MessageLookupByLibrary.simpleMessage("Tous les pays"),
    "rcxCountryOnServers": MessageLookupByLibrary.simpleMessage(
      "Sur vos serveurs",
    ),
    "rcxCountryPickMany": MessageLookupByLibrary.simpleMessage(
      "Choisir des pays",
    ),
    "rcxCountryPickOne": MessageLookupByLibrary.simpleMessage(
      "Choisir un pays",
    ),
    "rcxCountryServers": m84,
    "rcxCountryVerified": MessageLookupByLibrary.simpleMessage("vérifié"),
    "rcxDeleteProfile": m85,
    "rcxDetails": MessageLookupByLibrary.simpleMessage("Détails"),
    "rcxDirectSplit": MessageLookupByLibrary.simpleMessage(
      "Sites directs via ce groupe",
    ),
    "rcxDirectSplitActive": MessageLookupByLibrary.simpleMessage(
      "Actif maintenant",
    ),
    "rcxDirectSplitHint": MessageLookupByLibrary.simpleMessage(
      "Si les sites que vos règles envoient en direct ne s’ouvrent plus, ils passeront par ce groupe. Les adresses locales restent toujours directes.",
    ),
    "rcxDirectSplitStandby": MessageLookupByLibrary.simpleMessage(
      "En attente : les sites directs s’ouvrent encore",
    ),
    "rcxDuplicate": MessageLookupByLibrary.simpleMessage("Modifier une copie"),
    "rcxEnergyEco": MessageLookupByLibrary.simpleMessage("Économe"),
    "rcxEnergyPrecise": MessageLookupByLibrary.simpleMessage("Précis"),
    "rcxEnergyToday": m86,
    "rcxExcept": m87,
    "rcxExcludedByProfile": MessageLookupByLibrary.simpleMessage(
      "Exclu par le comportement",
    ),
    "rcxExcludedCooldown": MessageLookupByLibrary.simpleMessage(
      "Ignoré après « Changer de serveur »",
    ),
    "rcxExcludedNoMatch": MessageLookupByLibrary.simpleMessage(
      "Hors des serveurs retenus",
    ),
    "rcxExcludedNoTier": MessageLookupByLibrary.simpleMessage(
      "Ne correspond à aucune préférence",
    ),
    "rcxExcludedPending": MessageLookupByLibrary.simpleMessage(
      "Pas encore vérifié",
    ),
    "rcxExcludedUnroutable": MessageLookupByLibrary.simpleMessage(
      "Pas un serveur",
    ),
    "rcxExit": m88,
    "rcxExport": MessageLookupByLibrary.simpleMessage("Exporter"),
    "rcxFeelCalm": MessageLookupByLibrary.simpleMessage("Rarement"),
    "rcxFeelEager": MessageLookupByLibrary.simpleMessage("Souvent"),
    "rcxFieldAlive": MessageLookupByLibrary.simpleMessage("Fonctionne"),
    "rcxFieldCurrent": MessageLookupByLibrary.simpleMessage("Utilisé"),
    "rcxFieldDead": MessageLookupByLibrary.simpleMessage("Ne fonctionne pas"),
    "rcxFieldDiag": MessageLookupByLibrary.simpleMessage("Diagnostic réseau"),
    "rcxFieldEntry": MessageLookupByLibrary.simpleMessage("Pays d’entrée"),
    "rcxFieldExit": MessageLookupByLibrary.simpleMessage("Pays de sortie"),
    "rcxFieldFails": MessageLookupByLibrary.simpleMessage(
      "Échoue à la vérification",
    ),
    "rcxFieldKind": MessageLookupByLibrary.simpleMessage("Type de réseau"),
    "rcxFieldLatency": MessageLookupByLibrary.simpleMessage("Latence, ms"),
    "rcxFieldMeasured": MessageLookupByLibrary.simpleMessage("Mesuré"),
    "rcxFieldMetered": MessageLookupByLibrary.simpleMessage("Réseau limité"),
    "rcxFieldName": MessageLookupByLibrary.simpleMessage("Nom"),
    "rcxFieldPasses": MessageLookupByLibrary.simpleMessage(
      "Réussit la vérification",
    ),
    "rcxFieldPortal": MessageLookupByLibrary.simpleMessage("Page de connexion"),
    "rcxFieldProvider": MessageLookupByLibrary.simpleMessage("Fournisseur"),
    "rcxFieldServer": MessageLookupByLibrary.simpleMessage(
      "Adresse du serveur",
    ),
    "rcxFieldTag": MessageLookupByLibrary.simpleMessage("Étiquette"),
    "rcxFieldTransport": MessageLookupByLibrary.simpleMessage(
      "Type de connexion",
    ),
    "rcxFieldType": MessageLookupByLibrary.simpleMessage("Protocole"),
    "rcxFieldUdp": MessageLookupByLibrary.simpleMessage("Prend en charge UDP"),
    "rcxFixedHint": MessageLookupByLibrary.simpleMessage(
      "Tout le groupe passe par ce membre sans recherche de serveur ; choisissez un répartiteur de charge ou un groupe imbriqué pour tout lui confier.",
    ),
    "rcxFixedOn": m89,
    "rcxFromScenario": m90,
    "rcxFromYours": MessageLookupByLibrary.simpleMessage(
      "Le vôtre pour ce groupe",
    ),
    "rcxGroupProfiles": MessageLookupByLibrary.simpleMessage("Comportements"),
    "rcxGroupProfilesHint": MessageLookupByLibrary.simpleMessage(
      "Comment un groupe choisit son serveur. Touchez le vôtre pour le modifier, un autre pour en modifier une copie.",
    ),
    "rcxHealthAlive": MessageLookupByLibrary.simpleMessage("Fonctionne"),
    "rcxHealthDead": MessageLookupByLibrary.simpleMessage("Ne fonctionne pas"),
    "rcxHealthStale": MessageLookupByLibrary.simpleMessage(
      "Fonctionnait auparavant",
    ),
    "rcxHealthUnknown": MessageLookupByLibrary.simpleMessage("Non vérifié"),
    "rcxHistory": MessageLookupByLibrary.simpleMessage("Historique"),
    "rcxHistoryVersions": MessageLookupByLibrary.simpleMessage(
      "Versions antérieures",
    ),
    "rcxHowToChoose": MessageLookupByLibrary.simpleMessage(
      "Comment choisir le serveur",
    ),
    "rcxHubAuto": MessageLookupByLibrary.simpleMessage("Utiliser un scénario"),
    "rcxHubBundle": MessageLookupByLibrary.simpleMessage("Dans ce fichier"),
    "rcxHubChange": MessageLookupByLibrary.simpleMessage("Choisir un scénario"),
    "rcxHubCopyConfirm": MessageLookupByLibrary.simpleMessage(
      "Modifier une copie",
    ),
    "rcxHubCopyMessage": m91,
    "rcxHubCopyTitle": MessageLookupByLibrary.simpleMessage(
      "Modifier une copie ?",
    ),
    "rcxHubDescriptionHint": MessageLookupByLibrary.simpleMessage(
      "Ce que fait ce scénario",
    ),
    "rcxHubEverythingElse": MessageLookupByLibrary.simpleMessage(
      "Tout le reste",
    ),
    "rcxHubGroupsEmpty": MessageLookupByLibrary.simpleMessage(
      "Cet abonnement ne comporte aucun groupe scripté actif.",
    ),
    "rcxHubLibrary": MessageLookupByLibrary.simpleMessage(
      "Bibliothèque de scénarios",
    ),
    "rcxHubNeedsCore": MessageLookupByLibrary.simpleMessage(
      "Démarrez la connexion pour voir le routage automatique",
    ),
    "rcxHubNetworks": MessageLookupByLibrary.simpleMessage("Types de réseau"),
    "rcxHubNoProfile": MessageLookupByLibrary.simpleMessage("Aucun abonnement"),
    "rcxHubNoProfileHint": MessageLookupByLibrary.simpleMessage(
      "Ajoutez d’abord un abonnement ; le routage automatique utilise ses groupes.",
    ),
    "rcxHubOffHint": MessageLookupByLibrary.simpleMessage(
      "Un scénario peut gérer les routes, les groupes de proxys et le mode du tunnel de cet abonnement.",
    ),
    "rcxHubOtherGroups": MessageLookupByLibrary.simpleMessage(
      "Groupes de ce scénario",
    ),
    "rcxHubOtherGroupsHint": MessageLookupByLibrary.simpleMessage(
      "Ce que ce scénario fait avec chaque groupe d’abonnement.",
    ),
    "rcxHubRoutes": MessageLookupByLibrary.simpleMessage("Routes"),
    "rcxHubRoutesHint": MessageLookupByLibrary.simpleMessage(
      "Le trafic prend la première route qui correspond, de haut en bas ; le reste passe par « Tout le reste ».",
    ),
    "rcxHubRoutesRuleOnly": m92,
    "rcxImportAdd": MessageLookupByLibrary.simpleMessage(
      "Ajouter à ma bibliothèque",
    ),
    "rcxImportNeedsCore": MessageLookupByLibrary.simpleMessage(
      "Démarrez le noyau de l’app pour vérifier ce fichier.",
    ),
    "rcxImportTitle": MessageLookupByLibrary.simpleMessage(
      "Importer le routage automatique",
    ),
    "rcxImported": m93,
    "rcxJournalFailure": m94,
    "rcxJournalMode": m95,
    "rcxKindChecking": MessageLookupByLibrary.simpleMessage("vérification"),
    "rcxKindGroupsHint": MessageLookupByLibrary.simpleMessage(
      "Sur ce réseau, ils remplacent les groupes du scénario de même nom ; les autres fonctionnent comme sur tous les réseaux.",
    ),
    "rcxKindName": MessageLookupByLibrary.simpleMessage("Nom"),
    "rcxKindNameInvalid": MessageLookupByLibrary.simpleMessage(
      "Lettres latines minuscules, chiffres et tirets, 24 au maximum",
    ),
    "rcxKindOpen": MessageLookupByLibrary.simpleMessage("internet ouvert"),
    "rcxKindPortal": MessageLookupByLibrary.simpleMessage("page de connexion"),
    "rcxKindWhen": MessageLookupByLibrary.simpleMessage("Reconnu lorsque"),
    "rcxKindWhenHint": MessageLookupByLibrary.simpleMessage(
      "Les types sont testés de haut en bas ; le réseau reçoit le premier qui correspond.",
    ),
    "rcxKindWhitelist": MessageLookupByLibrary.simpleMessage(
      "listes blanches seulement",
    ),
    "rcxLadderAdd": MessageLookupByLibrary.simpleMessage("Ajouter une étape"),
    "rcxLadderAdvanced": MessageLookupByLibrary.simpleMessage(
      "Condition avancée…",
    ),
    "rcxLadderAnyWorking": MessageLookupByLibrary.simpleMessage(
      "Tout serveur qui fonctionne",
    ),
    "rcxLadderCountry": MessageLookupByLibrary.simpleMessage("Pays"),
    "rcxLadderEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Ajoutez des étapes pour préférer certains serveurs",
    ),
    "rcxLadderExceptCountries": MessageLookupByLibrary.simpleMessage(
      "Tous sauf ces pays",
    ),
    "rcxLadderFallThrough": MessageLookupByLibrary.simpleMessage(
      "si aucun ne fonctionne",
    ),
    "rcxLadderFits": m96,
    "rcxLadderInherited": MessageLookupByLibrary.simpleMessage(
      "Issu du comportement — modifiez une étape pour avoir votre propre ordre",
    ),
    "rcxLadderLastResortHint": MessageLookupByLibrary.simpleMessage(
      "Les serveurs d’une étape de dernier recours ne servent que si aucune autre étape, même plus bas, n’a de serveur qui fonctionne.",
    ),
    "rcxLadderLatency": m97,
    "rcxLadderLatencyUnder": MessageLookupByLibrary.simpleMessage(
      "Latence inférieure à, ms",
    ),
    "rcxLadderNameContains": MessageLookupByLibrary.simpleMessage(
      "Le nom contient",
    ),
    "rcxLadderNameHas": m98,
    "rcxLadderNot": m99,
    "rcxLadderOther": MessageLookupByLibrary.simpleMessage("Autres conditions"),
    "rcxLadderProvider": m100,
    "rcxLadderServersIn": MessageLookupByLibrary.simpleMessage(
      "Serveurs de cette étape",
    ),
    "rcxLadderStep": m101,
    "rcxLadderTag": m102,
    "rcxLadderTitle": MessageLookupByLibrary.simpleMessage(
      "Ordre des serveurs",
    ),
    "rcxLadderUdp": MessageLookupByLibrary.simpleMessage("UDP"),
    "rcxLastResort": MessageLookupByLibrary.simpleMessage("Dernier recours"),
    "rcxLevel": MessageLookupByLibrary.simpleMessage("Complexité"),
    "rcxLevelAdvanced": MessageLookupByLibrary.simpleMessage("Avancé"),
    "rcxLevelSimple": MessageLookupByLibrary.simpleMessage("Simple"),
    "rcxLine": m103,
    "rcxLintCheckUnused": m104,
    "rcxLintConsent": m105,
    "rcxLintGroupMissing": m106,
    "rcxLintPoolEmpty": m107,
    "rcxLintTagUnused": m108,
    "rcxLintTierEmpty": m109,
    "rcxLintTierUnreachable": m110,
    "rcxMainGroup": MessageLookupByLibrary.simpleMessage("Tout le reste"),
    "rcxMakeSmart": MessageLookupByLibrary.simpleMessage(
      "Utiliser la sélection scriptée",
    ),
    "rcxMakeSmartHint": MessageLookupByLibrary.simpleMessage(
      "Le comportement choisi détermine comment ce groupe sélectionne un serveur.",
    ),
    "rcxManageHint": MessageLookupByLibrary.simpleMessage(
      "Gérez les comportements dans Outils → Configuration avancée → Groupes scriptés.",
    ),
    "rcxMatchAdd": MessageLookupByLibrary.simpleMessage("Ajouter une entrée"),
    "rcxMatchAllServices": MessageLookupByLibrary.simpleMessage(
      "Tous les services",
    ),
    "rcxMatchCidr": MessageLookupByLibrary.simpleMessage("Plage IP"),
    "rcxMatchCustom": MessageLookupByLibrary.simpleMessage("Personnalisé"),
    "rcxMatchDomain": MessageLookupByLibrary.simpleMessage("Domaine"),
    "rcxMatchGeoip": MessageLookupByLibrary.simpleMessage("Catégorie d’IP"),
    "rcxMatchGeosite": MessageLookupByLibrary.simpleMessage(
      "Catégorie de sites",
    ),
    "rcxMatchHint": MessageLookupByLibrary.simpleMessage(
      "Domaines, plages IP, apps ou ensembles de règles que cette route prend aussi.",
    ),
    "rcxMatchInvalid": MessageLookupByLibrary.simpleMessage(
      "Valeur non valide",
    ),
    "rcxMatchKeyword": MessageLookupByLibrary.simpleMessage(
      "Mot-clé de domaine",
    ),
    "rcxMatchMore": m111,
    "rcxMatchNoResolve": MessageLookupByLibrary.simpleMessage(
      "Ne pas résoudre les domaines",
    ),
    "rcxMatchNone": MessageLookupByLibrary.simpleMessage("Aucun trafic choisi"),
    "rcxMatchProcess": MessageLookupByLibrary.simpleMessage("Application"),
    "rcxMatchRuleSet": MessageLookupByLibrary.simpleMessage(
      "Ensemble de règles",
    ),
    "rcxMatchServices": MessageLookupByLibrary.simpleMessage("Services"),
    "rcxMatchSuffix": MessageLookupByLibrary.simpleMessage(
      "Domaine et sous-domaines",
    ),
    "rcxMatchType": MessageLookupByLibrary.simpleMessage("Type"),
    "rcxMatchTypeHint": MessageLookupByLibrary.simpleMessage(
      "Un suffixe de domaine couvre aussi tous les sous-domaines.",
    ),
    "rcxMatchValue": MessageLookupByLibrary.simpleMessage("Valeur"),
    "rcxMergeFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible de reprendre les changements",
    ),
    "rcxMerged": MessageLookupByLibrary.simpleMessage("Changements repris"),
    "rcxMergedConflicts": m112,
    "rcxModeAuto": MessageLookupByLibrary.simpleMessage("Auto"),
    "rcxModeAutoHint": MessageLookupByLibrary.simpleMessage(
      "Choisit le meilleur serveur fonctionnel selon l’ordre des serveurs et change quand il tombe en panne.",
    ),
    "rcxModeBackToAuto": MessageLookupByLibrary.simpleMessage(
      "Rendre le mode au scénario",
    ),
    "rcxModeByScenario": MessageLookupByLibrary.simpleMessage(
      "Le scénario définit le mode sur ce réseau",
    ),
    "rcxModeIs": m113,
    "rcxModeKeep": MessageLookupByLibrary.simpleMessage("Ne pas changer"),
    "rcxModeManual": MessageLookupByLibrary.simpleMessage("Manuel"),
    "rcxModeManualHint": MessageLookupByLibrary.simpleMessage(
      "Le groupe conserve le serveur que vous choisissez dans Proxys.",
    ),
    "rcxModeManualNow": MessageLookupByLibrary.simpleMessage(
      "Vous avez choisi le mode vous-même ; le scénario attend que vous choisissiez « Par scénario »",
    ),
    "rcxModePinnedHint": m114,
    "rcxModeScenario": MessageLookupByLibrary.simpleMessage("Par scénario"),
    "rcxModeYours": MessageLookupByLibrary.simpleMessage(
      "Sur ce réseau, le mode est le vôtre",
    ),
    "rcxNeedsConsent": MessageLookupByLibrary.simpleMessage(
      "Nécessite votre autorisation",
    ),
    "rcxNetwork": m115,
    "rcxNewProfile": MessageLookupByLibrary.simpleMessage(
      "Nouveau comportement",
    ),
    "rcxNewScenario": MessageLookupByLibrary.simpleMessage("Nouveau scénario"),
    "rcxOnThisNetwork": MessageLookupByLibrary.simpleMessage("Sur ce réseau"),
    "rcxOnly": m116,
    "rcxOpFail": MessageLookupByLibrary.simpleMessage("échoue"),
    "rcxOpIn": MessageLookupByLibrary.simpleMessage("est parmi"),
    "rcxOpIs": MessageLookupByLibrary.simpleMessage("est"),
    "rcxOpIsNot": MessageLookupByLibrary.simpleMessage("n’est pas"),
    "rcxOpMatches": MessageLookupByLibrary.simpleMessage("correspond à"),
    "rcxOpOk": MessageLookupByLibrary.simpleMessage("réussit"),
    "rcxOwnProfile": MessageLookupByLibrary.simpleMessage(
      "Tel que défini sur le groupe",
    ),
    "rcxOwnProfileHint": MessageLookupByLibrary.simpleMessage(
      "Le groupe garde le comportement réglé dans ses propres paramètres.",
    ),
    "rcxPatternInvalid": MessageLookupByLibrary.simpleMessage(
      "Le motif n’est pas une expression régulière valide",
    ),
    "rcxPendingTier": m117,
    "rcxPinned": m118,
    "rcxPinnedLabel": MessageLookupByLibrary.simpleMessage("Épinglé"),
    "rcxPoolExclude": MessageLookupByLibrary.simpleMessage(
      "Exclure les serveurs",
    ),
    "rcxPoolInclude": MessageLookupByLibrary.simpleMessage(
      "Serveurs uniquement",
    ),
    "rcxProblemGroupEmpty": MessageLookupByLibrary.simpleMessage(
      "Le groupe n’a aucun serveur",
    ),
    "rcxProblemGroupUnavailable": MessageLookupByLibrary.simpleMessage(
      "Ce groupe n’est pas un sélecteur dans la configuration actuelle",
    ),
    "rcxProblemProfileInvalid": m119,
    "rcxProblemProfileMissing": m120,
    "rcxProblemStoreFailed": m121,
    "rcxProfile": MessageLookupByLibrary.simpleMessage("Comportement"),
    "rcxProfileDescriptionHint": MessageLookupByLibrary.simpleMessage(
      "Ce que fait ce comportement",
    ),
    "rcxProfileName": MessageLookupByLibrary.simpleMessage("Nom"),
    "rcxProgramMember": MessageLookupByLibrary.simpleMessage("Membre"),
    "rcxReasonBest": MessageLookupByLibrary.simpleMessage(
      "C’est le meilleur serveur",
    ),
    "rcxReasonBetterTier": m122,
    "rcxReasonChangeServer": m123,
    "rcxReasonChecking": MessageLookupByLibrary.simpleMessage(
      "Vérification d’un meilleur candidat",
    ),
    "rcxReasonConfirming": MessageLookupByLibrary.simpleMessage(
      "Un serveur plus rapide doit être mesuré à nouveau",
    ),
    "rcxReasonDwell": MessageLookupByLibrary.simpleMessage(
      "Changement récent ; attente avant le prochain",
    ),
    "rcxReasonFailover": m124,
    "rcxReasonFaster": m125,
    "rcxReasonFixed": m126,
    "rcxReasonFixedMissing": m127,
    "rcxReasonFlapLimit": m128,
    "rcxReasonHoldPinned": MessageLookupByLibrary.simpleMessage(
      "Le serveur épinglé est conservé",
    ),
    "rcxReasonIdle": m129,
    "rcxReasonInitial": MessageLookupByLibrary.simpleMessage(
      "Meilleur serveur disponible sélectionné",
    ),
    "rcxReasonManual": MessageLookupByLibrary.simpleMessage("Contrôle manuel"),
    "rcxReasonNetworkChanged": MessageLookupByLibrary.simpleMessage(
      "Le réseau a changé",
    ),
    "rcxReasonNetworkSuspect": MessageLookupByLibrary.simpleMessage(
      "Le réseau semble coupé ; aucun serveur n’est mis en cause",
    ),
    "rcxReasonNoAlternative": MessageLookupByLibrary.simpleMessage(
      "Aucun autre serveur fonctionnel",
    ),
    "rcxReasonOutOfPool": m130,
    "rcxReasonPaused": m131,
    "rcxReasonRouteInvalid": m132,
    "rcxReasonRouteNameTaken": m133,
    "rcxReasonRouteToMissing": m134,
    "rcxReasonSelectFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible de sélectionner le serveur",
    ),
    "rcxReasonSplitOff": MessageLookupByLibrary.simpleMessage(
      "Les sites directs repassent en direct",
    ),
    "rcxReasonSplitOn": MessageLookupByLibrary.simpleMessage(
      "Les sites directs passent désormais par ce groupe",
    ),
    "rcxReasonStranded": MessageLookupByLibrary.simpleMessage(
      "Aucun serveur ne fonctionne ; le serveur actuel est conservé",
    ),
    "rcxReasonSwitchFixed": m135,
    "rcxReasonSwitchPinned": m136,
    "rcxReasonSwitchStranded": m137,
    "rcxReasonWorking": MessageLookupByLibrary.simpleMessage(
      "Fonctionne ; conservé jusqu’à une panne",
    ),
    "rcxRouteAdd": MessageLookupByLibrary.simpleMessage("Ajouter une route"),
    "rcxRouteChoose": MessageLookupByLibrary.simpleMessage("Choisir"),
    "rcxRouteEdit": MessageLookupByLibrary.simpleMessage("Modifier la route"),
    "rcxRouteGroup": MessageLookupByLibrary.simpleMessage("Créé par une route"),
    "rcxRouteGroupHint": m138,
    "rcxRouteName": MessageLookupByLibrary.simpleMessage("Nom"),
    "rcxRouteNameLong": MessageLookupByLibrary.simpleMessage(
      "Le nom est trop long",
    ),
    "rcxRouteNameReserved": MessageLookupByLibrary.simpleMessage(
      "Ce nom est réservé",
    ),
    "rcxRouteNew": MessageLookupByLibrary.simpleMessage("Nouvelle route"),
    "rcxRouteSendAutoHint": MessageLookupByLibrary.simpleMessage(
      "Choisit automatiquement le meilleur serveur fonctionnel.",
    ),
    "rcxRouteSendDirectHint": MessageLookupByLibrary.simpleMessage(
      "Ce trafic contourne le proxy.",
    ),
    "rcxRouteSendFixed": MessageLookupByLibrary.simpleMessage("Un serveur"),
    "rcxRouteSendFixedHint": MessageLookupByLibrary.simpleMessage(
      "Ce trafic passe toujours par le serveur ou le groupe choisi.",
    ),
    "rcxRouteTarget": MessageLookupByLibrary.simpleMessage("Serveur"),
    "rcxRouteWhere": MessageLookupByLibrary.simpleMessage("Destination"),
    "rcxScenario": MessageLookupByLibrary.simpleMessage("Scénario"),
    "rcxScenarioDrives": m139,
    "rcxScenarioGroups": MessageLookupByLibrary.simpleMessage("Groupes"),
    "rcxScenarioKindsHint": MessageLookupByLibrary.simpleMessage(
      "Reconnaissez les réseaux par diagnostic direct, puis changez le mode et les groupes sur chacun.",
    ),
    "rcxScenarioMode": MessageLookupByLibrary.simpleMessage(
      "Mode de connexion",
    ),
    "rcxScenarios": MessageLookupByLibrary.simpleMessage("Scénarios"),
    "rcxScenariosHint": MessageLookupByLibrary.simpleMessage(
      "Touchez un scénario pour le modifier. Les scénarios intégrés ou du fournisseur s’ouvrent en copie.",
    ),
    "rcxSendBest": MessageLookupByLibrary.simpleMessage("Meilleur serveur"),
    "rcxSendDirect": MessageLookupByLibrary.simpleMessage("Direct"),
    "rcxServers": MessageLookupByLibrary.simpleMessage("Serveurs"),
    "rcxServersMatch": m140,
    "rcxServersPattern": MessageLookupByLibrary.simpleMessage("Motif du nom"),
    "rcxSmartGroups": MessageLookupByLibrary.simpleMessage("Groupes scriptés"),
    "rcxSourceBuiltin": MessageLookupByLibrary.simpleMessage("Intégré"),
    "rcxSourceChanged": MessageLookupByLibrary.simpleMessage(
      "L’original a changé",
    ),
    "rcxSourceChanges": MessageLookupByLibrary.simpleMessage("Ce qui a changé"),
    "rcxSourceProvider": MessageLookupByLibrary.simpleMessage("Du fournisseur"),
    "rcxSourceUser": MessageLookupByLibrary.simpleMessage("Les miens"),
    "rcxStranded": MessageLookupByLibrary.simpleMessage(
      "Quand aucun serveur ne fonctionne",
    ),
    "rcxStrandedDirect": MessageLookupByLibrary.simpleMessage("Direct"),
    "rcxStrandedHold": MessageLookupByLibrary.simpleMessage("Garder l’actuel"),
    "rcxStrategyAllServers": MessageLookupByLibrary.simpleMessage(
      "Utiliser tous les serveurs du profil",
    ),
    "rcxStrategyAuto": MessageLookupByLibrary.simpleMessage(
      "Sélection automatique du serveur",
    ),
    "rcxStrategyCoreUnavailable": MessageLookupByLibrary.simpleMessage(
      "Stratégie indisponible. Le groupe peut utiliser son comportement standard.",
    ),
    "rcxStrategyEdit": MessageLookupByLibrary.simpleMessage(
      "Modifier la stratégie",
    ),
    "rcxStrategyHold": MessageLookupByLibrary.simpleMessage(
      "Conserver le serveur qui fonctionne",
    ),
    "rcxStrategyLines": MessageLookupByLibrary.simpleMessage(
      "Saisissez un serveur, un groupe ou un fournisseur existant par ligne dans son champ.",
    ),
    "rcxStrategyLowestLatency": MessageLookupByLibrary.simpleMessage(
      "Privilégier la latence mesurée la plus faible",
    ),
    "rcxStrategyNotApplied": MessageLookupByLibrary.simpleMessage(
      "Impossible d’appliquer la stratégie",
    ),
    "rcxStrategyPreferNames": MessageLookupByLibrary.simpleMessage(
      "Privilégier les noms contenant",
    ),
    "rcxStrategyProfileChanged": MessageLookupByLibrary.simpleMessage(
      "Le profil actif a changé. Rouvrez l’éditeur pour enregistrer.",
    ),
    "rcxStrategyYaml": MessageLookupByLibrary.simpleMessage("Modifier le YAML"),
    "rcxStudioCharacter": MessageLookupByLibrary.simpleMessage("Caractère"),
    "rcxStudioCharacterHint": MessageLookupByLibrary.simpleMessage(
      "Changements : à quelle facilité il passe à un serveur plus rapide ; vérifications : précision contre autonomie.",
    ),
    "rcxStudioPreview": MessageLookupByLibrary.simpleMessage(
      "Ce qu’il choisirait maintenant",
    ),
    "rcxStudioPreviewHint": MessageLookupByLibrary.simpleMessage(
      "Choisissez un groupe pour voir quel serveur ce comportement y choisirait.",
    ),
    "rcxStudioRanking": MessageLookupByLibrary.simpleMessage(
      "Tous les candidats",
    ),
    "rcxStudioServersHint": MessageLookupByLibrary.simpleMessage(
      "Les serveurs hors de ces conditions ne sont jamais choisis.",
    ),
    "rcxSwitching": MessageLookupByLibrary.simpleMessage("Changements"),
    "rcxTagName": MessageLookupByLibrary.simpleMessage("Nom de l’étiquette"),
    "rcxTagNameInvalid": MessageLookupByLibrary.simpleMessage(
      "Lettres latines, chiffres, - et _ uniquement, 24 au maximum",
    ),
    "rcxTags": MessageLookupByLibrary.simpleMessage("Étiquettes"),
    "rcxTagsHint": MessageLookupByLibrary.simpleMessage(
      "Une étiquette nomme une fois un ensemble de serveurs, pour l’utiliser dans les préférences avec tag(name).",
    ),
    "rcxThirdParty": MessageLookupByLibrary.simpleMessage("tiers"),
    "rcxTierLabel": MessageLookupByLibrary.simpleMessage("Libellé"),
    "rcxTitle": MessageLookupByLibrary.simpleMessage("Routage automatique"),
    "rcxTurnOff": MessageLookupByLibrary.simpleMessage(
      "Retirer la sélection scriptée",
    ),
    "rcxUntilCheck": m141,
    "rcxUntilConfirm": m142,
    "rcxUntilDwell": m143,
    "rcxUseCheck": m144,
    "rcxUseDiagnostic": m145,
    "rcxUseEcho": MessageLookupByLibrary.simpleMessage(
      "vérification du pays de sortie",
    ),
    "rcxWarnings": MessageLookupByLibrary.simpleMessage("Avertissements"),
    "rcxWhy": MessageLookupByLibrary.simpleMessage("Pourquoi ce serveur"),
    "rcxWouldDo": MessageLookupByLibrary.simpleMessage(
      "Comportement par défaut",
    ),
    "rcxWouldServers": m146,
    "rcxYaml": MessageLookupByLibrary.simpleMessage("YAML"),
    "recentBackup": MessageLookupByLibrary.simpleMessage("Dernière sauvegarde"),
    "recentRequests": MessageLookupByLibrary.simpleMessage("Requêtes récentes"),
    "recommendedIcons": MessageLookupByLibrary.simpleMessage("Suggestions"),
    "recordOnlyMetadata": MessageLookupByLibrary.simpleMessage(
      "Cet historique ne contient que des métadonnées ; restaurez depuis le fichier d\'origine.",
    ),
    "recordType": MessageLookupByLibrary.simpleMessage("Type d’enregistrement"),
    "redirPort": MessageLookupByLibrary.simpleMessage("Port Redir"),
    "redo": MessageLookupByLibrary.simpleMessage("Rétablir"),
    "refresh": MessageLookupByLibrary.simpleMessage("Rafraîchir"),
    "regex": MessageLookupByLibrary.simpleMessage("Regex"),
    "releaseMemory": MessageLookupByLibrary.simpleMessage("Libérer la mémoire"),
    "releaseMemoryFailed": MessageLookupByLibrary.simpleMessage(
      "Échec de la libération de la mémoire",
    ),
    "remote": MessageLookupByLibrary.simpleMessage("Distant"),
    "remoteDestination": MessageLookupByLibrary.simpleMessage(
      "Destination distante",
    ),
    "remoteDnsResolve": MessageLookupByLibrary.simpleMessage(
      "Résolution DNS distante",
    ),
    "remove": MessageLookupByLibrary.simpleMessage("Retirer"),
    "rename": MessageLookupByLibrary.simpleMessage("Renommer"),
    "replace": MessageLookupByLibrary.simpleMessage("Remplacer"),
    "replaceAll": MessageLookupByLibrary.simpleMessage("Tout remplacer"),
    "request": MessageLookupByLibrary.simpleMessage("Requête"),
    "requestHeaders": MessageLookupByLibrary.simpleMessage(
      "En-têtes de requête",
    ),
    "requests": MessageLookupByLibrary.simpleMessage("Requêtes"),
    "requestsAndUpdates": MessageLookupByLibrary.simpleMessage(
      "Requêtes et mises à jour",
    ),
    "required": MessageLookupByLibrary.simpleMessage("Obligatoire"),
    "reset": MessageLookupByLibrary.simpleMessage("Réinitialiser"),
    "resetPageChangesTip": MessageLookupByLibrary.simpleMessage(
      "Cette page contient des modifications. Voulez-vous vraiment réinitialiser ?",
    ),
    "resetTip": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment réinitialiser ?",
    ),
    "resourceUpdateInterval": MessageLookupByLibrary.simpleMessage(
      "Intervalle de mise à jour automatique",
    ),
    "resourceUpdateIntervalTip": MessageLookupByLibrary.simpleMessage(
      "L’intervalle de mise à jour automatique doit être supérieur à 0",
    ),
    "resources": MessageLookupByLibrary.simpleMessage("Ressources"),
    "respectRules": MessageLookupByLibrary.simpleMessage(
      "Respecter les règles",
    ),
    "respectRulesDesc": MessageLookupByLibrary.simpleMessage(
      "Respecter les règles fait passer les connexions DNS selon les règles et nécessite un Proxy Server Nameserver.",
    ),
    "responseCode": MessageLookupByLibrary.simpleMessage("Code de réponse"),
    "restart": MessageLookupByLibrary.simpleMessage("Redémarrer"),
    "restartCoreTip": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment redémarrer le cœur ?",
    ),
    "restartPending": MessageLookupByLibrary.simpleMessage(
      "Changes require applying and restarting VPN",
    ),
    "restartPendingCount": m147,
    "restartTag": MessageLookupByLibrary.simpleMessage("Restart VPN"),
    "restore": MessageLookupByLibrary.simpleMessage("Restaurer"),
    "restoreAllData": MessageLookupByLibrary.simpleMessage(
      "Restaurer toutes les données",
    ),
    "restoreBackup": MessageLookupByLibrary.simpleMessage(
      "Restaurer la sauvegarde",
    ),
    "restoreBackupDesc": MessageLookupByLibrary.simpleMessage(
      "Importer toutes les données depuis un fichier local",
    ),
    "restoreConfirmDesc": MessageLookupByLibrary.simpleMessage(
      "La restauration écrase les données actuelles et ne peut pas être annulée. Assurez-vous d\'avoir une sauvegarde.",
    ),
    "restoreConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Confirmer la restauration",
    ),
    "restoreDefault": MessageLookupByLibrary.simpleMessage("Restore default"),
    "restoreFullDesc": MessageLookupByLibrary.simpleMessage(
      "Importer les donnees completes depuis un fichier local",
    ),
    "restoreOnlyConfig": MessageLookupByLibrary.simpleMessage(
      "Restaurer uniquement les profils",
    ),
    "restoreSettings": MessageLookupByLibrary.simpleMessage(
      "Paramètres de restauration",
    ),
    "restoreStrategy": MessageLookupByLibrary.simpleMessage(
      "Stratégie de restauration",
    ),
    "restoreStrategyCompatible": MessageLookupByLibrary.simpleMessage(
      "Compatible",
    ),
    "restoreStrategyOverride": MessageLookupByLibrary.simpleMessage("Écraser"),
    "restoreSuccess": MessageLookupByLibrary.simpleMessage(
      "Restauration réussie",
    ),
    "result": MessageLookupByLibrary.simpleMessage("Résultat"),
    "retry": MessageLookupByLibrary.simpleMessage("Réessayer"),
    "routeAddress": MessageLookupByLibrary.simpleMessage("Adresses de route"),
    "routeBoard": MessageLookupByLibrary.simpleMessage("Route"),
    "routeBoardDesc": MessageLookupByLibrary.simpleMessage(
      "Le chemin du trafic depuis cet appareil",
    ),
    "routeCarrier": MessageLookupByLibrary.simpleMessage("Opérateur"),
    "routeExcludeAddress": MessageLookupByLibrary.simpleMessage(
      "Adresses de route exclues",
    ),
    "routeFrom": MessageLookupByLibrary.simpleMessage("Appareil"),
    "routeMapFlat": MessageLookupByLibrary.simpleMessage("Carte plane"),
    "routeMapGlobe": MessageLookupByLibrary.simpleMessage("Globe 3D"),
    "routeTo": MessageLookupByLibrary.simpleMessage("Destination"),
    "routeVia": MessageLookupByLibrary.simpleMessage("Nœud"),
    "routingMark": MessageLookupByLibrary.simpleMessage("Marque de routage"),
    "ru": MessageLookupByLibrary.simpleMessage("Russe"),
    "rule": MessageLookupByLibrary.simpleMessage("Règle"),
    "ruleActionAndDesc": MessageLookupByLibrary.simpleMessage(
      "Règle logique ET",
    ),
    "ruleActionDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au domaine complet",
    ),
    "ruleActionDomainKeywordDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à un mot-clé de domaine",
    ),
    "ruleActionDomainRegexDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à une regex de domaine",
    ),
    "ruleActionDomainSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à un suffixe de domaine",
    ),
    "ruleActionDomainWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "Correspondance par caractères génériques ; seuls * et ? sont pris en charge",
    ),
    "ruleActionDscpDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à la marque DSCP (entrant UDP tproxy uniquement)",
    ),
    "ruleActionDstPortDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à la plage de ports de destination",
    ),
    "ruleActionGeoipDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au code pays de l’IP",
    ),
    "ruleActionGeositeDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond aux domaines de Geosite",
    ),
    "ruleActionInNameDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au nom entrant",
    ),
    "ruleActionInPortDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au port entrant",
    ),
    "ruleActionInTypeDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au type entrant",
    ),
    "ruleActionInUserDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au nom d’utilisateur entrant ; séparez plusieurs noms par /",
    ),
    "ruleActionIpAsnDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à l’ASN de l’IP",
    ),
    "ruleActionIpCidr6Desc": MessageLookupByLibrary.simpleMessage(
      "Correspond à une plage d’adresses IP ; IP-CIDR6 n’est qu’un alias",
    ),
    "ruleActionIpCidrDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à une plage d’adresses IP",
    ),
    "ruleActionIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à une plage de suffixes d’IP",
    ),
    "ruleActionMatchDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à toutes les requêtes, sans condition",
    ),
    "ruleActionNetworkDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à TCP ou UDP",
    ),
    "ruleActionNotDesc": MessageLookupByLibrary.simpleMessage(
      "Règle logique NON",
    ),
    "ruleActionOrDesc": MessageLookupByLibrary.simpleMessage(
      "Règle logique OU",
    ),
    "ruleActionProcessNameDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au nom du processus ; correspond au nom du paquet sur Android",
    ),
    "ruleActionProcessNameRegexDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond par regex au nom du processus ; correspond au nom du paquet sur Android",
    ),
    "ruleActionProcessNameWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond par caractères génériques au nom du processus ; seuls * et ? sont pris en charge",
    ),
    "ruleActionProcessPathDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au chemin complet du processus",
    ),
    "ruleActionProcessPathRegexDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond par regex au chemin du processus",
    ),
    "ruleActionProcessPathWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond par caractères génériques au chemin du processus ; seuls * et ? sont pris en charge",
    ),
    "ruleActionRematchNameDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au nom de rematch ; séparez plusieurs noms par /",
    ),
    "ruleActionRuleSetDesc": MessageLookupByLibrary.simpleMessage(
      "Référence un jeu de règles ; nécessite rule-providers",
    ),
    "ruleActionSrcGeoipDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au code pays de l’IP source",
    ),
    "ruleActionSrcIpAsnDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à l’ASN de l’IP source",
    ),
    "ruleActionSrcIpCidrDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à une plage d’adresses IP source",
    ),
    "ruleActionSrcIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à une plage de suffixes d’IP source",
    ),
    "ruleActionSrcPortDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à la plage de ports source",
    ),
    "ruleActionSubRuleDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond vers une sous-règle ; attention aux parenthèses",
    ),
    "ruleActionUidDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à l’ID d’utilisateur Linux",
    ),
    "ruleEmpty": MessageLookupByLibrary.simpleMessage("La règle est vide"),
    "ruleHitCount": m148,
    "ruleHitDetail": m149,
    "ruleHitShare": m150,
    "ruleHits": MessageLookupByLibrary.simpleMessage(
      "Correspondances de règles",
    ),
    "ruleListInvalid": MessageLookupByLibrary.simpleMessage(
      "Les règles doivent former une liste YAML avec une règle par élément, par exemple - DOMAIN,example.com,DIRECT",
    ),
    "rulePresetAdBlock": MessageLookupByLibrary.simpleMessage("Block Ads"),
    "rulePresetBittorrentDirect": MessageLookupByLibrary.simpleMessage(
      "BitTorrent en direct",
    ),
    "rulePresetBlockDot": MessageLookupByLibrary.simpleMessage(
      "Bloquer DNS over TLS",
    ),
    "rulePresetBlockLoopback": MessageLookupByLibrary.simpleMessage(
      "Bloquer le bouclage du proxy",
    ),
    "rulePresetBlockQuic": MessageLookupByLibrary.simpleMessage("Bloquer QUIC"),
    "rulePresetBlockStun": MessageLookupByLibrary.simpleMessage("Bloquer STUN"),
    "rulePresetLanDirect": MessageLookupByLibrary.simpleMessage(
      "LAN en direct",
    ),
    "rulePresetSystemServicesDirect": MessageLookupByLibrary.simpleMessage(
      "Apple et Microsoft en direct",
    ),
    "ruleProviders": MessageLookupByLibrary.simpleMessage(
      "Fournisseurs de règles",
    ),
    "ruleSet": MessageLookupByLibrary.simpleMessage("Jeu de règles"),
    "ruleSetEmptyTip": MessageLookupByLibrary.simpleMessage(
      "Le jeu de règles ne contient aucune entrée exploitable",
    ),
    "ruleSetInvalidTip": MessageLookupByLibrary.simpleMessage(
      "Ce fichier mrs est illisible",
    ),
    "ruleSetMixedTip": MessageLookupByLibrary.simpleMessage(
      "Le jeu de règles mélange des domaines et des plages d’IP : son type est indéterminable",
    ),
    "ruleTarget": MessageLookupByLibrary.simpleMessage("Cible de la règle"),
    "ruleTextInvalid": MessageLookupByLibrary.simpleMessage(
      "La règle doit commencer par un type pris en charge, par exemple DOMAIN,example.com,DIRECT",
    ),
    "rules": MessageLookupByLibrary.simpleMessage("Règles"),
    "rulesCount": m151,
    "runTime": MessageLookupByLibrary.simpleMessage("Durée d’exécution"),
    "running": MessageLookupByLibrary.simpleMessage("En cours d’exécution"),
    "runtimeConfig": MessageLookupByLibrary.simpleMessage(
      "Configuration d’exécution",
    ),
    "safeMode": MessageLookupByLibrary.simpleMessage("Mode sans échec"),
    "safeModeAppTitle": m152,
    "saturation": MessageLookupByLibrary.simpleMessage("Saturation"),
    "save": MessageLookupByLibrary.simpleMessage("Enregistrer"),
    "saveChanges": MessageLookupByLibrary.simpleMessage(
      "Enregistrer les modifications ?",
    ),
    "script": MessageLookupByLibrary.simpleMessage("Script"),
    "scriptModeDesc": MessageLookupByLibrary.simpleMessage(
      "Mode script : réécrit tout le profil avec un script d’extension",
    ),
    "scrollToSelected": MessageLookupByLibrary.simpleMessage(
      "Défiler jusqu’à la sélection",
    ),
    "search": MessageLookupByLibrary.simpleMessage("Rechercher"),
    "searchHint": MessageLookupByLibrary.simpleMessage(
      "Rechercher pages, nœuds, outils et réglages",
    ),
    "seconds": MessageLookupByLibrary.simpleMessage("secondes"),
    "secondsCount": m153,
    "secretKey": MessageLookupByLibrary.simpleMessage("Clé"),
    "sectionsInEffect": m154,
    "select": MessageLookupByLibrary.simpleMessage("Sélectionner"),
    "selectAll": MessageLookupByLibrary.simpleMessage("Tout sélectionner"),
    "selectRuleSet": MessageLookupByLibrary.simpleMessage(
      "Veuillez sélectionner un jeu de règles",
    ),
    "selectSplitStrategy": MessageLookupByLibrary.simpleMessage(
      "Veuillez sélectionner une stratégie de répartition",
    ),
    "send": MessageLookupByLibrary.simpleMessage("Envoyer"),
    "sendFromPhone": MessageLookupByLibrary.simpleMessage(
      "Envoyer depuis le téléphone",
    ),
    "sendFromPhoneConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Importer le lien envoyé depuis le téléphone ?",
    ),
    "sendFromPhoneDesc": MessageLookupByLibrary.simpleMessage(
      "Scannez avec votre téléphone pour envoyer un lien à cet appareil",
    ),
    "sendFromPhoneNoNetwork": MessageLookupByLibrary.simpleMessage(
      "Cet appareil n\'est connecté à aucun réseau local",
    ),
    "sendFromPhonePageHint": MessageLookupByLibrary.simpleMessage(
      "Lien d\'abonnement ou lien de partage de proxy",
    ),
    "sendFromPhonePageSent": MessageLookupByLibrary.simpleMessage(
      "Envoyé. Confirmez l\'importation sur l\'autre appareil.",
    ),
    "sendFromPhonePageTitle": MessageLookupByLibrary.simpleMessage(
      "Envoyer un lien à Skyward",
    ),
    "sendFromPhonePermissionDenied": MessageLookupByLibrary.simpleMessage(
      "Pour recevoir un lien depuis le téléphone, Skyward a besoin de l\'autorisation Appareils à proximité, qui lui donne accès au réseau local. Activez-la dans les paramètres de l\'application.",
    ),
    "sendFromPhoneTip": MessageLookupByLibrary.simpleMessage(
      "Scannez le code avec l\'appareil photo du téléphone, puis collez le lien dans la page qui s\'ouvre. Les deux appareils doivent être sur le même réseau.",
    ),
    "server": MessageLookupByLibrary.simpleMessage("Serveur"),
    "serverAddress": MessageLookupByLibrary.simpleMessage("Adresse du serveur"),
    "serviceAbnormalCount": m155,
    "serviceAllAvailable": MessageLookupByLibrary.simpleMessage(
      "Tout est disponible",
    ),
    "serviceAvailable": MessageLookupByLibrary.simpleMessage("Disponible"),
    "serviceBlocked": MessageLookupByLibrary.simpleMessage("Bloqué"),
    "serviceCheck": MessageLookupByLibrary.simpleMessage("Vérifier"),
    "serviceCheckAll": MessageLookupByLibrary.simpleMessage("Tout vérifier"),
    "serviceCheckedAt": m156,
    "serviceComingSoon": MessageLookupByLibrary.simpleMessage(
      "Bientôt disponible",
    ),
    "serviceDisallowedIsp": MessageLookupByLibrary.simpleMessage(
      "FAI non autorisé",
    ),
    "serviceFailed": MessageLookupByLibrary.simpleMessage(
      "Échec de la vérification",
    ),
    "serviceManage": MessageLookupByLibrary.simpleMessage("Gérer les services"),
    "serviceOriginalsOnly": MessageLookupByLibrary.simpleMessage(
      "Contenus originaux uniquement",
    ),
    "servicePending": MessageLookupByLibrary.simpleMessage("Non vérifié"),
    "serviceRestricted": MessageLookupByLibrary.simpleMessage(
      "Accès restreint",
    ),
    "serviceShownOnDashboard": MessageLookupByLibrary.simpleMessage(
      "Affiché sur le tableau de bord",
    ),
    "serviceStatus": MessageLookupByLibrary.simpleMessage("État des services"),
    "serviceUnavailable": MessageLookupByLibrary.simpleMessage("Indisponible"),
    "serviceUnsupportedRegion": MessageLookupByLibrary.simpleMessage(
      "Région non prise en charge",
    ),
    "settingEntries": MessageLookupByLibrary.simpleMessage("réglages"),
    "settings": MessageLookupByLibrary.simpleMessage("Paramètres"),
    "settingsCount": m157,
    "shareLinkUnreadable": m158,
    "shareLinksInvalid": MessageLookupByLibrary.simpleMessage(
      "Aucun proxy n’a pu être lu dans les liens",
    ),
    "shareQrcodeTip": MessageLookupByLibrary.simpleMessage(
      "Scannez avec Skyward sur un autre appareil pour importer ce profil.",
    ),
    "show": MessageLookupByLibrary.simpleMessage("Afficher"),
    "showLess": MessageLookupByLibrary.simpleMessage("Réduire"),
    "showMore": MessageLookupByLibrary.simpleMessage("Développer"),
    "showNotificationStopAction": MessageLookupByLibrary.simpleMessage(
      "Bouton Arrêter dans la notification",
    ),
    "showPassword": MessageLookupByLibrary.simpleMessage(
      "Afficher le mot de passe",
    ),
    "sidebar": MessageLookupByLibrary.simpleMessage("Barre latérale"),
    "sidebarBlurDesc": MessageLookupByLibrary.simpleMessage(
      "Le flou d’arrière-plan laisse voir le bureau derrière la fenêtre à travers la barre latérale.",
    ),
    "silentLaunch": MessageLookupByLibrary.simpleMessage(
      "Lancement silencieux",
    ),
    "silentLaunchDesc": MessageLookupByLibrary.simpleMessage(
      "Le lancement silencieux démarre l’app sans afficher la fenêtre.",
    ),
    "singleAdd": MessageLookupByLibrary.simpleMessage("Ajout unique"),
    "singleImport": MessageLookupByLibrary.simpleMessage("Importation unique"),
    "singleShareLinkOnly": MessageLookupByLibrary.simpleMessage(
      "Saisissez un seul lien ici ; pour en modifier plusieurs, utilisez la modification rapide de la liste",
    ),
    "singleValueTip": m159,
    "size": MessageLookupByLibrary.simpleMessage("Taille"),
    "skipCertVerify": MessageLookupByLibrary.simpleMessage(
      "Ignorer la vérification du certificat",
    ),
    "skipDomain": MessageLookupByLibrary.simpleMessage("Domaines ignorés"),
    "skipDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Un domaine détecté figurant dans la liste des domaines ignorés n’est pas utilisé.",
    ),
    "skipDstAddress": MessageLookupByLibrary.simpleMessage(
      "Adresses de destination ignorées",
    ),
    "skipSrcAddress": MessageLookupByLibrary.simpleMessage(
      "Adresses sources ignorées",
    ),
    "slide": MessageLookupByLibrary.simpleMessage("Glissement"),
    "sliders": MessageLookupByLibrary.simpleMessage("Curseurs"),
    "sniffProtocols": MessageLookupByLibrary.simpleMessage("Protocoles"),
    "sniffer": MessageLookupByLibrary.simpleMessage("Sniffer"),
    "snifferStatusDesc": MessageLookupByLibrary.simpleMessage(
      "Le sniffer lit le domaine dans le trafic TLS, HTTP et QUIC afin que les règles puissent le reconnaître.",
    ),
    "socksPort": MessageLookupByLibrary.simpleMessage("Port SOCKS"),
    "softStyle": MessageLookupByLibrary.simpleMessage("Doux"),
    "sort": MessageLookupByLibrary.simpleMessage("Trier"),
    "source": MessageLookupByLibrary.simpleMessage("Source"),
    "sourceIp": MessageLookupByLibrary.simpleMessage("IP source"),
    "specialProxy": MessageLookupByLibrary.simpleMessage("Proxy spécial"),
    "specialRules": MessageLookupByLibrary.simpleMessage("Règles spéciales"),
    "spectrum": MessageLookupByLibrary.simpleMessage("Spectre"),
    "speedStatistics": MessageLookupByLibrary.simpleMessage(
      "Statistiques de débit",
    ),
    "speedTest": MessageLookupByLibrary.simpleMessage("Test de connexion"),
    "speedTestDownloading": MessageLookupByLibrary.simpleMessage(
      "Test de téléchargement",
    ),
    "speedTestFailed": MessageLookupByLibrary.simpleMessage("Échec du test"),
    "speedTestMbps": MessageLookupByLibrary.simpleMessage("Mb/s"),
    "speedTestMs": MessageLookupByLibrary.simpleMessage("ms"),
    "speedTestPinging": MessageLookupByLibrary.simpleMessage(
      "Mesure de la latence",
    ),
    "speedTestProvider": MessageLookupByLibrary.simpleMessage("Fournisseur"),
    "speedTestReady": MessageLookupByLibrary.simpleMessage("Prêt"),
    "speedTestResult": MessageLookupByLibrary.simpleMessage("Résultat"),
    "speedTestRoute": MessageLookupByLibrary.simpleMessage("Route de test"),
    "speedTestStart": MessageLookupByLibrary.simpleMessage("Démarrer le test"),
    "speedTestStop": MessageLookupByLibrary.simpleMessage("Arrêter"),
    "speedTestSystemRoute": MessageLookupByLibrary.simpleMessage(
      "Route système",
    ),
    "speedTestTesting": MessageLookupByLibrary.simpleMessage("Test en cours"),
    "speedTestUploading": MessageLookupByLibrary.simpleMessage("Test d\'envoi"),
    "splitStrategy": MessageLookupByLibrary.simpleMessage(
      "Stratégie de répartition",
    ),
    "splitStrategyNotEmpty": MessageLookupByLibrary.simpleMessage(
      "La stratégie de répartition ne peut pas être vide",
    ),
    "ssidsEmpty": MessageLookupByLibrary.simpleMessage("Les SSID sont vides"),
    "stackGvisorDesc": MessageLookupByLibrary.simpleMessage(
      "Pile userspace gVisor : la plus complète et compatible, avec une empreinte mémoire plus élevée. Redémarrez le VPN après le changement.",
    ),
    "stackMipsDesc": MessageLookupByLibrary.simpleMessage(
      "Par défaut. Pile userspace légère intégrée à sing-tun ; seule cette pile prend en charge le contrôle de congestion TCP. Redémarrez le VPN après le changement.",
    ),
    "stackMixedDesc": MessageLookupByLibrary.simpleMessage(
      "Hybride : TCP via la pile noyau du système, UDP via gVisor. Redémarrez le VPN après le changement.",
    ),
    "stackMode": MessageLookupByLibrary.simpleMessage("Mode de pile"),
    "stackModeShortDesc": MessageLookupByLibrary.simpleMessage(
      "Network stack; usually keep default",
    ),
    "stackSystemDesc": MessageLookupByLibrary.simpleMessage(
      "TCP est traité par la pile noyau du système, UDP est transféré par le noyau. Redémarrez le VPN après le changement.",
    ),
    "stackTrace": MessageLookupByLibrary.simpleMessage("Trace de pile"),
    "standard": MessageLookupByLibrary.simpleMessage("Standard"),
    "standardModeDesc": MessageLookupByLibrary.simpleMessage(
      "Mode standard : ajoute des règles par-dessus le profil",
    ),
    "start": MessageLookupByLibrary.simpleMessage("Démarrer"),
    "startBackup": MessageLookupByLibrary.simpleMessage(
      "Démarrer la sauvegarde",
    ),
    "startFromScratch": MessageLookupByLibrary.simpleMessage("Partir de zéro"),
    "startVpn": MessageLookupByLibrary.simpleMessage("Démarrage du VPN…"),
    "startupAndBackground": MessageLookupByLibrary.simpleMessage(
      "Démarrage et arrière-plan",
    ),
    "status": MessageLookupByLibrary.simpleMessage("État"),
    "statusDesc": MessageLookupByLibrary.simpleMessage(
      "Si DNS est désactivé, le DNS du système est utilisé.",
    ),
    "stop": MessageLookupByLibrary.simpleMessage("Arrêter"),
    "stopVpn": MessageLookupByLibrary.simpleMessage("Arrêt du VPN…"),
    "storage": MessageLookupByLibrary.simpleMessage("Stockage"),
    "storageLocation": MessageLookupByLibrary.simpleMessage(
      "Emplacement de stockage",
    ),
    "strategy": MessageLookupByLibrary.simpleMessage("Stratégie"),
    "strictRoute": MessageLookupByLibrary.simpleMessage("Route stricte"),
    "strictRouteDesc": MessageLookupByLibrary.simpleMessage(
      "La route stricte empêche le trafic tel que le DNS de contourner TUN et, avec IPv6 désactivé, bloque les connexions IPv6 de cet appareil.",
    ),
    "style": MessageLookupByLibrary.simpleMessage("Style"),
    "submit": MessageLookupByLibrary.simpleMessage("Valider"),
    "subscriptionInfo": MessageLookupByLibrary.simpleMessage(
      "Infos d’abonnement",
    ),
    "sudoPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Saisissez votre mot de passe pour sudo",
    ),
    "suspended": MessageLookupByLibrary.simpleMessage("Suspendu…"),
    "switchProfile": MessageLookupByLibrary.simpleMessage("Changer de profil"),
    "sync": MessageLookupByLibrary.simpleMessage("Synchroniser"),
    "system": MessageLookupByLibrary.simpleMessage("Système"),
    "systemApp": MessageLookupByLibrary.simpleMessage("Apps système"),
    "systemProxy": MessageLookupByLibrary.simpleMessage("Proxy système"),
    "systemProxyDesc": MessageLookupByLibrary.simpleMessage(
      "Définir le proxy HTTP du système",
    ),
    "tab": MessageLookupByLibrary.simpleMessage("Onglet"),
    "tabAnimation": MessageLookupByLibrary.simpleMessage(
      "Animation des onglets",
    ),
    "takeoverScope": MessageLookupByLibrary.simpleMessage("Portée du trafic"),
    "takeoverScopeAlways": MessageLookupByLibrary.simpleMessage(
      "Toujours actif",
    ),
    "takeoverScopeDesc": MessageLookupByLibrary.simpleMessage(
      "Une fois le VPN établi, Android achemine 0.0.0.0/0 par le tunnel ; aucun interrupteur séparé n\'est nécessaire.",
    ),
    "tapIconToRetry": MessageLookupByLibrary.simpleMessage(
      "Appuyez sur l’icône pour réessayer",
    ),
    "tapToAuthorize": MessageLookupByLibrary.simpleMessage(
      "Appuyez pour autoriser",
    ),
    "target": MessageLookupByLibrary.simpleMessage("Cible"),
    "tcpConcurrent": MessageLookupByLibrary.simpleMessage("TCP simultané"),
    "temporary": MessageLookupByLibrary.simpleMessage("Fichiers temporaires"),
    "testConnection": MessageLookupByLibrary.simpleMessage(
      "Tester la connexion",
    ),
    "testInterval": MessageLookupByLibrary.simpleMessage("Intervalle de test"),
    "testUrl": MessageLookupByLibrary.simpleMessage("URL de test"),
    "testWhenUsed": MessageLookupByLibrary.simpleMessage(
      "Tester à l’utilisation",
    ),
    "textScale": MessageLookupByLibrary.simpleMessage("Taille du texte"),
    "textScalePreview": MessageLookupByLibrary.simpleMessage(
      "Le texte de l’app ressemblera à ceci",
    ),
    "textSection": MessageLookupByLibrary.simpleMessage("Texte"),
    "theme": MessageLookupByLibrary.simpleMessage("Thème"),
    "themeColor": MessageLookupByLibrary.simpleMessage("Couleur du thème"),
    "themeMode": MessageLookupByLibrary.simpleMessage("Mode du thème"),
    "thisMonth": MessageLookupByLibrary.simpleMessage("Ce mois-ci"),
    "tight": MessageLookupByLibrary.simpleMessage("Serrée"),
    "time": MessageLookupByLibrary.simpleMessage("Heure"),
    "timeout": MessageLookupByLibrary.simpleMessage("Expiré"),
    "tintedStyle": MessageLookupByLibrary.simpleMessage("Teinté"),
    "tip": MessageLookupByLibrary.simpleMessage("Astuce"),
    "today": MessageLookupByLibrary.simpleMessage("Aujourd’hui"),
    "toggle": MessageLookupByLibrary.simpleMessage("Basculer"),
    "tolerance": MessageLookupByLibrary.simpleMessage("Tolérance"),
    "toolEntries": MessageLookupByLibrary.simpleMessage("Outils"),
    "tools": MessageLookupByLibrary.simpleMessage("Plus"),
    "torch": MessageLookupByLibrary.simpleMessage("Lampe torche"),
    "total": MessageLookupByLibrary.simpleMessage("Total"),
    "totalDownload": MessageLookupByLibrary.simpleMessage("Reçu"),
    "totalTraffic": MessageLookupByLibrary.simpleMessage("Trafic total"),
    "totalUpload": MessageLookupByLibrary.simpleMessage("Envoyé"),
    "totalUptime": MessageLookupByLibrary.simpleMessage(
      "Durée de fonctionnement",
    ),
    "tproxyPort": MessageLookupByLibrary.simpleMessage("Port TProxy"),
    "traffic": MessageLookupByLibrary.simpleMessage("Trafic"),
    "trafficOverview": MessageLookupByLibrary.simpleMessage("Aperçu du trafic"),
    "trafficPeak": m160,
    "trafficPeakDateLine": m161,
    "trafficPeakLine": m162,
    "trafficProcessing": MessageLookupByLibrary.simpleMessage(
      "Traffic processing",
    ),
    "trafficRanking": MessageLookupByLibrary.simpleMessage(
      "Classement du trafic",
    ),
    "trafficTotal": m163,
    "trafficTrend": MessageLookupByLibrary.simpleMessage("Tendance du trafic"),
    "trafficUsage": MessageLookupByLibrary.simpleMessage("Trafic utilisé"),
    "transport": MessageLookupByLibrary.simpleMessage("Transport"),
    "transportHeaders": m164,
    "tun": MessageLookupByLibrary.simpleMessage("TUN"),
    "tunAuthorizationFailed": MessageLookupByLibrary.simpleMessage(
      "TUN n’a pas pu être autorisé et a donc été désactivé.",
    ),
    "tunDesc": MessageLookupByLibrary.simpleMessage(
      "TUN ne fonctionne qu’en mode administrateur.",
    ),
    "tunGso": MessageLookupByLibrary.simpleMessage("TUN GSO"),
    "tunGsoDesc": MessageLookupByLibrary.simpleMessage(
      "Améliore la vitesse réseau. Nécessite un redémarrage du VPN.",
    ),
    "tunOverrideDesc": MessageLookupByLibrary.simpleMessage(
      "Les entrées ajoutées ici remplacent les réglages TUN de tous les profils ; tout ce qui n’est pas ajouté garde le réglage du profil. Les entrées qu’un profil personnalisé ajoute lui-même priment.",
    ),
    "tunRouteDesc": MessageLookupByLibrary.simpleMessage(
      "Une adresse de route vide prend en charge tout le trafic ; les sous-réseaux exclus restent hors de l\'interface virtuelle.",
    ),
    "turnOff": MessageLookupByLibrary.simpleMessage("Désactiver"),
    "turnOn": MessageLookupByLibrary.simpleMessage("Activer"),
    "type": MessageLookupByLibrary.simpleMessage("Type"),
    "udpRelayMode": MessageLookupByLibrary.simpleMessage("Mode de relais UDP"),
    "udpTimeout": MessageLookupByLibrary.simpleMessage("Délai UDP"),
    "udpTimeoutDesc": MessageLookupByLibrary.simpleMessage(
      "Le délai UDP est en secondes et ne fonctionne qu’avec les piles gvisor, system et mixed.",
    ),
    "ultra": MessageLookupByLibrary.simpleMessage("Ultra"),
    "unbind": MessageLookupByLibrary.simpleMessage("Délier"),
    "undo": MessageLookupByLibrary.simpleMessage("Annuler"),
    "unifiedDelay": MessageLookupByLibrary.simpleMessage("Délai unifié"),
    "unknown": MessageLookupByLibrary.simpleMessage("Inconnu"),
    "unknownNetworkError": MessageLookupByLibrary.simpleMessage(
      "Erreur réseau inconnue",
    ),
    "unmaximize": MessageLookupByLibrary.simpleMessage("Restaurer"),
    "unnamed": MessageLookupByLibrary.simpleMessage("Sans nom"),
    "unpinWindow": MessageLookupByLibrary.simpleMessage(
      "Désépingler la fenêtre",
    ),
    "update": MessageLookupByLibrary.simpleMessage("Mettre à jour"),
    "upload": MessageLookupByLibrary.simpleMessage("Envoi"),
    "uploadBackup": MessageLookupByLibrary.simpleMessage(
      "Téléverser la sauvegarde",
    ),
    "uploadBandwidth": MessageLookupByLibrary.simpleMessage(
      "Bande passante d’envoi",
    ),
    "url": MessageLookupByLibrary.simpleMessage("URL"),
    "urlTip": m165,
    "usageDetails": MessageLookupByLibrary.simpleMessage(
      "Détails d’utilisation",
    ),
    "usageStats": MessageLookupByLibrary.simpleMessage(
      "Statistiques d’utilisation",
    ),
    "useHosts": MessageLookupByLibrary.simpleMessage("Utiliser hosts"),
    "useSystemHosts": MessageLookupByLibrary.simpleMessage(
      "Utiliser les hosts du système",
    ),
    "usedShort": MessageLookupByLibrary.simpleMessage("utilisé"),
    "usedTraffic": MessageLookupByLibrary.simpleMessage("Trafic utilisé"),
    "userAgent": MessageLookupByLibrary.simpleMessage("User-Agent"),
    "username": MessageLookupByLibrary.simpleMessage("Nom d’utilisateur"),
    "value": MessageLookupByLibrary.simpleMessage("Valeur"),
    "version": MessageLookupByLibrary.simpleMessage("Version"),
    "versionUpdate": MessageLookupByLibrary.simpleMessage(
      "Mise à jour de version",
    ),
    "versionUpdateChecking": MessageLookupByLibrary.simpleMessage(
      "Vérification…",
    ),
    "versionUpdateDownloading": MessageLookupByLibrary.simpleMessage(
      "Téléchargement…",
    ),
    "versionUpdateFailed": MessageLookupByLibrary.simpleMessage(
      "Échec de la vérification",
    ),
    "versionUpdateFound": MessageLookupByLibrary.simpleMessage(
      "Nouvelle version disponible",
    ),
    "versionUpdateLatest": MessageLookupByLibrary.simpleMessage("À jour"),
    "view": MessageLookupByLibrary.simpleMessage("Afficher"),
    "virtualIpv4": MessageLookupByLibrary.simpleMessage("IPv4 virtuelle"),
    "vividStyle": MessageLookupByLibrary.simpleMessage("Vif"),
    "vpnBehavior": MessageLookupByLibrary.simpleMessage("Comportement du VPN"),
    "vpnConfigChangeDetected": MessageLookupByLibrary.simpleMessage(
      "Modification de la configuration liée au VPN détectée",
    ),
    "vpnEnableDesc": MessageLookupByLibrary.simpleMessage(
      "Le VPN fait passer automatiquement tout le trafic du système par VpnService.",
    ),
    "webDAVConfiguration": MessageLookupByLibrary.simpleMessage(
      "Configuration WebDAV",
    ),
    "webdavBoundDesc": MessageLookupByLibrary.simpleMessage(
      "Une fois lié, téléchargez des sauvegardes et parcourez les fichiers distants.",
    ),
    "webdavBoundDescShort": MessageLookupByLibrary.simpleMessage(
      "Lié. Téléversez et téléchargez des sauvegardes manuellement.",
    ),
    "webdavConnectFailed": MessageLookupByLibrary.simpleMessage(
      "Échec de connexion",
    ),
    "webdavConnectFailedDesc": MessageLookupByLibrary.simpleMessage(
      "Serveur inaccessible. Vérifiez l\'adresse et le réseau, puis réessayez.",
    ),
    "webdavDesc": MessageLookupByLibrary.simpleMessage(
      "Stocker les sauvegardes sur votre serveur WebDAV, upload et download manuels",
    ),
    "webdavNotBound": MessageLookupByLibrary.simpleMessage("Non lié"),
    "webdavNotBoundDesc": MessageLookupByLibrary.simpleMessage(
      "Liez votre propre serveur WebDAV pour téléverser des sauvegardes, parcourir les fichiers distants et restaurer.",
    ),
    "webrtcBlockedSafe": MessageLookupByLibrary.simpleMessage(
      "Safest; some calls may fail",
    ),
    "webrtcFollowRules": MessageLookupByLibrary.simpleMessage(
      "Don\'t intervene; follow rules",
    ),
    "webrtcGuard": MessageLookupByLibrary.simpleMessage("WebRTC"),
    "webrtcGuardBlock": MessageLookupByLibrary.simpleMessage("Bloquer"),
    "webrtcGuardDesc": MessageLookupByLibrary.simpleMessage(
      "Les pages et les appels demandent à un serveur STUN l\'adresse publique de cet appareil. Le blocage est le plus sûr, mais le pair-à-pair passe par un relais ou échoue. Via le proxy transmet l\'adresse de sortie du nœud, ce qui exige un nœud prenant en charge l\'UDP. Laisser passer confie la découverte aux règles du profil.",
    ),
    "webrtcGuardOff": MessageLookupByLibrary.simpleMessage("Laisser passer"),
    "webrtcGuardProxy": MessageLookupByLibrary.simpleMessage("Via le proxy"),
    "webrtcGuardShortDesc": MessageLookupByLibrary.simpleMessage(
      "Controls whether browsers can bypass proxy and expose real IP",
    ),
    "webrtcLeakAdvice": MessageLookupByLibrary.simpleMessage(
      "En mode « Bloquer », l’absence d’adresse réfléchie est normale. Pour tester une fuite réelle, passez temporairement WebRTC sur « Laisser passer » dans « Avancé → Réseau », vérifiez, puis rétablissez le réglage.",
    ),
    "webrtcLeakExternal": MessageLookupByLibrary.simpleMessage(
      "Vérifier WebRTC dans un navigateur",
    ),
    "webrtcLeakGuard": MessageLookupByLibrary.simpleMessage(
      "Mode de protection",
    ),
    "webrtcLeakGuardOffBad": MessageLookupByLibrary.simpleMessage(
      "Protection désactivée : une page peut lire l\'adresse publique de l\'appareil",
    ),
    "webrtcLeakGuardProxyBad": MessageLookupByLibrary.simpleMessage(
      "La découverte passe par le proxy ; le nœud doit prendre en charge UDP",
    ),
    "webrtcLeakReflected": MessageLookupByLibrary.simpleMessage(
      "Adresse réfléchie",
    ),
    "webrtcLeakStun": MessageLookupByLibrary.simpleMessage("Sonde STUN"),
    "webrtcLeakStunBlocked": MessageLookupByLibrary.simpleMessage(
      "Aucune réponse STUN, le blocage est actif",
    ),
    "webrtcLeakStunOpen": MessageLookupByLibrary.simpleMessage(
      "Un serveur STUN a répondu",
    ),
    "webrtcLeakStunSilent": MessageLookupByLibrary.simpleMessage(
      "Aucune réponse STUN, résultat indéterminé",
    ),
    "webrtcLeakStunUnresolved": MessageLookupByLibrary.simpleMessage(
      "Hôte STUN introuvable : réseau indisponible",
    ),
    "webrtcProxyUdp": MessageLookupByLibrary.simpleMessage(
      "Needs UDP-capable node",
    ),
    "week": MessageLookupByLibrary.simpleMessage("Semaine"),
    "weekOfYear": m166,
    "weeklyRange": m167,
    "whitelistMode": MessageLookupByLibrary.simpleMessage("Mode liste blanche"),
    "writeToSystem": MessageLookupByLibrary.simpleMessage(
      "Écrire dans le système",
    ),
    "writeToSystemDesc": MessageLookupByLibrary.simpleMessage(
      "Écrire dans le système règle aussi l’horloge système ; Android l’ignore.",
    ),
    "yearsAgo": m168,
    "yearsAgoShort": m169,
    "yes": MessageLookupByLibrary.simpleMessage("Oui"),
    "zhCN": MessageLookupByLibrary.simpleMessage("Chinois simplifié"),
  };
}
