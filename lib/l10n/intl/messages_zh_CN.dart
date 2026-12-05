// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a zh_CN locale. All the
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
  String get localeName => 'zh_CN';

  static String m0(count) => "已选 ${count}";

  static String m1(name) => "已将 ${name} 添加到本地代理";

  static String m2(name) => "本地代理中已有 ${name}";

  static String m3(count, skipped) => "将添加 ${count} 项，跳过 ${skipped} 项已存在";

  static String m4(detail) => "清除数据失败：${detail}";

  static String m5(count) => "${count} 条连接";

  static String m6(code) =>
      "Windows 拒绝运行 SkywardCore.exe（错误 ${code}）。智能应用控制、AppLocker 等应用控制策略会拦截未签名程序，请在该策略中放行 Skyward 或关闭策略后重试。";

  static String m7(name) =>
      "应用连续两次未能完成启动。为打断崩溃循环，已取消选中配置 ${name}，并跳过本次自动配置，你可以随时重新选中它。";

  static String m8(url) => "是否要通过 ${url} 创建配置？";

  static String m9(count, label) =>
      "${Intl.plural(count, other: '自定义配置不支持子规则，已丢弃 ${label} 条 SUB-RULE 规则')}";

  static String m10(message) => "内核无法解析该代理：${message}";

  static String m11(proxy, target) =>
      "${proxy} 经 ${target} 拨号，而 ${target} 又会回到 ${proxy}，形成环路";

  static String m12(name) => "名称 ${name} 已被其他代理或策略组使用";

  static String m13(path) => "策略组之间存在循环引用：${path}";

  static String m14(name) => "空组兜底只能是代理，${name} 不存在或是策略组";

  static String m15(name, message) => "${name}不是有效的正则：${message}";

  static String m16(name) => "拨号代理 ${name} 不存在";

  static String m17(names) => "以下代理集不存在：${names}";

  static String m18(names) => "以下代理或策略不存在：${names}";

  static String m19(name) => "${name} 是内置策略名，不能在此使用";

  static String m20(count) => "${count} 项存在问题，应用配置可能失败";

  static String m21(count) => "${count} 天前";

  static String m22(count) => "${count} 天前";

  static String m23(label) => "确定删除选中的${label}吗？";

  static String m24(label) => "确定删除当前${label}吗？";

  static String m25(label) => "${label}详情";

  static String m26(name) => "经 ${name} 拨号会绕回使用它的代理，连接已中止";

  static String m27(value, percent) => "直连 ${value} · ${percent}";

  static String m28(days, hours) => "${days} 天 ${hours} 小时";

  static String m29(hours, minutes) => "${hours} 小时 ${minutes} 分";

  static String m30(count) => "${count} 分钟";

  static String m31(label) => "${label}不能为空";

  static String m32(label) => "${label}当前已存在";

  static String m33(count) => "${count} 项失败";

  static String m34(label, message) => "${label}：${message}";

  static String m35(name) => "${name} 已是最新版本";

  static String m36(name) => "${name} 已更新";

  static String m37(count) => "${count} 个";

  static String m38(count) => "${count} 超时";

  static String m39(action) => "已被“${action}”使用，保存后将移到这里";

  static String m40(modifiers) => "至少包含 ${modifiers} 中的一个";

  static String m41(count) => "${count} 小时前";

  static String m42(count) => "${count} 小时前";

  static String m43(target) => "${target} 是一个无效的策略";

  static String m44(proxyName) => "${proxyName} 是一个无效的代理";

  static String m45(providerName) => "${providerName} 是一个无效的代理集";

  static String m46(ruleSet) => "${ruleSet} 不是有效的规则集";

  static String m47(subRule) => "${subRule} 是一个无效的SUB_RULE";

  static String m48(count) => "${count} 项";

  static String m49(line, message) => "第 ${line} 行：${message}";

  static String m50(appName) =>
      "1. 打开 系统设置 > 隐私与安全性\n2. 选择 定位服务\n3. 在右侧列表中找到并勾选 ${appName}\n\n完成设置后，返回应用即可正常使用。感谢您的配合。";

  static String m51(label, max) => "${label}最多${max}个字符";

  static String m52(size) => "已释放 ${size}";

  static String m53(count) => "${count} 分钟前";

  static String m54(count) => "${count} 分钟前";

  static String m55(count) => "${count} 个月前";

  static String m56(count) => "${count} 个月前";

  static String m57(code) => "服务器拒绝访问（HTTP ${code}），链接可能已过期或凭据有误";

  static String m58(code) => "服务器拒绝了请求（HTTP ${code}）";

  static String m59(code) => "该地址下没有内容（HTTP ${code}），请确认链接是否正确";

  static String m60(detail) => "网络请求失败：${detail}";

  static String m61(code) => "服务器出现问题（HTTP ${code}），请稍后再试";

  static String m62(label) => "暂无${label}";

  static String m63(label, min, max) => "${label}必须在 ${min} 到 ${max} 之间";

  static String m64(label) => "${label}必须为数字";

  static String m65(label) => "${label} 必须在 1024 到 49151 之间";

  static String m66(port) => "端口 ${port}";

  static String m67(days) => "剩余 ${days} 天";

  static String m68(date, days) => "${date} 到期，剩余 ${days} 天";

  static String m69(time) => "更新于 ${time}";

  static String m70(label, profiles) =>
      "${label} 仍被 ${profiles} 使用，删除后这些配置会异常。确定删除吗？";

  static String m71(count, label) =>
      "${Intl.plural(count, other: '${label} 个代理')}";

  static String m72(name, count) => "${name} 等 ${count} 个代理";

  static String m73(removed) =>
      "以下代理将被删除：${removed}。改了名字的行按新代理处理，自定义配置中对被删除代理的引用会标为缺失。确定应用吗？";

  static String m74(removed, added) =>
      "以下代理将被删除：${removed}。以下代理将新增：${added}。改了名字的行按新代理处理，自定义配置中对被删除代理的引用会标为缺失。确定应用吗？";

  static String m75(label) =>
      "${label} 仍被当前配置的规则、策略组、拨号代理、DNS 或 NTP 引用，删除后这些引用会失效。确定删除吗？";

  static String m76(count, label) =>
      "${Intl.plural(count, other: '${label} 个策略组')}";

  static String m77(value, percent) => "代理 ${value} · ${percent}";

  static String m78(percent, upload, download) =>
      "占 ${percent} · ↑ ${upload} ↓ ${download}";

  static String m79(pick, now) => "会选择 ${pick} 而不是 ${now}";

  static String m80(group) => "在 ${group} 中将选择的服务器";

  static String m81(pick) => "会保持 ${pick}";

  static String m82(number) => "条件 ${number}";

  static String m83(profile) => "“${profile}”想要检测这些网站";

  static String m84(count) => "${Intl.plural(count, other: '${count} 个服务器')}";

  static String m85(profile) => "删除“${profile}”？";

  static String m86(requests, used, cap) =>
      "今日检测：${requests} · 已用 ${used}／${cap}";

  static String m87(condition) => "${condition} 除外";

  static String m88(country) => "出口 ${country}";

  static String m89(member) => "经由 ${member}";

  static String m90(scenario) => "来自场景「${scenario}」";

  static String m91(title) => "“${title}”不可修改。你的编辑会保存到副本中，副本将成为正在运行的场景。";

  static String m92(mode) => "路由仅在规则模式下生效；当前连接处于${mode}模式。";

  static String m93(profile) => "已添加“${profile}”";

  static String m94(node) => "${node} 已失效";

  static String m95(from, to) => "模式 ${from} → ${to}";

  static String m96(count) =>
      "${Intl.plural(count, other: '当前有 ${count} 个服务器符合')}";

  static String m97(ms) => "低于 ${ms} ms";

  static String m98(text) => "名称含 ${text}";

  static String m99(what) => "非 ${what}";

  static String m100(provider) => "来自 ${provider}";

  static String m101(number) => "第 ${number} 步";

  static String m102(tag) => "标签 ${tag}";

  static String m103(line, text) => "第 ${line} 行：${text}";

  static String m104(check) => "检测 ${check} 从未被使用，因此不会运行";

  static String m105(hosts) => "会访问第三方网站：${hosts}";

  static String m106(group) => "此配置中没有分组 ${group}";

  static String m107(group) => "${group} 中没有服务器通过筛选";

  static String m108(tag) => "标签 ${tag} 从未被使用";

  static String m109(tier, group) => "当前 ${group} 中没有服务器属于“${tier}”";

  static String m110(tier, after) => "“${tier}”与“${after}”的条件相同，因此不会有任何服务器归入其中";

  static String m111(name, count) => "${name} 等 ${count} 项";

  static String m112(keys) => "已合并；以下项目你也修改过，因此保留了你的修改：${keys}";

  static String m113(mode) => "模式：${mode}";

  static String m114(node) => "保持使用 ${node}；仅在其失效时离开，恢复后切回。";

  static String m115(kind) => "网络：${kind}";

  static String m116(condition) => "仅 ${condition}";

  static String m117(tier) => "检测后可能进入“${tier}”";

  static String m118(node) => "已固定：${node}";

  static String m119(error) => "行为错误：${error}";

  static String m120(profile) => "未找到行为 ${profile}，已使用默认行为";

  static String m121(error) => "无法保存路由状态：${error}";

  static String m122(tier) => "已切换到“${tier}”中的服务器";

  static String m123(from) => "已更换服务器，${from} 在 15 分钟内被跳过";

  static String m124(from) => "${from} 已失效，已切换到最佳备用服务器";

  static String m125(from, gain) => "已从 ${from} 切换：快 ${gain} ms";

  static String m126(node) => "场景正固定使用 ${node}";

  static String m127(node) => "${node} 不在此分组中";

  static String m128(limit) => "已达到切换上限（每小时 ${limit} 次）";

  static String m129(mode) => "未使用：${mode} 模式";

  static String m130(from) => "${from} 已不在候选范围内";

  static String m131(kind) => "网络为“${kind}”时暂停：不检测也不切换";

  static String m132(route, error) => "无法应用路由“${route}”：${error}";

  static String m133(route) => "已跳过路由“${route}”：已有同名分组。";

  static String m134(route, to) => "路由“${route}”将流量发往“${to}”，但配置中没有它。";

  static String m135(node) => "场景将切换到 ${node}";

  static String m136(node) => "已切换到固定的服务器 ${node}";

  static String m137(node) => "没有可用服务器，已回退到 ${node}";

  static String m138(scenario) => "此分组由场景“${scenario}”中的路由创建，请在那里编辑或删除。";

  static String m139(scenario) => "当前由场景“${scenario}”控制此分组。";

  static String m140(count, total) => "${total} 个中匹配 ${count} 个";

  static String m141(node) => "检测确认后将切换到 ${node}";

  static String m142(node, gain) => "如果 ${node} 持续快 ${gain} ms 将切换";

  static String m143(node, minutes) => "${minutes} 分钟后可能切换到 ${node}";

  static String m144(name) => "检测 ${name}";

  static String m145(name) => "网络诊断 ${name}";

  static String m146(count) =>
      "${Intl.plural(count, other: '将在此分组的 ${count} 个服务器中选择。')}";

  static String m147(count) => "已修改 ${count} 项设置，需重启 VPN 后生效";

  static String m148(count) => "共 ${count} 条规则有命中";

  static String m149(count, upload, download) =>
      "${count} 次 · ↑ ${upload} ↓ ${download}";

  static String m150(percent, count) => "占命中流量 ${percent} · ${count} 次";

  static String m151(count, label) =>
      "${Intl.plural(count, other: '${label} 条规则')}";

  static String m152(appName) => "${appName}（安全模式）";

  static String m153(count) => "${count} 秒";

  static String m154(count) => "${count} 项生效";

  static String m155(count) => "${count} 项异常";

  static String m156(time) => "检测于 ${time}";

  static String m157(count) => "${count} 项设置";

  static String m158(link) => "无法从 ${link} 中读取代理";

  static String m159(label) => "${label}只能是一项";

  static String m160(value) => "峰值 ${value}";

  static String m161(date, value) => "峰值 ${date} · ${value}";

  static String m162(hour, value) => "峰值 ${hour}:00 · ${value}";

  static String m163(value) => "累计 ${value}";

  static String m164(transport) => "${transport} 请求头";

  static String m165(label) => "${label}必须为URL";

  static String m166(week, year) => "${year}年 第${week}周";

  static String m167(month, day) => "${month}/${day} 当周";

  static String m168(count) => "${count} 年前";

  static String m169(count) => "${count} 年前";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("关于"),
    "accessControl": MessageLookupByLibrary.simpleMessage("访问控制"),
    "accessControlAllowDesc": MessageLookupByLibrary.simpleMessage(
      "只允许选中应用进入VPN",
    ),
    "accessControlDesc": MessageLookupByLibrary.simpleMessage(
      "访问控制决定哪些应用使用代理。",
    ),
    "accessControlDisabledDesc": MessageLookupByLibrary.simpleMessage(
      "应用访问控制已关闭",
    ),
    "accessControlNotAllowDesc": MessageLookupByLibrary.simpleMessage(
      "选中应用将会被排除在VPN之外",
    ),
    "accessControlSelectedCount": m0,
    "account": MessageLookupByLibrary.simpleMessage("账号"),
    "acknowledgments": MessageLookupByLibrary.simpleMessage("鸣谢"),
    "acknowledgmentsDesc": MessageLookupByLibrary.simpleMessage(
      "Skyward 最初派生自 chen08209 的 FlClash，并基于 MetaCubeX 的 mihomo (Clash.Meta) 内核构建。两者均以 GPL-3.0 协议开源。",
    ),
    "action": MessageLookupByLibrary.simpleMessage("操作"),
    "actionDelayTest": MessageLookupByLibrary.simpleMessage("测试全部延迟"),
    "actionDirectMode": MessageLookupByLibrary.simpleMessage("直连模式"),
    "actionGlobalMode": MessageLookupByLibrary.simpleMessage("全局模式"),
    "actionMode": MessageLookupByLibrary.simpleMessage("切换模式"),
    "actionProxy": MessageLookupByLibrary.simpleMessage("系统代理"),
    "actionRuleMode": MessageLookupByLibrary.simpleMessage("规则模式"),
    "actionStart": MessageLookupByLibrary.simpleMessage("启动/停止"),
    "actionTun": MessageLookupByLibrary.simpleMessage("虚拟网卡"),
    "actionUpdateProfiles": MessageLookupByLibrary.simpleMessage("更新全部配置"),
    "actionView": MessageLookupByLibrary.simpleMessage("显示/隐藏"),
    "adBlockDescription": MessageLookupByLibrary.simpleMessage(
      "拦截常见广告与追踪域名，规则排在订阅规则之前。",
    ),
    "add": MessageLookupByLibrary.simpleMessage("添加"),
    "addCustomProxy": MessageLookupByLibrary.simpleMessage("添加代理"),
    "addFilters": MessageLookupByLibrary.simpleMessage("添加筛选"),
    "addNodes": MessageLookupByLibrary.simpleMessage("添加节点"),
    "addOverrideEntry": MessageLookupByLibrary.simpleMessage("添加覆写项"),
    "addProfile": MessageLookupByLibrary.simpleMessage("添加配置"),
    "addProxyGroup": MessageLookupByLibrary.simpleMessage("添加策略组"),
    "addRule": MessageLookupByLibrary.simpleMessage("添加规则"),
    "addSettingEntry": MessageLookupByLibrary.simpleMessage("添加设置项"),
    "addSsid": MessageLookupByLibrary.simpleMessage("添加SSID"),
    "addToLocalProxies": MessageLookupByLibrary.simpleMessage("添加到本地代理"),
    "addedRules": MessageLookupByLibrary.simpleMessage("附加规则"),
    "addedToLocalProxies": m1,
    "additionalParameters": MessageLookupByLibrary.simpleMessage("附加参数"),
    "additionalPrefix": MessageLookupByLibrary.simpleMessage("名称前缀"),
    "additionalSuffix": MessageLookupByLibrary.simpleMessage("名称后缀"),
    "address": MessageLookupByLibrary.simpleMessage("地址"),
    "addressHelp": MessageLookupByLibrary.simpleMessage("WebDAV服务器地址"),
    "addressTip": MessageLookupByLibrary.simpleMessage("请输入有效的WebDAV地址"),
    "advanced": MessageLookupByLibrary.simpleMessage("高级"),
    "advancedConfig": MessageLookupByLibrary.simpleMessage("进阶配置"),
    "advancedConfigDesc": MessageLookupByLibrary.simpleMessage(
      "进阶配置包含 DNS、附加规则与脚本。",
    ),
    "advancedHint": MessageLookupByLibrary.simpleMessage("仅建议高级用户修改"),
    "ageEncryptedProfile": MessageLookupByLibrary.simpleMessage("配置已加密"),
    "ageSecretKey": MessageLookupByLibrary.simpleMessage("age 私钥"),
    "ageSecretKeyRequiredTip": MessageLookupByLibrary.simpleMessage(
      "该配置已用 age 加密，需要 age 私钥才能解密",
    ),
    "agree": MessageLookupByLibrary.simpleMessage("同意"),
    "allRecords": MessageLookupByLibrary.simpleMessage("全部记录"),
    "allReferencedProxies": MessageLookupByLibrary.simpleMessage("全部被引用的代理"),
    "allReferencedProxyProviders": MessageLookupByLibrary.simpleMessage(
      "全部被引用的代理集",
    ),
    "allowBypass": MessageLookupByLibrary.simpleMessage("允许应用绕过VPN"),
    "allowBypassDesc": MessageLookupByLibrary.simpleMessage(
      "允许应用建立自己的 VPN 并绕开这一条。",
    ),
    "allowLan": MessageLookupByLibrary.simpleMessage("允许局域网接入"),
    "allowedIps": MessageLookupByLibrary.simpleMessage("允许的 IP"),
    "alreadyInLocalProxies": m2,
    "answers": MessageLookupByLibrary.simpleMessage("应答"),
    "app": MessageLookupByLibrary.simpleMessage("应用"),
    "appAccessControl": MessageLookupByLibrary.simpleMessage("应用访问控制"),
    "appIconDesign": MessageLookupByLibrary.simpleMessage("应用图标设计"),
    "appProxiesEmpty": MessageLookupByLibrary.simpleMessage("暂无本地代理"),
    "appearance": MessageLookupByLibrary.simpleMessage("外观"),
    "appendSystemDns": MessageLookupByLibrary.simpleMessage("追加系统DNS"),
    "applyRestartVpn": MessageLookupByLibrary.simpleMessage("应用并重启 VPN"),
    "authentication": MessageLookupByLibrary.simpleMessage("认证"),
    "authenticationDesc": MessageLookupByLibrary.simpleMessage(
      "认证开启后，使用本地代理端口需要账号密码。",
    ),
    "authenticationSystemProxyDesc": MessageLookupByLibrary.simpleMessage(
      "认证启用时，系统代理不生效。",
    ),
    "authorize": MessageLookupByLibrary.simpleMessage("授权"),
    "authorized": MessageLookupByLibrary.simpleMessage("已授权"),
    "auto": MessageLookupByLibrary.simpleMessage("自动"),
    "autoCheckUpdate": MessageLookupByLibrary.simpleMessage("自动检查更新"),
    "autoCloseConnections": MessageLookupByLibrary.simpleMessage("自动关闭连接"),
    "autoCloseConnectionsDesc": MessageLookupByLibrary.simpleMessage(
      "自动关闭连接会在切换代理后断开已有连接。",
    ),
    "autoInclude": MessageLookupByLibrary.simpleMessage("自动包含"),
    "autoLaunch": MessageLookupByLibrary.simpleMessage("自启动"),
    "autoRun": MessageLookupByLibrary.simpleMessage("自动运行"),
    "autoRunDesc": MessageLookupByLibrary.simpleMessage("自动运行会在打开应用时启动代理。"),
    "autoSetSystemDns": MessageLookupByLibrary.simpleMessage("自动设置系统DNS"),
    "autoUpdate": MessageLookupByLibrary.simpleMessage("自动更新"),
    "autoUpdateInterval": MessageLookupByLibrary.simpleMessage("自动更新间隔"),
    "back": MessageLookupByLibrary.simpleMessage("返回"),
    "backgroundBlur": MessageLookupByLibrary.simpleMessage("背景模糊"),
    "backup": MessageLookupByLibrary.simpleMessage("备份"),
    "backupAndRestore": MessageLookupByLibrary.simpleMessage("备份与恢复"),
    "backupCount": MessageLookupByLibrary.simpleMessage("备份数量"),
    "backupFromNewerVersion": MessageLookupByLibrary.simpleMessage(
      "该备份来自更高版本的应用，请先更新应用再恢复",
    ),
    "backupFullDesc": MessageLookupByLibrary.simpleMessage("导出配置、节点、订阅、规则及数据库"),
    "backupIntegrityNote": MessageLookupByLibrary.simpleMessage(
      "备份前自动检查数据完整性，生成备份文件。",
    ),
    "backupIntent": MessageLookupByLibrary.simpleMessage("将以下数据打包保存。"),
    "backupName": MessageLookupByLibrary.simpleMessage("备份名称"),
    "backupRecords": MessageLookupByLibrary.simpleMessage("备份记录"),
    "backupScopeAll": MessageLookupByLibrary.simpleMessage("全部数据"),
    "backupScopeAllDesc": MessageLookupByLibrary.simpleMessage(
      "配置、节点、订阅、规则及数据库",
    ),
    "backupScopeConfig": MessageLookupByLibrary.simpleMessage("应用配置"),
    "backupScopeConfigDesc": MessageLookupByLibrary.simpleMessage(
      "应用偏好设置及配置参数",
    ),
    "backupScopeCurrent": MessageLookupByLibrary.simpleMessage("备份范围"),
    "backupScopeDatabase": MessageLookupByLibrary.simpleMessage("核心数据库"),
    "backupScopeDatabaseDesc": MessageLookupByLibrary.simpleMessage("应用持久化数据库"),
    "backupScopeOther": MessageLookupByLibrary.simpleMessage("其他持久化数据"),
    "backupScopeOtherDesc": MessageLookupByLibrary.simpleMessage("恢复运行所需的其他数据"),
    "backupScopeProfiles": MessageLookupByLibrary.simpleMessage("代理节点"),
    "backupScopeProfilesDesc": MessageLookupByLibrary.simpleMessage(
      "节点配置及相关信息",
    ),
    "backupScopeRules": MessageLookupByLibrary.simpleMessage("代理规则"),
    "backupScopeRulesDesc": MessageLookupByLibrary.simpleMessage("规则集及自定义规则"),
    "backupScopeSubscriptions": MessageLookupByLibrary.simpleMessage("订阅数据"),
    "backupScopeSubscriptionsDesc": MessageLookupByLibrary.simpleMessage(
      "订阅配置及已保存的数据",
    ),
    "backupSize": MessageLookupByLibrary.simpleMessage("备份大小"),
    "backupSuccess": MessageLookupByLibrary.simpleMessage("备份成功"),
    "backupTime": MessageLookupByLibrary.simpleMessage("备份时间"),
    "backupType": MessageLookupByLibrary.simpleMessage("备份类型"),
    "basicInfo": MessageLookupByLibrary.simpleMessage("基础信息"),
    "basicStrategy": MessageLookupByLibrary.simpleMessage("基础策略"),
    "batchAdd": MessageLookupByLibrary.simpleMessage("批量添加"),
    "batchImport": MessageLookupByLibrary.simpleMessage("批量导入"),
    "batchLinkInputTip": MessageLookupByLibrary.simpleMessage("每行一个链接"),
    "batchListInputTip": MessageLookupByLibrary.simpleMessage("每行一项，也可用逗号分隔"),
    "batchMapInputTip": MessageLookupByLibrary.simpleMessage("每行一条，键和值之间用空格分隔"),
    "batchPreviewTip": m3,
    "batchUrlInputTip": MessageLookupByLibrary.simpleMessage("每行一个URL"),
    "batteryOptimizationDesc": MessageLookupByLibrary.simpleMessage(
      "忽略电池优化可保证应用在后台运行。",
    ),
    "bind": MessageLookupByLibrary.simpleMessage("绑定"),
    "bindWebDAV": MessageLookupByLibrary.simpleMessage("绑定 WebDAV"),
    "blacklistMode": MessageLookupByLibrary.simpleMessage("黑名单模式"),
    "blockConnection": MessageLookupByLibrary.simpleMessage("阻止连接"),
    "brightness": MessageLookupByLibrary.simpleMessage("亮度"),
    "browseRemote": MessageLookupByLibrary.simpleMessage("浏览远程备份"),
    "bypassDomain": MessageLookupByLibrary.simpleMessage("排除域名"),
    "bypassDomainDesc": MessageLookupByLibrary.simpleMessage(
      "排除域名仅在系统代理启用时生效。",
    ),
    "bypassDomainRequiresSystemProxy": MessageLookupByLibrary.simpleMessage(
      "需先开启系统代理",
    ),
    "bypassPrivateRoute": MessageLookupByLibrary.simpleMessage("绕过私有路由地址"),
    "bypassPrivateRouteDesc": MessageLookupByLibrary.simpleMessage(
      "开启绕过私有路由地址后，局域网、回环和组播地址不经过虚拟网卡。",
    ),
    "cache": MessageLookupByLibrary.simpleMessage("缓存"),
    "cacheAlgorithm": MessageLookupByLibrary.simpleMessage("缓存算法"),
    "cacheCorrupt": MessageLookupByLibrary.simpleMessage("缓存已损坏，是否清空？"),
    "cacheMaxSize": MessageLookupByLibrary.simpleMessage("缓存大小"),
    "cameraPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "请在系统设置中允许访问相机以扫描二维码，或从相册选择二维码图片。",
    ),
    "cameraPermissionRequired": MessageLookupByLibrary.simpleMessage("需要相机权限"),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage("相机不可用"),
    "cancel": MessageLookupByLibrary.simpleMessage("取消"),
    "cancelSelectAll": MessageLookupByLibrary.simpleMessage("取消全选"),
    "cannotSave": MessageLookupByLibrary.simpleMessage("无法保存"),
    "capsule": MessageLookupByLibrary.simpleMessage("胶囊"),
    "changeProxyFailedTip": MessageLookupByLibrary.simpleMessage(
      "切换代理失败，已恢复上一次的选择",
    ),
    "changelogBreaking": MessageLookupByLibrary.simpleMessage("重大变更"),
    "changelogFeatures": MessageLookupByLibrary.simpleMessage("新功能"),
    "changelogFixes": MessageLookupByLibrary.simpleMessage("问题修复"),
    "changelogPerformance": MessageLookupByLibrary.simpleMessage("性能优化"),
    "changelogReverts": MessageLookupByLibrary.simpleMessage("已回滚"),
    "checkCertificate": MessageLookupByLibrary.simpleMessage("校验 TLS 证书"),
    "checkCertificateDesc": MessageLookupByLibrary.simpleMessage(
      "关闭证书校验后，订阅和备份可能遭中间人攻击。",
    ),
    "checkUpdate": MessageLookupByLibrary.simpleMessage("检查更新"),
    "checkUpdateError": MessageLookupByLibrary.simpleMessage("当前应用已经是最新版了"),
    "cipher": MessageLookupByLibrary.simpleMessage("加密方式"),
    "clearCache": MessageLookupByLibrary.simpleMessage("清除缓存"),
    "clearData": MessageLookupByLibrary.simpleMessage("清除数据"),
    "clearDataAndExitTip": MessageLookupByLibrary.simpleMessage(
      "将删除所有配置、设置和本地数据，随后关闭应用。重新打开即可从头开始。",
    ),
    "clearDataFailed": m4,
    "clearDnsCache": MessageLookupByLibrary.simpleMessage("清除DNS缓存"),
    "clearDnsCacheFailed": MessageLookupByLibrary.simpleMessage("清除DNS缓存失败"),
    "clearSearch": MessageLookupByLibrary.simpleMessage("清除搜索"),
    "clientFingerprint": MessageLookupByLibrary.simpleMessage("客户端指纹"),
    "clipboardExport": MessageLookupByLibrary.simpleMessage("导出剪贴板"),
    "clipboardImport": MessageLookupByLibrary.simpleMessage("剪贴板导入"),
    "clipboardWriteFailed": MessageLookupByLibrary.simpleMessage(
      "无法复制到剪贴板，所选内容可能过大",
    ),
    "close": MessageLookupByLibrary.simpleMessage("关闭"),
    "closeConnections": MessageLookupByLibrary.simpleMessage("关闭连接"),
    "color": MessageLookupByLibrary.simpleMessage("颜色"),
    "colorStyle": MessageLookupByLibrary.simpleMessage("配色风格"),
    "colorsSection": MessageLookupByLibrary.simpleMessage("配色"),
    "columns": MessageLookupByLibrary.simpleMessage("列数"),
    "compact": MessageLookupByLibrary.simpleMessage("紧凑"),
    "compatible": MessageLookupByLibrary.simpleMessage("兼容模式"),
    "configuration": MessageLookupByLibrary.simpleMessage("配置"),
    "confirm": MessageLookupByLibrary.simpleMessage("确定"),
    "confirmClearAllData": MessageLookupByLibrary.simpleMessage("确定要清除所有数据？"),
    "confirmDeleteProxyGroup": MessageLookupByLibrary.simpleMessage(
      "确定要删除当前策略组吗？",
    ),
    "confirmExitWindow": MessageLookupByLibrary.simpleMessage("确定要退出当前窗口吗？"),
    "confirmForceCrashCore": MessageLookupByLibrary.simpleMessage("确定要强制崩溃核心？"),
    "congestionControl": MessageLookupByLibrary.simpleMessage("拥塞控制"),
    "congestionController": MessageLookupByLibrary.simpleMessage("TCP 拥塞控制"),
    "congestionControllerDesc": MessageLookupByLibrary.simpleMessage(
      "TCP 拥塞控制仅在 mips 栈生效。",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("已连接"),
    "connecting": MessageLookupByLibrary.simpleMessage("连接中…"),
    "connection": MessageLookupByLibrary.simpleMessage("连接"),
    "connectionCount": m5,
    "connectionStats": MessageLookupByLibrary.simpleMessage("连接统计"),
    "connectionStatsDesc": MessageLookupByLibrary.simpleMessage(
      "实时连接、最近请求、DNS查询",
    ),
    "connections": MessageLookupByLibrary.simpleMessage("连接"),
    "connectivity": MessageLookupByLibrary.simpleMessage("连通性："),
    "content": MessageLookupByLibrary.simpleMessage("内容"),
    "contentNotEmpty": MessageLookupByLibrary.simpleMessage("内容不能为空"),
    "controlGlobalAddedRules": MessageLookupByLibrary.simpleMessage("控制全局附加规则"),
    "copy": MessageLookupByLibrary.simpleMessage("复制"),
    "copyEnvVar": MessageLookupByLibrary.simpleMessage("复制环境变量"),
    "copyLink": MessageLookupByLibrary.simpleMessage("复制链接"),
    "copySuccess": MessageLookupByLibrary.simpleMessage("复制成功"),
    "core": MessageLookupByLibrary.simpleMessage("内核"),
    "coreBlockedByPolicyTip": m6,
    "coreBlockedBySmartAppControlTip": MessageLookupByLibrary.simpleMessage(
      "Windows 智能应用控制拦截了未签名的 SkywardCore.exe。请打开 Windows 安全中心 → 应用和浏览器控制 → 智能应用控制设置，选择「关闭」后重新启动 Skyward。智能应用控制关闭后无法再开启，除非重装 Windows。",
    ),
    "coreStatus": MessageLookupByLibrary.simpleMessage("核心状态"),
    "coreVersion": MessageLookupByLibrary.simpleMessage("核心版本"),
    "country": MessageLookupByLibrary.simpleMessage("区域"),
    "crashDetected": MessageLookupByLibrary.simpleMessage("检测到崩溃"),
    "crashDetectedTip": m7,
    "crashTest": MessageLookupByLibrary.simpleMessage("崩溃测试"),
    "create": MessageLookupByLibrary.simpleMessage("创建"),
    "createBackupDesc": MessageLookupByLibrary.simpleMessage(
      "导出配置、节点、订阅、规则及数据库",
    ),
    "createFullBackup": MessageLookupByLibrary.simpleMessage("创建完整备份"),
    "createProfileFromUrlTip": m8,
    "creationTime": MessageLookupByLibrary.simpleMessage("创建时间"),
    "currentOutboundDesc": MessageLookupByLibrary.simpleMessage("含启动键，不可移除"),
    "currentVersion": MessageLookupByLibrary.simpleMessage("当前版本"),
    "custom": MessageLookupByLibrary.simpleMessage("自定义"),
    "customColor": MessageLookupByLibrary.simpleMessage("自定义颜色"),
    "customImportDroppedSubRules": m9,
    "customIssueCoreRejected": m10,
    "customIssueDialerLoop": m11,
    "customIssueDuplicateName": m12,
    "customIssueEmptyName": MessageLookupByLibrary.simpleMessage("名称为空"),
    "customIssueGroupLoop": m13,
    "customIssueInvalidEmptyFallback": m14,
    "customIssueInvalidFilter": m15,
    "customIssueMissingDialer": m16,
    "customIssueMissingProviders": m17,
    "customIssueMissingProxies": m18,
    "customIssueNoProxySource": MessageLookupByLibrary.simpleMessage(
      "未选择任何代理或代理集，内核会拒绝该策略组",
    ),
    "customIssueReservedName": m19,
    "customIssuesSummary": m20,
    "customProfile": MessageLookupByLibrary.simpleMessage("自定义"),
    "customProfileDesc": MessageLookupByLibrary.simpleMessage(
      "基于应用代理和其他配置组建策略组与规则",
    ),
    "customProfileResources": MessageLookupByLibrary.simpleMessage("自定义配置资源"),
    "customProfileResourcesDesc": MessageLookupByLibrary.simpleMessage(
      "自定义配置资源是你自行添加的代理、规则集、筛选与图标集，供自定义配置引用。",
    ),
    "cut": MessageLookupByLibrary.simpleMessage("剪切"),
    "dark": MessageLookupByLibrary.simpleMessage("深色"),
    "dashboard": MessageLookupByLibrary.simpleMessage("仪表盘"),
    "dashboardAddableSection": MessageLookupByLibrary.simpleMessage("可添加"),
    "dashboardSplitStack": MessageLookupByLibrary.simpleMessage("拆开这一堆"),
    "data": MessageLookupByLibrary.simpleMessage("数据"),
    "dataBackupCenter": MessageLookupByLibrary.simpleMessage("数据备份中心"),
    "dataVersion": MessageLookupByLibrary.simpleMessage("数据版本"),
    "database": MessageLookupByLibrary.simpleMessage("数据库"),
    "databaseWriteFailedTip": MessageLookupByLibrary.simpleMessage(
      "保存更改失败，已回滚",
    ),
    "day": MessageLookupByLibrary.simpleMessage("日"),
    "daysAgo": m21,
    "daysAgoShort": m22,
    "defaultSelected": MessageLookupByLibrary.simpleMessage("默认选中"),
    "defaultText": MessageLookupByLibrary.simpleMessage("默认"),
    "definitionNotMap": MessageLookupByLibrary.simpleMessage(
      "配置必须是包含 name 和 type 的 YAML 映射",
    ),
    "delay": MessageLookupByLibrary.simpleMessage("延迟"),
    "delayFailed": MessageLookupByLibrary.simpleMessage("失败"),
    "delayTest": MessageLookupByLibrary.simpleMessage("延迟测试"),
    "delayTestTimeout": MessageLookupByLibrary.simpleMessage("延迟测试超时"),
    "delete": MessageLookupByLibrary.simpleMessage("删除"),
    "deleteBackup": MessageLookupByLibrary.simpleMessage("删除备份记录"),
    "deleteBackupConfirm": MessageLookupByLibrary.simpleMessage(
      "删除这条备份记录？本地备份文件不会被删除。",
    ),
    "deleteMultipTip": m23,
    "deleteTip": m24,
    "desc": MessageLookupByLibrary.simpleMessage(
      "基于ClashMeta的多平台代理客户端，简单易用，开源无广告。",
    ),
    "descRust": MessageLookupByLibrary.simpleMessage(
      "基于自研 Rust 内核的多平台代理客户端，简单易用，开源无广告。",
    ),
    "destination": MessageLookupByLibrary.simpleMessage("目标地址"),
    "destinationGeoIP": MessageLookupByLibrary.simpleMessage("目标地理定位"),
    "destinationIPASN": MessageLookupByLibrary.simpleMessage("目标IP ASN"),
    "details": m25,
    "detectionTip": MessageLookupByLibrary.simpleMessage("依赖第三方api，仅供参考"),
    "developerMode": MessageLookupByLibrary.simpleMessage("开发者模式"),
    "developerModeEnableTip": MessageLookupByLibrary.simpleMessage("开发者模式已启用。"),
    "diagnostics": MessageLookupByLibrary.simpleMessage("诊断"),
    "dialerProxy": MessageLookupByLibrary.simpleMessage("拨号代理"),
    "dialerProxyDesc": MessageLookupByLibrary.simpleMessage(
      "拨号代理为连接 NTP 服务器使用的出站。",
    ),
    "dialerProxyLoopStopped": m26,
    "direct": MessageLookupByLibrary.simpleMessage("直连"),
    "directShare": m27,
    "disableIcmpForwarding": MessageLookupByLibrary.simpleMessage("禁用ICMP转发"),
    "disableIcmpForwardingDesc": MessageLookupByLibrary.simpleMessage(
      "禁用 ICMP 转发后由虚拟网卡直接应答 ping，ping 将不再显示真实延迟。",
    ),
    "disableKeepAlive": MessageLookupByLibrary.simpleMessage("禁用 TCP 保持活动"),
    "disableUDP": MessageLookupByLibrary.simpleMessage("禁用UDP"),
    "disabled": MessageLookupByLibrary.simpleMessage("已关闭"),
    "discardChanges": MessageLookupByLibrary.simpleMessage("是否放弃更改？"),
    "disclaimer": MessageLookupByLibrary.simpleMessage("免责声明"),
    "disclaimerAcceptContent": MessageLookupByLibrary.simpleMessage(
      "一旦你安装、复制或使用本软件，即视为你已阅读并同意本声明的全部内容。如你不同意本声明的任何条款，请立即停止使用并卸载本软件。",
    ),
    "disclaimerAcceptTitle": MessageLookupByLibrary.simpleMessage("接受声明"),
    "disclaimerAcknowledgeLabel": MessageLookupByLibrary.simpleMessage(
      "我已阅读并理解此声明",
    ),
    "disclaimerAcknowledgeTip": MessageLookupByLibrary.simpleMessage(
      "为确认你已知悉，请阅读以下声明并勾选下方选项：",
    ),
    "disclaimerAcknowledgeTitle": MessageLookupByLibrary.simpleMessage("确认声明"),
    "disclaimerChangesContent": MessageLookupByLibrary.simpleMessage(
      "开发者有权随版本更新修改本声明，修改后的内容随新版本发布即生效。你在更新后继续使用本软件，即视为接受修改后的声明。",
    ),
    "disclaimerChangesTitle": MessageLookupByLibrary.simpleMessage("声明变更"),
    "disclaimerDesc": MessageLookupByLibrary.simpleMessage(
      "在使用 Skyward（以下简称“本软件”）前，请仔细阅读并充分理解本声明的全部内容。点击“同意”即表示你已阅读、理解并接受以下全部条款；如不同意，请点击“退出”并停止使用本软件。",
    ),
    "disclaimerLiabilityContent": MessageLookupByLibrary.simpleMessage(
      "在适用法律允许的最大范围内，开发者及所有贡献者均不对因使用或无法使用本软件而产生的任何直接、间接、偶然、特殊、惩罚性或后果性损害承担责任，包括但不限于数据丢失、设备损坏、网络异常、业务中断、利润损失或因此引起的任何法律纠纷，即使已被告知发生此类损害的可能性。",
    ),
    "disclaimerLiabilityTitle": MessageLookupByLibrary.simpleMessage("责任限制"),
    "disclaimerLicenseContent": MessageLookupByLibrary.simpleMessage(
      "本软件以 GPL-3.0 协议开源。你可以在遵守该协议的前提下自由使用、修改和分发本软件，但须同样以 GPL-3.0 协议开源并保留原作者的版权声明。\n\n本软件包含的第三方组件（包括 Clash.Meta 内核）分别遵循其各自的开源协议。基于本软件修改或分发的版本所产生的任何问题，与原作者无关。",
    ),
    "disclaimerLicenseTitle": MessageLookupByLibrary.simpleMessage("开源协议"),
    "disclaimerNoServiceStatement": MessageLookupByLibrary.simpleMessage(
      "本软件自身不提供任何代理服务器、节点、订阅、机场或网络接入服务，也不与任何此类服务的提供者存在合作、代理或担保关系。",
    ),
    "disclaimerPrivacyContent": MessageLookupByLibrary.simpleMessage(
      "本软件不会收集或上传你的订阅地址、节点信息、配置内容、访问的网站、连接记录、流量内容和日志，这些数据仅保存在你的设备本地，开发者无法获取。\n\n本软件只会在你使用相应功能时访问外部网络，例如更新订阅时访问你提供的订阅地址、检查更新时访问 GitHub。\n\n本软件在所有平台上均未集成任何数据统计或崩溃上报服务。",
    ),
    "disclaimerPrivacyTitle": MessageLookupByLibrary.simpleMessage("数据收集与隐私"),
    "disclaimerResponsibilityContent": MessageLookupByLibrary.simpleMessage(
      "你应自行确认使用本软件在你所在国家或地区是合法的，并对使用本软件的全部行为及其后果独立承担法律责任。\n\n你导入的订阅、节点与配置由你自行选择和判断，其来源是否合法、内容是否安全、服务是否稳定，均由你与相关提供者自行负责。",
    ),
    "disclaimerResponsibilityTitle": MessageLookupByLibrary.simpleMessage(
      "用户责任",
    ),
    "disclaimerRestateHint": MessageLookupByLibrary.simpleMessage("在此输入上述声明"),
    "disclaimerRestateMismatch": MessageLookupByLibrary.simpleMessage(
      "与声明内容不一致",
    ),
    "disclaimerRestateTip": MessageLookupByLibrary.simpleMessage(
      "为确认你已知悉，请在下方输入框中完整复述以下声明：",
    ),
    "disclaimerRestateTitle": MessageLookupByLibrary.simpleMessage("复述声明"),
    "disclaimerSoftwareContent": MessageLookupByLibrary.simpleMessage(
      "本软件是基于 Clash.Meta（mihomo）内核的开源网络代理客户端，仅提供配置管理、规则分流与流量转发等本地工具功能。",
    ),
    "disclaimerSoftwareTitle": MessageLookupByLibrary.simpleMessage("软件性质"),
    "disclaimerThirdPartyContent": MessageLookupByLibrary.simpleMessage(
      "订阅链接、配置文件、规则集、脚本、外部资源及外部链接均由第三方提供，开发者无法也不会对其合法性、准确性、安全性和可用性进行审查或担保。\n\n因使用第三方内容导致的数据泄露、财产损失、账号封禁或其他任何损失，由你与第三方自行解决，开发者不承担任何责任。",
    ),
    "disclaimerThirdPartyTitle": MessageLookupByLibrary.simpleMessage("第三方内容"),
    "disclaimerUsageContent": MessageLookupByLibrary.simpleMessage(
      "本软件仅供学习交流、技术研究等非商业用途。严禁将本软件用于任何商业目的，包括但不限于付费分发、捆绑销售、作为商业服务的组成部分或以本软件名义开展经营活动；任何商业行为均与本软件及其开发者无关。\n\n严禁将本软件用于违反你所在国家或地区法律法规的活动，包括但不限于绕过依法设置的网络访问限制、传播违法信息、实施网络攻击或侵犯他人合法权益。",
    ),
    "disclaimerUsageTitle": MessageLookupByLibrary.simpleMessage("使用限制"),
    "disclaimerWarrantyContent": MessageLookupByLibrary.simpleMessage(
      "本软件按“现状”和“可用”的原则提供，不附带任何明示或默示的担保，包括但不限于适销性、特定用途适用性、不侵权以及持续可用、无错误、无安全漏洞的担保。\n\n开发者不保证本软件能满足你的需求，也不保证本软件的运行不会中断或不会出现错误。",
    ),
    "disclaimerWarrantyTitle": MessageLookupByLibrary.simpleMessage("无担保声明"),
    "disconnected": MessageLookupByLibrary.simpleMessage("已断开"),
    "discoverNewVersion": MessageLookupByLibrary.simpleMessage("发现新版本"),
    "dnsCacheCleared": MessageLookupByLibrary.simpleMessage("DNS缓存已清除"),
    "dnsHijackDesc": MessageLookupByLibrary.simpleMessage(
      "未添加时劫持所有发往 53 端口的 DNS 请求（any:53）。",
    ),
    "dnsHijacking": MessageLookupByLibrary.simpleMessage("DNS劫持"),
    "dnsHijackingDesc": MessageLookupByLibrary.simpleMessage(
      "由 Skyward 接管 DNS 解析",
    ),
    "dnsLeakAdvice": MessageLookupByLibrary.simpleMessage(
      "未通过的项：到「进阶配置 → 网络」打开 VPN 与 DNS 劫持，在系统设置里关闭私人 DNS；DNS 覆写里把明文上游换成 DoH。",
    ),
    "dnsLeakCheck": MessageLookupByLibrary.simpleMessage("DNS 泄漏自检"),
    "dnsLeakDirect": MessageLookupByLibrary.simpleMessage("53 端口直出"),
    "dnsLeakDirectBad": MessageLookupByLibrary.simpleMessage(
      "直接向 223.5.5.5 查询拿到了真实地址，明文 DNS 仍可直出",
    ),
    "dnsLeakEncrypted": MessageLookupByLibrary.simpleMessage("加密解析"),
    "dnsLeakEncryptedBad": MessageLookupByLibrary.simpleMessage(
      "上游是明文 DNS，查询内容会原样发出",
    ),
    "dnsLeakExternal": MessageLookupByLibrary.simpleMessage("在浏览器中验证"),
    "dnsLeakFail": MessageLookupByLibrary.simpleMessage("未通过"),
    "dnsLeakFakeIp": MessageLookupByLibrary.simpleMessage("伪造地址"),
    "dnsLeakFakeIpBad": MessageLookupByLibrary.simpleMessage(
      "解析结果不是 198.18.x.x，Fake-IP 没有接管这次查询",
    ),
    "dnsLeakHijack": MessageLookupByLibrary.simpleMessage("DNS 劫持"),
    "dnsLeakHijackBad": MessageLookupByLibrary.simpleMessage(
      "未配置 any:53，其他解析器的查询不会被接管",
    ),
    "dnsLeakIpv6": MessageLookupByLibrary.simpleMessage("IPv6"),
    "dnsLeakIpv6Bad": MessageLookupByLibrary.simpleMessage(
      "本机有全局 IPv6 地址，v6 流量可能绕过 IPv4 接管",
    ),
    "dnsLeakPass": MessageLookupByLibrary.simpleMessage("通过"),
    "dnsLeakRerun": MessageLookupByLibrary.simpleMessage("重新检测"),
    "dnsLeakRunning": MessageLookupByLibrary.simpleMessage("检测中"),
    "dnsLeakTunnel": MessageLookupByLibrary.simpleMessage("流量接管"),
    "dnsLeakTunnelBad": MessageLookupByLibrary.simpleMessage(
      "内核未运行或 VPN 未开启，域名由应用自行解析",
    ),
    "dnsLeakUnknown": MessageLookupByLibrary.simpleMessage("无法判断"),
    "dnsLeakWarn": MessageLookupByLibrary.simpleMessage("注意"),
    "dnsMode": MessageLookupByLibrary.simpleMessage("DNS模式"),
    "dnsOverride": MessageLookupByLibrary.simpleMessage("DNS 覆写"),
    "dnsOverrideDesc": MessageLookupByLibrary.simpleMessage(
      "添加的项会覆写所有 URL 和文件配置的 DNS，未添加的项沿用配置自身的设置。自定义配置的 DNS 在其内容中设置。",
    ),
    "dnsPolicyReplaced": MessageLookupByLibrary.simpleMessage(
      "此配置自带 DNS 策略，这里的项会整体替换它，其中未在此列出的规则也随之失效。",
    ),
    "dnsQueries": MessageLookupByLibrary.simpleMessage("DNS查询"),
    "dockScale": MessageLookupByLibrary.simpleMessage("底栏大小"),
    "docked": MessageLookupByLibrary.simpleMessage("固定"),
    "domain": MessageLookupByLibrary.simpleMessage("域名"),
    "done": MessageLookupByLibrary.simpleMessage("完成"),
    "download": MessageLookupByLibrary.simpleMessage("下载"),
    "downloadBandwidth": MessageLookupByLibrary.simpleMessage("下行带宽"),
    "downloadRestore": MessageLookupByLibrary.simpleMessage("下载恢复"),
    "duration": MessageLookupByLibrary.simpleMessage("时长"),
    "durationDays": m28,
    "durationHours": m29,
    "durationMinutes": m30,
    "edit": MessageLookupByLibrary.simpleMessage("编辑"),
    "editDashboard": MessageLookupByLibrary.simpleMessage("编辑仪表盘"),
    "editGlobalRules": MessageLookupByLibrary.simpleMessage("编辑全局规则"),
    "editProxy": MessageLookupByLibrary.simpleMessage("编辑代理"),
    "editProxyGroup": MessageLookupByLibrary.simpleMessage("编辑策略组"),
    "editRule": MessageLookupByLibrary.simpleMessage("编辑规则"),
    "editSsid": MessageLookupByLibrary.simpleMessage("编辑SSID"),
    "editorUnavailable": MessageLookupByLibrary.simpleMessage("编辑器不可用"),
    "elapsed": MessageLookupByLibrary.simpleMessage("耗时"),
    "emptyFallback": MessageLookupByLibrary.simpleMessage("空组兜底"),
    "emptyTip": m31,
    "en": MessageLookupByLibrary.simpleMessage("英语"),
    "enabled": MessageLookupByLibrary.simpleMessage("已开启"),
    "entries": MessageLookupByLibrary.simpleMessage("个条目"),
    "error": MessageLookupByLibrary.simpleMessage("错误"),
    "errorDetails": MessageLookupByLibrary.simpleMessage("错误详情"),
    "es": MessageLookupByLibrary.simpleMessage("西班牙语"),
    "exclude": MessageLookupByLibrary.simpleMessage("从最近任务中隐藏"),
    "excludeDstPort": MessageLookupByLibrary.simpleMessage("排除目标端口"),
    "excludeDstPortDesc": MessageLookupByLibrary.simpleMessage(
      "发往这些目标端口的流量不经过虚拟网卡。",
    ),
    "excludeFilter": MessageLookupByLibrary.simpleMessage("排除筛选"),
    "excludeInterface": MessageLookupByLibrary.simpleMessage("排除网卡"),
    "excludeInterfaceDesc": MessageLookupByLibrary.simpleMessage(
      "从这些网卡（如 docker0）进入的流量不经过虚拟网卡。",
    ),
    "excludeSrcPort": MessageLookupByLibrary.simpleMessage("排除源端口"),
    "excludeSrcPortDesc": MessageLookupByLibrary.simpleMessage(
      "源端口为这些端口的流量不经过虚拟网卡。",
    ),
    "excludeSsids": MessageLookupByLibrary.simpleMessage("排除SSIDs"),
    "excludeSsidsDesc": MessageLookupByLibrary.simpleMessage(
      "连接到被排除 SSID 的 Wi-Fi 时，将会自动切换应用运行状态。",
    ),
    "excludeUid": MessageLookupByLibrary.simpleMessage("排除用户 ID"),
    "excludeUidDesc": MessageLookupByLibrary.simpleMessage(
      "这些用户 ID 的进程产生的流量不经过虚拟网卡。",
    ),
    "existsTip": m32,
    "exit": MessageLookupByLibrary.simpleMessage("退出"),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage("退出全屏"),
    "exitNodes": MessageLookupByLibrary.simpleMessage("出口节点"),
    "expectedStatus": MessageLookupByLibrary.simpleMessage("预期状态"),
    "expireTime": MessageLookupByLibrary.simpleMessage("到期时间"),
    "exportFile": MessageLookupByLibrary.simpleMessage("导出文件"),
    "exportLogs": MessageLookupByLibrary.simpleMessage("导出日志"),
    "exportOrUpload": MessageLookupByLibrary.simpleMessage("导出 / 上传"),
    "exportSuccess": MessageLookupByLibrary.simpleMessage("导出成功"),
    "extend": MessageLookupByLibrary.simpleMessage("扩展"),
    "extendMode": MessageLookupByLibrary.simpleMessage("扩展模式"),
    "extendScript": MessageLookupByLibrary.simpleMessage("扩展脚本"),
    "externalController": MessageLookupByLibrary.simpleMessage("外部控制器"),
    "externalControllerDesc": MessageLookupByLibrary.simpleMessage(
      "外部控制器开启后，可通过 9090 端口控制内核。",
    ),
    "externalControllerSecret": MessageLookupByLibrary.simpleMessage("外部控制器密钥"),
    "externalLink": MessageLookupByLibrary.simpleMessage("外部链接"),
    "extraLarge": MessageLookupByLibrary.simpleMessage("超大"),
    "fade": MessageLookupByLibrary.simpleMessage("淡入"),
    "failedCount": m33,
    "failedItem": m34,
    "fakeipFilter": MessageLookupByLibrary.simpleMessage("Fake-IP过滤"),
    "fakeipFilterMode": MessageLookupByLibrary.simpleMessage("Fake-IP过滤模式"),
    "fakeipFilterModeDesc": MessageLookupByLibrary.simpleMessage(
      "Fake-IP 过滤模式中，blacklist 排除匹配项，whitelist 仅用于匹配项，rule 按规则匹配。",
    ),
    "fakeipRange": MessageLookupByLibrary.simpleMessage("Fake-IP范围"),
    "fakeipRange6": MessageLookupByLibrary.simpleMessage("Fake-IP范围（IPv6）"),
    "fakeipTtl": MessageLookupByLibrary.simpleMessage("Fake-IP TTL"),
    "fallbackFilter": MessageLookupByLibrary.simpleMessage("Fallback过滤"),
    "file": MessageLookupByLibrary.simpleMessage("文件"),
    "fileDesc": MessageLookupByLibrary.simpleMessage("直接上传配置文件"),
    "fileIsUpdate": MessageLookupByLibrary.simpleMessage("文件有修改，是否保存修改"),
    "filter": MessageLookupByLibrary.simpleMessage("筛选"),
    "filters": MessageLookupByLibrary.simpleMessage("筛选"),
    "findProcessMode": MessageLookupByLibrary.simpleMessage("查找进程"),
    "floating": MessageLookupByLibrary.simpleMessage("悬浮"),
    "followProfile": MessageLookupByLibrary.simpleMessage("跟随配置"),
    "followSystem": MessageLookupByLibrary.simpleMessage("跟随系统"),
    "fontFamily": MessageLookupByLibrary.simpleMessage("字体"),
    "fontSize": MessageLookupByLibrary.simpleMessage("大小"),
    "forceDnsMapping": MessageLookupByLibrary.simpleMessage("强制DNS映射"),
    "forceDnsMappingDesc": MessageLookupByLibrary.simpleMessage(
      "强制 DNS 映射对通过 DNS 映射得到域名的连接也进行嗅探。",
    ),
    "forceDomain": MessageLookupByLibrary.simpleMessage("强制嗅探域名"),
    "forceDomainDesc": MessageLookupByLibrary.simpleMessage(
      "强制嗅探域名中的域名同样会被嗅探，其余已有域名的连接不嗅探。",
    ),
    "forceRestartCoreTip": MessageLookupByLibrary.simpleMessage("您确定要强制重启核心吗？"),
    "fr": MessageLookupByLibrary.simpleMessage("法语"),
    "general": MessageLookupByLibrary.simpleMessage("常规"),
    "geoResources": MessageLookupByLibrary.simpleMessage("Geo"),
    "geoSkipped": m35,
    "geoUpdated": m36,
    "geodataLoader": MessageLookupByLibrary.simpleMessage("Geo低内存模式"),
    "global": MessageLookupByLibrary.simpleMessage("全局"),
    "go": MessageLookupByLibrary.simpleMessage("前往"),
    "goDownload": MessageLookupByLibrary.simpleMessage("前往下载"),
    "goToConfigureAddedRules": MessageLookupByLibrary.simpleMessage("前往配置附加规则"),
    "goToConfigureScript": MessageLookupByLibrary.simpleMessage("前往配置脚本"),
    "grid": MessageLookupByLibrary.simpleMessage("网格"),
    "groupCount": m37,
    "groupCountUnit": MessageLookupByLibrary.simpleMessage("个"),
    "groupTimeoutCount": m38,
    "hapticFeedback": MessageLookupByLibrary.simpleMessage("震动反馈"),
    "hapticFeedbackDesc": MessageLookupByLibrary.simpleMessage(
      "在应用内点击时给予轻微震动。",
    ),
    "hasCacheChange": MessageLookupByLibrary.simpleMessage("是否缓存修改"),
    "hashByInUser": MessageLookupByLibrary.simpleMessage("按入站用户哈希"),
    "healthCheck": MessageLookupByLibrary.simpleMessage("健康检查"),
    "helperCorruptTip": MessageLookupByLibrary.simpleMessage(
      "Helper 服务不可用，无法启用 TUN 模式，请重新安装 Skyward。",
    ),
    "hex": MessageLookupByLibrary.simpleMessage("十六进制"),
    "hideFromList": MessageLookupByLibrary.simpleMessage("从列表中隐藏"),
    "hideIp": MessageLookupByLibrary.simpleMessage("隐藏 IP"),
    "hideLabelOnScroll": MessageLookupByLibrary.simpleMessage("滚动时隐藏文字"),
    "hideLabelOnScrollDesc": MessageLookupByLibrary.simpleMessage(
      "页面滚动时，底栏只留图标",
    ),
    "hideNotification": MessageLookupByLibrary.simpleMessage("隐藏常驻通知"),
    "hideNotificationTip": MessageLookupByLibrary.simpleMessage(
      "代理照常运行。Android 要求前台服务保留一条通知，这里把它降为静默、不进锁屏；想彻底消失可在系统设置里关闭该通知",
    ),
    "hidePassword": MessageLookupByLibrary.simpleMessage("隐藏密码"),
    "hideTimeoutProxies": MessageLookupByLibrary.simpleMessage("隐藏超时代理"),
    "hitsUnit": MessageLookupByLibrary.simpleMessage("次命中"),
    "hopInterval": MessageLookupByLibrary.simpleMessage("跳跃间隔"),
    "host": MessageLookupByLibrary.simpleMessage("主机"),
    "hostname": MessageLookupByLibrary.simpleMessage("主机名"),
    "hotkeyConflictWith": m39,
    "hotkeyDesc": MessageLookupByLibrary.simpleMessage(
      "全局快捷键在窗口隐藏时依然生效，点击操作即可录制组合键。",
    ),
    "hotkeyManagement": MessageLookupByLibrary.simpleMessage("快捷键管理"),
    "hotkeyNeedsModifier": m40,
    "hotkeyNotSet": MessageLookupByLibrary.simpleMessage("未设置"),
    "hotkeyUnavailable": MessageLookupByLibrary.simpleMessage(
      "未能注册，可能已被其他应用占用",
    ),
    "hours": MessageLookupByLibrary.simpleMessage("小时"),
    "hoursAgo": m41,
    "hoursAgoShort": m42,
    "hue": MessageLookupByLibrary.simpleMessage("色相"),
    "icon": MessageLookupByLibrary.simpleMessage("图标"),
    "iconRecords": MessageLookupByLibrary.simpleMessage("图标记录"),
    "iconSets": MessageLookupByLibrary.simpleMessage("图标集"),
    "iconSetsEmptyTip": MessageLookupByLibrary.simpleMessage(
      "暂无图标集，可在「自定义配置资源 → 图标集」中添加",
    ),
    "iconStyle": MessageLookupByLibrary.simpleMessage("图标样式"),
    "iconStyleFilled": MessageLookupByLibrary.simpleMessage("色块"),
    "iconStyleHidden": MessageLookupByLibrary.simpleMessage("隐藏"),
    "iconStylePlain": MessageLookupByLibrary.simpleMessage("纯图标"),
    "iconUrl": MessageLookupByLibrary.simpleMessage("图标链接"),
    "ignoreBatteryOptimization": MessageLookupByLibrary.simpleMessage("忽略电池优化"),
    "import": MessageLookupByLibrary.simpleMessage("导入"),
    "importConfigInvalid": MessageLookupByLibrary.simpleMessage("此文件不是可导入的配置"),
    "importConfigReplaceTip": MessageLookupByLibrary.simpleMessage(
      "导入会替换此配置现有的策略组、规则和设置",
    ),
    "importFile": MessageLookupByLibrary.simpleMessage("通过文件导入"),
    "importFromLink": MessageLookupByLibrary.simpleMessage("从链接导入"),
    "importUrl": MessageLookupByLibrary.simpleMessage("通过URL导入"),
    "inbound": MessageLookupByLibrary.simpleMessage("入站"),
    "includeInterface": MessageLookupByLibrary.simpleMessage("包含网卡"),
    "includeInterfaceDesc": MessageLookupByLibrary.simpleMessage(
      "只有从包含网卡进入的流量经过虚拟网卡，设置后排除网卡不再生效。",
    ),
    "includeUid": MessageLookupByLibrary.simpleMessage("包含用户 ID"),
    "includeUidDesc": MessageLookupByLibrary.simpleMessage(
      "只有这些用户 ID 的进程产生的流量经过虚拟网卡。",
    ),
    "infiniteTime": MessageLookupByLibrary.simpleMessage("长期有效"),
    "init": MessageLookupByLibrary.simpleMessage("初始化"),
    "initFailed": MessageLookupByLibrary.simpleMessage("启动失败"),
    "initFailedTip": MessageLookupByLibrary.simpleMessage(
      "Skyward 启动时出错，无法继续运行。可以复制错误详情用于反馈；如果问题反复出现，清除数据后通常可以重新启动。",
    ),
    "initiator": MessageLookupByLibrary.simpleMessage("发起方"),
    "initiatorShort": MessageLookupByLibrary.simpleMessage("发起"),
    "inputProxyGroupName": MessageLookupByLibrary.simpleMessage("输入策略组名称"),
    "inputRuleContent": MessageLookupByLibrary.simpleMessage("输入规则内容"),
    "installedAppsPermissionDeniedMessage":
        MessageLookupByLibrary.simpleMessage(
          "读取应用列表权限已被拒绝，无法获取已安装的应用。请前往系统设置手动开启。",
        ),
    "installedAppsPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "当前系统在授权前不会提供已安装的应用列表，授权后即可配置分应用代理。",
    ),
    "installedAppsPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "需要读取应用列表权限",
    ),
    "installedFonts": MessageLookupByLibrary.simpleMessage("已安装字体"),
    "intelligentSelected": MessageLookupByLibrary.simpleMessage("智能选择"),
    "interfaceName": MessageLookupByLibrary.simpleMessage("网卡名称"),
    "interfaceNameDesc": MessageLookupByLibrary.simpleMessage(
      "网卡名称为出站连接使用的网卡。",
    ),
    "interfaceNameMode": MessageLookupByLibrary.simpleMessage("出站网卡"),
    "interfaceNameModeClear": MessageLookupByLibrary.simpleMessage("清空"),
    "interfaceNameModeCustom": MessageLookupByLibrary.simpleMessage("自定义"),
    "interfaceNameModeFollow": MessageLookupByLibrary.simpleMessage("跟随配置"),
    "internet": MessageLookupByLibrary.simpleMessage("互联网"),
    "interval": MessageLookupByLibrary.simpleMessage("间隔"),
    "intranetIP": MessageLookupByLibrary.simpleMessage("内网 IP"),
    "invalidBackupFile": MessageLookupByLibrary.simpleMessage("无效备份文件"),
    "invalidCidrContent": MessageLookupByLibrary.simpleMessage(
      "请输入 CIDR 格式的 IP 段，如 192.168.0.0/16",
    ),
    "invalidDscpContent": MessageLookupByLibrary.simpleMessage(
      "DSCP 标记不能超过 63",
    ),
    "invalidHostContent": MessageLookupByLibrary.simpleMessage("请输入域名或 IP 地址"),
    "invalidIconSet": MessageLookupByLibrary.simpleMessage("不是有效的图标集"),
    "invalidLinkTip": MessageLookupByLibrary.simpleMessage("不是有效的订阅链接或代理分享链接"),
    "invalidListenContent": MessageLookupByLibrary.simpleMessage(
      "请输入地址和端口，如 0.0.0.0:1053",
    ),
    "invalidNetworkContent": MessageLookupByLibrary.simpleMessage(
      "仅支持 tcp 或 udp",
    ),
    "invalidPolicy": m43,
    "invalidPortRangeContent": MessageLookupByLibrary.simpleMessage(
      "请输入端口或范围，如 443 或 8000-9000",
    ),
    "invalidProfileQrcode": MessageLookupByLibrary.simpleMessage(
      "该二维码不包含配置文件链接",
    ),
    "invalidProxy": m44,
    "invalidProxyProvider": m45,
    "invalidRangeContent": MessageLookupByLibrary.simpleMessage(
      "请输入数字或范围，如 80 或 8000-9000，多个用 / 分隔",
    ),
    "invalidRuleSet": m46,
    "invalidSubRule": m47,
    "ipAddress": MessageLookupByLibrary.simpleMessage("IP 地址"),
    "ipAsn": MessageLookupByLibrary.simpleMessage("ASN"),
    "ipFlagAbuser": MessageLookupByLibrary.simpleMessage("滥用记录"),
    "ipFlagProxy": MessageLookupByLibrary.simpleMessage("代理"),
    "ipFlagTor": MessageLookupByLibrary.simpleMessage("Tor"),
    "ipFlagVpn": MessageLookupByLibrary.simpleMessage("VPN"),
    "ipFlags": MessageLookupByLibrary.simpleMessage("命中标记"),
    "ipOrganization": MessageLookupByLibrary.simpleMessage("组织"),
    "ipQualityFailed": MessageLookupByLibrary.simpleMessage("类型查询失败"),
    "ipQualityGood": MessageLookupByLibrary.simpleMessage("优"),
    "ipQualityLevel": MessageLookupByLibrary.simpleMessage("等级"),
    "ipQualityNormal": MessageLookupByLibrary.simpleMessage("普通"),
    "ipQualityRetry": MessageLookupByLibrary.simpleMessage("重新查询"),
    "ipQualityRisky": MessageLookupByLibrary.simpleMessage("风险"),
    "ipQualityShort": MessageLookupByLibrary.simpleMessage("质量"),
    "ipQualitySource": MessageLookupByLibrary.simpleMessage("采用来源"),
    "ipQualitySources": MessageLookupByLibrary.simpleMessage("各来源"),
    "ipSourceIpMismatch": MessageLookupByLibrary.simpleMessage("出站 IP 不一致"),
    "ipSourceNoType": MessageLookupByLibrary.simpleMessage("无法判定类型"),
    "ipSourceRateLimited": MessageLookupByLibrary.simpleMessage("限流"),
    "ipType": MessageLookupByLibrary.simpleMessage("类型"),
    "ipTypeBusiness": MessageLookupByLibrary.simpleMessage("商业"),
    "ipTypeHosting": MessageLookupByLibrary.simpleMessage("机房"),
    "ipTypeMobile": MessageLookupByLibrary.simpleMessage("移动网络"),
    "ipTypeResidential": MessageLookupByLibrary.simpleMessage("住宅"),
    "ipTypeUnknown": MessageLookupByLibrary.simpleMessage("类型未知"),
    "ipVersion": MessageLookupByLibrary.simpleMessage("IP 版本"),
    "ipv6Desc": MessageLookupByLibrary.simpleMessage("开启 IPv6 后才会接收 IPv6 流量。"),
    "ipv6InboundDesc": MessageLookupByLibrary.simpleMessage(
      "开启 IPv6 后，VPN 允许 IPv6 入站。",
    ),
    "ipv6Timeout": MessageLookupByLibrary.simpleMessage("IPv6超时（毫秒）"),
    "itemsCount": m48,
    "ja": MessageLookupByLibrary.simpleMessage("日语"),
    "justNow": MessageLookupByLibrary.simpleMessage("刚刚"),
    "keepAliveIdle": MessageLookupByLibrary.simpleMessage("TCP 保持活动空闲时间"),
    "keepAliveIntervalDesc": MessageLookupByLibrary.simpleMessage("TCP保持活动间隔"),
    "key": MessageLookupByLibrary.simpleMessage("键"),
    "ko": MessageLookupByLibrary.simpleMessage("韩语"),
    "label": MessageLookupByLibrary.simpleMessage("标签"),
    "language": MessageLookupByLibrary.simpleMessage("语言"),
    "large": MessageLookupByLibrary.simpleMessage("大"),
    "last7Days": MessageLookupByLibrary.simpleMessage("近 7 天"),
    "lastUpdated": MessageLookupByLibrary.simpleMessage("上次更新"),
    "launchInterrupted": MessageLookupByLibrary.simpleMessage("启动未完成"),
    "launchInterruptedTip": MessageLookupByLibrary.simpleMessage(
      "应用上次在启动过程中意外退出。已跳过本次自动配置，你可以手动启动重试。",
    ),
    "layout": MessageLookupByLibrary.simpleMessage("布局"),
    "leakCheck": MessageLookupByLibrary.simpleMessage("泄露自检"),
    "light": MessageLookupByLibrary.simpleMessage("浅色"),
    "lineIssueTip": m49,
    "lineWrap": MessageLookupByLibrary.simpleMessage("自动换行"),
    "link": MessageLookupByLibrary.simpleMessage("链接"),
    "linkDesc": MessageLookupByLibrary.simpleMessage("通过订阅链接或代理分享链接获取配置文件"),
    "liquidGlass": MessageLookupByLibrary.simpleMessage("液态玻璃"),
    "list": MessageLookupByLibrary.simpleMessage("列表"),
    "listen": MessageLookupByLibrary.simpleMessage("监听"),
    "listenRoutingMark": MessageLookupByLibrary.simpleMessage("监听路由标记"),
    "listenRoutingMarkDesc": MessageLookupByLibrary.simpleMessage(
      "监听路由标记仅在 Linux 生效。",
    ),
    "liveConnections": MessageLookupByLibrary.simpleMessage("实时连接"),
    "loading": MessageLookupByLibrary.simpleMessage("加载中…"),
    "local": MessageLookupByLibrary.simpleMessage("本地"),
    "localBackupDesc": MessageLookupByLibrary.simpleMessage(
      "完整保存当前 Skyward 数据。",
    ),
    "localImage": MessageLookupByLibrary.simpleMessage("本地图片"),
    "localNetwork": MessageLookupByLibrary.simpleMessage("局域网代理"),
    "localNetworkDeniedTip": MessageLookupByLibrary.simpleMessage(
      "本地网络权限被拒绝：已改用 gvisor 栈，局域网无法访问。",
    ),
    "localNetworkDesc": MessageLookupByLibrary.simpleMessage(
      "关闭后，局域网、回环与组播地址不进入虚拟网卡。",
    ),
    "localProxies": MessageLookupByLibrary.simpleMessage("本地代理"),
    "localStorage": MessageLookupByLibrary.simpleMessage("本地存储"),
    "locationPermission": MessageLookupByLibrary.simpleMessage("位置权限"),
    "locationPermissionDeniedMessage": MessageLookupByLibrary.simpleMessage(
      "位置权限已被拒绝，无法获取当前 Wi-Fi 名称。请前往系统设置手动开启位置权限。",
    ),
    "locationPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "根据系统要求，获取Wi-Fi名称需要您授予位置权限。Android 上请选择“始终允许”，否则应用在后台时无法获取 Wi-Fi 名称。",
    ),
    "locationPermissionGuide": m50,
    "locationPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "需要位置权限",
    ),
    "log": MessageLookupByLibrary.simpleMessage("日志"),
    "logLevel": MessageLookupByLibrary.simpleMessage("日志等级"),
    "logcat": MessageLookupByLibrary.simpleMessage("日志捕获"),
    "logcatDesc": MessageLookupByLibrary.simpleMessage("关闭日志捕获会隐藏日志入口。"),
    "logs": MessageLookupByLibrary.simpleMessage("日志"),
    "logsAndDiagnostics": MessageLookupByLibrary.simpleMessage("日志与诊断"),
    "logsTest": MessageLookupByLibrary.simpleMessage("日志测试"),
    "loopback": MessageLookupByLibrary.simpleMessage("UWP 回环解锁"),
    "loose": MessageLookupByLibrary.simpleMessage("宽松"),
    "manageYourData": MessageLookupByLibrary.simpleMessage("管理你的 Skyward 数据"),
    "matchCase": MessageLookupByLibrary.simpleMessage("区分大小写"),
    "matchSourceIp": MessageLookupByLibrary.simpleMessage("匹配来源IP"),
    "matchTarget": MessageLookupByLibrary.simpleMessage("MATCH-TARGET"),
    "maxFailedTimes": MessageLookupByLibrary.simpleMessage("最大失败次数"),
    "maxLengthTip": m51,
    "maximize": MessageLookupByLibrary.simpleMessage("最大化"),
    "memoryAppResident": MessageLookupByLibrary.simpleMessage("常驻内存"),
    "memoryAppShared": MessageLookupByLibrary.simpleMessage("应用及共享"),
    "memoryCoreBudget": MessageLookupByLibrary.simpleMessage("内核上限"),
    "memoryCoreHeapIdle": MessageLookupByLibrary.simpleMessage("堆内存空闲"),
    "memoryCoreHeapInuse": MessageLookupByLibrary.simpleMessage("堆内存使用中"),
    "memoryCoreNotRunning": MessageLookupByLibrary.simpleMessage("内核未运行"),
    "memoryCoreRuntime": MessageLookupByLibrary.simpleMessage("运行时开销"),
    "memoryCoreStack": MessageLookupByLibrary.simpleMessage("协程栈"),
    "memoryEstimateDesc": MessageLookupByLibrary.simpleMessage(
      "基于进程常驻内存估算，可能与系统显示的数值不同。",
    ),
    "memoryEstimateSharedDesc": MessageLookupByLibrary.simpleMessage(
      "内核与应用运行在同一进程，内核部分按运行时统计估算，其余计入应用及共享内存。",
    ),
    "memoryInfo": MessageLookupByLibrary.simpleMessage("内存信息"),
    "memoryInfoDesc": MessageLookupByLibrary.simpleMessage("应用与内核占用的内存"),
    "memoryReleased": MessageLookupByLibrary.simpleMessage("内存已释放"),
    "memoryReleasedSize": m52,
    "messageTest": MessageLookupByLibrary.simpleMessage("消息测试"),
    "messageTestTip": MessageLookupByLibrary.simpleMessage("这是一条消息。"),
    "mine": MessageLookupByLibrary.simpleMessage("我的"),
    "minimize": MessageLookupByLibrary.simpleMessage("最小化"),
    "minimizeOnExit": MessageLookupByLibrary.simpleMessage("退出时最小化"),
    "minutes": MessageLookupByLibrary.simpleMessage("分钟"),
    "minutesAgo": m53,
    "minutesAgoShort": m54,
    "mixedPort": MessageLookupByLibrary.simpleMessage("混合端口"),
    "mode": MessageLookupByLibrary.simpleMessage("模式"),
    "monochromeIcon": MessageLookupByLibrary.simpleMessage("单色图标"),
    "monochromeScheme": MessageLookupByLibrary.simpleMessage("单色"),
    "month": MessageLookupByLibrary.simpleMessage("月"),
    "monthsAgo": m55,
    "monthsAgoShort": m56,
    "more": MessageLookupByLibrary.simpleMessage("更多"),
    "moreThemeSettings": MessageLookupByLibrary.simpleMessage("更多主题设置"),
    "motionSection": MessageLookupByLibrary.simpleMessage("动效"),
    "mtuFarAboveHint": MessageLookupByLibrary.simpleMessage(
      "当前值远高于常见值 1500，可能导致断网或卡顿。",
    ),
    "mtuRangeHint": MessageLookupByLibrary.simpleMessage("建议范围 1280–1500"),
    "name": MessageLookupByLibrary.simpleMessage("名称"),
    "navigationBarStyle": MessageLookupByLibrary.simpleMessage("底栏"),
    "navigationSection": MessageLookupByLibrary.simpleMessage("导航栏"),
    "network": MessageLookupByLibrary.simpleMessage("网络"),
    "networkAccessDeniedError": m57,
    "networkBadResponseError": m58,
    "networkCancelledError": MessageLookupByLibrary.simpleMessage("请求已取消"),
    "networkConnectionError": MessageLookupByLibrary.simpleMessage(
      "无法连接到服务器，请检查网络连接或代理设置",
    ),
    "networkControl": MessageLookupByLibrary.simpleMessage("网络控制"),
    "networkHostLookupError": MessageLookupByLibrary.simpleMessage(
      "无法解析服务器地址，请确认链接正确且 DNS 可用",
    ),
    "networkName": MessageLookupByLibrary.simpleMessage("网络名称"),
    "networkNotFoundError": m59,
    "networkOverview": MessageLookupByLibrary.simpleMessage("网络概览"),
    "networkRateLimitedError": MessageLookupByLibrary.simpleMessage(
      "请求过于频繁（HTTP 429），请稍后再试",
    ),
    "networkRequestFailed": m60,
    "networkSecret": MessageLookupByLibrary.simpleMessage("网络密码"),
    "networkServerError": m61,
    "networkSpeed": MessageLookupByLibrary.simpleMessage("网络速度"),
    "networkTakeover": MessageLookupByLibrary.simpleMessage("网络接管"),
    "networkTimeoutError": MessageLookupByLibrary.simpleMessage(
      "请求超时，请检查网络或代理后重试",
    ),
    "networkTlsError": MessageLookupByLibrary.simpleMessage(
      "安全连接失败，服务器证书可能无效，或连接被拦截",
    ),
    "networkType": MessageLookupByLibrary.simpleMessage("网络类型"),
    "nextMatch": MessageLookupByLibrary.simpleMessage("下一个匹配"),
    "nextPeriod": MessageLookupByLibrary.simpleMessage("下一段"),
    "no": MessageLookupByLibrary.simpleMessage("否"),
    "noBackupRecords": MessageLookupByLibrary.simpleMessage("暂无备份记录"),
    "noBackupRecordsDesc": MessageLookupByLibrary.simpleMessage(
      "创建备份后，记录将在这里显示。",
    ),
    "noData": MessageLookupByLibrary.simpleMessage("暂无数据"),
    "noInfo": MessageLookupByLibrary.simpleMessage("暂无信息"),
    "noLongerRemind": MessageLookupByLibrary.simpleMessage("不再提示"),
    "noNetwork": MessageLookupByLibrary.simpleMessage("无网络"),
    "noNetworkApp": MessageLookupByLibrary.simpleMessage("无网络应用"),
    "noResolve": MessageLookupByLibrary.simpleMessage("不解析IP"),
    "noResolveHostname": MessageLookupByLibrary.simpleMessage("不解析主机名"),
    "noSearchResults": MessageLookupByLibrary.simpleMessage("没有匹配的结果"),
    "nodes": MessageLookupByLibrary.simpleMessage("节点"),
    "nonTextProviderFile": MessageLookupByLibrary.simpleMessage("该外部资源不是文本文件"),
    "none": MessageLookupByLibrary.simpleMessage("无"),
    "notRunning": MessageLookupByLibrary.simpleMessage("未运行"),
    "notSelectedTip": MessageLookupByLibrary.simpleMessage("当前代理组无法选中"),
    "ntpInterval": MessageLookupByLibrary.simpleMessage("同步间隔（分钟）"),
    "ntpStatusDesc": MessageLookupByLibrary.simpleMessage(
      "开启 NTP 后从 NTP 服务器获取时间，而非系统时钟。",
    ),
    "nullProfileDesc": MessageLookupByLibrary.simpleMessage("添加一个配置文件后即可开始使用"),
    "nullTip": m62,
    "numberRangeTip": m63,
    "numberTip": m64,
    "obfs": MessageLookupByLibrary.simpleMessage("混淆"),
    "obfsHost": MessageLookupByLibrary.simpleMessage("混淆主机"),
    "obfsMode": MessageLookupByLibrary.simpleMessage("混淆模式"),
    "obfsParam": MessageLookupByLibrary.simpleMessage("混淆参数"),
    "obfsPassword": MessageLookupByLibrary.simpleMessage("混淆密码"),
    "onDemand": MessageLookupByLibrary.simpleMessage("按需运行"),
    "onDemandDesc": MessageLookupByLibrary.simpleMessage(
      "按需运行会在连上排除的 Wi-Fi 时暂停代理。",
    ),
    "onlyStatisticsProxy": MessageLookupByLibrary.simpleMessage("仅统计代理流量"),
    "optional": MessageLookupByLibrary.simpleMessage("可选"),
    "options": MessageLookupByLibrary.simpleMessage("选项"),
    "other": MessageLookupByLibrary.simpleMessage("其他"),
    "otherContributors": MessageLookupByLibrary.simpleMessage("其他贡献者"),
    "outbound": MessageLookupByLibrary.simpleMessage("出站"),
    "outboundExit": MessageLookupByLibrary.simpleMessage("出口"),
    "outboundIp": MessageLookupByLibrary.simpleMessage("出站 IP"),
    "outboundMode": MessageLookupByLibrary.simpleMessage("出站模式"),
    "overrideDestination": MessageLookupByLibrary.simpleMessage("覆盖目标地址"),
    "overrideDestinationDesc": MessageLookupByLibrary.simpleMessage(
      "覆盖目标地址使用嗅探到的域名替换原目标地址发起连接。",
    ),
    "overrideEntries": MessageLookupByLibrary.simpleMessage("覆写项"),
    "pagesLabel": MessageLookupByLibrary.simpleMessage("页面"),
    "parsePureIp": MessageLookupByLibrary.simpleMessage("解析纯IP"),
    "parsePureIpDesc": MessageLookupByLibrary.simpleMessage(
      "解析纯 IP 会嗅探只有 IP 地址的连接。",
    ),
    "password": MessageLookupByLibrary.simpleMessage("密码"),
    "paste": MessageLookupByLibrary.simpleMessage("粘贴"),
    "pasteDesc": MessageLookupByLibrary.simpleMessage("从剪贴板粘贴订阅链接"),
    "peers": MessageLookupByLibrary.simpleMessage("初始节点"),
    "perApp": MessageLookupByLibrary.simpleMessage("分应用"),
    "perAppDesc": MessageLookupByLibrary.simpleMessage("决定哪些应用使用代理。"),
    "pickFromAlbum": MessageLookupByLibrary.simpleMessage("从相册选择"),
    "pinWindow": MessageLookupByLibrary.simpleMessage("窗口置顶"),
    "pleaseBindWebDAV": MessageLookupByLibrary.simpleMessage("请绑定WebDAV"),
    "pleaseEnterScriptName": MessageLookupByLibrary.simpleMessage("请输入脚本名称"),
    "pleaseUploadValidQrcode": MessageLookupByLibrary.simpleMessage(
      "请上传有效的二维码",
    ),
    "plugin": MessageLookupByLibrary.simpleMessage("插件"),
    "pluginCipher": MessageLookupByLibrary.simpleMessage("插件加密方式"),
    "pluginHost": MessageLookupByLibrary.simpleMessage("插件主机"),
    "pluginMode": MessageLookupByLibrary.simpleMessage("插件模式"),
    "pluginPassword": MessageLookupByLibrary.simpleMessage("插件密码"),
    "pluginPath": MessageLookupByLibrary.simpleMessage("插件路径"),
    "pluginUsername": MessageLookupByLibrary.simpleMessage("插件用户名"),
    "port": MessageLookupByLibrary.simpleMessage("端口"),
    "portConflictTip": MessageLookupByLibrary.simpleMessage("请输入不同的端口"),
    "portHopping": MessageLookupByLibrary.simpleMessage("端口跳跃"),
    "portTip": m65,
    "portValue": m66,
    "ports": MessageLookupByLibrary.simpleMessage("端口"),
    "preSharedKey": MessageLookupByLibrary.simpleMessage("预共享密钥"),
    "preferences": MessageLookupByLibrary.simpleMessage("偏好设置"),
    "preferred": MessageLookupByLibrary.simpleMessage("首选"),
    "prerequisites": MessageLookupByLibrary.simpleMessage("前置条件"),
    "pressKeyboard": MessageLookupByLibrary.simpleMessage("请按下组合键"),
    "preview": MessageLookupByLibrary.simpleMessage("预览"),
    "previousMatch": MessageLookupByLibrary.simpleMessage("上一个匹配"),
    "previousPeriod": MessageLookupByLibrary.simpleMessage("上一段"),
    "privacy": MessageLookupByLibrary.simpleMessage("隐私"),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage("隐私政策"),
    "privacyPolicyContactContent": MessageLookupByLibrary.simpleMessage(
      "如果你对本隐私政策有疑问，请在 https://github.com/threely-lab/Skyward 提交 issue。",
    ),
    "privacyPolicyContactTitle": MessageLookupByLibrary.simpleMessage("联系方式"),
    "privacyPolicyDataCollectionContent": MessageLookupByLibrary.simpleMessage(
      "Skyward 不会收集或上传你的订阅地址、节点信息、配置内容、访问的网站、连接记录、流量内容和日志，这些数据仅保存在你的设备本地，开发者无法获取。\n\n本软件只会在你使用相应功能时访问外部网络，例如更新订阅时访问你提供的订阅地址、检查更新时访问 GitHub。",
    ),
    "privacyPolicyDataCollectionTitle": MessageLookupByLibrary.simpleMessage(
      "数据收集",
    ),
    "privacyPolicyDataRetentionContent": MessageLookupByLibrary.simpleMessage(
      "数据会保留在你的设备上，直到你删除为止。卸载 App 会清除所有应用数据。我们没有任何接收你数据的服务器，因此也不会在服务器上保留任何数据。",
    ),
    "privacyPolicyDataRetentionTitle": MessageLookupByLibrary.simpleMessage(
      "数据保留",
    ),
    "privacyPolicyDataSecurityContent": MessageLookupByLibrary.simpleMessage(
      "你的配置和订阅数据保存在设备上 App 的私有存储中，受操作系统沙盒保护。敏感信息（如控制器密钥）在系统支持的情况下存储于系统密钥库。",
    ),
    "privacyPolicyDataSecurityTitle": MessageLookupByLibrary.simpleMessage(
      "数据安全",
    ),
    "privacyPolicyDataSharingContent": MessageLookupByLibrary.simpleMessage(
      "我们不会与任何第三方共享、出售或披露你的数据。App 内未集成任何数据统计 SDK、崩溃上报服务或广告框架。",
    ),
    "privacyPolicyDataSharingTitle": MessageLookupByLibrary.simpleMessage(
      "数据共享",
    ),
    "privacyPolicyDataUseContent": MessageLookupByLibrary.simpleMessage(
      "所有数据都保留在你的设备上，仅用于提供 App 功能：管理你的代理配置、建立 VPN 连接、显示网络统计。我们不会将你的数据用于广告、统计或任何其他目的。",
    ),
    "privacyPolicyDataUseTitle": MessageLookupByLibrary.simpleMessage("数据使用"),
    "privateKey": MessageLookupByLibrary.simpleMessage("私钥"),
    "privateKeyPassphrase": MessageLookupByLibrary.simpleMessage("私钥密码"),
    "process": MessageLookupByLibrary.simpleMessage("进程"),
    "profile": MessageLookupByLibrary.simpleMessage("配置"),
    "profileAutoUpdateIntervalInvalidValidationDesc":
        MessageLookupByLibrary.simpleMessage("请输入有效间隔时间格式"),
    "profileAutoUpdateIntervalNullValidationDesc":
        MessageLookupByLibrary.simpleMessage("请输入自动更新间隔时间"),
    "profileDaysLeft": m67,
    "profileDnsSettingsDesc": MessageLookupByLibrary.simpleMessage(
      "仅作用于当前配置，并优先于网络设置中的 DNS 覆写项。",
    ),
    "profileExpiresIn": m68,
    "profileHasUpdate": MessageLookupByLibrary.simpleMessage(
      "配置文件已经修改，是否关闭自动更新？",
    ),
    "profileNameNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "请输入配置名称",
    ),
    "profileSettingsDesc": MessageLookupByLibrary.simpleMessage(
      "仅作用于当前配置，未添加的项使用默认值。",
    ),
    "profileTunSettingsDesc": MessageLookupByLibrary.simpleMessage(
      "仅作用于当前配置，并优先于网络设置中的虚拟网卡覆写项。",
    ),
    "profileUpdatedAt": m69,
    "profileUrlInvalidValidationDesc": MessageLookupByLibrary.simpleMessage(
      "请输入有效配置URL",
    ),
    "profileUrlNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "请输入配置URL",
    ),
    "profiles": MessageLookupByLibrary.simpleMessage("配置"),
    "profilesSort": MessageLookupByLibrary.simpleMessage("配置排序"),
    "project": MessageLookupByLibrary.simpleMessage("项目"),
    "protocol": MessageLookupByLibrary.simpleMessage("协议"),
    "protocolParam": MessageLookupByLibrary.simpleMessage("协议参数"),
    "protocolVersion": MessageLookupByLibrary.simpleMessage("协议版本"),
    "providerInUse": m70,
    "providerUrlTip": MessageLookupByLibrary.simpleMessage("仅支持远程资源"),
    "providers": MessageLookupByLibrary.simpleMessage("外部资源"),
    "proxies": MessageLookupByLibrary.simpleMessage("代理"),
    "proxiesCount": m71,
    "proxiesProfileLabel": m72,
    "proxiesRemovedTip": m73,
    "proxiesReplacedTip": m74,
    "proxyChains": MessageLookupByLibrary.simpleMessage("代理链"),
    "proxyGroup": MessageLookupByLibrary.simpleMessage("策略组"),
    "proxyGroupEmpty": MessageLookupByLibrary.simpleMessage("策略组为空"),
    "proxyGroupInUse": m75,
    "proxyGroupsAfterStart": MessageLookupByLibrary.simpleMessage(
      "启动后在这里显示策略组",
    ),
    "proxyGroupsCount": m76,
    "proxyProviders": MessageLookupByLibrary.simpleMessage("代理集"),
    "proxyShare": m77,
    "proxyType": MessageLookupByLibrary.simpleMessage("代理类型"),
    "pruneCache": MessageLookupByLibrary.simpleMessage("修剪缓存"),
    "publicKey": MessageLookupByLibrary.simpleMessage("公钥"),
    "pureBlack": MessageLookupByLibrary.simpleMessage("纯黑"),
    "pureBlackMode": MessageLookupByLibrary.simpleMessage("纯黑模式"),
    "qrcode": MessageLookupByLibrary.simpleMessage("二维码"),
    "qrcodeDesc": MessageLookupByLibrary.simpleMessage("扫描二维码获取配置文件"),
    "qrcodeTooLongTip": MessageLookupByLibrary.simpleMessage(
      "链接过长，无法生成二维码，请改用“复制链接”。",
    ),
    "quickActions": MessageLookupByLibrary.simpleMessage("快捷操作"),
    "quickEdit": MessageLookupByLibrary.simpleMessage("快速编辑"),
    "rankDetail": m78,
    "rcxActiveScriptedGroups": MessageLookupByLibrary.simpleMessage("运行中的脚本组"),
    "rcxAddGroup": MessageLookupByLibrary.simpleMessage("添加分组"),
    "rcxAddKind": MessageLookupByLibrary.simpleMessage("添加网络类型"),
    "rcxAddTag": MessageLookupByLibrary.simpleMessage("添加标签"),
    "rcxAdvanced": MessageLookupByLibrary.simpleMessage("高级"),
    "rcxAllGroups": MessageLookupByLibrary.simpleMessage("所有分组"),
    "rcxAnyServer": MessageLookupByLibrary.simpleMessage("任意"),
    "rcxBackToAuto": MessageLookupByLibrary.simpleMessage("恢复自动"),
    "rcxBalanced": MessageLookupByLibrary.simpleMessage("均衡"),
    "rcxBasedOn": MessageLookupByLibrary.simpleMessage("基于"),
    "rcxBehaviour": MessageLookupByLibrary.simpleMessage("行为"),
    "rcxBringChanges": MessageLookupByLibrary.simpleMessage("合并更改"),
    "rcxBringChangesHint": MessageLookupByLibrary.simpleMessage("你的修改将保持不变"),
    "rcxChangeServer": MessageLookupByLibrary.simpleMessage("更换服务器"),
    "rcxChangeTo": MessageLookupByLibrary.simpleMessage("选择范围"),
    "rcxCheckDifferent": m79,
    "rcxCheckGroup": MessageLookupByLibrary.simpleMessage("分组"),
    "rcxCheckNone": MessageLookupByLibrary.simpleMessage("找不到服务器"),
    "rcxCheckOn": m80,
    "rcxCheckOpen": MessageLookupByLibrary.simpleMessage("可打开被封锁的网站"),
    "rcxCheckSame": m81,
    "rcxChecks": MessageLookupByLibrary.simpleMessage("检测频率"),
    "rcxCondAdd": MessageLookupByLibrary.simpleMessage("添加条件"),
    "rcxCondAll": MessageLookupByLibrary.simpleMessage("所有条件"),
    "rcxCondAlways": MessageLookupByLibrary.simpleMessage("始终"),
    "rcxCondAny": MessageLookupByLibrary.simpleMessage("任一条件"),
    "rcxCondAnyServer": MessageLookupByLibrary.simpleMessage("任意服务器"),
    "rcxCondAtLeast": MessageLookupByLibrary.simpleMessage("不少于"),
    "rcxCondAtMost": MessageLookupByLibrary.simpleMessage("不超过"),
    "rcxCondClause": m82,
    "rcxCondCountry": MessageLookupByLibrary.simpleMessage("国家"),
    "rcxCondField": MessageLookupByLibrary.simpleMessage("字段"),
    "rcxCondIgnoreCase": MessageLookupByLibrary.simpleMessage("忽略大小写"),
    "rcxCondLess": MessageLookupByLibrary.simpleMessage("小于"),
    "rcxCondMatch": MessageLookupByLibrary.simpleMessage("匹配"),
    "rcxCondMore": MessageLookupByLibrary.simpleMessage("大于"),
    "rcxCondNoNames": MessageLookupByLibrary.simpleMessage("未声明"),
    "rcxCondNotPrefix": MessageLookupByLibrary.simpleMessage("非"),
    "rcxCondOp": MessageLookupByLibrary.simpleMessage("运算符"),
    "rcxCondPattern": MessageLookupByLibrary.simpleMessage("模式"),
    "rcxCondText": MessageLookupByLibrary.simpleMessage("文本形式"),
    "rcxCondTooComplex": MessageLookupByLibrary.simpleMessage(
      "此条件嵌套了分组，因此以文本编辑。",
    ),
    "rcxCondValue": MessageLookupByLibrary.simpleMessage("值"),
    "rcxCondValues": MessageLookupByLibrary.simpleMessage("值，以逗号分隔"),
    "rcxConsentAllow": MessageLookupByLibrary.simpleMessage("允许"),
    "rcxConsentAsk": m83,
    "rcxConsentHint": MessageLookupByLibrary.simpleMessage(
      "在你允许之前，该组将使用“简单”行为。仅会通过你的服务器或为测试网络而访问这些网站。",
    ),
    "rcxConsentTitle": MessageLookupByLibrary.simpleMessage("需要权限"),
    "rcxContacts": MessageLookupByLibrary.simpleMessage("已访问的网站"),
    "rcxContactsHint": MessageLookupByLibrary.simpleMessage(
      "第三方网站既不属于你的提供商，也不属于内置行为。",
    ),
    "rcxControl": MessageLookupByLibrary.simpleMessage("控制"),
    "rcxCountryAll": MessageLookupByLibrary.simpleMessage("所有国家"),
    "rcxCountryOnServers": MessageLookupByLibrary.simpleMessage("您的服务器所在国家"),
    "rcxCountryPickMany": MessageLookupByLibrary.simpleMessage("选择国家"),
    "rcxCountryPickOne": MessageLookupByLibrary.simpleMessage("选择一个国家"),
    "rcxCountryServers": m84,
    "rcxCountryVerified": MessageLookupByLibrary.simpleMessage("已验证"),
    "rcxDeleteProfile": m85,
    "rcxDetails": MessageLookupByLibrary.simpleMessage("详情"),
    "rcxDirectSplit": MessageLookupByLibrary.simpleMessage("直连网站经由此组"),
    "rcxDirectSplitActive": MessageLookupByLibrary.simpleMessage("当前已开启"),
    "rcxDirectSplitHint": MessageLookupByLibrary.simpleMessage(
      "规则设为直连的网站无法打开时，改为经由此组。本地地址始终直连。",
    ),
    "rcxDirectSplitStandby": MessageLookupByLibrary.simpleMessage(
      "待命：直连网站仍可打开",
    ),
    "rcxDuplicate": MessageLookupByLibrary.simpleMessage("编辑副本"),
    "rcxEnergyEco": MessageLookupByLibrary.simpleMessage("节省"),
    "rcxEnergyPrecise": MessageLookupByLibrary.simpleMessage("精确"),
    "rcxEnergyToday": m86,
    "rcxExcept": m87,
    "rcxExcludedByProfile": MessageLookupByLibrary.simpleMessage("被行为排除"),
    "rcxExcludedCooldown": MessageLookupByLibrary.simpleMessage("因“更换服务器”而跳过"),
    "rcxExcludedNoMatch": MessageLookupByLibrary.simpleMessage("不在候选范围内"),
    "rcxExcludedNoTier": MessageLookupByLibrary.simpleMessage("不符合任何偏好"),
    "rcxExcludedPending": MessageLookupByLibrary.simpleMessage("尚未检测"),
    "rcxExcludedUnroutable": MessageLookupByLibrary.simpleMessage("不是服务器"),
    "rcxExit": m88,
    "rcxExport": MessageLookupByLibrary.simpleMessage("导出"),
    "rcxFeelCalm": MessageLookupByLibrary.simpleMessage("较少"),
    "rcxFeelEager": MessageLookupByLibrary.simpleMessage("频繁"),
    "rcxFieldAlive": MessageLookupByLibrary.simpleMessage("可用"),
    "rcxFieldCurrent": MessageLookupByLibrary.simpleMessage("使用中"),
    "rcxFieldDead": MessageLookupByLibrary.simpleMessage("不可用"),
    "rcxFieldDiag": MessageLookupByLibrary.simpleMessage("网络诊断"),
    "rcxFieldEntry": MessageLookupByLibrary.simpleMessage("入口国家"),
    "rcxFieldExit": MessageLookupByLibrary.simpleMessage("出口国家"),
    "rcxFieldFails": MessageLookupByLibrary.simpleMessage("检测失败"),
    "rcxFieldKind": MessageLookupByLibrary.simpleMessage("网络类型"),
    "rcxFieldLatency": MessageLookupByLibrary.simpleMessage("延迟（毫秒）"),
    "rcxFieldMeasured": MessageLookupByLibrary.simpleMessage("已测量"),
    "rcxFieldMetered": MessageLookupByLibrary.simpleMessage("计费网络"),
    "rcxFieldName": MessageLookupByLibrary.simpleMessage("名称"),
    "rcxFieldPasses": MessageLookupByLibrary.simpleMessage("检测通过"),
    "rcxFieldPortal": MessageLookupByLibrary.simpleMessage("登录页面"),
    "rcxFieldProvider": MessageLookupByLibrary.simpleMessage("提供商"),
    "rcxFieldServer": MessageLookupByLibrary.simpleMessage("服务器地址"),
    "rcxFieldTag": MessageLookupByLibrary.simpleMessage("标签"),
    "rcxFieldTransport": MessageLookupByLibrary.simpleMessage("连接类型"),
    "rcxFieldType": MessageLookupByLibrary.simpleMessage("协议"),
    "rcxFieldUdp": MessageLookupByLibrary.simpleMessage("支持 UDP"),
    "rcxFixedHint": MessageLookupByLibrary.simpleMessage(
      "整个分组经由该成员，不再搜索服务器；选择负载均衡器或嵌套分组即可将全部流量交给它。",
    ),
    "rcxFixedOn": m89,
    "rcxFromScenario": m90,
    "rcxFromYours": MessageLookupByLibrary.simpleMessage("此分组的自定义设置"),
    "rcxGroupProfiles": MessageLookupByLibrary.simpleMessage("行为"),
    "rcxGroupProfilesHint": MessageLookupByLibrary.simpleMessage(
      "分组如何选择服务器。点按自己的行为可编辑，点按其他行为则编辑其副本。",
    ),
    "rcxHealthAlive": MessageLookupByLibrary.simpleMessage("可用"),
    "rcxHealthDead": MessageLookupByLibrary.simpleMessage("不可用"),
    "rcxHealthStale": MessageLookupByLibrary.simpleMessage("之前可用"),
    "rcxHealthUnknown": MessageLookupByLibrary.simpleMessage("未检测"),
    "rcxHistory": MessageLookupByLibrary.simpleMessage("历史"),
    "rcxHistoryVersions": MessageLookupByLibrary.simpleMessage("历史版本"),
    "rcxHowToChoose": MessageLookupByLibrary.simpleMessage("服务器选择方式"),
    "rcxHubAuto": MessageLookupByLibrary.simpleMessage("使用场景"),
    "rcxHubBundle": MessageLookupByLibrary.simpleMessage("此文件包含"),
    "rcxHubChange": MessageLookupByLibrary.simpleMessage("选择场景"),
    "rcxHubCopyConfirm": MessageLookupByLibrary.simpleMessage("编辑副本"),
    "rcxHubCopyMessage": m91,
    "rcxHubCopyTitle": MessageLookupByLibrary.simpleMessage("编辑副本？"),
    "rcxHubDescriptionHint": MessageLookupByLibrary.simpleMessage("这个场景的作用"),
    "rcxHubEverythingElse": MessageLookupByLibrary.simpleMessage("其余流量"),
    "rcxHubGroupsEmpty": MessageLookupByLibrary.simpleMessage("此订阅没有运行中的脚本组。"),
    "rcxHubLibrary": MessageLookupByLibrary.simpleMessage("场景库"),
    "rcxHubNeedsCore": MessageLookupByLibrary.simpleMessage("启动连接后即可查看自动路由"),
    "rcxHubNetworks": MessageLookupByLibrary.simpleMessage("网络类型"),
    "rcxHubNoProfile": MessageLookupByLibrary.simpleMessage("没有订阅"),
    "rcxHubNoProfileHint": MessageLookupByLibrary.simpleMessage(
      "请先添加订阅；自动路由基于其中的分组工作。",
    ),
    "rcxHubOffHint": MessageLookupByLibrary.simpleMessage(
      "场景可以控制此订阅的路由、代理组和隧道模式。",
    ),
    "rcxHubOtherGroups": MessageLookupByLibrary.simpleMessage("此场景中的分组"),
    "rcxHubOtherGroupsHint": MessageLookupByLibrary.simpleMessage(
      "此场景对各个订阅分组的具体操作。",
    ),
    "rcxHubRoutes": MessageLookupByLibrary.simpleMessage("路由"),
    "rcxHubRoutesHint": MessageLookupByLibrary.simpleMessage(
      "流量按从上到下的顺序走第一条匹配的路由；其余流量走“其余流量”。",
    ),
    "rcxHubRoutesRuleOnly": m92,
    "rcxImportAdd": MessageLookupByLibrary.simpleMessage("添加到我的库"),
    "rcxImportNeedsCore": MessageLookupByLibrary.simpleMessage(
      "请启动应用核心以检查此文件。",
    ),
    "rcxImportTitle": MessageLookupByLibrary.simpleMessage("导入自动路由"),
    "rcxImported": m93,
    "rcxJournalFailure": m94,
    "rcxJournalMode": m95,
    "rcxKindChecking": MessageLookupByLibrary.simpleMessage("检测中"),
    "rcxKindGroupsHint": MessageLookupByLibrary.simpleMessage(
      "在此网络下，它们会替换场景中的同名分组；其余分组与其他网络下一致。",
    ),
    "rcxKindName": MessageLookupByLibrary.simpleMessage("名称"),
    "rcxKindNameInvalid": MessageLookupByLibrary.simpleMessage(
      "小写拉丁字母、数字和连字符，最多 24 个字符",
    ),
    "rcxKindOpen": MessageLookupByLibrary.simpleMessage("开放互联网"),
    "rcxKindPortal": MessageLookupByLibrary.simpleMessage("登录页面"),
    "rcxKindWhen": MessageLookupByLibrary.simpleMessage("识别条件"),
    "rcxKindWhenHint": MessageLookupByLibrary.simpleMessage(
      "类型按从上到下的顺序检查，网络采用第一个符合的类型。",
    ),
    "rcxKindWhitelist": MessageLookupByLibrary.simpleMessage("仅白名单"),
    "rcxLadderAdd": MessageLookupByLibrary.simpleMessage("添加步骤"),
    "rcxLadderAdvanced": MessageLookupByLibrary.simpleMessage("高级条件…"),
    "rcxLadderAnyWorking": MessageLookupByLibrary.simpleMessage("任意可用服务器"),
    "rcxLadderCountry": MessageLookupByLibrary.simpleMessage("国家"),
    "rcxLadderEmptyHint": MessageLookupByLibrary.simpleMessage("添加步骤，让某些服务器优先"),
    "rcxLadderExceptCountries": MessageLookupByLibrary.simpleMessage("除这些国家外"),
    "rcxLadderFallThrough": MessageLookupByLibrary.simpleMessage("若都不可用"),
    "rcxLadderFits": m96,
    "rcxLadderInherited": MessageLookupByLibrary.simpleMessage(
      "来自行为——编辑任一步骤即可使用自己的顺序",
    ),
    "rcxLadderLastResortHint": MessageLookupByLibrary.simpleMessage(
      "最后手段步骤中的服务器，只有在其他所有步骤（包括其下方的步骤）都没有可用服务器时才会使用。",
    ),
    "rcxLadderLatency": m97,
    "rcxLadderLatencyUnder": MessageLookupByLibrary.simpleMessage("延迟低于（ms）"),
    "rcxLadderNameContains": MessageLookupByLibrary.simpleMessage("名称包含"),
    "rcxLadderNameHas": m98,
    "rcxLadderNot": m99,
    "rcxLadderOther": MessageLookupByLibrary.simpleMessage("其他条件"),
    "rcxLadderProvider": m100,
    "rcxLadderServersIn": MessageLookupByLibrary.simpleMessage("此步骤的服务器"),
    "rcxLadderStep": m101,
    "rcxLadderTag": m102,
    "rcxLadderTitle": MessageLookupByLibrary.simpleMessage("服务器顺序"),
    "rcxLadderUdp": MessageLookupByLibrary.simpleMessage("UDP"),
    "rcxLastResort": MessageLookupByLibrary.simpleMessage("最后手段"),
    "rcxLevel": MessageLookupByLibrary.simpleMessage("复杂度"),
    "rcxLevelAdvanced": MessageLookupByLibrary.simpleMessage("高级"),
    "rcxLevelSimple": MessageLookupByLibrary.simpleMessage("简单"),
    "rcxLine": m103,
    "rcxLintCheckUnused": m104,
    "rcxLintConsent": m105,
    "rcxLintGroupMissing": m106,
    "rcxLintPoolEmpty": m107,
    "rcxLintTagUnused": m108,
    "rcxLintTierEmpty": m109,
    "rcxLintTierUnreachable": m110,
    "rcxMainGroup": MessageLookupByLibrary.simpleMessage("其余流量"),
    "rcxMakeSmart": MessageLookupByLibrary.simpleMessage("启用脚本选择"),
    "rcxMakeSmartHint": MessageLookupByLibrary.simpleMessage(
      "所选行为决定此组如何选择服务器。",
    ),
    "rcxManageHint": MessageLookupByLibrary.simpleMessage(
      "在工具 → 高级配置 → 脚本组中管理行为。",
    ),
    "rcxMatchAdd": MessageLookupByLibrary.simpleMessage("添加条目"),
    "rcxMatchAllServices": MessageLookupByLibrary.simpleMessage("全部服务"),
    "rcxMatchCidr": MessageLookupByLibrary.simpleMessage("IP 段"),
    "rcxMatchCustom": MessageLookupByLibrary.simpleMessage("自定义"),
    "rcxMatchDomain": MessageLookupByLibrary.simpleMessage("域名"),
    "rcxMatchGeoip": MessageLookupByLibrary.simpleMessage("IP 分类"),
    "rcxMatchGeosite": MessageLookupByLibrary.simpleMessage("站点分类"),
    "rcxMatchHint": MessageLookupByLibrary.simpleMessage(
      "此路由额外匹配的域名、IP 段、应用或规则集。",
    ),
    "rcxMatchInvalid": MessageLookupByLibrary.simpleMessage("值无效"),
    "rcxMatchKeyword": MessageLookupByLibrary.simpleMessage("域名关键词"),
    "rcxMatchMore": m111,
    "rcxMatchNoResolve": MessageLookupByLibrary.simpleMessage("不解析域名"),
    "rcxMatchNone": MessageLookupByLibrary.simpleMessage("未选择流量"),
    "rcxMatchProcess": MessageLookupByLibrary.simpleMessage("应用"),
    "rcxMatchRuleSet": MessageLookupByLibrary.simpleMessage("规则集"),
    "rcxMatchServices": MessageLookupByLibrary.simpleMessage("服务"),
    "rcxMatchSuffix": MessageLookupByLibrary.simpleMessage("域名及子域名"),
    "rcxMatchType": MessageLookupByLibrary.simpleMessage("类型"),
    "rcxMatchTypeHint": MessageLookupByLibrary.simpleMessage("域名后缀也会覆盖所有子域名。"),
    "rcxMatchValue": MessageLookupByLibrary.simpleMessage("值"),
    "rcxMergeFailed": MessageLookupByLibrary.simpleMessage("无法合并更改"),
    "rcxMerged": MessageLookupByLibrary.simpleMessage("已合并更改"),
    "rcxMergedConflicts": m112,
    "rcxModeAuto": MessageLookupByLibrary.simpleMessage("自动"),
    "rcxModeAutoHint": MessageLookupByLibrary.simpleMessage(
      "按服务器顺序选择可用的最佳服务器，失效时自动切换。",
    ),
    "rcxModeBackToAuto": MessageLookupByLibrary.simpleMessage("将模式交还给场景"),
    "rcxModeByScenario": MessageLookupByLibrary.simpleMessage("此网络下的模式由场景决定"),
    "rcxModeIs": m113,
    "rcxModeKeep": MessageLookupByLibrary.simpleMessage("不更改"),
    "rcxModeManual": MessageLookupByLibrary.simpleMessage("手动"),
    "rcxModeManualHint": MessageLookupByLibrary.simpleMessage(
      "该组会继续使用你在代理页面选择的服务器。",
    ),
    "rcxModeManualNow": MessageLookupByLibrary.simpleMessage(
      "你已手动选择模式；场景会等待，直到你选择 “按场景”",
    ),
    "rcxModePinnedHint": m114,
    "rcxModeScenario": MessageLookupByLibrary.simpleMessage("按场景"),
    "rcxModeYours": MessageLookupByLibrary.simpleMessage("此网络下的模式由你决定"),
    "rcxNeedsConsent": MessageLookupByLibrary.simpleMessage("需要你的许可"),
    "rcxNetwork": m115,
    "rcxNewProfile": MessageLookupByLibrary.simpleMessage("新建行为"),
    "rcxNewScenario": MessageLookupByLibrary.simpleMessage("新建场景"),
    "rcxOnThisNetwork": MessageLookupByLibrary.simpleMessage("在此网络下"),
    "rcxOnly": m116,
    "rcxOpFail": MessageLookupByLibrary.simpleMessage("失败"),
    "rcxOpIn": MessageLookupByLibrary.simpleMessage("属于"),
    "rcxOpIs": MessageLookupByLibrary.simpleMessage("是"),
    "rcxOpIsNot": MessageLookupByLibrary.simpleMessage("不是"),
    "rcxOpMatches": MessageLookupByLibrary.simpleMessage("匹配"),
    "rcxOpOk": MessageLookupByLibrary.simpleMessage("成功"),
    "rcxOwnProfile": MessageLookupByLibrary.simpleMessage("按分组中的设置"),
    "rcxOwnProfileHint": MessageLookupByLibrary.simpleMessage("分组沿用其自身设置中的行为。"),
    "rcxPatternInvalid": MessageLookupByLibrary.simpleMessage("该模式不是有效的正则表达式"),
    "rcxPendingTier": m117,
    "rcxPinned": m118,
    "rcxPinnedLabel": MessageLookupByLibrary.simpleMessage("已固定"),
    "rcxPoolExclude": MessageLookupByLibrary.simpleMessage("排除服务器"),
    "rcxPoolInclude": MessageLookupByLibrary.simpleMessage("仅服务器"),
    "rcxProblemGroupEmpty": MessageLookupByLibrary.simpleMessage("该组没有服务器"),
    "rcxProblemGroupUnavailable": MessageLookupByLibrary.simpleMessage(
      "当前配置中此组不是选择器",
    ),
    "rcxProblemProfileInvalid": m119,
    "rcxProblemProfileMissing": m120,
    "rcxProblemStoreFailed": m121,
    "rcxProfile": MessageLookupByLibrary.simpleMessage("行为"),
    "rcxProfileDescriptionHint": MessageLookupByLibrary.simpleMessage("此行为的作用"),
    "rcxProfileName": MessageLookupByLibrary.simpleMessage("名称"),
    "rcxProgramMember": MessageLookupByLibrary.simpleMessage("成员"),
    "rcxReasonBest": MessageLookupByLibrary.simpleMessage("这是最佳服务器"),
    "rcxReasonBetterTier": m122,
    "rcxReasonChangeServer": m123,
    "rcxReasonChecking": MessageLookupByLibrary.simpleMessage("正在检测更优的候选"),
    "rcxReasonConfirming": MessageLookupByLibrary.simpleMessage(
      "更快的服务器需要再测量一次",
    ),
    "rcxReasonDwell": MessageLookupByLibrary.simpleMessage("刚刚切换过，下次切换前保持"),
    "rcxReasonFailover": m124,
    "rcxReasonFaster": m125,
    "rcxReasonFixed": m126,
    "rcxReasonFixedMissing": m127,
    "rcxReasonFlapLimit": m128,
    "rcxReasonHoldPinned": MessageLookupByLibrary.simpleMessage("保持已固定的服务器"),
    "rcxReasonIdle": m129,
    "rcxReasonInitial": MessageLookupByLibrary.simpleMessage("已选择最佳可用服务器"),
    "rcxReasonManual": MessageLookupByLibrary.simpleMessage("手动控制"),
    "rcxReasonNetworkChanged": MessageLookupByLibrary.simpleMessage("网络已变化"),
    "rcxReasonNetworkSuspect": MessageLookupByLibrary.simpleMessage(
      "网络似乎中断，不归咎于服务器",
    ),
    "rcxReasonNoAlternative": MessageLookupByLibrary.simpleMessage(
      "没有其他可切换的可用服务器",
    ),
    "rcxReasonOutOfPool": m130,
    "rcxReasonPaused": m131,
    "rcxReasonRouteInvalid": m132,
    "rcxReasonRouteNameTaken": m133,
    "rcxReasonRouteToMissing": m134,
    "rcxReasonSelectFailed": MessageLookupByLibrary.simpleMessage("无法选择该服务器"),
    "rcxReasonSplitOff": MessageLookupByLibrary.simpleMessage("直连网站恢复直连"),
    "rcxReasonSplitOn": MessageLookupByLibrary.simpleMessage("直连网站现在经由此组"),
    "rcxReasonStranded": MessageLookupByLibrary.simpleMessage(
      "没有可用服务器，保持当前服务器",
    ),
    "rcxReasonSwitchFixed": m135,
    "rcxReasonSwitchPinned": m136,
    "rcxReasonSwitchStranded": m137,
    "rcxReasonWorking": MessageLookupByLibrary.simpleMessage("可用，失效前保持"),
    "rcxRouteAdd": MessageLookupByLibrary.simpleMessage("添加路由"),
    "rcxRouteChoose": MessageLookupByLibrary.simpleMessage("选择"),
    "rcxRouteEdit": MessageLookupByLibrary.simpleMessage("编辑路由"),
    "rcxRouteGroup": MessageLookupByLibrary.simpleMessage("由路由创建"),
    "rcxRouteGroupHint": m138,
    "rcxRouteName": MessageLookupByLibrary.simpleMessage("名称"),
    "rcxRouteNameLong": MessageLookupByLibrary.simpleMessage("名称过长"),
    "rcxRouteNameReserved": MessageLookupByLibrary.simpleMessage("该名称为保留名称"),
    "rcxRouteNew": MessageLookupByLibrary.simpleMessage("新建路由"),
    "rcxRouteSendAutoHint": MessageLookupByLibrary.simpleMessage(
      "自动选择最佳的可用服务器。",
    ),
    "rcxRouteSendDirectHint": MessageLookupByLibrary.simpleMessage("此流量不经过代理。"),
    "rcxRouteSendFixed": MessageLookupByLibrary.simpleMessage("固定服务器"),
    "rcxRouteSendFixedHint": MessageLookupByLibrary.simpleMessage(
      "此流量始终经过所选服务器或分组。",
    ),
    "rcxRouteTarget": MessageLookupByLibrary.simpleMessage("服务器"),
    "rcxRouteWhere": MessageLookupByLibrary.simpleMessage("去向"),
    "rcxScenario": MessageLookupByLibrary.simpleMessage("场景"),
    "rcxScenarioDrives": m139,
    "rcxScenarioGroups": MessageLookupByLibrary.simpleMessage("分组"),
    "rcxScenarioKindsHint": MessageLookupByLibrary.simpleMessage(
      "通过直接诊断识别网络，然后为每种网络更改模式和分组。",
    ),
    "rcxScenarioMode": MessageLookupByLibrary.simpleMessage("连接模式"),
    "rcxScenarios": MessageLookupByLibrary.simpleMessage("场景"),
    "rcxScenariosHint": MessageLookupByLibrary.simpleMessage(
      "点按场景即可编辑。内置场景和提供商场景会以副本打开。",
    ),
    "rcxSendBest": MessageLookupByLibrary.simpleMessage("最佳服务器"),
    "rcxSendDirect": MessageLookupByLibrary.simpleMessage("直连"),
    "rcxServers": MessageLookupByLibrary.simpleMessage("服务器"),
    "rcxServersMatch": m140,
    "rcxServersPattern": MessageLookupByLibrary.simpleMessage("名称模式"),
    "rcxSmartGroups": MessageLookupByLibrary.simpleMessage("脚本组"),
    "rcxSourceBuiltin": MessageLookupByLibrary.simpleMessage("内置"),
    "rcxSourceChanged": MessageLookupByLibrary.simpleMessage("原始内容已更改"),
    "rcxSourceChanges": MessageLookupByLibrary.simpleMessage("更改内容"),
    "rcxSourceProvider": MessageLookupByLibrary.simpleMessage("来自服务商"),
    "rcxSourceUser": MessageLookupByLibrary.simpleMessage("我的"),
    "rcxStranded": MessageLookupByLibrary.simpleMessage("没有可用服务器时"),
    "rcxStrandedDirect": MessageLookupByLibrary.simpleMessage("直连"),
    "rcxStrandedHold": MessageLookupByLibrary.simpleMessage("保持当前"),
    "rcxStrategyAllServers": MessageLookupByLibrary.simpleMessage(
      "使用配置中的所有服务器",
    ),
    "rcxStrategyAuto": MessageLookupByLibrary.simpleMessage("自动选择服务器"),
    "rcxStrategyCoreUnavailable": MessageLookupByLibrary.simpleMessage(
      "策略不可用。该组可以使用标准行为。",
    ),
    "rcxStrategyEdit": MessageLookupByLibrary.simpleMessage("编辑策略"),
    "rcxStrategyHold": MessageLookupByLibrary.simpleMessage("保持使用可用服务器"),
    "rcxStrategyLines": MessageLookupByLibrary.simpleMessage(
      "在对应字段中逐行输入已有的服务器、组或提供商名称。",
    ),
    "rcxStrategyLowestLatency": MessageLookupByLibrary.simpleMessage(
      "优先选择实测延迟较低的服务器",
    ),
    "rcxStrategyNotApplied": MessageLookupByLibrary.simpleMessage("无法应用策略"),
    "rcxStrategyPreferNames": MessageLookupByLibrary.simpleMessage("优先选择名称包含"),
    "rcxStrategyProfileChanged": MessageLookupByLibrary.simpleMessage(
      "当前配置已更换。请重新打开编辑器以保存。",
    ),
    "rcxStrategyYaml": MessageLookupByLibrary.simpleMessage("编辑 YAML"),
    "rcxStudioCharacter": MessageLookupByLibrary.simpleMessage("特性"),
    "rcxStudioCharacterHint": MessageLookupByLibrary.simpleMessage(
      "切换指它多快转向更快的服务器；检测则是在准确性与电池消耗之间取舍。",
    ),
    "rcxStudioPreview": MessageLookupByLibrary.simpleMessage("当前会选择的服务器"),
    "rcxStudioPreviewHint": MessageLookupByLibrary.simpleMessage(
      "选择一个分组，查看此行为在其中会选择哪个服务器。",
    ),
    "rcxStudioRanking": MessageLookupByLibrary.simpleMessage("全部候选服务器"),
    "rcxStudioServersHint": MessageLookupByLibrary.simpleMessage(
      "不符合这些条件的服务器永远不会被选中。",
    ),
    "rcxSwitching": MessageLookupByLibrary.simpleMessage("切换"),
    "rcxTagName": MessageLookupByLibrary.simpleMessage("标签名称"),
    "rcxTagNameInvalid": MessageLookupByLibrary.simpleMessage(
      "仅限拉丁字母、数字、- 和 _，最多 24 个字符",
    ),
    "rcxTags": MessageLookupByLibrary.simpleMessage("标签"),
    "rcxTagsHint": MessageLookupByLibrary.simpleMessage(
      "标签为一组服务器命名一次，即可在偏好中以 tag(name) 的形式使用。",
    ),
    "rcxThirdParty": MessageLookupByLibrary.simpleMessage("第三方"),
    "rcxTierLabel": MessageLookupByLibrary.simpleMessage("标签"),
    "rcxTitle": MessageLookupByLibrary.simpleMessage("自动路由"),
    "rcxTurnOff": MessageLookupByLibrary.simpleMessage("移除脚本选择"),
    "rcxUntilCheck": m141,
    "rcxUntilConfirm": m142,
    "rcxUntilDwell": m143,
    "rcxUseCheck": m144,
    "rcxUseDiagnostic": m145,
    "rcxUseEcho": MessageLookupByLibrary.simpleMessage("出口国家检测"),
    "rcxWarnings": MessageLookupByLibrary.simpleMessage("警告"),
    "rcxWhy": MessageLookupByLibrary.simpleMessage("为何选择此服务器"),
    "rcxWouldDo": MessageLookupByLibrary.simpleMessage("默认行为"),
    "rcxWouldServers": m146,
    "rcxYaml": MessageLookupByLibrary.simpleMessage("YAML"),
    "recentBackup": MessageLookupByLibrary.simpleMessage("最近备份"),
    "recentRequests": MessageLookupByLibrary.simpleMessage("最近请求"),
    "recommendedIcons": MessageLookupByLibrary.simpleMessage("推荐"),
    "recordOnlyMetadata": MessageLookupByLibrary.simpleMessage(
      "此记录仅保存元数据，备份文件已随任务清理；恢复请使用原始备份文件。",
    ),
    "recordType": MessageLookupByLibrary.simpleMessage("记录类型"),
    "redirPort": MessageLookupByLibrary.simpleMessage("Redir端口"),
    "redo": MessageLookupByLibrary.simpleMessage("重做"),
    "refresh": MessageLookupByLibrary.simpleMessage("刷新"),
    "regex": MessageLookupByLibrary.simpleMessage("正则"),
    "releaseMemory": MessageLookupByLibrary.simpleMessage("释放内存"),
    "releaseMemoryFailed": MessageLookupByLibrary.simpleMessage("释放内存失败"),
    "remote": MessageLookupByLibrary.simpleMessage("远程"),
    "remoteDestination": MessageLookupByLibrary.simpleMessage("远程目标"),
    "remoteDnsResolve": MessageLookupByLibrary.simpleMessage("远程 DNS 解析"),
    "remove": MessageLookupByLibrary.simpleMessage("移除"),
    "rename": MessageLookupByLibrary.simpleMessage("重命名"),
    "replace": MessageLookupByLibrary.simpleMessage("替换"),
    "replaceAll": MessageLookupByLibrary.simpleMessage("全部替换"),
    "request": MessageLookupByLibrary.simpleMessage("请求"),
    "requestHeaders": MessageLookupByLibrary.simpleMessage("请求头"),
    "requests": MessageLookupByLibrary.simpleMessage("请求"),
    "requestsAndUpdates": MessageLookupByLibrary.simpleMessage("请求与更新"),
    "required": MessageLookupByLibrary.simpleMessage("必填"),
    "reset": MessageLookupByLibrary.simpleMessage("重置"),
    "resetPageChangesTip": MessageLookupByLibrary.simpleMessage(
      "当前页面存在更改，确定重置吗？",
    ),
    "resetTip": MessageLookupByLibrary.simpleMessage("确定要重置吗？"),
    "resourceUpdateInterval": MessageLookupByLibrary.simpleMessage("自动更新间隔"),
    "resourceUpdateIntervalTip": MessageLookupByLibrary.simpleMessage(
      "自动更新间隔必须大于0",
    ),
    "resources": MessageLookupByLibrary.simpleMessage("资源"),
    "respectRules": MessageLookupByLibrary.simpleMessage("遵守规则"),
    "respectRulesDesc": MessageLookupByLibrary.simpleMessage(
      "遵守规则使 DNS 连接遵守规则，需配置 Proxy Server Nameserver。",
    ),
    "responseCode": MessageLookupByLibrary.simpleMessage("响应码"),
    "restart": MessageLookupByLibrary.simpleMessage("重启"),
    "restartCoreTip": MessageLookupByLibrary.simpleMessage("您确定要重启核心吗？"),
    "restartPending": MessageLookupByLibrary.simpleMessage("有设置修改需要应用并重启 VPN"),
    "restartPendingCount": m147,
    "restartTag": MessageLookupByLibrary.simpleMessage("需重启 VPN"),
    "restore": MessageLookupByLibrary.simpleMessage("恢复"),
    "restoreAllData": MessageLookupByLibrary.simpleMessage("恢复所有数据"),
    "restoreBackup": MessageLookupByLibrary.simpleMessage("恢复备份"),
    "restoreBackupDesc": MessageLookupByLibrary.simpleMessage("从本地文件导入完整数据"),
    "restoreConfirmDesc": MessageLookupByLibrary.simpleMessage(
      "恢复会覆盖当前数据，且无法自动撤销。请确认已备份当前配置。",
    ),
    "restoreConfirmTitle": MessageLookupByLibrary.simpleMessage("确认恢复"),
    "restoreDefault": MessageLookupByLibrary.simpleMessage("恢复默认"),
    "restoreFullDesc": MessageLookupByLibrary.simpleMessage("从本地文件导入完整数据"),
    "restoreOnlyConfig": MessageLookupByLibrary.simpleMessage("仅恢复配置文件"),
    "restoreSettings": MessageLookupByLibrary.simpleMessage("恢复设置"),
    "restoreStrategy": MessageLookupByLibrary.simpleMessage("恢复策略"),
    "restoreStrategyCompatible": MessageLookupByLibrary.simpleMessage("兼容"),
    "restoreStrategyOverride": MessageLookupByLibrary.simpleMessage("覆盖"),
    "restoreSuccess": MessageLookupByLibrary.simpleMessage("恢复成功"),
    "result": MessageLookupByLibrary.simpleMessage("结果"),
    "retry": MessageLookupByLibrary.simpleMessage("重试"),
    "routeAddress": MessageLookupByLibrary.simpleMessage("路由地址"),
    "routeBoard": MessageLookupByLibrary.simpleMessage("路由"),
    "routeBoardDesc": MessageLookupByLibrary.simpleMessage("本机到目的地经过的节点"),
    "routeCarrier": MessageLookupByLibrary.simpleMessage("运营商"),
    "routeExcludeAddress": MessageLookupByLibrary.simpleMessage("排除路由地址"),
    "routeFrom": MessageLookupByLibrary.simpleMessage("本机"),
    "routeMapFlat": MessageLookupByLibrary.simpleMessage("平面地图"),
    "routeMapGlobe": MessageLookupByLibrary.simpleMessage("3D 地球"),
    "routeTo": MessageLookupByLibrary.simpleMessage("目的地"),
    "routeVia": MessageLookupByLibrary.simpleMessage("节点"),
    "routingMark": MessageLookupByLibrary.simpleMessage("路由标记"),
    "ru": MessageLookupByLibrary.simpleMessage("俄语"),
    "rule": MessageLookupByLibrary.simpleMessage("规则"),
    "ruleActionAndDesc": MessageLookupByLibrary.simpleMessage("逻辑规则 AND"),
    "ruleActionDomainDesc": MessageLookupByLibrary.simpleMessage("匹配完整域名"),
    "ruleActionDomainKeywordDesc": MessageLookupByLibrary.simpleMessage(
      "匹配域名关键字",
    ),
    "ruleActionDomainRegexDesc": MessageLookupByLibrary.simpleMessage(
      "使用域名正则表达式匹配",
    ),
    "ruleActionDomainSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "匹配域名后缀",
    ),
    "ruleActionDomainWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "通配符匹配，仅支持*和?通配符",
    ),
    "ruleActionDscpDesc": MessageLookupByLibrary.simpleMessage(
      "匹配DSCP标记（仅限 tproxy udp 入站）",
    ),
    "ruleActionDstPortDesc": MessageLookupByLibrary.simpleMessage("匹配请求目标端口范围"),
    "ruleActionGeoipDesc": MessageLookupByLibrary.simpleMessage("匹配 IP 所属国家代码"),
    "ruleActionGeositeDesc": MessageLookupByLibrary.simpleMessage(
      "匹配 Geosite 内的域名",
    ),
    "ruleActionInNameDesc": MessageLookupByLibrary.simpleMessage("匹配入站名称"),
    "ruleActionInPortDesc": MessageLookupByLibrary.simpleMessage("匹配入站端口"),
    "ruleActionInTypeDesc": MessageLookupByLibrary.simpleMessage("匹配入站类型"),
    "ruleActionInUserDesc": MessageLookupByLibrary.simpleMessage(
      "匹配入站用户名，支持使用 / 分隔多个用户名",
    ),
    "ruleActionIpAsnDesc": MessageLookupByLibrary.simpleMessage("匹配 IP 所属 ASN"),
    "ruleActionIpCidr6Desc": MessageLookupByLibrary.simpleMessage(
      "匹配 IP 地址范围，IP-CIDR6 只是一个别名",
    ),
    "ruleActionIpCidrDesc": MessageLookupByLibrary.simpleMessage("匹配 IP 地址范围"),
    "ruleActionIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "匹配 IP 后缀范围",
    ),
    "ruleActionMatchDesc": MessageLookupByLibrary.simpleMessage("匹配所有请求，无需条件"),
    "ruleActionNetworkDesc": MessageLookupByLibrary.simpleMessage("匹配TCP或者UDP"),
    "ruleActionNotDesc": MessageLookupByLibrary.simpleMessage("逻辑规则 NOT"),
    "ruleActionOrDesc": MessageLookupByLibrary.simpleMessage("逻辑规则 OR"),
    "ruleActionProcessNameDesc": MessageLookupByLibrary.simpleMessage(
      "使用进程匹配，在Android平台可以匹配包名",
    ),
    "ruleActionProcessNameRegexDesc": MessageLookupByLibrary.simpleMessage(
      "使用进程名称正则表达式匹配，在Android平台可以匹配包名",
    ),
    "ruleActionProcessNameWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "使用进程名称通配符匹配，仅支持*和?通配符",
    ),
    "ruleActionProcessPathDesc": MessageLookupByLibrary.simpleMessage(
      "使用完整进程路径匹配",
    ),
    "ruleActionProcessPathRegexDesc": MessageLookupByLibrary.simpleMessage(
      "使用进程路径正则表达式匹配",
    ),
    "ruleActionProcessPathWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "使用进程路径通配符匹配，仅支持*和?通配符",
    ),
    "ruleActionRematchNameDesc": MessageLookupByLibrary.simpleMessage(
      "匹配重匹配名称，多个名称用/分隔",
    ),
    "ruleActionRuleSetDesc": MessageLookupByLibrary.simpleMessage(
      "引用规则集合，需配置rule-providers",
    ),
    "ruleActionSrcGeoipDesc": MessageLookupByLibrary.simpleMessage(
      "匹配来源 IP 所属国家代码",
    ),
    "ruleActionSrcIpAsnDesc": MessageLookupByLibrary.simpleMessage(
      "匹配来源 IP 所属 ASN",
    ),
    "ruleActionSrcIpCidrDesc": MessageLookupByLibrary.simpleMessage(
      "匹配来源 IP 地址范围",
    ),
    "ruleActionSrcIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "匹配来源 IP 后缀范围",
    ),
    "ruleActionSrcPortDesc": MessageLookupByLibrary.simpleMessage("匹配请求来源端口范围"),
    "ruleActionSubRuleDesc": MessageLookupByLibrary.simpleMessage(
      "匹配至子规则，需要注意括号的使用",
    ),
    "ruleActionUidDesc": MessageLookupByLibrary.simpleMessage(
      "匹配 Linux USER ID",
    ),
    "ruleEmpty": MessageLookupByLibrary.simpleMessage("规则为空"),
    "ruleHitCount": m148,
    "ruleHitDetail": m149,
    "ruleHitShare": m150,
    "ruleHits": MessageLookupByLibrary.simpleMessage("规则命中"),
    "ruleListInvalid": MessageLookupByLibrary.simpleMessage(
      "规则必须是 YAML 列表，每项一条规则，例如 - DOMAIN,example.com,DIRECT",
    ),
    "rulePresetAdBlock": MessageLookupByLibrary.simpleMessage("广告过滤"),
    "rulePresetBittorrentDirect": MessageLookupByLibrary.simpleMessage(
      "BT 下载直连",
    ),
    "rulePresetBlockDot": MessageLookupByLibrary.simpleMessage(
      "屏蔽 DNS over TLS",
    ),
    "rulePresetBlockLoopback": MessageLookupByLibrary.simpleMessage("防止代理回环"),
    "rulePresetBlockQuic": MessageLookupByLibrary.simpleMessage("屏蔽 QUIC"),
    "rulePresetBlockStun": MessageLookupByLibrary.simpleMessage("屏蔽 STUN"),
    "rulePresetLanDirect": MessageLookupByLibrary.simpleMessage("局域网直连"),
    "rulePresetSystemServicesDirect": MessageLookupByLibrary.simpleMessage(
      "Apple 与 Microsoft 直连",
    ),
    "ruleProviders": MessageLookupByLibrary.simpleMessage("规则集"),
    "ruleSet": MessageLookupByLibrary.simpleMessage("规则集"),
    "ruleSetEmptyTip": MessageLookupByLibrary.simpleMessage("规则集中没有可用的条目"),
    "ruleSetInvalidTip": MessageLookupByLibrary.simpleMessage("无法读取该 mrs 文件"),
    "ruleSetMixedTip": MessageLookupByLibrary.simpleMessage(
      "规则集同时包含域名和 IP 段，无法判断类型",
    ),
    "ruleTarget": MessageLookupByLibrary.simpleMessage("规则目标"),
    "ruleTextInvalid": MessageLookupByLibrary.simpleMessage(
      "规则必须以受支持的类型开头，例如 DOMAIN,example.com,DIRECT",
    ),
    "rules": MessageLookupByLibrary.simpleMessage("规则"),
    "rulesCount": m151,
    "runTime": MessageLookupByLibrary.simpleMessage("运行时长"),
    "running": MessageLookupByLibrary.simpleMessage("运行中"),
    "runtimeConfig": MessageLookupByLibrary.simpleMessage("运行时配置"),
    "safeMode": MessageLookupByLibrary.simpleMessage("安全模式"),
    "safeModeAppTitle": m152,
    "saturation": MessageLookupByLibrary.simpleMessage("饱和度"),
    "save": MessageLookupByLibrary.simpleMessage("保存"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("是否保存更改？"),
    "script": MessageLookupByLibrary.simpleMessage("脚本"),
    "scriptModeDesc": MessageLookupByLibrary.simpleMessage("脚本模式，使用扩展脚本改写整个配置"),
    "scrollToSelected": MessageLookupByLibrary.simpleMessage("滚动到已选"),
    "search": MessageLookupByLibrary.simpleMessage("搜索"),
    "searchHint": MessageLookupByLibrary.simpleMessage("搜索页面、节点、工具与设置"),
    "seconds": MessageLookupByLibrary.simpleMessage("秒"),
    "secondsCount": m153,
    "secretKey": MessageLookupByLibrary.simpleMessage("密钥"),
    "sectionsInEffect": m154,
    "select": MessageLookupByLibrary.simpleMessage("选中"),
    "selectAll": MessageLookupByLibrary.simpleMessage("全选"),
    "selectRuleSet": MessageLookupByLibrary.simpleMessage("请选择规则集"),
    "selectSplitStrategy": MessageLookupByLibrary.simpleMessage("请选择分流策略"),
    "send": MessageLookupByLibrary.simpleMessage("发送"),
    "sendFromPhone": MessageLookupByLibrary.simpleMessage("从手机发送"),
    "sendFromPhoneConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "导入手机发来的链接？",
    ),
    "sendFromPhoneDesc": MessageLookupByLibrary.simpleMessage(
      "用手机扫码，把链接发到这台设备",
    ),
    "sendFromPhoneNoNetwork": MessageLookupByLibrary.simpleMessage(
      "这台设备没有连接局域网",
    ),
    "sendFromPhonePageHint": MessageLookupByLibrary.simpleMessage(
      "订阅链接或代理分享链接",
    ),
    "sendFromPhonePageSent": MessageLookupByLibrary.simpleMessage(
      "已发送，请在另一台设备上确认导入。",
    ),
    "sendFromPhonePageTitle": MessageLookupByLibrary.simpleMessage(
      "把链接发送到 Skyward",
    ),
    "sendFromPhonePermissionDenied": MessageLookupByLibrary.simpleMessage(
      "从手机接收链接需要「附近的设备」权限，Skyward 才能访问局域网。请在应用设置中开启。",
    ),
    "sendFromPhoneTip": MessageLookupByLibrary.simpleMessage(
      "用手机相机扫描二维码，在打开的页面里粘贴链接。两台设备需要连在同一个网络。",
    ),
    "server": MessageLookupByLibrary.simpleMessage("服务器"),
    "serverAddress": MessageLookupByLibrary.simpleMessage("服务器地址"),
    "serviceAbnormalCount": m155,
    "serviceAllAvailable": MessageLookupByLibrary.simpleMessage("全部可用"),
    "serviceAvailable": MessageLookupByLibrary.simpleMessage("可用"),
    "serviceBlocked": MessageLookupByLibrary.simpleMessage("已被封禁"),
    "serviceCheck": MessageLookupByLibrary.simpleMessage("检测"),
    "serviceCheckAll": MessageLookupByLibrary.simpleMessage("全部检测"),
    "serviceCheckedAt": m156,
    "serviceComingSoon": MessageLookupByLibrary.simpleMessage("即将上线"),
    "serviceDisallowedIsp": MessageLookupByLibrary.simpleMessage("不允许的 ISP"),
    "serviceFailed": MessageLookupByLibrary.simpleMessage("检测失败"),
    "serviceManage": MessageLookupByLibrary.simpleMessage("管理服务"),
    "serviceOriginalsOnly": MessageLookupByLibrary.simpleMessage("仅限自制内容"),
    "servicePending": MessageLookupByLibrary.simpleMessage("待检测"),
    "serviceRestricted": MessageLookupByLibrary.simpleMessage("访问受限"),
    "serviceShownOnDashboard": MessageLookupByLibrary.simpleMessage("显示在仪表盘"),
    "serviceStatus": MessageLookupByLibrary.simpleMessage("服务状态"),
    "serviceUnavailable": MessageLookupByLibrary.simpleMessage("不可用"),
    "serviceUnsupportedRegion": MessageLookupByLibrary.simpleMessage("地区不支持"),
    "settingEntries": MessageLookupByLibrary.simpleMessage("设置项"),
    "settings": MessageLookupByLibrary.simpleMessage("设置"),
    "settingsCount": m157,
    "shareLinkUnreadable": m158,
    "shareLinksInvalid": MessageLookupByLibrary.simpleMessage("无法从链接中读取代理"),
    "shareQrcodeTip": MessageLookupByLibrary.simpleMessage(
      "在另一台设备上用 Skyward 扫码即可导入此配置。",
    ),
    "show": MessageLookupByLibrary.simpleMessage("显示"),
    "showLess": MessageLookupByLibrary.simpleMessage("收起"),
    "showMore": MessageLookupByLibrary.simpleMessage("展开"),
    "showNotificationStopAction": MessageLookupByLibrary.simpleMessage(
      "通知栏显示停止按钮",
    ),
    "showPassword": MessageLookupByLibrary.simpleMessage("显示密码"),
    "sidebar": MessageLookupByLibrary.simpleMessage("侧边栏"),
    "sidebarBlurDesc": MessageLookupByLibrary.simpleMessage(
      "背景模糊会让侧边栏透出窗口后方的桌面。",
    ),
    "silentLaunch": MessageLookupByLibrary.simpleMessage("静默启动"),
    "silentLaunchDesc": MessageLookupByLibrary.simpleMessage("静默启动时不显示窗口。"),
    "singleAdd": MessageLookupByLibrary.simpleMessage("单条添加"),
    "singleImport": MessageLookupByLibrary.simpleMessage("单条导入"),
    "singleShareLinkOnly": MessageLookupByLibrary.simpleMessage(
      "这里只能填写一条链接，多条请在列表的快速编辑中填写",
    ),
    "singleValueTip": m159,
    "size": MessageLookupByLibrary.simpleMessage("尺寸"),
    "skipCertVerify": MessageLookupByLibrary.simpleMessage("跳过证书验证"),
    "skipDomain": MessageLookupByLibrary.simpleMessage("跳过域名"),
    "skipDomainDesc": MessageLookupByLibrary.simpleMessage("嗅探到跳过域名中的域名时不予采用。"),
    "skipDstAddress": MessageLookupByLibrary.simpleMessage("跳过目标地址"),
    "skipSrcAddress": MessageLookupByLibrary.simpleMessage("跳过来源地址"),
    "slide": MessageLookupByLibrary.simpleMessage("滑动"),
    "sliders": MessageLookupByLibrary.simpleMessage("滑块"),
    "sniffProtocols": MessageLookupByLibrary.simpleMessage("协议"),
    "sniffer": MessageLookupByLibrary.simpleMessage("域名嗅探"),
    "snifferStatusDesc": MessageLookupByLibrary.simpleMessage(
      "域名嗅探从 TLS、HTTP、QUIC 流量中识别域名，供规则匹配。",
    ),
    "socksPort": MessageLookupByLibrary.simpleMessage("Socks端口"),
    "softStyle": MessageLookupByLibrary.simpleMessage("柔和"),
    "sort": MessageLookupByLibrary.simpleMessage("排序"),
    "source": MessageLookupByLibrary.simpleMessage("来源"),
    "sourceIp": MessageLookupByLibrary.simpleMessage("源IP"),
    "specialProxy": MessageLookupByLibrary.simpleMessage("特殊代理"),
    "specialRules": MessageLookupByLibrary.simpleMessage("特殊规则"),
    "spectrum": MessageLookupByLibrary.simpleMessage("光谱"),
    "speedStatistics": MessageLookupByLibrary.simpleMessage("网速统计"),
    "speedTest": MessageLookupByLibrary.simpleMessage("连接测试"),
    "speedTestDownloading": MessageLookupByLibrary.simpleMessage("下载测速中"),
    "speedTestFailed": MessageLookupByLibrary.simpleMessage("测试失败"),
    "speedTestMbps": MessageLookupByLibrary.simpleMessage("Mbps"),
    "speedTestMs": MessageLookupByLibrary.simpleMessage("毫秒"),
    "speedTestPinging": MessageLookupByLibrary.simpleMessage("测量延迟中"),
    "speedTestProvider": MessageLookupByLibrary.simpleMessage("服务商"),
    "speedTestReady": MessageLookupByLibrary.simpleMessage("准备就绪"),
    "speedTestResult": MessageLookupByLibrary.simpleMessage("测试结果"),
    "speedTestRoute": MessageLookupByLibrary.simpleMessage("测试路由"),
    "speedTestStart": MessageLookupByLibrary.simpleMessage("开始测试"),
    "speedTestStop": MessageLookupByLibrary.simpleMessage("停止"),
    "speedTestSystemRoute": MessageLookupByLibrary.simpleMessage("系统路由"),
    "speedTestTesting": MessageLookupByLibrary.simpleMessage("测试中"),
    "speedTestUploading": MessageLookupByLibrary.simpleMessage("上传测速中"),
    "splitStrategy": MessageLookupByLibrary.simpleMessage("分流策略"),
    "splitStrategyNotEmpty": MessageLookupByLibrary.simpleMessage("分流策略不能为空"),
    "ssidsEmpty": MessageLookupByLibrary.simpleMessage("SSIDs为空"),
    "stackGvisorDesc": MessageLookupByLibrary.simpleMessage(
      "gVisor 用户态协议栈，功能与兼容性最完整，内存占用相对更高。切换后需重启 VPN 生效。",
    ),
    "stackMipsDesc": MessageLookupByLibrary.simpleMessage(
      "默认。sing-tun 自研的轻量用户态协议栈；四档中只有它支持 TCP 拥塞控制。切换后需重启 VPN 生效。",
    ),
    "stackMixedDesc": MessageLookupByLibrary.simpleMessage(
      "混合档：TCP 交给系统内核协议栈，UDP 交给 gVisor 用户态栈。切换后需重启 VPN 生效。",
    ),
    "stackMode": MessageLookupByLibrary.simpleMessage("栈模式"),
    "stackModeShortDesc": MessageLookupByLibrary.simpleMessage("网络栈实现，一般保持默认"),
    "stackSystemDesc": MessageLookupByLibrary.simpleMessage(
      "TCP 交给系统内核协议栈处理，UDP 由内核转发。切换后需重启 VPN 生效。",
    ),
    "stackTrace": MessageLookupByLibrary.simpleMessage("堆栈信息"),
    "standard": MessageLookupByLibrary.simpleMessage("标准"),
    "standardModeDesc": MessageLookupByLibrary.simpleMessage(
      "标准模式，在配置的基础上附加规则",
    ),
    "start": MessageLookupByLibrary.simpleMessage("启动"),
    "startBackup": MessageLookupByLibrary.simpleMessage("开始创建备份"),
    "startFromScratch": MessageLookupByLibrary.simpleMessage("从零开始"),
    "startVpn": MessageLookupByLibrary.simpleMessage("正在启动VPN…"),
    "startupAndBackground": MessageLookupByLibrary.simpleMessage("启动与后台"),
    "status": MessageLookupByLibrary.simpleMessage("状态"),
    "statusDesc": MessageLookupByLibrary.simpleMessage("关闭 DNS 后将使用系统 DNS。"),
    "stop": MessageLookupByLibrary.simpleMessage("暂停"),
    "stopVpn": MessageLookupByLibrary.simpleMessage("正在停止VPN…"),
    "storage": MessageLookupByLibrary.simpleMessage("存储"),
    "storageLocation": MessageLookupByLibrary.simpleMessage("存储位置"),
    "strategy": MessageLookupByLibrary.simpleMessage("策略"),
    "strictRoute": MessageLookupByLibrary.simpleMessage("严格路由"),
    "strictRouteDesc": MessageLookupByLibrary.simpleMessage(
      "严格路由防止 DNS 等流量绕过虚拟网卡，关闭 IPv6 时会阻断本机的 IPv6 连接。",
    ),
    "style": MessageLookupByLibrary.simpleMessage("风格"),
    "submit": MessageLookupByLibrary.simpleMessage("提交"),
    "subscriptionInfo": MessageLookupByLibrary.simpleMessage("订阅信息"),
    "sudoPasswordTitle": MessageLookupByLibrary.simpleMessage("输入 sudo 密码"),
    "suspended": MessageLookupByLibrary.simpleMessage("挂起中…"),
    "switchProfile": MessageLookupByLibrary.simpleMessage("切换配置"),
    "sync": MessageLookupByLibrary.simpleMessage("同步"),
    "system": MessageLookupByLibrary.simpleMessage("系统"),
    "systemApp": MessageLookupByLibrary.simpleMessage("系统应用"),
    "systemProxy": MessageLookupByLibrary.simpleMessage("系统代理"),
    "systemProxyDesc": MessageLookupByLibrary.simpleMessage("为系统设置 HTTP 代理"),
    "tab": MessageLookupByLibrary.simpleMessage("标签页"),
    "tabAnimation": MessageLookupByLibrary.simpleMessage("选项卡动画"),
    "takeoverScope": MessageLookupByLibrary.simpleMessage("接管范围"),
    "takeoverScopeAlways": MessageLookupByLibrary.simpleMessage("始终开启"),
    "takeoverScopeDesc": MessageLookupByLibrary.simpleMessage(
      "VPN 建立后由系统接管全部路由（0.0.0.0/0），不需要单独开关。",
    ),
    "tapIconToRetry": MessageLookupByLibrary.simpleMessage("点击图标重试"),
    "tapToAuthorize": MessageLookupByLibrary.simpleMessage("点击授权"),
    "target": MessageLookupByLibrary.simpleMessage("目标"),
    "tcpConcurrent": MessageLookupByLibrary.simpleMessage("TCP并发"),
    "temporary": MessageLookupByLibrary.simpleMessage("临时文件"),
    "testConnection": MessageLookupByLibrary.simpleMessage("测试连接"),
    "testInterval": MessageLookupByLibrary.simpleMessage("测试间隔"),
    "testUrl": MessageLookupByLibrary.simpleMessage("测速链接"),
    "testWhenUsed": MessageLookupByLibrary.simpleMessage("使用时测试"),
    "textScale": MessageLookupByLibrary.simpleMessage("文本缩放"),
    "textScalePreview": MessageLookupByLibrary.simpleMessage("应用内的文字将以这个大小显示"),
    "textSection": MessageLookupByLibrary.simpleMessage("文字"),
    "theme": MessageLookupByLibrary.simpleMessage("主题"),
    "themeColor": MessageLookupByLibrary.simpleMessage("主题色彩"),
    "themeMode": MessageLookupByLibrary.simpleMessage("主题模式"),
    "thisMonth": MessageLookupByLibrary.simpleMessage("本月"),
    "tight": MessageLookupByLibrary.simpleMessage("紧凑"),
    "time": MessageLookupByLibrary.simpleMessage("时间"),
    "timeout": MessageLookupByLibrary.simpleMessage("超时"),
    "tintedStyle": MessageLookupByLibrary.simpleMessage("氛围"),
    "tip": MessageLookupByLibrary.simpleMessage("提示"),
    "today": MessageLookupByLibrary.simpleMessage("今日"),
    "toggle": MessageLookupByLibrary.simpleMessage("切换"),
    "tolerance": MessageLookupByLibrary.simpleMessage("容差"),
    "toolEntries": MessageLookupByLibrary.simpleMessage("工具入口"),
    "tools": MessageLookupByLibrary.simpleMessage("更多"),
    "torch": MessageLookupByLibrary.simpleMessage("手电筒"),
    "total": MessageLookupByLibrary.simpleMessage("总计"),
    "totalDownload": MessageLookupByLibrary.simpleMessage("下载总量"),
    "totalTraffic": MessageLookupByLibrary.simpleMessage("总流量"),
    "totalUpload": MessageLookupByLibrary.simpleMessage("上传总量"),
    "totalUptime": MessageLookupByLibrary.simpleMessage("累计运行"),
    "tproxyPort": MessageLookupByLibrary.simpleMessage("Tproxy端口"),
    "traffic": MessageLookupByLibrary.simpleMessage("流量"),
    "trafficOverview": MessageLookupByLibrary.simpleMessage("流量概览"),
    "trafficPeak": m160,
    "trafficPeakDateLine": m161,
    "trafficPeakLine": m162,
    "trafficProcessing": MessageLookupByLibrary.simpleMessage("流量处理"),
    "trafficRanking": MessageLookupByLibrary.simpleMessage("流量排行"),
    "trafficTotal": m163,
    "trafficTrend": MessageLookupByLibrary.simpleMessage("流量趋势"),
    "trafficUsage": MessageLookupByLibrary.simpleMessage("流量统计"),
    "transport": MessageLookupByLibrary.simpleMessage("传输协议"),
    "transportHeaders": m164,
    "tun": MessageLookupByLibrary.simpleMessage("虚拟网卡"),
    "tunAuthorizationFailed": MessageLookupByLibrary.simpleMessage(
      "虚拟网卡授权失败，已关闭。",
    ),
    "tunDesc": MessageLookupByLibrary.simpleMessage("虚拟网卡仅在管理员模式生效。"),
    "tunGso": MessageLookupByLibrary.simpleMessage("TUN GSO"),
    "tunGsoDesc": MessageLookupByLibrary.simpleMessage("开启可提升网速，修改后需重启 VPN 生效"),
    "tunOverrideDesc": MessageLookupByLibrary.simpleMessage(
      "添加的项会覆写所有配置的虚拟网卡设置，未添加的项沿用配置自身的设置。自定义配置自己添加的项优先。",
    ),
    "tunRouteDesc": MessageLookupByLibrary.simpleMessage(
      "路由地址留空时接管全部流量；排除地址中的网段不进入虚拟网卡。",
    ),
    "turnOff": MessageLookupByLibrary.simpleMessage("关闭"),
    "turnOn": MessageLookupByLibrary.simpleMessage("开启"),
    "type": MessageLookupByLibrary.simpleMessage("类型"),
    "udpRelayMode": MessageLookupByLibrary.simpleMessage("UDP 中继模式"),
    "udpTimeout": MessageLookupByLibrary.simpleMessage("UDP 超时"),
    "udpTimeoutDesc": MessageLookupByLibrary.simpleMessage(
      "UDP 超时以秒为单位，仅在 gvisor、system 和 mixed 栈生效。",
    ),
    "ultra": MessageLookupByLibrary.simpleMessage("极致"),
    "unbind": MessageLookupByLibrary.simpleMessage("解除绑定"),
    "undo": MessageLookupByLibrary.simpleMessage("撤销"),
    "unifiedDelay": MessageLookupByLibrary.simpleMessage("统一延迟"),
    "unknown": MessageLookupByLibrary.simpleMessage("未知"),
    "unknownNetworkError": MessageLookupByLibrary.simpleMessage("未知网络错误"),
    "unmaximize": MessageLookupByLibrary.simpleMessage("向下还原"),
    "unnamed": MessageLookupByLibrary.simpleMessage("未命名"),
    "unpinWindow": MessageLookupByLibrary.simpleMessage("取消置顶"),
    "update": MessageLookupByLibrary.simpleMessage("更新"),
    "upload": MessageLookupByLibrary.simpleMessage("上传"),
    "uploadBackup": MessageLookupByLibrary.simpleMessage("上传备份"),
    "uploadBandwidth": MessageLookupByLibrary.simpleMessage("上行带宽"),
    "url": MessageLookupByLibrary.simpleMessage("URL"),
    "urlTip": m165,
    "usageDetails": MessageLookupByLibrary.simpleMessage("使用详情"),
    "usageStats": MessageLookupByLibrary.simpleMessage("使用统计"),
    "useHosts": MessageLookupByLibrary.simpleMessage("使用Hosts"),
    "useSystemHosts": MessageLookupByLibrary.simpleMessage("使用系统Hosts"),
    "usedShort": MessageLookupByLibrary.simpleMessage("已用"),
    "usedTraffic": MessageLookupByLibrary.simpleMessage("已用流量"),
    "userAgent": MessageLookupByLibrary.simpleMessage("用户代理"),
    "username": MessageLookupByLibrary.simpleMessage("用户名"),
    "value": MessageLookupByLibrary.simpleMessage("值"),
    "version": MessageLookupByLibrary.simpleMessage("版本"),
    "versionUpdate": MessageLookupByLibrary.simpleMessage("版本更新"),
    "versionUpdateChecking": MessageLookupByLibrary.simpleMessage("检查中…"),
    "versionUpdateDownloading": MessageLookupByLibrary.simpleMessage("下载中…"),
    "versionUpdateFailed": MessageLookupByLibrary.simpleMessage("检查失败"),
    "versionUpdateFound": MessageLookupByLibrary.simpleMessage("发现新版本"),
    "versionUpdateLatest": MessageLookupByLibrary.simpleMessage("已是最新"),
    "view": MessageLookupByLibrary.simpleMessage("查看"),
    "virtualIpv4": MessageLookupByLibrary.simpleMessage("虚拟 IPv4"),
    "vividStyle": MessageLookupByLibrary.simpleMessage("鲜明"),
    "vpnBehavior": MessageLookupByLibrary.simpleMessage("VPN 行为"),
    "vpnConfigChangeDetected": MessageLookupByLibrary.simpleMessage(
      "检测到VPN相关配置改动",
    ),
    "vpnEnableDesc": MessageLookupByLibrary.simpleMessage(
      "VPN 通过 VpnService 自动路由系统所有流量。",
    ),
    "webDAVConfiguration": MessageLookupByLibrary.simpleMessage("WebDAV配置"),
    "webdavBoundDesc": MessageLookupByLibrary.simpleMessage(
      "绑定后可手动上传备份、浏览远程文件并下载恢复。",
    ),
    "webdavBoundDescShort": MessageLookupByLibrary.simpleMessage(
      "已绑定，可手动上传与下载备份。",
    ),
    "webdavConnectFailed": MessageLookupByLibrary.simpleMessage("连接失败"),
    "webdavConnectFailedDesc": MessageLookupByLibrary.simpleMessage(
      "无法连接到服务器，请检查地址和网络后重试。",
    ),
    "webdavDesc": MessageLookupByLibrary.simpleMessage(
      "使用自己的 WebDAV 服务器存储备份文件，手动上传与下载",
    ),
    "webdavNotBound": MessageLookupByLibrary.simpleMessage("尚未绑定"),
    "webdavNotBoundDesc": MessageLookupByLibrary.simpleMessage(
      "绑定你自己的 WebDAV 服务器，即可手动上传备份、浏览远程文件并下载恢复。",
    ),
    "webrtcBlockedSafe": MessageLookupByLibrary.simpleMessage("最安全，部分通话可能失败"),
    "webrtcFollowRules": MessageLookupByLibrary.simpleMessage("不额外干预，按规则处理"),
    "webrtcGuard": MessageLookupByLibrary.simpleMessage("WebRTC"),
    "webrtcGuardBlock": MessageLookupByLibrary.simpleMessage("拦截"),
    "webrtcGuardDesc": MessageLookupByLibrary.simpleMessage(
      "网页与通话会通过 STUN 询问本机公网地址。拦截最安全，但点对点连接会退化为中继或失败；经代理会换成节点出口地址，需要节点支持 UDP；不处理则交给配置里的规则。",
    ),
    "webrtcGuardOff": MessageLookupByLibrary.simpleMessage("跟随规则"),
    "webrtcGuardProxy": MessageLookupByLibrary.simpleMessage("经代理"),
    "webrtcGuardShortDesc": MessageLookupByLibrary.simpleMessage(
      "控制浏览器是否能绕过代理暴露真实 IP",
    ),
    "webrtcLeakAdvice": MessageLookupByLibrary.simpleMessage(
      "默认「拦截」下看不到反射地址属于正常。要验证真实泄露，请先到「进阶配置 → 网络」把 WebRTC 临时改成「不处理」，检测后再切回。",
    ),
    "webrtcLeakExternal": MessageLookupByLibrary.simpleMessage(
      "在浏览器中验证 WebRTC",
    ),
    "webrtcLeakGuard": MessageLookupByLibrary.simpleMessage("防护模式"),
    "webrtcLeakGuardOffBad": MessageLookupByLibrary.simpleMessage(
      "当前为「不处理」，网页可读取本机公网地址",
    ),
    "webrtcLeakGuardProxyBad": MessageLookupByLibrary.simpleMessage(
      "经代理转发，需要节点支持 UDP",
    ),
    "webrtcLeakReflected": MessageLookupByLibrary.simpleMessage("反射地址"),
    "webrtcLeakStun": MessageLookupByLibrary.simpleMessage("STUN 探测"),
    "webrtcLeakStunBlocked": MessageLookupByLibrary.simpleMessage(
      "未收到 STUN 响应，拦截已生效",
    ),
    "webrtcLeakStunOpen": MessageLookupByLibrary.simpleMessage("STUN 服务器返回了响应"),
    "webrtcLeakStunSilent": MessageLookupByLibrary.simpleMessage(
      "未收到 STUN 响应，无法判断",
    ),
    "webrtcLeakStunUnresolved": MessageLookupByLibrary.simpleMessage(
      "无法解析 STUN 服务，网络不可用",
    ),
    "webrtcProxyUdp": MessageLookupByLibrary.simpleMessage("需节点支持 UDP"),
    "week": MessageLookupByLibrary.simpleMessage("周"),
    "weekOfYear": m166,
    "weeklyRange": m167,
    "whitelistMode": MessageLookupByLibrary.simpleMessage("白名单模式"),
    "writeToSystem": MessageLookupByLibrary.simpleMessage("写入系统"),
    "writeToSystemDesc": MessageLookupByLibrary.simpleMessage(
      "写入系统会同时设置系统时钟，Android 上不生效。",
    ),
    "yearsAgo": m168,
    "yearsAgoShort": m169,
    "yes": MessageLookupByLibrary.simpleMessage("是"),
    "zhCN": MessageLookupByLibrary.simpleMessage("中文简体"),
  };
}
