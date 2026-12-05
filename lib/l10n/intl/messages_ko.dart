// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ko locale. All the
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
  String get localeName => 'ko';

  static String m0(count) => "${count}개 선택됨";

  static String m1(name) => "${name}을(를) 로컬 프록시에 추가했습니다";

  static String m2(name) => "${name}은(는) 이미 로컬 프록시에 있습니다";

  static String m3(count, skipped) => "추가 ${count}개, 이미 있어서 건너뜀 ${skipped}개";

  static String m4(detail) => "데이터를 지우지 못했습니다: ${detail}";

  static String m5(count) => "${count}개 연결";

  static String m6(code) =>
      "Windows에서 SkywardCore.exe 실행을 거부했습니다(오류 ${code}). Smart App Control이나 AppLocker와 같은 앱 제어 정책이 서명되지 않은 프로그램을 차단합니다. 해당 정책에서 Skyward를 허용하거나 정책을 끈 후 다시 시도하세요.";

  static String m7(name) =>
      "앱이 두 번 연속 시작을 완료하지 못했습니다. 반복을 끊기 위해 프로필 ${name}의 선택을 해제하고 자동 설정을 건너뛰었습니다. 언제든지 다시 선택할 수 있습니다.";

  static String m8(url) => "${url}에서 프로필을 만드시겠습니까?";

  static String m9(count, label) =>
      "${Intl.plural(count, other: '사용자 지정 프로필은 하위 규칙을 지원하지 않아 SUB-RULE 규칙 ${label}개를 제외했습니다')}";

  static String m10(message) => "코어가 이 프록시를 해석할 수 없습니다: ${message}";

  static String m11(proxy, target) =>
      "${proxy}이(가) ${target}을(를) 거쳐 다시 ${proxy}(으)로 돌아오므로 다이얼이 순환합니다";

  static String m12(name) => "다른 프록시 또는 프록시 그룹이 이미 사용 중인 이름입니다: ${name}";

  static String m13(path) => "프록시 그룹이 서로를 순환 참조합니다: ${path}";

  static String m14(name) => "빈 폴백은 프록시여야 하지만 존재하지 않거나 프록시 그룹입니다: ${name}";

  static String m15(name, message) => "올바른 정규식이 아닙니다(${name}): ${message}";

  static String m16(name) => "존재하지 않는 다이얼러 프록시: ${name}";

  static String m17(names) => "존재하지 않는 프록시 공급자: ${names}";

  static String m18(names) => "존재하지 않는 프록시 또는 정책: ${names}";

  static String m19(name) => "내장 정책 이름이라 여기에서 사용할 수 없습니다: ${name}";

  static String m20(count) => "문제가 있는 항목 ${count}개, 이 프로필을 적용하면 실패할 수 있습니다";

  static String m21(count) => "${Intl.plural(count, other: '${count}일 전')}";

  static String m22(count) => "${Intl.plural(count, other: '${count}일 전')}";

  static String m23(label) => "선택한 ${label}을(를) 삭제하시겠습니까?";

  static String m24(label) => "이 ${label}을(를) 삭제하시겠습니까?";

  static String m25(label) => "${label} 상세 정보";

  static String m26(name) =>
      "${name}을(를) 거치는 다이얼이 이를 사용하는 프록시로 되돌아와 연결을 중단했습니다";

  static String m27(value, percent) => "직접 ${value} · ${percent}";

  static String m28(days, hours) => "${days}일 ${hours}시간";

  static String m29(hours, minutes) => "${hours}시간 ${minutes}분";

  static String m30(count) => "${count}분";

  static String m31(label) => "${label}을(를) 입력하세요";

  static String m32(label) => "${label}이(가) 이미 있습니다";

  static String m33(count) => "${count}개 항목 실패";

  static String m34(label, message) => "${label}: ${message}";

  static String m35(name) => "${name}: 이미 최신 상태입니다";

  static String m36(name) => "${name}: 업데이트됨";

  static String m37(count) => "${Intl.plural(count, other: '그룹 ${count}개')}";

  static String m38(count) => "${count}개 시간 초과";

  static String m39(action) => "이미 “${action}”에서 사용 중입니다. 저장하면 이쪽으로 옮겨집니다.";

  static String m40(modifiers) => "${modifiers} 중 하나 이상을 포함하세요";

  static String m41(count) => "${Intl.plural(count, other: '${count}시간 전')}";

  static String m42(count) => "${Intl.plural(count, other: '${count}시간 전')}";

  static String m43(target) => "올바르지 않은 정책: ${target}";

  static String m44(proxyName) => "올바르지 않은 프록시: ${proxyName}";

  static String m45(providerName) => "올바르지 않은 프록시 공급자: ${providerName}";

  static String m46(ruleSet) => "올바르지 않은 규칙 세트: ${ruleSet}";

  static String m47(subRule) => "올바르지 않은 SUB_RULE: ${subRule}";

  static String m48(count) => "${Intl.plural(count, other: '항목 ${count}개')}";

  static String m49(line, message) => "${line}행: ${message}";

  static String m50(appName) =>
      "1. 시스템 설정 > 개인정보 보호 및 보안을 엽니다\n2. 위치 서비스를 선택합니다\n3. 목록에서 ${appName}을(를) 찾아 체크합니다\n\n완료되면 앱으로 돌아와 계속하세요. 협조해 주셔서 감사합니다.";

  static String m51(label, max) => "${label}은(는) 최대 ${max}자까지 입력할 수 있습니다";

  static String m52(size) => "${size} 해제됨";

  static String m53(count) => "${Intl.plural(count, other: '${count}분 전')}";

  static String m54(count) => "${Intl.plural(count, other: '${count}분 전')}";

  static String m55(count) => "${Intl.plural(count, other: '${count}개월 전')}";

  static String m56(count) => "${Intl.plural(count, other: '${count}개월 전')}";

  static String m57(code) =>
      "서버가 접근을 거부했습니다(HTTP ${code}). 링크가 만료되었거나 자격 증명이 잘못되었을 수 있습니다";

  static String m58(code) => "서버가 요청을 거부했습니다(HTTP ${code})";

  static String m59(code) =>
      "이 주소에서 아무것도 찾지 못했습니다(HTTP ${code}). URL이 올바른지 확인하세요";

  static String m60(detail) => "네트워크 요청 실패: ${detail}";

  static String m61(code) => "서버에 문제가 발생했습니다(HTTP ${code}). 나중에 다시 시도하세요";

  static String m62(label) => "${label}이(가) 아직 없습니다";

  static String m63(label, min, max) => "${label}은(는) ${min}에서 ${max} 사이여야 합니다";

  static String m64(label) => "${label}은(는) 숫자여야 합니다";

  static String m65(label) => "${label}은(는) 1024에서 49151 사이여야 합니다";

  static String m66(port) => "포트 ${port}";

  static String m67(days) => "${Intl.plural(days, other: '${days}일 남음')}";

  static String m68(date, days) =>
      "${date} 만료, ${Intl.plural(days, other: '${days}일')} 남음";

  static String m69(time) => "${time} 업데이트";

  static String m70(label, profiles) =>
      "${label}은(는) 아직 ${profiles}에서 사용 중이며, 삭제하면 해당 프로필이 제대로 작동하지 않습니다. 삭제하시겠습니까?";

  static String m71(count, label) =>
      "${Intl.plural(count, other: '프록시 ${label}개')}";

  static String m72(name, count) => "${name} 외 (프록시 ${count}개)";

  static String m73(removed) =>
      "다음 프록시가 삭제됩니다: ${removed}. 이름이 바뀐 줄은 새 프록시로 간주되며, 삭제된 프록시를 지정한 사용자 지정 프로필에는 누락으로 표시됩니다. 그래도 적용하시겠습니까?";

  static String m74(removed, added) =>
      "다음 프록시가 삭제됩니다: ${removed}. 다음 프록시가 추가됩니다: ${added}. 이름이 바뀐 줄은 새 프록시로 간주되며, 삭제된 프록시를 지정한 사용자 지정 프로필에는 누락으로 표시됩니다. 그래도 적용하시겠습니까?";

  static String m75(label) =>
      "${label}은(는) 이 프로필의 규칙, 프록시 그룹, 다이얼러 프록시, DNS 또는 NTP에서 아직 참조 중이며, 삭제하면 작동하지 않게 됩니다. 삭제하시겠습니까?";

  static String m76(count, label) =>
      "${Intl.plural(count, other: '프록시 그룹 ${label}개')}";

  static String m77(value, percent) => "프록시 ${value} · ${percent}";

  static String m78(percent, upload, download) =>
      "${percent} · ↑ ${upload} ↓ ${download}";

  static String m79(pick, now) => "${now} 대신 ${pick}을(를) 선택합니다";

  static String m80(group) => "${group}에서 선택될 서버";

  static String m81(pick) => "${pick}을(를) 유지합니다";

  static String m82(number) => "조건 ${number}";

  static String m83(profile) => "“${profile}”이(가) 이 사이트들을 확인하려 합니다";

  static String m84(count) => "${Intl.plural(count, other: '서버 ${count}개')}";

  static String m85(profile) => "“${profile}”을(를) 삭제할까요?";

  static String m86(requests, used, cap) =>
      "오늘 확인: ${requests} · ${cap} 중 ${used}";

  static String m87(condition) => "${condition} 제외";

  static String m88(country) => "출구 ${country}";

  static String m89(member) => "${member} 경유";

  static String m90(scenario) => "시나리오 「${scenario}」에서";

  static String m91(title) =>
      "“${title}”은(는) 변경할 수 없습니다. 수정 내용은 사본에 저장되고, 사본이 실행 중인 시나리오가 됩니다.";

  static String m92(mode) => "경로는 규칙 모드에서 적용됩니다. 현재 연결은 ${mode} 모드입니다.";

  static String m93(profile) => "“${profile}”을(를) 추가했습니다";

  static String m94(node) => "${node}이(가) 작동을 멈췄습니다";

  static String m95(from, to) => "모드 ${from} → ${to}";

  static String m96(count) =>
      "${Intl.plural(count, other: '현재 서버 ${count}개 해당')}";

  static String m97(ms) => "${ms}ms 미만";

  static String m98(text) => "이름에 ${text}";

  static String m99(what) => "${what} 제외";

  static String m100(provider) => "${provider} 제공";

  static String m101(number) => "${number}단계";

  static String m102(tag) => "태그 ${tag}";

  static String m103(line, text) => "${line}행: ${text}";

  static String m104(check) => "확인 ${check}은(는) 사용되지 않아 실행되지 않습니다";

  static String m105(hosts) => "서드파티 사이트에 접속함: ${hosts}";

  static String m106(group) => "이 구성에는 ${group} 그룹이 없습니다";

  static String m107(group) => "${group}의 서버 중 필터를 통과하는 것이 없습니다";

  static String m108(tag) => "태그 ${tag}은(는) 사용되지 않습니다";

  static String m109(tier, group) =>
      "현재 ${group}의 서버 중 “${tier}”에 해당하는 것이 없습니다";

  static String m110(tier, after) =>
      "“${tier}”은(는) “${after}”와 조건이 같아 아무것도 들어가지 않습니다";

  static String m111(name, count) => "${name} 외 ${count}개";

  static String m112(keys) => "가져왔습니다. 다음 항목은 직접 수정했으므로 내 값을 유지했습니다: ${keys}";

  static String m113(mode) => "모드: ${mode}";

  static String m114(node) => "${node}에 머뭅니다. 장애가 날 때만 벗어나고 복구되면 돌아옵니다.";

  static String m115(kind) => "네트워크: ${kind}";

  static String m116(condition) => "${condition}만";

  static String m117(tier) => "확인 후 \'${tier}\'에 들 수 있음";

  static String m118(node) => "고정됨: ${node}";

  static String m119(error) => "동작 오류: ${error}";

  static String m120(profile) => "${profile} 동작을 찾을 수 없어 기본값을 사용합니다";

  static String m121(error) => "라우팅 상태를 저장할 수 없습니다: ${error}";

  static String m122(tier) => "“${tier}” 서버로 이동";

  static String m123(from) => "서버를 변경했습니다. ${from}은(는) 15분간 제외됩니다";

  static String m124(from) => "${from}이(가) 작동을 멈춰 최적의 예비 서버로 전환";

  static String m125(from, gain) => "${from}에서 전환: ${gain}ms 더 빠름";

  static String m126(node) => "시나리오가 ${node}을(를) 유지 중";

  static String m127(node) => "${node}이(가) 이 그룹에 없습니다";

  static String m128(limit) => "전환 한도 도달 (시간당 ${limit}회)";

  static String m129(mode) => "사용 안 함: ${mode} 모드";

  static String m130(from) => "${from}은(는) 더 이상 후보가 아닙니다";

  static String m131(kind) => "네트워크가 \'${kind}\'인 동안 일시 중지: 확인도 전환도 하지 않습니다";

  static String m132(route, error) =>
      "경로 \'${route}\'을(를) 적용하지 못했습니다: ${error}";

  static String m133(route) =>
      "경로 \'${route}\'을(를) 건너뛰었습니다. 같은 이름의 그룹이 이미 있습니다.";

  static String m134(route, to) =>
      "경로 \'${route}\'이(가) 트래픽을 보내는 \'${to}\'이(가) 프로필에 없습니다.";

  static String m135(node) => "시나리오가 ${node}(으)로 전환합니다";

  static String m136(node) => "고정된 서버 ${node}(으)로 전환";

  static String m137(node) => "작동하는 서버가 없어 ${node}(으)로 대체";

  static String m138(scenario) =>
      "시나리오 \'${scenario}\'의 경로가 이 그룹을 만들었습니다. 수정이나 삭제는 그곳에서 하세요.";

  static String m139(scenario) => "현재 이 그룹은 시나리오 \'${scenario}\'이(가) 제어합니다.";

  static String m140(count, total) => "${total}개 중 ${count}개 일치";

  static String m141(node) => "확인되면 ${node}(으)로 전환합니다";

  static String m142(node, gain) => "${gain}ms 더 빠른 상태가 유지되면 ${node}(으)로 전환합니다";

  static String m143(node, minutes) => "${minutes}분 후 ${node}(으)로 전환할 수 있습니다";

  static String m144(name) => "확인 ${name}";

  static String m145(name) => "네트워크 진단 ${name}";

  static String m146(count) =>
      "${Intl.plural(count, other: '이 그룹의 서버 ${count}개 중에서 고릅니다.')}";

  static String m147(count) => "설정 ${count}개를 변경했습니다. VPN을 다시 시작해야 합니다";

  static String m148(count) => "${count}개 규칙에 히트";

  static String m149(count, upload, download) =>
      "${count} · ↑ ${upload} ↓ ${download}";

  static String m150(percent, count) => "히트 트래픽의 ${percent} · ${count}";

  static String m151(count, label) =>
      "${Intl.plural(count, other: '규칙 ${label}개')}";

  static String m152(appName) => "${appName} (안전 모드)";

  static String m153(count) => "${Intl.plural(count, other: '${count}초')}";

  static String m154(count) => "${count}개 적용 중";

  static String m155(count) => "${Intl.plural(count, other: '문제 ${count}건')}";

  static String m156(time) => "확인 시각: ${time}";

  static String m157(count) => "${Intl.plural(count, other: '설정 ${count}개')}";

  static String m158(link) => "읽을 수 있는 프록시가 없습니다: ${link}";

  static String m159(label) => "${label}은(는) 하나만 입력해야 합니다";

  static String m160(value) => "최고 ${value}";

  static String m161(date, value) => "최고 ${date} · ${value}";

  static String m162(hour, value) => "피크 ${hour}:00 · ${value}";

  static String m163(value) => "합계 ${value}";

  static String m164(transport) => "${transport} 요청 헤더";

  static String m165(label) => "${label}은(는) URL이어야 합니다";

  static String m166(week, year) => "${year}년 ${week}주차";

  static String m167(month, day) => "${month}/${day} 주간";

  static String m168(count) => "${Intl.plural(count, other: '${count}년 전')}";

  static String m169(count) => "${Intl.plural(count, other: '${count}년 전')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("정보"),
    "accessControl": MessageLookupByLibrary.simpleMessage("접근 제어"),
    "accessControlAllowDesc": MessageLookupByLibrary.simpleMessage(
      "선택한 앱만 VPN을 거칩니다",
    ),
    "accessControlDesc": MessageLookupByLibrary.simpleMessage(
      "접근 제어는 프록시를 사용할 앱을 선택합니다.",
    ),
    "accessControlDisabledDesc": MessageLookupByLibrary.simpleMessage(
      "앱 접근 제어가 꺼져 있습니다",
    ),
    "accessControlNotAllowDesc": MessageLookupByLibrary.simpleMessage(
      "선택한 앱은 VPN에서 제외됩니다",
    ),
    "accessControlSelectedCount": m0,
    "account": MessageLookupByLibrary.simpleMessage("계정"),
    "acknowledgments": MessageLookupByLibrary.simpleMessage("감사의 글"),
    "acknowledgmentsDesc": MessageLookupByLibrary.simpleMessage(
      "Skyward는 chen08209의 FlClash에서 분기되었으며 MetaCubeX의 mihomo (Clash.Meta) 코어를 기반으로 합니다. 두 프로젝트 모두 GPL-3.0으로 배포됩니다.",
    ),
    "action": MessageLookupByLibrary.simpleMessage("동작"),
    "actionDelayTest": MessageLookupByLibrary.simpleMessage("모든 지연 테스트"),
    "actionDirectMode": MessageLookupByLibrary.simpleMessage("직접 모드"),
    "actionGlobalMode": MessageLookupByLibrary.simpleMessage("전역 모드"),
    "actionMode": MessageLookupByLibrary.simpleMessage("모드 전환"),
    "actionProxy": MessageLookupByLibrary.simpleMessage("시스템 프록시"),
    "actionRuleMode": MessageLookupByLibrary.simpleMessage("규칙 모드"),
    "actionStart": MessageLookupByLibrary.simpleMessage("시작/중지"),
    "actionTun": MessageLookupByLibrary.simpleMessage("TUN"),
    "actionUpdateProfiles": MessageLookupByLibrary.simpleMessage("프로필 업데이트"),
    "actionView": MessageLookupByLibrary.simpleMessage("표시/숨기기"),
    "adBlockDescription": MessageLookupByLibrary.simpleMessage(
      "일반적인 광고·추적 도메인을 차단합니다. 규칙은 구독 규칙보다 먼저 적용됩니다.",
    ),
    "add": MessageLookupByLibrary.simpleMessage("추가"),
    "addCustomProxy": MessageLookupByLibrary.simpleMessage("프록시 추가"),
    "addFilters": MessageLookupByLibrary.simpleMessage("필터 추가"),
    "addNodes": MessageLookupByLibrary.simpleMessage("노드 추가"),
    "addOverrideEntry": MessageLookupByLibrary.simpleMessage("덮어쓰기 항목 추가"),
    "addProfile": MessageLookupByLibrary.simpleMessage("프로필 추가"),
    "addProxyGroup": MessageLookupByLibrary.simpleMessage("프록시 그룹 추가"),
    "addRule": MessageLookupByLibrary.simpleMessage("규칙 추가"),
    "addSettingEntry": MessageLookupByLibrary.simpleMessage("설정 추가"),
    "addSsid": MessageLookupByLibrary.simpleMessage("SSID 추가"),
    "addToLocalProxies": MessageLookupByLibrary.simpleMessage("로컬 프록시에 추가"),
    "addedRules": MessageLookupByLibrary.simpleMessage("추가한 규칙"),
    "addedToLocalProxies": m1,
    "additionalParameters": MessageLookupByLibrary.simpleMessage("추가 매개변수"),
    "additionalPrefix": MessageLookupByLibrary.simpleMessage("이름 접두사"),
    "additionalSuffix": MessageLookupByLibrary.simpleMessage("이름 접미사"),
    "address": MessageLookupByLibrary.simpleMessage("주소"),
    "addressHelp": MessageLookupByLibrary.simpleMessage("WebDAV 서버 주소"),
    "addressTip": MessageLookupByLibrary.simpleMessage("올바른 WebDAV 주소를 입력하세요"),
    "advanced": MessageLookupByLibrary.simpleMessage("Advanced"),
    "advancedConfig": MessageLookupByLibrary.simpleMessage("고급 구성"),
    "advancedConfigDesc": MessageLookupByLibrary.simpleMessage(
      "고급 구성에는 DNS, 추가한 규칙, 스크립트가 포함됩니다.",
    ),
    "advancedHint": MessageLookupByLibrary.simpleMessage("Advanced users only"),
    "ageEncryptedProfile": MessageLookupByLibrary.simpleMessage("암호화된 프로필"),
    "ageSecretKey": MessageLookupByLibrary.simpleMessage("age 비밀 키"),
    "ageSecretKeyRequiredTip": MessageLookupByLibrary.simpleMessage(
      "이 프로필은 age로 암호화되어 있어 복호화하려면 age 비밀 키가 필요합니다",
    ),
    "agree": MessageLookupByLibrary.simpleMessage("동의"),
    "allRecords": MessageLookupByLibrary.simpleMessage("전체 기록"),
    "allReferencedProxies": MessageLookupByLibrary.simpleMessage("참조된 모든 프록시"),
    "allReferencedProxyProviders": MessageLookupByLibrary.simpleMessage(
      "참조된 모든 프록시 공급자",
    ),
    "allowBypass": MessageLookupByLibrary.simpleMessage("앱의 VPN 우회 허용"),
    "allowBypassDesc": MessageLookupByLibrary.simpleMessage(
      "앱이 자체 VPN을 연결해 이 VPN을 우회할 수 있습니다.",
    ),
    "allowLan": MessageLookupByLibrary.simpleMessage("LAN 접속 허용"),
    "allowedIps": MessageLookupByLibrary.simpleMessage("허용 IP"),
    "alreadyInLocalProxies": m2,
    "answers": MessageLookupByLibrary.simpleMessage("응답"),
    "app": MessageLookupByLibrary.simpleMessage("앱"),
    "appAccessControl": MessageLookupByLibrary.simpleMessage("앱 접근 제어"),
    "appIconDesign": MessageLookupByLibrary.simpleMessage("앱 아이콘 디자인"),
    "appProxiesEmpty": MessageLookupByLibrary.simpleMessage("로컬 프록시 없음"),
    "appearance": MessageLookupByLibrary.simpleMessage("Appearance"),
    "appendSystemDns": MessageLookupByLibrary.simpleMessage("시스템 DNS 추가"),
    "applyRestartVpn": MessageLookupByLibrary.simpleMessage(
      "Apply & restart VPN",
    ),
    "authentication": MessageLookupByLibrary.simpleMessage("인증"),
    "authenticationDesc": MessageLookupByLibrary.simpleMessage(
      "인증을 켜면 로컬 프록시 포트에서 사용자 이름과 비밀번호를 요구합니다.",
    ),
    "authenticationSystemProxyDesc": MessageLookupByLibrary.simpleMessage(
      "인증이 켜져 있는 동안에는 시스템 프록시가 적용되지 않습니다.",
    ),
    "authorize": MessageLookupByLibrary.simpleMessage("허용"),
    "authorized": MessageLookupByLibrary.simpleMessage("허용됨"),
    "auto": MessageLookupByLibrary.simpleMessage("자동"),
    "autoCheckUpdate": MessageLookupByLibrary.simpleMessage("업데이트 자동 확인"),
    "autoCloseConnections": MessageLookupByLibrary.simpleMessage("연결 자동 종료"),
    "autoCloseConnectionsDesc": MessageLookupByLibrary.simpleMessage(
      "연결 자동 종료는 프록시를 전환할 때 열려 있는 연결을 끊습니다.",
    ),
    "autoInclude": MessageLookupByLibrary.simpleMessage("자동 포함"),
    "autoLaunch": MessageLookupByLibrary.simpleMessage("자동 실행"),
    "autoRun": MessageLookupByLibrary.simpleMessage("자동 시작"),
    "autoRunDesc": MessageLookupByLibrary.simpleMessage(
      "자동 시작은 앱을 열 때 프록시를 시작합니다.",
    ),
    "autoSetSystemDns": MessageLookupByLibrary.simpleMessage("시스템 DNS 자동 설정"),
    "autoUpdate": MessageLookupByLibrary.simpleMessage("자동 업데이트"),
    "autoUpdateInterval": MessageLookupByLibrary.simpleMessage("자동 업데이트 간격"),
    "back": MessageLookupByLibrary.simpleMessage("뒤로"),
    "backgroundBlur": MessageLookupByLibrary.simpleMessage("배경 흐림"),
    "backup": MessageLookupByLibrary.simpleMessage("백업"),
    "backupAndRestore": MessageLookupByLibrary.simpleMessage("백업 및 복원"),
    "backupCount": MessageLookupByLibrary.simpleMessage("백업 수"),
    "backupFromNewerVersion": MessageLookupByLibrary.simpleMessage(
      "이 백업은 더 최신 버전의 앱에서 만들어졌습니다. 복원하기 전에 앱을 업데이트하세요",
    ),
    "backupFullDesc": MessageLookupByLibrary.simpleMessage(
      "설정, 노드, 구독, 규칙 및 데이터베이스 내보내기",
    ),
    "backupIntegrityNote": MessageLookupByLibrary.simpleMessage(
      "아카이브를 만들기 전에 데이터 무결성을 확인합니다.",
    ),
    "backupIntent": MessageLookupByLibrary.simpleMessage("다음 데이터를 묶어 저장합니다."),
    "backupName": MessageLookupByLibrary.simpleMessage("백업 이름"),
    "backupRecords": MessageLookupByLibrary.simpleMessage("백업 기록"),
    "backupScopeAll": MessageLookupByLibrary.simpleMessage("전체 데이터"),
    "backupScopeAllDesc": MessageLookupByLibrary.simpleMessage(
      "설정, 노드, 구독, 규칙 및 데이터베이스",
    ),
    "backupScopeConfig": MessageLookupByLibrary.simpleMessage("앱 설정"),
    "backupScopeConfigDesc": MessageLookupByLibrary.simpleMessage(
      "환경 설정 및 구성 매개변수",
    ),
    "backupScopeCurrent": MessageLookupByLibrary.simpleMessage("백업 범위"),
    "backupScopeDatabase": MessageLookupByLibrary.simpleMessage("핵심 데이터베이스"),
    "backupScopeDatabaseDesc": MessageLookupByLibrary.simpleMessage(
      "앱 영구 데이터베이스",
    ),
    "backupScopeOther": MessageLookupByLibrary.simpleMessage("기타 영구 데이터"),
    "backupScopeOtherDesc": MessageLookupByLibrary.simpleMessage(
      "복원에 필요한 기타 데이터",
    ),
    "backupScopeProfiles": MessageLookupByLibrary.simpleMessage("프로필"),
    "backupScopeProfilesDesc": MessageLookupByLibrary.simpleMessage(
      "프로필 설정 및 관련 정보",
    ),
    "backupScopeRules": MessageLookupByLibrary.simpleMessage("규칙"),
    "backupScopeRulesDesc": MessageLookupByLibrary.simpleMessage(
      "규칙 세트 및 사용자 규칙",
    ),
    "backupScopeSubscriptions": MessageLookupByLibrary.simpleMessage("구독"),
    "backupScopeSubscriptionsDesc": MessageLookupByLibrary.simpleMessage(
      "구독 설정 및 저장된 데이터",
    ),
    "backupSize": MessageLookupByLibrary.simpleMessage("백업 크기"),
    "backupSuccess": MessageLookupByLibrary.simpleMessage("백업 완료"),
    "backupTime": MessageLookupByLibrary.simpleMessage("백업 시간"),
    "backupType": MessageLookupByLibrary.simpleMessage("백업 유형"),
    "basicInfo": MessageLookupByLibrary.simpleMessage("기본 정보"),
    "basicStrategy": MessageLookupByLibrary.simpleMessage("기본 전략"),
    "batchAdd": MessageLookupByLibrary.simpleMessage("일괄 추가"),
    "batchImport": MessageLookupByLibrary.simpleMessage("일괄 가져오기"),
    "batchLinkInputTip": MessageLookupByLibrary.simpleMessage("한 줄에 링크 하나씩"),
    "batchListInputTip": MessageLookupByLibrary.simpleMessage(
      "한 줄에 하나씩 또는 쉼표로 구분하여 입력하세요",
    ),
    "batchMapInputTip": MessageLookupByLibrary.simpleMessage(
      "한 줄에 하나씩, 키, 공백, 값 순서로 입력하세요",
    ),
    "batchPreviewTip": m3,
    "batchUrlInputTip": MessageLookupByLibrary.simpleMessage("한 줄에 URL 하나씩"),
    "batteryOptimizationDesc": MessageLookupByLibrary.simpleMessage(
      "배터리 최적화를 무시하면 앱이 백그라운드에서 계속 실행됩니다.",
    ),
    "bind": MessageLookupByLibrary.simpleMessage("연결"),
    "bindWebDAV": MessageLookupByLibrary.simpleMessage("WebDAV 연결"),
    "blacklistMode": MessageLookupByLibrary.simpleMessage("블랙리스트 모드"),
    "blockConnection": MessageLookupByLibrary.simpleMessage("연결 차단"),
    "brightness": MessageLookupByLibrary.simpleMessage("밝기"),
    "browseRemote": MessageLookupByLibrary.simpleMessage("원격 백업 찾아보기"),
    "bypassDomain": MessageLookupByLibrary.simpleMessage("우회 도메인"),
    "bypassDomainDesc": MessageLookupByLibrary.simpleMessage(
      "우회 도메인은 시스템 프록시가 켜져 있을 때만 적용됩니다.",
    ),
    "bypassDomainRequiresSystemProxy": MessageLookupByLibrary.simpleMessage(
      "Enable system proxy first",
    ),
    "bypassPrivateRoute": MessageLookupByLibrary.simpleMessage("사설 주소 우회"),
    "bypassPrivateRouteDesc": MessageLookupByLibrary.simpleMessage(
      "사설 주소 우회를 켜면 LAN, 루프백, 멀티캐스트 주소는 TUN을 거치지 않습니다.",
    ),
    "cache": MessageLookupByLibrary.simpleMessage("캐시"),
    "cacheAlgorithm": MessageLookupByLibrary.simpleMessage("캐시 알고리즘"),
    "cacheCorrupt": MessageLookupByLibrary.simpleMessage(
      "캐시가 손상되었습니다. 지우시겠습니까?",
    ),
    "cacheMaxSize": MessageLookupByLibrary.simpleMessage("캐시 크기"),
    "cameraPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "QR 코드를 스캔하려면 시스템 설정에서 카메라 접근을 허용하거나, 앨범에서 QR 코드 이미지를 선택하세요.",
    ),
    "cameraPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "카메라 권한 필요",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage("카메라를 사용할 수 없음"),
    "cancel": MessageLookupByLibrary.simpleMessage("취소"),
    "cancelSelectAll": MessageLookupByLibrary.simpleMessage("모두 선택 해제"),
    "cannotSave": MessageLookupByLibrary.simpleMessage("저장할 수 없음"),
    "capsule": MessageLookupByLibrary.simpleMessage("캡슐"),
    "changeProxyFailedTip": MessageLookupByLibrary.simpleMessage(
      "프록시를 전환하지 못해 이전 선택을 복원했습니다",
    ),
    "changelogBreaking": MessageLookupByLibrary.simpleMessage("호환성 변경"),
    "changelogFeatures": MessageLookupByLibrary.simpleMessage("새로운 기능"),
    "changelogFixes": MessageLookupByLibrary.simpleMessage("버그 수정"),
    "changelogPerformance": MessageLookupByLibrary.simpleMessage("성능"),
    "changelogReverts": MessageLookupByLibrary.simpleMessage("되돌림"),
    "checkCertificate": MessageLookupByLibrary.simpleMessage("TLS 인증서 검증"),
    "checkCertificateDesc": MessageLookupByLibrary.simpleMessage(
      "TLS 검증을 끄면 구독과 백업이 중간자 공격에 노출됩니다.",
    ),
    "checkUpdate": MessageLookupByLibrary.simpleMessage("업데이트 확인"),
    "checkUpdateError": MessageLookupByLibrary.simpleMessage("이미 최신 버전입니다"),
    "cipher": MessageLookupByLibrary.simpleMessage("암호화 방식"),
    "clearCache": MessageLookupByLibrary.simpleMessage("캐시 지우기"),
    "clearData": MessageLookupByLibrary.simpleMessage("데이터 지우기"),
    "clearDataAndExitTip": MessageLookupByLibrary.simpleMessage(
      "모든 프로필, 설정, 로컬 데이터를 삭제한 후 앱을 종료합니다. 앱을 다시 열면 처음부터 시작합니다.",
    ),
    "clearDataFailed": m4,
    "clearDnsCache": MessageLookupByLibrary.simpleMessage("DNS 캐시 지우기"),
    "clearDnsCacheFailed": MessageLookupByLibrary.simpleMessage(
      "DNS 캐시를 지우지 못했습니다",
    ),
    "clearSearch": MessageLookupByLibrary.simpleMessage("검색 지우기"),
    "clientFingerprint": MessageLookupByLibrary.simpleMessage("클라이언트 핑거프린트"),
    "clipboardExport": MessageLookupByLibrary.simpleMessage("클립보드로 내보내기"),
    "clipboardImport": MessageLookupByLibrary.simpleMessage("클립보드에서 가져오기"),
    "clipboardWriteFailed": MessageLookupByLibrary.simpleMessage(
      "클립보드에 복사하지 못했습니다. 선택 영역이 너무 클 수 있습니다",
    ),
    "close": MessageLookupByLibrary.simpleMessage("닫기"),
    "closeConnections": MessageLookupByLibrary.simpleMessage("연결 종료"),
    "color": MessageLookupByLibrary.simpleMessage("색상"),
    "colorStyle": MessageLookupByLibrary.simpleMessage("색상 스타일"),
    "colorsSection": MessageLookupByLibrary.simpleMessage("색상"),
    "columns": MessageLookupByLibrary.simpleMessage("열"),
    "compact": MessageLookupByLibrary.simpleMessage("간결하게"),
    "compatible": MessageLookupByLibrary.simpleMessage("호환 모드"),
    "configuration": MessageLookupByLibrary.simpleMessage("Configuration"),
    "confirm": MessageLookupByLibrary.simpleMessage("확인"),
    "confirmClearAllData": MessageLookupByLibrary.simpleMessage(
      "모든 데이터를 지우시겠습니까?",
    ),
    "confirmDeleteProxyGroup": MessageLookupByLibrary.simpleMessage(
      "이 프록시 그룹을 삭제하시겠습니까?",
    ),
    "confirmExitWindow": MessageLookupByLibrary.simpleMessage("현재 창을 닫으시겠습니까?"),
    "confirmForceCrashCore": MessageLookupByLibrary.simpleMessage(
      "코어를 강제로 비정상 종료시키시겠습니까?",
    ),
    "congestionControl": MessageLookupByLibrary.simpleMessage("혼잡 제어"),
    "congestionController": MessageLookupByLibrary.simpleMessage("TCP 혼잡 제어"),
    "congestionControllerDesc": MessageLookupByLibrary.simpleMessage(
      "TCP 혼잡 제어는 mips 스택에서만 작동합니다.",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("연결됨"),
    "connecting": MessageLookupByLibrary.simpleMessage("연결 중…"),
    "connection": MessageLookupByLibrary.simpleMessage("연결"),
    "connectionCount": m5,
    "connectionStats": MessageLookupByLibrary.simpleMessage("연결 통계"),
    "connectionStatsDesc": MessageLookupByLibrary.simpleMessage(
      "실시간 연결, 최근 요청, DNS 쿼리",
    ),
    "connections": MessageLookupByLibrary.simpleMessage("연결"),
    "connectivity": MessageLookupByLibrary.simpleMessage("연결 상태: "),
    "content": MessageLookupByLibrary.simpleMessage("내용"),
    "contentNotEmpty": MessageLookupByLibrary.simpleMessage("내용을 입력하세요"),
    "controlGlobalAddedRules": MessageLookupByLibrary.simpleMessage(
      "전역 추가 규칙 관리",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("복사"),
    "copyEnvVar": MessageLookupByLibrary.simpleMessage("환경 변수 복사"),
    "copyLink": MessageLookupByLibrary.simpleMessage("링크 복사"),
    "copySuccess": MessageLookupByLibrary.simpleMessage("복사했습니다"),
    "core": MessageLookupByLibrary.simpleMessage("코어"),
    "coreBlockedByPolicyTip": m6,
    "coreBlockedBySmartAppControlTip": MessageLookupByLibrary.simpleMessage(
      "서명되지 않아 Windows Smart App Control이 SkywardCore.exe를 차단했습니다. Windows 보안 → 앱 및 브라우저 컨트롤 → Smart App Control 설정에서 끔을 선택한 후 Skyward를 다시 시작하세요. Smart App Control은 Windows를 다시 설치하지 않으면 다시 켤 수 없습니다.",
    ),
    "coreStatus": MessageLookupByLibrary.simpleMessage("코어 상태"),
    "coreVersion": MessageLookupByLibrary.simpleMessage("코어 버전"),
    "country": MessageLookupByLibrary.simpleMessage("지역"),
    "crashDetected": MessageLookupByLibrary.simpleMessage("비정상 종료 감지됨"),
    "crashDetectedTip": m7,
    "crashTest": MessageLookupByLibrary.simpleMessage("비정상 종료 테스트"),
    "create": MessageLookupByLibrary.simpleMessage("만들기"),
    "createBackupDesc": MessageLookupByLibrary.simpleMessage(
      "설정, 노드, 구독, 규칙 및 데이터베이스 내보내기",
    ),
    "createFullBackup": MessageLookupByLibrary.simpleMessage("전체 백업 만들기"),
    "createProfileFromUrlTip": m8,
    "creationTime": MessageLookupByLibrary.simpleMessage("생성 시간"),
    "currentOutboundDesc": MessageLookupByLibrary.simpleMessage(
      "시작 버튼이 있어 제거할 수 없습니다",
    ),
    "currentVersion": MessageLookupByLibrary.simpleMessage("현재 버전"),
    "custom": MessageLookupByLibrary.simpleMessage("사용자 지정"),
    "customColor": MessageLookupByLibrary.simpleMessage("사용자 지정 색상"),
    "customImportDroppedSubRules": m9,
    "customIssueCoreRejected": m10,
    "customIssueDialerLoop": m11,
    "customIssueDuplicateName": m12,
    "customIssueEmptyName": MessageLookupByLibrary.simpleMessage("이름이 비어 있습니다"),
    "customIssueGroupLoop": m13,
    "customIssueInvalidEmptyFallback": m14,
    "customIssueInvalidFilter": m15,
    "customIssueMissingDialer": m16,
    "customIssueMissingProviders": m17,
    "customIssueMissingProxies": m18,
    "customIssueNoProxySource": MessageLookupByLibrary.simpleMessage(
      "선택한 프록시나 프록시 공급자가 없어 코어가 이 그룹을 거부합니다",
    ),
    "customIssueReservedName": m19,
    "customIssuesSummary": m20,
    "customProfile": MessageLookupByLibrary.simpleMessage("사용자 지정"),
    "customProfileDesc": MessageLookupByLibrary.simpleMessage(
      "앱 프록시와 다른 프로필로 프록시 그룹과 규칙을 조합합니다",
    ),
    "customProfileResources": MessageLookupByLibrary.simpleMessage(
      "사용자 지정 프로필 리소스",
    ),
    "customProfileResourcesDesc": MessageLookupByLibrary.simpleMessage(
      "사용자 지정 프로필 리소스는 직접 추가해 사용자 지정 프로필에서 쓰는 프록시, 규칙 공급자, 필터, 아이콘 세트입니다.",
    ),
    "cut": MessageLookupByLibrary.simpleMessage("잘라내기"),
    "dark": MessageLookupByLibrary.simpleMessage("다크"),
    "dashboard": MessageLookupByLibrary.simpleMessage("대시보드"),
    "dashboardAddableSection": MessageLookupByLibrary.simpleMessage("추가 가능"),
    "dashboardSplitStack": MessageLookupByLibrary.simpleMessage("스택 풀기"),
    "data": MessageLookupByLibrary.simpleMessage("Data"),
    "dataBackupCenter": MessageLookupByLibrary.simpleMessage("데이터 백업 센터"),
    "dataVersion": MessageLookupByLibrary.simpleMessage("데이터 버전"),
    "database": MessageLookupByLibrary.simpleMessage("데이터베이스"),
    "databaseWriteFailedTip": MessageLookupByLibrary.simpleMessage(
      "변경 사항을 저장하지 못해 되돌렸습니다",
    ),
    "day": MessageLookupByLibrary.simpleMessage("일"),
    "daysAgo": m21,
    "daysAgoShort": m22,
    "defaultSelected": MessageLookupByLibrary.simpleMessage("기본 선택"),
    "defaultText": MessageLookupByLibrary.simpleMessage("기본값"),
    "definitionNotMap": MessageLookupByLibrary.simpleMessage(
      "구성은 이름과 유형이 있는 YAML 매핑이어야 합니다",
    ),
    "delay": MessageLookupByLibrary.simpleMessage("지연"),
    "delayFailed": MessageLookupByLibrary.simpleMessage("실패"),
    "delayTest": MessageLookupByLibrary.simpleMessage("지연 테스트"),
    "delayTestTimeout": MessageLookupByLibrary.simpleMessage("지연 테스트 시간 제한"),
    "delete": MessageLookupByLibrary.simpleMessage("삭제"),
    "deleteBackup": MessageLookupByLibrary.simpleMessage("백업 기록 삭제"),
    "deleteBackupConfirm": MessageLookupByLibrary.simpleMessage(
      "이 기록을 삭제할까요? 로컬 파일은 삭제되지 않습니다.",
    ),
    "deleteMultipTip": m23,
    "deleteTip": m24,
    "desc": MessageLookupByLibrary.simpleMessage(
      "ClashMeta 기반의 멀티 플랫폼 프록시 클라이언트로, 간편하게 사용할 수 있으며 오픈 소스이고 광고가 없습니다.",
    ),
    "descRust": MessageLookupByLibrary.simpleMessage(
      "자체 개발한 Rust 코어 기반의 멀티 플랫폼 프록시 클라이언트로, 간편하게 사용할 수 있으며 오픈 소스이고 광고가 없습니다.",
    ),
    "destination": MessageLookupByLibrary.simpleMessage("목적지"),
    "destinationGeoIP": MessageLookupByLibrary.simpleMessage("목적지 GeoIP"),
    "destinationIPASN": MessageLookupByLibrary.simpleMessage("목적지 IP ASN"),
    "details": m25,
    "detectionTip": MessageLookupByLibrary.simpleMessage(
      "서드파티 API에 의존하므로 참고용으로만 사용하세요",
    ),
    "developerMode": MessageLookupByLibrary.simpleMessage("개발자 모드"),
    "developerModeEnableTip": MessageLookupByLibrary.simpleMessage(
      "개발자 모드가 켜졌습니다.",
    ),
    "diagnostics": MessageLookupByLibrary.simpleMessage("진단"),
    "dialerProxy": MessageLookupByLibrary.simpleMessage("다이얼러 프록시"),
    "dialerProxyDesc": MessageLookupByLibrary.simpleMessage(
      "다이얼러 프록시는 NTP 서버에 연결할 때 사용하는 아웃바운드입니다.",
    ),
    "dialerProxyLoopStopped": m26,
    "direct": MessageLookupByLibrary.simpleMessage("직접"),
    "directShare": m27,
    "disableIcmpForwarding": MessageLookupByLibrary.simpleMessage(
      "ICMP 전달 사용 안 함",
    ),
    "disableIcmpForwardingDesc": MessageLookupByLibrary.simpleMessage(
      "ICMP 전달을 끄면 TUN이 ping에 직접 응답하므로 ping에 실제 지연 시간이 표시되지 않습니다.",
    ),
    "disableKeepAlive": MessageLookupByLibrary.simpleMessage(
      "TCP 킵얼라이브 사용 안 함",
    ),
    "disableUDP": MessageLookupByLibrary.simpleMessage("UDP 사용 안 함"),
    "disabled": MessageLookupByLibrary.simpleMessage("사용 안 함"),
    "discardChanges": MessageLookupByLibrary.simpleMessage("변경 사항을 취소하시겠습니까?"),
    "disclaimer": MessageLookupByLibrary.simpleMessage("면책 조항"),
    "disclaimerAcceptContent": MessageLookupByLibrary.simpleMessage(
      "본 소프트웨어를 설치, 복사 또는 사용하면 이 문서 전체를 읽고 동의한 것으로 간주합니다. 어느 조항이라도 동의하지 않는 경우 즉시 본 소프트웨어의 사용을 중단하고 삭제하세요.",
    ),
    "disclaimerAcceptTitle": MessageLookupByLibrary.simpleMessage("동의"),
    "disclaimerAcknowledgeLabel": MessageLookupByLibrary.simpleMessage(
      "이 문구를 읽고 이해했습니다",
    ),
    "disclaimerAcknowledgeTip": MessageLookupByLibrary.simpleMessage(
      "내용을 이해했는지 확인하기 위해 다음 문구를 읽고 아래 항목에 체크하세요.",
    ),
    "disclaimerAcknowledgeTitle": MessageLookupByLibrary.simpleMessage("문구 확인"),
    "disclaimerChangesContent": MessageLookupByLibrary.simpleMessage(
      "개발자는 릴리스와 함께 본 문서를 개정할 수 있으며, 개정 내용은 해당 릴리스가 공개되는 시점에 효력이 발생합니다. 업데이트 후에도 본 소프트웨어를 계속 사용하면 개정된 문서를 수락한 것으로 간주합니다.",
    ),
    "disclaimerChangesTitle": MessageLookupByLibrary.simpleMessage("본 문서의 변경"),
    "disclaimerDesc": MessageLookupByLibrary.simpleMessage(
      "Skyward(이하 “본 소프트웨어”)를 사용하기 전에 이 문서를 주의 깊게 읽고 모든 내용을 이해했는지 확인하세요. “동의”를 누르면 아래 모든 조항을 읽고 이해했으며 수락한 것으로 간주합니다. 동의하지 않으면 “종료”를 누르고 본 소프트웨어의 사용을 중단하세요.",
    ),
    "disclaimerLiabilityContent": MessageLookupByLibrary.simpleMessage(
      "관련 법률이 허용하는 최대 범위에서, 개발자와 기여자는 본 소프트웨어의 사용 또는 사용 불능으로 발생하는 직접, 간접, 부수적, 특별, 징벌적 또는 결과적 손해에 대해 책임을 지지 않습니다. 여기에는 데이터 손실, 기기 손상, 네트워크 장애, 사업 중단, 이익 손실 및 그로 인한 법적 분쟁이 포함되며 이에 국한되지 않고, 그러한 손해의 가능성을 사전에 통지받은 경우에도 마찬가지입니다.",
    ),
    "disclaimerLiabilityTitle": MessageLookupByLibrary.simpleMessage("책임의 제한"),
    "disclaimerLicenseContent": MessageLookupByLibrary.simpleMessage(
      "본 소프트웨어는 GPL-3.0 라이선스로 공개된 오픈 소스입니다. 파생 저작물도 GPL-3.0으로 배포하고 원저작권 고지를 유지해야 하는 라이선스 조건을 준수하는 한 자유롭게 사용, 수정, 배포할 수 있습니다.\n\nClash.Meta 코어를 포함한 본 소프트웨어의 제3자 구성 요소는 각자의 라이선스를 따릅니다. 원저작자는 수정 또는 재배포된 버전에서 발생하는 어떠한 문제에도 책임을 지지 않습니다.",
    ),
    "disclaimerLicenseTitle": MessageLookupByLibrary.simpleMessage(
      "오픈 소스 라이선스",
    ),
    "disclaimerNoServiceStatement": MessageLookupByLibrary.simpleMessage(
      "본 소프트웨어 자체는 프록시 서버, 노드, 구독, 네트워크 접속 서비스를 일절 제공하지 않으며, 이러한 서비스의 어떤 제공자와도 제휴, 대리 또는 보증 관계가 없습니다.",
    ),
    "disclaimerPrivacyContent": MessageLookupByLibrary.simpleMessage(
      "본 소프트웨어는 구독 URL, 노드 정보, 구성 내용, 방문한 웹사이트, 연결 기록, 트래픽 내용, 로그를 수집하거나 업로드하지 않습니다. 이 데이터는 사용자의 기기에만 저장되며 개발자는 접근할 수 없습니다.\n\n본 소프트웨어는 프로필을 업데이트할 때 사용자가 입력한 구독 URL을 가져오거나 업데이트를 확인할 때 GitHub에 접속하는 등 기능이 필요할 때만 네트워크에 접속합니다.\n\n본 소프트웨어에는 어떤 플랫폼에서도 분석 또는 비정상 종료 보고 서비스가 포함되어 있지 않습니다.",
    ),
    "disclaimerPrivacyTitle": MessageLookupByLibrary.simpleMessage(
      "데이터 수집 및 개인정보 보호",
    ),
    "disclaimerResponsibilityContent": MessageLookupByLibrary.simpleMessage(
      "본 소프트웨어의 사용이 거주지에서 적법한지 확인할 책임은 사용자에게 있으며, 본 소프트웨어로 한 모든 행위와 그 결과에 대한 법적 책임은 사용자 본인이 부담합니다.\n\n가져오는 구독, 노드, 구성은 사용자 본인의 선택입니다. 출처의 적법성, 콘텐츠의 안전성, 서비스의 신뢰성은 사용자와 해당 제공자 사이의 문제입니다.",
    ),
    "disclaimerResponsibilityTitle": MessageLookupByLibrary.simpleMessage(
      "사용자의 책임",
    ),
    "disclaimerRestateHint": MessageLookupByLibrary.simpleMessage(
      "위 문구를 입력하세요",
    ),
    "disclaimerRestateMismatch": MessageLookupByLibrary.simpleMessage(
      "문구와 일치하지 않습니다",
    ),
    "disclaimerRestateTip": MessageLookupByLibrary.simpleMessage(
      "내용을 이해했는지 확인하기 위해 아래 입력란에 다음 문구를 그대로 입력하세요.",
    ),
    "disclaimerRestateTitle": MessageLookupByLibrary.simpleMessage("문구 다시 입력"),
    "disclaimerSoftwareContent": MessageLookupByLibrary.simpleMessage(
      "본 소프트웨어는 Clash.Meta(mihomo) 코어를 기반으로 한 오픈 소스 네트워크 프록시 클라이언트입니다. 구성 관리, 규칙 기반 라우팅, 트래픽 전달과 같은 로컬 도구만 제공합니다.",
    ),
    "disclaimerSoftwareTitle": MessageLookupByLibrary.simpleMessage(
      "소프트웨어의 성격",
    ),
    "disclaimerThirdPartyContent": MessageLookupByLibrary.simpleMessage(
      "구독 링크, 구성 파일, 규칙 세트, 스크립트, 외부 리소스, 외부 링크는 모두 제3자가 제공합니다. 개발자는 이들의 적법성, 정확성, 안전성, 가용성을 심사하거나 보증할 수 없으며 보증하지 않습니다.\n\n제3자 콘텐츠로 인한 데이터 유출, 금전적 손실, 계정 정지 및 기타 손해는 사용자와 해당 제3자 사이에서 해결해야 하며, 개발자는 이에 대해 책임을 지지 않습니다.",
    ),
    "disclaimerThirdPartyTitle": MessageLookupByLibrary.simpleMessage(
      "제3자 콘텐츠",
    ),
    "disclaimerUsageContent": MessageLookupByLibrary.simpleMessage(
      "본 소프트웨어는 학습, 교류, 기술 연구와 같은 비상업적 용도로만 제공됩니다. 유료 배포, 끼워 팔기, 상업 서비스의 일부로 사용, 본 소프트웨어의 이름을 내세운 영업 등 어떠한 상업적 목적의 사용도 엄격히 금지되며, 이에 국한되지 않습니다. 모든 상업 활동은 본 소프트웨어 및 개발자와 무관합니다.\n\n거주 국가 또는 지역의 법령을 위반하는 용도로 본 소프트웨어를 사용하는 것은 엄격히 금지됩니다. 여기에는 합법적으로 부과된 네트워크 접속 제한 우회, 불법 콘텐츠 유포, 네트워크 공격, 타인의 합법적 권리 침해가 포함되며 이에 국한되지 않습니다.",
    ),
    "disclaimerUsageTitle": MessageLookupByLibrary.simpleMessage("사용 제한"),
    "disclaimerWarrantyContent": MessageLookupByLibrary.simpleMessage(
      "본 소프트웨어는 “있는 그대로”, “이용 가능한 상태로” 제공되며, 상품성, 특정 목적에의 적합성, 비침해성, 중단 없는 이용 가능성, 오류 없음, 보안 취약점 없음에 대한 보증을 포함하되 이에 국한되지 않고 명시적이든 묵시적이든 어떠한 종류의 보증도 하지 않습니다.\n\n개발자는 본 소프트웨어가 사용자의 요구를 충족하거나 중단 및 오류 없이 실행될 것임을 보증하지 않습니다.",
    ),
    "disclaimerWarrantyTitle": MessageLookupByLibrary.simpleMessage("보증 부인"),
    "disconnected": MessageLookupByLibrary.simpleMessage("연결 끊김"),
    "discoverNewVersion": MessageLookupByLibrary.simpleMessage("새 버전 발견"),
    "dnsCacheCleared": MessageLookupByLibrary.simpleMessage("DNS 캐시를 지웠습니다"),
    "dnsHijackDesc": MessageLookupByLibrary.simpleMessage(
      "추가하지 않으면 53번 포트로 가는 모든 DNS 쿼리를 하이재킹합니다(any:53).",
    ),
    "dnsHijacking": MessageLookupByLibrary.simpleMessage("DNS 하이재킹"),
    "dnsHijackingDesc": MessageLookupByLibrary.simpleMessage(
      "DNS 조회를 Skyward가 처리합니다",
    ),
    "dnsLeakAdvice": MessageLookupByLibrary.simpleMessage(
      "실패한 항목은 \"고급 설정 → 네트워크\"에서 VPN과 DNS 하이재킹을 켜고, 시스템 설정의 비공개 DNS를 끄세요. DNS 덮어쓰기에서 평문 상위를 DoH로 바꾸세요.",
    ),
    "dnsLeakCheck": MessageLookupByLibrary.simpleMessage("DNS 누출 점검"),
    "dnsLeakDirect": MessageLookupByLibrary.simpleMessage("53번 포트 직접 통과"),
    "dnsLeakDirectBad": MessageLookupByLibrary.simpleMessage(
      "223.5.5.5에 직접 질의해 실제 주소를 받았으므로 평문 DNS가 그대로 나갑니다",
    ),
    "dnsLeakEncrypted": MessageLookupByLibrary.simpleMessage("암호화된 해석"),
    "dnsLeakEncryptedBad": MessageLookupByLibrary.simpleMessage(
      "상위가 평문 DNS라 질의 내용이 그대로 나갑니다",
    ),
    "dnsLeakExternal": MessageLookupByLibrary.simpleMessage("브라우저에서 확인"),
    "dnsLeakFail": MessageLookupByLibrary.simpleMessage("실패"),
    "dnsLeakFakeIp": MessageLookupByLibrary.simpleMessage("가짜 주소"),
    "dnsLeakFakeIpBad": MessageLookupByLibrary.simpleMessage(
      "응답이 198.18.x.x가 아니어서 이 질의는 Fake-IP가 처리하지 않았습니다",
    ),
    "dnsLeakHijack": MessageLookupByLibrary.simpleMessage("DNS 하이재킹"),
    "dnsLeakHijackBad": MessageLookupByLibrary.simpleMessage(
      "any:53이 없어 다른 리졸버로 가는 질의는 가로채지 않습니다",
    ),
    "dnsLeakIpv6": MessageLookupByLibrary.simpleMessage("IPv6"),
    "dnsLeakIpv6Bad": MessageLookupByLibrary.simpleMessage(
      "전역 IPv6 주소가 있어 v6 트래픽이 IPv4 전용 차단을 우회할 수 있습니다",
    ),
    "dnsLeakPass": MessageLookupByLibrary.simpleMessage("통과"),
    "dnsLeakRerun": MessageLookupByLibrary.simpleMessage("다시 점검"),
    "dnsLeakRunning": MessageLookupByLibrary.simpleMessage("점검 중"),
    "dnsLeakTunnel": MessageLookupByLibrary.simpleMessage("트래픽 가로채기"),
    "dnsLeakTunnelBad": MessageLookupByLibrary.simpleMessage(
      "코어가 멈춰 있거나 VPN이 꺼져 있어 앱이 직접 이름을 해석합니다",
    ),
    "dnsLeakUnknown": MessageLookupByLibrary.simpleMessage("판단 불가"),
    "dnsLeakWarn": MessageLookupByLibrary.simpleMessage("주의"),
    "dnsMode": MessageLookupByLibrary.simpleMessage("DNS 모드"),
    "dnsOverride": MessageLookupByLibrary.simpleMessage("DNS 덮어쓰기"),
    "dnsOverrideDesc": MessageLookupByLibrary.simpleMessage(
      "여기에 추가한 항목은 모든 URL 및 파일 프로필의 DNS를 대체합니다. 추가하지 않은 항목은 프로필 자체 설정을 유지합니다. 사용자 지정 프로필은 내용에서 DNS를 설정합니다.",
    ),
    "dnsPolicyReplaced": MessageLookupByLibrary.simpleMessage(
      "이 프로필에는 자체 DNS 정책이 있습니다. 여기 항목이 이를 통째로 대체하므로 여기에 없는 규칙은 더 이상 적용되지 않습니다.",
    ),
    "dnsQueries": MessageLookupByLibrary.simpleMessage("DNS 쿼리"),
    "dockScale": MessageLookupByLibrary.simpleMessage("하단 바 크기"),
    "docked": MessageLookupByLibrary.simpleMessage("고정"),
    "domain": MessageLookupByLibrary.simpleMessage("도메인"),
    "done": MessageLookupByLibrary.simpleMessage("완료"),
    "download": MessageLookupByLibrary.simpleMessage("다운로드"),
    "downloadBandwidth": MessageLookupByLibrary.simpleMessage("다운로드 대역폭"),
    "downloadRestore": MessageLookupByLibrary.simpleMessage("다운로드 및 복원"),
    "duration": MessageLookupByLibrary.simpleMessage("소요 시간"),
    "durationDays": m28,
    "durationHours": m29,
    "durationMinutes": m30,
    "edit": MessageLookupByLibrary.simpleMessage("편집"),
    "editDashboard": MessageLookupByLibrary.simpleMessage("대시보드 편집"),
    "editGlobalRules": MessageLookupByLibrary.simpleMessage("전역 규칙 편집"),
    "editProxy": MessageLookupByLibrary.simpleMessage("프록시 편집"),
    "editProxyGroup": MessageLookupByLibrary.simpleMessage("프록시 그룹 편집"),
    "editRule": MessageLookupByLibrary.simpleMessage("규칙 편집"),
    "editSsid": MessageLookupByLibrary.simpleMessage("SSID 편집"),
    "editorUnavailable": MessageLookupByLibrary.simpleMessage("편집기를 사용할 수 없음"),
    "elapsed": MessageLookupByLibrary.simpleMessage("소요"),
    "emptyFallback": MessageLookupByLibrary.simpleMessage("빈 폴백"),
    "emptyTip": m31,
    "en": MessageLookupByLibrary.simpleMessage("영어"),
    "enabled": MessageLookupByLibrary.simpleMessage("사용"),
    "entries": MessageLookupByLibrary.simpleMessage("개 항목"),
    "error": MessageLookupByLibrary.simpleMessage("오류"),
    "errorDetails": MessageLookupByLibrary.simpleMessage("오류 세부 정보"),
    "es": MessageLookupByLibrary.simpleMessage("스페인어"),
    "exclude": MessageLookupByLibrary.simpleMessage("최근 작업에서 숨기기"),
    "excludeDstPort": MessageLookupByLibrary.simpleMessage("제외할 대상 포트"),
    "excludeDstPortDesc": MessageLookupByLibrary.simpleMessage(
      "제외할 대상 포트로 가는 트래픽은 TUN을 거치지 않습니다.",
    ),
    "excludeFilter": MessageLookupByLibrary.simpleMessage("제외 필터"),
    "excludeInterface": MessageLookupByLibrary.simpleMessage("제외할 인터페이스"),
    "excludeInterfaceDesc": MessageLookupByLibrary.simpleMessage(
      "docker0와 같이 제외할 인터페이스로 들어오는 트래픽은 TUN을 거치지 않습니다.",
    ),
    "excludeSrcPort": MessageLookupByLibrary.simpleMessage("제외할 소스 포트"),
    "excludeSrcPortDesc": MessageLookupByLibrary.simpleMessage(
      "제외할 소스 포트에서 나가는 트래픽은 TUN을 거치지 않습니다.",
    ),
    "excludeSsids": MessageLookupByLibrary.simpleMessage("제외할 SSID"),
    "excludeSsidsDesc": MessageLookupByLibrary.simpleMessage(
      "제외 SSID의 Wi-Fi에 연결되면 앱의 실행 상태가 자동으로 전환됩니다.",
    ),
    "excludeUid": MessageLookupByLibrary.simpleMessage("제외할 사용자 ID"),
    "excludeUidDesc": MessageLookupByLibrary.simpleMessage(
      "제외할 사용자 ID의 프로세스 트래픽은 TUN을 거치지 않습니다.",
    ),
    "existsTip": m32,
    "exit": MessageLookupByLibrary.simpleMessage("종료"),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage("전체 화면 종료"),
    "exitNodes": MessageLookupByLibrary.simpleMessage("출구 노드"),
    "expectedStatus": MessageLookupByLibrary.simpleMessage("예상 상태"),
    "expireTime": MessageLookupByLibrary.simpleMessage("만료 시간"),
    "exportFile": MessageLookupByLibrary.simpleMessage("파일 내보내기"),
    "exportLogs": MessageLookupByLibrary.simpleMessage("로그 내보내기"),
    "exportOrUpload": MessageLookupByLibrary.simpleMessage("내보내기 / 업로드"),
    "exportSuccess": MessageLookupByLibrary.simpleMessage("내보내기 완료"),
    "extend": MessageLookupByLibrary.simpleMessage("확장"),
    "extendMode": MessageLookupByLibrary.simpleMessage("확장 모드"),
    "extendScript": MessageLookupByLibrary.simpleMessage("확장 스크립트"),
    "externalController": MessageLookupByLibrary.simpleMessage("외부 컨트롤러"),
    "externalControllerDesc": MessageLookupByLibrary.simpleMessage(
      "외부 컨트롤러를 사용하면 9090 포트로 코어를 제어할 수 있습니다.",
    ),
    "externalControllerSecret": MessageLookupByLibrary.simpleMessage(
      "외부 컨트롤러 시크릿",
    ),
    "externalLink": MessageLookupByLibrary.simpleMessage("외부 링크"),
    "extraLarge": MessageLookupByLibrary.simpleMessage("매우 크게"),
    "fade": MessageLookupByLibrary.simpleMessage("페이드"),
    "failedCount": m33,
    "failedItem": m34,
    "fakeipFilter": MessageLookupByLibrary.simpleMessage("Fake-IP 필터"),
    "fakeipFilterMode": MessageLookupByLibrary.simpleMessage("Fake-IP 필터 모드"),
    "fakeipFilterModeDesc": MessageLookupByLibrary.simpleMessage(
      "Fake-IP 필터 모드에서 블랙리스트는 일치 항목을 제외하고, 화이트리스트는 일치 항목에만 가짜 IP를 사용하며, 규칙은 규칙에 따라 일치시킵니다.",
    ),
    "fakeipRange": MessageLookupByLibrary.simpleMessage("Fake-IP 범위"),
    "fakeipRange6": MessageLookupByLibrary.simpleMessage("Fake-IP 범위(IPv6)"),
    "fakeipTtl": MessageLookupByLibrary.simpleMessage("Fake-IP TTL"),
    "fallbackFilter": MessageLookupByLibrary.simpleMessage("폴백 필터"),
    "file": MessageLookupByLibrary.simpleMessage("파일"),
    "fileDesc": MessageLookupByLibrary.simpleMessage("프로필 파일을 직접 업로드"),
    "fileIsUpdate": MessageLookupByLibrary.simpleMessage(
      "파일이 수정되었습니다. 변경 사항을 저장하시겠습니까?",
    ),
    "filter": MessageLookupByLibrary.simpleMessage("필터"),
    "filters": MessageLookupByLibrary.simpleMessage("필터"),
    "findProcessMode": MessageLookupByLibrary.simpleMessage("프로세스 찾기"),
    "floating": MessageLookupByLibrary.simpleMessage("플로팅"),
    "followProfile": MessageLookupByLibrary.simpleMessage("프로필 따르기"),
    "followSystem": MessageLookupByLibrary.simpleMessage("시스템 설정 따르기"),
    "fontFamily": MessageLookupByLibrary.simpleMessage("글꼴"),
    "fontSize": MessageLookupByLibrary.simpleMessage("크기"),
    "forceDnsMapping": MessageLookupByLibrary.simpleMessage("DNS 매핑 강제"),
    "forceDnsMappingDesc": MessageLookupByLibrary.simpleMessage(
      "DNS 매핑 강제는 DNS 매핑에서 도메인을 얻은 연결도 스니핑합니다.",
    ),
    "forceDomain": MessageLookupByLibrary.simpleMessage("강제 도메인"),
    "forceDomainDesc": MessageLookupByLibrary.simpleMessage(
      "강제 도메인은 항상 스니핑합니다. 이미 도메인이 있는 다른 연결은 그대로 둡니다.",
    ),
    "forceRestartCoreTip": MessageLookupByLibrary.simpleMessage(
      "코어를 강제로 다시 시작하시겠습니까?",
    ),
    "fr": MessageLookupByLibrary.simpleMessage("프랑스어"),
    "general": MessageLookupByLibrary.simpleMessage("일반"),
    "geoResources": MessageLookupByLibrary.simpleMessage("Geo"),
    "geoSkipped": m35,
    "geoUpdated": m36,
    "geodataLoader": MessageLookupByLibrary.simpleMessage("Geo 저메모리 모드"),
    "global": MessageLookupByLibrary.simpleMessage("전역"),
    "go": MessageLookupByLibrary.simpleMessage("이동"),
    "goDownload": MessageLookupByLibrary.simpleMessage("다운로드"),
    "goToConfigureAddedRules": MessageLookupByLibrary.simpleMessage(
      "추가한 규칙 구성으로 이동",
    ),
    "goToConfigureScript": MessageLookupByLibrary.simpleMessage("스크립트 구성으로 이동"),
    "grid": MessageLookupByLibrary.simpleMessage("격자"),
    "groupCount": m37,
    "groupCountUnit": MessageLookupByLibrary.simpleMessage("개"),
    "groupTimeoutCount": m38,
    "hapticFeedback": MessageLookupByLibrary.simpleMessage("햅틱 피드백"),
    "hapticFeedbackDesc": MessageLookupByLibrary.simpleMessage(
      "앱에서 탭할 때 가볍게 진동합니다.",
    ),
    "hasCacheChange": MessageLookupByLibrary.simpleMessage("변경 사항을 캐시하시겠습니까?"),
    "hashByInUser": MessageLookupByLibrary.simpleMessage("인바운드 사용자별 해시"),
    "healthCheck": MessageLookupByLibrary.simpleMessage("상태 확인"),
    "helperCorruptTip": MessageLookupByLibrary.simpleMessage(
      "헬퍼 서비스를 사용할 수 없어 TUN 모드를 켤 수 없습니다. Skyward를 다시 설치하여 복구하세요.",
    ),
    "hex": MessageLookupByLibrary.simpleMessage("16진수"),
    "hideFromList": MessageLookupByLibrary.simpleMessage("목록에서 숨기기"),
    "hideIp": MessageLookupByLibrary.simpleMessage("IP 숨기기"),
    "hideLabelOnScroll": MessageLookupByLibrary.simpleMessage("스크롤 중 라벨 숨기기"),
    "hideLabelOnScrollDesc": MessageLookupByLibrary.simpleMessage(
      "페이지를 스크롤하는 동안 하단 바에는 아이콘만 남습니다",
    ),
    "hideNotification": MessageLookupByLibrary.simpleMessage("상시 알림 숨기기"),
    "hideNotificationTip": MessageLookupByLibrary.simpleMessage(
      "프록시는 계속 동작합니다. Android는 포그라운드 서비스에 알림을 요구하므로 이 알림을 조용하게 만들고 잠금 화면에 표시하지 않습니다. 시스템 설정에서 완전히 끌 수 있습니다",
    ),
    "hidePassword": MessageLookupByLibrary.simpleMessage("비밀번호 숨기기"),
    "hideTimeoutProxies": MessageLookupByLibrary.simpleMessage(
      "시간 초과된 프록시 숨기기",
    ),
    "hitsUnit": MessageLookupByLibrary.simpleMessage("히트"),
    "hopInterval": MessageLookupByLibrary.simpleMessage("호핑 간격"),
    "host": MessageLookupByLibrary.simpleMessage("호스트"),
    "hostname": MessageLookupByLibrary.simpleMessage("호스트 이름"),
    "hotkeyConflictWith": m39,
    "hotkeyDesc": MessageLookupByLibrary.simpleMessage(
      "전역 단축키는 창이 숨겨져 있어도 작동합니다. 동작을 눌러 키 조합을 기록하세요.",
    ),
    "hotkeyManagement": MessageLookupByLibrary.simpleMessage("단축키 관리"),
    "hotkeyNeedsModifier": m40,
    "hotkeyNotSet": MessageLookupByLibrary.simpleMessage("설정 안 됨"),
    "hotkeyUnavailable": MessageLookupByLibrary.simpleMessage(
      "등록되지 않음: 다른 앱이 사용 중일 수 있습니다",
    ),
    "hours": MessageLookupByLibrary.simpleMessage("시간"),
    "hoursAgo": m41,
    "hoursAgoShort": m42,
    "hue": MessageLookupByLibrary.simpleMessage("색조"),
    "icon": MessageLookupByLibrary.simpleMessage("아이콘"),
    "iconRecords": MessageLookupByLibrary.simpleMessage("아이콘 기록"),
    "iconSets": MessageLookupByLibrary.simpleMessage("아이콘 세트"),
    "iconSetsEmptyTip": MessageLookupByLibrary.simpleMessage(
      "아이콘 세트가 아직 없습니다. 사용자 지정 프로필 리소스 → 아이콘 세트에서 추가하세요",
    ),
    "iconStyle": MessageLookupByLibrary.simpleMessage("아이콘 스타일"),
    "iconStyleFilled": MessageLookupByLibrary.simpleMessage("채움"),
    "iconStyleHidden": MessageLookupByLibrary.simpleMessage("숨김"),
    "iconStylePlain": MessageLookupByLibrary.simpleMessage("기본"),
    "iconUrl": MessageLookupByLibrary.simpleMessage("아이콘 URL"),
    "ignoreBatteryOptimization": MessageLookupByLibrary.simpleMessage(
      "배터리 최적화 무시",
    ),
    "import": MessageLookupByLibrary.simpleMessage("가져오기"),
    "importConfigInvalid": MessageLookupByLibrary.simpleMessage(
      "가져올 수 있는 구성 파일이 아닙니다",
    ),
    "importConfigReplaceTip": MessageLookupByLibrary.simpleMessage(
      "가져오면 이 프로필의 현재 프록시 그룹, 규칙, 설정이 대체됩니다",
    ),
    "importFile": MessageLookupByLibrary.simpleMessage("파일에서 가져오기"),
    "importFromLink": MessageLookupByLibrary.simpleMessage("링크에서 가져오기"),
    "importUrl": MessageLookupByLibrary.simpleMessage("URL에서 가져오기"),
    "inbound": MessageLookupByLibrary.simpleMessage("인바운드"),
    "includeInterface": MessageLookupByLibrary.simpleMessage("포함할 인터페이스"),
    "includeInterfaceDesc": MessageLookupByLibrary.simpleMessage(
      "포함할 인터페이스로 들어오는 트래픽만 TUN을 거치며, 제외할 인터페이스는 더 이상 적용되지 않습니다.",
    ),
    "includeUid": MessageLookupByLibrary.simpleMessage("포함할 사용자 ID"),
    "includeUidDesc": MessageLookupByLibrary.simpleMessage(
      "포함할 사용자 ID의 프로세스 트래픽만 TUN을 거칩니다.",
    ),
    "infiniteTime": MessageLookupByLibrary.simpleMessage("만료되지 않음"),
    "init": MessageLookupByLibrary.simpleMessage("초기화"),
    "initFailed": MessageLookupByLibrary.simpleMessage("시작 실패"),
    "initFailedTip": MessageLookupByLibrary.simpleMessage(
      "Skyward를 시작하는 중 오류가 발생하여 계속할 수 없습니다. 세부 정보를 복사하여 문제를 보고하세요. 문제가 계속되면 데이터를 지우면 대개 앱이 다시 시작됩니다.",
    ),
    "initiator": MessageLookupByLibrary.simpleMessage("요청자"),
    "initiatorShort": MessageLookupByLibrary.simpleMessage("출처"),
    "inputProxyGroupName": MessageLookupByLibrary.simpleMessage(
      "프록시 그룹 이름을 입력하세요",
    ),
    "inputRuleContent": MessageLookupByLibrary.simpleMessage("규칙 내용을 입력하세요"),
    "installedAppsPermissionDeniedMessage":
        MessageLookupByLibrary.simpleMessage(
          "앱 목록 권한이 거부되어 설치된 앱을 표시할 수 없습니다. 시스템 설정에서 직접 허용해 주세요.",
        ),
    "installedAppsPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "이 시스템은 권한을 허용하기 전까지 설치된 앱 목록을 숨깁니다. 앱별 프록시를 구성하려면 권한을 허용하세요.",
    ),
    "installedAppsPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "앱 목록 권한 필요",
    ),
    "installedFonts": MessageLookupByLibrary.simpleMessage("설치된 글꼴"),
    "intelligentSelected": MessageLookupByLibrary.simpleMessage("스마트 선택"),
    "interfaceName": MessageLookupByLibrary.simpleMessage("인터페이스 이름"),
    "interfaceNameDesc": MessageLookupByLibrary.simpleMessage(
      "인터페이스 이름은 아웃바운드 연결이 사용하는 네트워크 인터페이스입니다.",
    ),
    "interfaceNameMode": MessageLookupByLibrary.simpleMessage("아웃바운드 인터페이스"),
    "interfaceNameModeClear": MessageLookupByLibrary.simpleMessage("지정 안 함"),
    "interfaceNameModeCustom": MessageLookupByLibrary.simpleMessage("사용자 지정"),
    "interfaceNameModeFollow": MessageLookupByLibrary.simpleMessage("구성 따르기"),
    "internet": MessageLookupByLibrary.simpleMessage("인터넷"),
    "interval": MessageLookupByLibrary.simpleMessage("간격"),
    "intranetIP": MessageLookupByLibrary.simpleMessage("내부망 IP"),
    "invalidBackupFile": MessageLookupByLibrary.simpleMessage("올바르지 않은 백업 파일"),
    "invalidCidrContent": MessageLookupByLibrary.simpleMessage(
      "192.168.0.0/16과 같은 CIDR 형식의 IP 범위를 입력하세요",
    ),
    "invalidDscpContent": MessageLookupByLibrary.simpleMessage(
      "DSCP 마크는 63을 넘을 수 없습니다",
    ),
    "invalidHostContent": MessageLookupByLibrary.simpleMessage(
      "도메인 또는 IP 주소를 입력하세요",
    ),
    "invalidIconSet": MessageLookupByLibrary.simpleMessage("올바른 아이콘 세트가 아닙니다"),
    "invalidLinkTip": MessageLookupByLibrary.simpleMessage(
      "구독 링크 또는 프록시 공유 링크가 아닙니다",
    ),
    "invalidListenContent": MessageLookupByLibrary.simpleMessage(
      "0.0.0.0:1053과 같은 주소와 포트를 입력하세요",
    ),
    "invalidNetworkContent": MessageLookupByLibrary.simpleMessage(
      "tcp 또는 udp만 지원합니다",
    ),
    "invalidPolicy": m43,
    "invalidPortRangeContent": MessageLookupByLibrary.simpleMessage(
      "443 또는 8000-9000과 같은 포트나 범위를 입력하세요",
    ),
    "invalidProfileQrcode": MessageLookupByLibrary.simpleMessage(
      "이 QR 코드에는 프로필 링크가 없습니다",
    ),
    "invalidProxy": m44,
    "invalidProxyProvider": m45,
    "invalidRangeContent": MessageLookupByLibrary.simpleMessage(
      "80 또는 8000-9000과 같은 숫자나 범위를 /로 구분하여 입력하세요",
    ),
    "invalidRuleSet": m46,
    "invalidSubRule": m47,
    "ipAddress": MessageLookupByLibrary.simpleMessage("IP 주소"),
    "ipAsn": MessageLookupByLibrary.simpleMessage("ASN"),
    "ipFlagAbuser": MessageLookupByLibrary.simpleMessage("악용 이력"),
    "ipFlagProxy": MessageLookupByLibrary.simpleMessage("프록시"),
    "ipFlagTor": MessageLookupByLibrary.simpleMessage("Tor"),
    "ipFlagVpn": MessageLookupByLibrary.simpleMessage("VPN"),
    "ipFlags": MessageLookupByLibrary.simpleMessage("플래그"),
    "ipOrganization": MessageLookupByLibrary.simpleMessage("조직"),
    "ipQualityFailed": MessageLookupByLibrary.simpleMessage(
      "IP 유형을 확인할 수 없습니다",
    ),
    "ipQualityGood": MessageLookupByLibrary.simpleMessage("양호"),
    "ipQualityLevel": MessageLookupByLibrary.simpleMessage("등급"),
    "ipQualityNormal": MessageLookupByLibrary.simpleMessage("보통"),
    "ipQualityRetry": MessageLookupByLibrary.simpleMessage("다시 확인"),
    "ipQualityRisky": MessageLookupByLibrary.simpleMessage("위험"),
    "ipQualityShort": MessageLookupByLibrary.simpleMessage("품질"),
    "ipQualitySource": MessageLookupByLibrary.simpleMessage("응답 출처"),
    "ipQualitySources": MessageLookupByLibrary.simpleMessage("출처"),
    "ipSourceIpMismatch": MessageLookupByLibrary.simpleMessage("아웃바운드 IP가 다름"),
    "ipSourceNoType": MessageLookupByLibrary.simpleMessage("유형 없음"),
    "ipSourceRateLimited": MessageLookupByLibrary.simpleMessage("요청 제한됨"),
    "ipType": MessageLookupByLibrary.simpleMessage("유형"),
    "ipTypeBusiness": MessageLookupByLibrary.simpleMessage("기업용"),
    "ipTypeHosting": MessageLookupByLibrary.simpleMessage("데이터 센터"),
    "ipTypeMobile": MessageLookupByLibrary.simpleMessage("모바일 네트워크"),
    "ipTypeResidential": MessageLookupByLibrary.simpleMessage("가정용"),
    "ipTypeUnknown": MessageLookupByLibrary.simpleMessage("알 수 없는 유형"),
    "ipVersion": MessageLookupByLibrary.simpleMessage("IP 버전"),
    "ipv6Desc": MessageLookupByLibrary.simpleMessage(
      "IPv6 트래픽은 IPv6가 켜져 있을 때만 수신됩니다.",
    ),
    "ipv6InboundDesc": MessageLookupByLibrary.simpleMessage(
      "IPv6를 켜면 VPN이 IPv6 인바운드를 허용합니다.",
    ),
    "ipv6Timeout": MessageLookupByLibrary.simpleMessage("IPv6 타임아웃(ms)"),
    "itemsCount": m48,
    "ja": MessageLookupByLibrary.simpleMessage("일본어"),
    "justNow": MessageLookupByLibrary.simpleMessage("방금"),
    "keepAliveIdle": MessageLookupByLibrary.simpleMessage("TCP 킵얼라이브 유휴 시간"),
    "keepAliveIntervalDesc": MessageLookupByLibrary.simpleMessage(
      "TCP 킵얼라이브 간격",
    ),
    "key": MessageLookupByLibrary.simpleMessage("키"),
    "ko": MessageLookupByLibrary.simpleMessage("한국어"),
    "label": MessageLookupByLibrary.simpleMessage("레이블"),
    "language": MessageLookupByLibrary.simpleMessage("언어"),
    "large": MessageLookupByLibrary.simpleMessage("크게"),
    "last7Days": MessageLookupByLibrary.simpleMessage("최근 7일"),
    "lastUpdated": MessageLookupByLibrary.simpleMessage("마지막 업데이트"),
    "launchInterrupted": MessageLookupByLibrary.simpleMessage("시작이 완료되지 않음"),
    "launchInterruptedTip": MessageLookupByLibrary.simpleMessage(
      "지난번 시작하는 중에 앱이 예기치 않게 종료되었습니다. 이번 실행에서는 자동 설정을 건너뛰었으니 직접 시작하여 다시 시도하세요.",
    ),
    "layout": MessageLookupByLibrary.simpleMessage("레이아웃"),
    "leakCheck": MessageLookupByLibrary.simpleMessage("유출 점검"),
    "light": MessageLookupByLibrary.simpleMessage("라이트"),
    "lineIssueTip": m49,
    "lineWrap": MessageLookupByLibrary.simpleMessage("자동 줄 바꿈"),
    "link": MessageLookupByLibrary.simpleMessage("링크"),
    "linkDesc": MessageLookupByLibrary.simpleMessage(
      "구독 링크 또는 프록시 공유 링크로 프로필 가져오기",
    ),
    "liquidGlass": MessageLookupByLibrary.simpleMessage("Liquid Glass"),
    "list": MessageLookupByLibrary.simpleMessage("목록"),
    "listen": MessageLookupByLibrary.simpleMessage("수신"),
    "listenRoutingMark": MessageLookupByLibrary.simpleMessage("수신 라우팅 마크"),
    "listenRoutingMarkDesc": MessageLookupByLibrary.simpleMessage(
      "수신 라우팅 마크는 Linux에서만 작동합니다.",
    ),
    "liveConnections": MessageLookupByLibrary.simpleMessage("실시간 연결"),
    "loading": MessageLookupByLibrary.simpleMessage("로드 중…"),
    "local": MessageLookupByLibrary.simpleMessage("로컬"),
    "localBackupDesc": MessageLookupByLibrary.simpleMessage(
      "현재 Skyward 데이터를 모두 저장합니다.",
    ),
    "localImage": MessageLookupByLibrary.simpleMessage("로컬 이미지"),
    "localNetwork": MessageLookupByLibrary.simpleMessage("LAN 프록시"),
    "localNetworkDeniedTip": MessageLookupByLibrary.simpleMessage(
      "로컬 네트워크 권한이 거부되었습니다. gvisor 스택을 사용하므로 LAN에 연결할 수 없습니다.",
    ),
    "localNetworkDesc": MessageLookupByLibrary.simpleMessage(
      "끄면 LAN, 루프백, 멀티캐스트 주소가 가상 인터페이스를 거치지 않습니다.",
    ),
    "localProxies": MessageLookupByLibrary.simpleMessage("로컬 프록시"),
    "localStorage": MessageLookupByLibrary.simpleMessage("로컬 저장소"),
    "locationPermission": MessageLookupByLibrary.simpleMessage("위치 권한"),
    "locationPermissionDeniedMessage": MessageLookupByLibrary.simpleMessage(
      "위치 권한이 거부되어 현재 Wi-Fi 이름을 읽을 수 없습니다. 시스템 설정에서 위치 권한을 직접 켜 주세요.",
    ),
    "locationPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "시스템에서 Wi-Fi 이름을 읽으려면 위치 권한이 필요합니다. Android에서는 “항상 허용”을 선택해야 하며, 그렇지 않으면 앱이 백그라운드에 있을 때 Wi-Fi 이름을 읽을 수 없습니다.",
    ),
    "locationPermissionGuide": m50,
    "locationPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "위치 권한 필요",
    ),
    "log": MessageLookupByLibrary.simpleMessage("로그"),
    "logLevel": MessageLookupByLibrary.simpleMessage("로그 수준"),
    "logcat": MessageLookupByLibrary.simpleMessage("Logcat"),
    "logcatDesc": MessageLookupByLibrary.simpleMessage(
      "Logcat을 끄면 로그 항목이 숨겨집니다.",
    ),
    "logs": MessageLookupByLibrary.simpleMessage("로그"),
    "logsAndDiagnostics": MessageLookupByLibrary.simpleMessage("로그 및 진단"),
    "logsTest": MessageLookupByLibrary.simpleMessage("로그 테스트"),
    "loopback": MessageLookupByLibrary.simpleMessage("UWP 루프백 예외"),
    "loose": MessageLookupByLibrary.simpleMessage("넓게"),
    "manageYourData": MessageLookupByLibrary.simpleMessage("Skyward 데이터 관리"),
    "matchCase": MessageLookupByLibrary.simpleMessage("대/소문자 구분"),
    "matchSourceIp": MessageLookupByLibrary.simpleMessage("출발지 IP 일치"),
    "matchTarget": MessageLookupByLibrary.simpleMessage("MATCH-TARGET"),
    "maxFailedTimes": MessageLookupByLibrary.simpleMessage("최대 실패 횟수"),
    "maxLengthTip": m51,
    "maximize": MessageLookupByLibrary.simpleMessage("최대화"),
    "memoryAppResident": MessageLookupByLibrary.simpleMessage("상주 메모리"),
    "memoryAppShared": MessageLookupByLibrary.simpleMessage("앱 및 공유"),
    "memoryCoreBudget": MessageLookupByLibrary.simpleMessage("코어 상한"),
    "memoryCoreHeapIdle": MessageLookupByLibrary.simpleMessage("유휴 힙"),
    "memoryCoreHeapInuse": MessageLookupByLibrary.simpleMessage("사용 중인 힙"),
    "memoryCoreNotRunning": MessageLookupByLibrary.simpleMessage(
      "코어가 실행 중이 아닙니다",
    ),
    "memoryCoreRuntime": MessageLookupByLibrary.simpleMessage("런타임 오버헤드"),
    "memoryCoreStack": MessageLookupByLibrary.simpleMessage("고루틴 스택"),
    "memoryEstimateDesc": MessageLookupByLibrary.simpleMessage(
      "프로세스 상주 메모리로 추정한 값이며 시스템에 표시되는 값과 다를 수 있습니다.",
    ),
    "memoryEstimateSharedDesc": MessageLookupByLibrary.simpleMessage(
      "코어는 앱 프로세스 안에서 실행됩니다. 코어의 점유량은 런타임 통계로 추정하며, 나머지는 앱 및 공유 메모리로 집계합니다.",
    ),
    "memoryInfo": MessageLookupByLibrary.simpleMessage("메모리 정보"),
    "memoryInfoDesc": MessageLookupByLibrary.simpleMessage("앱과 코어가 사용하는 메모리"),
    "memoryReleased": MessageLookupByLibrary.simpleMessage("메모리를 해제했습니다"),
    "memoryReleasedSize": m52,
    "messageTest": MessageLookupByLibrary.simpleMessage("메시지 테스트"),
    "messageTestTip": MessageLookupByLibrary.simpleMessage("이것은 메시지입니다."),
    "mine": MessageLookupByLibrary.simpleMessage("마이"),
    "minimize": MessageLookupByLibrary.simpleMessage("최소화"),
    "minimizeOnExit": MessageLookupByLibrary.simpleMessage("종료 시 최소화"),
    "minutes": MessageLookupByLibrary.simpleMessage("분"),
    "minutesAgo": m53,
    "minutesAgoShort": m54,
    "mixedPort": MessageLookupByLibrary.simpleMessage("혼합 포트"),
    "mode": MessageLookupByLibrary.simpleMessage("모드"),
    "monochromeIcon": MessageLookupByLibrary.simpleMessage("모노크롬 아이콘"),
    "monochromeScheme": MessageLookupByLibrary.simpleMessage("모노크롬"),
    "month": MessageLookupByLibrary.simpleMessage("월"),
    "monthsAgo": m55,
    "monthsAgoShort": m56,
    "more": MessageLookupByLibrary.simpleMessage("더 보기"),
    "moreThemeSettings": MessageLookupByLibrary.simpleMessage("테마 세부 설정"),
    "motionSection": MessageLookupByLibrary.simpleMessage("모션"),
    "mtuFarAboveHint": MessageLookupByLibrary.simpleMessage(
      "현재 값이 일반적인 1500보다 훨씬 커서 연결 끊김이나 끊김 현상이 생길 수 있습니다.",
    ),
    "mtuRangeHint": MessageLookupByLibrary.simpleMessage("Suggested 1280–1500"),
    "name": MessageLookupByLibrary.simpleMessage("이름"),
    "navigationBarStyle": MessageLookupByLibrary.simpleMessage("하단 바"),
    "navigationSection": MessageLookupByLibrary.simpleMessage("내비게이션 바"),
    "network": MessageLookupByLibrary.simpleMessage("네트워크"),
    "networkAccessDeniedError": m57,
    "networkBadResponseError": m58,
    "networkCancelledError": MessageLookupByLibrary.simpleMessage(
      "요청이 취소되었습니다",
    ),
    "networkConnectionError": MessageLookupByLibrary.simpleMessage(
      "서버에 연결할 수 없습니다. 네트워크 연결이나 프록시 설정을 확인하세요",
    ),
    "networkControl": MessageLookupByLibrary.simpleMessage("네트워크 제어"),
    "networkHostLookupError": MessageLookupByLibrary.simpleMessage(
      "서버 주소를 확인할 수 없습니다. URL이 올바른지, DNS가 정상인지 확인하세요",
    ),
    "networkName": MessageLookupByLibrary.simpleMessage("네트워크 이름"),
    "networkNotFoundError": m59,
    "networkOverview": MessageLookupByLibrary.simpleMessage("네트워크 개요"),
    "networkRateLimitedError": MessageLookupByLibrary.simpleMessage(
      "요청이 너무 많습니다(HTTP 429). 잠시 후 다시 시도하세요",
    ),
    "networkRequestFailed": m60,
    "networkSecret": MessageLookupByLibrary.simpleMessage("네트워크 시크릿"),
    "networkServerError": m61,
    "networkSpeed": MessageLookupByLibrary.simpleMessage("네트워크 속도"),
    "networkTakeover": MessageLookupByLibrary.simpleMessage("트래픽 가로채기"),
    "networkTimeoutError": MessageLookupByLibrary.simpleMessage(
      "요청 시간이 초과되었습니다. 네트워크나 프록시를 확인한 후 다시 시도하세요",
    ),
    "networkTlsError": MessageLookupByLibrary.simpleMessage(
      "보안 연결에 실패했습니다. 서버 인증서가 올바르지 않거나 연결이 가로채이고 있을 수 있습니다",
    ),
    "networkType": MessageLookupByLibrary.simpleMessage("네트워크 유형"),
    "nextMatch": MessageLookupByLibrary.simpleMessage("다음 결과"),
    "nextPeriod": MessageLookupByLibrary.simpleMessage("다음"),
    "no": MessageLookupByLibrary.simpleMessage("아니요"),
    "noBackupRecords": MessageLookupByLibrary.simpleMessage("백업 기록이 없습니다"),
    "noBackupRecordsDesc": MessageLookupByLibrary.simpleMessage(
      "백업을 만들면 여기에 기록이 표시됩니다.",
    ),
    "noData": MessageLookupByLibrary.simpleMessage("데이터 없음"),
    "noInfo": MessageLookupByLibrary.simpleMessage("정보 없음"),
    "noLongerRemind": MessageLookupByLibrary.simpleMessage("다시 알리지 않음"),
    "noNetwork": MessageLookupByLibrary.simpleMessage("네트워크 없음"),
    "noNetworkApp": MessageLookupByLibrary.simpleMessage("네트워크 미사용 앱"),
    "noResolve": MessageLookupByLibrary.simpleMessage("IP 확인 안 함"),
    "noResolveHostname": MessageLookupByLibrary.simpleMessage("호스트 이름 확인 안 함"),
    "noSearchResults": MessageLookupByLibrary.simpleMessage("일치하는 결과 없음"),
    "nodes": MessageLookupByLibrary.simpleMessage("노드"),
    "nonTextProviderFile": MessageLookupByLibrary.simpleMessage(
      "이 외부 리소스는 텍스트 파일이 아닙니다",
    ),
    "none": MessageLookupByLibrary.simpleMessage("없음"),
    "notRunning": MessageLookupByLibrary.simpleMessage("실행 중 아님"),
    "notSelectedTip": MessageLookupByLibrary.simpleMessage(
      "현재 프록시 그룹은 선택할 수 없습니다",
    ),
    "ntpInterval": MessageLookupByLibrary.simpleMessage("동기화 간격(분)"),
    "ntpStatusDesc": MessageLookupByLibrary.simpleMessage(
      "NTP는 시스템 시계 대신 NTP 서버에서 시간을 가져옵니다.",
    ),
    "nullProfileDesc": MessageLookupByLibrary.simpleMessage("프로필을 추가하여 시작하세요"),
    "nullTip": m62,
    "numberRangeTip": m63,
    "numberTip": m64,
    "obfs": MessageLookupByLibrary.simpleMessage("난독화"),
    "obfsHost": MessageLookupByLibrary.simpleMessage("난독화 호스트"),
    "obfsMode": MessageLookupByLibrary.simpleMessage("난독화 모드"),
    "obfsParam": MessageLookupByLibrary.simpleMessage("난독화 매개변수"),
    "obfsPassword": MessageLookupByLibrary.simpleMessage("난독화 비밀번호"),
    "onDemand": MessageLookupByLibrary.simpleMessage("필요 시 실행"),
    "onDemandDesc": MessageLookupByLibrary.simpleMessage(
      "필요 시 실행은 제외된 Wi-Fi에서 프록시를 일시 중지합니다.",
    ),
    "onlyStatisticsProxy": MessageLookupByLibrary.simpleMessage("프록시 트래픽만 집계"),
    "optional": MessageLookupByLibrary.simpleMessage("선택 사항"),
    "options": MessageLookupByLibrary.simpleMessage("옵션"),
    "other": MessageLookupByLibrary.simpleMessage("기타"),
    "otherContributors": MessageLookupByLibrary.simpleMessage("기타 기여자"),
    "outbound": MessageLookupByLibrary.simpleMessage("아웃바운드"),
    "outboundExit": MessageLookupByLibrary.simpleMessage("출구"),
    "outboundIp": MessageLookupByLibrary.simpleMessage("아웃바운드 IP"),
    "outboundMode": MessageLookupByLibrary.simpleMessage("아웃바운드 모드"),
    "overrideDestination": MessageLookupByLibrary.simpleMessage("대상 덮어쓰기"),
    "overrideDestinationDesc": MessageLookupByLibrary.simpleMessage(
      "대상 덮어쓰기는 원래 주소 대신 스니핑한 도메인으로 연결합니다.",
    ),
    "overrideEntries": MessageLookupByLibrary.simpleMessage("덮어쓰기 항목"),
    "pagesLabel": MessageLookupByLibrary.simpleMessage("페이지"),
    "parsePureIp": MessageLookupByLibrary.simpleMessage("순수 IP 분석"),
    "parsePureIpDesc": MessageLookupByLibrary.simpleMessage(
      "순수 IP 분석은 IP 주소만 있는 연결을 스니핑합니다.",
    ),
    "password": MessageLookupByLibrary.simpleMessage("비밀번호"),
    "paste": MessageLookupByLibrary.simpleMessage("붙여넣기"),
    "pasteDesc": MessageLookupByLibrary.simpleMessage("클립보드에서 구독 링크 붙여넣기"),
    "peers": MessageLookupByLibrary.simpleMessage("피어"),
    "perApp": MessageLookupByLibrary.simpleMessage("앱별"),
    "perAppDesc": MessageLookupByLibrary.simpleMessage("어떤 앱이 프록시를 사용할지 정합니다."),
    "pickFromAlbum": MessageLookupByLibrary.simpleMessage("앨범에서 선택"),
    "pinWindow": MessageLookupByLibrary.simpleMessage("창 고정"),
    "pleaseBindWebDAV": MessageLookupByLibrary.simpleMessage("WebDAV를 연결하세요"),
    "pleaseEnterScriptName": MessageLookupByLibrary.simpleMessage(
      "스크립트 이름을 입력하세요",
    ),
    "pleaseUploadValidQrcode": MessageLookupByLibrary.simpleMessage(
      "올바른 QR 코드를 업로드하세요",
    ),
    "plugin": MessageLookupByLibrary.simpleMessage("플러그인"),
    "pluginCipher": MessageLookupByLibrary.simpleMessage("플러그인 암호화 방식"),
    "pluginHost": MessageLookupByLibrary.simpleMessage("플러그인 호스트"),
    "pluginMode": MessageLookupByLibrary.simpleMessage("플러그인 모드"),
    "pluginPassword": MessageLookupByLibrary.simpleMessage("플러그인 비밀번호"),
    "pluginPath": MessageLookupByLibrary.simpleMessage("플러그인 경로"),
    "pluginUsername": MessageLookupByLibrary.simpleMessage("플러그인 사용자 이름"),
    "port": MessageLookupByLibrary.simpleMessage("포트"),
    "portConflictTip": MessageLookupByLibrary.simpleMessage("다른 포트를 입력하세요"),
    "portHopping": MessageLookupByLibrary.simpleMessage("포트 호핑"),
    "portTip": m65,
    "portValue": m66,
    "ports": MessageLookupByLibrary.simpleMessage("포트"),
    "preSharedKey": MessageLookupByLibrary.simpleMessage("사전 공유 키"),
    "preferences": MessageLookupByLibrary.simpleMessage("환경 설정"),
    "preferred": MessageLookupByLibrary.simpleMessage("우선"),
    "prerequisites": MessageLookupByLibrary.simpleMessage("사전 요건"),
    "pressKeyboard": MessageLookupByLibrary.simpleMessage("키 조합을 누르세요"),
    "preview": MessageLookupByLibrary.simpleMessage("미리보기"),
    "previousMatch": MessageLookupByLibrary.simpleMessage("이전 결과"),
    "previousPeriod": MessageLookupByLibrary.simpleMessage("이전"),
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
    "privateKey": MessageLookupByLibrary.simpleMessage("개인 키"),
    "privateKeyPassphrase": MessageLookupByLibrary.simpleMessage("개인 키 암호"),
    "process": MessageLookupByLibrary.simpleMessage("프로세스"),
    "profile": MessageLookupByLibrary.simpleMessage("프로필"),
    "profileAutoUpdateIntervalInvalidValidationDesc":
        MessageLookupByLibrary.simpleMessage("올바른 간격을 입력하세요"),
    "profileAutoUpdateIntervalNullValidationDesc":
        MessageLookupByLibrary.simpleMessage("자동 업데이트 간격을 입력하세요"),
    "profileDaysLeft": m67,
    "profileDnsSettingsDesc": MessageLookupByLibrary.simpleMessage(
      "이 프로필에만 적용되며 네트워크 설정의 DNS 덮어쓰기 항목보다 우선합니다.",
    ),
    "profileExpiresIn": m68,
    "profileHasUpdate": MessageLookupByLibrary.simpleMessage(
      "프로필이 수정되었습니다. 자동 업데이트를 끄시겠습니까?",
    ),
    "profileNameNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "프로필 이름을 입력하세요",
    ),
    "profileSettingsDesc": MessageLookupByLibrary.simpleMessage(
      "이 프로필에만 적용되며, 추가하지 않은 항목은 기본값을 사용합니다.",
    ),
    "profileTunSettingsDesc": MessageLookupByLibrary.simpleMessage(
      "이 프로필에만 적용되며 네트워크 설정의 TUN 덮어쓰기 항목보다 우선합니다.",
    ),
    "profileUpdatedAt": m69,
    "profileUrlInvalidValidationDesc": MessageLookupByLibrary.simpleMessage(
      "올바른 프로필 URL을 입력하세요",
    ),
    "profileUrlNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "프로필 URL을 입력하세요",
    ),
    "profiles": MessageLookupByLibrary.simpleMessage("프로필"),
    "profilesSort": MessageLookupByLibrary.simpleMessage("프로필 정렬"),
    "project": MessageLookupByLibrary.simpleMessage("프로젝트"),
    "protocol": MessageLookupByLibrary.simpleMessage("프로토콜"),
    "protocolParam": MessageLookupByLibrary.simpleMessage("프로토콜 매개변수"),
    "protocolVersion": MessageLookupByLibrary.simpleMessage("프로토콜 버전"),
    "providerInUse": m70,
    "providerUrlTip": MessageLookupByLibrary.simpleMessage("원격 공급자만 지원합니다"),
    "providers": MessageLookupByLibrary.simpleMessage("외부 리소스"),
    "proxies": MessageLookupByLibrary.simpleMessage("프록시"),
    "proxiesCount": m71,
    "proxiesProfileLabel": m72,
    "proxiesRemovedTip": m73,
    "proxiesReplacedTip": m74,
    "proxyChains": MessageLookupByLibrary.simpleMessage("프록시 체인"),
    "proxyGroup": MessageLookupByLibrary.simpleMessage("프록시 그룹"),
    "proxyGroupEmpty": MessageLookupByLibrary.simpleMessage("프록시 그룹이 비어 있습니다"),
    "proxyGroupInUse": m75,
    "proxyGroupsAfterStart": MessageLookupByLibrary.simpleMessage(
      "코어가 시작되면 그룹이 여기에 표시됩니다",
    ),
    "proxyGroupsCount": m76,
    "proxyProviders": MessageLookupByLibrary.simpleMessage("프록시 공급자"),
    "proxyShare": m77,
    "proxyType": MessageLookupByLibrary.simpleMessage("프록시 유형"),
    "pruneCache": MessageLookupByLibrary.simpleMessage("캐시 정리"),
    "publicKey": MessageLookupByLibrary.simpleMessage("공개 키"),
    "pureBlack": MessageLookupByLibrary.simpleMessage("퓨어 블랙"),
    "pureBlackMode": MessageLookupByLibrary.simpleMessage("퓨어 블랙 모드"),
    "qrcode": MessageLookupByLibrary.simpleMessage("QR 코드"),
    "qrcodeDesc": MessageLookupByLibrary.simpleMessage("QR 코드를 스캔하여 프로필 가져오기"),
    "qrcodeTooLongTip": MessageLookupByLibrary.simpleMessage(
      "이 링크는 너무 길어 QR 코드로 만들 수 없습니다. 링크 복사를 사용하세요.",
    ),
    "quickActions": MessageLookupByLibrary.simpleMessage("빠른 작업"),
    "quickEdit": MessageLookupByLibrary.simpleMessage("빠른 편집"),
    "rankDetail": m78,
    "rcxActiveScriptedGroups": MessageLookupByLibrary.simpleMessage(
      "활성 스크립트 그룹",
    ),
    "rcxAddGroup": MessageLookupByLibrary.simpleMessage("그룹 추가"),
    "rcxAddKind": MessageLookupByLibrary.simpleMessage("네트워크 종류 추가"),
    "rcxAddTag": MessageLookupByLibrary.simpleMessage("태그 추가"),
    "rcxAdvanced": MessageLookupByLibrary.simpleMessage("고급"),
    "rcxAllGroups": MessageLookupByLibrary.simpleMessage("모든 그룹"),
    "rcxAnyServer": MessageLookupByLibrary.simpleMessage("전체"),
    "rcxBackToAuto": MessageLookupByLibrary.simpleMessage("자동으로 돌아가기"),
    "rcxBalanced": MessageLookupByLibrary.simpleMessage("균형"),
    "rcxBasedOn": MessageLookupByLibrary.simpleMessage("기반"),
    "rcxBehaviour": MessageLookupByLibrary.simpleMessage("동작"),
    "rcxBringChanges": MessageLookupByLibrary.simpleMessage("변경 사항 가져오기"),
    "rcxBringChangesHint": MessageLookupByLibrary.simpleMessage(
      "내가 한 수정은 그대로 유지됩니다",
    ),
    "rcxChangeServer": MessageLookupByLibrary.simpleMessage("서버 변경"),
    "rcxChangeTo": MessageLookupByLibrary.simpleMessage("선택 대상"),
    "rcxCheckDifferent": m79,
    "rcxCheckGroup": MessageLookupByLibrary.simpleMessage("그룹"),
    "rcxCheckNone": MessageLookupByLibrary.simpleMessage("서버를 찾지 못합니다"),
    "rcxCheckOn": m80,
    "rcxCheckOpen": MessageLookupByLibrary.simpleMessage("차단된 사이트 열림"),
    "rcxCheckSame": m81,
    "rcxChecks": MessageLookupByLibrary.simpleMessage("확인 빈도"),
    "rcxCondAdd": MessageLookupByLibrary.simpleMessage("조건 추가"),
    "rcxCondAll": MessageLookupByLibrary.simpleMessage("모든 조건"),
    "rcxCondAlways": MessageLookupByLibrary.simpleMessage("항상"),
    "rcxCondAny": MessageLookupByLibrary.simpleMessage("조건 중 하나"),
    "rcxCondAnyServer": MessageLookupByLibrary.simpleMessage("모든 서버"),
    "rcxCondAtLeast": MessageLookupByLibrary.simpleMessage("이상"),
    "rcxCondAtMost": MessageLookupByLibrary.simpleMessage("이하"),
    "rcxCondClause": m82,
    "rcxCondCountry": MessageLookupByLibrary.simpleMessage("국가"),
    "rcxCondField": MessageLookupByLibrary.simpleMessage("항목"),
    "rcxCondIgnoreCase": MessageLookupByLibrary.simpleMessage("대소문자 구분 안 함"),
    "rcxCondLess": MessageLookupByLibrary.simpleMessage("미만"),
    "rcxCondMatch": MessageLookupByLibrary.simpleMessage("일치 방식"),
    "rcxCondMore": MessageLookupByLibrary.simpleMessage("초과"),
    "rcxCondNoNames": MessageLookupByLibrary.simpleMessage("선언된 항목 없음"),
    "rcxCondNotPrefix": MessageLookupByLibrary.simpleMessage("아님"),
    "rcxCondOp": MessageLookupByLibrary.simpleMessage("연산자"),
    "rcxCondPattern": MessageLookupByLibrary.simpleMessage("패턴"),
    "rcxCondText": MessageLookupByLibrary.simpleMessage("텍스트로"),
    "rcxCondTooComplex": MessageLookupByLibrary.simpleMessage(
      "이 조건은 그룹이 중첩되어 있어 텍스트로 편집합니다.",
    ),
    "rcxCondValue": MessageLookupByLibrary.simpleMessage("값"),
    "rcxCondValues": MessageLookupByLibrary.simpleMessage("값(쉼표로 구분)"),
    "rcxConsentAllow": MessageLookupByLibrary.simpleMessage("허용"),
    "rcxConsentAsk": m83,
    "rcxConsentHint": MessageLookupByLibrary.simpleMessage(
      "허용하기 전까지 그룹은 단순 동작을 사용합니다. 사이트에는 내 서버를 통해서만, 또는 네트워크 테스트 시에만 접속합니다.",
    ),
    "rcxConsentTitle": MessageLookupByLibrary.simpleMessage("권한 필요"),
    "rcxContacts": MessageLookupByLibrary.simpleMessage("접속한 사이트"),
    "rcxContactsHint": MessageLookupByLibrary.simpleMessage(
      "서드파티 사이트는 제공업체나 기본 제공 동작에 속하지 않습니다.",
    ),
    "rcxControl": MessageLookupByLibrary.simpleMessage("제어"),
    "rcxCountryAll": MessageLookupByLibrary.simpleMessage("모든 국가"),
    "rcxCountryOnServers": MessageLookupByLibrary.simpleMessage("내 서버의 국가"),
    "rcxCountryPickMany": MessageLookupByLibrary.simpleMessage("국가 선택"),
    "rcxCountryPickOne": MessageLookupByLibrary.simpleMessage("국가 하나 선택"),
    "rcxCountryServers": m84,
    "rcxCountryVerified": MessageLookupByLibrary.simpleMessage("확인됨"),
    "rcxDeleteProfile": m85,
    "rcxDetails": MessageLookupByLibrary.simpleMessage("세부 정보"),
    "rcxDirectSplit": MessageLookupByLibrary.simpleMessage("직접 연결 사이트를 이 그룹으로"),
    "rcxDirectSplitActive": MessageLookupByLibrary.simpleMessage("지금 켜짐"),
    "rcxDirectSplitHint": MessageLookupByLibrary.simpleMessage(
      "규칙상 직접 연결하는 사이트가 열리지 않으면 이 그룹을 거치게 합니다. 로컬 주소는 항상 직접 연결됩니다.",
    ),
    "rcxDirectSplitStandby": MessageLookupByLibrary.simpleMessage(
      "대기 중: 직접 연결 사이트가 아직 열림",
    ),
    "rcxDuplicate": MessageLookupByLibrary.simpleMessage("사본 편집"),
    "rcxEnergyEco": MessageLookupByLibrary.simpleMessage("절약"),
    "rcxEnergyPrecise": MessageLookupByLibrary.simpleMessage("정밀"),
    "rcxEnergyToday": m86,
    "rcxExcept": m87,
    "rcxExcludedByProfile": MessageLookupByLibrary.simpleMessage("동작에서 제외됨"),
    "rcxExcludedCooldown": MessageLookupByLibrary.simpleMessage(
      "“서버 변경” 후 제외됨",
    ),
    "rcxExcludedNoMatch": MessageLookupByLibrary.simpleMessage("후보 아님"),
    "rcxExcludedNoTier": MessageLookupByLibrary.simpleMessage(
      "어떤 우선순위에도 해당하지 않음",
    ),
    "rcxExcludedPending": MessageLookupByLibrary.simpleMessage("아직 확인 안 됨"),
    "rcxExcludedUnroutable": MessageLookupByLibrary.simpleMessage("서버가 아님"),
    "rcxExit": m88,
    "rcxExport": MessageLookupByLibrary.simpleMessage("내보내기"),
    "rcxFeelCalm": MessageLookupByLibrary.simpleMessage("드물게"),
    "rcxFeelEager": MessageLookupByLibrary.simpleMessage("자주"),
    "rcxFieldAlive": MessageLookupByLibrary.simpleMessage("작동 중"),
    "rcxFieldCurrent": MessageLookupByLibrary.simpleMessage("사용 중"),
    "rcxFieldDead": MessageLookupByLibrary.simpleMessage("작동 안 함"),
    "rcxFieldDiag": MessageLookupByLibrary.simpleMessage("네트워크 진단"),
    "rcxFieldEntry": MessageLookupByLibrary.simpleMessage("입구 국가"),
    "rcxFieldExit": MessageLookupByLibrary.simpleMessage("출구 국가"),
    "rcxFieldFails": MessageLookupByLibrary.simpleMessage("확인 실패"),
    "rcxFieldKind": MessageLookupByLibrary.simpleMessage("네트워크 종류"),
    "rcxFieldLatency": MessageLookupByLibrary.simpleMessage("지연 시간(ms)"),
    "rcxFieldMeasured": MessageLookupByLibrary.simpleMessage("측정됨"),
    "rcxFieldMetered": MessageLookupByLibrary.simpleMessage("종량제 네트워크"),
    "rcxFieldName": MessageLookupByLibrary.simpleMessage("이름"),
    "rcxFieldPasses": MessageLookupByLibrary.simpleMessage("확인 통과"),
    "rcxFieldPortal": MessageLookupByLibrary.simpleMessage("로그인 페이지"),
    "rcxFieldProvider": MessageLookupByLibrary.simpleMessage("제공업체"),
    "rcxFieldServer": MessageLookupByLibrary.simpleMessage("서버 주소"),
    "rcxFieldTag": MessageLookupByLibrary.simpleMessage("태그"),
    "rcxFieldTransport": MessageLookupByLibrary.simpleMessage("연결 유형"),
    "rcxFieldType": MessageLookupByLibrary.simpleMessage("프로토콜"),
    "rcxFieldUdp": MessageLookupByLibrary.simpleMessage("UDP 지원"),
    "rcxFixedHint": MessageLookupByLibrary.simpleMessage(
      "그룹 전체가 서버 탐색 없이 이 항목을 거칩니다. 로드 밸런서나 중첩 그룹을 선택하면 모든 트래픽을 맡길 수 있습니다.",
    ),
    "rcxFixedOn": m89,
    "rcxFromScenario": m90,
    "rcxFromYours": MessageLookupByLibrary.simpleMessage("이 그룹용 사용자 설정"),
    "rcxGroupProfiles": MessageLookupByLibrary.simpleMessage("동작"),
    "rcxGroupProfilesHint": MessageLookupByLibrary.simpleMessage(
      "그룹이 서버를 고르는 방식입니다. 직접 만든 항목은 탭하여 편집하고, 그 외 항목은 복사본을 편집합니다.",
    ),
    "rcxHealthAlive": MessageLookupByLibrary.simpleMessage("작동 중"),
    "rcxHealthDead": MessageLookupByLibrary.simpleMessage("작동 안 함"),
    "rcxHealthStale": MessageLookupByLibrary.simpleMessage("이전에 작동"),
    "rcxHealthUnknown": MessageLookupByLibrary.simpleMessage("확인 안 됨"),
    "rcxHistory": MessageLookupByLibrary.simpleMessage("기록"),
    "rcxHistoryVersions": MessageLookupByLibrary.simpleMessage("이전 버전"),
    "rcxHowToChoose": MessageLookupByLibrary.simpleMessage("서버 선택 방법"),
    "rcxHubAuto": MessageLookupByLibrary.simpleMessage("시나리오 사용"),
    "rcxHubBundle": MessageLookupByLibrary.simpleMessage("이 파일의 내용"),
    "rcxHubChange": MessageLookupByLibrary.simpleMessage("시나리오 선택"),
    "rcxHubCopyConfirm": MessageLookupByLibrary.simpleMessage("사본 편집"),
    "rcxHubCopyMessage": m91,
    "rcxHubCopyTitle": MessageLookupByLibrary.simpleMessage("사본을 편집할까요?"),
    "rcxHubDescriptionHint": MessageLookupByLibrary.simpleMessage(
      "이 시나리오가 하는 일",
    ),
    "rcxHubEverythingElse": MessageLookupByLibrary.simpleMessage("나머지 트래픽"),
    "rcxHubGroupsEmpty": MessageLookupByLibrary.simpleMessage(
      "이 구독에는 활성 스크립트 그룹이 없습니다.",
    ),
    "rcxHubLibrary": MessageLookupByLibrary.simpleMessage("시나리오 라이브러리"),
    "rcxHubNeedsCore": MessageLookupByLibrary.simpleMessage(
      "자동 라우팅을 보려면 연결을 시작하세요",
    ),
    "rcxHubNetworks": MessageLookupByLibrary.simpleMessage("네트워크 종류"),
    "rcxHubNoProfile": MessageLookupByLibrary.simpleMessage("구독 없음"),
    "rcxHubNoProfileHint": MessageLookupByLibrary.simpleMessage(
      "먼저 구독을 추가하세요. 자동 라우팅은 그 그룹을 사용합니다.",
    ),
    "rcxHubOffHint": MessageLookupByLibrary.simpleMessage(
      "시나리오는 이 구독의 경로, 프록시 그룹, 터널 모드를 제어할 수 있습니다.",
    ),
    "rcxHubOtherGroups": MessageLookupByLibrary.simpleMessage("이 시나리오의 그룹"),
    "rcxHubOtherGroupsHint": MessageLookupByLibrary.simpleMessage(
      "이 시나리오가 개별 구독 그룹에 하는 작업입니다.",
    ),
    "rcxHubRoutes": MessageLookupByLibrary.simpleMessage("경로"),
    "rcxHubRoutesHint": MessageLookupByLibrary.simpleMessage(
      "트래픽은 위에서부터 처음 일치하는 경로를 따르고, 나머지는 \'나머지 트래픽\'을 따릅니다.",
    ),
    "rcxHubRoutesRuleOnly": m92,
    "rcxImportAdd": MessageLookupByLibrary.simpleMessage("내 라이브러리에 추가"),
    "rcxImportNeedsCore": MessageLookupByLibrary.simpleMessage(
      "이 파일을 확인하려면 앱의 코어를 시작하세요.",
    ),
    "rcxImportTitle": MessageLookupByLibrary.simpleMessage("자동 라우팅 가져오기"),
    "rcxImported": m93,
    "rcxJournalFailure": m94,
    "rcxJournalMode": m95,
    "rcxKindChecking": MessageLookupByLibrary.simpleMessage("확인 중"),
    "rcxKindGroupsHint": MessageLookupByLibrary.simpleMessage(
      "이 네트워크에서는 시나리오의 같은 이름 그룹을 대체하고, 나머지는 다른 모든 네트워크와 동일하게 동작합니다.",
    ),
    "rcxKindName": MessageLookupByLibrary.simpleMessage("이름"),
    "rcxKindNameInvalid": MessageLookupByLibrary.simpleMessage(
      "영문 소문자, 숫자, 하이픈, 최대 24자",
    ),
    "rcxKindOpen": MessageLookupByLibrary.simpleMessage("제한 없는 인터넷"),
    "rcxKindPortal": MessageLookupByLibrary.simpleMessage("로그인 페이지"),
    "rcxKindWhen": MessageLookupByLibrary.simpleMessage("인식 조건"),
    "rcxKindWhenHint": MessageLookupByLibrary.simpleMessage(
      "종류는 위에서 아래로 검사하며, 처음 일치하는 종류가 네트워크에 적용됩니다.",
    ),
    "rcxKindWhitelist": MessageLookupByLibrary.simpleMessage("화이트리스트 전용"),
    "rcxLadderAdd": MessageLookupByLibrary.simpleMessage("단계 추가"),
    "rcxLadderAdvanced": MessageLookupByLibrary.simpleMessage("고급 조건…"),
    "rcxLadderAnyWorking": MessageLookupByLibrary.simpleMessage("작동하는 아무 서버"),
    "rcxLadderCountry": MessageLookupByLibrary.simpleMessage("국가"),
    "rcxLadderEmptyHint": MessageLookupByLibrary.simpleMessage(
      "단계를 추가하면 특정 서버를 우선할 수 있습니다",
    ),
    "rcxLadderExceptCountries": MessageLookupByLibrary.simpleMessage("이 국가 제외"),
    "rcxLadderFallThrough": MessageLookupByLibrary.simpleMessage("모두 작동하지 않으면"),
    "rcxLadderFits": m96,
    "rcxLadderInherited": MessageLookupByLibrary.simpleMessage(
      "동작의 설정입니다. 단계를 편집하면 나만의 순서가 됩니다",
    ),
    "rcxLadderLastResortHint": MessageLookupByLibrary.simpleMessage(
      "최후의 수단 단계의 서버는 아래 단계를 포함해 다른 어느 단계에도 작동하는 서버가 없을 때만 사용됩니다.",
    ),
    "rcxLadderLatency": m97,
    "rcxLadderLatencyUnder": MessageLookupByLibrary.simpleMessage("지연 상한(ms)"),
    "rcxLadderNameContains": MessageLookupByLibrary.simpleMessage("이름에 포함"),
    "rcxLadderNameHas": m98,
    "rcxLadderNot": m99,
    "rcxLadderOther": MessageLookupByLibrary.simpleMessage("기타 조건"),
    "rcxLadderProvider": m100,
    "rcxLadderServersIn": MessageLookupByLibrary.simpleMessage("이 단계의 서버"),
    "rcxLadderStep": m101,
    "rcxLadderTag": m102,
    "rcxLadderTitle": MessageLookupByLibrary.simpleMessage("서버 순서"),
    "rcxLadderUdp": MessageLookupByLibrary.simpleMessage("UDP"),
    "rcxLastResort": MessageLookupByLibrary.simpleMessage("최후의 수단"),
    "rcxLevel": MessageLookupByLibrary.simpleMessage("복잡도"),
    "rcxLevelAdvanced": MessageLookupByLibrary.simpleMessage("고급"),
    "rcxLevelSimple": MessageLookupByLibrary.simpleMessage("간단"),
    "rcxLine": m103,
    "rcxLintCheckUnused": m104,
    "rcxLintConsent": m105,
    "rcxLintGroupMissing": m106,
    "rcxLintPoolEmpty": m107,
    "rcxLintTagUnused": m108,
    "rcxLintTierEmpty": m109,
    "rcxLintTierUnreachable": m110,
    "rcxMainGroup": MessageLookupByLibrary.simpleMessage("나머지 트래픽"),
    "rcxMakeSmart": MessageLookupByLibrary.simpleMessage("스크립트로 선택"),
    "rcxMakeSmartHint": MessageLookupByLibrary.simpleMessage(
      "선택한 동작에 따라 이 그룹의 서버 선택 방식이 결정됩니다.",
    ),
    "rcxManageHint": MessageLookupByLibrary.simpleMessage(
      "도구 → 고급 설정 → 스크립트로 제어하는 그룹에서 동작을 관리하세요.",
    ),
    "rcxMatchAdd": MessageLookupByLibrary.simpleMessage("항목 추가"),
    "rcxMatchAllServices": MessageLookupByLibrary.simpleMessage("모든 서비스"),
    "rcxMatchCidr": MessageLookupByLibrary.simpleMessage("IP 범위"),
    "rcxMatchCustom": MessageLookupByLibrary.simpleMessage("사용자 지정"),
    "rcxMatchDomain": MessageLookupByLibrary.simpleMessage("도메인"),
    "rcxMatchGeoip": MessageLookupByLibrary.simpleMessage("IP 카테고리"),
    "rcxMatchGeosite": MessageLookupByLibrary.simpleMessage("사이트 카테고리"),
    "rcxMatchHint": MessageLookupByLibrary.simpleMessage(
      "이 경로가 추가로 처리할 도메인, IP 범위, 앱 또는 규칙 세트입니다.",
    ),
    "rcxMatchInvalid": MessageLookupByLibrary.simpleMessage("잘못된 값"),
    "rcxMatchKeyword": MessageLookupByLibrary.simpleMessage("도메인 키워드"),
    "rcxMatchMore": m111,
    "rcxMatchNoResolve": MessageLookupByLibrary.simpleMessage("도메인 확인 안 함"),
    "rcxMatchNone": MessageLookupByLibrary.simpleMessage("선택한 트래픽 없음"),
    "rcxMatchProcess": MessageLookupByLibrary.simpleMessage("앱"),
    "rcxMatchRuleSet": MessageLookupByLibrary.simpleMessage("규칙 세트"),
    "rcxMatchServices": MessageLookupByLibrary.simpleMessage("서비스"),
    "rcxMatchSuffix": MessageLookupByLibrary.simpleMessage("도메인 및 하위 도메인"),
    "rcxMatchType": MessageLookupByLibrary.simpleMessage("유형"),
    "rcxMatchTypeHint": MessageLookupByLibrary.simpleMessage(
      "도메인 접미사는 모든 하위 도메인도 포함합니다.",
    ),
    "rcxMatchValue": MessageLookupByLibrary.simpleMessage("값"),
    "rcxMergeFailed": MessageLookupByLibrary.simpleMessage("변경 사항을 가져오지 못했습니다"),
    "rcxMerged": MessageLookupByLibrary.simpleMessage("변경 사항을 가져왔습니다"),
    "rcxMergedConflicts": m112,
    "rcxModeAuto": MessageLookupByLibrary.simpleMessage("자동"),
    "rcxModeAutoHint": MessageLookupByLibrary.simpleMessage(
      "서버 순서에 따라 작동하는 가장 좋은 서버를 고르고, 장애가 나면 전환합니다.",
    ),
    "rcxModeBackToAuto": MessageLookupByLibrary.simpleMessage("모드를 시나리오에 돌려주기"),
    "rcxModeByScenario": MessageLookupByLibrary.simpleMessage(
      "이 네트워크의 모드는 시나리오가 정합니다",
    ),
    "rcxModeIs": m113,
    "rcxModeKeep": MessageLookupByLibrary.simpleMessage("변경 안 함"),
    "rcxModeManual": MessageLookupByLibrary.simpleMessage("수동"),
    "rcxModeManualHint": MessageLookupByLibrary.simpleMessage(
      "프록시에서 선택한 서버를 계속 사용합니다.",
    ),
    "rcxModeManualNow": MessageLookupByLibrary.simpleMessage(
      "모드를 직접 선택했습니다. 시나리오 연동을(를) 선택할 때까지 시나리오는 대기합니다",
    ),
    "rcxModePinnedHint": m114,
    "rcxModeScenario": MessageLookupByLibrary.simpleMessage("시나리오 연동"),
    "rcxModeYours": MessageLookupByLibrary.simpleMessage(
      "이 네트워크에서는 모드를 직접 관리합니다",
    ),
    "rcxNeedsConsent": MessageLookupByLibrary.simpleMessage("허용이 필요합니다"),
    "rcxNetwork": m115,
    "rcxNewProfile": MessageLookupByLibrary.simpleMessage("새 동작"),
    "rcxNewScenario": MessageLookupByLibrary.simpleMessage("새 시나리오"),
    "rcxOnThisNetwork": MessageLookupByLibrary.simpleMessage("이 네트워크에서"),
    "rcxOnly": m116,
    "rcxOpFail": MessageLookupByLibrary.simpleMessage("실패함"),
    "rcxOpIn": MessageLookupByLibrary.simpleMessage("다음 중 하나"),
    "rcxOpIs": MessageLookupByLibrary.simpleMessage("같음"),
    "rcxOpIsNot": MessageLookupByLibrary.simpleMessage("같지 않음"),
    "rcxOpMatches": MessageLookupByLibrary.simpleMessage("일치함"),
    "rcxOpOk": MessageLookupByLibrary.simpleMessage("성공함"),
    "rcxOwnProfile": MessageLookupByLibrary.simpleMessage("그룹에 설정된 대로"),
    "rcxOwnProfileHint": MessageLookupByLibrary.simpleMessage(
      "그룹은 자체 설정의 동작을 유지합니다.",
    ),
    "rcxPatternInvalid": MessageLookupByLibrary.simpleMessage(
      "패턴이 올바른 정규식이 아닙니다",
    ),
    "rcxPendingTier": m117,
    "rcxPinned": m118,
    "rcxPinnedLabel": MessageLookupByLibrary.simpleMessage("고정"),
    "rcxPoolExclude": MessageLookupByLibrary.simpleMessage("서버 제외"),
    "rcxPoolInclude": MessageLookupByLibrary.simpleMessage("서버만"),
    "rcxProblemGroupEmpty": MessageLookupByLibrary.simpleMessage(
      "그룹에 서버가 없습니다",
    ),
    "rcxProblemGroupUnavailable": MessageLookupByLibrary.simpleMessage(
      "현재 설정에서 이 그룹은 선택기 그룹이 아닙니다",
    ),
    "rcxProblemProfileInvalid": m119,
    "rcxProblemProfileMissing": m120,
    "rcxProblemStoreFailed": m121,
    "rcxProfile": MessageLookupByLibrary.simpleMessage("동작"),
    "rcxProfileDescriptionHint": MessageLookupByLibrary.simpleMessage(
      "이 동작이 하는 일",
    ),
    "rcxProfileName": MessageLookupByLibrary.simpleMessage("이름"),
    "rcxProgramMember": MessageLookupByLibrary.simpleMessage("항목"),
    "rcxReasonBest": MessageLookupByLibrary.simpleMessage("최적의 서버입니다"),
    "rcxReasonBetterTier": m122,
    "rcxReasonChangeServer": m123,
    "rcxReasonChecking": MessageLookupByLibrary.simpleMessage("더 나은 후보 확인 중"),
    "rcxReasonConfirming": MessageLookupByLibrary.simpleMessage(
      "더 빠른 서버의 추가 측정이 필요합니다",
    ),
    "rcxReasonDwell": MessageLookupByLibrary.simpleMessage(
      "최근 전환하여 다음 변경 전 대기 중",
    ),
    "rcxReasonFailover": m124,
    "rcxReasonFaster": m125,
    "rcxReasonFixed": m126,
    "rcxReasonFixedMissing": m127,
    "rcxReasonFlapLimit": m128,
    "rcxReasonHoldPinned": MessageLookupByLibrary.simpleMessage("고정된 서버 유지"),
    "rcxReasonIdle": m129,
    "rcxReasonInitial": MessageLookupByLibrary.simpleMessage(
      "사용 가능한 최적의 서버 선택",
    ),
    "rcxReasonManual": MessageLookupByLibrary.simpleMessage("수동으로 제어 중"),
    "rcxReasonNetworkChanged": MessageLookupByLibrary.simpleMessage(
      "네트워크가 변경됨",
    ),
    "rcxReasonNetworkSuspect": MessageLookupByLibrary.simpleMessage(
      "네트워크가 끊긴 것 같아 서버를 탓하지 않습니다",
    ),
    "rcxReasonNoAlternative": MessageLookupByLibrary.simpleMessage(
      "전환할 다른 작동 서버가 없습니다",
    ),
    "rcxReasonOutOfPool": m130,
    "rcxReasonPaused": m131,
    "rcxReasonRouteInvalid": m132,
    "rcxReasonRouteNameTaken": m133,
    "rcxReasonRouteToMissing": m134,
    "rcxReasonSelectFailed": MessageLookupByLibrary.simpleMessage(
      "서버를 선택할 수 없습니다",
    ),
    "rcxReasonSplitOff": MessageLookupByLibrary.simpleMessage(
      "직접 연결 사이트가 다시 직접 연결됩니다",
    ),
    "rcxReasonSplitOn": MessageLookupByLibrary.simpleMessage(
      "직접 연결 사이트가 이제 이 그룹을 거칩니다",
    ),
    "rcxReasonStranded": MessageLookupByLibrary.simpleMessage(
      "작동하는 서버가 없어 현재 서버를 유지합니다",
    ),
    "rcxReasonSwitchFixed": m135,
    "rcxReasonSwitchPinned": m136,
    "rcxReasonSwitchStranded": m137,
    "rcxReasonWorking": MessageLookupByLibrary.simpleMessage(
      "작동 중이며 장애 전까지 유지",
    ),
    "rcxRouteAdd": MessageLookupByLibrary.simpleMessage("경로 추가"),
    "rcxRouteChoose": MessageLookupByLibrary.simpleMessage("선택"),
    "rcxRouteEdit": MessageLookupByLibrary.simpleMessage("경로 수정"),
    "rcxRouteGroup": MessageLookupByLibrary.simpleMessage("경로로 생성됨"),
    "rcxRouteGroupHint": m138,
    "rcxRouteName": MessageLookupByLibrary.simpleMessage("이름"),
    "rcxRouteNameLong": MessageLookupByLibrary.simpleMessage("이름이 너무 깁니다"),
    "rcxRouteNameReserved": MessageLookupByLibrary.simpleMessage("예약된 이름입니다"),
    "rcxRouteNew": MessageLookupByLibrary.simpleMessage("새 경로"),
    "rcxRouteSendAutoHint": MessageLookupByLibrary.simpleMessage(
      "작동하는 가장 좋은 서버를 자동으로 선택합니다.",
    ),
    "rcxRouteSendDirectHint": MessageLookupByLibrary.simpleMessage(
      "이 트래픽은 프록시를 거치지 않습니다.",
    ),
    "rcxRouteSendFixed": MessageLookupByLibrary.simpleMessage("서버 하나"),
    "rcxRouteSendFixedHint": MessageLookupByLibrary.simpleMessage(
      "이 트래픽은 항상 선택한 서버나 그룹을 거칩니다.",
    ),
    "rcxRouteTarget": MessageLookupByLibrary.simpleMessage("서버"),
    "rcxRouteWhere": MessageLookupByLibrary.simpleMessage("보낼 곳"),
    "rcxScenario": MessageLookupByLibrary.simpleMessage("시나리오"),
    "rcxScenarioDrives": m139,
    "rcxScenarioGroups": MessageLookupByLibrary.simpleMessage("그룹"),
    "rcxScenarioKindsHint": MessageLookupByLibrary.simpleMessage(
      "직접 진단으로 네트워크를 인식한 뒤 각 네트워크의 모드와 그룹을 변경하세요.",
    ),
    "rcxScenarioMode": MessageLookupByLibrary.simpleMessage("연결 모드"),
    "rcxScenarios": MessageLookupByLibrary.simpleMessage("시나리오"),
    "rcxScenariosHint": MessageLookupByLibrary.simpleMessage(
      "시나리오를 눌러 편집하세요. 기본 및 제공업체 시나리오는 사본으로 열립니다.",
    ),
    "rcxSendBest": MessageLookupByLibrary.simpleMessage("최적의 서버"),
    "rcxSendDirect": MessageLookupByLibrary.simpleMessage("직접 연결"),
    "rcxServers": MessageLookupByLibrary.simpleMessage("서버"),
    "rcxServersMatch": m140,
    "rcxServersPattern": MessageLookupByLibrary.simpleMessage("이름 패턴"),
    "rcxSmartGroups": MessageLookupByLibrary.simpleMessage("스크립트로 제어하는 그룹"),
    "rcxSourceBuiltin": MessageLookupByLibrary.simpleMessage("기본 제공"),
    "rcxSourceChanged": MessageLookupByLibrary.simpleMessage("원본이 변경되었습니다"),
    "rcxSourceChanges": MessageLookupByLibrary.simpleMessage("변경된 내용"),
    "rcxSourceProvider": MessageLookupByLibrary.simpleMessage("제공자 제공"),
    "rcxSourceUser": MessageLookupByLibrary.simpleMessage("내 프로필"),
    "rcxStranded": MessageLookupByLibrary.simpleMessage("작동하는 서버가 없을 때"),
    "rcxStrandedDirect": MessageLookupByLibrary.simpleMessage("직접 연결"),
    "rcxStrandedHold": MessageLookupByLibrary.simpleMessage("현재 유지"),
    "rcxStrategyAllServers": MessageLookupByLibrary.simpleMessage(
      "프로필의 모든 서버 사용",
    ),
    "rcxStrategyAuto": MessageLookupByLibrary.simpleMessage("서버 자동 선택"),
    "rcxStrategyCoreUnavailable": MessageLookupByLibrary.simpleMessage(
      "전략을 사용할 수 없습니다. 그룹의 기본 동작을 사용할 수 있습니다.",
    ),
    "rcxStrategyEdit": MessageLookupByLibrary.simpleMessage("전략 편집"),
    "rcxStrategyHold": MessageLookupByLibrary.simpleMessage("작동 중인 서버 유지"),
    "rcxStrategyLines": MessageLookupByLibrary.simpleMessage(
      "해당 필드에 기존 서버, 그룹 또는 제공업체 이름을 한 줄에 하나씩 입력하세요.",
    ),
    "rcxStrategyLowestLatency": MessageLookupByLibrary.simpleMessage(
      "측정된 지연 시간이 낮은 서버 우선",
    ),
    "rcxStrategyNotApplied": MessageLookupByLibrary.simpleMessage(
      "전략을 적용하지 못했습니다",
    ),
    "rcxStrategyPreferNames": MessageLookupByLibrary.simpleMessage(
      "이 문자가 포함된 이름 우선",
    ),
    "rcxStrategyProfileChanged": MessageLookupByLibrary.simpleMessage(
      "활성 프로필이 변경되었습니다. 저장하려면 편집기를 다시 여세요.",
    ),
    "rcxStrategyYaml": MessageLookupByLibrary.simpleMessage("YAML 편집"),
    "rcxStudioCharacter": MessageLookupByLibrary.simpleMessage("특성"),
    "rcxStudioCharacterHint": MessageLookupByLibrary.simpleMessage(
      "전환은 더 빠른 서버로 얼마나 쉽게 옮겨 가는지이고, 확인은 정확도와 배터리 소모를 맞바꿉니다.",
    ),
    "rcxStudioPreview": MessageLookupByLibrary.simpleMessage("지금 선택될 항목"),
    "rcxStudioPreviewHint": MessageLookupByLibrary.simpleMessage(
      "그룹을 선택하면 이 동작이 그 그룹에서 고를 서버를 볼 수 있습니다.",
    ),
    "rcxStudioRanking": MessageLookupByLibrary.simpleMessage("모든 후보"),
    "rcxStudioServersHint": MessageLookupByLibrary.simpleMessage(
      "이 조건 밖의 서버는 절대 선택되지 않습니다.",
    ),
    "rcxSwitching": MessageLookupByLibrary.simpleMessage("전환"),
    "rcxTagName": MessageLookupByLibrary.simpleMessage("태그 이름"),
    "rcxTagNameInvalid": MessageLookupByLibrary.simpleMessage(
      "영문자, 숫자, -, _만 사용 가능, 최대 24자",
    ),
    "rcxTags": MessageLookupByLibrary.simpleMessage("태그"),
    "rcxTagsHint": MessageLookupByLibrary.simpleMessage(
      "태그는 서버 묶음에 한 번 이름을 붙여 두고, 우선순위에서 tag(name)으로 사용합니다.",
    ),
    "rcxThirdParty": MessageLookupByLibrary.simpleMessage("서드파티"),
    "rcxTierLabel": MessageLookupByLibrary.simpleMessage("레이블"),
    "rcxTitle": MessageLookupByLibrary.simpleMessage("자동 라우팅"),
    "rcxTurnOff": MessageLookupByLibrary.simpleMessage("스크립트 선택 해제"),
    "rcxUntilCheck": m141,
    "rcxUntilConfirm": m142,
    "rcxUntilDwell": m143,
    "rcxUseCheck": m144,
    "rcxUseDiagnostic": m145,
    "rcxUseEcho": MessageLookupByLibrary.simpleMessage("출구 국가 확인"),
    "rcxWarnings": MessageLookupByLibrary.simpleMessage("경고"),
    "rcxWhy": MessageLookupByLibrary.simpleMessage("이 서버를 선택한 이유"),
    "rcxWouldDo": MessageLookupByLibrary.simpleMessage("기본 동작"),
    "rcxWouldServers": m146,
    "rcxYaml": MessageLookupByLibrary.simpleMessage("YAML"),
    "recentBackup": MessageLookupByLibrary.simpleMessage("최근 백업"),
    "recentRequests": MessageLookupByLibrary.simpleMessage("최근 요청"),
    "recommendedIcons": MessageLookupByLibrary.simpleMessage("추천"),
    "recordOnlyMetadata": MessageLookupByLibrary.simpleMessage(
      "이 기록은 메타데이터만 저장합니다. 원본 파일에서 복원하세요.",
    ),
    "recordType": MessageLookupByLibrary.simpleMessage("레코드 유형"),
    "redirPort": MessageLookupByLibrary.simpleMessage("Redir 포트"),
    "redo": MessageLookupByLibrary.simpleMessage("다시 실행"),
    "refresh": MessageLookupByLibrary.simpleMessage("새로 고침"),
    "regex": MessageLookupByLibrary.simpleMessage("정규식"),
    "releaseMemory": MessageLookupByLibrary.simpleMessage("메모리 해제"),
    "releaseMemoryFailed": MessageLookupByLibrary.simpleMessage(
      "메모리를 해제하지 못했습니다",
    ),
    "remote": MessageLookupByLibrary.simpleMessage("원격"),
    "remoteDestination": MessageLookupByLibrary.simpleMessage("원격 목적지"),
    "remoteDnsResolve": MessageLookupByLibrary.simpleMessage("원격 DNS 확인"),
    "remove": MessageLookupByLibrary.simpleMessage("제거"),
    "rename": MessageLookupByLibrary.simpleMessage("이름 변경"),
    "replace": MessageLookupByLibrary.simpleMessage("바꾸기"),
    "replaceAll": MessageLookupByLibrary.simpleMessage("모두 바꾸기"),
    "request": MessageLookupByLibrary.simpleMessage("요청"),
    "requestHeaders": MessageLookupByLibrary.simpleMessage("요청 헤더"),
    "requests": MessageLookupByLibrary.simpleMessage("요청"),
    "requestsAndUpdates": MessageLookupByLibrary.simpleMessage("요청 및 업데이트"),
    "required": MessageLookupByLibrary.simpleMessage("필수"),
    "reset": MessageLookupByLibrary.simpleMessage("초기화"),
    "resetPageChangesTip": MessageLookupByLibrary.simpleMessage(
      "이 페이지에 변경 사항이 있습니다. 초기화하시겠습니까?",
    ),
    "resetTip": MessageLookupByLibrary.simpleMessage("초기화하시겠습니까?"),
    "resourceUpdateInterval": MessageLookupByLibrary.simpleMessage(
      "자동 업데이트 간격",
    ),
    "resourceUpdateIntervalTip": MessageLookupByLibrary.simpleMessage(
      "자동 업데이트 간격은 0보다 커야 합니다",
    ),
    "resources": MessageLookupByLibrary.simpleMessage("리소스"),
    "respectRules": MessageLookupByLibrary.simpleMessage("규칙 준수"),
    "respectRulesDesc": MessageLookupByLibrary.simpleMessage(
      "규칙 준수는 DNS 연결을 규칙에 따라 라우팅하며 Proxy Server Nameserver가 필요합니다.",
    ),
    "responseCode": MessageLookupByLibrary.simpleMessage("응답 코드"),
    "restart": MessageLookupByLibrary.simpleMessage("다시 시작"),
    "restartCoreTip": MessageLookupByLibrary.simpleMessage("코어를 다시 시작하시겠습니까?"),
    "restartPending": MessageLookupByLibrary.simpleMessage(
      "Changes require applying and restarting VPN",
    ),
    "restartPendingCount": m147,
    "restartTag": MessageLookupByLibrary.simpleMessage("Restart VPN"),
    "restore": MessageLookupByLibrary.simpleMessage("복원"),
    "restoreAllData": MessageLookupByLibrary.simpleMessage("모든 데이터 복원"),
    "restoreBackup": MessageLookupByLibrary.simpleMessage("백업 복원"),
    "restoreBackupDesc": MessageLookupByLibrary.simpleMessage(
      "로컬 파일에서 전체 데이터 가져오기",
    ),
    "restoreConfirmDesc": MessageLookupByLibrary.simpleMessage(
      "복원하면 현재 데이터가 덮어써지며 자동으로 되돌릴 수 없습니다. 먼저 백업하세요.",
    ),
    "restoreConfirmTitle": MessageLookupByLibrary.simpleMessage("복원 확인"),
    "restoreDefault": MessageLookupByLibrary.simpleMessage("Restore default"),
    "restoreFullDesc": MessageLookupByLibrary.simpleMessage(
      "로컬 파일에서 전체 데이터 가져오기",
    ),
    "restoreOnlyConfig": MessageLookupByLibrary.simpleMessage("프로필만 복원"),
    "restoreSettings": MessageLookupByLibrary.simpleMessage("복원 설정"),
    "restoreStrategy": MessageLookupByLibrary.simpleMessage("복원 방식"),
    "restoreStrategyCompatible": MessageLookupByLibrary.simpleMessage("호환"),
    "restoreStrategyOverride": MessageLookupByLibrary.simpleMessage("덮어쓰기"),
    "restoreSuccess": MessageLookupByLibrary.simpleMessage("복원 완료"),
    "result": MessageLookupByLibrary.simpleMessage("결과"),
    "retry": MessageLookupByLibrary.simpleMessage("다시 시도"),
    "routeAddress": MessageLookupByLibrary.simpleMessage("라우팅 주소"),
    "routeBoard": MessageLookupByLibrary.simpleMessage("라우팅"),
    "routeBoardDesc": MessageLookupByLibrary.simpleMessage(
      "이 기기에서 목적지까지 가는 경로",
    ),
    "routeCarrier": MessageLookupByLibrary.simpleMessage("통신사"),
    "routeExcludeAddress": MessageLookupByLibrary.simpleMessage("라우팅 제외 주소"),
    "routeFrom": MessageLookupByLibrary.simpleMessage("기기"),
    "routeMapFlat": MessageLookupByLibrary.simpleMessage("평면 지도"),
    "routeMapGlobe": MessageLookupByLibrary.simpleMessage("3D 지구본"),
    "routeTo": MessageLookupByLibrary.simpleMessage("목적지"),
    "routeVia": MessageLookupByLibrary.simpleMessage("노드"),
    "routingMark": MessageLookupByLibrary.simpleMessage("라우팅 마크"),
    "ru": MessageLookupByLibrary.simpleMessage("러시아어"),
    "rule": MessageLookupByLibrary.simpleMessage("규칙"),
    "ruleActionAndDesc": MessageLookupByLibrary.simpleMessage("논리 규칙 AND"),
    "ruleActionDomainDesc": MessageLookupByLibrary.simpleMessage("전체 도메인 일치"),
    "ruleActionDomainKeywordDesc": MessageLookupByLibrary.simpleMessage(
      "도메인 키워드 일치",
    ),
    "ruleActionDomainRegexDesc": MessageLookupByLibrary.simpleMessage(
      "도메인 정규식 일치",
    ),
    "ruleActionDomainSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "도메인 접미사 일치",
    ),
    "ruleActionDomainWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "와일드카드 일치, *와 ?만 지원",
    ),
    "ruleActionDscpDesc": MessageLookupByLibrary.simpleMessage(
      "DSCP 마크 일치(tproxy UDP 인바운드 전용)",
    ),
    "ruleActionDstPortDesc": MessageLookupByLibrary.simpleMessage(
      "목적지 포트 범위 일치",
    ),
    "ruleActionGeoipDesc": MessageLookupByLibrary.simpleMessage("IP의 국가 코드 일치"),
    "ruleActionGeositeDesc": MessageLookupByLibrary.simpleMessage(
      "Geosite의 도메인 일치",
    ),
    "ruleActionInNameDesc": MessageLookupByLibrary.simpleMessage("인바운드 이름 일치"),
    "ruleActionInPortDesc": MessageLookupByLibrary.simpleMessage("인바운드 포트 일치"),
    "ruleActionInTypeDesc": MessageLookupByLibrary.simpleMessage("인바운드 유형 일치"),
    "ruleActionInUserDesc": MessageLookupByLibrary.simpleMessage(
      "인바운드 사용자 이름 일치, 여러 사용자 이름은 /로 구분",
    ),
    "ruleActionIpAsnDesc": MessageLookupByLibrary.simpleMessage("IP의 ASN 일치"),
    "ruleActionIpCidr6Desc": MessageLookupByLibrary.simpleMessage(
      "IP 주소 범위 일치, IP-CIDR6는 별칭일 뿐입니다",
    ),
    "ruleActionIpCidrDesc": MessageLookupByLibrary.simpleMessage("IP 주소 범위 일치"),
    "ruleActionIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "IP 접미사 범위 일치",
    ),
    "ruleActionMatchDesc": MessageLookupByLibrary.simpleMessage(
      "모든 요청과 일치, 조건 불필요",
    ),
    "ruleActionNetworkDesc": MessageLookupByLibrary.simpleMessage(
      "TCP 또는 UDP 일치",
    ),
    "ruleActionNotDesc": MessageLookupByLibrary.simpleMessage("논리 규칙 NOT"),
    "ruleActionOrDesc": MessageLookupByLibrary.simpleMessage("논리 규칙 OR"),
    "ruleActionProcessNameDesc": MessageLookupByLibrary.simpleMessage(
      "프로세스 이름으로 일치, Android에서는 패키지 이름과 일치",
    ),
    "ruleActionProcessNameRegexDesc": MessageLookupByLibrary.simpleMessage(
      "프로세스 이름 정규식으로 일치, Android에서는 패키지 이름과 일치",
    ),
    "ruleActionProcessNameWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "프로세스 이름 와일드카드로 일치, *와 ?만 지원",
    ),
    "ruleActionProcessPathDesc": MessageLookupByLibrary.simpleMessage(
      "전체 프로세스 경로로 일치",
    ),
    "ruleActionProcessPathRegexDesc": MessageLookupByLibrary.simpleMessage(
      "프로세스 경로 정규식으로 일치",
    ),
    "ruleActionProcessPathWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "프로세스 경로 와일드카드로 일치, *와 ?만 지원",
    ),
    "ruleActionRematchNameDesc": MessageLookupByLibrary.simpleMessage(
      "리매치 이름 일치, 여러 이름은 /로 구분",
    ),
    "ruleActionRuleSetDesc": MessageLookupByLibrary.simpleMessage(
      "규칙 세트 참조, rule-providers 필요",
    ),
    "ruleActionSrcGeoipDesc": MessageLookupByLibrary.simpleMessage(
      "출발지 IP의 국가 코드 일치",
    ),
    "ruleActionSrcIpAsnDesc": MessageLookupByLibrary.simpleMessage(
      "출발지 IP의 ASN 일치",
    ),
    "ruleActionSrcIpCidrDesc": MessageLookupByLibrary.simpleMessage(
      "출발지 IP 주소 범위 일치",
    ),
    "ruleActionSrcIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "출발지 IP 접미사 범위 일치",
    ),
    "ruleActionSrcPortDesc": MessageLookupByLibrary.simpleMessage(
      "출발지 포트 범위 일치",
    ),
    "ruleActionSubRuleDesc": MessageLookupByLibrary.simpleMessage(
      "하위 규칙으로 일치, 괄호에 유의",
    ),
    "ruleActionUidDesc": MessageLookupByLibrary.simpleMessage(
      "Linux 사용자 ID 일치",
    ),
    "ruleEmpty": MessageLookupByLibrary.simpleMessage("규칙이 비어 있습니다"),
    "ruleHitCount": m148,
    "ruleHitDetail": m149,
    "ruleHitShare": m150,
    "ruleHits": MessageLookupByLibrary.simpleMessage("규칙 히트"),
    "ruleListInvalid": MessageLookupByLibrary.simpleMessage(
      "규칙은 항목마다 규칙 하나인 YAML 목록이어야 합니다. 예: - DOMAIN,example.com,DIRECT",
    ),
    "rulePresetAdBlock": MessageLookupByLibrary.simpleMessage("Block Ads"),
    "rulePresetBittorrentDirect": MessageLookupByLibrary.simpleMessage(
      "BitTorrent 직접 연결",
    ),
    "rulePresetBlockDot": MessageLookupByLibrary.simpleMessage(
      "DNS over TLS 차단",
    ),
    "rulePresetBlockLoopback": MessageLookupByLibrary.simpleMessage(
      "프록시 루프백 차단",
    ),
    "rulePresetBlockQuic": MessageLookupByLibrary.simpleMessage("QUIC 차단"),
    "rulePresetBlockStun": MessageLookupByLibrary.simpleMessage("STUN 차단"),
    "rulePresetLanDirect": MessageLookupByLibrary.simpleMessage("LAN 직접 연결"),
    "rulePresetSystemServicesDirect": MessageLookupByLibrary.simpleMessage(
      "Apple 및 Microsoft 직접 연결",
    ),
    "ruleProviders": MessageLookupByLibrary.simpleMessage("규칙 공급자"),
    "ruleSet": MessageLookupByLibrary.simpleMessage("규칙 세트"),
    "ruleSetEmptyTip": MessageLookupByLibrary.simpleMessage(
      "규칙 세트에 사용할 수 있는 항목이 없습니다",
    ),
    "ruleSetInvalidTip": MessageLookupByLibrary.simpleMessage(
      "이 mrs 파일을 읽을 수 없습니다",
    ),
    "ruleSetMixedTip": MessageLookupByLibrary.simpleMessage(
      "규칙 세트에 도메인과 IP 범위가 섞여 있어 유형을 판별할 수 없습니다",
    ),
    "ruleTarget": MessageLookupByLibrary.simpleMessage("규칙 대상"),
    "ruleTextInvalid": MessageLookupByLibrary.simpleMessage(
      "규칙은 DOMAIN,example.com,DIRECT처럼 지원하는 유형으로 시작해야 합니다",
    ),
    "rules": MessageLookupByLibrary.simpleMessage("규칙"),
    "rulesCount": m151,
    "runTime": MessageLookupByLibrary.simpleMessage("실행 시간"),
    "running": MessageLookupByLibrary.simpleMessage("실행 중"),
    "runtimeConfig": MessageLookupByLibrary.simpleMessage("런타임 구성"),
    "safeMode": MessageLookupByLibrary.simpleMessage("안전 모드"),
    "safeModeAppTitle": m152,
    "saturation": MessageLookupByLibrary.simpleMessage("채도"),
    "save": MessageLookupByLibrary.simpleMessage("저장"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("변경 사항을 저장하시겠습니까?"),
    "script": MessageLookupByLibrary.simpleMessage("스크립트"),
    "scriptModeDesc": MessageLookupByLibrary.simpleMessage(
      "스크립트 모드: 확장 스크립트로 프로필 전체를 다시 작성합니다",
    ),
    "scrollToSelected": MessageLookupByLibrary.simpleMessage("선택 항목으로 스크롤"),
    "search": MessageLookupByLibrary.simpleMessage("검색"),
    "searchHint": MessageLookupByLibrary.simpleMessage("페이지, 노드, 도구, 설정 검색"),
    "seconds": MessageLookupByLibrary.simpleMessage("초"),
    "secondsCount": m153,
    "secretKey": MessageLookupByLibrary.simpleMessage("키"),
    "sectionsInEffect": m154,
    "select": MessageLookupByLibrary.simpleMessage("선택"),
    "selectAll": MessageLookupByLibrary.simpleMessage("모두 선택"),
    "selectRuleSet": MessageLookupByLibrary.simpleMessage("규칙 세트를 선택하세요"),
    "selectSplitStrategy": MessageLookupByLibrary.simpleMessage("분할 전략을 선택하세요"),
    "send": MessageLookupByLibrary.simpleMessage("보내기"),
    "sendFromPhone": MessageLookupByLibrary.simpleMessage("휴대폰에서 보내기"),
    "sendFromPhoneConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "휴대폰에서 받은 링크를 가져올까요?",
    ),
    "sendFromPhoneDesc": MessageLookupByLibrary.simpleMessage(
      "휴대폰으로 스캔해 이 기기로 링크를 보냅니다",
    ),
    "sendFromPhoneNoNetwork": MessageLookupByLibrary.simpleMessage(
      "이 기기는 로컬 네트워크에 연결되어 있지 않습니다",
    ),
    "sendFromPhonePageHint": MessageLookupByLibrary.simpleMessage(
      "구독 링크 또는 프록시 공유 링크",
    ),
    "sendFromPhonePageSent": MessageLookupByLibrary.simpleMessage(
      "보냈습니다. 다른 기기에서 가져오기를 확인하세요.",
    ),
    "sendFromPhonePageTitle": MessageLookupByLibrary.simpleMessage(
      "Skyward로 링크 보내기",
    ),
    "sendFromPhonePermissionDenied": MessageLookupByLibrary.simpleMessage(
      "휴대폰에서 링크를 받으려면 Skyward가 로컬 네트워크에 접근할 수 있도록 \'근처 기기\' 권한이 필요합니다. 앱 설정에서 켜 주세요.",
    ),
    "sendFromPhoneTip": MessageLookupByLibrary.simpleMessage(
      "휴대폰 카메라로 코드를 스캔한 뒤 열린 페이지에 링크를 붙여 넣으세요. 두 기기가 같은 네트워크에 연결되어 있어야 합니다.",
    ),
    "server": MessageLookupByLibrary.simpleMessage("서버"),
    "serverAddress": MessageLookupByLibrary.simpleMessage("서버 주소"),
    "serviceAbnormalCount": m155,
    "serviceAllAvailable": MessageLookupByLibrary.simpleMessage("모두 사용 가능"),
    "serviceAvailable": MessageLookupByLibrary.simpleMessage("사용 가능"),
    "serviceBlocked": MessageLookupByLibrary.simpleMessage("차단됨"),
    "serviceCheck": MessageLookupByLibrary.simpleMessage("확인"),
    "serviceCheckAll": MessageLookupByLibrary.simpleMessage("모두 확인"),
    "serviceCheckedAt": m156,
    "serviceComingSoon": MessageLookupByLibrary.simpleMessage("출시 예정"),
    "serviceDisallowedIsp": MessageLookupByLibrary.simpleMessage("허용되지 않는 ISP"),
    "serviceFailed": MessageLookupByLibrary.simpleMessage("확인 실패"),
    "serviceManage": MessageLookupByLibrary.simpleMessage("서비스 관리"),
    "serviceOriginalsOnly": MessageLookupByLibrary.simpleMessage("오리지널 콘텐츠만"),
    "servicePending": MessageLookupByLibrary.simpleMessage("확인 전"),
    "serviceRestricted": MessageLookupByLibrary.simpleMessage("접근 제한됨"),
    "serviceShownOnDashboard": MessageLookupByLibrary.simpleMessage(
      "대시보드에 표시됨",
    ),
    "serviceStatus": MessageLookupByLibrary.simpleMessage("서비스 상태"),
    "serviceUnavailable": MessageLookupByLibrary.simpleMessage("사용 불가"),
    "serviceUnsupportedRegion": MessageLookupByLibrary.simpleMessage(
      "지원하지 않는 지역",
    ),
    "settingEntries": MessageLookupByLibrary.simpleMessage("설정"),
    "settings": MessageLookupByLibrary.simpleMessage("설정"),
    "settingsCount": m157,
    "shareLinkUnreadable": m158,
    "shareLinksInvalid": MessageLookupByLibrary.simpleMessage(
      "링크에서 읽을 수 있는 프록시가 없습니다",
    ),
    "shareQrcodeTip": MessageLookupByLibrary.simpleMessage(
      "다른 기기의 Skyward로 스캔하면 이 프로필을 가져올 수 있습니다.",
    ),
    "show": MessageLookupByLibrary.simpleMessage("표시"),
    "showLess": MessageLookupByLibrary.simpleMessage("접기"),
    "showMore": MessageLookupByLibrary.simpleMessage("펼치기"),
    "showNotificationStopAction": MessageLookupByLibrary.simpleMessage(
      "알림에 중지 버튼 표시",
    ),
    "showPassword": MessageLookupByLibrary.simpleMessage("비밀번호 표시"),
    "sidebar": MessageLookupByLibrary.simpleMessage("사이드바"),
    "sidebarBlurDesc": MessageLookupByLibrary.simpleMessage(
      "배경 흐림은 창 뒤의 바탕화면을 사이드바에 비쳐 보이게 합니다.",
    ),
    "silentLaunch": MessageLookupByLibrary.simpleMessage("백그라운드 실행"),
    "silentLaunchDesc": MessageLookupByLibrary.simpleMessage(
      "백그라운드 실행은 창을 표시하지 않고 시작합니다.",
    ),
    "singleAdd": MessageLookupByLibrary.simpleMessage("개별 추가"),
    "singleImport": MessageLookupByLibrary.simpleMessage("개별 가져오기"),
    "singleShareLinkOnly": MessageLookupByLibrary.simpleMessage(
      "여기에는 링크를 하나만 입력하세요. 여러 개는 목록의 빠른 편집에서 편집하세요",
    ),
    "singleValueTip": m159,
    "size": MessageLookupByLibrary.simpleMessage("크기"),
    "skipCertVerify": MessageLookupByLibrary.simpleMessage("인증서 검증 건너뛰기"),
    "skipDomain": MessageLookupByLibrary.simpleMessage("건너뛸 도메인"),
    "skipDomainDesc": MessageLookupByLibrary.simpleMessage(
      "건너뛸 도메인 목록에 있는 스니핑된 도메인은 사용하지 않습니다.",
    ),
    "skipDstAddress": MessageLookupByLibrary.simpleMessage("건너뛸 목적지 주소"),
    "skipSrcAddress": MessageLookupByLibrary.simpleMessage("건너뛸 출발지 주소"),
    "slide": MessageLookupByLibrary.simpleMessage("슬라이드"),
    "sliders": MessageLookupByLibrary.simpleMessage("슬라이더"),
    "sniffProtocols": MessageLookupByLibrary.simpleMessage("프로토콜"),
    "sniffer": MessageLookupByLibrary.simpleMessage("스니퍼"),
    "snifferStatusDesc": MessageLookupByLibrary.simpleMessage(
      "스니퍼는 TLS, HTTP, QUIC 트래픽에서 도메인을 읽어 규칙이 일치할 수 있게 합니다.",
    ),
    "socksPort": MessageLookupByLibrary.simpleMessage("SOCKS 포트"),
    "softStyle": MessageLookupByLibrary.simpleMessage("부드러움"),
    "sort": MessageLookupByLibrary.simpleMessage("정렬"),
    "source": MessageLookupByLibrary.simpleMessage("소스"),
    "sourceIp": MessageLookupByLibrary.simpleMessage("출발지 IP"),
    "specialProxy": MessageLookupByLibrary.simpleMessage("특수 프록시"),
    "specialRules": MessageLookupByLibrary.simpleMessage("특수 규칙"),
    "spectrum": MessageLookupByLibrary.simpleMessage("스펙트럼"),
    "speedStatistics": MessageLookupByLibrary.simpleMessage("속도 통계"),
    "speedTest": MessageLookupByLibrary.simpleMessage("연결 테스트"),
    "speedTestDownloading": MessageLookupByLibrary.simpleMessage(
      "다운로드 속도 측정 중",
    ),
    "speedTestFailed": MessageLookupByLibrary.simpleMessage("테스트 실패"),
    "speedTestMbps": MessageLookupByLibrary.simpleMessage("Mbps"),
    "speedTestMs": MessageLookupByLibrary.simpleMessage("밀리초"),
    "speedTestPinging": MessageLookupByLibrary.simpleMessage("지연 시간 측정 중"),
    "speedTestProvider": MessageLookupByLibrary.simpleMessage("제공자"),
    "speedTestReady": MessageLookupByLibrary.simpleMessage("준비됨"),
    "speedTestResult": MessageLookupByLibrary.simpleMessage("결과"),
    "speedTestRoute": MessageLookupByLibrary.simpleMessage("테스트 경로"),
    "speedTestStart": MessageLookupByLibrary.simpleMessage("테스트 시작"),
    "speedTestStop": MessageLookupByLibrary.simpleMessage("중지"),
    "speedTestSystemRoute": MessageLookupByLibrary.simpleMessage("시스템 경로"),
    "speedTestTesting": MessageLookupByLibrary.simpleMessage("테스트 중"),
    "speedTestUploading": MessageLookupByLibrary.simpleMessage("업로드 속도 측정 중"),
    "splitStrategy": MessageLookupByLibrary.simpleMessage("분할 전략"),
    "splitStrategyNotEmpty": MessageLookupByLibrary.simpleMessage(
      "분할 전략을 입력하세요",
    ),
    "ssidsEmpty": MessageLookupByLibrary.simpleMessage("SSID가 비어 있습니다"),
    "stackGvisorDesc": MessageLookupByLibrary.simpleMessage(
      "gVisor 사용자 공간 스택. 기능과 호환성이 가장 완전하고 메모리 사용량이 상대적으로 큽니다. 변경 후 VPN을 다시 시작해야 합니다.",
    ),
    "stackMipsDesc": MessageLookupByLibrary.simpleMessage(
      "기본값. sing-tun 내장 경량 사용자 공간 스택이며, TCP 혼잡 제어를 지원하는 유일한 스택입니다. 변경 후 VPN을 다시 시작해야 합니다.",
    ),
    "stackMixedDesc": MessageLookupByLibrary.simpleMessage(
      "혼합 스택. TCP는 시스템 커널 스택, UDP는 gVisor가 처리합니다. 변경 후 VPN을 다시 시작해야 합니다.",
    ),
    "stackMode": MessageLookupByLibrary.simpleMessage("스택 모드"),
    "stackModeShortDesc": MessageLookupByLibrary.simpleMessage(
      "Network stack; usually keep default",
    ),
    "stackSystemDesc": MessageLookupByLibrary.simpleMessage(
      "TCP는 시스템 커널 스택이 처리하고 UDP는 커널이 전달합니다. 변경 후 VPN을 다시 시작해야 합니다.",
    ),
    "stackTrace": MessageLookupByLibrary.simpleMessage("스택 트레이스"),
    "standard": MessageLookupByLibrary.simpleMessage("표준"),
    "standardModeDesc": MessageLookupByLibrary.simpleMessage(
      "표준 모드: 프로필 위에 규칙을 추가합니다",
    ),
    "start": MessageLookupByLibrary.simpleMessage("시작"),
    "startBackup": MessageLookupByLibrary.simpleMessage("백업 시작"),
    "startFromScratch": MessageLookupByLibrary.simpleMessage("처음부터 시작"),
    "startVpn": MessageLookupByLibrary.simpleMessage("VPN 시작 중…"),
    "startupAndBackground": MessageLookupByLibrary.simpleMessage("시작 및 백그라운드"),
    "status": MessageLookupByLibrary.simpleMessage("상태"),
    "statusDesc": MessageLookupByLibrary.simpleMessage(
      "DNS를 끄면 시스템 DNS를 사용합니다.",
    ),
    "stop": MessageLookupByLibrary.simpleMessage("중지"),
    "stopVpn": MessageLookupByLibrary.simpleMessage("VPN 중지 중…"),
    "storage": MessageLookupByLibrary.simpleMessage("저장 공간"),
    "storageLocation": MessageLookupByLibrary.simpleMessage("저장 위치"),
    "strategy": MessageLookupByLibrary.simpleMessage("전략"),
    "strictRoute": MessageLookupByLibrary.simpleMessage("엄격한 라우팅"),
    "strictRouteDesc": MessageLookupByLibrary.simpleMessage(
      "엄격한 라우팅은 DNS 등의 트래픽이 TUN을 우회하지 못하게 하며, IPv6가 꺼져 있으면 이 기기의 IPv6 연결을 차단합니다.",
    ),
    "style": MessageLookupByLibrary.simpleMessage("스타일"),
    "submit": MessageLookupByLibrary.simpleMessage("제출"),
    "subscriptionInfo": MessageLookupByLibrary.simpleMessage("구독 정보"),
    "sudoPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "sudo 비밀번호를 입력하세요",
    ),
    "suspended": MessageLookupByLibrary.simpleMessage("일시 중지됨…"),
    "switchProfile": MessageLookupByLibrary.simpleMessage("프로필 전환"),
    "sync": MessageLookupByLibrary.simpleMessage("동기화"),
    "system": MessageLookupByLibrary.simpleMessage("시스템"),
    "systemApp": MessageLookupByLibrary.simpleMessage("시스템 앱"),
    "systemProxy": MessageLookupByLibrary.simpleMessage("시스템 프록시"),
    "systemProxyDesc": MessageLookupByLibrary.simpleMessage(
      "시스템 HTTP 프록시를 설정합니다",
    ),
    "tab": MessageLookupByLibrary.simpleMessage("탭"),
    "tabAnimation": MessageLookupByLibrary.simpleMessage("탭 애니메이션"),
    "takeoverScope": MessageLookupByLibrary.simpleMessage("적용 범위"),
    "takeoverScopeAlways": MessageLookupByLibrary.simpleMessage("항상 켜짐"),
    "takeoverScopeDesc": MessageLookupByLibrary.simpleMessage(
      "VPN이 연결되면 0.0.0.0/0 경로를 시스템이 처리하므로 별도 스위치가 없습니다.",
    ),
    "tapIconToRetry": MessageLookupByLibrary.simpleMessage("아이콘을 눌러 다시 시도"),
    "tapToAuthorize": MessageLookupByLibrary.simpleMessage("눌러서 허용"),
    "target": MessageLookupByLibrary.simpleMessage("대상"),
    "tcpConcurrent": MessageLookupByLibrary.simpleMessage("TCP 동시 연결"),
    "temporary": MessageLookupByLibrary.simpleMessage("임시 파일"),
    "testConnection": MessageLookupByLibrary.simpleMessage("연결 테스트"),
    "testInterval": MessageLookupByLibrary.simpleMessage("테스트 간격"),
    "testUrl": MessageLookupByLibrary.simpleMessage("테스트 URL"),
    "testWhenUsed": MessageLookupByLibrary.simpleMessage("사용할 때 테스트"),
    "textScale": MessageLookupByLibrary.simpleMessage("글자 크기 조절"),
    "textScalePreview": MessageLookupByLibrary.simpleMessage(
      "앱의 글자가 이렇게 표시됩니다",
    ),
    "textSection": MessageLookupByLibrary.simpleMessage("텍스트"),
    "theme": MessageLookupByLibrary.simpleMessage("테마"),
    "themeColor": MessageLookupByLibrary.simpleMessage("테마 색상"),
    "themeMode": MessageLookupByLibrary.simpleMessage("테마 모드"),
    "thisMonth": MessageLookupByLibrary.simpleMessage("이번 달"),
    "tight": MessageLookupByLibrary.simpleMessage("좁게"),
    "time": MessageLookupByLibrary.simpleMessage("시간"),
    "timeout": MessageLookupByLibrary.simpleMessage("시간 초과"),
    "tintedStyle": MessageLookupByLibrary.simpleMessage("틴트"),
    "tip": MessageLookupByLibrary.simpleMessage("안내"),
    "today": MessageLookupByLibrary.simpleMessage("오늘"),
    "toggle": MessageLookupByLibrary.simpleMessage("전환"),
    "tolerance": MessageLookupByLibrary.simpleMessage("허용 오차"),
    "toolEntries": MessageLookupByLibrary.simpleMessage("도구"),
    "tools": MessageLookupByLibrary.simpleMessage("더 보기"),
    "torch": MessageLookupByLibrary.simpleMessage("손전등"),
    "total": MessageLookupByLibrary.simpleMessage("합계"),
    "totalDownload": MessageLookupByLibrary.simpleMessage("다운로드량"),
    "totalTraffic": MessageLookupByLibrary.simpleMessage("전체 트래픽"),
    "totalUpload": MessageLookupByLibrary.simpleMessage("업로드량"),
    "totalUptime": MessageLookupByLibrary.simpleMessage("가동 시간"),
    "tproxyPort": MessageLookupByLibrary.simpleMessage("TProxy 포트"),
    "traffic": MessageLookupByLibrary.simpleMessage("트래픽"),
    "trafficOverview": MessageLookupByLibrary.simpleMessage("트래픽 개요"),
    "trafficPeak": m160,
    "trafficPeakDateLine": m161,
    "trafficPeakLine": m162,
    "trafficProcessing": MessageLookupByLibrary.simpleMessage(
      "Traffic processing",
    ),
    "trafficRanking": MessageLookupByLibrary.simpleMessage("트래픽 순위"),
    "trafficTotal": m163,
    "trafficTrend": MessageLookupByLibrary.simpleMessage("트래픽 추이"),
    "trafficUsage": MessageLookupByLibrary.simpleMessage("트래픽 사용량"),
    "transport": MessageLookupByLibrary.simpleMessage("전송"),
    "transportHeaders": m164,
    "tun": MessageLookupByLibrary.simpleMessage("TUN"),
    "tunAuthorizationFailed": MessageLookupByLibrary.simpleMessage(
      "TUN 권한을 얻지 못해 끄기로 되돌렸습니다.",
    ),
    "tunDesc": MessageLookupByLibrary.simpleMessage("TUN은 관리자 모드에서만 작동합니다."),
    "tunGso": MessageLookupByLibrary.simpleMessage("TUN GSO"),
    "tunGsoDesc": MessageLookupByLibrary.simpleMessage(
      "네트워크 속도 향상. 변경 후 VPN 재시작 필요.",
    ),
    "tunOverrideDesc": MessageLookupByLibrary.simpleMessage(
      "여기에 추가한 항목은 모든 프로필의 TUN 설정을 대체합니다. 추가하지 않은 항목은 프로필 자체 설정을 유지합니다. 사용자 지정 프로필이 직접 추가한 항목이 우선합니다.",
    ),
    "tunRouteDesc": MessageLookupByLibrary.simpleMessage(
      "라우트 주소가 비어 있으면 모든 트래픽을 처리합니다. 제외 주소의 서브넷은 가상 인터페이스를 거치지 않습니다.",
    ),
    "turnOff": MessageLookupByLibrary.simpleMessage("끄기"),
    "turnOn": MessageLookupByLibrary.simpleMessage("켜기"),
    "type": MessageLookupByLibrary.simpleMessage("유형"),
    "udpRelayMode": MessageLookupByLibrary.simpleMessage("UDP 릴레이 모드"),
    "udpTimeout": MessageLookupByLibrary.simpleMessage("UDP 시간 제한"),
    "udpTimeoutDesc": MessageLookupByLibrary.simpleMessage(
      "UDP 시간 제한은 초 단위이며 gvisor, system, mixed 스택에서만 작동합니다.",
    ),
    "ultra": MessageLookupByLibrary.simpleMessage("최고"),
    "unbind": MessageLookupByLibrary.simpleMessage("연결 해제"),
    "undo": MessageLookupByLibrary.simpleMessage("실행 취소"),
    "unifiedDelay": MessageLookupByLibrary.simpleMessage("통합 지연"),
    "unknown": MessageLookupByLibrary.simpleMessage("알 수 없음"),
    "unknownNetworkError": MessageLookupByLibrary.simpleMessage(
      "알 수 없는 네트워크 오류",
    ),
    "unmaximize": MessageLookupByLibrary.simpleMessage("이전 크기로 복원"),
    "unnamed": MessageLookupByLibrary.simpleMessage("이름 없음"),
    "unpinWindow": MessageLookupByLibrary.simpleMessage("창 고정 해제"),
    "update": MessageLookupByLibrary.simpleMessage("업데이트"),
    "upload": MessageLookupByLibrary.simpleMessage("업로드"),
    "uploadBackup": MessageLookupByLibrary.simpleMessage("백업 업로드"),
    "uploadBandwidth": MessageLookupByLibrary.simpleMessage("업로드 대역폭"),
    "url": MessageLookupByLibrary.simpleMessage("URL"),
    "urlTip": m165,
    "usageDetails": MessageLookupByLibrary.simpleMessage("사용 상세"),
    "usageStats": MessageLookupByLibrary.simpleMessage("사용 통계"),
    "useHosts": MessageLookupByLibrary.simpleMessage("hosts 사용"),
    "useSystemHosts": MessageLookupByLibrary.simpleMessage("시스템 hosts 사용"),
    "usedShort": MessageLookupByLibrary.simpleMessage("사용"),
    "usedTraffic": MessageLookupByLibrary.simpleMessage("사용한 트래픽"),
    "userAgent": MessageLookupByLibrary.simpleMessage("User-Agent"),
    "username": MessageLookupByLibrary.simpleMessage("사용자 이름"),
    "value": MessageLookupByLibrary.simpleMessage("값"),
    "version": MessageLookupByLibrary.simpleMessage("버전"),
    "versionUpdate": MessageLookupByLibrary.simpleMessage("버전 업데이트"),
    "versionUpdateChecking": MessageLookupByLibrary.simpleMessage("확인 중…"),
    "versionUpdateDownloading": MessageLookupByLibrary.simpleMessage("다운로드 중…"),
    "versionUpdateFailed": MessageLookupByLibrary.simpleMessage("확인 실패"),
    "versionUpdateFound": MessageLookupByLibrary.simpleMessage("새 버전 있음"),
    "versionUpdateLatest": MessageLookupByLibrary.simpleMessage("최신 버전"),
    "view": MessageLookupByLibrary.simpleMessage("보기"),
    "virtualIpv4": MessageLookupByLibrary.simpleMessage("가상 IPv4"),
    "vividStyle": MessageLookupByLibrary.simpleMessage("선명"),
    "vpnBehavior": MessageLookupByLibrary.simpleMessage("VPN 동작"),
    "vpnConfigChangeDetected": MessageLookupByLibrary.simpleMessage(
      "VPN 관련 구성 변경이 감지되었습니다",
    ),
    "vpnEnableDesc": MessageLookupByLibrary.simpleMessage(
      "VPN은 VpnService를 통해 모든 시스템 트래픽을 자동으로 라우팅합니다.",
    ),
    "webDAVConfiguration": MessageLookupByLibrary.simpleMessage("WebDAV 구성"),
    "webdavBoundDesc": MessageLookupByLibrary.simpleMessage(
      "연결하면 백업을 업로드하고 원격 파일에서 복원할 수 있습니다.",
    ),
    "webdavBoundDescShort": MessageLookupByLibrary.simpleMessage(
      "연결됨. 백업을 수동으로 업로드하고 다운로드할 수 있습니다.",
    ),
    "webdavConnectFailed": MessageLookupByLibrary.simpleMessage("연결 실패"),
    "webdavConnectFailedDesc": MessageLookupByLibrary.simpleMessage(
      "서버에 연결할 수 없습니다. 주소와 네트워크를 확인한 후 다시 시도하세요.",
    ),
    "webdavDesc": MessageLookupByLibrary.simpleMessage(
      "내 WebDAV 서버에 백업을 저장하고 수동으로 업로드/다운로드",
    ),
    "webdavNotBound": MessageLookupByLibrary.simpleMessage("바인딩되지 않음"),
    "webdavNotBoundDesc": MessageLookupByLibrary.simpleMessage(
      "자신의 WebDAV 서버를 연결하면 백업 업로드, 원격 파일 탐색 및 복원을 할 수 있습니다.",
    ),
    "webrtcBlockedSafe": MessageLookupByLibrary.simpleMessage(
      "Safest; some calls may fail",
    ),
    "webrtcFollowRules": MessageLookupByLibrary.simpleMessage(
      "Don\'t intervene; follow rules",
    ),
    "webrtcGuard": MessageLookupByLibrary.simpleMessage("WebRTC"),
    "webrtcGuardBlock": MessageLookupByLibrary.simpleMessage("차단"),
    "webrtcGuardDesc": MessageLookupByLibrary.simpleMessage(
      "웹 페이지와 통화는 STUN 서버에 이 기기의 공인 주소를 묻습니다. 차단이 가장 안전하지만 P2P 연결은 중계로 떨어지거나 실패합니다. 프록시 경유는 노드의 출구 주소를 넘기며 UDP를 지원하는 노드가 필요합니다. 그대로 두기는 설정의 규칙에 맡깁니다.",
    ),
    "webrtcGuardOff": MessageLookupByLibrary.simpleMessage("그대로 두기"),
    "webrtcGuardProxy": MessageLookupByLibrary.simpleMessage("프록시 경유"),
    "webrtcGuardShortDesc": MessageLookupByLibrary.simpleMessage(
      "Controls whether browsers can bypass proxy and expose real IP",
    ),
    "webrtcLeakAdvice": MessageLookupByLibrary.simpleMessage(
      "「차단」에서는 반사 주소가 보이지 않는 것이 정상입니다. 실제 유출을 확인하려면 「고급 설정 → 네트워크」에서 WebRTC를 잠시 「처리하지 않음」으로 바꾼 뒤 확인하고 다시 되돌리세요.",
    ),
    "webrtcLeakExternal": MessageLookupByLibrary.simpleMessage(
      "브라우저에서 WebRTC 확인",
    ),
    "webrtcLeakGuard": MessageLookupByLibrary.simpleMessage("보호 모드"),
    "webrtcLeakGuardOffBad": MessageLookupByLibrary.simpleMessage(
      "보호가 꺼져 있어 웹 페이지가 기기의 공인 주소를 읽을 수 있습니다",
    ),
    "webrtcLeakGuardProxyBad": MessageLookupByLibrary.simpleMessage(
      "탐색이 프록시를 거칩니다. 노드가 UDP를 지원해야 합니다",
    ),
    "webrtcLeakReflected": MessageLookupByLibrary.simpleMessage("반사 주소"),
    "webrtcLeakStun": MessageLookupByLibrary.simpleMessage("STUN 프로브"),
    "webrtcLeakStunBlocked": MessageLookupByLibrary.simpleMessage(
      "STUN 응답이 없어 차단이 작동 중입니다",
    ),
    "webrtcLeakStunOpen": MessageLookupByLibrary.simpleMessage(
      "STUN 서버가 응답했습니다",
    ),
    "webrtcLeakStunSilent": MessageLookupByLibrary.simpleMessage(
      "STUN 응답이 없어 판단할 수 없습니다",
    ),
    "webrtcLeakStunUnresolved": MessageLookupByLibrary.simpleMessage(
      "STUN 호스트를 해석할 수 없습니다. 네트워크를 사용할 수 없습니다",
    ),
    "webrtcProxyUdp": MessageLookupByLibrary.simpleMessage(
      "Needs UDP-capable node",
    ),
    "week": MessageLookupByLibrary.simpleMessage("주"),
    "weekOfYear": m166,
    "weeklyRange": m167,
    "whitelistMode": MessageLookupByLibrary.simpleMessage("화이트리스트 모드"),
    "writeToSystem": MessageLookupByLibrary.simpleMessage("시스템에 기록"),
    "writeToSystemDesc": MessageLookupByLibrary.simpleMessage(
      "시스템에 기록하면 시스템 시계도 설정합니다. Android에서는 무시됩니다.",
    ),
    "yearsAgo": m168,
    "yearsAgoShort": m169,
    "yes": MessageLookupByLibrary.simpleMessage("예"),
    "zhCN": MessageLookupByLibrary.simpleMessage("중국어 간체"),
  };
}
