// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ru locale. All the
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
  String get localeName => 'ru';

  static String m0(count) => "Выбрано: ${count}";

  static String m1(name) => "«${name}» добавлен в локальные прокси";

  static String m2(name) => "«${name}» уже есть в локальных прокси";

  static String m3(count, skipped) =>
      "Будет добавлено: ${count}, пропущено (уже есть): ${skipped}";

  static String m4(detail) => "Не удалось очистить данные: ${detail}";

  static String m5(count) => "${count} подключений";

  static String m6(code) =>
      "Windows отказалась запускать SkywardCore.exe (ошибка ${code}). Политики контроля приложений, такие как Smart App Control или AppLocker, блокируют неподписанные программы; разрешите Skyward в этой политике или отключите её и повторите попытку.";

  static String m7(name) =>
      "Приложение два раза подряд не смогло завершить запуск. Чтобы разорвать цикл, профиль ${name} снят с выбора, а автоматическая настройка пропущена. Вы можете выбрать его снова в любой момент.";

  static String m8(url) => "Создать профиль по ссылке ${url}?";

  static String m9(count, label) =>
      "${Intl.plural(count, one: 'Пользовательские профили не поддерживают подправила, поэтому отброшено ${label} правило SUB-RULE', few: 'Пользовательские профили не поддерживают подправила, поэтому отброшено ${label} правила SUB-RULE', many: 'Пользовательские профили не поддерживают подправила, поэтому отброшено ${label} правил SUB-RULE', other: 'Пользовательские профили не поддерживают подправила, поэтому отброшено ${label} правила SUB-RULE')}";

  static String m10(message) =>
      "Ядро не может разобрать этот прокси: ${message}";

  static String m11(proxy, target) =>
      "${proxy} подключается через ${target}, а ${target} снова ведёт к ${proxy}, поэтому подключение зацикливается";

  static String m12(name) =>
      "Имя ${name} уже занято другим прокси или группой прокси";

  static String m13(path) =>
      "Группы прокси ссылаются друг на друга по кругу: ${path}";

  static String m14(name) =>
      "Резервом для пустой группы может быть только прокси, а ${name} не существует или является группой прокси";

  static String m15(name, message) =>
      "${name}: недопустимое регулярное выражение: ${message}";

  static String m16(name) => "Прокси для подключения ${name} не существует";

  static String m17(names) => "Эти провайдеры прокси не существуют: ${names}";

  static String m18(names) => "Эти прокси или политики не существуют: ${names}";

  static String m19(name) =>
      "${name} — встроенное имя политики, его нельзя использовать";

  static String m20(count) =>
      "Проблем: ${count}, применение профиля может завершиться ошибкой";

  static String m21(count) =>
      "${Intl.plural(count, one: '${count} день назад', few: '${count} дня назад', many: '${count} дней назад', other: '${count} дня назад')}";

  static String m22(count) => "${count} дн. назад";

  static String m23(label) =>
      "Вы уверены, что хотите удалить выбранные элементы (${label})?";

  static String m24(label) => "Вы уверены, что хотите удалить «${label}»?";

  static String m25(label) => "Сведения: ${label}";

  static String m26(name) =>
      "Подключение через ${name} ведёт обратно к прокси, который его использует, поэтому соединение остановлено";

  static String m27(value, percent) => "Напрямую ${value} · ${percent}";

  static String m28(days, hours) => "${days} д ${hours} ч";

  static String m29(hours, minutes) => "${hours} ч ${minutes} мин";

  static String m30(count) => "${count} мин";

  static String m31(label) => "Поле «${label}» не может быть пустым";

  static String m32(label) => "«${label}» уже существует";

  static String m33(count) => "Ошибок: ${count}";

  static String m34(label, message) => "${label}: ${message}";

  static String m35(name) => "${name}: уже последняя версия";

  static String m36(name) => "${name}: обновлено";

  static String m37(count) => "Групп: ${count}";

  static String m38(count) => "Тайм-аут: ${count}";

  static String m39(action) =>
      "Уже используется для «${action}». При сохранении будет перенесено сюда.";

  static String m40(modifiers) =>
      "Добавьте хотя бы одну из клавиш: ${modifiers}";

  static String m41(count) =>
      "${Intl.plural(count, one: '${count} час назад', few: '${count} часа назад', many: '${count} часов назад', other: '${count} часа назад')}";

  static String m42(count) => "${count} ч назад";

  static String m43(target) => "${target} — недопустимая политика";

  static String m44(proxyName) => "${proxyName} — недопустимый прокси";

  static String m45(providerName) =>
      "${providerName} — недопустимый провайдер прокси";

  static String m46(ruleSet) => "${ruleSet} — недопустимый набор правил";

  static String m47(subRule) => "${subRule} — недопустимый SUB_RULE";

  static String m48(count) =>
      "${Intl.plural(count, one: '${count} элемент', few: '${count} элемента', many: '${count} элементов', other: '${count} элемента')}";

  static String m49(line, message) => "Строка ${line}: ${message}";

  static String m50(appName) =>
      "1. Откройте Системные настройки > Конфиденциальность и безопасность\n2. Выберите Службы геолокации\n3. Найдите и отметьте ${appName} в списке\n\nПосле настройки вернитесь в приложение и продолжайте работу. Спасибо за сотрудничество.";

  static String m51(label, max) => "«${label}» — не более ${max} символов";

  static String m52(size) => "Освобождено ${size}";

  static String m53(count) =>
      "${Intl.plural(count, one: '${count} минуту назад', few: '${count} минуты назад', many: '${count} минут назад', other: '${count} минуты назад')}";

  static String m54(count) => "${count} мин назад";

  static String m55(count) =>
      "${Intl.plural(count, one: '${count} месяц назад', few: '${count} месяца назад', many: '${count} месяцев назад', other: '${count} месяца назад')}";

  static String m56(count) => "${count} мес. назад";

  static String m57(code) =>
      "Сервер запретил доступ (HTTP ${code}). Возможно, ссылка устарела или учётные данные неверны";

  static String m58(code) => "Сервер отклонил запрос (HTTP ${code})";

  static String m59(code) =>
      "По этому адресу ничего не найдено (HTTP ${code}). Проверьте правильность URL";

  static String m60(detail) => "Сетевой запрос не выполнен: ${detail}";

  static String m61(code) =>
      "На сервере произошла ошибка (HTTP ${code}). Повторите попытку позже";

  static String m62(label) => "Пока нет: ${label}";

  static String m63(label, min, max) =>
      "Значение «${label}» должно быть от ${min} до ${max}";

  static String m64(label) => "Значение «${label}» должно быть числом";

  static String m65(label) =>
      "Значение «${label}» должно быть от 1024 до 49151";

  static String m66(port) => "Порт ${port}";

  static String m67(days) => "Осталось дней: ${days}";

  static String m68(date, days) => "Истекает ${date}, осталось дней: ${days}";

  static String m69(time) => "Обновлено ${time}";

  static String m70(label, profiles) =>
      "«${label}» всё ещё используется профилями: ${profiles}. После удаления они будут работать неправильно. Вы уверены, что хотите удалить его?";

  static String m71(count, label) =>
      "${Intl.plural(count, other: '${label} прокси')}";

  static String m72(name, count) => "${name} и другие (${count} прокси)";

  static String m73(removed) =>
      "Будут удалены прокси: ${removed}. Строка с изменённым именем считается новым прокси, а пользовательские профили, ссылающиеся на удалённые, пометят их как отсутствующие. Применить?";

  static String m74(removed, added) =>
      "Будут удалены прокси: ${removed}. Будут добавлены: ${added}. Строка с изменённым именем считается новым прокси, а пользовательские профили, ссылающиеся на удалённые, пометят их как отсутствующие. Применить?";

  static String m75(label) =>
      "На «${label}» всё ещё ссылаются правила, группы прокси, прокси для подключения, DNS или NTP этого профиля, и после удаления эти ссылки перестанут работать. Вы уверены, что хотите удалить её?";

  static String m76(count, label) =>
      "${Intl.plural(count, one: '${label} группа прокси', few: '${label} группы прокси', many: '${label} групп прокси', other: '${label} группы прокси')}";

  static String m77(value, percent) => "Прокси ${value} · ${percent}";

  static String m78(percent, upload, download) =>
      "${percent} · ↑ ${upload} ↓ ${download}";

  static String m79(pick, now) => "Выберет ${pick} вместо ${now}";

  static String m80(group) => "Что выберет в ${group}";

  static String m81(pick) => "Оставит ${pick}";

  static String m82(number) => "Условие ${number}";

  static String m83(profile) => "«${profile}» хочет проверить эти сайты";

  static String m84(count) =>
      "${Intl.plural(count, one: '${count} сервер', few: '${count} сервера', many: '${count} серверов', other: '${count} сервера')}";

  static String m85(profile) => "Удалить «${profile}»?";

  static String m86(requests, used, cap) =>
      "Проверки сегодня: ${requests} · ${used} из ${cap}";

  static String m87(condition) => "кроме: ${condition}";

  static String m88(country) => "выход ${country}";

  static String m89(member) => "Через ${member}";

  static String m90(scenario) => "Из сценария «${scenario}»";

  static String m91(title) =>
      "«${title}» нельзя изменить. Правки попадут в копию, и она станет работающим сценарием.";

  static String m92(mode) =>
      "Маршруты работают в режиме правил, а подключение сейчас в режиме ${mode}.";

  static String m93(profile) => "Добавлен «${profile}»";

  static String m94(node) => "${node} перестал работать";

  static String m95(from, to) => "Режим ${from} → ${to}";

  static String m96(count) =>
      "${Intl.plural(count, one: 'Сейчас подходит ${count} сервер', few: 'Сейчас подходят ${count} сервера', many: 'Сейчас подходят ${count} серверов', other: 'Сейчас подходят ${count} сервера')}";

  static String m97(ms) => "быстрее ${ms} мс";

  static String m98(text) => "${text} в названии";

  static String m99(what) => "не ${what}";

  static String m100(provider) => "из ${provider}";

  static String m101(number) => "Шаг ${number}";

  static String m102(tag) => "тег ${tag}";

  static String m103(line, text) => "Строка ${line}: ${text}";

  static String m104(check) =>
      "Проверка ${check} нигде не используется, поэтому не выполняется";

  static String m105(hosts) => "Обращается к сторонним сайтам: ${hosts}";

  static String m106(group) => "В этом конфиге нет группы ${group}";

  static String m107(group) =>
      "Ни один сервер группы ${group} не проходит фильтр";

  static String m108(tag) => "Тег ${tag} нигде не используется";

  static String m109(tier, group) =>
      "Сейчас ни один сервер группы ${group} не входит в «${tier}»";

  static String m110(tier, after) =>
      "«${tier}» повторяет условие «${after}», поэтому в него ничего не попадает";

  static String m111(name, count) => "${name} и ещё ${count}";

  static String m112(keys) =>
      "Перенесено; вы тоже меняли это, поэтому сохранены ваши значения: ${keys}";

  static String m113(mode) => "Режим: ${mode}";

  static String m114(node) =>
      "Держится ${node}; уходит с него только при сбое и возвращается, когда он снова работает.";

  static String m115(kind) => "Сеть: ${kind}";

  static String m116(condition) => "только: ${condition}";

  static String m117(tier) => "может попасть в «${tier}» после проверки";

  static String m118(node) => "Закреплён: ${node}";

  static String m119(error) => "Ошибка поведения: ${error}";

  static String m120(profile) =>
      "Поведение ${profile} не найдено; используется стандартное";

  static String m121(error) =>
      "Не удалось сохранить состояние маршрутизации: ${error}";

  static String m122(tier) => "Перешёл на сервер из «${tier}»";

  static String m123(from) => "Сервер сменён; ${from} пропускается 15 минут";

  static String m124(from) =>
      "${from} перестал работать; переключено на лучший запасной";

  static String m125(from, gain) => "Ушёл с ${from}: быстрее на ${gain} мс";

  static String m126(node) => "Сценарий держит ${node}";

  static String m127(node) => "${node} нет в этой группе";

  static String m128(limit) => "Достигнут лимит переключений (${limit} в час)";

  static String m129(mode) => "Не используется: режим ${mode}";

  static String m130(from) => "${from} больше не входит в список";

  static String m131(kind) =>
      "Пауза, пока сеть — «${kind}»: ничего не проверяется и не переключается";

  static String m132(route, error) =>
      "Маршрут «${route}» не применён: ${error}";

  static String m133(route) =>
      "Маршрут «${route}» пропущен: группа с таким именем уже есть.";

  static String m134(route, to) =>
      "Маршрут «${route}» направляет трафик в «${to}», которого нет в профиле.";

  static String m135(node) => "Сценарий переключает на ${node}";

  static String m136(node) => "Переключено на закреплённый ${node}";

  static String m137(node) =>
      "Нет рабочих серверов; запасной вариант — ${node}";

  static String m138(scenario) =>
      "Эту группу создал маршрут сценария «${scenario}». Изменить или удалить её можно там.";

  static String m139(scenario) =>
      "Сейчас этой группой управляет сценарий «${scenario}».";

  static String m140(count, total) => "Подходят ${count} из ${total}";

  static String m141(node) =>
      "Перейдёт на ${node}, как только проверка это подтвердит";

  static String m142(node, gain) =>
      "Перейдёт на ${node}, если он останется быстрее на ${gain} мс";

  static String m143(node, minutes) =>
      "Может перейти на ${node} через ${minutes} мин";

  static String m144(name) => "проверка ${name}";

  static String m145(name) => "диагностика сети ${name}";

  static String m146(count) =>
      "${Intl.plural(count, one: 'Выбор из ${count} сервера этой группы.', few: 'Выбор из ${count} серверов этой группы.', many: 'Выбор из ${count} серверов этой группы.', other: 'Выбор из ${count} сервера этой группы.')}";

  static String m147(count) =>
      "Изменено настроек: ${count}. Требуется перезапуск VPN";

  static String m148(count) => "сработало правил: ${count}";

  static String m149(count, upload, download) =>
      "${count} · ↑ ${upload} ↓ ${download}";

  static String m150(percent, count) =>
      "${percent} трафика срабатываний · ${count}";

  static String m151(count, label) =>
      "${Intl.plural(count, one: '${label} правило', few: '${label} правила', many: '${label} правил', other: '${label} правила')}";

  static String m152(appName) => "${appName} (Безопасный режим)";

  static String m153(count) =>
      "${Intl.plural(count, one: '${count} секунда', few: '${count} секунды', many: '${count} секунд', other: '${count} секунды')}";

  static String m154(count) => "Действуют: ${count}";

  static String m155(count) => "Проблем: ${count}";

  static String m156(time) => "Проверено в ${time}";

  static String m157(count) =>
      "${Intl.plural(count, one: '${count} настройка', few: '${count} настройки', many: '${count} настроек', other: '${count} настройки')}";

  static String m158(link) => "Не удалось прочитать прокси из ${link}";

  static String m159(label) => "«${label}» — только одно значение";

  static String m160(value) => "Пик ${value}";

  static String m161(date, value) => "Пик ${date} · ${value}";

  static String m162(hour, value) => "Пик ${hour}:00 · ${value}";

  static String m163(value) => "Всего ${value}";

  static String m164(transport) => "Заголовки ${transport}";

  static String m165(label) => "Значение «${label}» должно быть URL";

  static String m166(week, year) => "${year} год, неделя ${week}";

  static String m167(month, day) => "Неделя с ${month}/${day}";

  static String m168(count) =>
      "${Intl.plural(count, one: '${count} год назад', few: '${count} года назад', many: '${count} лет назад', other: '${count} года назад')}";

  static String m169(count) =>
      "${Intl.plural(count, one: '${count} г. назад', few: '${count} г. назад', many: '${count} л. назад', other: '${count} г. назад')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("О программе"),
    "accessControl": MessageLookupByLibrary.simpleMessage("Контроль доступа"),
    "accessControlAllowDesc": MessageLookupByLibrary.simpleMessage(
      "Через VPN проходят только выбранные приложения",
    ),
    "accessControlDesc": MessageLookupByLibrary.simpleMessage(
      "Контроль доступа выбирает приложения, использующие прокси.",
    ),
    "accessControlDisabledDesc": MessageLookupByLibrary.simpleMessage(
      "Контроль доступа приложений отключён",
    ),
    "accessControlNotAllowDesc": MessageLookupByLibrary.simpleMessage(
      "Выбранные приложения исключаются из VPN",
    ),
    "accessControlSelectedCount": m0,
    "account": MessageLookupByLibrary.simpleMessage("Аккаунт"),
    "acknowledgments": MessageLookupByLibrary.simpleMessage("Благодарности"),
    "acknowledgmentsDesc": MessageLookupByLibrary.simpleMessage(
      "Skyward начинался как форк FlClash от chen08209 и построен на ядре mihomo (Clash.Meta) от MetaCubeX. Оба проекта распространяются под лицензией GPL-3.0.",
    ),
    "action": MessageLookupByLibrary.simpleMessage("Действие"),
    "actionDelayTest": MessageLookupByLibrary.simpleMessage(
      "Проверить все задержки",
    ),
    "actionDirectMode": MessageLookupByLibrary.simpleMessage("Прямой режим"),
    "actionGlobalMode": MessageLookupByLibrary.simpleMessage(
      "Глобальный режим",
    ),
    "actionMode": MessageLookupByLibrary.simpleMessage("Переключить режим"),
    "actionProxy": MessageLookupByLibrary.simpleMessage("Системный прокси"),
    "actionRuleMode": MessageLookupByLibrary.simpleMessage("Режим правил"),
    "actionStart": MessageLookupByLibrary.simpleMessage("Старт/Стоп"),
    "actionTun": MessageLookupByLibrary.simpleMessage("TUN"),
    "actionUpdateProfiles": MessageLookupByLibrary.simpleMessage(
      "Обновить профили",
    ),
    "actionView": MessageLookupByLibrary.simpleMessage("Показать/Скрыть"),
    "adBlockDescription": MessageLookupByLibrary.simpleMessage(
      "Блокирует распространённые домены рекламы и трекеров — раньше правил подписки.",
    ),
    "add": MessageLookupByLibrary.simpleMessage("Добавить"),
    "addCustomProxy": MessageLookupByLibrary.simpleMessage("Добавить прокси"),
    "addFilters": MessageLookupByLibrary.simpleMessage("Добавить фильтры"),
    "addNodes": MessageLookupByLibrary.simpleMessage("Добавить узлы"),
    "addOverrideEntry": MessageLookupByLibrary.simpleMessage(
      "Добавить параметр",
    ),
    "addProfile": MessageLookupByLibrary.simpleMessage("Добавить профиль"),
    "addProxyGroup": MessageLookupByLibrary.simpleMessage(
      "Добавить группу прокси",
    ),
    "addRule": MessageLookupByLibrary.simpleMessage("Добавить правило"),
    "addSettingEntry": MessageLookupByLibrary.simpleMessage(
      "Добавить параметр",
    ),
    "addSsid": MessageLookupByLibrary.simpleMessage("Добавить SSID"),
    "addToLocalProxies": MessageLookupByLibrary.simpleMessage(
      "Добавить в локальные прокси",
    ),
    "addedRules": MessageLookupByLibrary.simpleMessage("Добавленные правила"),
    "addedToLocalProxies": m1,
    "additionalParameters": MessageLookupByLibrary.simpleMessage(
      "Дополнительные параметры",
    ),
    "additionalPrefix": MessageLookupByLibrary.simpleMessage("Префикс имени"),
    "additionalSuffix": MessageLookupByLibrary.simpleMessage("Суффикс имени"),
    "address": MessageLookupByLibrary.simpleMessage("Адрес"),
    "addressHelp": MessageLookupByLibrary.simpleMessage("Адрес сервера WebDAV"),
    "addressTip": MessageLookupByLibrary.simpleMessage(
      "Введите корректный адрес WebDAV",
    ),
    "advanced": MessageLookupByLibrary.simpleMessage("Advanced"),
    "advancedConfig": MessageLookupByLibrary.simpleMessage(
      "Расширенная конфигурация",
    ),
    "advancedConfigDesc": MessageLookupByLibrary.simpleMessage(
      "Расширенная конфигурация включает DNS, добавленные правила и скрипты.",
    ),
    "advancedHint": MessageLookupByLibrary.simpleMessage("Advanced users only"),
    "ageEncryptedProfile": MessageLookupByLibrary.simpleMessage(
      "Зашифрованный профиль",
    ),
    "ageSecretKey": MessageLookupByLibrary.simpleMessage("Секретный ключ age"),
    "ageSecretKeyRequiredTip": MessageLookupByLibrary.simpleMessage(
      "Профиль зашифрован с помощью age, для расшифровки нужен секретный ключ age",
    ),
    "agree": MessageLookupByLibrary.simpleMessage("Согласен"),
    "allRecords": MessageLookupByLibrary.simpleMessage("Vse zapisi"),
    "allReferencedProxies": MessageLookupByLibrary.simpleMessage(
      "Все используемые прокси",
    ),
    "allReferencedProxyProviders": MessageLookupByLibrary.simpleMessage(
      "Все используемые провайдеры прокси",
    ),
    "allowBypass": MessageLookupByLibrary.simpleMessage(
      "Разрешить приложениям обходить VPN",
    ),
    "allowBypassDesc": MessageLookupByLibrary.simpleMessage(
      "Разрешить приложениям поднимать собственный VPN в обход этого.",
    ),
    "allowLan": MessageLookupByLibrary.simpleMessage("Разрешить доступ из LAN"),
    "allowedIps": MessageLookupByLibrary.simpleMessage("Разрешённые IP"),
    "alreadyInLocalProxies": m2,
    "answers": MessageLookupByLibrary.simpleMessage("Ответы"),
    "app": MessageLookupByLibrary.simpleMessage("Приложение"),
    "appAccessControl": MessageLookupByLibrary.simpleMessage(
      "Контроль доступа приложений",
    ),
    "appIconDesign": MessageLookupByLibrary.simpleMessage(
      "Дизайн значка приложения",
    ),
    "appProxiesEmpty": MessageLookupByLibrary.simpleMessage(
      "Нет локальных прокси",
    ),
    "appearance": MessageLookupByLibrary.simpleMessage("Appearance"),
    "appendSystemDns": MessageLookupByLibrary.simpleMessage(
      "Добавлять системный DNS",
    ),
    "applyRestartVpn": MessageLookupByLibrary.simpleMessage(
      "Apply & restart VPN",
    ),
    "authentication": MessageLookupByLibrary.simpleMessage("Аутентификация"),
    "authenticationDesc": MessageLookupByLibrary.simpleMessage(
      "Аутентификация требует логин и пароль для локального порта прокси.",
    ),
    "authenticationSystemProxyDesc": MessageLookupByLibrary.simpleMessage(
      "Пока включена аутентификация, системный прокси не применяется.",
    ),
    "authorize": MessageLookupByLibrary.simpleMessage("Разрешить"),
    "authorized": MessageLookupByLibrary.simpleMessage("Разрешено"),
    "auto": MessageLookupByLibrary.simpleMessage("Авто"),
    "autoCheckUpdate": MessageLookupByLibrary.simpleMessage(
      "Автопроверка обновлений",
    ),
    "autoCloseConnections": MessageLookupByLibrary.simpleMessage(
      "Автозакрытие соединений",
    ),
    "autoCloseConnectionsDesc": MessageLookupByLibrary.simpleMessage(
      "Автозакрытие соединений обрывает открытые соединения при смене прокси.",
    ),
    "autoInclude": MessageLookupByLibrary.simpleMessage(
      "Автоматическое включение",
    ),
    "autoLaunch": MessageLookupByLibrary.simpleMessage("Автозапуск"),
    "autoRun": MessageLookupByLibrary.simpleMessage("Автовключение"),
    "autoRunDesc": MessageLookupByLibrary.simpleMessage(
      "Автовключение запускает прокси при открытии приложения.",
    ),
    "autoSetSystemDns": MessageLookupByLibrary.simpleMessage(
      "Автонастройка системного DNS",
    ),
    "autoUpdate": MessageLookupByLibrary.simpleMessage("Автообновление"),
    "autoUpdateInterval": MessageLookupByLibrary.simpleMessage(
      "Интервал автообновления",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Назад"),
    "backgroundBlur": MessageLookupByLibrary.simpleMessage("Размытие фона"),
    "backup": MessageLookupByLibrary.simpleMessage("Резервное копирование"),
    "backupAndRestore": MessageLookupByLibrary.simpleMessage(
      "Резервное копирование и восстановление",
    ),
    "backupCount": MessageLookupByLibrary.simpleMessage("Kopii"),
    "backupFromNewerVersion": MessageLookupByLibrary.simpleMessage(
      "Резервная копия создана более новой версией приложения. Обновите приложение перед восстановлением",
    ),
    "backupFullDesc": MessageLookupByLibrary.simpleMessage(
      "Eksportirovat konfiguraciyu, uzly, podpiski, pravila i bazu dannykh",
    ),
    "backupIntegrityNote": MessageLookupByLibrary.simpleMessage(
      "Tselostnost\' dannykh proverayetsya pered sozdaniyem arkhiva.",
    ),
    "backupIntent": MessageLookupByLibrary.simpleMessage(
      "Sleduyushchiye dannykh budut upakovany i sokhraneny.",
    ),
    "backupName": MessageLookupByLibrary.simpleMessage("Imya kopii"),
    "backupRecords": MessageLookupByLibrary.simpleMessage("Zapisi kopiy"),
    "backupScopeAll": MessageLookupByLibrary.simpleMessage("Vse dannyye"),
    "backupScopeAllDesc": MessageLookupByLibrary.simpleMessage(
      "Nastroyki, profili, podpiski, pravila i baza dannykh",
    ),
    "backupScopeConfig": MessageLookupByLibrary.simpleMessage(
      "Nastroyki prilozheniya",
    ),
    "backupScopeConfigDesc": MessageLookupByLibrary.simpleMessage(
      "Predpochteniya i parametry konfiguratsii",
    ),
    "backupScopeCurrent": MessageLookupByLibrary.simpleMessage(
      "Oblast\' kopirovaniya",
    ),
    "backupScopeDatabase": MessageLookupByLibrary.simpleMessage(
      "Osnovnaya baza dannykh",
    ),
    "backupScopeDatabaseDesc": MessageLookupByLibrary.simpleMessage(
      "Postoyannaya baza dannykh prilozheniya",
    ),
    "backupScopeOther": MessageLookupByLibrary.simpleMessage(
      "Drugiye postoyannyye dannykh",
    ),
    "backupScopeOtherDesc": MessageLookupByLibrary.simpleMessage(
      "Drugiye dannykh, nuzhnye dlya vosstanovleniya",
    ),
    "backupScopeProfiles": MessageLookupByLibrary.simpleMessage("Profili"),
    "backupScopeProfilesDesc": MessageLookupByLibrary.simpleMessage(
      "Konfiguratsiya profiley i svyazannyye dannykh",
    ),
    "backupScopeRules": MessageLookupByLibrary.simpleMessage("Pravila"),
    "backupScopeRulesDesc": MessageLookupByLibrary.simpleMessage(
      "Nabory pravil i pol\'zovatel\'skiye pravila",
    ),
    "backupScopeSubscriptions": MessageLookupByLibrary.simpleMessage(
      "Podpiski",
    ),
    "backupScopeSubscriptionsDesc": MessageLookupByLibrary.simpleMessage(
      "Nastroyki podpiski i sokhranennyye dannykh",
    ),
    "backupSize": MessageLookupByLibrary.simpleMessage("Razmer kopii"),
    "backupSuccess": MessageLookupByLibrary.simpleMessage(
      "Резервная копия создана",
    ),
    "backupTime": MessageLookupByLibrary.simpleMessage("Vremya kopii"),
    "backupType": MessageLookupByLibrary.simpleMessage("Tip kopii"),
    "basicInfo": MessageLookupByLibrary.simpleMessage("Основная информация"),
    "basicStrategy": MessageLookupByLibrary.simpleMessage("Базовые политики"),
    "batchAdd": MessageLookupByLibrary.simpleMessage("Массовое добавление"),
    "batchImport": MessageLookupByLibrary.simpleMessage("Массовый импорт"),
    "batchLinkInputTip": MessageLookupByLibrary.simpleMessage(
      "По одной ссылке на строку",
    ),
    "batchListInputTip": MessageLookupByLibrary.simpleMessage(
      "По одному значению на строку или через запятую",
    ),
    "batchMapInputTip": MessageLookupByLibrary.simpleMessage(
      "По одной записи на строку: ключ, пробел, значение",
    ),
    "batchPreviewTip": m3,
    "batchUrlInputTip": MessageLookupByLibrary.simpleMessage(
      "По одному URL на строку",
    ),
    "batteryOptimizationDesc": MessageLookupByLibrary.simpleMessage(
      "Игнорирование оптимизации батареи позволяет приложению работать в фоне.",
    ),
    "bind": MessageLookupByLibrary.simpleMessage("Привязать"),
    "bindWebDAV": MessageLookupByLibrary.simpleMessage("Podklyuchit\' WebDAV"),
    "blacklistMode": MessageLookupByLibrary.simpleMessage(
      "Режим чёрного списка",
    ),
    "blockConnection": MessageLookupByLibrary.simpleMessage(
      "Заблокировать соединение",
    ),
    "brightness": MessageLookupByLibrary.simpleMessage("Яркость"),
    "browseRemote": MessageLookupByLibrary.simpleMessage(
      "Pros-motret\' udalennyye kopii",
    ),
    "bypassDomain": MessageLookupByLibrary.simpleMessage("Исключённые домены"),
    "bypassDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Исключённые домены действуют только при включённом системном прокси.",
    ),
    "bypassDomainRequiresSystemProxy": MessageLookupByLibrary.simpleMessage(
      "Enable system proxy first",
    ),
    "bypassPrivateRoute": MessageLookupByLibrary.simpleMessage(
      "Обходить частные адреса",
    ),
    "bypassPrivateRouteDesc": MessageLookupByLibrary.simpleMessage(
      "При обходе частных адресов адреса LAN, loopback и multicast идут в обход TUN.",
    ),
    "cache": MessageLookupByLibrary.simpleMessage("Кэш"),
    "cacheAlgorithm": MessageLookupByLibrary.simpleMessage("Алгоритм кэша"),
    "cacheCorrupt": MessageLookupByLibrary.simpleMessage(
      "Кэш повреждён. Очистить его?",
    ),
    "cacheMaxSize": MessageLookupByLibrary.simpleMessage("Размер кэша"),
    "cameraPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "Разрешите доступ к камере в системных настройках, чтобы сканировать QR-коды, или выберите изображение QR-кода из галереи.",
    ),
    "cameraPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "Требуется доступ к камере",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage(
      "Камера недоступна",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Отмена"),
    "cancelSelectAll": MessageLookupByLibrary.simpleMessage("Снять выделение"),
    "cannotSave": MessageLookupByLibrary.simpleMessage("Не удалось сохранить"),
    "capsule": MessageLookupByLibrary.simpleMessage("Капсула"),
    "changeProxyFailedTip": MessageLookupByLibrary.simpleMessage(
      "Не удалось переключить прокси; восстановлен предыдущий выбор",
    ),
    "changelogBreaking": MessageLookupByLibrary.simpleMessage(
      "Важные изменения",
    ),
    "changelogFeatures": MessageLookupByLibrary.simpleMessage("Новые функции"),
    "changelogFixes": MessageLookupByLibrary.simpleMessage("Исправления"),
    "changelogPerformance": MessageLookupByLibrary.simpleMessage(
      "Производительность",
    ),
    "changelogReverts": MessageLookupByLibrary.simpleMessage("Откаты"),
    "checkCertificate": MessageLookupByLibrary.simpleMessage(
      "Проверять TLS-сертификаты",
    ),
    "checkCertificateDesc": MessageLookupByLibrary.simpleMessage(
      "Без проверки TLS-сертификатов подписки и резервные копии уязвимы для атаки «человек посередине».",
    ),
    "checkUpdate": MessageLookupByLibrary.simpleMessage("Проверить обновления"),
    "checkUpdateError": MessageLookupByLibrary.simpleMessage(
      "У вас уже последняя версия",
    ),
    "cipher": MessageLookupByLibrary.simpleMessage("Шифр"),
    "clearCache": MessageLookupByLibrary.simpleMessage("Очистить кэш"),
    "clearData": MessageLookupByLibrary.simpleMessage("Очистить данные"),
    "clearDataAndExitTip": MessageLookupByLibrary.simpleMessage(
      "Все профили, настройки и локальные данные будут удалены, после чего приложение закроется. Откройте его снова, чтобы начать заново.",
    ),
    "clearDataFailed": m4,
    "clearDnsCache": MessageLookupByLibrary.simpleMessage("Очистить кэш DNS"),
    "clearDnsCacheFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось очистить кэш DNS",
    ),
    "clearSearch": MessageLookupByLibrary.simpleMessage("Очистить поиск"),
    "clientFingerprint": MessageLookupByLibrary.simpleMessage(
      "Отпечаток клиента",
    ),
    "clipboardExport": MessageLookupByLibrary.simpleMessage(
      "Экспорт в буфер обмена",
    ),
    "clipboardImport": MessageLookupByLibrary.simpleMessage(
      "Импорт из буфера обмена",
    ),
    "clipboardWriteFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось скопировать в буфер обмена. Возможно, выделение слишком велико",
    ),
    "close": MessageLookupByLibrary.simpleMessage("Закрыть"),
    "closeConnections": MessageLookupByLibrary.simpleMessage(
      "Закрыть соединения",
    ),
    "color": MessageLookupByLibrary.simpleMessage("Цвет"),
    "colorStyle": MessageLookupByLibrary.simpleMessage("Стиль палитры"),
    "colorsSection": MessageLookupByLibrary.simpleMessage("Цвета"),
    "columns": MessageLookupByLibrary.simpleMessage("Столбцы"),
    "compact": MessageLookupByLibrary.simpleMessage("Компактный"),
    "compatible": MessageLookupByLibrary.simpleMessage("Режим совместимости"),
    "configuration": MessageLookupByLibrary.simpleMessage("Configuration"),
    "confirm": MessageLookupByLibrary.simpleMessage("Подтвердить"),
    "confirmClearAllData": MessageLookupByLibrary.simpleMessage(
      "Вы уверены, что хотите удалить все данные?",
    ),
    "confirmDeleteProxyGroup": MessageLookupByLibrary.simpleMessage(
      "Вы уверены, что хотите удалить эту группу прокси?",
    ),
    "confirmExitWindow": MessageLookupByLibrary.simpleMessage(
      "Вы уверены, что хотите закрыть текущее окно?",
    ),
    "confirmForceCrashCore": MessageLookupByLibrary.simpleMessage(
      "Вы уверены, что хотите принудительно завершить ядро со сбоем?",
    ),
    "congestionControl": MessageLookupByLibrary.simpleMessage(
      "Управление перегрузкой",
    ),
    "congestionController": MessageLookupByLibrary.simpleMessage(
      "Управление перегрузкой TCP",
    ),
    "congestionControllerDesc": MessageLookupByLibrary.simpleMessage(
      "Управление перегрузкой TCP действует только со стеком mips.",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("Подключено"),
    "connecting": MessageLookupByLibrary.simpleMessage("Подключение…"),
    "connection": MessageLookupByLibrary.simpleMessage("Соединение"),
    "connectionCount": m5,
    "connectionStats": MessageLookupByLibrary.simpleMessage(
      "Статистика подключений",
    ),
    "connectionStatsDesc": MessageLookupByLibrary.simpleMessage(
      "Подключения, запросы и DNS-запросы",
    ),
    "connections": MessageLookupByLibrary.simpleMessage("Соединения"),
    "connectivity": MessageLookupByLibrary.simpleMessage("Подключение: "),
    "content": MessageLookupByLibrary.simpleMessage("Содержимое"),
    "contentNotEmpty": MessageLookupByLibrary.simpleMessage(
      "Содержимое не может быть пустым",
    ),
    "controlGlobalAddedRules": MessageLookupByLibrary.simpleMessage(
      "Управление глобальными добавленными правилами",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("Копировать"),
    "copyEnvVar": MessageLookupByLibrary.simpleMessage(
      "Копировать переменные окружения",
    ),
    "copyLink": MessageLookupByLibrary.simpleMessage("Копировать ссылку"),
    "copySuccess": MessageLookupByLibrary.simpleMessage("Скопировано"),
    "core": MessageLookupByLibrary.simpleMessage("Ядро"),
    "coreBlockedByPolicyTip": m6,
    "coreBlockedBySmartAppControlTip": MessageLookupByLibrary.simpleMessage(
      "Smart App Control в Windows заблокировал неподписанный SkywardCore.exe. Откройте Безопасность Windows → Управление приложениями и браузером → Параметры Smart App Control, выберите «Выкл.» и снова запустите Skyward. Повторно включить Smart App Control без переустановки Windows нельзя.",
    ),
    "coreStatus": MessageLookupByLibrary.simpleMessage("Статус ядра"),
    "coreVersion": MessageLookupByLibrary.simpleMessage("Версия ядра"),
    "country": MessageLookupByLibrary.simpleMessage("Регион"),
    "crashDetected": MessageLookupByLibrary.simpleMessage("Обнаружен сбой"),
    "crashDetectedTip": m7,
    "crashTest": MessageLookupByLibrary.simpleMessage("Тест сбоя"),
    "create": MessageLookupByLibrary.simpleMessage("Создать"),
    "createBackupDesc": MessageLookupByLibrary.simpleMessage(
      "Eksportirovat\' konfiguraciyu, uzly, podpiski, pravila i bazu dannykh",
    ),
    "createFullBackup": MessageLookupByLibrary.simpleMessage(
      "Sozdat\' polnuyu kopiyu",
    ),
    "createProfileFromUrlTip": m8,
    "creationTime": MessageLookupByLibrary.simpleMessage("Время создания"),
    "currentOutboundDesc": MessageLookupByLibrary.simpleMessage(
      "Содержит кнопку запуска, удалить нельзя",
    ),
    "currentVersion": MessageLookupByLibrary.simpleMessage("Текущая версия"),
    "custom": MessageLookupByLibrary.simpleMessage("Вручную"),
    "customColor": MessageLookupByLibrary.simpleMessage("Свой цвет"),
    "customImportDroppedSubRules": m9,
    "customIssueCoreRejected": m10,
    "customIssueDialerLoop": m11,
    "customIssueDuplicateName": m12,
    "customIssueEmptyName": MessageLookupByLibrary.simpleMessage(
      "Имя не задано",
    ),
    "customIssueGroupLoop": m13,
    "customIssueInvalidEmptyFallback": m14,
    "customIssueInvalidFilter": m15,
    "customIssueMissingDialer": m16,
    "customIssueMissingProviders": m17,
    "customIssueMissingProxies": m18,
    "customIssueNoProxySource": MessageLookupByLibrary.simpleMessage(
      "Не выбраны ни прокси, ни провайдеры прокси, поэтому ядро отклонит эту группу",
    ),
    "customIssueReservedName": m19,
    "customIssuesSummary": m20,
    "customProfile": MessageLookupByLibrary.simpleMessage("Пользовательский"),
    "customProfileDesc": MessageLookupByLibrary.simpleMessage(
      "Группы прокси и правила из прокси приложения и других профилей",
    ),
    "customProfileResources": MessageLookupByLibrary.simpleMessage(
      "Ресурсы пользовательских профилей",
    ),
    "customProfileResourcesDesc": MessageLookupByLibrary.simpleMessage(
      "Ресурсы пользовательских профилей — это прокси, провайдеры правил, фильтры и наборы значков, которые вы сами добавляете для пользовательских профилей.",
    ),
    "cut": MessageLookupByLibrary.simpleMessage("Вырезать"),
    "dark": MessageLookupByLibrary.simpleMessage("Тёмная"),
    "dashboard": MessageLookupByLibrary.simpleMessage("Панель"),
    "dashboardAddableSection": MessageLookupByLibrary.simpleMessage(
      "Можно добавить",
    ),
    "dashboardSplitStack": MessageLookupByLibrary.simpleMessage(
      "Разделить стопку",
    ),
    "data": MessageLookupByLibrary.simpleMessage("Data"),
    "dataBackupCenter": MessageLookupByLibrary.simpleMessage(
      "Tsentr rezervnogo kopirovaniya dannykh",
    ),
    "dataVersion": MessageLookupByLibrary.simpleMessage("Versiya dannykh"),
    "database": MessageLookupByLibrary.simpleMessage("База данных"),
    "databaseWriteFailedTip": MessageLookupByLibrary.simpleMessage(
      "Не удалось сохранить изменение; оно отменено",
    ),
    "day": MessageLookupByLibrary.simpleMessage("День"),
    "daysAgo": m21,
    "daysAgoShort": m22,
    "defaultSelected": MessageLookupByLibrary.simpleMessage(
      "Выбор по умолчанию",
    ),
    "defaultText": MessageLookupByLibrary.simpleMessage("По умолчанию"),
    "definitionNotMap": MessageLookupByLibrary.simpleMessage(
      "Конфигурация должна быть YAML-словарём с полями name и type",
    ),
    "delay": MessageLookupByLibrary.simpleMessage("Задержка"),
    "delayFailed": MessageLookupByLibrary.simpleMessage("Сбой"),
    "delayTest": MessageLookupByLibrary.simpleMessage("Тест задержки"),
    "delayTestTimeout": MessageLookupByLibrary.simpleMessage(
      "Тайм-аут теста задержки",
    ),
    "delete": MessageLookupByLibrary.simpleMessage("Удалить"),
    "deleteBackup": MessageLookupByLibrary.simpleMessage(
      "Udalit\' zapis\' kopii",
    ),
    "deleteBackupConfirm": MessageLookupByLibrary.simpleMessage(
      "Udalit\' zapis\'? Lokal\'nyy fayl ne budet udalen.",
    ),
    "deleteMultipTip": m23,
    "deleteTip": m24,
    "desc": MessageLookupByLibrary.simpleMessage(
      "Многоплатформенный прокси-клиент на основе ClashMeta: простой и удобный, с открытым исходным кодом и без рекламы.",
    ),
    "descRust": MessageLookupByLibrary.simpleMessage(
      "Многоплатформенный прокси-клиент на собственном ядре Rust: простой и удобный, с открытым исходным кодом и без рекламы.",
    ),
    "destination": MessageLookupByLibrary.simpleMessage("Назначение"),
    "destinationGeoIP": MessageLookupByLibrary.simpleMessage(
      "GeoIP назначения",
    ),
    "destinationIPASN": MessageLookupByLibrary.simpleMessage(
      "ASN IP назначения",
    ),
    "details": m25,
    "detectionTip": MessageLookupByLibrary.simpleMessage(
      "Использует сторонний API; только для справки",
    ),
    "developerMode": MessageLookupByLibrary.simpleMessage("Режим разработчика"),
    "developerModeEnableTip": MessageLookupByLibrary.simpleMessage(
      "Режим разработчика включён.",
    ),
    "diagnostics": MessageLookupByLibrary.simpleMessage("Диагностика"),
    "dialerProxy": MessageLookupByLibrary.simpleMessage(
      "Прокси для подключения",
    ),
    "dialerProxyDesc": MessageLookupByLibrary.simpleMessage(
      "Прокси для подключения — исход, через который идёт обращение к NTP-серверу.",
    ),
    "dialerProxyLoopStopped": m26,
    "direct": MessageLookupByLibrary.simpleMessage("Прямой"),
    "directShare": m27,
    "disableIcmpForwarding": MessageLookupByLibrary.simpleMessage(
      "Отключить пересылку ICMP",
    ),
    "disableIcmpForwardingDesc": MessageLookupByLibrary.simpleMessage(
      "При отключённой пересылке ICMP TUN сам отвечает на ping, поэтому ping больше не показывает реальную задержку.",
    ),
    "disableKeepAlive": MessageLookupByLibrary.simpleMessage(
      "Отключить TCP keep-alive",
    ),
    "disableUDP": MessageLookupByLibrary.simpleMessage("Отключить UDP"),
    "disabled": MessageLookupByLibrary.simpleMessage("Выключено"),
    "discardChanges": MessageLookupByLibrary.simpleMessage(
      "Отменить изменения?",
    ),
    "disclaimer": MessageLookupByLibrary.simpleMessage(
      "Отказ от ответственности",
    ),
    "disclaimerAcceptContent": MessageLookupByLibrary.simpleMessage(
      "Устанавливая, копируя или используя Программу, вы подтверждаете, что прочитали и приняли это заявление полностью. Если вы не согласны с каким-либо его условием, немедленно прекратите использование и удалите Программу.",
    ),
    "disclaimerAcceptTitle": MessageLookupByLibrary.simpleMessage(
      "Принятие условий",
    ),
    "disclaimerAcknowledgeLabel": MessageLookupByLibrary.simpleMessage(
      "Я прочитал(а) и понимаю это заявление",
    ),
    "disclaimerAcknowledgeTip": MessageLookupByLibrary.simpleMessage(
      "Чтобы подтвердить, что вы ознакомились с ним, прочитайте следующее заявление и отметьте пункт ниже:",
    ),
    "disclaimerAcknowledgeTitle": MessageLookupByLibrary.simpleMessage(
      "Подтвердите заявление",
    ),
    "disclaimerChangesContent": MessageLookupByLibrary.simpleMessage(
      "Разработчики могут изменять это заявление в любом выпуске; изменения вступают в силу с момента публикации выпуска. Продолжая пользоваться Программой после обновления, вы принимаете изменённое заявление.",
    ),
    "disclaimerChangesTitle": MessageLookupByLibrary.simpleMessage(
      "Изменения заявления",
    ),
    "disclaimerDesc": MessageLookupByLibrary.simpleMessage(
      "Перед использованием Skyward (далее — «Программа») внимательно прочитайте это заявление и убедитесь, что понимаете его полностью. Нажимая «Согласен», вы подтверждаете, что прочитали, поняли и принимаете все приведённые ниже условия. Если вы не согласны, нажмите «Выход» и прекратите использование Программы.",
    ),
    "disclaimerLiabilityContent": MessageLookupByLibrary.simpleMessage(
      "В максимальной степени, допустимой применимым законодательством, ни разработчики, ни участники проекта не несут ответственности за любой прямой, косвенный, случайный, особый, штрафной или последующий ущерб, возникший в результате использования или невозможности использования Программы, включая, помимо прочего, потерю данных, повреждение устройства, сбои сети, прерывание деятельности, упущенную выгоду или связанные с этим правовые споры, даже если они были предупреждены о возможности такого ущерба.",
    ),
    "disclaimerLiabilityTitle": MessageLookupByLibrary.simpleMessage(
      "Ограничение ответственности",
    ),
    "disclaimerLicenseContent": MessageLookupByLibrary.simpleMessage(
      "Программа распространяется с открытым исходным кодом по лицензии GPL-3.0. Вы можете свободно использовать, изменять и распространять её при соблюдении этой лицензии: производные работы также должны распространяться по GPL-3.0 с сохранением уведомлений об авторских правах.\n\nСторонние компоненты Программы, включая ядро Clash.Meta, распространяются по своим собственным лицензиям. Авторы оригинала не несут ответственности за проблемы, возникшие в изменённых или распространяемых третьими лицами версиях.",
    ),
    "disclaimerLicenseTitle": MessageLookupByLibrary.simpleMessage(
      "Лицензия с открытым исходным кодом",
    ),
    "disclaimerNoServiceStatement": MessageLookupByLibrary.simpleMessage(
      "Сама Программа не предоставляет прокси-серверы, узлы, подписки или услуги доступа к сети и не состоит в партнёрских, агентских или гарантийных отношениях с поставщиками таких услуг.",
    ),
    "disclaimerPrivacyContent": MessageLookupByLibrary.simpleMessage(
      "Программа не собирает и не отправляет адреса ваших подписок, сведения об узлах, содержимое конфигураций, посещённые сайты, записи о подключениях, содержимое трафика и журналы. Эти данные хранятся только на вашем устройстве, и у разработчиков нет к ним доступа.\n\nПрограмма обращается к сети только при использовании соответствующих функций, например загружает указанный вами адрес подписки при обновлении профиля или обращается к GitHub при проверке обновлений.\n\nПрограмма не содержит никаких сервисов статистики или отчётов о сбоях ни на одной платформе.",
    ),
    "disclaimerPrivacyTitle": MessageLookupByLibrary.simpleMessage(
      "Сбор данных и конфиденциальность",
    ),
    "disclaimerResponsibilityContent": MessageLookupByLibrary.simpleMessage(
      "Вы самостоятельно убеждаетесь, что использование Программы законно в вашей стране или регионе, и единолично несёте юридическую ответственность за все действия с ней и их последствия.\n\nПодписки, узлы и конфигурации, которые вы импортируете, выбираете вы сами. Законность их источника, безопасность содержимого и надёжность сервиса — вопрос между вами и их поставщиками.",
    ),
    "disclaimerResponsibilityTitle": MessageLookupByLibrary.simpleMessage(
      "Ваша ответственность",
    ),
    "disclaimerRestateHint": MessageLookupByLibrary.simpleMessage(
      "Введите заявление выше",
    ),
    "disclaimerRestateMismatch": MessageLookupByLibrary.simpleMessage(
      "Не совпадает с текстом заявления",
    ),
    "disclaimerRestateTip": MessageLookupByLibrary.simpleMessage(
      "Чтобы подтвердить, что вы ознакомились с ним, полностью введите следующее заявление в поле ниже:",
    ),
    "disclaimerRestateTitle": MessageLookupByLibrary.simpleMessage(
      "Повторите заявление",
    ),
    "disclaimerSoftwareContent": MessageLookupByLibrary.simpleMessage(
      "Программа — это клиент сетевого прокси с открытым исходным кодом на основе ядра Clash.Meta (mihomo). Она предоставляет только локальные инструменты: управление конфигурациями, маршрутизацию по правилам и пересылку трафика.",
    ),
    "disclaimerSoftwareTitle": MessageLookupByLibrary.simpleMessage(
      "Характер программы",
    ),
    "disclaimerThirdPartyContent": MessageLookupByLibrary.simpleMessage(
      "Ссылки на подписки, файлы конфигурации, наборы правил, скрипты, внешние ресурсы и внешние ссылки предоставляются третьими лицами. Разработчики не могут проверять и не проверяют их законность, точность, безопасность и доступность и не дают на них никаких гарантий.\n\nУтечка данных, финансовые потери, блокировка аккаунта или иной ущерб, вызванные сторонним контентом, урегулируются между вами и третьим лицом; разработчики не несут за это никакой ответственности.",
    ),
    "disclaimerThirdPartyTitle": MessageLookupByLibrary.simpleMessage(
      "Сторонний контент",
    ),
    "disclaimerUsageContent": MessageLookupByLibrary.simpleMessage(
      "Программа предназначена только для некоммерческого использования: обучения, обмена опытом и технических исследований. Любое коммерческое использование строго запрещено, включая, помимо прочего, платное распространение, продажу в комплекте, использование в составе коммерческого сервиса или ведение деятельности от имени Программы. Любая коммерческая деятельность не имеет отношения к Программе и её разработчикам.\n\nСтрого запрещено использовать Программу для действий, нарушающих законы вашей страны или региона, включая, помимо прочего, обход законно установленных ограничений доступа к сети, распространение незаконной информации, сетевые атаки и нарушение законных прав других лиц.",
    ),
    "disclaimerUsageTitle": MessageLookupByLibrary.simpleMessage(
      "Ограничения использования",
    ),
    "disclaimerWarrantyContent": MessageLookupByLibrary.simpleMessage(
      "Программа предоставляется «как есть» и «по мере доступности», без каких-либо явных или подразумеваемых гарантий, включая, помимо прочего, гарантии товарной пригодности, пригодности для определённой цели, ненарушения прав, бесперебойной работы, отсутствия ошибок и уязвимостей.\n\nРазработчики не гарантируют, что Программа будет соответствовать вашим потребностям или работать без сбоев и ошибок.",
    ),
    "disclaimerWarrantyTitle": MessageLookupByLibrary.simpleMessage(
      "Отсутствие гарантий",
    ),
    "disconnected": MessageLookupByLibrary.simpleMessage("Отключено"),
    "discoverNewVersion": MessageLookupByLibrary.simpleMessage(
      "Доступна новая версия",
    ),
    "dnsCacheCleared": MessageLookupByLibrary.simpleMessage("Кэш DNS очищен"),
    "dnsHijackDesc": MessageLookupByLibrary.simpleMessage(
      "Без этого параметра TUN перехватывает все DNS-запросы на порт 53 (any:53).",
    ),
    "dnsHijacking": MessageLookupByLibrary.simpleMessage("Перехват DNS"),
    "dnsHijackingDesc": MessageLookupByLibrary.simpleMessage(
      "DNS-запросы обрабатывает Skyward",
    ),
    "dnsLeakAdvice": MessageLookupByLibrary.simpleMessage(
      "Для непройденных пунктов включите VPN и перехват DNS в разделе «Дополнительно → Сеть», отключите Private DNS в настройках системы и замените обычные вышестоящие серверы на DoH в переопределениях DNS.",
    ),
    "dnsLeakCheck": MessageLookupByLibrary.simpleMessage("Проверка утечки DNS"),
    "dnsLeakDirect": MessageLookupByLibrary.simpleMessage(
      "Утечка через порт 53",
    ),
    "dnsLeakDirectBad": MessageLookupByLibrary.simpleMessage(
      "Прямой запрос к 223.5.5.5 вернул настоящий адрес, значит обычный DNS уходит наружу",
    ),
    "dnsLeakEncrypted": MessageLookupByLibrary.simpleMessage(
      "Шифрованное разрешение",
    ),
    "dnsLeakEncryptedBad": MessageLookupByLibrary.simpleMessage(
      "Вышестоящий сервер — обычный DNS, поэтому запросы видны в пути",
    ),
    "dnsLeakExternal": MessageLookupByLibrary.simpleMessage(
      "Проверить в браузере",
    ),
    "dnsLeakFail": MessageLookupByLibrary.simpleMessage("Не пройдено"),
    "dnsLeakFakeIp": MessageLookupByLibrary.simpleMessage("Подставной адрес"),
    "dnsLeakFakeIpBad": MessageLookupByLibrary.simpleMessage(
      "Ответ не 198.18.x.x, значит этот запрос обработал не fake-IP",
    ),
    "dnsLeakHijack": MessageLookupByLibrary.simpleMessage("Перехват DNS"),
    "dnsLeakHijackBad": MessageLookupByLibrary.simpleMessage(
      "any:53 не задан, поэтому запросы к другим резолверам не перехватываются",
    ),
    "dnsLeakIpv6": MessageLookupByLibrary.simpleMessage("IPv6"),
    "dnsLeakIpv6Bad": MessageLookupByLibrary.simpleMessage(
      "Устройство имеет глобальный адрес IPv6, и трафик v6 может обойти перехват только для IPv4",
    ),
    "dnsLeakPass": MessageLookupByLibrary.simpleMessage("Пройдено"),
    "dnsLeakRerun": MessageLookupByLibrary.simpleMessage("Проверить снова"),
    "dnsLeakRunning": MessageLookupByLibrary.simpleMessage("Проверка"),
    "dnsLeakTunnel": MessageLookupByLibrary.simpleMessage("Перехват трафика"),
    "dnsLeakTunnelBad": MessageLookupByLibrary.simpleMessage(
      "Ядро остановлено или VPN выключен, поэтому имена разрешают сами приложения",
    ),
    "dnsLeakUnknown": MessageLookupByLibrary.simpleMessage("Не определить"),
    "dnsLeakWarn": MessageLookupByLibrary.simpleMessage("Внимание"),
    "dnsMode": MessageLookupByLibrary.simpleMessage("Режим DNS"),
    "dnsOverride": MessageLookupByLibrary.simpleMessage("Переопределение DNS"),
    "dnsOverrideDesc": MessageLookupByLibrary.simpleMessage(
      "Добавленные здесь параметры заменяют DNS всех профилей из URL и файлов; остальные остаются такими, как в профиле. DNS пользовательского профиля задаётся в его содержимом.",
    ),
    "dnsPolicyReplaced": MessageLookupByLibrary.simpleMessage(
      "У этого профиля есть собственные политики DNS; записи здесь заменяют их целиком, поэтому правила, которых здесь нет, перестают действовать.",
    ),
    "dnsQueries": MessageLookupByLibrary.simpleMessage("DNS-запросы"),
    "dockScale": MessageLookupByLibrary.simpleMessage("Размер нижней панели"),
    "docked": MessageLookupByLibrary.simpleMessage("Закреплённая"),
    "domain": MessageLookupByLibrary.simpleMessage("Домен"),
    "done": MessageLookupByLibrary.simpleMessage("Готово"),
    "download": MessageLookupByLibrary.simpleMessage("Загрузка"),
    "downloadBandwidth": MessageLookupByLibrary.simpleMessage(
      "Скорость загрузки",
    ),
    "downloadRestore": MessageLookupByLibrary.simpleMessage(
      "Skachat\' i vosstanovit\'",
    ),
    "duration": MessageLookupByLibrary.simpleMessage("Длительность"),
    "durationDays": m28,
    "durationHours": m29,
    "durationMinutes": m30,
    "edit": MessageLookupByLibrary.simpleMessage("Редактировать"),
    "editDashboard": MessageLookupByLibrary.simpleMessage("Изменить панель"),
    "editGlobalRules": MessageLookupByLibrary.simpleMessage(
      "Редактировать глобальные правила",
    ),
    "editProxy": MessageLookupByLibrary.simpleMessage("Редактировать прокси"),
    "editProxyGroup": MessageLookupByLibrary.simpleMessage(
      "Редактировать группу прокси",
    ),
    "editRule": MessageLookupByLibrary.simpleMessage("Редактировать правило"),
    "editSsid": MessageLookupByLibrary.simpleMessage("Изменить SSID"),
    "editorUnavailable": MessageLookupByLibrary.simpleMessage(
      "Редактор недоступен",
    ),
    "elapsed": MessageLookupByLibrary.simpleMessage("Время"),
    "emptyFallback": MessageLookupByLibrary.simpleMessage(
      "Резерв для пустой группы",
    ),
    "emptyTip": m31,
    "en": MessageLookupByLibrary.simpleMessage("Английский"),
    "enabled": MessageLookupByLibrary.simpleMessage("Включено"),
    "entries": MessageLookupByLibrary.simpleMessage(" записей"),
    "error": MessageLookupByLibrary.simpleMessage("Ошибка"),
    "errorDetails": MessageLookupByLibrary.simpleMessage("Подробности ошибки"),
    "es": MessageLookupByLibrary.simpleMessage("Испанский"),
    "exclude": MessageLookupByLibrary.simpleMessage("Скрыть из недавних задач"),
    "excludeDstPort": MessageLookupByLibrary.simpleMessage(
      "Исключённые порты назначения",
    ),
    "excludeDstPortDesc": MessageLookupByLibrary.simpleMessage(
      "Трафик на исключённые порты назначения идёт в обход TUN.",
    ),
    "excludeFilter": MessageLookupByLibrary.simpleMessage("Фильтр исключения"),
    "excludeInterface": MessageLookupByLibrary.simpleMessage(
      "Исключённые интерфейсы",
    ),
    "excludeInterfaceDesc": MessageLookupByLibrary.simpleMessage(
      "Трафик с исключённых интерфейсов, например с docker0, идёт в обход TUN.",
    ),
    "excludeSrcPort": MessageLookupByLibrary.simpleMessage(
      "Исключённые исходные порты",
    ),
    "excludeSrcPortDesc": MessageLookupByLibrary.simpleMessage(
      "Трафик с исключённых исходных портов идёт в обход TUN.",
    ),
    "excludeSsids": MessageLookupByLibrary.simpleMessage("Исключённые SSID"),
    "excludeSsidsDesc": MessageLookupByLibrary.simpleMessage(
      "При подключении к Wi-Fi с исключённым SSID состояние работы приложения переключается автоматически.",
    ),
    "excludeUid": MessageLookupByLibrary.simpleMessage(
      "Исключённые ID пользователей",
    ),
    "excludeUidDesc": MessageLookupByLibrary.simpleMessage(
      "Трафик процессов исключённых ID пользователей идёт в обход TUN.",
    ),
    "existsTip": m32,
    "exit": MessageLookupByLibrary.simpleMessage("Выход"),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage(
      "Выйти из полноэкранного режима",
    ),
    "exitNodes": MessageLookupByLibrary.simpleMessage("Выходные узлы"),
    "expectedStatus": MessageLookupByLibrary.simpleMessage("Ожидаемый статус"),
    "expireTime": MessageLookupByLibrary.simpleMessage("Срок действия"),
    "exportFile": MessageLookupByLibrary.simpleMessage("Экспорт файла"),
    "exportLogs": MessageLookupByLibrary.simpleMessage("Экспорт логов"),
    "exportOrUpload": MessageLookupByLibrary.simpleMessage(
      "Eksport / zagruzka",
    ),
    "exportSuccess": MessageLookupByLibrary.simpleMessage("Экспорт выполнен"),
    "extend": MessageLookupByLibrary.simpleMessage("Расширение"),
    "extendMode": MessageLookupByLibrary.simpleMessage("Режим расширения"),
    "extendScript": MessageLookupByLibrary.simpleMessage("Скрипт расширения"),
    "externalController": MessageLookupByLibrary.simpleMessage(
      "Внешний контроллер",
    ),
    "externalControllerDesc": MessageLookupByLibrary.simpleMessage(
      "Внешний контроллер позволяет управлять ядром через порт 9090.",
    ),
    "externalControllerSecret": MessageLookupByLibrary.simpleMessage(
      "Секрет внешнего контроллера",
    ),
    "externalLink": MessageLookupByLibrary.simpleMessage("Внешняя ссылка"),
    "extraLarge": MessageLookupByLibrary.simpleMessage("Очень крупный"),
    "fade": MessageLookupByLibrary.simpleMessage("Растворение"),
    "failedCount": m33,
    "failedItem": m34,
    "fakeipFilter": MessageLookupByLibrary.simpleMessage("Фильтр Fake-IP"),
    "fakeipFilterMode": MessageLookupByLibrary.simpleMessage(
      "Режим фильтра Fake-IP",
    ),
    "fakeipFilterModeDesc": MessageLookupByLibrary.simpleMessage(
      "В режиме фильтра Fake-IP blacklist исключает совпадения, whitelist применяется только к ним, rule — по правилам.",
    ),
    "fakeipRange": MessageLookupByLibrary.simpleMessage("Диапазон Fake-IP"),
    "fakeipRange6": MessageLookupByLibrary.simpleMessage(
      "Диапазон Fake-IP (IPv6)",
    ),
    "fakeipTtl": MessageLookupByLibrary.simpleMessage("TTL Fake-IP"),
    "fallbackFilter": MessageLookupByLibrary.simpleMessage("Фильтр fallback"),
    "file": MessageLookupByLibrary.simpleMessage("Файл"),
    "fileDesc": MessageLookupByLibrary.simpleMessage(
      "Загрузить файл профиля напрямую",
    ),
    "fileIsUpdate": MessageLookupByLibrary.simpleMessage(
      "Файл изменён. Сохранить изменения?",
    ),
    "filter": MessageLookupByLibrary.simpleMessage("Фильтр"),
    "filters": MessageLookupByLibrary.simpleMessage("Фильтры"),
    "findProcessMode": MessageLookupByLibrary.simpleMessage("Поиск процесса"),
    "floating": MessageLookupByLibrary.simpleMessage("Плавающая"),
    "followProfile": MessageLookupByLibrary.simpleMessage("Как в профиле"),
    "followSystem": MessageLookupByLibrary.simpleMessage("Как в системе"),
    "fontFamily": MessageLookupByLibrary.simpleMessage("Шрифт"),
    "fontSize": MessageLookupByLibrary.simpleMessage("Размер"),
    "forceDnsMapping": MessageLookupByLibrary.simpleMessage(
      "Принудительно для DNS-сопоставлений",
    ),
    "forceDnsMappingDesc": MessageLookupByLibrary.simpleMessage(
      "«Принудительно для DNS-сопоставлений» анализирует и соединения, домен которых получен из DNS-сопоставления.",
    ),
    "forceDomain": MessageLookupByLibrary.simpleMessage(
      "Принудительные домены",
    ),
    "forceDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Принудительные домены тоже анализируются; остальные соединения с доменом не затрагиваются.",
    ),
    "forceRestartCoreTip": MessageLookupByLibrary.simpleMessage(
      "Вы уверены, что хотите принудительно перезапустить ядро?",
    ),
    "fr": MessageLookupByLibrary.simpleMessage("Французский"),
    "general": MessageLookupByLibrary.simpleMessage("Общие"),
    "geoResources": MessageLookupByLibrary.simpleMessage("Geo"),
    "geoSkipped": m35,
    "geoUpdated": m36,
    "geodataLoader": MessageLookupByLibrary.simpleMessage(
      "Geo: экономия памяти",
    ),
    "global": MessageLookupByLibrary.simpleMessage("Глобальный"),
    "go": MessageLookupByLibrary.simpleMessage("Перейти"),
    "goDownload": MessageLookupByLibrary.simpleMessage("Скачать"),
    "goToConfigureAddedRules": MessageLookupByLibrary.simpleMessage(
      "Перейти к настройке добавленных правил",
    ),
    "goToConfigureScript": MessageLookupByLibrary.simpleMessage(
      "Перейти к настройке скрипта",
    ),
    "grid": MessageLookupByLibrary.simpleMessage("Сетка"),
    "groupCount": m37,
    "groupCountUnit": MessageLookupByLibrary.simpleMessage("групп"),
    "groupTimeoutCount": m38,
    "hapticFeedback": MessageLookupByLibrary.simpleMessage("Тактильная отдача"),
    "hapticFeedbackDesc": MessageLookupByLibrary.simpleMessage(
      "Лёгкая вибрация при нажатиях в приложении.",
    ),
    "hasCacheChange": MessageLookupByLibrary.simpleMessage(
      "Кэшировать изменения?",
    ),
    "hashByInUser": MessageLookupByLibrary.simpleMessage(
      "Хешировать по пользователю входящего подключения",
    ),
    "healthCheck": MessageLookupByLibrary.simpleMessage("Проверка состояния"),
    "helperCorruptTip": MessageLookupByLibrary.simpleMessage(
      "Служба Helper недоступна, поэтому TUN-режим включить нельзя. Переустановите Skyward.",
    ),
    "hex": MessageLookupByLibrary.simpleMessage("Hex"),
    "hideFromList": MessageLookupByLibrary.simpleMessage("Скрыть из списка"),
    "hideIp": MessageLookupByLibrary.simpleMessage("Скрыть IP"),
    "hideLabelOnScroll": MessageLookupByLibrary.simpleMessage(
      "Скрывать подписи при прокрутке",
    ),
    "hideLabelOnScrollDesc": MessageLookupByLibrary.simpleMessage(
      "Пока страница прокручивается, на нижней панели остаются только значки",
    ),
    "hideNotification": MessageLookupByLibrary.simpleMessage(
      "Скрыть постоянное уведомление",
    ),
    "hideNotificationTip": MessageLookupByLibrary.simpleMessage(
      "Прокси продолжает работать. Android требует уведомление для службы переднего плана, поэтому оно станет беззвучным и не появится на экране блокировки. Полностью отключить его можно в настройках системы",
    ),
    "hidePassword": MessageLookupByLibrary.simpleMessage("Скрыть пароль"),
    "hideTimeoutProxies": MessageLookupByLibrary.simpleMessage(
      "Скрывать прокси с таймаутом",
    ),
    "hitsUnit": MessageLookupByLibrary.simpleMessage("срабатываний"),
    "hopInterval": MessageLookupByLibrary.simpleMessage("Интервал перескока"),
    "host": MessageLookupByLibrary.simpleMessage("Хост"),
    "hostname": MessageLookupByLibrary.simpleMessage("Имя хоста"),
    "hotkeyConflictWith": m39,
    "hotkeyDesc": MessageLookupByLibrary.simpleMessage(
      "Глобальные горячие клавиши работают, даже когда окно скрыто. Нажмите на действие, чтобы записать сочетание клавиш.",
    ),
    "hotkeyManagement": MessageLookupByLibrary.simpleMessage("Горячие клавиши"),
    "hotkeyNeedsModifier": m40,
    "hotkeyNotSet": MessageLookupByLibrary.simpleMessage("Не задано"),
    "hotkeyUnavailable": MessageLookupByLibrary.simpleMessage(
      "Не зарегистрировано: сочетание может быть занято другим приложением",
    ),
    "hours": MessageLookupByLibrary.simpleMessage("часов"),
    "hoursAgo": m41,
    "hoursAgoShort": m42,
    "hue": MessageLookupByLibrary.simpleMessage("Оттенок"),
    "icon": MessageLookupByLibrary.simpleMessage("Значок"),
    "iconRecords": MessageLookupByLibrary.simpleMessage("История значков"),
    "iconSets": MessageLookupByLibrary.simpleMessage("Наборы значков"),
    "iconSetsEmptyTip": MessageLookupByLibrary.simpleMessage(
      "Наборов значков пока нет. Добавьте их в разделе «Ресурсы пользовательских профилей → Наборы значков»",
    ),
    "iconStyle": MessageLookupByLibrary.simpleMessage("Стиль значков"),
    "iconStyleFilled": MessageLookupByLibrary.simpleMessage("С подложкой"),
    "iconStyleHidden": MessageLookupByLibrary.simpleMessage("Скрыто"),
    "iconStylePlain": MessageLookupByLibrary.simpleMessage("Без подложки"),
    "iconUrl": MessageLookupByLibrary.simpleMessage("URL значка"),
    "ignoreBatteryOptimization": MessageLookupByLibrary.simpleMessage(
      "Игнорировать оптимизацию батареи",
    ),
    "import": MessageLookupByLibrary.simpleMessage("Импорт"),
    "importConfigInvalid": MessageLookupByLibrary.simpleMessage(
      "Этот файл не является конфигурацией, которую можно импортировать",
    ),
    "importConfigReplaceTip": MessageLookupByLibrary.simpleMessage(
      "Импорт заменит текущие группы прокси, правила и настройки этого профиля",
    ),
    "importFile": MessageLookupByLibrary.simpleMessage("Импорт из файла"),
    "importFromLink": MessageLookupByLibrary.simpleMessage("Импорт по ссылке"),
    "importUrl": MessageLookupByLibrary.simpleMessage("Импорт по URL"),
    "inbound": MessageLookupByLibrary.simpleMessage("Входящие"),
    "includeInterface": MessageLookupByLibrary.simpleMessage(
      "Включённые интерфейсы",
    ),
    "includeInterfaceDesc": MessageLookupByLibrary.simpleMessage(
      "Через TUN идёт только трафик с включённых интерфейсов, а исключённые интерфейсы больше не действуют.",
    ),
    "includeUid": MessageLookupByLibrary.simpleMessage(
      "Включённые ID пользователей",
    ),
    "includeUidDesc": MessageLookupByLibrary.simpleMessage(
      "Через TUN идёт только трафик процессов включённых ID пользователей.",
    ),
    "infiniteTime": MessageLookupByLibrary.simpleMessage("Бессрочно"),
    "init": MessageLookupByLibrary.simpleMessage("Инициализация"),
    "initFailed": MessageLookupByLibrary.simpleMessage("Не удалось запустить"),
    "initFailedTip": MessageLookupByLibrary.simpleMessage(
      "При запуске Skyward произошла ошибка, и работа не может быть продолжена. Скопируйте подробности, чтобы сообщить о проблеме. Если ошибка повторяется, очистка данных обычно позволяет снова запустить приложение.",
    ),
    "initiator": MessageLookupByLibrary.simpleMessage("Инициатор"),
    "initiatorShort": MessageLookupByLibrary.simpleMessage("Источник"),
    "inputProxyGroupName": MessageLookupByLibrary.simpleMessage(
      "Введите название группы прокси",
    ),
    "inputRuleContent": MessageLookupByLibrary.simpleMessage(
      "Введите содержимое правила",
    ),
    "installedAppsPermissionDeniedMessage":
        MessageLookupByLibrary.simpleMessage(
          "Разрешение на список приложений отклонено, поэтому установленные приложения недоступны. Предоставьте его вручную в системных настройках.",
        ),
    "installedAppsPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "Эта система не выдаёт список установленных приложений без разрешения. Предоставьте его, чтобы настроить прокси для отдельных приложений.",
    ),
    "installedAppsPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "Требуется разрешение на список приложений",
    ),
    "installedFonts": MessageLookupByLibrary.simpleMessage(
      "Установленные шрифты",
    ),
    "intelligentSelected": MessageLookupByLibrary.simpleMessage("Умный выбор"),
    "interfaceName": MessageLookupByLibrary.simpleMessage("Имя интерфейса"),
    "interfaceNameDesc": MessageLookupByLibrary.simpleMessage(
      "Имя интерфейса задаёт сетевой интерфейс для исходящих соединений.",
    ),
    "interfaceNameMode": MessageLookupByLibrary.simpleMessage(
      "Исходящий интерфейс",
    ),
    "interfaceNameModeClear": MessageLookupByLibrary.simpleMessage("Очистить"),
    "interfaceNameModeCustom": MessageLookupByLibrary.simpleMessage("Вручную"),
    "interfaceNameModeFollow": MessageLookupByLibrary.simpleMessage(
      "Как в конфигурации",
    ),
    "internet": MessageLookupByLibrary.simpleMessage("Интернет"),
    "interval": MessageLookupByLibrary.simpleMessage("Интервал"),
    "intranetIP": MessageLookupByLibrary.simpleMessage("Внутренний IP"),
    "invalidBackupFile": MessageLookupByLibrary.simpleMessage(
      "Недопустимый файл резервной копии",
    ),
    "invalidCidrContent": MessageLookupByLibrary.simpleMessage(
      "Введите диапазон IP в формате CIDR, например 192.168.0.0/16",
    ),
    "invalidDscpContent": MessageLookupByLibrary.simpleMessage(
      "Метка DSCP не может превышать 63",
    ),
    "invalidHostContent": MessageLookupByLibrary.simpleMessage(
      "Введите домен или IP-адрес",
    ),
    "invalidIconSet": MessageLookupByLibrary.simpleMessage(
      "Это не набор значков",
    ),
    "invalidLinkTip": MessageLookupByLibrary.simpleMessage(
      "Это не ссылка на подписку и не ссылка на прокси",
    ),
    "invalidListenContent": MessageLookupByLibrary.simpleMessage(
      "Введите адрес и порт, например 0.0.0.0:1053",
    ),
    "invalidNetworkContent": MessageLookupByLibrary.simpleMessage(
      "Поддерживаются только tcp и udp",
    ),
    "invalidPolicy": m43,
    "invalidPortRangeContent": MessageLookupByLibrary.simpleMessage(
      "Введите порт или диапазон, например 443 или 8000-9000",
    ),
    "invalidProfileQrcode": MessageLookupByLibrary.simpleMessage(
      "Этот QR-код не содержит ссылку на профиль",
    ),
    "invalidProxy": m44,
    "invalidProxyProvider": m45,
    "invalidRangeContent": MessageLookupByLibrary.simpleMessage(
      "Введите числа или диапазоны, например 80 или 8000-9000, через /",
    ),
    "invalidRuleSet": m46,
    "invalidSubRule": m47,
    "ipAddress": MessageLookupByLibrary.simpleMessage("IP-адрес"),
    "ipAsn": MessageLookupByLibrary.simpleMessage("ASN"),
    "ipFlagAbuser": MessageLookupByLibrary.simpleMessage("Злоупотребления"),
    "ipFlagProxy": MessageLookupByLibrary.simpleMessage("Прокси"),
    "ipFlagTor": MessageLookupByLibrary.simpleMessage("Tor"),
    "ipFlagVpn": MessageLookupByLibrary.simpleMessage("VPN"),
    "ipFlags": MessageLookupByLibrary.simpleMessage("Метки"),
    "ipOrganization": MessageLookupByLibrary.simpleMessage("Организация"),
    "ipQualityFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось определить тип IP",
    ),
    "ipQualityGood": MessageLookupByLibrary.simpleMessage("Хороший"),
    "ipQualityLevel": MessageLookupByLibrary.simpleMessage("Уровень"),
    "ipQualityNormal": MessageLookupByLibrary.simpleMessage("Обычный"),
    "ipQualityRetry": MessageLookupByLibrary.simpleMessage("Проверить снова"),
    "ipQualityRisky": MessageLookupByLibrary.simpleMessage("Рискованный"),
    "ipQualityShort": MessageLookupByLibrary.simpleMessage("Качество"),
    "ipQualitySource": MessageLookupByLibrary.simpleMessage("Источник ответа"),
    "ipQualitySources": MessageLookupByLibrary.simpleMessage("Источники"),
    "ipSourceIpMismatch": MessageLookupByLibrary.simpleMessage(
      "Другой исходящий IP",
    ),
    "ipSourceNoType": MessageLookupByLibrary.simpleMessage("Тип не определён"),
    "ipSourceRateLimited": MessageLookupByLibrary.simpleMessage(
      "Лимит запросов",
    ),
    "ipType": MessageLookupByLibrary.simpleMessage("Тип"),
    "ipTypeBusiness": MessageLookupByLibrary.simpleMessage("Бизнес"),
    "ipTypeHosting": MessageLookupByLibrary.simpleMessage("Дата-центр"),
    "ipTypeMobile": MessageLookupByLibrary.simpleMessage("Мобильная сеть"),
    "ipTypeResidential": MessageLookupByLibrary.simpleMessage("Домашний"),
    "ipTypeUnknown": MessageLookupByLibrary.simpleMessage("Тип неизвестен"),
    "ipVersion": MessageLookupByLibrary.simpleMessage("Версия IP"),
    "ipv6Desc": MessageLookupByLibrary.simpleMessage(
      "Трафик IPv6 принимается, только когда IPv6 включён.",
    ),
    "ipv6InboundDesc": MessageLookupByLibrary.simpleMessage(
      "При включённом IPv6 VPN принимает входящий IPv6.",
    ),
    "ipv6Timeout": MessageLookupByLibrary.simpleMessage("Тайм-аут IPv6 (мс)"),
    "itemsCount": m48,
    "ja": MessageLookupByLibrary.simpleMessage("Японский"),
    "justNow": MessageLookupByLibrary.simpleMessage("Только что"),
    "keepAliveIdle": MessageLookupByLibrary.simpleMessage(
      "Простой TCP keep-alive",
    ),
    "keepAliveIntervalDesc": MessageLookupByLibrary.simpleMessage(
      "Интервал TCP keep-alive",
    ),
    "key": MessageLookupByLibrary.simpleMessage("Ключ"),
    "ko": MessageLookupByLibrary.simpleMessage("Корейский"),
    "label": MessageLookupByLibrary.simpleMessage("Метка"),
    "language": MessageLookupByLibrary.simpleMessage("Язык"),
    "large": MessageLookupByLibrary.simpleMessage("Крупный"),
    "last7Days": MessageLookupByLibrary.simpleMessage("Последние 7 дней"),
    "lastUpdated": MessageLookupByLibrary.simpleMessage("Последнее обновление"),
    "launchInterrupted": MessageLookupByLibrary.simpleMessage(
      "Запуск не завершён",
    ),
    "launchInterruptedTip": MessageLookupByLibrary.simpleMessage(
      "В прошлый раз приложение неожиданно завершилось во время запуска. Автоматическая настройка для этого запуска пропущена; вы можете запустить её вручную.",
    ),
    "layout": MessageLookupByLibrary.simpleMessage("Макет"),
    "leakCheck": MessageLookupByLibrary.simpleMessage("Проверка утечек"),
    "light": MessageLookupByLibrary.simpleMessage("Светлая"),
    "lineIssueTip": m49,
    "lineWrap": MessageLookupByLibrary.simpleMessage("Перенос строк"),
    "link": MessageLookupByLibrary.simpleMessage("Ссылка"),
    "linkDesc": MessageLookupByLibrary.simpleMessage(
      "Получить профиль по ссылке на подписку или на прокси",
    ),
    "liquidGlass": MessageLookupByLibrary.simpleMessage("Жидкое стекло"),
    "list": MessageLookupByLibrary.simpleMessage("Список"),
    "listen": MessageLookupByLibrary.simpleMessage("Прослушивание"),
    "listenRoutingMark": MessageLookupByLibrary.simpleMessage(
      "Метка маршрутизации",
    ),
    "listenRoutingMarkDesc": MessageLookupByLibrary.simpleMessage(
      "Метка маршрутизации действует только в Linux.",
    ),
    "liveConnections": MessageLookupByLibrary.simpleMessage(
      "Активные соединения",
    ),
    "loading": MessageLookupByLibrary.simpleMessage("Загрузка…"),
    "local": MessageLookupByLibrary.simpleMessage("Локально"),
    "localBackupDesc": MessageLookupByLibrary.simpleMessage(
      "Sokhranyaet vse tekushchiye dannykh Skyward.",
    ),
    "localImage": MessageLookupByLibrary.simpleMessage("Локальное изображение"),
    "localNetwork": MessageLookupByLibrary.simpleMessage("LAN-прокси"),
    "localNetworkDeniedTip": MessageLookupByLibrary.simpleMessage(
      "Доступ к локальной сети запрещён: используется стек gvisor, локальная сеть недоступна.",
    ),
    "localNetworkDesc": MessageLookupByLibrary.simpleMessage(
      "Если выключено, адреса локальной сети, loopback и multicast не проходят через виртуальный интерфейс.",
    ),
    "localProxies": MessageLookupByLibrary.simpleMessage("Локальные прокси"),
    "localStorage": MessageLookupByLibrary.simpleMessage(
      "Lokal\'noye khranilishche",
    ),
    "locationPermission": MessageLookupByLibrary.simpleMessage(
      "Разрешение на геолокацию",
    ),
    "locationPermissionDeniedMessage": MessageLookupByLibrary.simpleMessage(
      "Разрешение на геолокацию отклонено, поэтому невозможно получить имя текущей сети Wi-Fi. Включите разрешение на геолокацию вручную в системных настройках.",
    ),
    "locationPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "По требованию системы для получения имени сети Wi-Fi необходимо разрешение на геолокацию. На Android выберите «Разрешить всегда», иначе имя сети Wi-Fi нельзя получить, пока приложение в фоне.",
    ),
    "locationPermissionGuide": m50,
    "locationPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "Требуется разрешение на геолокацию",
    ),
    "log": MessageLookupByLibrary.simpleMessage("Лог"),
    "logLevel": MessageLookupByLibrary.simpleMessage("Уровень логов"),
    "logcat": MessageLookupByLibrary.simpleMessage("Захват логов"),
    "logcatDesc": MessageLookupByLibrary.simpleMessage(
      "При отключении захвата логов раздел логов скрывается.",
    ),
    "logs": MessageLookupByLibrary.simpleMessage("Логи"),
    "logsAndDiagnostics": MessageLookupByLibrary.simpleMessage(
      "Логи и диагностика",
    ),
    "logsTest": MessageLookupByLibrary.simpleMessage("Тест логов"),
    "loopback": MessageLookupByLibrary.simpleMessage(
      "Снятие ограничения loopback для UWP",
    ),
    "loose": MessageLookupByLibrary.simpleMessage("Свободный"),
    "manageYourData": MessageLookupByLibrary.simpleMessage(
      "Upravlyayte dannymi Skyward",
    ),
    "matchCase": MessageLookupByLibrary.simpleMessage("Учитывать регистр"),
    "matchSourceIp": MessageLookupByLibrary.simpleMessage(
      "Сопоставлять IP источника",
    ),
    "matchTarget": MessageLookupByLibrary.simpleMessage("MATCH-TARGET"),
    "maxFailedTimes": MessageLookupByLibrary.simpleMessage(
      "Макс. число неудач",
    ),
    "maxLengthTip": m51,
    "maximize": MessageLookupByLibrary.simpleMessage("Развернуть"),
    "memoryAppResident": MessageLookupByLibrary.simpleMessage(
      "Резидентная память",
    ),
    "memoryAppShared": MessageLookupByLibrary.simpleMessage(
      "Приложение и общая",
    ),
    "memoryCoreBudget": MessageLookupByLibrary.simpleMessage("Лимит ядра"),
    "memoryCoreHeapIdle": MessageLookupByLibrary.simpleMessage(
      "Свободная куча",
    ),
    "memoryCoreHeapInuse": MessageLookupByLibrary.simpleMessage(
      "Используемая куча",
    ),
    "memoryCoreNotRunning": MessageLookupByLibrary.simpleMessage(
      "Ядро не запущено",
    ),
    "memoryCoreRuntime": MessageLookupByLibrary.simpleMessage(
      "Накладные расходы среды",
    ),
    "memoryCoreStack": MessageLookupByLibrary.simpleMessage("Стеки горутин"),
    "memoryEstimateDesc": MessageLookupByLibrary.simpleMessage(
      "Оценка по резидентной памяти процессов; может отличаться от данных системы.",
    ),
    "memoryEstimateSharedDesc": MessageLookupByLibrary.simpleMessage(
      "Ядро работает в процессе приложения. Его доля оценивается по статистике среды выполнения, остальное относится к приложению и общей памяти.",
    ),
    "memoryInfo": MessageLookupByLibrary.simpleMessage("Память"),
    "memoryInfoDesc": MessageLookupByLibrary.simpleMessage(
      "Память приложения и ядра",
    ),
    "memoryReleased": MessageLookupByLibrary.simpleMessage(
      "Память освобождена",
    ),
    "memoryReleasedSize": m52,
    "messageTest": MessageLookupByLibrary.simpleMessage("Тест сообщения"),
    "messageTestTip": MessageLookupByLibrary.simpleMessage("Это сообщение."),
    "mine": MessageLookupByLibrary.simpleMessage("Мой"),
    "minimize": MessageLookupByLibrary.simpleMessage("Свернуть"),
    "minimizeOnExit": MessageLookupByLibrary.simpleMessage(
      "Сворачивать при выходе",
    ),
    "minutes": MessageLookupByLibrary.simpleMessage("минут"),
    "minutesAgo": m53,
    "minutesAgoShort": m54,
    "mixedPort": MessageLookupByLibrary.simpleMessage("Смешанный порт"),
    "mode": MessageLookupByLibrary.simpleMessage("Режим"),
    "monochromeIcon": MessageLookupByLibrary.simpleMessage(
      "Монохромный значок",
    ),
    "monochromeScheme": MessageLookupByLibrary.simpleMessage("Монохром"),
    "month": MessageLookupByLibrary.simpleMessage("Месяц"),
    "monthsAgo": m55,
    "monthsAgoShort": m56,
    "more": MessageLookupByLibrary.simpleMessage("Ещё"),
    "moreThemeSettings": MessageLookupByLibrary.simpleMessage(
      "Дополнительные настройки темы",
    ),
    "motionSection": MessageLookupByLibrary.simpleMessage("Анимация"),
    "mtuFarAboveHint": MessageLookupByLibrary.simpleMessage(
      "Текущее значение намного выше обычного 1500 — возможны обрывы связи и подвисания.",
    ),
    "mtuRangeHint": MessageLookupByLibrary.simpleMessage("Suggested 1280–1500"),
    "name": MessageLookupByLibrary.simpleMessage("Название"),
    "navigationBarStyle": MessageLookupByLibrary.simpleMessage("Нижняя панель"),
    "navigationSection": MessageLookupByLibrary.simpleMessage("Навигация"),
    "network": MessageLookupByLibrary.simpleMessage("Сеть"),
    "networkAccessDeniedError": m57,
    "networkBadResponseError": m58,
    "networkCancelledError": MessageLookupByLibrary.simpleMessage(
      "Запрос отменён",
    ),
    "networkConnectionError": MessageLookupByLibrary.simpleMessage(
      "Не удалось подключиться к серверу. Проверьте подключение к сети или настройки прокси",
    ),
    "networkControl": MessageLookupByLibrary.simpleMessage("Управление сетью"),
    "networkHostLookupError": MessageLookupByLibrary.simpleMessage(
      "Не удалось определить адрес сервера. Проверьте правильность URL и работу DNS",
    ),
    "networkName": MessageLookupByLibrary.simpleMessage("Имя сети"),
    "networkNotFoundError": m59,
    "networkOverview": MessageLookupByLibrary.simpleMessage("Обзор сети"),
    "networkRateLimitedError": MessageLookupByLibrary.simpleMessage(
      "Слишком много запросов (HTTP 429). Подождите немного и повторите попытку",
    ),
    "networkRequestFailed": m60,
    "networkSecret": MessageLookupByLibrary.simpleMessage("Секрет сети"),
    "networkServerError": m61,
    "networkSpeed": MessageLookupByLibrary.simpleMessage("Скорость сети"),
    "networkTakeover": MessageLookupByLibrary.simpleMessage("Перехват трафика"),
    "networkTimeoutError": MessageLookupByLibrary.simpleMessage(
      "Время ожидания запроса истекло. Проверьте сеть или прокси и повторите попытку",
    ),
    "networkTlsError": MessageLookupByLibrary.simpleMessage(
      "Не удалось установить защищённое соединение. Сертификат сервера может быть недействителен, или соединение перехватывается",
    ),
    "networkType": MessageLookupByLibrary.simpleMessage("Тип сети"),
    "nextMatch": MessageLookupByLibrary.simpleMessage("Следующее совпадение"),
    "nextPeriod": MessageLookupByLibrary.simpleMessage("Вперёд"),
    "no": MessageLookupByLibrary.simpleMessage("Нет"),
    "noBackupRecords": MessageLookupByLibrary.simpleMessage(
      "Zapisey kopiy poka net",
    ),
    "noBackupRecordsDesc": MessageLookupByLibrary.simpleMessage(
      "Zapisi poyavyatsya zdes\' posle sozdaniya kopii.",
    ),
    "noData": MessageLookupByLibrary.simpleMessage("Нет данных"),
    "noInfo": MessageLookupByLibrary.simpleMessage("Нет информации"),
    "noLongerRemind": MessageLookupByLibrary.simpleMessage(
      "Больше не напоминать",
    ),
    "noNetwork": MessageLookupByLibrary.simpleMessage("Нет сети"),
    "noNetworkApp": MessageLookupByLibrary.simpleMessage("Приложения без сети"),
    "noResolve": MessageLookupByLibrary.simpleMessage("Не разрешать IP"),
    "noResolveHostname": MessageLookupByLibrary.simpleMessage(
      "Не разрешать имя хоста",
    ),
    "noSearchResults": MessageLookupByLibrary.simpleMessage(
      "Ничего не найдено",
    ),
    "nodes": MessageLookupByLibrary.simpleMessage("Узлы"),
    "nonTextProviderFile": MessageLookupByLibrary.simpleMessage(
      "Этот внешний ресурс не является текстовым файлом",
    ),
    "none": MessageLookupByLibrary.simpleMessage("Нет"),
    "notRunning": MessageLookupByLibrary.simpleMessage("Не запущено"),
    "notSelectedTip": MessageLookupByLibrary.simpleMessage(
      "Текущую группу прокси нельзя выбрать",
    ),
    "ntpInterval": MessageLookupByLibrary.simpleMessage(
      "Интервал синхронизации (минуты)",
    ),
    "ntpStatusDesc": MessageLookupByLibrary.simpleMessage(
      "NTP берёт время с NTP-сервера, а не из системных часов.",
    ),
    "nullProfileDesc": MessageLookupByLibrary.simpleMessage(
      "Добавьте профиль, чтобы начать",
    ),
    "nullTip": m62,
    "numberRangeTip": m63,
    "numberTip": m64,
    "obfs": MessageLookupByLibrary.simpleMessage("Обфускация"),
    "obfsHost": MessageLookupByLibrary.simpleMessage("Хост обфускации"),
    "obfsMode": MessageLookupByLibrary.simpleMessage("Режим обфускации"),
    "obfsParam": MessageLookupByLibrary.simpleMessage("Параметр обфускации"),
    "obfsPassword": MessageLookupByLibrary.simpleMessage("Пароль обфускации"),
    "onDemand": MessageLookupByLibrary.simpleMessage("По условию"),
    "onDemandDesc": MessageLookupByLibrary.simpleMessage(
      "«По условию» приостанавливает прокси в исключённых сетях Wi-Fi.",
    ),
    "onlyStatisticsProxy": MessageLookupByLibrary.simpleMessage(
      "Учитывать только трафик прокси",
    ),
    "optional": MessageLookupByLibrary.simpleMessage("Необязательно"),
    "options": MessageLookupByLibrary.simpleMessage("Опции"),
    "other": MessageLookupByLibrary.simpleMessage("Другое"),
    "otherContributors": MessageLookupByLibrary.simpleMessage(
      "Другие участники",
    ),
    "outbound": MessageLookupByLibrary.simpleMessage("Исходящие"),
    "outboundExit": MessageLookupByLibrary.simpleMessage("Выход"),
    "outboundIp": MessageLookupByLibrary.simpleMessage("Исходящий IP"),
    "outboundMode": MessageLookupByLibrary.simpleMessage(
      "Режим исходящего трафика",
    ),
    "overrideDestination": MessageLookupByLibrary.simpleMessage(
      "Подменять адрес назначения",
    ),
    "overrideDestinationDesc": MessageLookupByLibrary.simpleMessage(
      "«Подменять адрес назначения» подключается к обнаруженному домену вместо исходного адреса.",
    ),
    "overrideEntries": MessageLookupByLibrary.simpleMessage(
      "Переопределяемые параметры",
    ),
    "pagesLabel": MessageLookupByLibrary.simpleMessage("Страницы"),
    "parsePureIp": MessageLookupByLibrary.simpleMessage("Разбирать чистые IP"),
    "parsePureIpDesc": MessageLookupByLibrary.simpleMessage(
      "«Разбирать чистые IP» анализирует соединения, у которых есть только IP-адрес.",
    ),
    "password": MessageLookupByLibrary.simpleMessage("Пароль"),
    "paste": MessageLookupByLibrary.simpleMessage("Вставить"),
    "pasteDesc": MessageLookupByLibrary.simpleMessage(
      "Вставить ссылку подписки из буфера обмена",
    ),
    "peers": MessageLookupByLibrary.simpleMessage("Пиры"),
    "perApp": MessageLookupByLibrary.simpleMessage("По приложениям"),
    "perAppDesc": MessageLookupByLibrary.simpleMessage(
      "Выберите, какие приложения используют прокси.",
    ),
    "pickFromAlbum": MessageLookupByLibrary.simpleMessage("Выбрать из галереи"),
    "pinWindow": MessageLookupByLibrary.simpleMessage(
      "Закрепить поверх всех окон",
    ),
    "pleaseBindWebDAV": MessageLookupByLibrary.simpleMessage(
      "Привяжите WebDAV",
    ),
    "pleaseEnterScriptName": MessageLookupByLibrary.simpleMessage(
      "Введите название скрипта",
    ),
    "pleaseUploadValidQrcode": MessageLookupByLibrary.simpleMessage(
      "Загрузите корректный QR-код",
    ),
    "plugin": MessageLookupByLibrary.simpleMessage("Плагин"),
    "pluginCipher": MessageLookupByLibrary.simpleMessage("Шифр плагина"),
    "pluginHost": MessageLookupByLibrary.simpleMessage("Хост плагина"),
    "pluginMode": MessageLookupByLibrary.simpleMessage("Режим плагина"),
    "pluginPassword": MessageLookupByLibrary.simpleMessage("Пароль плагина"),
    "pluginPath": MessageLookupByLibrary.simpleMessage("Путь плагина"),
    "pluginUsername": MessageLookupByLibrary.simpleMessage(
      "Имя пользователя плагина",
    ),
    "port": MessageLookupByLibrary.simpleMessage("Порт"),
    "portConflictTip": MessageLookupByLibrary.simpleMessage(
      "Введите другой порт",
    ),
    "portHopping": MessageLookupByLibrary.simpleMessage("Перескок портов"),
    "portTip": m65,
    "portValue": m66,
    "ports": MessageLookupByLibrary.simpleMessage("Порты"),
    "preSharedKey": MessageLookupByLibrary.simpleMessage("Общий ключ"),
    "preferences": MessageLookupByLibrary.simpleMessage("Настройки"),
    "preferred": MessageLookupByLibrary.simpleMessage("Предпочтительный"),
    "prerequisites": MessageLookupByLibrary.simpleMessage(
      "Предварительные условия",
    ),
    "pressKeyboard": MessageLookupByLibrary.simpleMessage(
      "Нажмите сочетание клавиш",
    ),
    "preview": MessageLookupByLibrary.simpleMessage("Предпросмотр"),
    "previousMatch": MessageLookupByLibrary.simpleMessage(
      "Предыдущее совпадение",
    ),
    "previousPeriod": MessageLookupByLibrary.simpleMessage("Назад"),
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
    "privateKey": MessageLookupByLibrary.simpleMessage("Закрытый ключ"),
    "privateKeyPassphrase": MessageLookupByLibrary.simpleMessage(
      "Пароль закрытого ключа",
    ),
    "process": MessageLookupByLibrary.simpleMessage("Процесс"),
    "profile": MessageLookupByLibrary.simpleMessage("Профиль"),
    "profileAutoUpdateIntervalInvalidValidationDesc":
        MessageLookupByLibrary.simpleMessage("Введите корректный интервал"),
    "profileAutoUpdateIntervalNullValidationDesc":
        MessageLookupByLibrary.simpleMessage("Введите интервал автообновления"),
    "profileDaysLeft": m67,
    "profileDnsSettingsDesc": MessageLookupByLibrary.simpleMessage(
      "Действует только для этого профиля и имеет приоритет над переопределениями DNS в настройках сети.",
    ),
    "profileExpiresIn": m68,
    "profileHasUpdate": MessageLookupByLibrary.simpleMessage(
      "Профиль изменён. Отключить автообновление?",
    ),
    "profileNameNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Введите название профиля",
    ),
    "profileSettingsDesc": MessageLookupByLibrary.simpleMessage(
      "Действует только для этого профиля; не добавленные параметры используют значения по умолчанию.",
    ),
    "profileTunSettingsDesc": MessageLookupByLibrary.simpleMessage(
      "Действует только для этого профиля и имеет приоритет над переопределяемыми параметрами TUN в настройках сети.",
    ),
    "profileUpdatedAt": m69,
    "profileUrlInvalidValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Введите корректный URL профиля",
    ),
    "profileUrlNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Введите URL профиля",
    ),
    "profiles": MessageLookupByLibrary.simpleMessage("Профили"),
    "profilesSort": MessageLookupByLibrary.simpleMessage("Сортировка профилей"),
    "project": MessageLookupByLibrary.simpleMessage("Проект"),
    "protocol": MessageLookupByLibrary.simpleMessage("Протокол"),
    "protocolParam": MessageLookupByLibrary.simpleMessage("Параметр протокола"),
    "protocolVersion": MessageLookupByLibrary.simpleMessage("Версия протокола"),
    "providerInUse": m70,
    "providerUrlTip": MessageLookupByLibrary.simpleMessage(
      "Поддерживаются только удалённые ресурсы",
    ),
    "providers": MessageLookupByLibrary.simpleMessage("Внешние ресурсы"),
    "proxies": MessageLookupByLibrary.simpleMessage("Прокси"),
    "proxiesCount": m71,
    "proxiesProfileLabel": m72,
    "proxiesRemovedTip": m73,
    "proxiesReplacedTip": m74,
    "proxyChains": MessageLookupByLibrary.simpleMessage("Цепочка прокси"),
    "proxyGroup": MessageLookupByLibrary.simpleMessage("Группа прокси"),
    "proxyGroupEmpty": MessageLookupByLibrary.simpleMessage(
      "Группа прокси пуста",
    ),
    "proxyGroupInUse": m75,
    "proxyGroupsAfterStart": MessageLookupByLibrary.simpleMessage(
      "Группы появятся здесь после запуска ядра",
    ),
    "proxyGroupsCount": m76,
    "proxyProviders": MessageLookupByLibrary.simpleMessage("Провайдеры прокси"),
    "proxyShare": m77,
    "proxyType": MessageLookupByLibrary.simpleMessage("Тип прокси"),
    "pruneCache": MessageLookupByLibrary.simpleMessage("Очистить кэш"),
    "publicKey": MessageLookupByLibrary.simpleMessage("Открытый ключ"),
    "pureBlack": MessageLookupByLibrary.simpleMessage("Чисто чёрный"),
    "pureBlackMode": MessageLookupByLibrary.simpleMessage("Чисто чёрный режим"),
    "qrcode": MessageLookupByLibrary.simpleMessage("QR-код"),
    "qrcodeDesc": MessageLookupByLibrary.simpleMessage(
      "Сканируйте QR-код, чтобы получить профиль",
    ),
    "qrcodeTooLongTip": MessageLookupByLibrary.simpleMessage(
      "Ссылка слишком длинная для QR-кода. Используйте «Копировать ссылку».",
    ),
    "quickActions": MessageLookupByLibrary.simpleMessage("Быстрые действия"),
    "quickEdit": MessageLookupByLibrary.simpleMessage("Быстрое редактирование"),
    "rankDetail": m78,
    "rcxActiveScriptedGroups": MessageLookupByLibrary.simpleMessage(
      "Активные скриптуемые группы",
    ),
    "rcxAddGroup": MessageLookupByLibrary.simpleMessage("Добавить группу"),
    "rcxAddKind": MessageLookupByLibrary.simpleMessage("Добавить тип сети"),
    "rcxAddTag": MessageLookupByLibrary.simpleMessage("Добавить тег"),
    "rcxAdvanced": MessageLookupByLibrary.simpleMessage("Дополнительно"),
    "rcxAllGroups": MessageLookupByLibrary.simpleMessage("Все группы"),
    "rcxAnyServer": MessageLookupByLibrary.simpleMessage("Любой"),
    "rcxBackToAuto": MessageLookupByLibrary.simpleMessage("Вернуть авто"),
    "rcxBalanced": MessageLookupByLibrary.simpleMessage("Сбалансированно"),
    "rcxBasedOn": MessageLookupByLibrary.simpleMessage("Основан на"),
    "rcxBehaviour": MessageLookupByLibrary.simpleMessage("Поведение"),
    "rcxBringChanges": MessageLookupByLibrary.simpleMessage(
      "Перенести изменения",
    ),
    "rcxBringChangesHint": MessageLookupByLibrary.simpleMessage(
      "Ваши правки останутся как есть",
    ),
    "rcxChangeServer": MessageLookupByLibrary.simpleMessage("Сменить сервер"),
    "rcxChangeTo": MessageLookupByLibrary.simpleMessage("Выбирать из"),
    "rcxCheckDifferent": m79,
    "rcxCheckGroup": MessageLookupByLibrary.simpleMessage("Группа"),
    "rcxCheckNone": MessageLookupByLibrary.simpleMessage("Не найдёт сервер"),
    "rcxCheckOn": m80,
    "rcxCheckOpen": MessageLookupByLibrary.simpleMessage(
      "открывает заблокированное",
    ),
    "rcxCheckSame": m81,
    "rcxChecks": MessageLookupByLibrary.simpleMessage("Частота проверок"),
    "rcxCondAdd": MessageLookupByLibrary.simpleMessage("Добавить условие"),
    "rcxCondAll": MessageLookupByLibrary.simpleMessage("Все условия"),
    "rcxCondAlways": MessageLookupByLibrary.simpleMessage("Всегда"),
    "rcxCondAny": MessageLookupByLibrary.simpleMessage("Любое условие"),
    "rcxCondAnyServer": MessageLookupByLibrary.simpleMessage("Любой сервер"),
    "rcxCondAtLeast": MessageLookupByLibrary.simpleMessage("не меньше"),
    "rcxCondAtMost": MessageLookupByLibrary.simpleMessage("не больше"),
    "rcxCondClause": m82,
    "rcxCondCountry": MessageLookupByLibrary.simpleMessage("Страна"),
    "rcxCondField": MessageLookupByLibrary.simpleMessage("Поле"),
    "rcxCondIgnoreCase": MessageLookupByLibrary.simpleMessage(
      "Без учёта регистра",
    ),
    "rcxCondLess": MessageLookupByLibrary.simpleMessage("меньше"),
    "rcxCondMatch": MessageLookupByLibrary.simpleMessage("Совпадение"),
    "rcxCondMore": MessageLookupByLibrary.simpleMessage("больше"),
    "rcxCondNoNames": MessageLookupByLibrary.simpleMessage("Не заданы"),
    "rcxCondNotPrefix": MessageLookupByLibrary.simpleMessage("не"),
    "rcxCondOp": MessageLookupByLibrary.simpleMessage("Оператор"),
    "rcxCondPattern": MessageLookupByLibrary.simpleMessage("Шаблон"),
    "rcxCondText": MessageLookupByLibrary.simpleMessage("Как текст"),
    "rcxCondTooComplex": MessageLookupByLibrary.simpleMessage(
      "Условие содержит вложенные группы, поэтому правится как текст.",
    ),
    "rcxCondValue": MessageLookupByLibrary.simpleMessage("Значение"),
    "rcxCondValues": MessageLookupByLibrary.simpleMessage(
      "Значения через запятую",
    ),
    "rcxConsentAllow": MessageLookupByLibrary.simpleMessage("Разрешить"),
    "rcxConsentAsk": m83,
    "rcxConsentHint": MessageLookupByLibrary.simpleMessage(
      "Пока вы не разрешите, группа работает с поведением «Простой». Сайты открываются только через ваши серверы или для проверки сети.",
    ),
    "rcxConsentTitle": MessageLookupByLibrary.simpleMessage("Нужно разрешение"),
    "rcxContacts": MessageLookupByLibrary.simpleMessage("Обращения к сайтам"),
    "rcxContactsHint": MessageLookupByLibrary.simpleMessage(
      "Сторонние сайты не принадлежат ни вашему провайдеру, ни встроенным поведениям.",
    ),
    "rcxControl": MessageLookupByLibrary.simpleMessage("Управление"),
    "rcxCountryAll": MessageLookupByLibrary.simpleMessage("Все страны"),
    "rcxCountryOnServers": MessageLookupByLibrary.simpleMessage(
      "На ваших серверах",
    ),
    "rcxCountryPickMany": MessageLookupByLibrary.simpleMessage(
      "Выберите страны",
    ),
    "rcxCountryPickOne": MessageLookupByLibrary.simpleMessage(
      "Выберите страну",
    ),
    "rcxCountryServers": m84,
    "rcxCountryVerified": MessageLookupByLibrary.simpleMessage("проверено"),
    "rcxDeleteProfile": m85,
    "rcxDetails": MessageLookupByLibrary.simpleMessage("Подробности"),
    "rcxDirectSplit": MessageLookupByLibrary.simpleMessage(
      "Прямые сайты через эту группу",
    ),
    "rcxDirectSplitActive": MessageLookupByLibrary.simpleMessage(
      "Включено сейчас",
    ),
    "rcxDirectSplitHint": MessageLookupByLibrary.simpleMessage(
      "Если сайты, которые правила отправляют напрямую, перестанут открываться, они пойдут через эту группу. Локальные адреса всегда остаются прямыми.",
    ),
    "rcxDirectSplitStandby": MessageLookupByLibrary.simpleMessage(
      "Ждёт: прямые сайты пока открываются",
    ),
    "rcxDuplicate": MessageLookupByLibrary.simpleMessage("Изменить копию"),
    "rcxEnergyEco": MessageLookupByLibrary.simpleMessage("Экономно"),
    "rcxEnergyPrecise": MessageLookupByLibrary.simpleMessage("Точно"),
    "rcxEnergyToday": m86,
    "rcxExcept": m87,
    "rcxExcludedByProfile": MessageLookupByLibrary.simpleMessage(
      "Исключён поведением",
    ),
    "rcxExcludedCooldown": MessageLookupByLibrary.simpleMessage(
      "Пропущен после «Сменить сервер»",
    ),
    "rcxExcludedNoMatch": MessageLookupByLibrary.simpleMessage(
      "Не входит в список",
    ),
    "rcxExcludedNoTier": MessageLookupByLibrary.simpleMessage(
      "Не подходит ни под одно предпочтение",
    ),
    "rcxExcludedPending": MessageLookupByLibrary.simpleMessage(
      "Ещё не проверен",
    ),
    "rcxExcludedUnroutable": MessageLookupByLibrary.simpleMessage("Не сервер"),
    "rcxExit": m88,
    "rcxExport": MessageLookupByLibrary.simpleMessage("Экспорт"),
    "rcxFeelCalm": MessageLookupByLibrary.simpleMessage("Редко"),
    "rcxFeelEager": MessageLookupByLibrary.simpleMessage("Часто"),
    "rcxFieldAlive": MessageLookupByLibrary.simpleMessage("Работает"),
    "rcxFieldCurrent": MessageLookupByLibrary.simpleMessage("Используется"),
    "rcxFieldDead": MessageLookupByLibrary.simpleMessage("Не работает"),
    "rcxFieldDiag": MessageLookupByLibrary.simpleMessage("Диагностика сети"),
    "rcxFieldEntry": MessageLookupByLibrary.simpleMessage("Страна входа"),
    "rcxFieldExit": MessageLookupByLibrary.simpleMessage("Страна выхода"),
    "rcxFieldFails": MessageLookupByLibrary.simpleMessage(
      "Не проходит проверку",
    ),
    "rcxFieldKind": MessageLookupByLibrary.simpleMessage("Тип сети"),
    "rcxFieldLatency": MessageLookupByLibrary.simpleMessage("Задержка, мс"),
    "rcxFieldMeasured": MessageLookupByLibrary.simpleMessage("Измерено"),
    "rcxFieldMetered": MessageLookupByLibrary.simpleMessage("Лимитная сеть"),
    "rcxFieldName": MessageLookupByLibrary.simpleMessage("Имя"),
    "rcxFieldPasses": MessageLookupByLibrary.simpleMessage("Проходит проверку"),
    "rcxFieldPortal": MessageLookupByLibrary.simpleMessage("Страница входа"),
    "rcxFieldProvider": MessageLookupByLibrary.simpleMessage("Провайдер"),
    "rcxFieldServer": MessageLookupByLibrary.simpleMessage("Адрес сервера"),
    "rcxFieldTag": MessageLookupByLibrary.simpleMessage("Тег"),
    "rcxFieldTransport": MessageLookupByLibrary.simpleMessage(
      "Тип подключения",
    ),
    "rcxFieldType": MessageLookupByLibrary.simpleMessage("Протокол"),
    "rcxFieldUdp": MessageLookupByLibrary.simpleMessage("Поддерживает UDP"),
    "rcxFixedHint": MessageLookupByLibrary.simpleMessage(
      "Вся группа идёт через этот элемент без перебора серверов; выберите балансировщик или вложенную группу, чтобы отдать им весь трафик.",
    ),
    "rcxFixedOn": m89,
    "rcxFromScenario": m90,
    "rcxFromYours": MessageLookupByLibrary.simpleMessage(
      "Ваше для этой группы",
    ),
    "rcxGroupProfiles": MessageLookupByLibrary.simpleMessage("Поведения"),
    "rcxGroupProfilesHint": MessageLookupByLibrary.simpleMessage(
      "Как группа выбирает сервер. Нажмите на своё поведение, чтобы изменить его, на любое другое — чтобы изменить копию.",
    ),
    "rcxHealthAlive": MessageLookupByLibrary.simpleMessage("Работает"),
    "rcxHealthDead": MessageLookupByLibrary.simpleMessage("Не работает"),
    "rcxHealthStale": MessageLookupByLibrary.simpleMessage("Работал раньше"),
    "rcxHealthUnknown": MessageLookupByLibrary.simpleMessage("Не проверялся"),
    "rcxHistory": MessageLookupByLibrary.simpleMessage("История"),
    "rcxHistoryVersions": MessageLookupByLibrary.simpleMessage(
      "Прежние версии",
    ),
    "rcxHowToChoose": MessageLookupByLibrary.simpleMessage(
      "Как выбирать сервер",
    ),
    "rcxHubAuto": MessageLookupByLibrary.simpleMessage("Использовать сценарий"),
    "rcxHubBundle": MessageLookupByLibrary.simpleMessage("В этом файле"),
    "rcxHubChange": MessageLookupByLibrary.simpleMessage("Выбрать сценарий"),
    "rcxHubCopyConfirm": MessageLookupByLibrary.simpleMessage("Изменить копию"),
    "rcxHubCopyMessage": m91,
    "rcxHubCopyTitle": MessageLookupByLibrary.simpleMessage("Изменить копию?"),
    "rcxHubDescriptionHint": MessageLookupByLibrary.simpleMessage(
      "Что делает этот сценарий",
    ),
    "rcxHubEverythingElse": MessageLookupByLibrary.simpleMessage(
      "Остальной трафик",
    ),
    "rcxHubGroupsEmpty": MessageLookupByLibrary.simpleMessage(
      "В этой подписке нет активных скриптуемых групп.",
    ),
    "rcxHubLibrary": MessageLookupByLibrary.simpleMessage(
      "Библиотека сценариев",
    ),
    "rcxHubNeedsCore": MessageLookupByLibrary.simpleMessage(
      "Запустите подключение, чтобы увидеть автомаршрутизацию",
    ),
    "rcxHubNetworks": MessageLookupByLibrary.simpleMessage("Типы сетей"),
    "rcxHubNoProfile": MessageLookupByLibrary.simpleMessage("Нет подписки"),
    "rcxHubNoProfileHint": MessageLookupByLibrary.simpleMessage(
      "Сначала добавьте подписку: автомаршрутизация работает с её группами.",
    ),
    "rcxHubOffHint": MessageLookupByLibrary.simpleMessage(
      "Сценарий может управлять маршрутами, группами прокси и режимом подключения для этой подписки.",
    ),
    "rcxHubOtherGroups": MessageLookupByLibrary.simpleMessage(
      "Группы в сценарии",
    ),
    "rcxHubOtherGroupsHint": MessageLookupByLibrary.simpleMessage(
      "Что этот сценарий делает с отдельными группами подписки.",
    ),
    "rcxHubRoutes": MessageLookupByLibrary.simpleMessage("Маршруты"),
    "rcxHubRoutesHint": MessageLookupByLibrary.simpleMessage(
      "Трафик идёт по первому подходящему маршруту сверху вниз, а остальное — через «Остальной трафик».",
    ),
    "rcxHubRoutesRuleOnly": m92,
    "rcxImportAdd": MessageLookupByLibrary.simpleMessage(
      "Добавить в библиотеку",
    ),
    "rcxImportNeedsCore": MessageLookupByLibrary.simpleMessage(
      "Запустите ядро приложения, чтобы проверить этот файл.",
    ),
    "rcxImportTitle": MessageLookupByLibrary.simpleMessage(
      "Импорт автомаршрутизации",
    ),
    "rcxImported": m93,
    "rcxJournalFailure": m94,
    "rcxJournalMode": m95,
    "rcxKindChecking": MessageLookupByLibrary.simpleMessage("проверяется"),
    "rcxKindGroupsHint": MessageLookupByLibrary.simpleMessage(
      "В этой сети они заменяют одноимённые группы сценария; остальные работают как во всех сетях.",
    ),
    "rcxKindName": MessageLookupByLibrary.simpleMessage("Название"),
    "rcxKindNameInvalid": MessageLookupByLibrary.simpleMessage(
      "Строчные латинские буквы, цифры и дефисы, до 24 символов",
    ),
    "rcxKindOpen": MessageLookupByLibrary.simpleMessage("открытый интернет"),
    "rcxKindPortal": MessageLookupByLibrary.simpleMessage("страница входа"),
    "rcxKindWhen": MessageLookupByLibrary.simpleMessage("Распознаётся, когда"),
    "rcxKindWhenHint": MessageLookupByLibrary.simpleMessage(
      "Типы проверяются сверху вниз; сеть получает первый подходящий.",
    ),
    "rcxKindWhitelist": MessageLookupByLibrary.simpleMessage(
      "только белые списки",
    ),
    "rcxLadderAdd": MessageLookupByLibrary.simpleMessage("Добавить шаг"),
    "rcxLadderAdvanced": MessageLookupByLibrary.simpleMessage(
      "Расширенное условие…",
    ),
    "rcxLadderAnyWorking": MessageLookupByLibrary.simpleMessage(
      "Любой рабочий сервер",
    ),
    "rcxLadderCountry": MessageLookupByLibrary.simpleMessage("Страна"),
    "rcxLadderEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Добавьте шаги, чтобы одни серверы были важнее других",
    ),
    "rcxLadderExceptCountries": MessageLookupByLibrary.simpleMessage(
      "Все, кроме этих стран",
    ),
    "rcxLadderFallThrough": MessageLookupByLibrary.simpleMessage(
      "если ни один не работает",
    ),
    "rcxLadderFits": m96,
    "rcxLadderInherited": MessageLookupByLibrary.simpleMessage(
      "Из поведения — измените шаг, чтобы задать свой порядок",
    ),
    "rcxLadderLastResortHint": MessageLookupByLibrary.simpleMessage(
      "Серверы запасного шага используются, только когда ни на одном другом шаге, даже ниже, нет рабочего сервера.",
    ),
    "rcxLadderLatency": m97,
    "rcxLadderLatencyUnder": MessageLookupByLibrary.simpleMessage(
      "Задержка меньше, мс",
    ),
    "rcxLadderNameContains": MessageLookupByLibrary.simpleMessage(
      "Название содержит",
    ),
    "rcxLadderNameHas": m98,
    "rcxLadderNot": m99,
    "rcxLadderOther": MessageLookupByLibrary.simpleMessage("Другие условия"),
    "rcxLadderProvider": m100,
    "rcxLadderServersIn": MessageLookupByLibrary.simpleMessage(
      "Серверы на этом шаге",
    ),
    "rcxLadderStep": m101,
    "rcxLadderTag": m102,
    "rcxLadderTitle": MessageLookupByLibrary.simpleMessage("Порядок серверов"),
    "rcxLadderUdp": MessageLookupByLibrary.simpleMessage("UDP"),
    "rcxLastResort": MessageLookupByLibrary.simpleMessage("Запасной вариант"),
    "rcxLevel": MessageLookupByLibrary.simpleMessage("Сложность"),
    "rcxLevelAdvanced": MessageLookupByLibrary.simpleMessage("Продвинутый"),
    "rcxLevelSimple": MessageLookupByLibrary.simpleMessage("Простой"),
    "rcxLine": m103,
    "rcxLintCheckUnused": m104,
    "rcxLintConsent": m105,
    "rcxLintGroupMissing": m106,
    "rcxLintPoolEmpty": m107,
    "rcxLintTagUnused": m108,
    "rcxLintTierEmpty": m109,
    "rcxLintTierUnreachable": m110,
    "rcxMainGroup": MessageLookupByLibrary.simpleMessage("Остальной трафик"),
    "rcxMakeSmart": MessageLookupByLibrary.simpleMessage(
      "Включить выбор по скрипту",
    ),
    "rcxMakeSmartHint": MessageLookupByLibrary.simpleMessage(
      "Поведение определяет, как эта группа выбирает сервер.",
    ),
    "rcxManageHint": MessageLookupByLibrary.simpleMessage(
      "Управляйте поведениями в разделе «Инструменты» → «Расширенная конфигурация» → «Скриптуемые группы».",
    ),
    "rcxMatchAdd": MessageLookupByLibrary.simpleMessage("Добавить правило"),
    "rcxMatchAllServices": MessageLookupByLibrary.simpleMessage("Все сервисы"),
    "rcxMatchCidr": MessageLookupByLibrary.simpleMessage("Диапазон IP"),
    "rcxMatchCustom": MessageLookupByLibrary.simpleMessage("Свои правила"),
    "rcxMatchDomain": MessageLookupByLibrary.simpleMessage("Домен"),
    "rcxMatchGeoip": MessageLookupByLibrary.simpleMessage("Категория IP"),
    "rcxMatchGeosite": MessageLookupByLibrary.simpleMessage("Категория сайтов"),
    "rcxMatchHint": MessageLookupByLibrary.simpleMessage(
      "Домены, диапазоны IP, приложения или наборы правил, которые тоже идут этим маршрутом.",
    ),
    "rcxMatchInvalid": MessageLookupByLibrary.simpleMessage(
      "Неверное значение",
    ),
    "rcxMatchKeyword": MessageLookupByLibrary.simpleMessage("Слово в домене"),
    "rcxMatchMore": m111,
    "rcxMatchNoResolve": MessageLookupByLibrary.simpleMessage(
      "Не резолвить домены",
    ),
    "rcxMatchNone": MessageLookupByLibrary.simpleMessage("Трафик не выбран"),
    "rcxMatchProcess": MessageLookupByLibrary.simpleMessage("Приложение"),
    "rcxMatchRuleSet": MessageLookupByLibrary.simpleMessage("Набор правил"),
    "rcxMatchServices": MessageLookupByLibrary.simpleMessage("Сервисы"),
    "rcxMatchSuffix": MessageLookupByLibrary.simpleMessage("Домен и поддомены"),
    "rcxMatchType": MessageLookupByLibrary.simpleMessage("Тип"),
    "rcxMatchTypeHint": MessageLookupByLibrary.simpleMessage(
      "Суффикс домена охватывает и все поддомены.",
    ),
    "rcxMatchValue": MessageLookupByLibrary.simpleMessage("Значение"),
    "rcxMergeFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось перенести изменения",
    ),
    "rcxMerged": MessageLookupByLibrary.simpleMessage("Изменения перенесены"),
    "rcxMergedConflicts": m112,
    "rcxModeAuto": MessageLookupByLibrary.simpleMessage("Авто"),
    "rcxModeAutoHint": MessageLookupByLibrary.simpleMessage(
      "Выбирает лучший рабочий сервер по порядку серверов и переключается, когда он перестаёт работать.",
    ),
    "rcxModeBackToAuto": MessageLookupByLibrary.simpleMessage(
      "Вернуть режим сценарию",
    ),
    "rcxModeByScenario": MessageLookupByLibrary.simpleMessage(
      "Режим в этой сети задаёт сценарий",
    ),
    "rcxModeIs": m113,
    "rcxModeKeep": MessageLookupByLibrary.simpleMessage("Не менять"),
    "rcxModeManual": MessageLookupByLibrary.simpleMessage("Вручную"),
    "rcxModeManualHint": MessageLookupByLibrary.simpleMessage(
      "Группа использует сервер, который вы выбрали в разделе «Прокси».",
    ),
    "rcxModeManualNow": MessageLookupByLibrary.simpleMessage(
      "Режим выбран вручную; сценарий ждёт, пока вы не выберете «По сценарию»",
    ),
    "rcxModePinnedHint": m114,
    "rcxModeScenario": MessageLookupByLibrary.simpleMessage("По сценарию"),
    "rcxModeYours": MessageLookupByLibrary.simpleMessage(
      "В этой сети режим ваш",
    ),
    "rcxNeedsConsent": MessageLookupByLibrary.simpleMessage(
      "Нужно ваше разрешение",
    ),
    "rcxNetwork": m115,
    "rcxNewProfile": MessageLookupByLibrary.simpleMessage("Новое поведение"),
    "rcxNewScenario": MessageLookupByLibrary.simpleMessage("Новый сценарий"),
    "rcxOnThisNetwork": MessageLookupByLibrary.simpleMessage("В этой сети"),
    "rcxOnly": m116,
    "rcxOpFail": MessageLookupByLibrary.simpleMessage("не проходит"),
    "rcxOpIn": MessageLookupByLibrary.simpleMessage("одно из"),
    "rcxOpIs": MessageLookupByLibrary.simpleMessage("равно"),
    "rcxOpIsNot": MessageLookupByLibrary.simpleMessage("не равно"),
    "rcxOpMatches": MessageLookupByLibrary.simpleMessage("соответствует"),
    "rcxOpOk": MessageLookupByLibrary.simpleMessage("проходит"),
    "rcxOwnProfile": MessageLookupByLibrary.simpleMessage(
      "Как настроено в группе",
    ),
    "rcxOwnProfileHint": MessageLookupByLibrary.simpleMessage(
      "Группа сохраняет поведение из своих настроек.",
    ),
    "rcxPatternInvalid": MessageLookupByLibrary.simpleMessage(
      "Шаблон — неверное регулярное выражение",
    ),
    "rcxPendingTier": m117,
    "rcxPinned": m118,
    "rcxPinnedLabel": MessageLookupByLibrary.simpleMessage("Закреплён"),
    "rcxPoolExclude": MessageLookupByLibrary.simpleMessage("Исключить серверы"),
    "rcxPoolInclude": MessageLookupByLibrary.simpleMessage("Только серверы"),
    "rcxProblemGroupEmpty": MessageLookupByLibrary.simpleMessage(
      "В группе нет серверов",
    ),
    "rcxProblemGroupUnavailable": MessageLookupByLibrary.simpleMessage(
      "В текущей конфигурации эта группа не селектор",
    ),
    "rcxProblemProfileInvalid": m119,
    "rcxProblemProfileMissing": m120,
    "rcxProblemStoreFailed": m121,
    "rcxProfile": MessageLookupByLibrary.simpleMessage("Поведение"),
    "rcxProfileDescriptionHint": MessageLookupByLibrary.simpleMessage(
      "Что делает это поведение",
    ),
    "rcxProfileName": MessageLookupByLibrary.simpleMessage("Название"),
    "rcxProgramMember": MessageLookupByLibrary.simpleMessage("Элемент"),
    "rcxReasonBest": MessageLookupByLibrary.simpleMessage("Это лучший сервер"),
    "rcxReasonBetterTier": m122,
    "rcxReasonChangeServer": m123,
    "rcxReasonChecking": MessageLookupByLibrary.simpleMessage(
      "Проверяет лучшего кандидата",
    ),
    "rcxReasonConfirming": MessageLookupByLibrary.simpleMessage(
      "Более быстрому серверу нужен ещё один замер",
    ),
    "rcxReasonDwell": MessageLookupByLibrary.simpleMessage(
      "Недавно переключался; выжидает перед следующим",
    ),
    "rcxReasonFailover": m124,
    "rcxReasonFaster": m125,
    "rcxReasonFixed": m126,
    "rcxReasonFixedMissing": m127,
    "rcxReasonFlapLimit": m128,
    "rcxReasonHoldPinned": MessageLookupByLibrary.simpleMessage(
      "Держит закреплённый сервер",
    ),
    "rcxReasonIdle": m129,
    "rcxReasonInitial": MessageLookupByLibrary.simpleMessage(
      "Выбран лучший доступный сервер",
    ),
    "rcxReasonManual": MessageLookupByLibrary.simpleMessage(
      "Управление вручную",
    ),
    "rcxReasonNetworkChanged": MessageLookupByLibrary.simpleMessage(
      "Сеть сменилась",
    ),
    "rcxReasonNetworkSuspect": MessageLookupByLibrary.simpleMessage(
      "Похоже, пропала сеть; серверы не виноваты",
    ),
    "rcxReasonNoAlternative": MessageLookupByLibrary.simpleMessage(
      "Нет другого рабочего сервера",
    ),
    "rcxReasonOutOfPool": m130,
    "rcxReasonPaused": m131,
    "rcxReasonRouteInvalid": m132,
    "rcxReasonRouteNameTaken": m133,
    "rcxReasonRouteToMissing": m134,
    "rcxReasonSelectFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось выбрать сервер",
    ),
    "rcxReasonSplitOff": MessageLookupByLibrary.simpleMessage(
      "Прямые сайты снова идут напрямую",
    ),
    "rcxReasonSplitOn": MessageLookupByLibrary.simpleMessage(
      "Прямые сайты теперь идут через эту группу",
    ),
    "rcxReasonStranded": MessageLookupByLibrary.simpleMessage(
      "Нет рабочих серверов; держит текущий",
    ),
    "rcxReasonSwitchFixed": m135,
    "rcxReasonSwitchPinned": m136,
    "rcxReasonSwitchStranded": m137,
    "rcxReasonWorking": MessageLookupByLibrary.simpleMessage(
      "Работает; держится до сбоя",
    ),
    "rcxRouteAdd": MessageLookupByLibrary.simpleMessage("Добавить маршрут"),
    "rcxRouteChoose": MessageLookupByLibrary.simpleMessage("Выбрать"),
    "rcxRouteEdit": MessageLookupByLibrary.simpleMessage("Изменить маршрут"),
    "rcxRouteGroup": MessageLookupByLibrary.simpleMessage("Создана маршрутом"),
    "rcxRouteGroupHint": m138,
    "rcxRouteName": MessageLookupByLibrary.simpleMessage("Название"),
    "rcxRouteNameLong": MessageLookupByLibrary.simpleMessage(
      "Слишком длинное название",
    ),
    "rcxRouteNameReserved": MessageLookupByLibrary.simpleMessage(
      "Это имя зарезервировано",
    ),
    "rcxRouteNew": MessageLookupByLibrary.simpleMessage("Новый маршрут"),
    "rcxRouteSendAutoHint": MessageLookupByLibrary.simpleMessage(
      "Сам выбирает лучший рабочий сервер.",
    ),
    "rcxRouteSendDirectHint": MessageLookupByLibrary.simpleMessage(
      "Этот трафик идёт мимо прокси.",
    ),
    "rcxRouteSendFixed": MessageLookupByLibrary.simpleMessage("Один сервер"),
    "rcxRouteSendFixedHint": MessageLookupByLibrary.simpleMessage(
      "Этот трафик всегда идёт через выбранный сервер или группу.",
    ),
    "rcxRouteTarget": MessageLookupByLibrary.simpleMessage("Сервер"),
    "rcxRouteWhere": MessageLookupByLibrary.simpleMessage("Куда отправлять"),
    "rcxScenario": MessageLookupByLibrary.simpleMessage("Сценарий"),
    "rcxScenarioDrives": m139,
    "rcxScenarioGroups": MessageLookupByLibrary.simpleMessage("Группы"),
    "rcxScenarioKindsHint": MessageLookupByLibrary.simpleMessage(
      "Распознавайте сети по прямой диагностике и меняйте режим и группы в каждой.",
    ),
    "rcxScenarioMode": MessageLookupByLibrary.simpleMessage(
      "Режим подключения",
    ),
    "rcxScenarios": MessageLookupByLibrary.simpleMessage("Сценарии"),
    "rcxScenariosHint": MessageLookupByLibrary.simpleMessage(
      "Нажмите на сценарий, чтобы изменить его. Встроенные сценарии и сценарии провайдера открываются как копии.",
    ),
    "rcxSendBest": MessageLookupByLibrary.simpleMessage("Лучший сервер"),
    "rcxSendDirect": MessageLookupByLibrary.simpleMessage("Напрямую"),
    "rcxServers": MessageLookupByLibrary.simpleMessage("Серверы"),
    "rcxServersMatch": m140,
    "rcxServersPattern": MessageLookupByLibrary.simpleMessage("Шаблон имени"),
    "rcxSmartGroups": MessageLookupByLibrary.simpleMessage(
      "Скриптуемые группы",
    ),
    "rcxSourceBuiltin": MessageLookupByLibrary.simpleMessage("Встроенный"),
    "rcxSourceChanged": MessageLookupByLibrary.simpleMessage(
      "Оригинал изменился",
    ),
    "rcxSourceChanges": MessageLookupByLibrary.simpleMessage("Что изменилось"),
    "rcxSourceProvider": MessageLookupByLibrary.simpleMessage("От провайдера"),
    "rcxSourceUser": MessageLookupByLibrary.simpleMessage("Мои"),
    "rcxStranded": MessageLookupByLibrary.simpleMessage(
      "Если рабочих серверов нет",
    ),
    "rcxStrandedDirect": MessageLookupByLibrary.simpleMessage("Напрямую"),
    "rcxStrandedHold": MessageLookupByLibrary.simpleMessage("Оставить текущий"),
    "rcxStrategyAllServers": MessageLookupByLibrary.simpleMessage(
      "Использовать все серверы подписки",
    ),
    "rcxStrategyAuto": MessageLookupByLibrary.simpleMessage(
      "Автовыбор сервера",
    ),
    "rcxStrategyCoreUnavailable": MessageLookupByLibrary.simpleMessage(
      "Стратегия недоступна. Группа может использовать штатное поведение.",
    ),
    "rcxStrategyEdit": MessageLookupByLibrary.simpleMessage(
      "Изменить стратегию",
    ),
    "rcxStrategyHold": MessageLookupByLibrary.simpleMessage(
      "Держаться за рабочий сервер",
    ),
    "rcxStrategyLines": MessageLookupByLibrary.simpleMessage(
      "Укажите имена существующих серверов, групп или провайдеров в соответствующих полях. По одному на строку.",
    ),
    "rcxStrategyLowestLatency": MessageLookupByLibrary.simpleMessage(
      "Предпочитать меньшую измеренную задержку",
    ),
    "rcxStrategyNotApplied": MessageLookupByLibrary.simpleMessage(
      "Не удалось применить стратегию",
    ),
    "rcxStrategyPreferNames": MessageLookupByLibrary.simpleMessage(
      "Предпочитать имена с",
    ),
    "rcxStrategyProfileChanged": MessageLookupByLibrary.simpleMessage(
      "Активная подписка сменилась. Откройте редактор заново, чтобы сохранить изменения.",
    ),
    "rcxStrategyYaml": MessageLookupByLibrary.simpleMessage(
      "Редактировать YAML",
    ),
    "rcxStudioCharacter": MessageLookupByLibrary.simpleMessage("Характер"),
    "rcxStudioCharacterHint": MessageLookupByLibrary.simpleMessage(
      "Переключения — насколько охотно уходит на более быстрый сервер; проверки — точность против расхода батареи.",
    ),
    "rcxStudioPreview": MessageLookupByLibrary.simpleMessage(
      "Что выберет сейчас",
    ),
    "rcxStudioPreviewHint": MessageLookupByLibrary.simpleMessage(
      "Выберите группу, чтобы увидеть, какой сервер выберет в ней это поведение.",
    ),
    "rcxStudioRanking": MessageLookupByLibrary.simpleMessage("Все кандидаты"),
    "rcxStudioServersHint": MessageLookupByLibrary.simpleMessage(
      "Серверы вне этих условий не выбираются никогда.",
    ),
    "rcxSwitching": MessageLookupByLibrary.simpleMessage("Переключения"),
    "rcxTagName": MessageLookupByLibrary.simpleMessage("Имя тега"),
    "rcxTagNameInvalid": MessageLookupByLibrary.simpleMessage(
      "Только латинские буквы, цифры, - и _, до 24 символов",
    ),
    "rcxTags": MessageLookupByLibrary.simpleMessage("Теги"),
    "rcxTagsHint": MessageLookupByLibrary.simpleMessage(
      "Тег один раз называет набор серверов, чтобы использовать его в предпочтениях как tag(name).",
    ),
    "rcxThirdParty": MessageLookupByLibrary.simpleMessage("сторонний"),
    "rcxTierLabel": MessageLookupByLibrary.simpleMessage("Метка"),
    "rcxTitle": MessageLookupByLibrary.simpleMessage("Автомаршрутизация"),
    "rcxTurnOff": MessageLookupByLibrary.simpleMessage(
      "Отключить выбор по скрипту",
    ),
    "rcxUntilCheck": m141,
    "rcxUntilConfirm": m142,
    "rcxUntilDwell": m143,
    "rcxUseCheck": m144,
    "rcxUseDiagnostic": m145,
    "rcxUseEcho": MessageLookupByLibrary.simpleMessage(
      "проверка страны выхода",
    ),
    "rcxWarnings": MessageLookupByLibrary.simpleMessage("Предупреждения"),
    "rcxWhy": MessageLookupByLibrary.simpleMessage("Почему этот сервер"),
    "rcxWouldDo": MessageLookupByLibrary.simpleMessage(
      "Поведение по умолчанию",
    ),
    "rcxWouldServers": m146,
    "rcxYaml": MessageLookupByLibrary.simpleMessage("YAML"),
    "recentBackup": MessageLookupByLibrary.simpleMessage("Poslednyaya kopiya"),
    "recentRequests": MessageLookupByLibrary.simpleMessage("Последние запросы"),
    "recommendedIcons": MessageLookupByLibrary.simpleMessage("Рекомендуемые"),
    "recordOnlyMetadata": MessageLookupByLibrary.simpleMessage(
      "Etot zapis\' soderzhit tol\'ko metadannyye; vosstanavlivayte iz iskhodnogo fayla.",
    ),
    "recordType": MessageLookupByLibrary.simpleMessage("Тип записи"),
    "redirPort": MessageLookupByLibrary.simpleMessage("Порт Redir"),
    "redo": MessageLookupByLibrary.simpleMessage("Повторить"),
    "refresh": MessageLookupByLibrary.simpleMessage("Обновить"),
    "regex": MessageLookupByLibrary.simpleMessage("Регулярное выражение"),
    "releaseMemory": MessageLookupByLibrary.simpleMessage("Освободить память"),
    "releaseMemoryFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось освободить память",
    ),
    "remote": MessageLookupByLibrary.simpleMessage("Удалённо"),
    "remoteDestination": MessageLookupByLibrary.simpleMessage(
      "Удалённое назначение",
    ),
    "remoteDnsResolve": MessageLookupByLibrary.simpleMessage(
      "Удалённое разрешение DNS",
    ),
    "remove": MessageLookupByLibrary.simpleMessage("Убрать"),
    "rename": MessageLookupByLibrary.simpleMessage("Переименовать"),
    "replace": MessageLookupByLibrary.simpleMessage("Заменить"),
    "replaceAll": MessageLookupByLibrary.simpleMessage("Заменить все"),
    "request": MessageLookupByLibrary.simpleMessage("Запрос"),
    "requestHeaders": MessageLookupByLibrary.simpleMessage("Заголовки запроса"),
    "requests": MessageLookupByLibrary.simpleMessage("Запросы"),
    "requestsAndUpdates": MessageLookupByLibrary.simpleMessage(
      "Запросы и обновления",
    ),
    "required": MessageLookupByLibrary.simpleMessage("Обязательно"),
    "reset": MessageLookupByLibrary.simpleMessage("Сброс"),
    "resetPageChangesTip": MessageLookupByLibrary.simpleMessage(
      "На этой странице есть изменения. Вы уверены, что хотите выполнить сброс?",
    ),
    "resetTip": MessageLookupByLibrary.simpleMessage(
      "Вы уверены, что хотите выполнить сброс?",
    ),
    "resourceUpdateInterval": MessageLookupByLibrary.simpleMessage(
      "Интервал автообновления",
    ),
    "resourceUpdateIntervalTip": MessageLookupByLibrary.simpleMessage(
      "Интервал автообновления должен быть больше 0",
    ),
    "resources": MessageLookupByLibrary.simpleMessage("Ресурсы"),
    "respectRules": MessageLookupByLibrary.simpleMessage("Соблюдать правила"),
    "respectRulesDesc": MessageLookupByLibrary.simpleMessage(
      "«Соблюдать правила» направляет DNS-соединения по правилам; нужен Proxy Server Nameserver.",
    ),
    "responseCode": MessageLookupByLibrary.simpleMessage("Код ответа"),
    "restart": MessageLookupByLibrary.simpleMessage("Перезапустить"),
    "restartCoreTip": MessageLookupByLibrary.simpleMessage(
      "Вы уверены, что хотите перезапустить ядро?",
    ),
    "restartPending": MessageLookupByLibrary.simpleMessage(
      "Changes require applying and restarting VPN",
    ),
    "restartPendingCount": m147,
    "restartTag": MessageLookupByLibrary.simpleMessage("Restart VPN"),
    "restore": MessageLookupByLibrary.simpleMessage("Восстановить"),
    "restoreAllData": MessageLookupByLibrary.simpleMessage(
      "Восстановить все данные",
    ),
    "restoreBackup": MessageLookupByLibrary.simpleMessage(
      "Vosstanovit\' kopiyu",
    ),
    "restoreBackupDesc": MessageLookupByLibrary.simpleMessage(
      "Importirovat\' vse dannykh iz lokal\'nogo fayla",
    ),
    "restoreConfirmDesc": MessageLookupByLibrary.simpleMessage(
      "Vosstanovleniye perezapyshtekushchiye dannyye i ne mozhet byt\' otmeneno. Snabdiye backupom.",
    ),
    "restoreConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Podtverdit\' vosstanovleniye",
    ),
    "restoreDefault": MessageLookupByLibrary.simpleMessage("Restore default"),
    "restoreFullDesc": MessageLookupByLibrary.simpleMessage(
      "Importirovat polnye dannye iz lokalnogo fayla",
    ),
    "restoreOnlyConfig": MessageLookupByLibrary.simpleMessage(
      "Восстановить только профили",
    ),
    "restoreSettings": MessageLookupByLibrary.simpleMessage(
      "Nastroyki vosstanovleniya",
    ),
    "restoreStrategy": MessageLookupByLibrary.simpleMessage(
      "Стратегия восстановления",
    ),
    "restoreStrategyCompatible": MessageLookupByLibrary.simpleMessage(
      "Совместимость",
    ),
    "restoreStrategyOverride": MessageLookupByLibrary.simpleMessage(
      "Перезапись",
    ),
    "restoreSuccess": MessageLookupByLibrary.simpleMessage(
      "Восстановление выполнено",
    ),
    "result": MessageLookupByLibrary.simpleMessage("Результат"),
    "retry": MessageLookupByLibrary.simpleMessage("Повторить"),
    "routeAddress": MessageLookupByLibrary.simpleMessage("Адреса маршрутов"),
    "routeBoard": MessageLookupByLibrary.simpleMessage("Маршрут"),
    "routeBoardDesc": MessageLookupByLibrary.simpleMessage(
      "Путь трафика от устройства до назначения",
    ),
    "routeCarrier": MessageLookupByLibrary.simpleMessage("Оператор"),
    "routeExcludeAddress": MessageLookupByLibrary.simpleMessage(
      "Исключённые адреса маршрутов",
    ),
    "routeFrom": MessageLookupByLibrary.simpleMessage("Устройство"),
    "routeMapFlat": MessageLookupByLibrary.simpleMessage("Плоская карта"),
    "routeMapGlobe": MessageLookupByLibrary.simpleMessage("3D-глобус"),
    "routeTo": MessageLookupByLibrary.simpleMessage("Назначение"),
    "routeVia": MessageLookupByLibrary.simpleMessage("Узел"),
    "routingMark": MessageLookupByLibrary.simpleMessage("Метка маршрутизации"),
    "ru": MessageLookupByLibrary.simpleMessage("Русский"),
    "rule": MessageLookupByLibrary.simpleMessage("Правило"),
    "ruleActionAndDesc": MessageLookupByLibrary.simpleMessage(
      "Логическое правило AND",
    ),
    "ruleActionDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить полный домен",
    ),
    "ruleActionDomainKeywordDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить ключевое слово в домене",
    ),
    "ruleActionDomainRegexDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить по регулярному выражению домена",
    ),
    "ruleActionDomainSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить суффикс домена",
    ),
    "ruleActionDomainWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставление по маске; поддерживаются только * и ?",
    ),
    "ruleActionDscpDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить метку DSCP (только для входящих tproxy UDP)",
    ),
    "ruleActionDstPortDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить диапазон портов назначения",
    ),
    "ruleActionGeoipDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить код страны IP-адреса",
    ),
    "ruleActionGeositeDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить домены из Geosite",
    ),
    "ruleActionInNameDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить имя входящего подключения",
    ),
    "ruleActionInPortDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить входящий порт",
    ),
    "ruleActionInTypeDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить тип входящего подключения",
    ),
    "ruleActionInUserDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить имя пользователя входящего подключения; несколько имён разделяются /",
    ),
    "ruleActionIpAsnDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить ASN, которой принадлежит IP",
    ),
    "ruleActionIpCidr6Desc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить диапазон IP-адресов; IP-CIDR6 — просто псевдоним",
    ),
    "ruleActionIpCidrDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить диапазон IP-адресов",
    ),
    "ruleActionIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить диапазон суффиксов IP",
    ),
    "ruleActionMatchDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставляет все запросы, условия не нужны",
    ),
    "ruleActionNetworkDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить TCP или UDP",
    ),
    "ruleActionNotDesc": MessageLookupByLibrary.simpleMessage(
      "Логическое правило NOT",
    ),
    "ruleActionOrDesc": MessageLookupByLibrary.simpleMessage(
      "Логическое правило OR",
    ),
    "ruleActionProcessNameDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить по имени процесса; на Android соответствует имени пакета",
    ),
    "ruleActionProcessNameRegexDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить по регулярному выражению имени процесса; на Android соответствует имени пакета",
    ),
    "ruleActionProcessNameWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить по маске имени процесса; поддерживаются только * и ?",
    ),
    "ruleActionProcessPathDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить по полному пути процесса",
    ),
    "ruleActionProcessPathRegexDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить по регулярному выражению пути процесса",
    ),
    "ruleActionProcessPathWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить по маске пути процесса; поддерживаются только * и ?",
    ),
    "ruleActionRematchNameDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить имя повторного сопоставления; несколько имён разделяются /",
    ),
    "ruleActionRuleSetDesc": MessageLookupByLibrary.simpleMessage(
      "Ссылка на набор правил; требуется настроить rule-providers",
    ),
    "ruleActionSrcGeoipDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить код страны IP источника",
    ),
    "ruleActionSrcIpAsnDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить ASN IP источника",
    ),
    "ruleActionSrcIpCidrDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить диапазон IP-адресов источника",
    ),
    "ruleActionSrcIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить диапазон суффиксов IP источника",
    ),
    "ruleActionSrcPortDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить диапазон портов источника",
    ),
    "ruleActionSubRuleDesc": MessageLookupByLibrary.simpleMessage(
      "Переход к подправилу; обратите внимание на скобки",
    ),
    "ruleActionUidDesc": MessageLookupByLibrary.simpleMessage(
      "Сопоставить Linux USER ID",
    ),
    "ruleEmpty": MessageLookupByLibrary.simpleMessage("Правило пусто"),
    "ruleHitCount": m148,
    "ruleHitDetail": m149,
    "ruleHitShare": m150,
    "ruleHits": MessageLookupByLibrary.simpleMessage("Срабатывания правил"),
    "ruleListInvalid": MessageLookupByLibrary.simpleMessage(
      "Правила должны быть YAML-списком, по одному правилу в элементе, например - DOMAIN,example.com,DIRECT",
    ),
    "rulePresetAdBlock": MessageLookupByLibrary.simpleMessage("Block Ads"),
    "rulePresetBittorrentDirect": MessageLookupByLibrary.simpleMessage(
      "BitTorrent напрямую",
    ),
    "rulePresetBlockDot": MessageLookupByLibrary.simpleMessage(
      "Блокировать DNS over TLS",
    ),
    "rulePresetBlockLoopback": MessageLookupByLibrary.simpleMessage(
      "Защита от петли прокси",
    ),
    "rulePresetBlockQuic": MessageLookupByLibrary.simpleMessage(
      "Блокировать QUIC",
    ),
    "rulePresetBlockStun": MessageLookupByLibrary.simpleMessage(
      "Блокировать STUN",
    ),
    "rulePresetLanDirect": MessageLookupByLibrary.simpleMessage(
      "Локальная сеть напрямую",
    ),
    "rulePresetSystemServicesDirect": MessageLookupByLibrary.simpleMessage(
      "Apple и Microsoft напрямую",
    ),
    "ruleProviders": MessageLookupByLibrary.simpleMessage("Провайдеры правил"),
    "ruleSet": MessageLookupByLibrary.simpleMessage("Набор правил"),
    "ruleSetEmptyTip": MessageLookupByLibrary.simpleMessage(
      "В наборе правил нет пригодных записей",
    ),
    "ruleSetInvalidTip": MessageLookupByLibrary.simpleMessage(
      "Не удаётся прочитать этот файл mrs",
    ),
    "ruleSetMixedTip": MessageLookupByLibrary.simpleMessage(
      "Набор правил смешивает домены и диапазоны IP, поэтому его тип не определить",
    ),
    "ruleTarget": MessageLookupByLibrary.simpleMessage("Цель правила"),
    "ruleTextInvalid": MessageLookupByLibrary.simpleMessage(
      "Правило должно начинаться с поддерживаемого типа, например DOMAIN,example.com,DIRECT",
    ),
    "rules": MessageLookupByLibrary.simpleMessage("Правила"),
    "rulesCount": m151,
    "runTime": MessageLookupByLibrary.simpleMessage("Время работы"),
    "running": MessageLookupByLibrary.simpleMessage("Работает"),
    "runtimeConfig": MessageLookupByLibrary.simpleMessage(
      "Конфигурация выполнения",
    ),
    "safeMode": MessageLookupByLibrary.simpleMessage("Безопасный режим"),
    "safeModeAppTitle": m152,
    "saturation": MessageLookupByLibrary.simpleMessage("Насыщенность"),
    "save": MessageLookupByLibrary.simpleMessage("Сохранить"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("Сохранить изменения?"),
    "script": MessageLookupByLibrary.simpleMessage("Скрипт"),
    "scriptModeDesc": MessageLookupByLibrary.simpleMessage(
      "Режим скрипта: переписывает весь профиль скриптом расширения",
    ),
    "scrollToSelected": MessageLookupByLibrary.simpleMessage(
      "Прокрутить к выбранному",
    ),
    "search": MessageLookupByLibrary.simpleMessage("Поиск"),
    "searchHint": MessageLookupByLibrary.simpleMessage(
      "Поиск страниц, узлов, инструментов и настроек",
    ),
    "seconds": MessageLookupByLibrary.simpleMessage("секунд"),
    "secondsCount": m153,
    "secretKey": MessageLookupByLibrary.simpleMessage("Ключ"),
    "sectionsInEffect": m154,
    "select": MessageLookupByLibrary.simpleMessage("Выбрать"),
    "selectAll": MessageLookupByLibrary.simpleMessage("Выбрать всё"),
    "selectRuleSet": MessageLookupByLibrary.simpleMessage(
      "Выберите набор правил",
    ),
    "selectSplitStrategy": MessageLookupByLibrary.simpleMessage(
      "Выберите стратегию распределения",
    ),
    "send": MessageLookupByLibrary.simpleMessage("Отправить"),
    "sendFromPhone": MessageLookupByLibrary.simpleMessage(
      "Отправить с телефона",
    ),
    "sendFromPhoneConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Импортировать ссылку с телефона?",
    ),
    "sendFromPhoneDesc": MessageLookupByLibrary.simpleMessage(
      "Отсканируйте телефоном и отправьте ссылку на это устройство",
    ),
    "sendFromPhoneNoNetwork": MessageLookupByLibrary.simpleMessage(
      "Это устройство не подключено к локальной сети",
    ),
    "sendFromPhonePageHint": MessageLookupByLibrary.simpleMessage(
      "Ссылка на подписку или ссылка на прокси",
    ),
    "sendFromPhonePageSent": MessageLookupByLibrary.simpleMessage(
      "Отправлено. Подтвердите импорт на другом устройстве.",
    ),
    "sendFromPhonePageTitle": MessageLookupByLibrary.simpleMessage(
      "Отправить ссылку в Skyward",
    ),
    "sendFromPhonePermissionDenied": MessageLookupByLibrary.simpleMessage(
      "Чтобы получить ссылку с телефона, Skyward нужно разрешение «Устройства поблизости» для доступа к локальной сети. Включите его в настройках приложения.",
    ),
    "sendFromPhoneTip": MessageLookupByLibrary.simpleMessage(
      "Отсканируйте код камерой телефона и вставьте ссылку на открывшейся странице. Оба устройства должны быть в одной сети.",
    ),
    "server": MessageLookupByLibrary.simpleMessage("Сервер"),
    "serverAddress": MessageLookupByLibrary.simpleMessage("Adres servera"),
    "serviceAbnormalCount": m155,
    "serviceAllAvailable": MessageLookupByLibrary.simpleMessage("Все доступны"),
    "serviceAvailable": MessageLookupByLibrary.simpleMessage("Доступен"),
    "serviceBlocked": MessageLookupByLibrary.simpleMessage("Заблокировано"),
    "serviceCheck": MessageLookupByLibrary.simpleMessage("Проверить"),
    "serviceCheckAll": MessageLookupByLibrary.simpleMessage("Проверить все"),
    "serviceCheckedAt": m156,
    "serviceComingSoon": MessageLookupByLibrary.simpleMessage("Скоро появится"),
    "serviceDisallowedIsp": MessageLookupByLibrary.simpleMessage(
      "Недопустимый провайдер",
    ),
    "serviceFailed": MessageLookupByLibrary.simpleMessage("Ошибка проверки"),
    "serviceManage": MessageLookupByLibrary.simpleMessage(
      "Управление сервисами",
    ),
    "serviceOriginalsOnly": MessageLookupByLibrary.simpleMessage(
      "Только оригиналы",
    ),
    "servicePending": MessageLookupByLibrary.simpleMessage("Не проверено"),
    "serviceRestricted": MessageLookupByLibrary.simpleMessage(
      "Доступ ограничен",
    ),
    "serviceShownOnDashboard": MessageLookupByLibrary.simpleMessage(
      "Показан на панели",
    ),
    "serviceStatus": MessageLookupByLibrary.simpleMessage("Состояние сервисов"),
    "serviceUnavailable": MessageLookupByLibrary.simpleMessage("Недоступен"),
    "serviceUnsupportedRegion": MessageLookupByLibrary.simpleMessage(
      "Регион не поддерживается",
    ),
    "settingEntries": MessageLookupByLibrary.simpleMessage("параметры"),
    "settings": MessageLookupByLibrary.simpleMessage("Настройки"),
    "settingsCount": m157,
    "shareLinkUnreadable": m158,
    "shareLinksInvalid": MessageLookupByLibrary.simpleMessage(
      "Не удалось прочитать прокси из ссылок",
    ),
    "shareQrcodeTip": MessageLookupByLibrary.simpleMessage(
      "Отсканируйте в Skyward на другом устройстве, чтобы импортировать этот профиль.",
    ),
    "show": MessageLookupByLibrary.simpleMessage("Показать"),
    "showLess": MessageLookupByLibrary.simpleMessage("Свернуть"),
    "showMore": MessageLookupByLibrary.simpleMessage("Развернуть"),
    "showNotificationStopAction": MessageLookupByLibrary.simpleMessage(
      "Кнопка остановки в уведомлении",
    ),
    "showPassword": MessageLookupByLibrary.simpleMessage("Показать пароль"),
    "sidebar": MessageLookupByLibrary.simpleMessage("Боковая панель"),
    "sidebarBlurDesc": MessageLookupByLibrary.simpleMessage(
      "Размытие фона показывает рабочий стол за окном сквозь боковую панель.",
    ),
    "silentLaunch": MessageLookupByLibrary.simpleMessage("Тихий запуск"),
    "silentLaunchDesc": MessageLookupByLibrary.simpleMessage(
      "Тихий запуск не показывает окно.",
    ),
    "singleAdd": MessageLookupByLibrary.simpleMessage("По одному"),
    "singleImport": MessageLookupByLibrary.simpleMessage("По одному"),
    "singleShareLinkOnly": MessageLookupByLibrary.simpleMessage(
      "Здесь укажите одну ссылку, несколько можно задать в быстром редактировании списка",
    ),
    "singleValueTip": m159,
    "size": MessageLookupByLibrary.simpleMessage("Размер"),
    "skipCertVerify": MessageLookupByLibrary.simpleMessage(
      "Пропускать проверку сертификата",
    ),
    "skipDomain": MessageLookupByLibrary.simpleMessage("Пропускаемые домены"),
    "skipDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Обнаруженный домен из пропускаемых доменов не используется.",
    ),
    "skipDstAddress": MessageLookupByLibrary.simpleMessage(
      "Пропускаемые адреса назначения",
    ),
    "skipSrcAddress": MessageLookupByLibrary.simpleMessage(
      "Пропускаемые адреса источника",
    ),
    "slide": MessageLookupByLibrary.simpleMessage("Сдвиг"),
    "sliders": MessageLookupByLibrary.simpleMessage("Ползунки"),
    "sniffProtocols": MessageLookupByLibrary.simpleMessage("Протоколы"),
    "sniffer": MessageLookupByLibrary.simpleMessage("Сниффер"),
    "snifferStatusDesc": MessageLookupByLibrary.simpleMessage(
      "Сниффер определяет домен по трафику TLS, HTTP и QUIC, чтобы правила могли его сопоставить.",
    ),
    "socksPort": MessageLookupByLibrary.simpleMessage("Порт SOCKS"),
    "softStyle": MessageLookupByLibrary.simpleMessage("Мягкий"),
    "sort": MessageLookupByLibrary.simpleMessage("Сортировка"),
    "source": MessageLookupByLibrary.simpleMessage("Источник"),
    "sourceIp": MessageLookupByLibrary.simpleMessage("IP источника"),
    "specialProxy": MessageLookupByLibrary.simpleMessage("Специальный прокси"),
    "specialRules": MessageLookupByLibrary.simpleMessage("Специальные правила"),
    "spectrum": MessageLookupByLibrary.simpleMessage("Спектр"),
    "speedStatistics": MessageLookupByLibrary.simpleMessage(
      "Статистика скорости",
    ),
    "speedTest": MessageLookupByLibrary.simpleMessage("Тест соединения"),
    "speedTestDownloading": MessageLookupByLibrary.simpleMessage(
      "Проверка загрузки",
    ),
    "speedTestFailed": MessageLookupByLibrary.simpleMessage("Тест не удался"),
    "speedTestMbps": MessageLookupByLibrary.simpleMessage("Мбит/с"),
    "speedTestMs": MessageLookupByLibrary.simpleMessage("мс"),
    "speedTestPinging": MessageLookupByLibrary.simpleMessage(
      "Измерение задержки",
    ),
    "speedTestProvider": MessageLookupByLibrary.simpleMessage("Провайдер"),
    "speedTestReady": MessageLookupByLibrary.simpleMessage("Готово"),
    "speedTestResult": MessageLookupByLibrary.simpleMessage("Результат"),
    "speedTestRoute": MessageLookupByLibrary.simpleMessage("Тестовый маршрут"),
    "speedTestStart": MessageLookupByLibrary.simpleMessage("Начать тест"),
    "speedTestStop": MessageLookupByLibrary.simpleMessage("Стоп"),
    "speedTestSystemRoute": MessageLookupByLibrary.simpleMessage(
      "Системный маршрут",
    ),
    "speedTestTesting": MessageLookupByLibrary.simpleMessage("Тестирование"),
    "speedTestUploading": MessageLookupByLibrary.simpleMessage(
      "Проверка отдачи",
    ),
    "splitStrategy": MessageLookupByLibrary.simpleMessage(
      "Стратегия распределения",
    ),
    "splitStrategyNotEmpty": MessageLookupByLibrary.simpleMessage(
      "Стратегия распределения не может быть пустой",
    ),
    "ssidsEmpty": MessageLookupByLibrary.simpleMessage("Список SSID пуст"),
    "stackGvisorDesc": MessageLookupByLibrary.simpleMessage(
      "Пользовательский стек gVisor: самый полный и совместимый, с более высоким расходом памяти. После смены перезапустите VPN.",
    ),
    "stackMipsDesc": MessageLookupByLibrary.simpleMessage(
      "По умолчанию. Лёгкий пользовательский стек sing-tun; только он поддерживает управление перегрузкой TCP. После смены перезапустите VPN.",
    ),
    "stackMixedDesc": MessageLookupByLibrary.simpleMessage(
      "Гибрид: TCP через системный стек ядра, UDP через gVisor. После смены перезапустите VPN.",
    ),
    "stackMode": MessageLookupByLibrary.simpleMessage("Режим стека"),
    "stackModeShortDesc": MessageLookupByLibrary.simpleMessage(
      "Network stack; usually keep default",
    ),
    "stackSystemDesc": MessageLookupByLibrary.simpleMessage(
      "TCP обрабатывает системный стек ядра, UDP пересылает ядро. После смены перезапустите VPN.",
    ),
    "stackTrace": MessageLookupByLibrary.simpleMessage("Трассировка стека"),
    "standard": MessageLookupByLibrary.simpleMessage("Стандартный"),
    "standardModeDesc": MessageLookupByLibrary.simpleMessage(
      "Стандартный режим: добавляет правила поверх профиля",
    ),
    "start": MessageLookupByLibrary.simpleMessage("Старт"),
    "startBackup": MessageLookupByLibrary.simpleMessage(
      "Nachat\' kopirovaniye",
    ),
    "startFromScratch": MessageLookupByLibrary.simpleMessage("С нуля"),
    "startVpn": MessageLookupByLibrary.simpleMessage("Запуск VPN…"),
    "startupAndBackground": MessageLookupByLibrary.simpleMessage(
      "Запуск и фоновая работа",
    ),
    "status": MessageLookupByLibrary.simpleMessage("Статус"),
    "statusDesc": MessageLookupByLibrary.simpleMessage(
      "При отключённом DNS используется системный DNS.",
    ),
    "stop": MessageLookupByLibrary.simpleMessage("Стоп"),
    "stopVpn": MessageLookupByLibrary.simpleMessage("Остановка VPN…"),
    "storage": MessageLookupByLibrary.simpleMessage("Хранилище"),
    "storageLocation": MessageLookupByLibrary.simpleMessage("Mesto khraneniya"),
    "strategy": MessageLookupByLibrary.simpleMessage("Стратегия"),
    "strictRoute": MessageLookupByLibrary.simpleMessage(
      "Строгая маршрутизация",
    ),
    "strictRouteDesc": MessageLookupByLibrary.simpleMessage(
      "Строгая маршрутизация не даёт трафику вроде DNS обходить TUN, а при выключенном IPv6 блокирует IPv6-соединения этого устройства.",
    ),
    "style": MessageLookupByLibrary.simpleMessage("Стиль"),
    "submit": MessageLookupByLibrary.simpleMessage("Отправить"),
    "subscriptionInfo": MessageLookupByLibrary.simpleMessage(
      "Информация о подписке",
    ),
    "sudoPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Введите пароль для sudo",
    ),
    "suspended": MessageLookupByLibrary.simpleMessage("Приостановлено…"),
    "switchProfile": MessageLookupByLibrary.simpleMessage("Сменить профиль"),
    "sync": MessageLookupByLibrary.simpleMessage("Синхронизация"),
    "system": MessageLookupByLibrary.simpleMessage("Система"),
    "systemApp": MessageLookupByLibrary.simpleMessage("Системные приложения"),
    "systemProxy": MessageLookupByLibrary.simpleMessage("Системный прокси"),
    "systemProxyDesc": MessageLookupByLibrary.simpleMessage(
      "Настроить HTTP-прокси для системы",
    ),
    "tab": MessageLookupByLibrary.simpleMessage("Вкладки"),
    "tabAnimation": MessageLookupByLibrary.simpleMessage("Анимация вкладок"),
    "takeoverScope": MessageLookupByLibrary.simpleMessage("Охват трафика"),
    "takeoverScopeAlways": MessageLookupByLibrary.simpleMessage(
      "Всегда включено",
    ),
    "takeoverScopeDesc": MessageLookupByLibrary.simpleMessage(
      "После подключения VPN система сама направляет 0.0.0.0/0 через туннель — отдельный переключатель не нужен.",
    ),
    "tapIconToRetry": MessageLookupByLibrary.simpleMessage(
      "Нажмите на значок, чтобы повторить",
    ),
    "tapToAuthorize": MessageLookupByLibrary.simpleMessage(
      "Нажмите, чтобы разрешить",
    ),
    "target": MessageLookupByLibrary.simpleMessage("Цель"),
    "tcpConcurrent": MessageLookupByLibrary.simpleMessage("Параллельный TCP"),
    "temporary": MessageLookupByLibrary.simpleMessage("Временные файлы"),
    "testConnection": MessageLookupByLibrary.simpleMessage(
      "Proverit\' soyedineniye",
    ),
    "testInterval": MessageLookupByLibrary.simpleMessage(
      "Интервал тестирования",
    ),
    "testUrl": MessageLookupByLibrary.simpleMessage("URL для теста"),
    "testWhenUsed": MessageLookupByLibrary.simpleMessage(
      "Тестировать при использовании",
    ),
    "textScale": MessageLookupByLibrary.simpleMessage("Масштаб текста"),
    "textScalePreview": MessageLookupByLibrary.simpleMessage(
      "Так будет выглядеть текст в приложении",
    ),
    "textSection": MessageLookupByLibrary.simpleMessage("Текст"),
    "theme": MessageLookupByLibrary.simpleMessage("Тема"),
    "themeColor": MessageLookupByLibrary.simpleMessage("Цвет темы"),
    "themeMode": MessageLookupByLibrary.simpleMessage("Режим темы"),
    "thisMonth": MessageLookupByLibrary.simpleMessage("Этот месяц"),
    "tight": MessageLookupByLibrary.simpleMessage("Плотный"),
    "time": MessageLookupByLibrary.simpleMessage("Время"),
    "timeout": MessageLookupByLibrary.simpleMessage("Тайм-аут"),
    "tintedStyle": MessageLookupByLibrary.simpleMessage("Тонированный"),
    "tip": MessageLookupByLibrary.simpleMessage("Подсказка"),
    "today": MessageLookupByLibrary.simpleMessage("Сегодня"),
    "toggle": MessageLookupByLibrary.simpleMessage("Переключить"),
    "tolerance": MessageLookupByLibrary.simpleMessage("Допуск"),
    "toolEntries": MessageLookupByLibrary.simpleMessage("Инструменты"),
    "tools": MessageLookupByLibrary.simpleMessage("Ещё"),
    "torch": MessageLookupByLibrary.simpleMessage("Фонарик"),
    "total": MessageLookupByLibrary.simpleMessage("Всего"),
    "totalDownload": MessageLookupByLibrary.simpleMessage("Загружено"),
    "totalTraffic": MessageLookupByLibrary.simpleMessage("Общий трафик"),
    "totalUpload": MessageLookupByLibrary.simpleMessage("Отдано"),
    "totalUptime": MessageLookupByLibrary.simpleMessage("Время работы"),
    "tproxyPort": MessageLookupByLibrary.simpleMessage("Порт TProxy"),
    "traffic": MessageLookupByLibrary.simpleMessage("Трафик"),
    "trafficOverview": MessageLookupByLibrary.simpleMessage("Обзор трафика"),
    "trafficPeak": m160,
    "trafficPeakDateLine": m161,
    "trafficPeakLine": m162,
    "trafficProcessing": MessageLookupByLibrary.simpleMessage(
      "Traffic processing",
    ),
    "trafficRanking": MessageLookupByLibrary.simpleMessage("Рейтинг трафика"),
    "trafficTotal": m163,
    "trafficTrend": MessageLookupByLibrary.simpleMessage("Динамика трафика"),
    "trafficUsage": MessageLookupByLibrary.simpleMessage("Статистика трафика"),
    "transport": MessageLookupByLibrary.simpleMessage("Транспорт"),
    "transportHeaders": m164,
    "tun": MessageLookupByLibrary.simpleMessage("TUN"),
    "tunAuthorizationFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось получить права для TUN, поэтому он выключен.",
    ),
    "tunDesc": MessageLookupByLibrary.simpleMessage(
      "TUN работает только в режиме администратора.",
    ),
    "tunGso": MessageLookupByLibrary.simpleMessage("TUN GSO"),
    "tunGsoDesc": MessageLookupByLibrary.simpleMessage(
      "Увеличивает скорость сети. Требуется перезапуск VPN.",
    ),
    "tunOverrideDesc": MessageLookupByLibrary.simpleMessage(
      "Добавленные здесь параметры заменяют настройки TUN всех профилей; остальные остаются такими, как в профиле. Параметры, добавленные в самом пользовательском профиле, имеют приоритет.",
    ),
    "tunRouteDesc": MessageLookupByLibrary.simpleMessage(
      "Пустой адрес маршрута забирает весь трафик; исключённые подсети не проходят через виртуальный интерфейс.",
    ),
    "turnOff": MessageLookupByLibrary.simpleMessage("Выключить"),
    "turnOn": MessageLookupByLibrary.simpleMessage("Включить"),
    "type": MessageLookupByLibrary.simpleMessage("Тип"),
    "udpRelayMode": MessageLookupByLibrary.simpleMessage(
      "Режим ретрансляции UDP",
    ),
    "udpTimeout": MessageLookupByLibrary.simpleMessage("Тайм-аут UDP"),
    "udpTimeoutDesc": MessageLookupByLibrary.simpleMessage(
      "Тайм-аут UDP задаётся в секундах и действует только со стеками gvisor, system и mixed.",
    ),
    "ultra": MessageLookupByLibrary.simpleMessage("Максимум"),
    "unbind": MessageLookupByLibrary.simpleMessage("Otkl\'yuchit\'"),
    "undo": MessageLookupByLibrary.simpleMessage("Отменить"),
    "unifiedDelay": MessageLookupByLibrary.simpleMessage("Единая задержка"),
    "unknown": MessageLookupByLibrary.simpleMessage("Неизвестно"),
    "unknownNetworkError": MessageLookupByLibrary.simpleMessage(
      "Неизвестная сетевая ошибка",
    ),
    "unmaximize": MessageLookupByLibrary.simpleMessage("Свернуть в окно"),
    "unnamed": MessageLookupByLibrary.simpleMessage("Без названия"),
    "unpinWindow": MessageLookupByLibrary.simpleMessage("Открепить окно"),
    "update": MessageLookupByLibrary.simpleMessage("Обновить"),
    "upload": MessageLookupByLibrary.simpleMessage("Отдача"),
    "uploadBackup": MessageLookupByLibrary.simpleMessage("Zagruzit\' kopiyu"),
    "uploadBandwidth": MessageLookupByLibrary.simpleMessage("Скорость отдачи"),
    "url": MessageLookupByLibrary.simpleMessage("URL"),
    "urlTip": m165,
    "usageDetails": MessageLookupByLibrary.simpleMessage("Подробности"),
    "usageStats": MessageLookupByLibrary.simpleMessage(
      "Статистика использования",
    ),
    "useHosts": MessageLookupByLibrary.simpleMessage("Использовать hosts"),
    "useSystemHosts": MessageLookupByLibrary.simpleMessage(
      "Использовать системный hosts",
    ),
    "usedShort": MessageLookupByLibrary.simpleMessage("использовано"),
    "usedTraffic": MessageLookupByLibrary.simpleMessage(
      "Использованный трафик",
    ),
    "userAgent": MessageLookupByLibrary.simpleMessage("User-Agent"),
    "username": MessageLookupByLibrary.simpleMessage("Имя пользователя"),
    "value": MessageLookupByLibrary.simpleMessage("Значение"),
    "version": MessageLookupByLibrary.simpleMessage("Версия"),
    "versionUpdate": MessageLookupByLibrary.simpleMessage("Обновление версии"),
    "versionUpdateChecking": MessageLookupByLibrary.simpleMessage("Проверка…"),
    "versionUpdateDownloading": MessageLookupByLibrary.simpleMessage(
      "Загрузка…",
    ),
    "versionUpdateFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось проверить",
    ),
    "versionUpdateFound": MessageLookupByLibrary.simpleMessage(
      "Доступна новая версия",
    ),
    "versionUpdateLatest": MessageLookupByLibrary.simpleMessage("Актуально"),
    "view": MessageLookupByLibrary.simpleMessage("Просмотр"),
    "virtualIpv4": MessageLookupByLibrary.simpleMessage("Виртуальный IPv4"),
    "vividStyle": MessageLookupByLibrary.simpleMessage("Яркий"),
    "vpnBehavior": MessageLookupByLibrary.simpleMessage("Поведение VPN"),
    "vpnConfigChangeDetected": MessageLookupByLibrary.simpleMessage(
      "Обнаружено изменение настроек VPN",
    ),
    "vpnEnableDesc": MessageLookupByLibrary.simpleMessage(
      "VPN автоматически направляет весь системный трафик через VpnService.",
    ),
    "webDAVConfiguration": MessageLookupByLibrary.simpleMessage(
      "Настройка WebDAV",
    ),
    "webdavBoundDesc": MessageLookupByLibrary.simpleMessage(
      "Posle podklyucheniya zagruzhayte kopii i vosstanavlivayte iz udalennykh failov.",
    ),
    "webdavBoundDescShort": MessageLookupByLibrary.simpleMessage(
      "Svyazan. Zagruzhayte i skachivayte kopii v ruchnom rezhime.",
    ),
    "webdavConnectFailed": MessageLookupByLibrary.simpleMessage(
      "Oshibka podklyucheniya",
    ),
    "webdavConnectFailedDesc": MessageLookupByLibrary.simpleMessage(
      "Ne udayotsya podklyuchitsya k serveru. Prover\'te adres i set\', zatem povtorite.",
    ),
    "webdavDesc": MessageLookupByLibrary.simpleMessage(
      "Khranit rezervnye kopii na svoem servere WebDAV, vruchnuyu zagruzhat i skachivat",
    ),
    "webdavNotBound": MessageLookupByLibrary.simpleMessage("Ne svyazan"),
    "webdavNotBoundDesc": MessageLookupByLibrary.simpleMessage(
      "Podlyuchite sobstvennyy WebDAV-server dlya zagruzki kopiy, prosmotra udalennykh faylov i vosstanovleniya.",
    ),
    "webrtcBlockedSafe": MessageLookupByLibrary.simpleMessage(
      "Safest; some calls may fail",
    ),
    "webrtcFollowRules": MessageLookupByLibrary.simpleMessage(
      "Don\'t intervene; follow rules",
    ),
    "webrtcGuard": MessageLookupByLibrary.simpleMessage("WebRTC"),
    "webrtcGuardBlock": MessageLookupByLibrary.simpleMessage("Блокировать"),
    "webrtcGuardDesc": MessageLookupByLibrary.simpleMessage(
      "Страницы и звонки узнают у STUN-сервера публичный адрес этого устройства. Блокировка надёжнее всего, но P2P-соединение уйдёт на ретранслятор или не состоится. Через прокси подставляет адрес выхода узла, для чего нужен узел с поддержкой UDP. Не трогать — отдать обнаружение правилам профиля.",
    ),
    "webrtcGuardOff": MessageLookupByLibrary.simpleMessage("Не трогать"),
    "webrtcGuardProxy": MessageLookupByLibrary.simpleMessage("Через прокси"),
    "webrtcGuardShortDesc": MessageLookupByLibrary.simpleMessage(
      "Controls whether browsers can bypass proxy and expose real IP",
    ),
    "webrtcLeakAdvice": MessageLookupByLibrary.simpleMessage(
      "При «Блокировать» отсутствие отражённого адреса — норма. Чтобы проверить реальную утечку, временно включите «Не трогать» в «Дополнительно → Сеть», проверьте и верните назад.",
    ),
    "webrtcLeakExternal": MessageLookupByLibrary.simpleMessage(
      "Проверить WebRTC в браузере",
    ),
    "webrtcLeakGuard": MessageLookupByLibrary.simpleMessage("Режим защиты"),
    "webrtcLeakGuardOffBad": MessageLookupByLibrary.simpleMessage(
      "Защита выключена: страница может узнать публичный адрес устройства",
    ),
    "webrtcLeakGuardProxyBad": MessageLookupByLibrary.simpleMessage(
      "Обнаружение идёт через прокси; узел должен поддерживать UDP",
    ),
    "webrtcLeakReflected": MessageLookupByLibrary.simpleMessage(
      "Отражённый адрес",
    ),
    "webrtcLeakStun": MessageLookupByLibrary.simpleMessage("STUN-проверка"),
    "webrtcLeakStunBlocked": MessageLookupByLibrary.simpleMessage(
      "Ответа STUN нет, блокировка работает",
    ),
    "webrtcLeakStunOpen": MessageLookupByLibrary.simpleMessage(
      "Сервер STUN ответил",
    ),
    "webrtcLeakStunSilent": MessageLookupByLibrary.simpleMessage(
      "Ответа STUN нет, результат неопределён",
    ),
    "webrtcLeakStunUnresolved": MessageLookupByLibrary.simpleMessage(
      "Не удалось разрешить адрес STUN: сеть недоступна",
    ),
    "webrtcProxyUdp": MessageLookupByLibrary.simpleMessage(
      "Needs UDP-capable node",
    ),
    "week": MessageLookupByLibrary.simpleMessage("Неделя"),
    "weekOfYear": m166,
    "weeklyRange": m167,
    "whitelistMode": MessageLookupByLibrary.simpleMessage(
      "Режим белого списка",
    ),
    "writeToSystem": MessageLookupByLibrary.simpleMessage(
      "Записывать в систему",
    ),
    "writeToSystemDesc": MessageLookupByLibrary.simpleMessage(
      "«Записывать в систему» также устанавливает системные часы; Android это игнорирует.",
    ),
    "yearsAgo": m168,
    "yearsAgoShort": m169,
    "yes": MessageLookupByLibrary.simpleMessage("Да"),
    "zhCN": MessageLookupByLibrary.simpleMessage("Упрощённый китайский"),
  };
}
