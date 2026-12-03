// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appLanguageTitle => '应用语言';

  @override
  String get appLanguageSystem => '跟随系统';

  @override
  String get appLanguageHint => '适用于应用内的文字，课程内容保持不变。';

  @override
  String get comingSoon => '即将推出';

  @override
  String get loading => '加载中…';

  @override
  String get loadFailedTitle => '无法加载内容';

  @override
  String get loadFailedSubtitle => '请检查网络连接后重试。';

  @override
  String get retry => '重试';

  @override
  String get emptyTitle => '暂无内容';

  @override
  String get emptySubtitle => '试试其他分类或刷新。';

  @override
  String get leave => '退出';

  @override
  String get stay => '留下';

  @override
  String get close => '关闭';

  @override
  String get back => '返回';

  @override
  String get exitGame => '退出游戏';

  @override
  String get vietnamFlag => '越南国旗';

  @override
  String get greetingNight => '晚安，';

  @override
  String get greetingMorning => '早上好，';

  @override
  String get greetingAfternoon => '下午好，';

  @override
  String get greetingEvening => '晚上好，';

  @override
  String get coachTitle => 'HIFIVE 陪你学';

  @override
  String coachReview(int n, int m) {
    return '有 $n 个单词等你复习，大约 $m 分钟就能完成！';
  }

  @override
  String coachReviewEvening(int n, int m) {
    return '今天结束前，把剩下的 $n 个单词复习完吧？只要 $m 分钟。';
  }

  @override
  String coachNewWords(int n) {
    return '今天一起学新单词吧？有 $n 个在等你。';
  }

  @override
  String get coachListen => '今天还没练听力，听一小段让耳朵习惯一下吧！';

  @override
  String get coachJournal => '今天写几句日记吧，我帮你批改。';

  @override
  String get coachJournalEvening => '一天快过去了，用几句话告诉我你今天过得怎么样？';

  @override
  String get coachCheckJournal => '你写好日记啦！让我看看有什么可以改进的。';

  @override
  String coachKeepStreak(int n) {
    return '你连续 $n 天的记录快断了！复习几个单词就能保住。';
  }

  @override
  String get coachAllDone => '太棒了！今天的单词、听力和日记都完成了。';

  @override
  String get coachRest => '很晚了，休息吧。明天继续！';

  @override
  String coachActionReview(int n) {
    return '复习 $n 个词';
  }

  @override
  String get coachActionLearn => '学新词';

  @override
  String get coachActionListen => '练听力';

  @override
  String get coachActionJournal => '写日记';

  @override
  String get coachActionCheck => '批改';

  @override
  String get coachActionStreak => '保住记录';

  @override
  String get coachLater => '稍后';

  @override
  String get coachTaskVocab => '单词';

  @override
  String get coachTaskListen => '听力';

  @override
  String get coachTaskJournal => '日记';

  @override
  String get homeModesTitle => '学习模式';

  @override
  String get homeModesSubtitle => '听、说、读、写和发音，AI 点评。';

  @override
  String get homeSuggestTitle => 'Hifive 推荐';

  @override
  String get homeSuggestSubtitle => '精选主题，助你学得更快。';

  @override
  String get topicSurprise => '给我惊喜';

  @override
  String get topicTravel => '旅行';

  @override
  String get topicBusiness => '商务';

  @override
  String get topicFood => '美食';

  @override
  String get topicShopping => '购物';

  @override
  String get topicHealth => '健康';

  @override
  String get topicSocial => '社交';

  @override
  String get topicLife => '生活';

  @override
  String get topicEntertainment => '娱乐';

  @override
  String get home101Body => '关于 Hifive 的一切，以及它如何帮助你高效学习。';

  @override
  String get openFlashcards => '打开单词卡';

  @override
  String get flashPromoTitle => '词汇\n单词卡';

  @override
  String get flashPromoBody => '保存新单词，用间隔重复\n复习，每天追踪\n学习进度。';

  @override
  String get sampleResilientMeaning => '坚韧';

  @override
  String get sampleAcquireMeaning => '获得';

  @override
  String get tryNow => '立即试试';

  @override
  String get flowTagline => '把字母拼成单词';

  @override
  String get modeGrammarBlurb => '用短句快速纠错。';

  @override
  String get modeWritingBlurb => '练习翻译与\n段落写作。';

  @override
  String get modeChatBlurb => '模拟各种\n真实场景。';

  @override
  String get explore => '探索';

  @override
  String get modeWritingTitle => '段落写作';

  @override
  String get modeGrammarTitle => '改错句';

  @override
  String get modeChatTitle => '对话';

  @override
  String get modeWritingCategory => '写作';

  @override
  String get modeGrammarCategory => '语法';

  @override
  String get modeChatCategory => '口语';

  @override
  String get modeWritingHeadline => '写出';

  @override
  String get modeGrammarHeadline => '完善';

  @override
  String get modeChatHeadline => '练习';

  @override
  String get modeWritingAccent => '你的故事';

  @override
  String get modeGrammarAccent => '语法';

  @override
  String get modeChatAccent => '对话';

  @override
  String get modeWritingAction => '开始';

  @override
  String get modeGrammarAction => '快速改错';

  @override
  String get modeChatAction => '开始聊天';

  @override
  String get menuInsight => '学习洞察';

  @override
  String get menuPlus => '升级 Hifive Plus';

  @override
  String get menuFlashcards => '学习单词卡';

  @override
  String get menuStreak => '我的连续打卡';

  @override
  String get menuGame => '单词游戏';

  @override
  String get streakLabel => '连续：';

  @override
  String streakDays(int count) {
    return '$count 天';
  }

  @override
  String get menu => '菜单';

  @override
  String get profileTitle => '个人资料';

  @override
  String get profileStudying => '正在学习';

  @override
  String get profileGeneral => '通用设置';

  @override
  String get profileEdit => '编辑资料';

  @override
  String get profileLessonSettings => '课程设置';

  @override
  String get profileVoice => '朗读声音';

  @override
  String get profileAppearance => '外观';

  @override
  String get profileNotifications => '通知';

  @override
  String get profileSubscription => '订阅方案';

  @override
  String get profileRedeem => '兑换优惠码';

  @override
  String get profileInvite => '邀请好友';

  @override
  String get profileRate => '为应用评分';

  @override
  String get profileOther => '其他';

  @override
  String get profileFeedback => '发送反馈';

  @override
  String get profileTerms => '服务条款';

  @override
  String get profilePrivacy => '隐私政策';

  @override
  String get notSignedIn => '你尚未登录。';

  @override
  String get signOutTitle => '退出登录？';

  @override
  String get signOutSynced => '学习数据已保存到你的账户，并会从这台设备上删除。';

  @override
  String get signOutLocal => '这台设备上的学习数据会保留。';

  @override
  String get signOut => '退出登录';

  @override
  String get cancel => '取消';

  @override
  String get syncUnfinishedTitle => '尚未同步完成';

  @override
  String get syncUnfinishedBody => '部分更改尚未保存到账户，退出后会丢失。仍要退出吗？';

  @override
  String get signOutAnyway => '仍然退出';

  @override
  String get cannotOpenHere => '这台设备暂时无法打开此项。';

  @override
  String get planFree => '免费';

  @override
  String get trialLine1 => '升级以获得更高额度';

  @override
  String get trialLine2 => '抢先体验新功能';

  @override
  String get trialLine3 => '解锁全部 AI 能力';

  @override
  String get trialTitle => '试用 Hifive Plus';

  @override
  String get upgrade => '升级';

  @override
  String get footerMotto => '每天进步一点点';

  @override
  String get footerCredit => '由 Anz 在越南设计与开发';

  @override
  String get redeemOffer => '兑换优惠';

  @override
  String get redeemCodeHint => '兑换码';

  @override
  String get redeemLocalNote => '此版本不连接 App Store，也无法兑换。';

  @override
  String get continueAction => '继续';

  @override
  String get optionalHint => '选填';

  @override
  String get send => '发送';

  @override
  String get reviewLocalNote => '此版本不会发送你的评价。';

  @override
  String get writeReview => '撰写评价';

  @override
  String get appCategoryEducation => '教育';

  @override
  String get tapToRate => '点按评分：';

  @override
  String get reviewTitleField => '标题';

  @override
  String get reviewBodyField => '评价';

  @override
  String get addNickname => '添加昵称';

  @override
  String get saveChanges => '保存更改';

  @override
  String get displayName => '显示名称';

  @override
  String get emailAddress => '电子邮箱';

  @override
  String get noEmail => '此账户没有邮箱';

  @override
  String get signedInWith => '登录方式';

  @override
  String get notSignedInShort => '未登录';

  @override
  String get connected => '已连接';

  @override
  String get dangerZone => '危险操作';

  @override
  String get deleteAccount => '删除账户';

  @override
  String get deleteAccountBody => '永久删除你的所有数据';

  @override
  String get countryUS => '美国';

  @override
  String get countryUK => '英国';

  @override
  String get countryAU => '澳大利亚';

  @override
  String get voiceHowTo => '如何设置朗读声音';

  @override
  String get voiceEngineBody => 'Hifive 使用 Apple 的神经音频技术，带来自然生动的聆听体验。';

  @override
  String get voiceModels => '声音模型';

  @override
  String get voiceNormal => '正常';

  @override
  String get voiceStep1Title => '打开“设置”';

  @override
  String get voiceStep1Body => '在 iPhone 主屏幕上打开“设置”应用。';

  @override
  String get voiceStep2Title => '进入“辅助功能”';

  @override
  String get voiceStep2Body => '在设置列表中找到并\n轻点“辅助功能”。';

  @override
  String get voiceStep3Title => '打开“朗读内容”';

  @override
  String get voiceStep3Body => '选择“朗读与说话”，再选择“声音”。';

  @override
  String get voiceStep4Title => '下载“高级”或“增强”声音';

  @override
  String get voiceStep4Body => '选择“英语”，挑选一个声音（例如 Ava、Tom），然后下载“高级”或“增强”版本。';

  @override
  String get voiceHelpIntro => '为获得最佳聆听体验，请在你的 iPhone 上下载 Apple 的高品质神经语音。';

  @override
  String get appearanceTitle => '外观';

  @override
  String get styleRegular => '常规';

  @override
  String get styleMono => '单色';

  @override
  String get styleMinimal => '极简';

  @override
  String get styleGlass => '玻璃';

  @override
  String get pushNotifications => '推送通知';

  @override
  String get notEnabledInSettings => '尚未在“设置”中开启';

  @override
  String get cannotOpenSettings => '无法打开“设置”。';

  @override
  String get settingsAction => '设置';

  @override
  String get smartReminders => '智能提醒';

  @override
  String get smartRemindersBody =>
      'hifive 会预先算出哪些词快忘了。到了提醒时间，有词要复习时会告诉你数量和大约需要的时间；没有的话，hifive 会建议你学几个新词。';

  @override
  String get lessonSettingsTitle => '课程设置';

  @override
  String get inputColor => '输入框颜色';

  @override
  String get hintSettings => '提示设置';

  @override
  String get alwaysShowHints => '始终显示提示';

  @override
  String get showHintsWithoutTap => '无需点按即可\n显示提示词';

  @override
  String get typeTranslation => '输入你的翻译…';

  @override
  String get chooseLevel => '选择级别';

  @override
  String get confirm => '确认';

  @override
  String get cefrBody => '欧洲语言共同参考框架（CEFR）将语言水平分为 6 个等级，从入门到精通。';

  @override
  String get levelAiNote => 'AI 会按你的水平生成文章，请选择最合适的级别。';

  @override
  String get yourLevel => '你的水平';

  @override
  String get noCourses => '暂无课程';

  @override
  String get comeBackLater => '请稍后再来。';

  @override
  String get studyLanguage => '学习语言';

  @override
  String get chooseStudyLanguage => '选择学习语言';

  @override
  String get studyLanguageBody => 'Hifive 目前支持多达 4 种语言，未来还会增加。';

  @override
  String get languagesSection => '语言';

  @override
  String get currentLevel => '当前水平';

  @override
  String get languageSoonTag => '即将推出';

  @override
  String get continueWithApple => '通过 Apple 继续';

  @override
  String get continueWithGoogle => '通过 Google 继续';

  @override
  String introPage(int index, int count) {
    return '介绍 $index/$count';
  }

  @override
  String get agreePrefix => '继续即表示你同意';

  @override
  String get agreeTerms => '服务条款';

  @override
  String get agreeAnd => '和';

  @override
  String get agreeSuffix => '。';

  @override
  String get cannotOpenTerms => '无法打开服务条款。';

  @override
  String get loadingYourData => '正在加载你的数据';

  @override
  String get loadingYourDataDetail => '正在把账户中的学习进度同步到这台设备。';

  @override
  String get signingIn => '正在登录';

  @override
  String get authWrongCredentials => '邮箱或密码不正确。';

  @override
  String get authEmailInUse => '该邮箱已注册，请直接登录。';

  @override
  String get authWeakPassword => '密码至少需要 6 个字符。';

  @override
  String get authInvalidEmail => '邮箱格式不正确。';

  @override
  String get authTooManyRequests => '尝试次数过多，请稍候再试。';

  @override
  String get authNetwork => '没有网络连接，请重试。';

  @override
  String get authUnavailable => '此登录方式尚未开启。';

  @override
  String get authUnknown => '登录失败，请重试。';

  @override
  String get sceneWritingTitle => '多写多练，\n逐句改正';

  @override
  String get sceneWritingBody => '用你在学的语言写作，每句话都能立刻得到反馈。';

  @override
  String get sceneChatTitle => '放心开口，\n不怕说错';

  @override
  String get sceneChatBody => '练习真实场景对话，错误会被温和地指出。';

  @override
  String get sceneWordsTitle => '新单词\n记得更久';

  @override
  String get sceneWordsBody => '单词卡会在你快要忘记时提醒你复习。';

  @override
  String get demoSourceLanguage => '中文';

  @override
  String get demoSourceSentence => '这个周末我们去海边吧！';

  @override
  String get demoYouWrote => '你写的';

  @override
  String get demoNatural => '自然 · 96';

  @override
  String get demoPastTense => '过去式：go → went';

  @override
  String get demoRememberMeaning => '记住';

  @override
  String get rateHard => '困难';

  @override
  String get rateOkay => '还行';

  @override
  String get rateEasy => '简单';

  @override
  String reviewInDays(int count) {
    return '$count 天后复习';
  }

  @override
  String preparingSavingProfile(String name) {
    return '正在保存 $name 的资料';
  }

  @override
  String preparingChoosingLessons(String level) {
    return '正在挑选 $level 级别的课程';
  }

  @override
  String get preparingSorting => '按你的目标进行安排';

  @override
  String get preparingDetail => '马上就好。';

  @override
  String get finish => '完成';

  @override
  String get continueStep => '继续';

  @override
  String stepOf(int step, int count) {
    return '第 $step 步，共 $count 步';
  }

  @override
  String get nameStepTitle => '你好！';

  @override
  String get nameStepAccent => '你叫什么名字？';

  @override
  String get nameStepBody => 'Hifive 会用这个名字称呼你，你可以在个人资料中修改。';

  @override
  String get yourName => '你的名字';

  @override
  String get levelLineA1 => '认识一些单词和问候语。';

  @override
  String get levelLineA2 => '能写关于自己的简单句子。';

  @override
  String get levelLineB1 => '能就熟悉的话题写短文。';

  @override
  String get levelLineB2 => '能较自然地表达观点并说明理由。';

  @override
  String get levelLineC1 => '能为学习和工作写出条理清晰的文字。';

  @override
  String get levelLineC2 => '接近母语者水平。';

  @override
  String get levelStepTitle => '你目前的';

  @override
  String get levelStepAccent => '水平是？';

  @override
  String get levelStepBody => '课程将从这个级别开始。不确定的话，就选低一级。';

  @override
  String get goalDaily => '日常交流';

  @override
  String get goalDailyBody => '日常聊天';

  @override
  String get goalTravel => '旅行';

  @override
  String get goalTravelBody => '问路、点餐';

  @override
  String get goalWork => '工作';

  @override
  String get goalWorkBody => '邮件、会议、演讲';

  @override
  String get goalExam => '考证';

  @override
  String get goalExamBody => 'IELTS、TOEIC、TOEFL';

  @override
  String get goalStudy => '留学';

  @override
  String get goalStudyBody => '听课、写论文';

  @override
  String get goalWriting => '提升写作';

  @override
  String get goalWritingBody => '表达清楚，少犯错';

  @override
  String get goalMedia => '影视与音乐';

  @override
  String get goalMediaBody => '不看字幕也能懂';

  @override
  String get goalFamily => '和家人一起';

  @override
  String get goalFamilyBody => '和孩子、家人一起学';

  @override
  String get goalStepTitle => '你学习';

  @override
  String get goalStepAccent => '是为了什么？';

  @override
  String goalPickUpTo(int max) {
    return '最多选择 $max 个目标。';
  }

  @override
  String goalPicked(int count, int max) {
    return '已选择 $count/$max 个目标。';
  }

  @override
  String get welcomeStepTitle => '欢迎来到';

  @override
  String get welcomeStepAccent => 'Hifive';

  @override
  String get welcomeStepBody => '每天通过写作、口语和复习单词来学外语。每次复习、每次专注，都让你的花园多一棵树。';

  @override
  String get practiceWriting => '段落写作';

  @override
  String get practiceWritingBody => '围绕你喜欢的主题逐句翻译和改写。';

  @override
  String get practiceGrammar => '改错句';

  @override
  String get practiceGrammarBody => '短句快速改错，弄懂错在哪里。';

  @override
  String get practiceChat => '对话';

  @override
  String get practiceChatBody => '在真实场景中进行角色扮演。';

  @override
  String get practiceCards => '单词卡';

  @override
  String get practiceCardsBody => '保存新单词，在快忘记时复习。';

  @override
  String get practiceGarden => '花园与专注';

  @override
  String get practiceGardenBody => '复习单词、专注计时，种出一棵棵树。';

  @override
  String get gardenStepTitle => '每天复习一点，';

  @override
  String get gardenStepAccent => '花园渐渐变绿';

  @override
  String get gardenStepBody =>
      '每复习一个新词或到期的词就是一滴水，每天最多 5 滴。在 3 个不同的日子浇水，花园里就长出一棵树。';

  @override
  String get gardenDemoCaps => '学习树成长中';

  @override
  String gardenDemoSpecies(String species) {
    return '$species · 更换';
  }

  @override
  String gardenDemoDay(int n) {
    return '第 $n 天';
  }

  @override
  String get gardenDemoNextDay => '今天已浇满 5 滴 · 进入第二天';

  @override
  String gardenDemoPlanted(String species) {
    return '花园里长出了一棵$species';
  }

  @override
  String get gardenDemoCollection => '来自越南和世界各地的 30 种树，坚持学习就能逐一解锁。';

  @override
  String get focusStepTitle => '放下手机，';

  @override
  String get focusStepAccent => '小树慢慢长大';

  @override
  String get focusStepBody =>
      '学习、写作或工作时设个计时。专注越久树长得越大；离开 Hifive 超过 30 秒，树就会枯萎。';

  @override
  String get focusDemoTry => '试一试';

  @override
  String get focusDemoLeave => '试试离开应用';

  @override
  String get focusDemoReturn => '回到 Hifive';

  @override
  String focusDemoWarnBody(int seconds) {
    return '请在 $seconds 秒内回到 Hifive，留住你的树。';
  }

  @override
  String get focusDemoAgain => '再试一次';

  @override
  String get focusFactShieldTitle => '自动屏蔽其他应用';

  @override
  String get focusFactShieldBody => '点开始后，让人分心的应用会被屏蔽到专注结束。';

  @override
  String get focusFactLockTitle => '锁屏不影响';

  @override
  String get focusFactLockBody => '只有打开其他应用才会让树枯萎。';

  @override
  String get preparingSeeding => '为第一棵学习树播种';

  @override
  String get tapForNextWay => '点按查看下一种学习方式';

  @override
  String get cardsStepTitle => '随时保存新单词，';

  @override
  String get cardsStepAccent => '在快忘记时复习';

  @override
  String get cardsStepBody => '边学边存单词，再用单词卡复习。点按卡片翻面，然后告诉 Hifive 你是否记住了。';

  @override
  String get posAdjective => '形容词';

  @override
  String get posNoun => '名词';

  @override
  String get posVerb => '动词';

  @override
  String get meaningCurious => '好奇的';

  @override
  String get meaningJourney => '旅程';

  @override
  String get meaningImprove => '改善';

  @override
  String get meaningBrave => '勇敢的';

  @override
  String get reviewTomorrow => '明天复习';

  @override
  String get tapToFlip => '点按翻面';

  @override
  String get tapToFlipCaps => '点按翻面';

  @override
  String listenTo(String word) {
    return '听“$word”';
  }

  @override
  String get notRemembered => '没记住';

  @override
  String get remembered => '记住了';

  @override
  String get demoWriteTitle => '写一个句子，';

  @override
  String get demoWriteAccent => '立刻获得反馈';

  @override
  String get demoWriteBody => 'Hifive 会为你写的每个句子打分，并告诉你更自然的说法。试着给下面的句子打分。';

  @override
  String get demoTranslateToEnglish => '翻译成英语';

  @override
  String get demoWriteSource => '我在岘港住了三年。';

  @override
  String get scoreIt => '打分';

  @override
  String get scored => '已打分';

  @override
  String get scoring => '正在打分';

  @override
  String get scoringEllipsis => '正在打分…';

  @override
  String get almostRight => '差不多对了';

  @override
  String get correctSentenceCaps => '正确句子';

  @override
  String get explanationCaps => '解释';

  @override
  String get demoWriteExplanation => '这件事始于过去并持续到现在，所以要用现在完成时。';

  @override
  String get demoGrammarTitle => '纠正语法错误';

  @override
  String get demoGrammarAccent => '逐句练习';

  @override
  String get demoGrammarBody => '短句加清晰讲解，让老错误不再重犯。为空格选出正确的词。';

  @override
  String get fillTheBlankCaps => '填空';

  @override
  String get correctExclaim => '正确！';

  @override
  String get notQuiteTryAgain => '不太对，再试一次';

  @override
  String get demoGrammarRule => '单数主语（she）用一般现在时，动词要加 -s 或 -es。';

  @override
  String get demoGrammarHint => '提示：“every day”表示习惯，主语是“she”。';

  @override
  String get demoChatPolite => '更礼貌的说法：“Could I have a coffee, please?”';

  @override
  String get demoChatTitle => '练习口语';

  @override
  String get demoChatAccent => '如同现实生活';

  @override
  String get demoChatBody => '在真实场景中练习口语。选择一句话来回答。';

  @override
  String get hint => '提示';

  @override
  String get noDecks => '还没有单词卡组';

  @override
  String get noDecksBody => '添加你的第一个词汇卡组。';

  @override
  String get addDeck => '添加卡组';

  @override
  String get newDeck => '新建卡组';

  @override
  String get topicNameCaps => '主题名称';

  @override
  String get topicNameHint => '太空、烹饪、旅行…';

  @override
  String get wordsUnit => '个单词';

  @override
  String get wordsToGenerateCaps => '生成单词数';

  @override
  String get topicSuggestCaps => '现成主题';

  @override
  String get deckFromTopic => '按主题选自词典';

  @override
  String get topicPeople => '人物';

  @override
  String get topicFeelings => '情感';

  @override
  String get topicWork => '工作';

  @override
  String get topicEducation => '教育';

  @override
  String get topicPlaces => '地点';

  @override
  String get topicHome => '家居';

  @override
  String get topicClothes => '服装';

  @override
  String get topicBody => '身体';

  @override
  String get topicSports => '体育';

  @override
  String get topicArts => '艺术';

  @override
  String get topicAnimals => '动物';

  @override
  String get topicNature => '自然';

  @override
  String get topicScience => '科学';

  @override
  String get topicTechnology => '科技';

  @override
  String get topicMoney => '金钱';

  @override
  String get topicPolitics => '政治';

  @override
  String get topicLaw => '法律';

  @override
  String get topicMilitary => '军事';

  @override
  String get topicReligion => '宗教';

  @override
  String get topicLanguage => '语言';

  @override
  String get topicTime => '时间';

  @override
  String get topicNumbers => '数字';

  @override
  String get generateDeck => '生成卡组';

  @override
  String get sortNewest => '最新';

  @override
  String get sortOldest => '最早';

  @override
  String get sortAZ => 'A-Z';

  @override
  String get filterAll => '全部';

  @override
  String get filters => '筛选';

  @override
  String get filterNotStudied => '未学习';

  @override
  String get filterLearning => '学习中';

  @override
  String get filterMastered => '已掌握';

  @override
  String get restartDeck => '从头再学';

  @override
  String get restartDeckTitle => '从头再学？';

  @override
  String get restartDeckBody => '要重置这个卡组的复习计划吗？';

  @override
  String get resetAction => '重置';

  @override
  String get deckOptions => '卡组选项';

  @override
  String get reviewAll => '全部复习';

  @override
  String reviewDue(int count) {
    return '复习（$count）';
  }

  @override
  String get searchCards => '搜索卡片';

  @override
  String get searchWordsHint => '搜索单词…';

  @override
  String get cancelEn => '取消';

  @override
  String get statNew => '新词';

  @override
  String get statLearning => '学习中';

  @override
  String get statReview => '复习';

  @override
  String get deckProgress => '卡组进度';

  @override
  String cardsCount(int count) {
    return '$count 张卡片';
  }

  @override
  String get pillNew => '新';

  @override
  String get pillLearning => '学习中';

  @override
  String get pillReview => '复习';

  @override
  String pronounceWord(String word) {
    return '朗读 $word';
  }

  @override
  String get pronounce => '朗读';

  @override
  String get example => '例句';

  @override
  String get excellent => '太棒了！';

  @override
  String get masteredMost => '你已经掌握了大部分卡片！';

  @override
  String get seen => '已看';

  @override
  String get known => '已掌握';

  @override
  String get relearn => '重学';

  @override
  String get rateAgain => '重来';

  @override
  String get rateHardCard => '困难';

  @override
  String get rateGood => '良好';

  @override
  String get rateEasyCard => '简单';

  @override
  String get closeReview => '结束复习';

  @override
  String get reviewOptions => '复习选项';

  @override
  String get smartLearning => '智能学习机制';

  @override
  String get swipeToRate => '滑动卡片，评估你记住的程度';

  @override
  String get gotItStart => '明白了，开始学习';

  @override
  String get autoPlay => '自动朗读';

  @override
  String get cardColor => '卡片颜色';

  @override
  String get guide => '使用说明';

  @override
  String get colorful => '彩色';

  @override
  String get monochrome => '单色';

  @override
  String get gameHowToTitle => 'Flow Letter 玩法';

  @override
  String get gameGoal => '目标';

  @override
  String get gameGoalBody => '把字母排列成正确的单词。';

  @override
  String get gameMove => '移动方式';

  @override
  String get gameMoveBody => '按住一个字母，拖到正确位置后松手。';

  @override
  String get gameDone => '完成';

  @override
  String get gameDoneBody => '拼对后会自动进入下一个单词。';

  @override
  String get tapToSee => '点按查看';

  @override
  String get chooseDeck => '选择词汇卡组';

  @override
  String wordsCount(int count) {
    return '$count 个单词';
  }

  @override
  String get flowGuideLabel => 'Flow Letter 说明';

  @override
  String get rotateForBetter => '横屏体验更佳';

  @override
  String get levelOne => '等级 1';

  @override
  String bestScore(int score) {
    return '最佳 $score';
  }

  @override
  String totalXp(int xp) {
    return '总 XP：$xp';
  }

  @override
  String get comboZero => '连击 x0';

  @override
  String gamesPlayed(int count) {
    return '已玩：$count 局';
  }

  @override
  String get startFirstSession => '开始第一局';

  @override
  String continueTitle(String title) {
    return '继续 $title';
  }

  @override
  String get play => '开始';

  @override
  String get difficulty => '难度';

  @override
  String get rotate => '旋转';

  @override
  String get difficultyEasy => '简单';

  @override
  String get difficultyMedium => '中等';

  @override
  String get difficultyHard => '困难';

  @override
  String get sound => '声音';

  @override
  String get hapticFeedback => '触感反馈';

  @override
  String get resumeLater => '你可以从 Flow Letter 页面继续。';

  @override
  String get progressLost => '当前进度将会丢失。';

  @override
  String get exitGameTitle => '退出游戏？';

  @override
  String levelCaps(int level) {
    return '等级 $level';
  }

  @override
  String get swipeToSeeLetters => '← 左右滑动查看字母 →';

  @override
  String get arrangeLetters => '排列字母';

  @override
  String firstLetter(String letter) {
    return '首字母：$letter';
  }

  @override
  String get skip => '跳过';

  @override
  String get completed => '完成！';

  @override
  String get points => '得分';

  @override
  String get accuracy => '正确率';

  @override
  String get combo => '连击';

  @override
  String get hintStat => '提示';

  @override
  String levelNumber(int level) {
    return '等级 $level';
  }

  @override
  String get backHome => '返回首页';

  @override
  String get daysCaps => '天';

  @override
  String monthSummary(int count, String month, int yearCount) {
    return '你在 $month 完成了 $count 次练习，今年共 $yearCount 次。';
  }

  @override
  String get mistakesPrefix => '本月你犯了';

  @override
  String mistakesCount(int count) {
    return '$count 个语法错误';
  }

  @override
  String get mistakesMiddle => '，主要集中在';

  @override
  String get mistakesTopic => '词汇';

  @override
  String get seeSuggestions => '查看改进建议';

  @override
  String get suggestionsTitle => '改进建议';

  @override
  String get madeByAi => '由 AI 生成';

  @override
  String get madeByAiBody => '这些统计和建议由 AI 根据你本月的学习汇总而成，内容可能不完全准确，请作为参考。';

  @override
  String get weekdaysMonFirst => '一,二,三,四,五,六,日';

  @override
  String get weekdaysSunFirst => '日,一,二,三,四,五,六';

  @override
  String get thisWeekActivity => '本周活动';

  @override
  String get withHifive => '与 Hifive 同行';

  @override
  String get withPrefix => '你已陪伴';

  @override
  String get withMiddle => '';

  @override
  String withDays(int days) {
    return '$days 天。';
  }

  @override
  String get thanksForJourney => '感谢一路同行！';

  @override
  String monthYearShort(int month, int year) {
    return '$year年$month月';
  }

  @override
  String get currentStreak => '当前连续天数';

  @override
  String updatedToday(String time) {
    return '今天 $time 更新';
  }

  @override
  String get unitWords => '词';

  @override
  String get vocabularyLearned => '学过的单词';

  @override
  String get unitHours => '小时';

  @override
  String get studyTime => '学习时长';

  @override
  String get unitSessions => '次';

  @override
  String get sessionsDone => '完成的练习';

  @override
  String get noMistakesMonth => '本月你没有任何语法错误，太棒了！';

  @override
  String get makingSuggestions => '正在生成建议…';

  @override
  String get suggestionsFailed => '无法生成建议';

  @override
  String get aiServiceDown => 'AI 服务出现问题，请重试。';

  @override
  String get streakTitle => '连续打卡';

  @override
  String get onFire => '火力全开';

  @override
  String get daysInARow => '连续天数';

  @override
  String get startStreakToday => '今天就开始连续学习吧！';

  @override
  String get keepHabit => '继续保持这个好习惯！';

  @override
  String get previousMonth => '上个月';

  @override
  String get nextMonth => '下个月';

  @override
  String studiedDays(int count) {
    return '已学习 $count 天';
  }

  @override
  String get currentCaps => '当前';

  @override
  String get longestCaps => '最长';

  @override
  String get sectionParagraph => '段落';

  @override
  String get sectionSentence => '句子';

  @override
  String get sectionChat => '对话';

  @override
  String get clearAll => '全部清除';

  @override
  String get clearHistoryTitle => '清除历史记录？';

  @override
  String get clearHistoryBody => '只会清除本应用中的结果，且无法撤销。';

  @override
  String get noReviewsYet => '还没有练习记录';

  @override
  String get noResultsFound => '没有找到结果';

  @override
  String get finishLessonToSave => '完成一节课即可保存你的进度。';

  @override
  String get tryAnotherKeyword => '试试其他关键词。';

  @override
  String get reviewSection => '复习';

  @override
  String sessionsCount(int count) {
    return '$count 次练习';
  }

  @override
  String get historyOptions => '历史选项';

  @override
  String get searchHistoryHint => '搜索标题、描述…';

  @override
  String get closeSearch => '关闭搜索';

  @override
  String get seeMore => '查看更多';

  @override
  String get helpTitle1 => '学习模式';

  @override
  String get helpTitle2 => 'hifive 里的 AI';

  @override
  String get helpTitle3 => '卡组与词典';

  @override
  String get helpTitle4 => '翻转卡片与间隔重复';

  @override
  String get helpTitle5 => '跟踪进度';

  @override
  String get helpTitle6 => '日记与句子合并';

  @override
  String get helpTitle7 => '单词游戏';

  @override
  String get helpBody1 =>
      '首页“学习模式”中的每张卡片都是一种经过验证的学习方法，针对学习者常遇到的一个难点。\n\n五张卡片\n\n• 听力：听懂播客和视频，并逐句听写，让耳朵习惯这门语言。\n• 跟读：先听母语者的声音，再跟着说，纠正发音和语调。\n• 口语练习：4-3-2 法，同一个话题分别用 4、3、2 分钟说三遍，说得更流利。\n• 阅读理解：SQ3R 法，带着目的阅读，再凭记忆总结，记得更久。\n• 合并句子：把几个短句合成一个更好的句子，让写出的句子更丰富。\n\n词汇\n\n• 单词用间隔重复来复习，包括翻转卡片和回想单词。详见“翻转卡片与间隔重复”。\n\n即将推出\n\n• 段落写作、语法和对话将在内容真正就绪后回到这里。';

  @override
  String get helpBody2 =>
      'AI 帮你知道接下来学什么，以及自己进步得怎样。AI 功能需要登录、联网，并且每天有次数限制。\n\n每日建议\n\n• 点首页的“让 AI 为你推荐”：hifive 会查看你今天的学习，建议下一步，并勾选当天的三项任务：单词、听力和日记。\n\nAI 点评\n\n• 日记：打分，指出错误并给出改法，再改写得更自然，每天 3 次。\n• 口语练习：根据三轮发言评价流利度、词汇和语法，并建议更好的说法，每天 3 次。\n• 句子合并：批改你合并的句子并给出其他写法，每天 30 次。与参考答案一致的句子直接在手机上判定。\n• 阅读理解：把你的总结与原文对比，指出遗漏的要点和记错的地方，每天 10 次。\n\n生成卡组\n\n• 生成卡组：输入一个话题，AI 选词，释义来自 hifive 的词典。详见“卡组与词典”。\n\n次数用完或没有网络时\n\n• 你仍然可以继续学习：句子合并会显示参考答案，阅读理解会显示原文供你自己对照。';

  @override
  String get helpBody3 =>
      '要学的单词来自很多地方，而且无论一个词在多少个卡组里，它都只有一份记忆。\n\n查词\n\n• 在首页的搜索栏输入，即可查 hifive 的英越词典。词典存在手机上，没有网络也能查。\n• 打开一个词，可以看到释义、解释、例句和同义词（登录后），再保存到已保存的单词。\n• 扫描文字：拍摄或选择一张有文字的照片，点一个词即可查询并保存，或点“翻译整句”查看整句的越南语意思。\n\n生成卡组\n\n• 选一个推荐话题，比如美食或旅行：卡组会直接用手机上的词典按你的水平生成。\n• 生成卡组：输入任意话题，AI 选出合适的词，释义来自词典。\n• 也可以手动加词、编辑、删除，或与朋友分享卡组。';

  @override
  String get helpBody4 =>
      'hifive 使用间隔重复（FSRS 算法）：每个词都会在你快要忘记时回来。\n\n今日复习\n\n• 首页的单词复习卡汇集当天到期的词和新词。每天的新词数量可以在个人资料中修改。\n• 点一下翻转卡片看释义，点喇叭听发音。\n• 用按钮或滑动给记忆程度打分：左滑是重来，下滑是困难，上滑是良好，右滑是简单。每个按钮下方显示这个词何时回来。\n• 间隔一天或以上的词，会在当天凌晨 4 点到期。\n\n回想单词\n\n• 在单词记忆中，“回想单词”显示释义，由你输入单词。它比翻卡更难，所以记得更牢；需要时点提示，逐个显示字母。\n\n提醒\n\n• 打开每日复习提醒，在你选定的时间收到通知。\n• 锁屏单词：每天十个单词显示在锁屏上，点一下即可打开。';

  @override
  String get helpBody5 =>
      '回顾走过的路，能帮你保持节奏。\n\n• 我的连续打卡：连续学习的天数，以及学习过的日子的日历。复习单词、听一分钟、朗读、跟读、口语练习、句子合并或阅读理解都算。\n• 学习洞察：已学单词数、学习时间、听力分钟数、游戏局数和专注分钟数。\n• 单词记忆：各记忆程度的单词数、未来 7 天的复习安排和难词。\n• 排行榜：本周或本月的学习时间和专注分钟数，可看全应用，也可看你的小组或班级。';

  @override
  String get helpBody6 =>
      '每天写一点，是用上所学单词最快的方法。\n\n日记\n\n• 菜单 → 日记：每天一页，并附有写作提示。输入时自动保存，没有网络也可以。\n• 点“批改”，让 AI 打分、指出错误并给出改法，再改写得更自然。\n• 如果需要，可以打开晚间写日记提醒。\n\n句子合并\n\n• 学习模式 → 合并句子：用连接词、关系从句或分词短语，把两三个短句合成一句。\n• 每组都会记录你的最高分；想做几遍都可以。';

  @override
  String get helpBody7 =>
      '轻松复习单词，同样计入你的记忆。\n\n• Flow Letter：根据释义，把打乱的字母排成正确的单词。\n• 选词：看越南语释义，从四个选项中选出正确的词。\n• 对于已到期的词，你的回答就算一次复习。未到期的词只是额外练习，复习安排不变。\n• 需要时点提示：Flow Letter 显示首字母，选词显示一个带空格的例句。';

  @override
  String get privacyAiCoach => 'AI 教练';

  @override
  String get privacyAiCoachBody =>
      'Hifive 会将你的学习数据同步到私有数据库，方便你随时随地访问。使用 AI 教练时，系统会安全地处理请求以提供建议，绝不会将这些数据分享或保存用于其他目的。';

  @override
  String get privacyCollectTitle => '1. 我们收集的信息';

  @override
  String get privacyCollectBody =>
      '我们收集信息是为了向所有用户提供更好的服务，包括：\n• 个人数据：注册时，我们可能会收集你的姓名、邮箱地址和头像。\n• 使用数据：我们会收集服务的访问和使用方式，例如设备类型、操作系统版本以及在各页面停留的时间。';

  @override
  String get privacyUseTitle => '2. 我们如何使用你的信息';

  @override
  String get privacyUseBody =>
      '我们将收集的数据用于多种目的：\n• 提供并维护我们的服务\n• 通知你服务的变更\n• 在你选择时让你参与互动功能\n• 提供客户支持\n• 收集分析或有价值的信息，以改进我们的服务';

  @override
  String get privacyKeepTitle => '3. 数据保留';

  @override
  String get privacyKeepBody =>
      'Hifive 只会在本隐私政策所述目的所需的期限内保留你的个人数据。我们会在遵守法律义务、解决纠纷以及执行法律协议和政策所需的范围内保留和使用你的个人数据。';

  @override
  String get privacySecurityTitle => '4. 你的数据安全';

  @override
  String get privacySecurityBody =>
      '你的数据安全对我们非常重要，但请记住，任何互联网传输或电子存储方式都不是百分之百安全的。尽管我们会尽力采用商业上可接受的方式保护你的个人数据，但无法保证其绝对安全。';

  @override
  String get privacyChildrenTitle => '5. 儿童隐私';

  @override
  String get privacyChildrenBody =>
      '我们的服务不面向 13 岁以下的任何人。我们不会有意收集 13 岁以下人士的个人身份信息。如果你是家长或监护人，并得知你的孩子向我们提供了个人数据，请与我们联系。';

  @override
  String get privacyHeadline1 => '了解你需要什么，';

  @override
  String get privacyHeadline2 => '而不是你是谁';

  @override
  String get privacyUpdated => '最后更新：2026 年 1 月 7 日';

  @override
  String get privacyIntro =>
      '你的隐私是我们的首要任务。我们的业务依靠你的支持（订阅），而不是你的数据。你的信息安全地存储在我们的加密数据库中。我们绝不会与任何第三方分享你的个人数据或你与 AI 使用的内容，也不会用它们训练公共 AI 模型。';

  @override
  String get done => '完成';

  @override
  String get plusNoTransaction => '此版本不支持购买或订阅。';

  @override
  String get plusYearlyNote => '免费试用 7 天，之后按每年 349,000₫ 自动续订，可随时取消。';

  @override
  String get plusMonthlyNote => '免费试用 3 天，之后按每月 49,000₫ 自动续订，可随时取消。';

  @override
  String get plusTitle => '升级 Hifive+';

  @override
  String get plusYearlyCta => '试用 7 天 • 之后 349,000₫/年';

  @override
  String get plusMonthlyCta => '试用 3 天 • 之后 49,000₫/月';

  @override
  String get planYearly => '按年';

  @override
  String get planYearlyPerMonth => '₫29,083 / 月';

  @override
  String get perYear => ' / 年';

  @override
  String get planYearlyTrial => '7 天免费，之后\n349,000₫';

  @override
  String get save40 => '省 40%';

  @override
  String get planMonthly => '按月';

  @override
  String get planMonthlyPerMonth => '₫49,000 / 月';

  @override
  String get perMonth => ' / 月';

  @override
  String get planMonthlyTrial => '3 天免费，之后 49,000₫';

  @override
  String get priceYearly => '349,000₫';

  @override
  String get priceMonthly => '49,000₫';

  @override
  String get plusPerksTitle => 'Hifive Plus 专属权益';

  @override
  String get plusPerksBody => '解锁全部高级功能，让学外语更高效、更快速、更有趣。';

  @override
  String get plusRenewalNote => '购买后，你可以在 iTunes 与 App Store 账户设置中管理并关闭自动续订。';

  @override
  String get cannotOpenTermsPage => '无法打开条款页面。';

  @override
  String get privacyShort => '隐私';

  @override
  String get restore => '恢复购买';

  @override
  String get perkLimitsTitle => '更高额度';

  @override
  String get perkLimitsBody => '每天的 AI 使用额度高于免费方案，按你自己的方式学习词汇、语法和对话。';

  @override
  String get perkDecksTitle => '扩展单词卡库';

  @override
  String get perkDecksBody => '创建和管理超大量的词汇卡组，用根据你的进度个性化的单词卡聪明学习。';

  @override
  String get perkChatTitle => '更多 AI 对话';

  @override
  String get perkChatBody => '以更高额度练习真实对话，获得详细反馈，快速提升交流能力。';

  @override
  String get perkInfiniteTitle => '无限模式';

  @override
  String get perkInfiniteBody => '使用难度逐步提升的进阶句子练习模式，挑战自我，争取最高分。';

  @override
  String get perkEarlyTitle => '抢先体验新功能';

  @override
  String get perkEarlyBody => '抢先体验最新功能和独家内容。';

  @override
  String get perkLanguagesTitle => '全部语言';

  @override
  String get perkLanguagesBody => '解锁所有支持的语言，用一个账户学习任何你想学的语言。';

  @override
  String get comingSoonLower => '即将推出';

  @override
  String get heroSlide1Top => 'hifive';

  @override
  String get heroSlide1Bottom => 'plus';

  @override
  String get heroSlide1Body => '以更高额度解锁全部高级 AI 功能。';

  @override
  String get heroSlide2Top => '更高';

  @override
  String get heroSlide2Bottom => '额度';

  @override
  String get heroSlide2Body => 'AI 使用额度高于免费方案，制作单词卡并学习任何主题。';

  @override
  String get heroSlide3Top => '攻克';

  @override
  String get heroSlide3Bottom => '外语';

  @override
  String get heroSlide3Body => '借助 AI 即时纠正语法和翻译，让你随时自信交流。';

  @override
  String get more => '更多';

  @override
  String get accuracyLabel => '正确率';

  @override
  String get timeLabel => '用时';

  @override
  String get correctAnswers => '答对';

  @override
  String get originalTextCaps => '原文';

  @override
  String get yourAnswerCaps => '你的回答';

  @override
  String get redoExercise => '重做练习';

  @override
  String get excellentEn => '太棒了！';

  @override
  String get keepGoing => '继续加油！';

  @override
  String get masteredLesson => '你已掌握这节课';

  @override
  String get everySessionStep => '每一次学习都是一次进步。';

  @override
  String get timeEn => '用时';

  @override
  String get correctEn => '答对';

  @override
  String get newStreakStarted => '新的连续打卡开始了！';

  @override
  String get greatStart => '很棒的开始，记得每天坚持学习！';

  @override
  String get levelA1Title => 'A1 - 入门';

  @override
  String get levelA2Title => 'A2 - 初级';

  @override
  String get levelB1Title => 'B1 - 中级';

  @override
  String get levelB2Title => 'B2 - 中高级';

  @override
  String get levelC1Title => 'C1 - 高级';

  @override
  String get levelC2Title => 'C2 - 精通';

  @override
  String get levelA1Body => '能用熟悉的词汇改写和补全很短的句子，适合练习基础句型和简单表达。';

  @override
  String get levelA2Body => '能就熟悉话题写出并修改简单句子，开始把短句连成段落，减少基础语法错误。';

  @override
  String get levelB1Body => '能就熟悉话题写出条理清楚的段落，表达经历、计划和简短观点，适合练习扩展句子和衔接观点。';

  @override
  String get levelB2Body => '能写出较自然、结构清晰的句子和段落，更详细地表达观点和论证，适合练习改述和提升语法掌控。';

  @override
  String get levelC1Body => '能为学术、工作和个人等多种目的写出连贯灵活的文字，并根据语境选择合适的用词和句式。';

  @override
  String get levelC2Body => '能准确、细腻、自然地写作，接近精通者水平，清楚表达复杂观点并很好地把握语言分寸。';

  @override
  String get levelInfoTitle => '级别说明';

  @override
  String get changeLevelInSettings => '你可以在设置中更改级别';

  @override
  String get currentLabel => '当前';

  @override
  String get noCategories => '暂无分类';

  @override
  String get createModeCaps => '生成模式';

  @override
  String get categoriesCaps => '分类';

  @override
  String get yourTopicsCaps => '你的主题';

  @override
  String get relatedTopicsCaps => '相关主题';

  @override
  String topicsCount(int count) {
    return '$count 个主题';
  }

  @override
  String get noTopics => '暂无主题';

  @override
  String get noTopicsBody => '试试其他分类，或用 AI 生成主题。';

  @override
  String get questionsShort => '题';

  @override
  String get setsShort => '组';

  @override
  String get lessonsTitle => '课程';

  @override
  String get collectionCaps => '合集';

  @override
  String get noLessons => '暂无课程';

  @override
  String get noLessonsBody => '这个主题还没有练习组。';

  @override
  String get levelCapsLabel => '级别';

  @override
  String get createScenarioQ => '创建场景？';

  @override
  String get topicNotListed => '列表里没有你要的主题？';

  @override
  String get roleplayAnything => '与 AI 扮演任何场景';

  @override
  String get customGrammar => '生成自定义语法练习';

  @override
  String get createCustom => '自定义生成';

  @override
  String get pronounceTooltip => '朗读';

  @override
  String get saveWord => '保存单词';

  @override
  String savedWord(String word) {
    return '已保存 $word';
  }

  @override
  String get refresh => '刷新';

  @override
  String get endlessMode => '无尽模式';

  @override
  String get endlessBody => '学习永不停歇';

  @override
  String get leaveExerciseTitle => '退出练习？';

  @override
  String get leaveExerciseBody => '你还没完成练习。现在退出，进度将不会保存。';

  @override
  String get aiHint => 'AI 提示';

  @override
  String get analysingDraft => '正在分析草稿…';

  @override
  String get backgroundColor => '背景颜色';

  @override
  String get lessonDictionary => '本课词典';

  @override
  String get doneVi => '完成';

  @override
  String get hideHints => '隐藏提示';

  @override
  String get showHints => '显示提示';

  @override
  String get feedbackNoted => '已记录本次学习的评价';

  @override
  String get leaveExercise => '退出练习';

  @override
  String get lessonOptions => '课程选项';

  @override
  String get typeAnswer => '输入你的回答…';

  @override
  String get previousSentence => '上一句';

  @override
  String get hiddenHint => '隐藏的提示';

  @override
  String get like => '喜欢';

  @override
  String get dislike => '不喜欢';

  @override
  String get next => '下一个';

  @override
  String sentencesList(String list) {
    return '第 $list 句';
  }

  @override
  String saveItem(String word) {
    return '保存 $word';
  }

  @override
  String get excellentShort => '太棒了';

  @override
  String get fixCaps => '改错';

  @override
  String get tapWordToLookUp => '点按单词查询';

  @override
  String get keyImprovementsCaps => '重点改进';

  @override
  String get tipsCaps => '技巧';

  @override
  String get tipKeepMeaning => '保持原句的意思和时态。';

  @override
  String get tipSubjectVerb => '核对主语和动词。';

  @override
  String get tipTapReference => '点按参考句中的单词查看释义。';

  @override
  String get seeAiAnalysisBody => '查看 AI 对你回答的详细分析。';

  @override
  String get seeAiAnalysis => '查看 AI 分析';

  @override
  String get editEn => '编辑';

  @override
  String get editVi => '修改';

  @override
  String get nextSentence => '下一句';

  @override
  String get nextEn => '下一个';

  @override
  String get nextVi => '下一个';

  @override
  String get helpful => '有帮助';

  @override
  String get notHelpful => '没帮助';

  @override
  String get gradingFailed => '无法评分';

  @override
  String get gradingFailedBody => '网络或 AI 服务出现问题。';

  @override
  String get grading => '正在评分…';

  @override
  String get fixCapsStar => '✦  改错';

  @override
  String get gradeCorrect => '正确';

  @override
  String get gradeNear => '接近';

  @override
  String get gradeIncorrect => '不正确';

  @override
  String get leaveChatTitle => '退出对话？';

  @override
  String get leaveChatBody => '你还没完成对话。现在退出，本次进度将不会保存。';

  @override
  String get leaveChat => '退出对话';

  @override
  String get freeChat => '自由对话';

  @override
  String get scriptMode => '剧本模式';

  @override
  String toneLabel(String tone) {
    return '语气：$tone';
  }

  @override
  String sayThis(String prompt) {
    return '请说：$prompt';
  }

  @override
  String get answerFreelyEnglish => '用英语自由回答';

  @override
  String get sendAction => '发送';

  @override
  String get listenToLine => '听这句话';

  @override
  String get hideTranslation => '隐藏翻译';

  @override
  String get showTranslation => '查看翻译';

  @override
  String hintWith(String answer) {
    return '提示：$answer';
  }

  @override
  String get sendFailed => '无法发送回答。';

  @override
  String get customCaps => '自定义';

  @override
  String get practiceFailed => '无法生成练习，请重试。';

  @override
  String get noSuggestions => '暂无建议';

  @override
  String get describeOwnTopic => '描述你想练习的主题。';

  @override
  String get createOwnTopic => '创建属于你自己的主题。';

  @override
  String get createWithAiCaps => '用 AI 生成';

  @override
  String get chooseTopicCaps => '选择主题';

  @override
  String get describeTopicCaps => '主题描述';

  @override
  String get startPractice => '开始练习';

  @override
  String get createScenario => '创建场景';

  @override
  String get createSentences => '生成练习句';

  @override
  String get customTopicHint => '例如：“get 的短语动词”“面试问题”…';

  @override
  String get startPracticeCaps => '开始练习';

  @override
  String get settingsGuideTitle => '设置说明';

  @override
  String get settingsGuideBody => '了解这些设置，能让你的对话练习更有效。';

  @override
  String get learningModeCaps => '学习模式';

  @override
  String get freeChatBody => '开放式对话，AI 会根据你的回答调整，适合进阶练习。';

  @override
  String get scriptModeBody => '按照特定剧本进行，适合需要明确指引的初学者。';

  @override
  String get tonePersonalityCaps => '语气与性格';

  @override
  String get toneFormal => '正式';

  @override
  String get toneFormalBody => '专业且有礼，适合工作和正式场合。';

  @override
  String get toneCasual => '随意';

  @override
  String get toneCasualBody => '像和朋友聊天一样自然，多用日常说法。';

  @override
  String get toneFriendly => '友好';

  @override
  String get toneFriendlyBody => '温和、鼓励，在你需要更多时间时保持耐心。';

  @override
  String get customizeLesson => '自定义课程';

  @override
  String get customizeLessonTitle => '自定义课程';

  @override
  String get customizeLessonBody => '在自由对话和剧本之间切换，调整难度、语气和问题数量。';

  @override
  String get closeTip => '关闭提示';

  @override
  String get focusStart => '开始专注';

  @override
  String focusDoneYoung(int minutes) {
    return '短时专注只长出一株小苗。专注 $minutes 分钟以上，树才会长大并能开花。';
  }

  @override
  String get focusDoneAncient => '一棵稀有的古树！专注超过 90 分钟让它发出光芒。';

  @override
  String get timerSizeYoung => '少于 25 分钟只会长出小苗';

  @override
  String get timerSizeAncient => '90 分钟以上：稀有古树';

  @override
  String get focusShieldDenied => '请在设置中允许“屏幕使用时间”访问以屏蔽应用。';

  @override
  String get focusShieldOn => '已屏蔽其他应用';

  @override
  String focusShieldFailed(String reason) {
    return '未能屏蔽其他应用：$reason';
  }

  @override
  String get focusChangeTree => '换一棵树';

  @override
  String focusMinutes(int count) {
    return '$count 分钟';
  }

  @override
  String get focusRunningHint => '放下手机。你专注多久，树就长多久。';

  @override
  String focusCancel(int seconds) {
    return '取消（$seconds）';
  }

  @override
  String get focusGiveUp => '放弃';

  @override
  String get focusGiveUpTitle => '放弃这次专注？';

  @override
  String get focusGiveUpBody => '这次的树会枯萎，并留在你的花园里。';

  @override
  String get focusKeepGoing => '继续';

  @override
  String focusDoneTitle(int count) {
    return '完成 $count 分钟';
  }

  @override
  String focusDoneReview(int count) {
    return '休息 5 分钟。复习 $count 个快忘的词，让树开花？';
  }

  @override
  String get focusDoneRest => '休息 5 分钟再回来吧。';

  @override
  String focusReviewWords(int count) {
    return '复习 $count 个词';
  }

  @override
  String get focusRest => '先休息';

  @override
  String get focusBloomed => '树开花了';

  @override
  String get focusBreakDeck => '休息时复习';

  @override
  String get focusWitheredTitle => '没关系，再试一次';

  @override
  String focusWitheredBody(int count) {
    return '这棵树在 $count 分钟后枯萎了。新的嫩芽在等你。';
  }

  @override
  String get focusReplant => '再种一棵';

  @override
  String get focusFinish => '完成';

  @override
  String get focusPickTree => '选择树木';

  @override
  String get focusTagEnglish => '学英语';

  @override
  String get focusTagWriting => '写作';

  @override
  String get focusTagWork => '工作';

  @override
  String get focusTagOther => '其他';

  @override
  String get speciesOak => '橡树';

  @override
  String get speciesPine => '松树';

  @override
  String get speciesSunflower => '向日葵';

  @override
  String get speciesTulip => '郁金香';

  @override
  String get speciesCherry => '樱花';

  @override
  String get speciesApple => '苹果树';

  @override
  String get speciesOrange => '橙子树';

  @override
  String get speciesMaple => '红枫';

  @override
  String get speciesBirch => '白桦';

  @override
  String get speciesGinkgo => '银杏';

  @override
  String get speciesWillow => '柳树';

  @override
  String get speciesLavender => '薰衣草';

  @override
  String get speciesMushroom => '蘑菇';

  @override
  String get speciesCactus => '仙人掌';

  @override
  String get speciesBonsai => '盆景';

  @override
  String get speciesBaobab => '猴面包树';

  @override
  String get speciesWisteria => '紫藤';

  @override
  String get speciesBamboo => '竹子';

  @override
  String get speciesCoconut => '椰子树';

  @override
  String get speciesBanana => '香蕉树';

  @override
  String get speciesPhuong => '凤凰木';

  @override
  String get speciesBang => '榄仁树';

  @override
  String get speciesMai => '黄梅';

  @override
  String get speciesDao => '桃花';

  @override
  String get speciesLotus => '莲花';

  @override
  String get speciesBanyan => '榕树';

  @override
  String get speciesSnowpine => '雪松';

  @override
  String get speciesGalaxy => '银河树';

  @override
  String get speciesOlive => '橄榄树';

  @override
  String get speciesMugunghwa => '木槿';

  @override
  String get gardenGroupStart => '起步';

  @override
  String get gardenGroupMemory => '记忆';

  @override
  String get gardenGroupDiligence => '勤奋';

  @override
  String get gardenGroupFocus => '专注';

  @override
  String get gardenGroupSeason => '时令';

  @override
  String get gardenGroupLegend => '传奇';

  @override
  String get originVietnam => '越南';

  @override
  String get originJapan => '日本';

  @override
  String get originKorea => '韩国';

  @override
  String get originChina => '中国';

  @override
  String get originIndia => '印度';

  @override
  String get originGermany => '德国';

  @override
  String get originEngland => '英格兰';

  @override
  String get originNetherlands => '荷兰';

  @override
  String get originFrance => '法国';

  @override
  String get originSpain => '西班牙';

  @override
  String get originGreece => '希腊';

  @override
  String get originNorway => '挪威';

  @override
  String get originFinland => '芬兰';

  @override
  String get originRussia => '俄罗斯';

  @override
  String get originKazakhstan => '哈萨克斯坦';

  @override
  String get originCanada => '加拿大';

  @override
  String get originUsa => '美国';

  @override
  String get originMexico => '墨西哥';

  @override
  String get originMadagascar => '马达加斯加';

  @override
  String get originLegend => '传说';

  @override
  String get gardenTitle => '你的花园';

  @override
  String get gardenDay => '日';

  @override
  String get gardenWeek => '周';

  @override
  String get gardenMonth => '月';

  @override
  String get gardenYear => '年';

  @override
  String gardenCounts(int trees, int withered) {
    return '$trees 棵树 · $withered 棵枯萎';
  }

  @override
  String get gardenEmpty => '还没有树。专注或复习单词来种下第一棵吧。';

  @override
  String get gardenStudyDays => '学习天数';

  @override
  String gardenHoursMinutes(int hours, int minutes) {
    return '$hours小时$minutes分';
  }

  @override
  String get gardenCollection => '收藏';

  @override
  String gardenUnlocked(int count, int total) {
    return '已解锁 $count/$total 种';
  }

  @override
  String get gardenStartFocus => '开始专注';

  @override
  String get gardenSunLabel => '阳光 · 专注';

  @override
  String get gardenWaterLabel => '水 · 浇水';

  @override
  String get gardenSunWater =>
      '阳光来自专注，水来自复习。专注树在休息时浇水会开花；学习树在有 25 分钟专注的日子里浇过水也会开花。';

  @override
  String gardenGrowingDays(int count, int total, int days, int totalDays) {
    return '学习树成长中 · $count/$total 滴水 · $days/$totalDays 天';
  }

  @override
  String get gardenGrowingDaysHint =>
      '每复习一张新卡或到期卡就是一滴水，每天最多 5 滴。在 3 个不同的日子浇过水后树就长成，正好是间隔复习的节奏。轻点更换树种。';

  @override
  String get gardenWilting => '学习树已 3 天没浇水，有点蔫了。复习几个词让它重新精神起来。';

  @override
  String get gardenWeatherSunny => '晴天：待复习的词不多。';

  @override
  String gardenWeatherCloudy(int count) {
    return '阴天：有 $count 个词等待复习。复习一下，让花园重见阳光。';
  }

  @override
  String get gardenWeatherRain => '下雨了：你刚给花园浇过水。';

  @override
  String get gardenWeatherClearing => '雨停了：花园已经浇过水了。';

  @override
  String get gardenQuests => '本周任务';

  @override
  String questFocus(int count, int goal) {
    return '$count/$goal 次 25 分钟以上的专注';
  }

  @override
  String questStudy(int count, int goal) {
    return '复习 $count/$goal 天';
  }

  @override
  String questBloom(int count, int goal) {
    return '$count/$goal 棵树开花';
  }

  @override
  String questReward(int earned, int total) {
    return '完成全部三项可获得一件花园装饰 · 已获得 $earned/$total';
  }

  @override
  String gardenSeeds(int count) {
    return '$count 颗种子 · 每个记牢的词是一颗种子，攒够就能解锁新树种';
  }

  @override
  String get unlockAlways => '已拥有';

  @override
  String unlockStudyTrees(int n) {
    return '种 $n 棵学习树';
  }

  @override
  String unlockWordsKnown(int n) {
    return '$n 颗种子';
  }

  @override
  String unlockStreak(int n) {
    return '连续 $n 天';
  }

  @override
  String unlockFocusHours(int n) {
    return '专注 $n 小时';
  }

  @override
  String unlockFocusSessions(int n) {
    return '$n 次 25 分钟专注';
  }

  @override
  String unlockLongSession(int n) {
    return '一次专注 $n 分钟';
  }

  @override
  String unlockReviews(int n) {
    return '复习 $n 次';
  }

  @override
  String unlockStudyDays(int n) {
    return '学习 $n 天';
  }

  @override
  String unlockBlooms(int n) {
    return '开花 $n 次';
  }

  @override
  String unlockEvenings(int n) {
    return '晚上学习 $n 次';
  }

  @override
  String unlockComeback(int n) {
    return '枯树后 $n 次 25 分钟专注';
  }

  @override
  String unlockWeeks(int n) {
    return '连续学习 $n 周';
  }

  @override
  String unlockMonth(int n) {
    return '在 $n 月学习';
  }

  @override
  String get focusWarnTitle => '你的树快要枯萎了';

  @override
  String get focusWarnBody => '几秒内回到 hifive，让树继续生长。';

  @override
  String reviewWatered(int count) {
    return '学习树 +$count 次浇水';
  }

  @override
  String get homeGardenTitle => '你的花园';

  @override
  String get homeGardenBody => '专注或复习单词，让树长大';

  @override
  String get homeGardenOpen => '打开';

  @override
  String get tagPickTitle => '标签';

  @override
  String get tagNew => '新建标签';

  @override
  String get tagEditTitle => '编辑标签';

  @override
  String get tagNameHint => '标签名称，例如 阅读';

  @override
  String get tagSave => '保存';

  @override
  String get tagDelete => '删除标签';

  @override
  String get tagDeleteTitle => '删除这个标签？';

  @override
  String get tagDeleteBody => '使用此标签的专注将显示为“其他”，专注时间保留。';

  @override
  String get gardenByTag => '按标签';

  @override
  String get gardenByTagEmpty => '完成一次专注即可查看各标签的时间。';

  @override
  String get gardenShare => '分享';

  @override
  String gardenShareText(int count) {
    return '我在 hifive 的花园：学习和专注种下了 $count 棵树。';
  }

  @override
  String get gardenShareFailed => '无法打开分享面板。';

  @override
  String get timerTitle => '倒计时';

  @override
  String get timerSubtitle => '设定时长并倒计时';

  @override
  String get stopwatchTitle => '正计时';

  @override
  String get stopwatchSubtitle => '从零开始计时，最长 180 分钟';

  @override
  String get sessionTitleHint => '添加专注标题...';

  @override
  String get sessionTitleSheet => '专注标题';

  @override
  String get focusStop => '停止';

  @override
  String get focusStopShortTitle => '不到 10 分钟就停止？';

  @override
  String get focusStopShortBody => '不到 10 分钟的正计时不会种树。';

  @override
  String get helpTitle0 => 'hifive 的故事';

  @override
  String get helpBody0 =>
      'hifive 让你像打理花园一样每天学语言：每天一点点，某天回头一看，已是一片森林。\n\n标志的含义\n\n• 五根圆角竖条是举起的五根手指，代表击掌（high five），是每次学习后的庆祝。\n• 它们也是声音的声波，因为学语言就是为了说话和彼此理解。\n• 五种颜色代表应用里的学习方式：对话（青色）、写作（蓝色）、hifive 的靛蓝、语法（紫色）和 AI（深紫）。\n\nhifive 的承诺\n\n你在 hifive 任何地方遇到的每个词，无论在闪卡、游戏还是词典里，都会被跟踪，直到你能用上它。';

  @override
  String get todayTitle => '今日复习';

  @override
  String todaySummary(int due, int fresh) {
    return '$due 个待复习 · $fresh 个新词';
  }

  @override
  String get todayStart => '开始';

  @override
  String get todayAllDone => '今天都复习完了';

  @override
  String get exShowMeaning => '查看意思';

  @override
  String get exPlay => '再听一遍';

  @override
  String get newPerDayTitle => '每天新词数';

  @override
  String get newPerDayBody => '复习不设上限。待复习很多时，会自动减少新词。';

  @override
  String get memorySettings => '单词记忆';

  @override
  String get reminderTitle => '每日复习提醒';

  @override
  String reminderAt(String time) {
    return '$time · 复习快忘的词，或学新词';
  }

  @override
  String get reminderPickTime => '提醒时间';

  @override
  String get reminderDone => '完成';

  @override
  String get reminderDenied => 'hifive 尚未获准发送通知。请在“设置 → hifive → 通知”中打开。';

  @override
  String get pushAllowed => '已开启';

  @override
  String get pushUnasked => '尚未允许 hifive 发送通知';

  @override
  String get pushAllow => '允许';

  @override
  String get reminderBlocked => '通知已在“设置”中关闭，提醒无法送达。';

  @override
  String reminderNoteTitle(int count) {
    return '$count 个词快忘了';
  }

  @override
  String reminderNoteBody(int minutes) {
    return '复习约 $minutes 分钟就能记牢，还能给学习树浇水。';
  }

  @override
  String get reminderNudgeTitle => '今天学几个新词吧';

  @override
  String reminderNudgeBody(int count, int minutes) {
    return '$count 个新词，约 $minutes 分钟，还能给学习树浇水。';
  }

  @override
  String get memoryTitle => '单词记忆';

  @override
  String memoryCardBody(int known, int total) {
    return '已掌握 $known 个 · 已学 $total 个';
  }

  @override
  String get levelFresh => '新词';

  @override
  String get levelLearning => '学习中';

  @override
  String get levelRemembering => '记忆中';

  @override
  String get levelKnown => '已掌握';

  @override
  String get levelMastered => '熟练';

  @override
  String get memoryLevels => '按程度分的单词';

  @override
  String get memoryLevelsNote => '已掌握：能记住至少 3 周。熟练：已掌握，并在最近 60 天内正确输入或使用。';

  @override
  String get memoryRetention => '记忆率';

  @override
  String memoryRetentionBody(int count) {
    return '过去 30 天对已学词的 $count 次复习中。目标约 90%。';
  }

  @override
  String get memoryRetentionWait => '再复习几天就能算出记忆率。';

  @override
  String get memoryForecast => '未来 7 天';

  @override
  String get memoryToday => '今天';

  @override
  String get skillMeaning => '理解意思';

  @override
  String get skillRecall => '想起单词';

  @override
  String get skillForm => '听音和拼写';

  @override
  String get skillUse => '在句中使用';

  @override
  String get memoryHard => '难词';

  @override
  String get memoryHardEmpty => '还没有难词。忘记 4 次及以上的词会显示在这里。';

  @override
  String get wordRecallNow => '现在记得的概率';

  @override
  String get wordNextReview => '下次复习';

  @override
  String get wordStability => '大约能记住';

  @override
  String wordDays(int count) {
    return '$count 天';
  }

  @override
  String get wordLapses => '遗忘次数';

  @override
  String get wordHistory => '复习记录';

  @override
  String get wordNoHistory => '还没有复习过。';

  @override
  String get wordNow => '现在';

  @override
  String get todayEyebrow => '今天';

  @override
  String get todayHeadline => '复习单词';

  @override
  String todayDueChip(int count) {
    return '$count 个待复习';
  }

  @override
  String todayNewChip(int count) {
    return '$count 个新词';
  }

  @override
  String todayMinutes(int count) {
    return '约 $count 分钟';
  }

  @override
  String get todayDoneBody => '明天见';

  @override
  String get practiceTitle => '用翻卡复习';

  @override
  String get practiceBody => '翻卡看释义，再滑动评分：重来、困难、良好或简单。';

  @override
  String get menuListen => '听力';

  @override
  String get listenTitle => '听力练习';

  @override
  String get listenIntro => 'hifive 按程度精选的听力。遇到生词就保存，在今日复习里复习。';

  @override
  String listenPlaylist(String channel) {
    return 'YouTube 播放列表 · $channel';
  }

  @override
  String get listenSaveWord => '保存刚听到的词';

  @override
  String get listenWord => '单词或短语';

  @override
  String get listenMeaning => '意思';

  @override
  String get listenSave => '保存';

  @override
  String listenSaved(String word) {
    return '已将“$word”保存到收藏词';
  }

  @override
  String get listenTip => '小贴士：先听一遍抓大意，再听一遍并保存想学会使用的词。';

  @override
  String listenEpisode(int n) {
    return '第 $n 集';
  }

  @override
  String get listenNowPlaying => '正在播放';

  @override
  String get listenEpisodes => '剧集列表';

  @override
  String listenHeardCount(int done, int total) {
    return '已听 $done/$total';
  }

  @override
  String listenEpisodeCount(int n) {
    return '$n 集';
  }

  @override
  String listenAboutHours(int h) {
    return '约 $h 小时';
  }

  @override
  String listenMinutesLeft(int m) {
    return '还剩 $m 分钟';
  }

  @override
  String listenMinutes(int m) {
    return '$m 分钟';
  }

  @override
  String get listenResume => '继续收听';

  @override
  String get listenToday => '今天';

  @override
  String listenTodayBody(int m, int goal) {
    return '已听 $m/$goal 分钟';
  }

  @override
  String get listenGoalDone => '今天的听力目标完成了！';

  @override
  String get listenTodayHint => '每天听一点，让耳朵习惯英语。听一分钟也能保持连续学习。';

  @override
  String get listenMinuteUnit => '分钟';

  @override
  String get listenSources => '听力来源';

  @override
  String listenEpisodeDone(int n, String title) {
    return '第 $n 集听完了！下一集：$title';
  }

  @override
  String get listenAllDone => '这个列表全部听完了！';

  @override
  String get listenBack => '后退 5 秒';

  @override
  String get listenForward => '前进 5 秒';

  @override
  String get listenSpeed => '播放速度';

  @override
  String get listenPlay => '播放';

  @override
  String get listenPause => '暂停';

  @override
  String get shareDeck => '分享卡组';

  @override
  String get shareDeckBody => '朋友在 hifive 中输入此代码，或打开链接。只分享单词和释义，不分享你的学习进度。';

  @override
  String get shareDeckUpdated => '每次重新打开这里，分享的卡组都会更新为最新的单词。';

  @override
  String get shareDeckSending => '正在生成代码…';

  @override
  String get shareCopy => '复制';

  @override
  String get shareCopied => '已复制';

  @override
  String get shareSend => '发送给朋友';

  @override
  String get shareStop => '停止分享';

  @override
  String get shareStopTitle => '停止分享此卡组？';

  @override
  String get shareStopBody => '代码和链接将失效。已添加此卡组的人会保留他们的副本。';

  @override
  String get shareStopped => '已停止分享';

  @override
  String shareMessage(String title, String link, String code) {
    return '在 hifive 上学习卡组“$title”：$link\n或打开 hifive，进入卡组，选择输入代码：$code';
  }

  @override
  String get importDeck => '输入代码';

  @override
  String get importTitle => '添加分享的卡组';

  @override
  String get importHint => '6 位代码或链接';

  @override
  String get importOpen => '查看卡组';

  @override
  String get importAdd => '添加到我的卡组';

  @override
  String importAdded(String title) {
    return '已添加“$title”';
  }

  @override
  String get importBadCode => '代码由 6 位字母和数字组成，例如 K7M2QX。';

  @override
  String importWordCount(int n) {
    return '$n 个单词';
  }

  @override
  String importMore(int n) {
    return '还有 $n 个';
  }

  @override
  String get shareErrorNotFound => '找不到此代码的卡组。它可能已停止分享。';

  @override
  String get shareErrorOffline => '无法连接。请检查网络后重试。';

  @override
  String get shareErrorSignIn => '分享需要登录并联网。';

  @override
  String get shareErrorTooMany => '你已分享 100 个卡组。请停止分享一些后重试。';

  @override
  String get shareErrorRejected => '此卡组太大，无法分享（最多 500 个单词）。';

  @override
  String get helpTitle8 => '花园与专注';

  @override
  String get helpBody8 =>
      '每天学习，你的花园都会更绿一点。\n\n学习让树成长\n\n• 每复习一个新词或到期的词，只要花至少 1.5 秒回想，就是给树浇一次水。每天最多浇 5 次；在 3 个不同的日子里浇满 10 次，花园里就会长出一棵学习树。\n• 在花园中选择学习树的品种。学得越规律，解锁的品种越多。\n\n专注模式\n\n• 设定时间，选择标签（英语、写作、工作……）后开始：树会随着你专注的时间长大。\n• 在 iPhone 上，专注时可以屏蔽让人分心的应用。\n• 离开应用超过 30 秒或放弃，树就会枯萎。锁屏时树仍会继续长大。\n• 专注 25 分钟以上后，复习几个到期的词，让树开花。\n\n即将推出\n\n• 放松音效和呼吸练习。\n• 显示成长中的树和待复习单词数的主屏幕小组件。';

  @override
  String get helpTitle9 => '听力练习';

  @override
  String get helpBody9 =>
      '每天听一点，耳朵就会习惯这门语言。听力有两个标签：听力理解和听写。\n\n听力理解\n\n• 按水平精选的播客和视频，直接在应用里播放：后退或前进 5 秒，放慢到 0.75× 或 0.5×。\n• 应用会记住你听到哪里，自动播放下一集，并标记已听完的集数。\n• 听到生词？点“保存单词”，它就会出现在今日复习里。\n\n听写\n\n• 近 2,000 课真人录音（对话、故事、新闻、TOEIC、IELTS、TED-Ed……）：逐句听，输入后逐词检查。需要时放慢到 0.75×。\n• 朗读：写完一句后把它读出来，手机识别你的声音并逐词打分。\n• 按水平、按话题或用你正在学的词生成的短句，由设备的声音朗读。\n\n目标\n\n• 听满 1 分钟，当天就计入连续打卡。建议目标：每天 30 分钟。\n\n即将推出\n\n• 随语音滚动的双语字幕。\n• 每个水平更多的听力来源。';

  @override
  String get helpTitle10 => '社区';

  @override
  String get helpBody10 =>
      '一起学习更容易坚持。打开卡组，点地球图标进入社区。\n\n分享卡组\n\n• 打开卡组，点 ••• 再点“分享卡组”，获得 6 位代码和可发送的链接。\n• 在卡组页点“输入代码”，粘贴代码或链接，预览后添加到你的卡组。\n• 只分享单词和释义，不分享你的学习进度。\n\n发现\n\n• 查找热门或最新的公开卡组并添加到你的卡组。\n• 分享时打开“公开”，你的卡组就会出现在这里（第一次需同意社区规则）。\n• 遇到不当内容可以举报卡组或屏蔽创建者。\n\n学习小组\n\n• 创建小组，设定每周学习天数目标，把邀请码发给朋友。\n• 每周表格显示谁哪天学习了、谁达到了目标。复习单词、上课或听一分钟都算。\n\n班级\n\n• 老师创建班级，把代码发给学生，并布置有截止日期的卡组。\n• 学生点“学习”添加卡组并照常复习，进度会自动更新。\n• 老师可以看到每位学生学了多少单词、谁已完成、谁逾期。';

  @override
  String get helpTitle11 => '口语与发音';

  @override
  String get helpBody11 =>
      '三种口语练习方式，都直接在手机上打分。\n\n跟读\n\n• 选一课录音；每一句先听母语者的声音再跟着说：同步跟读，或听完再说。\n• 应用逐词打分，显示你相对原声的语速和延迟，再播放原声和你的声音供对比。\n• 停止录音并得到分数后，才能进入下一句。\n\n朗读\n\n• 在听写中，写完一句后把它读出来，练习发音。\n\n4-3-2 口语练习\n\n• 选一个话题，看看思路提示，然后说三轮：4 分钟、3 分钟和 2 分钟。用更短的时间说同样的内容，能让你说得更流利。\n• 每轮之后：每分钟词数、停顿次数，以及 um、uh 这类填充词的次数。\n• 请求点评，让 AI 查看三轮发言并建议更好的说法。\n\n注意\n\n• 第一次使用时，应用会请求麦克风和语音识别权限。目前支持 iPhone；Android 即将推出。';

  @override
  String get helpTitle12 => 'SQ3R 阅读';

  @override
  String get helpBody12 =>
      'SQ3R 是一种分五步、让内容记得更久的阅读方法。阅读材料包括短篇故事、儿童故事、新闻和 TED-Ed，从 A1 到 C2。\n\n五个步骤\n\n1. 浏览：标题、长度、开头一句；猜猜文章讲什么。\n2. 提问：写下 1–3 个希望文章回答的问题。\n3. 阅读：仔细阅读寻找答案；点一个词即可查询并保存。\n4. 复述：合上文章，凭记忆写出总结。AI 会告诉你记住了几个要点、漏了哪些、哪里记错了。\n5. 复习：文章会在 1、3、7、14 和 30 天后回到“今天复习”中。\n\n小贴士\n\n• 不必记住每个字：用你自己的话写，要点才是最重要的。';

  @override
  String get sharePublic => '在发现中公开';

  @override
  String sharePublicOn(String name) {
    return '所有人都能找到此卡组。显示名称：$name';
  }

  @override
  String get sharePublicOff => '只有拥有代码或链接的人才能打开。';

  @override
  String get rulesTitle => '社区规则';

  @override
  String get rulesBody =>
      '公开卡组帮助大家一起学习。公开卡组即表示你同意：\n\n• 只分享语言学习内容。\n• 不含冒犯、仇恨、色情、暴力内容或他人的个人信息。\n• 不发垃圾信息或广告。\n• 只使用你有权分享的内容。\n\n被多人举报的卡组会被暂时隐藏以供审核；违规账号可能被封禁。';

  @override
  String get rulesAccept => '我同意';

  @override
  String get exploreTitle => '发现卡组';

  @override
  String get exploreSearch => '搜索卡组';

  @override
  String get explorePopular => '热门';

  @override
  String get exploreNewest => '最新';

  @override
  String get exploreEmpty => '还没有公开卡组。分享你的卡组并设为公开，成为第一个吧！';

  @override
  String get exploreNoResults => '没有匹配的卡组。';

  @override
  String get exploreMore => '查看更多';

  @override
  String exploreMeta(int count, String author) {
    return '$count 个单词 · $author';
  }

  @override
  String exploreAdds(int count) {
    return '$count 次添加';
  }

  @override
  String get exploreAuthorUnknown => 'hifive 学习者';

  @override
  String get exploreUnblock => '取消屏蔽你屏蔽的所有人';

  @override
  String get exploreUnblocked => '已取消屏蔽';

  @override
  String get reportDeck => '举报';

  @override
  String get reportTitle => '举报此卡组';

  @override
  String get reportOffensive => '冒犯或不当';

  @override
  String get reportSpam => '垃圾信息或广告';

  @override
  String get reportWrong => '错误很多';

  @override
  String get reportCopyright => '侵犯版权';

  @override
  String get reportOther => '其他原因';

  @override
  String get reportDone => '谢谢。你不会再看到此卡组。';

  @override
  String get blockOwner => '屏蔽创建者';

  @override
  String blockTitle(String author) {
    return '屏蔽 $author？';
  }

  @override
  String get blockBody => '你将不会在发现中看到此人的任何卡组。可在发现页面底部取消屏蔽。';

  @override
  String get blockDone => '已屏蔽';

  @override
  String get editDeck => '编辑卡组';

  @override
  String get deckName => '卡组名称';

  @override
  String get deckIcon => '图标';

  @override
  String get save => '保存';

  @override
  String get deckCreate => '创建卡组';

  @override
  String get deckOrAi => '或者让 AI 按主题生成单词';

  @override
  String get deckMine => '你的卡组';

  @override
  String get addWords => '添加单词';

  @override
  String get addWordTitle => '向卡组添加单词';

  @override
  String get addWordWord => '单词或短语';

  @override
  String get addWordMeaning => '释义';

  @override
  String get addWordExample => '例句（可选）';

  @override
  String get addWordSave => '添加';

  @override
  String get addWordDone => '完成';

  @override
  String addWordAdded(int n) {
    return '已添加 $n 个';
  }

  @override
  String get addWordExists => '此单词已在卡组中。';

  @override
  String get deckDescription => '描述（可选）';

  @override
  String get communityTitle => '社区';

  @override
  String get tabExplore => '发现';

  @override
  String get tabGroups => '学习小组';

  @override
  String get tabClasses => '班级';

  @override
  String get groupsIntro => '和朋友一起学习：设定每周学习天数目标，看看谁今天学了。';

  @override
  String get classesIntro => '老师布置有截止日期的卡组，并查看每位学生的进度。';

  @override
  String get groupCreate => '创建小组';

  @override
  String get classCreate => '创建班级';

  @override
  String get circleJoin => '用代码加入';

  @override
  String get groupsEmpty => '你还没有加入小组。创建一个并把代码发给朋友。';

  @override
  String get classesEmpty => '你还没有加入班级。输入老师发的代码，或者如果你是老师就创建班级。';

  @override
  String circleMembers(int n) {
    return '$n 名成员';
  }

  @override
  String get circleTeacher => '老师';

  @override
  String get circleOwner => '组长';

  @override
  String get circleYou => '你';

  @override
  String get circleMemberUnknown => '成员';

  @override
  String circleGoal(int n) {
    return '目标：每周 $n 天';
  }

  @override
  String get circleGoalLabel => '每周目标';

  @override
  String circleDays(int n) {
    return '$n 天';
  }

  @override
  String get circleNameHint => '名称';

  @override
  String get groupCreateTitle => '创建学习小组';

  @override
  String get classCreateTitle => '创建班级';

  @override
  String get circleEditTitle => '编辑名称和目标';

  @override
  String get circleJoinTitle => '加入小组或班级';

  @override
  String get circleJoinHint => '6 位代码';

  @override
  String get circleCode => '邀请码';

  @override
  String get circleInvite => '邀请';

  @override
  String groupInviteMessage(String name, String link, String code) {
    return '在 hifive 的小组“$name”和我一起学习吧：$link\n或打开 hifive，进入卡组，选择社区、学习小组、用代码加入：$code';
  }

  @override
  String classInviteMessage(String name, String link, String code) {
    return '加入 hifive 上的班级“$name”：$link\n或打开 hifive，进入卡组，选择社区、班级、用代码加入：$code';
  }

  @override
  String get circleThisWeek => '本周';

  @override
  String get circleReached => '已达标';

  @override
  String get circleLeave => '退出小组';

  @override
  String get classLeave => '退出班级';

  @override
  String circleLeaveTitle(String name) {
    return '退出“$name”？';
  }

  @override
  String get circleLeaveBody => '你可以用邀请码重新加入。';

  @override
  String get circleRemove => '移出';

  @override
  String circleRemoveTitle(String name) {
    return '将 $name 移出？';
  }

  @override
  String get circleRemoveBody => '如果对方还有邀请码，可以重新加入。';

  @override
  String get circleEdit => '编辑';

  @override
  String get circleErrorNotFound => '找不到此代码的小组或班级。';

  @override
  String get circleErrorTooMany => '小组已满，或你加入的小组和班级太多。';

  @override
  String get classAssign => '布置卡组';

  @override
  String get classAssignTitle => '为班级布置卡组';

  @override
  String get classPickDeck => '选择卡组';

  @override
  String get classDue => '截止日期';

  @override
  String get classAssignments => '布置的卡组';

  @override
  String get classNoAssignments => '还没有布置卡组。';

  @override
  String classDueOn(String date) {
    return '截止 $date';
  }

  @override
  String classProgress(int done, int total) {
    return '$done/$total 个单词';
  }

  @override
  String classDoneCount(int done, int all) {
    return '$all 名学生中 $done 名已完成';
  }

  @override
  String get classStudy => '学习';

  @override
  String get classDone => '已完成';

  @override
  String get classLate => '已逾期';

  @override
  String get classStudents => '学生';

  @override
  String get classUnassign => '取消布置';

  @override
  String get classNoStudents => '还没有学生。把邀请码发给班级。';

  @override
  String get classNoDecks => '请先创建有单词的卡组，再布置给班级。';

  @override
  String get continueWithEmail => '通过邮箱继续';

  @override
  String get resetNeedsEmail => '请输入邮箱以接收重置密码链接。';

  @override
  String get resetSent => '重置密码邮件已发送。';

  @override
  String get createAccountTitle => '创建 Hifive 账户';

  @override
  String get emailSignInTitle => '使用邮箱登录';

  @override
  String get emailSignInBody => '保存学习进度，在任何设备上继续学习。';

  @override
  String get emailHint => '邮箱';

  @override
  String get passwordHint => '密码';

  @override
  String get working => '处理中…';

  @override
  String get createAccount => '创建账户';

  @override
  String get signIn => '登录';

  @override
  String get haveAccountSignIn => '已有账户？登录';

  @override
  String get createNewAccount => '创建新账户';

  @override
  String get forgotPassword => '忘记密码？';

  @override
  String get dictTitle => '查词';

  @override
  String get dictSearchHint => '输入英语或越南语单词';

  @override
  String dictAddTo(String deck) {
    return '添加到：$deck';
  }

  @override
  String get dictNewDeck => '新卡组…';

  @override
  String get dictRecent => '最近';

  @override
  String get dictClearRecent => '清除记录';

  @override
  String dictAddedCount(int n) {
    return '已添加 $n';
  }

  @override
  String get dictAdd => '添加';

  @override
  String dictAddWord(String word, String deck) {
    return '将 $word 添加到 $deck';
  }

  @override
  String dictUndoWord(String word, String deck) {
    return '从 $deck 移除 $word';
  }

  @override
  String dictAddToDeck(String deck) {
    return '添加到“$deck”';
  }

  @override
  String get dictInDeck => '已在此卡组中';

  @override
  String dictLearningIn(String deck) {
    return '正在“$deck”中学习';
  }

  @override
  String dictManual(String word) {
    return '自己输入“$word”';
  }

  @override
  String get dictManualPlain => '自己输入单词';

  @override
  String get dictDidYouMean => '你是不是要找';

  @override
  String get dictMoreWords => '以此开头的单词';

  @override
  String dictNotFound(String word) {
    return '找不到“$word”';
  }

  @override
  String get dictNotFoundBody => '请检查拼写，或自己输入这个单词和词义。';

  @override
  String get dictTooLong => '请输入一个单词或短语。';

  @override
  String get dictFromVietnamese => '越南语 → 英语';

  @override
  String dictFormPast(String lemma) {
    return '$lemma 的过去式';
  }

  @override
  String dictFormPastParticiple(String lemma) {
    return '$lemma 的过去分词';
  }

  @override
  String dictFormIng(String lemma) {
    return '$lemma 的 -ing 形式';
  }

  @override
  String dictFormPlural(String lemma) {
    return '$lemma 的复数';
  }

  @override
  String dictFormComparative(String lemma) {
    return '$lemma 的比较级';
  }

  @override
  String dictFormSuperlative(String lemma) {
    return '$lemma 的最高级';
  }

  @override
  String dictFormThird(String lemma) {
    return '$lemma 的第三人称单数';
  }

  @override
  String dictFormOther(String lemma) {
    return '$lemma 的一种形式';
  }

  @override
  String get dictSpellingOf => '另一种拼写';

  @override
  String dictContraction(String typed, String expansion) {
    return '$typed = $expansion';
  }

  @override
  String get dictNeedsMeaning => '暂无越南语释义';

  @override
  String get dictAddMeaning => '添加释义';

  @override
  String get dictDownloading => '正在下载离线词典…';

  @override
  String get dictOffline => '离线词典尚未下载，目前只能找到 hifive 自带的单词。';

  @override
  String get dictPickMeanings => '为卡片选择释义（最多 3 个）';

  @override
  String get dictEditMeaning => '修改释义';

  @override
  String get dictMeaningHint => '卡片上的释义';

  @override
  String get dictExample => '例句';

  @override
  String get dictDefinition => '英文释义';

  @override
  String dictSource(String source) {
    return '来源：$source';
  }

  @override
  String get dictSpeak => '播放发音';

  @override
  String get dictClear => '清除搜索';

  @override
  String get dictLabelSlang => '俚语';

  @override
  String get dictLabelInformal => '非正式';

  @override
  String get dictLabelFigurative => '比喻';

  @override
  String get dictLabelUs => '美式';

  @override
  String get dictLabelUk => '英式';

  @override
  String get dictLabelLiterary => '文学';

  @override
  String get dictLabelHumorous => '幽默';

  @override
  String get dictLabelFormal => '正式';

  @override
  String get dictLabelVulgar => '粗俗';

  @override
  String get dictLabelOffensive => '冒犯';

  @override
  String get dictLabelDerogatory => '贬义';

  @override
  String get dictDetails => '释义';

  @override
  String dictSynonyms(String words) {
    return '近义词：$words';
  }

  @override
  String dictAntonyms(String words) {
    return '反义词：$words';
  }

  @override
  String get dictPhrases => '短语';

  @override
  String get dictSignInForMore => '登录后可查看释义、例句和近义词。';

  @override
  String get dictDetailsLoading => '正在加载释义…';

  @override
  String get dictScan => '扫描文字';

  @override
  String get scanTakePhoto => '拍照';

  @override
  String get scanChoosePhoto => '选择照片';

  @override
  String get scanAllowCamera => '允许使用相机';

  @override
  String get scanLiveHint => '点按文字即可查询，或拍照后逐词选择';

  @override
  String get scanCapture => '拍摄';

  @override
  String get scanReading => '正在识别照片中的文字…';

  @override
  String get scanNoText => '没有找到英文文字';

  @override
  String get scanNoTextBody => '请靠近一些，在光线充足处保持手机平稳后再试。';

  @override
  String get scanFailed => '无法读取这张照片';

  @override
  String get scanCameraFailed => '无法打开相机';

  @override
  String get scanPhotoHint => '点按单词即可查询。长按并拖动可选择词组。';

  @override
  String get scanPickWord => '点按要查询的单词';

  @override
  String get scanRetake => '重拍';

  @override
  String dictTatoebaBy(String authors) {
    return 'Tatoeba · $authors';
  }

  @override
  String get wordNotesTitle => '锁屏单词';

  @override
  String wordNotesBody(int n, String from, String to) {
    return '每天 $n 个单词，$from 到 $to 之间分散推送：快要忘记的单词和即将学习的新词；记得很牢的单词不会推送。';
  }

  @override
  String get deleteAccountTitle => '删除账号？';

  @override
  String get deleteAccountConfirm => '你的账号、单词、学习记录、花园和分享的卡组将在所有设备上被永久删除，且无法恢复。';

  @override
  String get deleteAccountAction => '永久删除';

  @override
  String get deleteAccountPassword => '输入密码以确认';

  @override
  String get deleteAccountDone => '你的账号已删除。';

  @override
  String get deleteAccountFailed => '无法删除账号。请检查网络后重试。';

  @override
  String get deleteAccountWorking => '正在删除账号…';

  @override
  String get dictSearchBar => '查词并加入卡组';

  @override
  String get homeDictSearch => '查英语单词';

  @override
  String get activityWords => '词汇';

  @override
  String get activityListening => '听力';

  @override
  String get activityGames => '游戏';

  @override
  String get activityFocus => '专注';

  @override
  String get activityFocusBreak => '专注间隙';

  @override
  String activityWordsCount(int n) {
    return '$n 个词';
  }

  @override
  String activityKnown(int known, int total) {
    return '记住 $known/$total';
  }

  @override
  String activityMinutes(int n) {
    return '$n 分钟';
  }

  @override
  String activityScore(int n) {
    return '$n 分';
  }

  @override
  String get activityBest => '最高分';

  @override
  String get activityFocusDone => '树长成了';

  @override
  String get activityFocusWithered => '树枯萎了';

  @override
  String get activityListenDone => '已听完';

  @override
  String get deleteDeck => '删除卡组';

  @override
  String get deleteDeckTitle => '删除这个卡组？';

  @override
  String get deleteDeckBody => '卡组及其卡片将在所有设备上删除。重新添加学过的单词时，复习记录仍会保留。';

  @override
  String get deckDeleted => '卡组已删除';

  @override
  String get guideForgot => '忘了';

  @override
  String get guideForgotBody => '向左滑，Hifive 会马上安排你重学';

  @override
  String get guideHard => '有点难记';

  @override
  String get guideHardBody => '如果觉得这个词还很陌生，就向下滑';

  @override
  String get guideKnown => '记住了';

  @override
  String get guideKnownBody => '答对意思和发音时，就向上滑';

  @override
  String get guideEasy => '太简单';

  @override
  String get guideEasyBody => '向右滑，这个词会少出现';

  @override
  String get todayNoWords => '还没有单词';

  @override
  String get todayNoWordsBody => '选择一个词卡组开始';

  @override
  String get listenLoading => '正在加载听力资源…';

  @override
  String get catalogFailed => '内容加载失败。请检查网络后重试。';

  @override
  String get unitMinutes => '分钟';

  @override
  String get unitGames => '局';

  @override
  String get deckNoWords => '这个词卡组还没有单词';

  @override
  String get newPerDayHint => '0 到 50 个';

  @override
  String get newPerDayEdit => '输入每天的新词数';

  @override
  String get deckMadeWithAi => 'AI 生成的词卡组';

  @override
  String get generatingDeck => '正在生成…';

  @override
  String get generateDailyLimit => '今天的 5 次 AI 生成已用完，请明天再试。';

  @override
  String get generateFailed => '暂时无法生成词卡组。请检查网络后重试。';

  @override
  String get generateNoWords => '没有找到适合这个主题的单词。请换个主题试试。';

  @override
  String deckGenerated(int count) {
    return '已生成 $count 张卡片';
  }

  @override
  String get menuJournal => '日记';

  @override
  String get journalTitle => '日记';

  @override
  String get journalToday => '今天';

  @override
  String get journalWriteToday => '写今天的日记';

  @override
  String get journalContinue => '继续写';

  @override
  String get journalIdeaCaps => '今日提示';

  @override
  String get journalHint => '用英语写写你的一天…';

  @override
  String journalWords(int n) {
    return '$n 个词';
  }

  @override
  String journalStreak(int n) {
    return '连续 $n 天';
  }

  @override
  String get journalReview => '批改';

  @override
  String get journalReviewAgain => '重新批改';

  @override
  String get journalReviewing => '批改中…';

  @override
  String get journalTooShort => '至少写 20 个字符才能批改。';

  @override
  String get journalDailyLimit => '今天的批改次数已用完，明天再来吧。';

  @override
  String get journalReviewFailed => '暂时无法批改。请检查网络后重试。';

  @override
  String get journalSignIn => '登录后即可批改。';

  @override
  String get journalScoreCaps => '得分';

  @override
  String get journalGrammar => '语法';

  @override
  String get journalSpelling => '拼写';

  @override
  String get journalNaturalness => '自然度';

  @override
  String get journalIssuesCaps => '需要修改';

  @override
  String get journalNoIssues => '没有发现错误，太棒了！';

  @override
  String get journalRewriteCaps => '更自然的写法';

  @override
  String get journalEdited => '批改后你修改过这篇日记。';

  @override
  String get journalCopied => '已复制';

  @override
  String get journalPastCaps => '往日';

  @override
  String get journalEmpty => '还没有日记。写几句今天的事吧！';

  @override
  String get journalReminder => '提醒我写日记';

  @override
  String journalReminderAt(String time) {
    return '每晚 $time';
  }

  @override
  String get journalNoteTitle => '写今天的日记吧 ✍️';

  @override
  String get journalNoteBody => '用英语写几句今天的事，AI 帮你批改。';

  @override
  String get journalFix => '修改';

  @override
  String get dictExplainVi => '越南语释义';

  @override
  String get dictExplainEn => '英文释义';

  @override
  String get dictExplainKo => '韩文释义';

  @override
  String get dictLevelBeginner => '初级';

  @override
  String get dictLevelIntermediate => '中级';

  @override
  String get dictLevelAdvanced => '高级';

  @override
  String get dictSynonymsTitle => '近义词';

  @override
  String get dictAntonymsTitle => '反义词';

  @override
  String get journalStepSpelling => '正在检查拼写…';

  @override
  String get journalStepGrammar => '正在检查语法…';

  @override
  String get journalStepNatural => '正在看是否自然…';

  @override
  String get journalStepRewrite => '正在改写得更自然…';

  @override
  String get topicSheetBody => 'Hifive 从词典中随机挑选适合你水平的该主题单词，你只需选择数量。';

  @override
  String get surpriseSheetBody => 'Hifive 从整本词典中随机挑选适合你水平的单词，你只需选择数量。';

  @override
  String get avatarTitle => '头像';

  @override
  String get avatarBody => '从你的花园里选一株植物。未解锁的植物在花园中解锁后即可使用。';

  @override
  String get avatarNone => '默认';

  @override
  String get avatarLocked => '在花园中解锁这株植物后即可使用。';

  @override
  String get gardenSessions => '专注记录';

  @override
  String gardenSessionsCount(int n) {
    return '$n 次';
  }

  @override
  String get gardenSessionsEmpty => '还没有专注记录';

  @override
  String get gardenSessionsEmptyHint => '开始一次专注，在这段时间种下一棵树。';

  @override
  String get focusOutcomeDone => '已种下';

  @override
  String get focusOutcomeWithered => '已枯萎';

  @override
  String get focusOutcomeCancelled => '已取消';

  @override
  String focusMinutesOf(int minutes, int planned) {
    return '$minutes/$planned 分钟';
  }

  @override
  String get focusBloomedTag => '开花';

  @override
  String get journalApplyFix => '按建议修改';

  @override
  String get journalFixed => '已修改';

  @override
  String journalMarked(int n) {
    return '已标出 $n 处需要修改';
  }

  @override
  String get journalTapWord => '点按单词即可查词并存入卡组。';

  @override
  String get journalProgressCaps => '近 30 天进步';

  @override
  String get journalAverage => '平均分';

  @override
  String journalChangeUp(int n) {
    return '比之前 30 天 +$n';
  }

  @override
  String journalChangeDown(int n) {
    return '比之前 30 天 −$n';
  }

  @override
  String get journalProgressEmpty => '至少批改 2 天的日记，就能看到进步曲线。';

  @override
  String journalWrittenDays(int n) {
    return '写了 $n 天';
  }

  @override
  String journalIssueCount(int n) {
    return '$n 处错误';
  }

  @override
  String get journalProgressNote => '按每天第一次批改计算。';

  @override
  String get journalMonthCaps => '本月日记';

  @override
  String get journalMonthEmpty => '这个月还没有日记。';

  @override
  String get journalPrevMonth => '上个月';

  @override
  String get journalNextMonth => '下个月';

  @override
  String get journalAttemptsCaps => '批改记录';

  @override
  String journalAttempt(int n) {
    return '第 $n 次';
  }

  @override
  String get journalAttemptLatest => '最新';

  @override
  String get journalAttemptText => '批改时的日记';

  @override
  String get journalEdit => '编辑日记';

  @override
  String get journalStepReading => '正在阅读你的日记…';

  @override
  String get gameDueWords => '今天要复习的词';

  @override
  String get dictationTitle => '听写';

  @override
  String get dictationTagline => '听一句话，把听到的打出来，再和原句对照。';

  @override
  String get dictationDailyTip => '每天至少练习30分钟，进步更快！';

  @override
  String get dictationStepListen => '听';

  @override
  String get dictationStepType => '写';

  @override
  String get dictationStepCheck => '改';

  @override
  String get dictationStepSpeak => '朗读';

  @override
  String get dictationLevelsCaps => '按级别';

  @override
  String get dictationTopicsCaps => '按主题';

  @override
  String get dictationMine => '你在学的词的句子';

  @override
  String get dictationMineHint => '来自你的卡组的例句';

  @override
  String get dictationYourLevel => '你的级别';

  @override
  String dictationSentences(int n) {
    return '$n 句';
  }

  @override
  String get dictationPlay => '播放';

  @override
  String get dictationSlow => '慢速';

  @override
  String get dictationHint => '提示';

  @override
  String get dictationTypeHint => '输入你听到的内容…';

  @override
  String get dictationCheck => '检查';

  @override
  String get dictationRetry => '再改改';

  @override
  String get dictationNext => '下一句';

  @override
  String get dictationFinish => '查看结果';

  @override
  String get dictationSpeak => '大声读出来练习发音';

  @override
  String dictationAccuracy(int n) {
    return '正确率 $n%';
  }

  @override
  String get dictationPerfect => '完全正确！';

  @override
  String get dictationMissing => '缺少';

  @override
  String dictationExtra(String words) {
    return '多余：$words';
  }

  @override
  String get dictationResultTitle => '听写完成';

  @override
  String dictationResultPerfect(int n, int total) {
    return '$n/$total 句完全正确';
  }

  @override
  String dictationMinutes(int n) {
    return '听力练习 $n 分钟';
  }

  @override
  String get dictationMissedCaps => '常听错的词';

  @override
  String get dictationAgain => '新练习';

  @override
  String get dictationEmpty => '这个练习还没有句子，换个级别或主题吧。';

  @override
  String get dictationNeedPack => '词典下载中，按级别和主题的练习随后就有。';

  @override
  String get choiceTitle => '选词';

  @override
  String get choiceTagline => '看越南语意思，选出正确的词。';

  @override
  String get choicePlayHint => '10 题 · 答得越快分越高';

  @override
  String get choiceDecksCaps => '你的卡组';

  @override
  String get choiceTopicsCaps => '词典主题';

  @override
  String choiceTimed(int n) {
    return '每题限时 $n 秒';
  }

  @override
  String get choiceRelaxed => '关闭后可不限时慢慢玩。';

  @override
  String get choiceHint => '提示 (−5)';

  @override
  String get choiceTimeUp => '时间到！';

  @override
  String get choiceGreat => '太棒了！';

  @override
  String get choiceGood => '做得好！';

  @override
  String get choiceKeep => '继续加油！';

  @override
  String choiceRight(int n, int total) {
    return '答对 $n/$total';
  }

  @override
  String choiceXp(int n) {
    return '+$n XP';
  }

  @override
  String choiceBest(int n) {
    return '最高 $n';
  }

  @override
  String get choiceNewBest => '新纪录！';

  @override
  String choiceReviewed(int n) {
    return '复习了 $n 个到期单词';
  }

  @override
  String get choiceMissedCaps => '答错的词';

  @override
  String get choiceSave => '保存';

  @override
  String get choiceSaved => '已保存';

  @override
  String get choiceReplayMissed => '重玩答错的词';

  @override
  String get choiceAgain => '再来一局';

  @override
  String get choiceNotEnough => '单词不够，换一个卡组或主题吧。';

  @override
  String get choiceQuit => '退出本局？';

  @override
  String get choiceQuitBody => '本局不计分。已答的单词仍计入复习。';

  @override
  String get gameDueHint => '拼对即算一次复习';

  @override
  String gameReviewed(int n) {
    return '已复习 $n 个到期单词';
  }

  @override
  String get dictPhrasesHint => '点按短语查看释义，并作为单独的卡片学习。';

  @override
  String dictPhraseAdded(String phrase) {
    return '已添加“$phrase”';
  }

  @override
  String get cardMoreExamples => '点按查看下一句';

  @override
  String homeAssignmentFrom(String name) {
    return '新作业 · $name';
  }

  @override
  String homeAssignmentDue(String date, int n) {
    return '截止 $date · $n 个词';
  }

  @override
  String homeAssignmentMore(int n) {
    return '还有 $n 项';
  }

  @override
  String get widgetTitle => '今日复习';

  @override
  String get widgetDue => '个词待复习';

  @override
  String get widgetDone => '今天完成了';

  @override
  String widgetNew(int n) {
    return '+$n 个新词';
  }

  @override
  String widgetTree(int n, int total) {
    return '学习树 · 浇水 $n/$total';
  }

  @override
  String widgetStreak(int n) {
    return '$n 天';
  }

  @override
  String importOtherLanguage(String language) {
    return '这个卡组属于$language。切换到学习$language时，它会出现在你的卡组中。';
  }

  @override
  String listenSoon(String language) {
    return '$language听力视频即将推出。在此之前，可以先练习上面的「听写」。';
  }

  @override
  String topikLevel(int n, String name) {
    return 'TOPIK $n - $name';
  }

  @override
  String get topikBody => '韩国语能力考试（TOPIK）分为 6 级：1–2 级为初级，3–4 级为中级，5–6 级为高级。';

  @override
  String get leaderTitle => '排行榜';

  @override
  String get leaderStudy => '学习';

  @override
  String get leaderFocus => '专注';

  @override
  String get leaderWeek => '本周';

  @override
  String get leaderMonth => '本月';

  @override
  String get leaderStudyHint => '复习卡片、听力和听写的时间';

  @override
  String get leaderFocusHint => '已完成的专注时长';

  @override
  String get leaderJoinTitle => '在排行榜上显示你的名字';

  @override
  String get leaderJoinBody => '大家会看到你的名字、头像和学习时间。你可以随时退出。';

  @override
  String get leaderJoin => '加入';

  @override
  String get leaderLeave => '退出排行榜';

  @override
  String get leaderNeedName => '请先在个人资料中设置名字。';

  @override
  String get leaderSignIn => '在个人资料中登录，即可查看排行榜并与大家比拼。';

  @override
  String get leaderEmpty => '榜上还没有人，来做第一个吧！';

  @override
  String get leaderYou => '你';

  @override
  String leaderRank(int rank) {
    return '第 $rank 名';
  }

  @override
  String get leaderNotRanked => '未上榜';

  @override
  String get leaderFailed => '排行榜加载失败，请重试。';

  @override
  String get leaderAnonymous => '学习者';

  @override
  String get leaderOpenFocus => '专注排行榜';

  @override
  String get leaderOpenStudy => '学习排行榜';

  @override
  String get leaderOpenHint => '看看本周谁最努力';

  @override
  String get leaderCircle => '排行榜';

  @override
  String get homeWhatToLearn => '不知道今天学什么？';

  @override
  String get homeAskAi => '让 AI 为你推荐';

  @override
  String get coachScanTitle => 'AI 正在分析你今天的学习';

  @override
  String get coachScanReady => '这是给你的建议';

  @override
  String coachScanDue(int n) {
    return '$n 个单词等待复习';
  }

  @override
  String get coachScanNoDue => '没有需要复习的单词';

  @override
  String get coachScanReviewed => '今天已经复习过单词';

  @override
  String get coachScanListened => '今天已经练过听力';

  @override
  String get coachScanNotListened => '今天还没练听力';

  @override
  String get coachScanJournal => '今天的日记已写';

  @override
  String get coachScanNoJournal => '今天的日记还没写';

  @override
  String coachScanStreak(int n) {
    return '连续学习 $n 天';
  }

  @override
  String get coachScanNoStreak => '还没有连续学习';

  @override
  String get vocabGamesTitle => '单词游戏';

  @override
  String get vocabGamesTagline => '边玩边记，记得更久';

  @override
  String get vocabGamesPromo => '拼字、选词，记得更牢';

  @override
  String gameBest(int n) {
    return '最高 $n';
  }

  @override
  String get gameSetupFlow => '选择要拼的单词';

  @override
  String get flowNoWords => '这里没有可拼的单词：单词至少需要 2 个字母或音节。';

  @override
  String get gameAgain => '再玩一次';

  @override
  String get dictationRecordedCaps => '真人录音';

  @override
  String get dictationRecordedHint => '对话、新闻、考试练习……每课在打开时下载。';

  @override
  String get dictationRecordedLoading => '正在加载课程……';

  @override
  String dictationLessonCount(int n) {
    return '$n 课';
  }

  @override
  String dictationSentenceCount(int n) {
    return '$n 句';
  }

  @override
  String get dictationAllLevels => '全部';

  @override
  String dictationAudioDownloading(int percent) {
    return '正在下载音频……$percent%';
  }

  @override
  String get dictationAudioFailed => '无法下载本课音频。请检查网络后重试。';

  @override
  String get dictationStorage => '已下载的音频';

  @override
  String get dictationStorageTitle => '删除已下载的音频？';

  @override
  String dictationStorageText(String size) {
    return '已下载的音频占用 $size。再次打开课程时会重新下载。';
  }

  @override
  String get dictationStorageDelete => '删除';

  @override
  String get dictationCourseConversations => '日常对话';

  @override
  String get dictationCourseStories => '短篇故事';

  @override
  String get dictationCourseKids => '儿童故事';

  @override
  String get dictationCourseNumbers => '数字和字母';

  @override
  String get dictationCourseSpelling => '拼写名字';

  @override
  String get dictationCourseNews => '新闻';

  @override
  String get dictationCourseMedical => '医学英语（OET）';

  @override
  String get dictationCourseYoutube => 'YouTube 视频';

  @override
  String get listenTabListen => '听力理解';

  @override
  String get listenTabIntro => '完整收听播客和视频，抓住大意。';

  @override
  String get dictationContinueCaps => '继续学习';

  @override
  String get dictationSentencesCaps => '短句 · 机器语音';

  @override
  String get dictationSentencesHint => '词典例句，由设备朗读，按级别或主题选择。';

  @override
  String get zoomLetters => '字母大小';

  @override
  String get deckGeneratingTitle => '正在生成词组';

  @override
  String deckGeneratingBody(int n) {
    return '正在为你挑选 $n 个单词……';
  }

  @override
  String get deckGeneratingPlay => '等太久？玩井字棋';

  @override
  String get deckReadyBanner => '词组已准备好！';

  @override
  String get ticCaps => '井字棋';

  @override
  String get ticYourTurn => '轮到你了';

  @override
  String get ticBotTurn => '轮到机器';

  @override
  String get ticYouWin => '你赢了！🎉';

  @override
  String get ticBotWin => '机器赢了！🤖';

  @override
  String get ticDraw => '平局！🤝';

  @override
  String get ticYou => '你';

  @override
  String get ticBot => '机器';

  @override
  String get ticAgain => '再玩一次';

  @override
  String get ticMedium => '中等';

  @override
  String get deckReviewTitle => '选择单词';

  @override
  String get deckReviewCaps => '单词列表';

  @override
  String deckReviewSelected(int n, int total) {
    return '已选 $n/$total';
  }

  @override
  String get deckReviewAll => '全选';

  @override
  String get deckReviewNone => '全部取消';

  @override
  String deckReviewAdd(int n) {
    return '添加 $n 个单词';
  }

  @override
  String get deckCreateEmpty => '或创建空卡组，自己添加单词';

  @override
  String get helpTips => '小贴士';

  @override
  String get flowTipRotate => '横屏时字母更大，更好拖动';

  @override
  String get flowTipZoom => '拖动字母下方的刻度尺来放大或缩小';

  @override
  String get flowTipHint => '点“提示”查看首字母';

  @override
  String get choiceHowToTitle => '选词怎么玩';

  @override
  String get choiceGoalBody => '看越南语意思，从四个选项中选出正确的单词。';

  @override
  String get choicePointsTitle => '计分';

  @override
  String get choicePointsBody => '答对得 10 分，答得快加分。连对 3 题 ×1.5，连对 5 题 ×2。';

  @override
  String get choiceReviewTitle => '复习';

  @override
  String get choiceReviewBody => '到期的单词答对后算作一次复习。';

  @override
  String get choiceTipTimer => '开启计时：每题 10 秒';

  @override
  String get choiceTipHint => '提示（−5）会显示带空格的例句';

  @override
  String get choiceTipMissed => '一局结束后重玩答错的单词';

  @override
  String get helpTryIt => '点一个选项';

  @override
  String get journalReviewReady => '日记已批改完成！';

  @override
  String get dictationAudioReady => '听力课已下载完成！';

  @override
  String get readAloudStart => '朗读';

  @override
  String get readAloudStop => '停止';

  @override
  String get readAloudListening => '正在听……读完后点停止';

  @override
  String get readAloudPerfect => '每个词都读对了！';

  @override
  String get readAloudAgain => '再读一遍';

  @override
  String get readAloudCompare => '先听原声，再听你的';

  @override
  String get readAloudNothing => '没有听到声音。请大声一点，靠近麦克风再试。';

  @override
  String get readAloudFailed => '无法开始录音，请再试一次。';

  @override
  String get readAloudInterrupted => '录音被打断了，请再读一遍。';

  @override
  String get readAloudDenied => 'hifive 需要麦克风和语音识别来检查你的发音。你可以在设置中开启。';

  @override
  String get readAloudSettings => '打开设置';

  @override
  String readAloudScore(int n) {
    return '读对 $n%';
  }

  @override
  String get shadowTitle => '跟读';

  @override
  String get shadowAlong => '同步跟读';

  @override
  String get shadowAfter => '听完再说';

  @override
  String get shadowAlongHint => '点麦克风：句子开始播放，你同步跟着说';

  @override
  String get shadowAfterHint => '先听句子，再点麦克风照样说一遍';

  @override
  String get shadowUnsupported => '逐句听并跟读；这部手机暂不支持评分';

  @override
  String shadowPace(int n) {
    return '语速为原声的 $n%';
  }

  @override
  String shadowLag(String s) {
    return '落后 $s 秒';
  }

  @override
  String get speakTitle => '4-3-2 口语';

  @override
  String get speakIntro => '就同一个话题说三遍：4 分钟、3 分钟、再 2 分钟。同样的内容，每一轮时间更短，你会越说越流利。';

  @override
  String get speakSoon => '该语言的口语话题即将推出。';

  @override
  String get speakPickTopic => '选择话题';

  @override
  String get speakUnsupported => '这部手机暂不支持录音和语音识别，因此无法使用 4-3-2。';

  @override
  String get speakIdeas => '思路提示';

  @override
  String get speakPrep => '先看提示，想想要说什么。准备好后开始第一轮，一直说到时间结束。';

  @override
  String get speakFinishEarly => '提前结束';

  @override
  String get speakListening => '正在听……一直说到时间结束';

  @override
  String get speakNextHint => '下一轮：用更短的时间说同样的内容，少停顿。';

  @override
  String get speakWpm => '词/分钟';

  @override
  String get speakPauses => '停顿';

  @override
  String get speakFillers => '填充词';

  @override
  String get speakDone => '三轮全部完成！';

  @override
  String get speakAskAi => '获取 AI 点评';

  @override
  String get speakAgain => '再练一次这个话题';

  @override
  String get speakFluency => '流利度';

  @override
  String get speakVocabulary => '词汇';

  @override
  String get speakGrammar => '语法';

  @override
  String get speakErrLimit => '今天的点评次数已用完，明天再来吧。';

  @override
  String get speakErrLength => '说的内容太少，无法点评。';

  @override
  String get speakErrUnauthorized => '请重新登录以获取点评。';

  @override
  String get speakErrUnavailable => '暂时无法点评，请稍后再试。';

  @override
  String speakMinutes(int n) {
    return '$n 分钟';
  }

  @override
  String speakStartRound(int n, int minutes) {
    return '开始第 $n 轮 · $minutes 分钟';
  }

  @override
  String speakRoundDone(int n) {
    return '第 $n 轮完成！';
  }

  @override
  String speakPlayRound(int n) {
    return '重听第 $n 轮';
  }

  @override
  String get combineTitle => '句子合并';

  @override
  String get combineCard => '把短句合并成一个更好的句子';

  @override
  String get combineIntro =>
      '把几个短句合并成一句，保留所有意思。每组练习一种句型：and/but/so、because、although、who/which……正确答案不止一个，AI 会批改你的句子。';

  @override
  String get combineSoon => '该语言的句子合并练习即将推出。';

  @override
  String get combineAsk => '合并成一句：';

  @override
  String get combineHint => '写出合并后的句子……';

  @override
  String get combineOffline => '暂时无法用 AI 批改，请对照参考答案。';

  @override
  String get combineLimit => '今天的 AI 批改次数已用完，请对照参考答案。';

  @override
  String get combineBetter => '修改后';

  @override
  String get combineOthers => '其他写法';

  @override
  String combinePattern(String words) {
    return '练习：$words';
  }

  @override
  String combineRight(int n) {
    return '正确！$n%';
  }

  @override
  String combineScore(int n) {
    return '得分 $n%';
  }

  @override
  String get readingTitle => 'SQ3R 阅读';

  @override
  String get readingIntro => '五步阅读，记得更牢：浏览、自己提问、细读、合上文章凭记忆总结，然后在 1、3、7……天后复习。';

  @override
  String get readingCoursesCaps => '选择文章';

  @override
  String get readingNoTexts => '手机上还没有文章，请联网下载。';

  @override
  String get sq3rSurvey => '浏览';

  @override
  String get sq3rQuestion => '提问';

  @override
  String get sq3rRead => '阅读';

  @override
  String get sq3rRecite => '复述';

  @override
  String get sq3rReview => '复习';

  @override
  String get readingSurveyTip => '浏览：标题、长度、开头几句。读之前先猜猜文章讲什么。';

  @override
  String get readingOpening => '开头';

  @override
  String get readingNextQuestion => '下一步：提问';

  @override
  String get readingQuestionTip => '写下 1–3 个你希望文章回答的问题。带着目的阅读记得更牢。';

  @override
  String get readingNextRead => '下一步：阅读';

  @override
  String get readingReadTip => '仔细阅读，寻找答案。点一个词可以查词并保存。';

  @override
  String get readingNextRecite => '读完了，合上文章';

  @override
  String get readingReciteTip => '不看原文：总结你记得的内容并回答自己的问题。AI 会和原文对比。';

  @override
  String get readingReviewTip => '复习：不打开原文，写下你还记得的内容。';

  @override
  String get readingSummaryHint => '用自己的话总结……';

  @override
  String get readingErrLength => '再多写一点，AI 才能对比。';

  @override
  String get readingErrLimit => '今天的 AI 批改次数已用完，请对照下面的原文。';

  @override
  String get readingErrOffline => '暂时无法用 AI 批改，请对照下面的原文。';

  @override
  String get readingCoverage => '记住的要点';

  @override
  String get readingAccuracy => '准确度';

  @override
  String get readingMissed => '遗漏的要点';

  @override
  String get readingMistakes => '记错的地方';

  @override
  String get readingAnswers => '文章对你问题的回答';

  @override
  String get readingCompare => '原文';

  @override
  String get readingDone => '完成';

  @override
  String get readingYourQuestions => '你的问题';

  @override
  String readingDueCaps(int n) {
    return '今天复习（$n）';
  }

  @override
  String readingTextCount(int n) {
    return '$n 篇';
  }

  @override
  String readingMinutes(int n) {
    return '阅读 $n 分钟';
  }

  @override
  String readingParagraphs(int n) {
    return '$n 段';
  }

  @override
  String readingNextReview(String date) {
    return '$date 复习';
  }

  @override
  String get recallTitle => '回想单词';

  @override
  String get recallBody => '看越南语意思，打出单词：比翻卡更难，记得更牢。';

  @override
  String get recallAsk => '哪个词的意思是';

  @override
  String get recallTypeHint => '输入单词…';

  @override
  String get recallHint => '提示';

  @override
  String get recallGiveUp => '想不起来';

  @override
  String get recallRight => '正确！';

  @override
  String get recallWrong => '正确的词是';

  @override
  String get recallSpeak => '听单词';

  @override
  String get recallEmpty => '还没有学过的单词可回想。先用翻卡学几个词吧。';

  @override
  String get recallPractice => '今天没有到期的单词：这是对即将到期单词的额外练习，不会改变复习计划。';

  @override
  String recallDone(int right, int total) {
    return '回想对 $right/$total 个';
  }

  @override
  String get practiceListenTag => '听力';

  @override
  String get practiceListenTitle => '听力';

  @override
  String get practiceListenBlurb => '播客、视频，以及真人发音的逐句听写。';

  @override
  String get practiceShadowTag => '发音';

  @override
  String get practiceShadowTitle => '跟读';

  @override
  String get practiceShadowBlurb => '听母语者发音并跟读，逐词评分，并测语速和延迟。';

  @override
  String get practiceTalkTag => '口语';

  @override
  String get practiceTalkTitle => '口语练习';

  @override
  String get practiceTalkBlurb => '4-3-2 方法：一个话题，4、3、2 分钟三轮，AI 点评。';

  @override
  String get practiceReadTag => '阅读';

  @override
  String get practiceReadTitle => '阅读理解';

  @override
  String get practiceReadBlurb => '用 SQ3R 读故事、新闻和 TED-Ed：阅读、凭记忆总结、复习。';

  @override
  String get practiceCombineTag => '写作';

  @override
  String get practiceCombineTitle => '合并句子';

  @override
  String get practiceCombineBlurb => '把短句合并成更好的一句，AI 逐句批改。';

  @override
  String get shadowingIntro => '选择一个录音课程：每句先听母语者发音，再跟读。';

  @override
  String get scanTranslate => '翻译整句';

  @override
  String get scanTranslateLimit => '今天的整句翻译次数已用完。';

  @override
  String get scanTranslateSignIn => '登录后即可翻译整句。';

  @override
  String get scanTranslateFailed => '暂时无法翻译这句话，请稍后再试。';
}
