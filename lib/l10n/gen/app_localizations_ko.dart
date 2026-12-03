// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appLanguageTitle => '앱 언어';

  @override
  String get appLanguageSystem => '기기 언어 사용';

  @override
  String get appLanguageHint => '앱의 글자에 적용됩니다. 수업 내용은 그대로입니다.';

  @override
  String get comingSoon => '곧 출시';

  @override
  String get loading => '불러오는 중...';

  @override
  String get loadFailedTitle => '콘텐츠를 불러오지 못했어요';

  @override
  String get loadFailedSubtitle => '네트워크 연결을 확인한 후 다시 시도하세요.';

  @override
  String get retry => '다시 시도';

  @override
  String get emptyTitle => '아직 콘텐츠가 없어요';

  @override
  String get emptySubtitle => '다른 카테고리를 고르거나 새로고침하세요.';

  @override
  String get leave => '나가기';

  @override
  String get stay => '머무르기';

  @override
  String get close => '닫기';

  @override
  String get back => '뒤로';

  @override
  String get exitGame => '게임 종료';

  @override
  String get vietnamFlag => '베트남 국기';

  @override
  String get greetingNight => '좋은 밤 되세요,';

  @override
  String get greetingMorning => '좋은 아침이에요,';

  @override
  String get greetingAfternoon => '좋은 오후예요,';

  @override
  String get greetingEvening => '좋은 저녁이에요,';

  @override
  String get coachTitle => 'HIFIVE와 함께';

  @override
  String coachReview(int n, int m) {
    return '복습할 단어 $n개가 기다려요. $m분이면 끝나요!';
  }

  @override
  String coachReviewEvening(int n, int m) {
    return '하루가 끝나기 전에 남은 단어 $n개를 복습할까요? $m분이면 돼요.';
  }

  @override
  String coachNewWords(int n) {
    return '오늘 새 단어를 같이 배워 볼까요? $n개가 기다려요.';
  }

  @override
  String get coachListen => '오늘은 아직 듣기를 안 했어요. 짧게 들으며 귀를 풀어요!';

  @override
  String get coachJournal => '오늘 일기를 몇 줄 써 봐요. 제가 첨삭해 줄게요.';

  @override
  String get coachJournalEvening => '하루가 거의 끝났어요. 오늘 하루를 몇 문장으로 들려줄래요?';

  @override
  String get coachCheckJournal => '일기를 썼네요! 고칠 곳이 있는지 봐 줄게요.';

  @override
  String coachKeepStreak(int n) {
    return '$n일 연속 기록이 끊기려고 해요! 단어 몇 개만 복습하면 지킬 수 있어요.';
  }

  @override
  String get coachAllDone => '대단해요! 오늘 단어, 듣기, 일기를 모두 했어요.';

  @override
  String get coachRest => '늦었어요, 이제 쉬어요. 내일 또 해요!';

  @override
  String coachActionReview(int n) {
    return '$n개 복습';
  }

  @override
  String get coachActionLearn => '새 단어 배우기';

  @override
  String get coachActionListen => '듣기';

  @override
  String get coachActionJournal => '일기 쓰기';

  @override
  String get coachActionCheck => '첨삭받기';

  @override
  String get coachActionStreak => '기록 지키기';

  @override
  String get coachLater => '나중에';

  @override
  String get coachTaskVocab => '단어';

  @override
  String get coachTaskListen => '듣기';

  @override
  String get coachTaskJournal => '일기';

  @override
  String get homeModesTitle => '학습 모드';

  @override
  String get homeModesSubtitle => '듣기, 말하기, 읽기, 쓰기, 발음을 AI 피드백과 함께.';

  @override
  String get homeSuggestTitle => 'Hifive 추천';

  @override
  String get homeSuggestSubtitle => '더 빨리 배울 수 있도록 엄선한 주제예요.';

  @override
  String get topicSurprise => '놀라게 해 줘';

  @override
  String get topicTravel => '여행';

  @override
  String get topicBusiness => '비즈니스';

  @override
  String get topicFood => '음식';

  @override
  String get topicShopping => '쇼핑';

  @override
  String get topicHealth => '건강';

  @override
  String get topicSocial => '사회';

  @override
  String get topicLife => '일상';

  @override
  String get topicEntertainment => '엔터테인먼트';

  @override
  String get home101Body => 'Hifive에 대해 알아야 할 모든 것과 효과적으로 공부하는 방법이에요.';

  @override
  String get openFlashcards => '플래시카드 열기';

  @override
  String get flashPromoTitle => '단어\n플래시카드';

  @override
  String get flashPromoBody => '새 단어를 저장하고\n간격 반복으로 복습하며\n매일 진도를 확인하세요.';

  @override
  String get sampleResilientMeaning => '회복력 있는';

  @override
  String get sampleAcquireMeaning => '습득하다';

  @override
  String get tryNow => '지금 해보기';

  @override
  String get flowTagline => '글자를 배열해 단어 만들기';

  @override
  String get modeGrammarBlurb => '짧은 문장으로 빠르게 오류를 고쳐요.';

  @override
  String get modeWritingBlurb => '번역과 문단 쓰기를\n연습해요.';

  @override
  String get modeChatBlurb => '다양한 상황을\n연습해요.';

  @override
  String get explore => '둘러보기';

  @override
  String get modeWritingTitle => '문단 쓰기';

  @override
  String get modeGrammarTitle => '문장 고치기';

  @override
  String get modeChatTitle => '대화';

  @override
  String get modeWritingCategory => '쓰기';

  @override
  String get modeGrammarCategory => '문법';

  @override
  String get modeChatCategory => '회화';

  @override
  String get modeWritingHeadline => '나만의';

  @override
  String get modeGrammarHeadline => '탄탄한';

  @override
  String get modeChatHeadline => '실전';

  @override
  String get modeWritingAccent => '이야기 쓰기';

  @override
  String get modeGrammarAccent => '문법 다지기';

  @override
  String get modeChatAccent => '회화 연습';

  @override
  String get modeWritingAction => '시작하기';

  @override
  String get modeGrammarAction => '빠르게 고치기';

  @override
  String get modeChatAction => '채팅 시작';

  @override
  String get menuInsight => '인사이트';

  @override
  String get menuPlus => 'Hifive Plus 업그레이드';

  @override
  String get menuFlashcards => '플래시카드 학습';

  @override
  String get menuStreak => '내 연속 학습';

  @override
  String get menuGame => '단어 게임';

  @override
  String get streakLabel => '연속:';

  @override
  String streakDays(int count) {
    return '$count일';
  }

  @override
  String get menu => '메뉴';

  @override
  String get profileTitle => '프로필';

  @override
  String get profileStudying => '학습 중';

  @override
  String get profileGeneral => '일반 설정';

  @override
  String get profileEdit => '프로필 편집';

  @override
  String get profileLessonSettings => '수업 설정';

  @override
  String get profileVoice => '음성';

  @override
  String get profileAppearance => '화면 스타일';

  @override
  String get profileNotifications => '알림';

  @override
  String get profileSubscription => '구독';

  @override
  String get profileRedeem => '쿠폰 코드 입력';

  @override
  String get profileInvite => '친구 초대';

  @override
  String get profileRate => '앱 평가하기';

  @override
  String get profileOther => '기타';

  @override
  String get profileFeedback => '의견 보내기';

  @override
  String get profileTerms => '서비스 약관';

  @override
  String get profilePrivacy => '개인정보 처리방침';

  @override
  String get notSignedIn => '로그인하지 않았어요.';

  @override
  String get signOutTitle => '로그아웃할까요?';

  @override
  String get signOutSynced => '학습 기록은 계정에 저장되어 있으며 이 기기에서는 삭제돼요.';

  @override
  String get signOutLocal => '이 기기의 학습 기록은 그대로 남아요.';

  @override
  String get signOut => '로그아웃';

  @override
  String get cancel => '취소';

  @override
  String get syncUnfinishedTitle => '동기화가 끝나지 않았어요';

  @override
  String get syncUnfinishedBody =>
      '일부 변경 사항이 아직 계정에 저장되지 않아 사라져요. 그래도 로그아웃할까요?';

  @override
  String get signOutAnyway => '그래도 로그아웃';

  @override
  String get cannotOpenHere => '이 기기에서는 아직 열 수 없어요.';

  @override
  String get planFree => '무료';

  @override
  String get trialLine1 => '업그레이드하고 한도를 늘리세요';

  @override
  String get trialLine2 => '새 기능을 먼저 만나보세요';

  @override
  String get trialLine3 => 'AI의 모든 기능을 열어보세요';

  @override
  String get trialTitle => 'Hifive Plus 체험하기';

  @override
  String get upgrade => '업그레이드';

  @override
  String get footerMotto => '매일 조금씩 배워요';

  @override
  String get footerCredit => '베트남에서 Anz가 디자인하고 개발했어요';

  @override
  String get redeemOffer => '혜택 받기';

  @override
  String get redeemCodeHint => '코드';

  @override
  String get redeemLocalNote => '이 버전은 App Store에 연결하거나 코드를 사용할 수 없어요.';

  @override
  String get continueAction => '계속';

  @override
  String get optionalHint => '선택 사항';

  @override
  String get send => '보내기';

  @override
  String get reviewLocalNote => '이 버전은 리뷰를 어디에도 보내지 않아요.';

  @override
  String get writeReview => '리뷰 작성';

  @override
  String get appCategoryEducation => '교육';

  @override
  String get tapToRate => '탭하여 평가:';

  @override
  String get reviewTitleField => '제목';

  @override
  String get reviewBodyField => '리뷰';

  @override
  String get addNickname => '닉네임 추가';

  @override
  String get saveChanges => '변경 사항 저장';

  @override
  String get displayName => '표시 이름';

  @override
  String get emailAddress => '이메일 주소';

  @override
  String get noEmail => '이메일이 없는 계정이에요';

  @override
  String get signedInWith => '로그인 방식';

  @override
  String get notSignedInShort => '로그인 안 됨';

  @override
  String get connected => '연결됨';

  @override
  String get dangerZone => '위험 구역';

  @override
  String get deleteAccount => '계정 삭제';

  @override
  String get deleteAccountBody => '모든 데이터를 영구 삭제해요';

  @override
  String get countryUS => '미국';

  @override
  String get countryUK => '영국';

  @override
  String get countryAU => '호주';

  @override
  String get voiceHowTo => '음성 설정 방법';

  @override
  String get voiceEngineBody =>
      'Hifive는 Apple의 뉴럴 오디오 기술로 가장 자연스럽고 생생한 듣기 경험을 제공해요.';

  @override
  String get voiceModels => '음성 모델';

  @override
  String get voiceNormal => '보통';

  @override
  String get voiceStep1Title => '설정 열기';

  @override
  String get voiceStep1Body => 'iPhone 홈 화면에서 설정 앱을 여세요.';

  @override
  String get voiceStep2Title => '손쉬운 사용으로 이동';

  @override
  String get voiceStep2Body => '설정 목록에서 손쉬운 사용을\n찾아 누르세요.';

  @override
  String get voiceStep3Title => '읽기 및 말하기 열기';

  @override
  String get voiceStep3Body => '\'읽기 및 말하기\'에서 \'음성\'을 선택하세요.';

  @override
  String get voiceStep4Title => '프리미엄 또는 향상된 음성 받기';

  @override
  String get voiceStep4Body =>
      '\'영어\'를 선택하고 음성(예: Ava, Tom)을 고른 뒤 \'프리미엄\' 또는 \'향상된\' 버전을 내려받으세요.';

  @override
  String get voiceHelpIntro =>
      '최고의 듣기 경험을 위해 iPhone에서 Apple의 고품질 뉴럴 음성을 내려받으세요.';

  @override
  String get appearanceTitle => '화면 스타일';

  @override
  String get styleRegular => '기본';

  @override
  String get styleMono => '모노';

  @override
  String get styleMinimal => '미니멀';

  @override
  String get styleGlass => '글래스';

  @override
  String get pushNotifications => '푸시 알림';

  @override
  String get notEnabledInSettings => '설정에서 켜지지 않았어요';

  @override
  String get cannotOpenSettings => '설정을 열 수 없어요.';

  @override
  String get settingsAction => '설정';

  @override
  String get smartReminders => '스마트 알림';

  @override
  String get smartRemindersBody =>
      'hifive가 곧 잊을 단어를 미리 계산해요. 알림 시간에 복습할 단어가 있으면 개수와 예상 시간을, 없는 날에는 새 단어 몇 개를 추천해 드려요.';

  @override
  String get lessonSettingsTitle => '수업 설정';

  @override
  String get inputColor => '입력창 색상';

  @override
  String get hintSettings => '힌트 설정';

  @override
  String get alwaysShowHints => '힌트 항상 표시';

  @override
  String get showHintsWithoutTap => '탭하지 않아도\n힌트 단어 표시';

  @override
  String get typeTranslation => '번역을 입력하세요...';

  @override
  String get chooseLevel => '레벨 선택';

  @override
  String get confirm => '확인';

  @override
  String get cefrBody => '유럽 언어 공통 참조 기준(CEFR)은 초급부터 숙련까지 6단계로 나뉘어요.';

  @override
  String get levelAiNote => 'AI가 수준에 맞춰 글을 만들어요. 가장 알맞은 레벨을 고르세요.';

  @override
  String get yourLevel => '나의 레벨';

  @override
  String get noCourses => '아직 과정이 없어요';

  @override
  String get comeBackLater => '나중에 다시 확인해 주세요.';

  @override
  String get studyLanguage => '학습 언어';

  @override
  String get chooseStudyLanguage => '배울 언어 선택';

  @override
  String get studyLanguageBody => 'Hifive는 현재 최대 4개 언어를 지원하며 앞으로 더 늘어나요.';

  @override
  String get languagesSection => '언어';

  @override
  String get currentLevel => '현재 레벨';

  @override
  String get languageSoonTag => '곧 출시';

  @override
  String get continueWithApple => 'Apple로 계속하기';

  @override
  String get continueWithGoogle => 'Google로 계속하기';

  @override
  String introPage(int index, int count) {
    return '소개 $count개 중 $index번째';
  }

  @override
  String get agreePrefix => '계속하면 ';

  @override
  String get agreeTerms => '이용약관';

  @override
  String get agreeAnd => ' 및 ';

  @override
  String get agreeSuffix => '에 동의하게 됩니다.';

  @override
  String get cannotOpenTerms => '서비스 약관을 열 수 없어요.';

  @override
  String get loadingYourData => '데이터를 불러오는 중';

  @override
  String get loadingYourDataDetail => '계정의 학습 기록을 이 기기로 가져오고 있어요.';

  @override
  String get signingIn => '로그인 중';

  @override
  String get authWrongCredentials => '이메일 또는 비밀번호가 올바르지 않아요.';

  @override
  String get authEmailInUse => '이미 가입된 이메일이에요. 로그인해 주세요.';

  @override
  String get authWeakPassword => '비밀번호는 6자 이상이어야 해요.';

  @override
  String get authInvalidEmail => '올바른 이메일이 아니에요.';

  @override
  String get authTooManyRequests => '시도가 너무 많아요. 잠시 후 다시 시도하세요.';

  @override
  String get authNetwork => '인터넷에 연결되어 있지 않아요. 다시 시도하세요.';

  @override
  String get authUnavailable => '이 로그인 방법은 아직 사용할 수 없어요.';

  @override
  String get authUnknown => '로그인하지 못했어요. 다시 시도하세요.';

  @override
  String get sceneWritingTitle => '많이 쓰고,\n한 문장씩 고치기';

  @override
  String get sceneWritingBody => '배우는 언어로 쓰고 문장마다 바로 피드백을 받아요.';

  @override
  String get sceneChatTitle => '틀려도 괜찮은\n대화 연습';

  @override
  String get sceneChatBody => '상황별 대화를 연습하고, 실수는 부드럽게 알려 드려요.';

  @override
  String get sceneWordsTitle => '새 단어를\n더 오래 기억';

  @override
  String get sceneWordsBody => '잊어버리기 직전에 카드가 복습하라고 알려 줘요.';

  @override
  String get demoSourceLanguage => '한국어';

  @override
  String get demoSourceSentence => '이번 주말에 바다에 가자!';

  @override
  String get demoYouWrote => '내가 쓴 문장';

  @override
  String get demoNatural => '자연스러움 · 96';

  @override
  String get demoPastTense => '과거형: go → went';

  @override
  String get demoRememberMeaning => '기억하다';

  @override
  String get rateHard => '어려움';

  @override
  String get rateOkay => '괜찮음';

  @override
  String get rateEasy => '쉬움';

  @override
  String reviewInDays(int count) {
    return '$count일 후 복습';
  }

  @override
  String preparingSavingProfile(String name) {
    return '$name님의 프로필 저장 중';
  }

  @override
  String preparingChoosingLessons(String level) {
    return '$level 레벨 수업 고르는 중';
  }

  @override
  String get preparingSorting => '목표에 맞게 정리하는 중';

  @override
  String get preparingDetail => '조금만 기다려 주세요.';

  @override
  String get finish => '완료';

  @override
  String get continueStep => '계속';

  @override
  String stepOf(int step, int count) {
    return '$count단계 중 $step단계';
  }

  @override
  String get nameStepTitle => '안녕하세요!';

  @override
  String get nameStepAccent => '이름이 뭐예요?';

  @override
  String get nameStepBody => 'Hifive가 이 이름으로 불러 드려요. 프로필에서 바꿀 수 있어요.';

  @override
  String get yourName => '이름';

  @override
  String get levelLineA1 => '몇몇 단어와 인사말을 알아요.';

  @override
  String get levelLineA2 => '자신에 대한 간단한 문장을 쓸 수 있어요.';

  @override
  String get levelLineB1 => '익숙한 주제로 짧은 글을 쓸 수 있어요.';

  @override
  String get levelLineB2 => '근거를 들어 꽤 자연스럽게 의견을 말해요.';

  @override
  String get levelLineC1 => '공부와 업무에 맞게 조리 있게 써요.';

  @override
  String get levelLineC2 => '원어민에 가까워요.';

  @override
  String get levelStepTitle => '현재';

  @override
  String get levelStepAccent => '레벨은 어느 정도예요?';

  @override
  String get levelStepBody => '이 레벨부터 수업이 시작돼요. 잘 모르겠다면 한 단계 낮게 고르세요.';

  @override
  String get goalDaily => '일상 대화';

  @override
  String get goalDailyBody => '매일 나누는 대화';

  @override
  String get goalTravel => '여행';

  @override
  String get goalTravelBody => '길 묻기, 음식 주문';

  @override
  String get goalWork => '업무';

  @override
  String get goalWorkBody => '이메일, 회의, 발표';

  @override
  String get goalExam => '자격시험';

  @override
  String get goalExamBody => 'IELTS, TOEIC, TOEFL';

  @override
  String get goalStudy => '유학';

  @override
  String get goalStudyBody => '강의, 에세이';

  @override
  String get goalWriting => '글쓰기 향상';

  @override
  String get goalWritingBody => '명확한 문장, 적은 실수';

  @override
  String get goalMedia => '영화와 음악';

  @override
  String get goalMediaBody => '자막 없이 이해하기';

  @override
  String get goalFamily => '가족과 함께';

  @override
  String get goalFamilyBody => '아이, 가족과 함께 배우기';

  @override
  String get goalStepTitle => '무엇을 위해';

  @override
  String get goalStepAccent => '배우나요?';

  @override
  String goalPickUpTo(int max) {
    return '목표를 최대 $max개 고르세요.';
  }

  @override
  String goalPicked(int count, int max) {
    return '목표 $max개 중 $count개 선택함.';
  }

  @override
  String get welcomeStepTitle => '환영해요';

  @override
  String get welcomeStepAccent => 'Hifive에 오신 걸';

  @override
  String get welcomeStepBody =>
      '매일 쓰고, 말하고, 단어를 복습하며 외국어를 배워요. 복습과 집중 시간이 쌓일수록 정원에 나무가 자라요.';

  @override
  String get practiceWriting => '문단 쓰기';

  @override
  String get practiceWritingBody => '좋아하는 주제로 한 문장씩 번역하고 다시 써요.';

  @override
  String get practiceGrammar => '문장 고치기';

  @override
  String get practiceGrammarBody => '짧은 문장을 빠르게 고치고 왜 틀렸는지 알아봐요.';

  @override
  String get practiceChat => '대화';

  @override
  String get practiceChatBody => '실제 상황 속 역할극을 해요.';

  @override
  String get practiceCards => '단어 카드';

  @override
  String get practiceCardsBody => '새 단어를 저장하고 잊기 직전에 복습해요.';

  @override
  String get practiceGarden => '정원과 집중';

  @override
  String get practiceGardenBody => '단어 복습과 집중으로 나무를 키워요.';

  @override
  String get gardenStepTitle => '매일 조금씩 복습하면';

  @override
  String get gardenStepAccent => '정원이 푸르러져요';

  @override
  String get gardenStepBody =>
      '새 단어나 복습할 단어를 하나 복습할 때마다 물 한 방울, 하루 최대 5방울이에요. 서로 다른 3일 동안 물을 주면 정원에 나무가 자라요.';

  @override
  String get gardenDemoCaps => '자라는 공부 나무';

  @override
  String gardenDemoSpecies(String species) {
    return '$species · 바꾸기';
  }

  @override
  String gardenDemoDay(int n) {
    return '$n일째';
  }

  @override
  String get gardenDemoNextDay => '오늘 5방울 완료 · 다음 날로';

  @override
  String gardenDemoPlanted(String species) {
    return '정원에 $species 나무가 자랐어요';
  }

  @override
  String get gardenDemoCollection => '베트남과 세계 곳곳의 나무 30종, 꾸준히 공부하면 하나씩 열려요.';

  @override
  String get focusStepTitle => '휴대폰을 내려놓으면';

  @override
  String get focusStepAccent => '나무가 자라요';

  @override
  String get focusStepBody =>
      '공부, 글쓰기, 일할 때 타이머를 켜세요. 집중하는 동안 나무가 자라고, Hifive를 30초 넘게 떠나면 시들어요.';

  @override
  String get focusDemoTry => '해 보기';

  @override
  String get focusDemoLeave => '앱 나가 보기';

  @override
  String get focusDemoReturn => 'Hifive로 돌아가기';

  @override
  String focusDemoWarnBody(int seconds) {
    return '나무를 지키려면 $seconds초 안에 Hifive로 돌아오세요.';
  }

  @override
  String get focusDemoAgain => '다시 해 보기';

  @override
  String get focusFactShieldTitle => '다른 앱은 자동으로 차단';

  @override
  String get focusFactShieldBody => '시작을 누르면 방해되는 앱이 집중이 끝날 때까지 차단돼요.';

  @override
  String get focusFactLockTitle => '화면을 잠가도 괜찮아요';

  @override
  String get focusFactLockBody => '다른 앱을 열 때만 나무가 시들어요.';

  @override
  String get preparingSeeding => '첫 공부 나무의 씨앗을 심는 중';

  @override
  String get tapForNextWay => '탭해서 다음 학습 방법 보기';

  @override
  String get cardsStepTitle => '언제든 새 단어를 저장하고,';

  @override
  String get cardsStepAccent => '잊기 직전에 복습하세요';

  @override
  String get cardsStepBody =>
      '배우는 즉시 단어를 저장하고 카드로 복습하세요. 카드를 탭해 뒤집고, 기억했는지 Hifive에 알려 주세요.';

  @override
  String get posAdjective => '형용사';

  @override
  String get posNoun => '명사';

  @override
  String get posVerb => '동사';

  @override
  String get meaningCurious => '호기심 많은';

  @override
  String get meaningJourney => '여정';

  @override
  String get meaningImprove => '향상시키다';

  @override
  String get meaningBrave => '용감한';

  @override
  String get reviewTomorrow => '내일 복습';

  @override
  String get tapToFlip => '탭해서 뒤집기';

  @override
  String get tapToFlipCaps => '탭해서 뒤집기';

  @override
  String listenTo(String word) {
    return '\"$word\" 듣기';
  }

  @override
  String get notRemembered => '아직 몰라요';

  @override
  String get remembered => '기억해요';

  @override
  String get demoWriteTitle => '문장을 쓰고,';

  @override
  String get demoWriteAccent => '바로 피드백 받기';

  @override
  String get demoWriteBody =>
      'Hifive가 쓴 문장마다 점수를 매기고 더 자연스러운 표현을 알려 줘요. 아래 문장을 채점해 보세요.';

  @override
  String get demoTranslateToEnglish => '영어로 번역하기';

  @override
  String get demoWriteSource => '나는 다낭에서 3년 동안 살았어요.';

  @override
  String get scoreIt => '채점하기';

  @override
  String get scored => '채점 완료';

  @override
  String get scoring => '채점 중';

  @override
  String get scoringEllipsis => '채점 중...';

  @override
  String get almostRight => '거의 맞았어요';

  @override
  String get correctSentenceCaps => '올바른 문장';

  @override
  String get explanationCaps => '설명';

  @override
  String get demoWriteExplanation => '과거에 시작해 지금도 이어지는 일이라 현재완료를 써요.';

  @override
  String get demoGrammarTitle => '문법 오류를';

  @override
  String get demoGrammarAccent => '한 문장씩 고쳐요';

  @override
  String get demoGrammarBody =>
      '짧은 문장과 명확한 설명으로 같은 실수를 반복하지 않게 해요. 빈칸에 맞는 단어를 고르세요.';

  @override
  String get fillTheBlankCaps => '빈칸 채우기';

  @override
  String get correctExclaim => '정답이에요!';

  @override
  String get notQuiteTryAgain => '아쉬워요, 다시 해 보세요';

  @override
  String get demoGrammarRule => '단수 주어(she)의 현재 시제에서는 동사에 -s나 -es를 붙여요.';

  @override
  String get demoGrammarHint => '힌트: \"every day\"는 습관이고, 주어는 \"she\"예요.';

  @override
  String get demoChatPolite => '더 공손하게: \"Could I have a coffee, please?\"';

  @override
  String get demoChatTitle => '실제처럼';

  @override
  String get demoChatAccent => '말하기 연습';

  @override
  String get demoChatBody => '실제 상황으로 말하기를 연습해요. 답할 문장을 고르세요.';

  @override
  String get hint => '힌트';

  @override
  String get noDecks => '아직 카드 덱이 없어요';

  @override
  String get noDecksBody => '첫 단어 덱을 추가하세요.';

  @override
  String get addDeck => '덱 추가';

  @override
  String get newDeck => '새 덱';

  @override
  String get topicNameCaps => '주제 이름';

  @override
  String get topicNameHint => '우주, 요리, 여행...';

  @override
  String get wordsUnit => '단어';

  @override
  String get wordsToGenerateCaps => '생성할 단어 수';

  @override
  String get topicSuggestCaps => '준비된 주제';

  @override
  String get deckFromTopic => '주제별 사전 단어';

  @override
  String get topicPeople => '사람';

  @override
  String get topicFeelings => '감정';

  @override
  String get topicWork => '일';

  @override
  String get topicEducation => '교육';

  @override
  String get topicPlaces => '장소';

  @override
  String get topicHome => '집';

  @override
  String get topicClothes => '옷';

  @override
  String get topicBody => '신체';

  @override
  String get topicSports => '스포츠';

  @override
  String get topicArts => '예술';

  @override
  String get topicAnimals => '동물';

  @override
  String get topicNature => '자연';

  @override
  String get topicScience => '과학';

  @override
  String get topicTechnology => '기술';

  @override
  String get topicMoney => '돈';

  @override
  String get topicPolitics => '정치';

  @override
  String get topicLaw => '법률';

  @override
  String get topicMilitary => '군사';

  @override
  String get topicReligion => '종교';

  @override
  String get topicLanguage => '언어';

  @override
  String get topicTime => '시간';

  @override
  String get topicNumbers => '숫자';

  @override
  String get generateDeck => '덱 생성';

  @override
  String get sortNewest => '최신순';

  @override
  String get sortOldest => '오래된순';

  @override
  String get sortAZ => '가나다순';

  @override
  String get filterAll => '전체';

  @override
  String get filters => '필터';

  @override
  String get filterNotStudied => '학습 전';

  @override
  String get filterLearning => '학습 중';

  @override
  String get filterMastered => '마스터';

  @override
  String get restartDeck => '처음부터 다시';

  @override
  String get restartDeckTitle => '처음부터 다시 할까요?';

  @override
  String get restartDeckBody => '이 덱의 복습 일정을 초기화할까요?';

  @override
  String get resetAction => '초기화';

  @override
  String get deckOptions => '덱 옵션';

  @override
  String get reviewAll => '전체 복습';

  @override
  String reviewDue(int count) {
    return '복습 ($count)';
  }

  @override
  String get searchCards => '카드 검색';

  @override
  String get searchWordsHint => '단어 검색...';

  @override
  String get cancelEn => '취소';

  @override
  String get statNew => '새 단어';

  @override
  String get statLearning => '학습 중';

  @override
  String get statReview => '복습';

  @override
  String get deckProgress => '덱 진도';

  @override
  String cardsCount(int count) {
    return '카드 $count장';
  }

  @override
  String get pillNew => '새 단어';

  @override
  String get pillLearning => '학습 중';

  @override
  String get pillReview => '복습';

  @override
  String pronounceWord(String word) {
    return '$word 발음 듣기';
  }

  @override
  String get pronounce => '발음 듣기';

  @override
  String get example => '예문';

  @override
  String get excellent => '훌륭해요!';

  @override
  String get masteredMost => '대부분의 카드를 익혔어요!';

  @override
  String get seen => '본 카드';

  @override
  String get known => '외운 카드';

  @override
  String get relearn => '다시 학습';

  @override
  String get rateAgain => '다시';

  @override
  String get rateHardCard => '어려움';

  @override
  String get rateGood => '좋음';

  @override
  String get rateEasyCard => '쉬움';

  @override
  String get closeReview => '복습 닫기';

  @override
  String get reviewOptions => '복습 옵션';

  @override
  String get smartLearning => '스마트 복습 방식';

  @override
  String get swipeToRate => '카드를 밀어 얼마나 기억하는지 알려 주세요';

  @override
  String get gotItStart => '알겠어요, 시작할게요';

  @override
  String get autoPlay => '자동 재생';

  @override
  String get cardColor => '카드 색상';

  @override
  String get guide => '사용 안내';

  @override
  String get colorful => '컬러';

  @override
  String get monochrome => '단색';

  @override
  String get gameHowToTitle => 'Flow Letter 플레이 방법';

  @override
  String get gameGoal => '목표';

  @override
  String get gameGoalBody => '글자를 배열해 올바른 단어를 만드세요.';

  @override
  String get gameMove => '움직이는 방법';

  @override
  String get gameMoveBody => '글자를 눌러 알맞은 자리로 끌고 놓아요.';

  @override
  String get gameDone => '완성';

  @override
  String get gameDoneBody => '단어를 맞히면 자동으로 다음 단어로 넘어가요.';

  @override
  String get tapToSee => '눌러서 보기';

  @override
  String get chooseDeck => '단어 덱 선택';

  @override
  String wordsCount(int count) {
    return '단어 $count개';
  }

  @override
  String get flowGuideLabel => 'Flow Letter 안내';

  @override
  String get rotateForBetter => '휴대폰을 가로로 돌리면 더 좋아요';

  @override
  String get levelOne => '레벨 1';

  @override
  String bestScore(int score) {
    return '최고 $score';
  }

  @override
  String totalXp(int xp) {
    return '총 XP: $xp';
  }

  @override
  String get comboZero => '콤보 x0';

  @override
  String gamesPlayed(int count) {
    return '플레이 횟수: $count';
  }

  @override
  String get startFirstSession => '첫 세션 시작하기';

  @override
  String continueTitle(String title) {
    return '$title 이어서 하기';
  }

  @override
  String get play => '플레이';

  @override
  String get difficulty => '난이도';

  @override
  String get rotate => '회전';

  @override
  String get difficultyEasy => '쉬움';

  @override
  String get difficultyMedium => '보통';

  @override
  String get difficultyHard => '어려움';

  @override
  String get sound => '소리';

  @override
  String get hapticFeedback => '진동 피드백';

  @override
  String get resumeLater => 'Flow Letter 화면에서 이어서 할 수 있어요.';

  @override
  String get progressLost => '지금까지의 진행이 사라져요.';

  @override
  String get exitGameTitle => '게임을 종료할까요?';

  @override
  String levelCaps(int level) {
    return '레벨 $level';
  }

  @override
  String get swipeToSeeLetters => '← 옆으로 밀어 글자 보기 →';

  @override
  String get arrangeLetters => '글자를 배열하세요';

  @override
  String firstLetter(String letter) {
    return '첫 글자: $letter';
  }

  @override
  String get skip => '건너뛰기';

  @override
  String get completed => '완료!';

  @override
  String get points => '점수';

  @override
  String get accuracy => '정확도';

  @override
  String get combo => '콤보';

  @override
  String get hintStat => '힌트';

  @override
  String levelNumber(int level) {
    return '레벨 $level';
  }

  @override
  String get backHome => '홈으로';

  @override
  String get daysCaps => '일';

  @override
  String monthSummary(int count, String month, int yearCount) {
    return '$month에 $count번 연습했고, 올해는 $yearCount번 했어요.';
  }

  @override
  String get mistakesPrefix => '이번 달';

  @override
  String mistakesCount(int count) {
    return '문법 오류 $count개';
  }

  @override
  String get mistakesMiddle => '가 있었고, 주로';

  @override
  String get mistakesTopic => '어휘 관련이에요';

  @override
  String get seeSuggestions => '개선 팁 보기';

  @override
  String get suggestionsTitle => '개선 팁';

  @override
  String get madeByAi => 'AI가 만들었어요';

  @override
  String get madeByAiBody =>
      '이 통계와 팁은 이번 달 학습을 바탕으로 AI가 정리했어요. 완전히 정확하지 않을 수 있으니 참고용으로 활용하세요.';

  @override
  String get weekdaysMonFirst => '월,화,수,목,금,토,일';

  @override
  String get weekdaysSunFirst => '일,월,화,수,목,금,토';

  @override
  String get thisWeekActivity => '이번 주 활동';

  @override
  String get withHifive => 'Hifive와 함께';

  @override
  String get withPrefix => '';

  @override
  String get withMiddle => '와 함께한 지';

  @override
  String withDays(int days) {
    return '$days일째예요. ';
  }

  @override
  String get thanksForJourney => '함께해 줘서 고마워요!';

  @override
  String monthYearShort(int month, int year) {
    return '$year년 $month월';
  }

  @override
  String get currentStreak => '현재 연속 기록';

  @override
  String updatedToday(String time) {
    return '오늘 $time 업데이트';
  }

  @override
  String get unitWords => '단어';

  @override
  String get vocabularyLearned => '배운 단어';

  @override
  String get unitHours => '시간';

  @override
  String get studyTime => '학습 시간';

  @override
  String get unitSessions => '회';

  @override
  String get sessionsDone => '완료한 학습';

  @override
  String get noMistakesMonth => '이번 달에는 문법 오류가 없어요. 훌륭해요!';

  @override
  String get makingSuggestions => '팁을 만드는 중...';

  @override
  String get suggestionsFailed => '팁을 만들지 못했어요';

  @override
  String get aiServiceDown => 'AI 서비스에 문제가 있어요. 다시 시도하세요.';

  @override
  String get streakTitle => '연속 학습';

  @override
  String get onFire => '불타는 중';

  @override
  String get daysInARow => '일 연속';

  @override
  String get startStreakToday => '오늘부터 연속 학습을 시작하세요!';

  @override
  String get keepHabit => '멋진 습관을 계속 이어가세요!';

  @override
  String get previousMonth => '이전 달';

  @override
  String get nextMonth => '다음 달';

  @override
  String studiedDays(int count) {
    return '$count일 공부했어요';
  }

  @override
  String get currentCaps => '현재';

  @override
  String get longestCaps => '최장';

  @override
  String get sectionParagraph => '문단';

  @override
  String get sectionSentence => '문장';

  @override
  String get sectionChat => '대화';

  @override
  String get clearAll => '모두 지우기';

  @override
  String get clearHistoryTitle => '기록을 지울까요?';

  @override
  String get clearHistoryBody => '이 앱의 결과만 지워지며 되돌릴 수 없어요.';

  @override
  String get noReviewsYet => '아직 기록이 없어요';

  @override
  String get noResultsFound => '결과를 찾지 못했어요';

  @override
  String get finishLessonToSave => '수업을 하나 마치면 진도가 저장돼요.';

  @override
  String get tryAnotherKeyword => '다른 키워드로 찾아보세요.';

  @override
  String get reviewSection => '복습';

  @override
  String sessionsCount(int count) {
    return '학습 $count회';
  }

  @override
  String get historyOptions => '기록 옵션';

  @override
  String get searchHistoryHint => '제목, 설명 검색...';

  @override
  String get closeSearch => '검색 닫기';

  @override
  String get seeMore => '더 보기';

  @override
  String get helpTitle1 => '학습 모드';

  @override
  String get helpTitle2 => 'hifive의 AI';

  @override
  String get helpTitle3 => '덱과 사전';

  @override
  String get helpTitle4 => '플래시카드와 간격 반복';

  @override
  String get helpTitle5 => '진도 확인';

  @override
  String get helpTitle6 => '일기와 문장 합치기';

  @override
  String get helpTitle7 => '단어 게임';

  @override
  String get helpBody1 =>
      '홈의 학습 모드에 있는 카드는 각각 검증된 학습법으로, 학습자가 자주 겪는 어려움 하나를 다룹니다.\n\n다섯 장의 카드\n\n• 듣기: 팟캐스트와 영상을 듣고 이해하고, 한 문장씩 받아쓰기를 하며 귀를 익혀요.\n• 따라 말하기: 원어민 목소리를 듣고 따라 말하며 발음과 억양을 다듬어요.\n• 말하기 연습: 4-3-2 기법으로 같은 주제를 4분, 3분, 2분 동안 세 번 말해 더 유창해져요.\n• 읽기: SQ3R 방법으로 목적을 갖고 읽은 뒤 기억에 의지해 요약해 오래 기억해요.\n• 문장 합치기: 짧은 문장 여러 개를 더 좋은 한 문장으로 합쳐 문장을 풍부하게 써요.\n\n어휘\n\n• 단어는 간격 반복으로 복습해요. 플래시카드와 단어 떠올리기가 있어요. \'플래시카드와 간격 반복\'을 참고하세요.\n\n곧 출시\n\n• 문단 쓰기, 문법, 대화는 실제 콘텐츠가 준비되면 이곳에 돌아와요.';

  @override
  String get helpBody2 =>
      'AI는 다음에 무엇을 공부할지, 얼마나 늘고 있는지 알려 줘요. AI 기능은 로그인과 인터넷 연결이 필요하고, 하루 사용 횟수가 정해져 있어요.\n\n매일의 추천\n\n• 홈에서 \'AI에게 추천받기\'를 누르면 hifive가 오늘의 학습을 보고 다음 할 일을 추천하며, 오늘의 세 가지 할 일(단어, 듣기, 일기)을 체크해 줘요.\n\nAI 피드백\n\n• 일기: 점수, 고칠 점과 고치는 방법, 더 자연스럽게 다시 쓴 글. 하루 3번.\n• 말하기 연습: 세 라운드에 걸친 유창성, 어휘, 문법 평가와 더 잘 말하는 방법. 하루 3번.\n• 문장 합치기: 합친 문장을 채점하고 다른 표현을 제안해요. 하루 30번. 모범 답안과 같은 문장은 휴대폰에서 바로 채점돼요.\n• 읽기: 요약을 원문과 비교해 빠진 내용과 잘못 기억한 부분을 알려 줘요. 하루 10번.\n\n덱 만들기\n\n• 덱 생성: 주제를 입력하면 AI가 단어를 고르고, 뜻은 hifive 사전에서 가져와요. \'덱과 사전\'을 참고하세요.\n\n횟수를 다 썼거나 오프라인일 때\n\n• 계속 공부할 수 있어요. 문장 합치기는 모범 답안을, 읽기는 원문을 보여 줘서 직접 비교할 수 있어요.';

  @override
  String get helpBody3 =>
      '배울 단어는 여러 곳에서 오고, 한 단어가 덱 몇 개에 있든 기억은 하나예요.\n\n단어 찾기\n\n• 홈의 검색창에 입력해 hifive의 영어–베트남어 사전을 찾아보세요. 사전이 휴대폰에 있어서 오프라인에서도 쓸 수 있어요.\n• 단어를 열면 뜻, 설명, 예문, 동의어(로그인 시)를 보고 저장할 수 있어요.\n• 텍스트 스캔: 글자가 있는 사진을 찍거나 골라 단어를 누르면 찾아보고 저장할 수 있고, \'문장 번역\'을 누르면 문장 전체를 베트남어로 볼 수 있어요.\n\n덱 만들기\n\n• 음식, 여행 같은 추천 주제를 고르면 휴대폰의 사전에서 내 수준에 맞는 덱이 바로 만들어져요.\n• 덱 생성: 아무 주제나 입력하면 AI가 알맞은 단어를 고르고, 뜻은 사전에서 가져와요.\n• 단어를 직접 추가하거나 덱을 수정, 삭제하고 친구와 공유할 수 있어요.';

  @override
  String get helpBody4 =>
      'hifive는 간격 반복(FSRS 알고리즘)을 써요. 단어는 잊을 때쯤 다시 돌아와요.\n\n오늘의 복습\n\n• 홈의 단어 복습 카드에 오늘 복습할 단어와 새 단어가 모여요. 하루 새 단어 수는 프로필에서 바꿀 수 있어요.\n• 카드를 눌러 뒤집어 뜻을 보고, 스피커를 눌러 발음을 들어요.\n• 버튼이나 스와이프로 기억한 정도를 매겨요. 왼쪽은 다시, 아래는 어려움, 위는 좋음, 오른쪽은 쉬움이에요. 버튼 아래에 단어가 다시 오는 때가 보여요.\n• 하루 이상 뒤에 오는 단어는 그날 새벽 4시에 복습할 차례가 돼요.\n\n단어 떠올리기\n\n• 단어 기억에서 \'단어 떠올리기\'는 뜻을 보여 주고 단어를 입력하게 해요. 카드 뒤집기보다 어려워서 더 깊이 기억돼요. 필요하면 힌트를 눌러 한 글자씩 볼 수 있어요.\n\n알림\n\n• 매일 복습 알림을 켜면 정한 시간에 알림이 와요.\n• 잠금 화면 단어: 하루 열 단어가 잠금 화면에 나타나고, 누르면 단어가 열려요.';

  @override
  String get helpBody5 =>
      '지나온 길을 돌아보면 꾸준히 공부하는 데 도움이 돼요.\n\n• 내 연속 학습: 연속으로 공부한 날 수와 공부한 날의 달력. 단어 복습, 1분 듣기, 소리 내어 읽기, 따라 말하기, 말하기 연습, 문장 합치기, 읽기 모두 포함돼요.\n• 인사이트: 배운 단어 수, 공부 시간, 들은 시간(분), 게임 수, 집중 시간(분).\n• 단어 기억: 기억 수준별 단어 수, 앞으로 7일의 복습 일정, 어려운 단어.\n• 랭킹: 이번 주나 이번 달의 공부 시간과 집중 시간을 앱 전체 또는 내 그룹, 반에서 볼 수 있어요.';

  @override
  String get helpBody6 =>
      '매일 조금씩 쓰는 것이 배운 단어를 쓸 수 있게 되는 가장 빠른 방법이에요.\n\n일기\n\n• 메뉴 → 일기: 하루 한 페이지, 무엇을 쓸지 아이디어도 함께 있어요. 입력하는 대로 저장되고 오프라인에서도 돼요.\n• \'첨삭 받기\'를 누르면 AI가 점수를 매기고, 고칠 점과 방법을 알려 주고, 더 자연스럽게 다시 써 줘요.\n• 원하면 저녁 일기 알림을 켤 수 있어요.\n\n문장 합치기\n\n• 학습 모드 → 문장 합치기: 연결어, 관계절, 분사구로 짧은 문장 두세 개를 하나로 합쳐요.\n• 세트마다 최고 점수가 기록되고, 몇 번이든 다시 할 수 있어요.';

  @override
  String get helpBody7 =>
      '가볍게 단어를 복습해도 기억에 반영돼요.\n\n• Flow Letter: 뜻을 보고 섞인 글자를 맞는 단어로 배열해요.\n• 단어 고르기: 베트남어 뜻을 보고 네 개 중 맞는 단어를 골라요.\n• 복습할 차례인 단어는 답이 한 번의 복습으로 쳐져요. 아직 차례가 아닌 단어는 추가 연습이라 일정이 바뀌지 않아요.\n• 필요하면 힌트를 누르세요. Flow Letter는 첫 글자를, 단어 고르기는 빈칸이 있는 예문을 보여 줘요.';

  @override
  String get privacyAiCoach => 'AI 코치';

  @override
  String get privacyAiCoachBody =>
      'Hifive는 어디서든 이용할 수 있도록 학습 데이터를 비공개 데이터베이스에 동기화해요. AI 코치를 사용할 때 요청은 안전하게 처리되어 제안을 드리며, 이 데이터는 다른 목적으로 공유하거나 저장하지 않아요.';

  @override
  String get privacyCollectTitle => '1. 수집하는 정보';

  @override
  String get privacyCollectBody =>
      '모든 사용자에게 더 나은 서비스를 제공하기 위해 정보를 수집해요. 다음이 포함돼요.\n• 개인 데이터: 가입할 때 이름, 이메일 주소, 프로필 사진을 수집할 수 있어요.\n• 이용 데이터: 기기 종류, 운영체제 버전, 화면별 이용 시간 등 서비스 접속 및 이용 방식을 수집해요.';

  @override
  String get privacyUseTitle => '2. 정보 이용 방법';

  @override
  String get privacyUseBody =>
      '수집한 데이터는 다음과 같은 목적으로 이용해요.\n• 서비스 제공 및 유지\n• 서비스 변경 사항 안내\n• 원하실 때 상호작용 기능에 참여할 수 있도록 지원\n• 고객 지원 제공\n• 서비스 개선을 위한 분석이나 유용한 정보 수집';

  @override
  String get privacyKeepTitle => '3. 데이터 보관';

  @override
  String get privacyKeepBody =>
      'Hifive는 이 개인정보 처리방침에 명시된 목적에 필요한 기간 동안만 개인 데이터를 보관해요. 법적 의무 준수, 분쟁 해결, 법적 계약과 정책 이행에 필요한 범위에서 개인 데이터를 보관하고 이용해요.';

  @override
  String get privacySecurityTitle => '4. 데이터 보안';

  @override
  String get privacySecurityBody =>
      '데이터 보안은 저희에게 매우 중요하지만, 인터넷 전송이나 전자 저장 방식 중 100% 안전한 것은 없어요. 상업적으로 인정되는 수단으로 개인 데이터를 보호하려 노력하지만 완벽한 보안을 보장할 수는 없어요.';

  @override
  String get privacyChildrenTitle => '5. 아동 개인정보';

  @override
  String get privacyChildrenBody =>
      '저희 서비스는 13세 미만을 대상으로 하지 않아요. 13세 미만의 개인 식별 정보를 고의로 수집하지 않아요. 부모나 보호자로서 자녀가 개인 데이터를 제공한 사실을 알게 되면 저희에게 연락해 주세요.';

  @override
  String get privacyHeadline1 => '필요한 것을 이해하고,';

  @override
  String get privacyHeadline2 => '누구인지는 묻지 않아요';

  @override
  String get privacyUpdated => '최종 업데이트: 2026년 1월 7일';

  @override
  String get privacyIntro =>
      '개인정보 보호가 최우선이에요. 저희는 데이터가 아니라 여러분의 응원(구독)으로 운영돼요. 정보는 암호화된 데이터베이스에 안전하게 저장돼요. 개인 데이터나 AI와 사용한 내용을 어떤 제3자와도 공유하지 않으며, 공개 AI 모델 학습에 쓰지 않아요.';

  @override
  String get done => '완료';

  @override
  String get plusNoTransaction => '이 버전에는 결제나 구독이 없어요.';

  @override
  String get plusYearlyNote => '7일 무료 체험 후 연 349,000₫로 자동 갱신돼요. 언제든 해지할 수 있어요.';

  @override
  String get plusMonthlyNote => '3일 무료 체험 후 월 49,000₫로 자동 갱신돼요. 언제든 해지할 수 있어요.';

  @override
  String get plusTitle => 'Hifive+ 업그레이드';

  @override
  String get plusYearlyCta => '7일 체험 • 이후 연 349,000₫';

  @override
  String get plusMonthlyCta => '3일 체험 • 이후 월 49,000₫';

  @override
  String get planYearly => '연간';

  @override
  String get planYearlyPerMonth => '₫29,083 / 월';

  @override
  String get perYear => ' / 년';

  @override
  String get planYearlyTrial => '7일 무료, 이후\n349,000₫';

  @override
  String get save40 => '40% 할인';

  @override
  String get planMonthly => '월간';

  @override
  String get planMonthlyPerMonth => '₫49,000 / 월';

  @override
  String get perMonth => ' / 월';

  @override
  String get planMonthlyTrial => '3일 무료, 이후 49,000₫';

  @override
  String get priceYearly => '349,000₫';

  @override
  String get priceMonthly => '49,000₫';

  @override
  String get plusPerksTitle => 'Hifive Plus 혜택';

  @override
  String get plusPerksBody => '모든 프리미엄 기능을 열어 외국어를 더 효과적이고 빠르고 즐겁게 배워요.';

  @override
  String get plusRenewalNote =>
      '구매 후 iTunes 및 App Store 계정 설정에서 자동 갱신을 관리하고 끌 수 있어요.';

  @override
  String get cannotOpenTermsPage => '약관 페이지를 열 수 없어요.';

  @override
  String get privacyShort => '개인정보';

  @override
  String get restore => '복원';

  @override
  String get perkLimitsTitle => '더 높은 한도';

  @override
  String get perkLimitsBody =>
      '무료 플랜보다 매일 더 많이 AI를 쓸 수 있어요. 단어, 문법, 회화를 나만의 방식으로 배워요.';

  @override
  String get perkDecksTitle => '더 큰 플래시카드 보관함';

  @override
  String get perkDecksBody => '아주 많은 단어 덱을 만들고 관리해요. 진도에 맞춘 플래시카드로 똑똑하게 공부해요.';

  @override
  String get perkChatTitle => '더 많은 AI 채팅';

  @override
  String get perkChatBody => '더 높은 한도로 실제 대화를 연습하고, 자세한 피드백으로 빠르게 실력을 키워요.';

  @override
  String get perkInfiniteTitle => '무한 모드';

  @override
  String get perkInfiniteBody =>
      '점점 어려워지는 고급 문장 연습 모드를 이용해요. 도전해서 최고 점수를 노려 보세요.';

  @override
  String get perkEarlyTitle => '새 기능 미리 사용';

  @override
  String get perkEarlyBody => '최신 기능과 독점 콘텐츠를 먼저 만나요.';

  @override
  String get perkLanguagesTitle => '모든 언어';

  @override
  String get perkLanguagesBody => '지원하는 모든 언어를 열어요. 하나의 계정으로 원하는 언어를 배워요.';

  @override
  String get comingSoonLower => '곧 출시';

  @override
  String get heroSlide1Top => 'hifive';

  @override
  String get heroSlide1Bottom => 'plus';

  @override
  String get heroSlide1Body => '더 높은 한도로 모든 프리미엄 AI 기능을 열어요.';

  @override
  String get heroSlide2Top => '더 높은';

  @override
  String get heroSlide2Bottom => '한도';

  @override
  String get heroSlide2Body => '무료 플랜보다 더 많이 AI를 써요. 플래시카드를 만들고 어떤 주제든 배워요.';

  @override
  String get heroSlide3Top => '외국어';

  @override
  String get heroSlide3Bottom => '정복';

  @override
  String get heroSlide3Body => 'AI로 문법을 고치고 바로 번역해 언제든 자신 있게 대화해요.';

  @override
  String get more => '더보기';

  @override
  String get accuracyLabel => '정확도';

  @override
  String get timeLabel => '시간';

  @override
  String get correctAnswers => '정답';

  @override
  String get originalTextCaps => '원문';

  @override
  String get yourAnswerCaps => '내 답변';

  @override
  String get redoExercise => '다시 풀기';

  @override
  String get excellentEn => '훌륭해요!';

  @override
  String get keepGoing => '계속 힘내요!';

  @override
  String get masteredLesson => '이 수업을 마스터했어요';

  @override
  String get everySessionStep => '한 번의 학습이 한 걸음의 성장이에요.';

  @override
  String get timeEn => '시간';

  @override
  String get correctEn => '정답';

  @override
  String get newStreakStarted => '새 연속 학습 시작!';

  @override
  String get greatStart => '멋진 시작이에요. 매일 공부하는 습관을 이어가요!';

  @override
  String get levelA1Title => 'A1 - 입문';

  @override
  String get levelA2Title => 'A2 - 초급';

  @override
  String get levelB1Title => 'B1 - 중급';

  @override
  String get levelB2Title => 'B2 - 중상급';

  @override
  String get levelC1Title => 'C1 - 고급';

  @override
  String get levelC2Title => 'C2 - 숙련';

  @override
  String get levelA1Body =>
      '익숙한 단어로 아주 짧은 문장을 다시 쓰고 완성할 수 있어요. 기본 문형과 간단한 표현 연습에 알맞아요.';

  @override
  String get levelA2Body =>
      '익숙한 주제로 간단한 문장을 쓰고 고칠 수 있어요. 짧은 생각을 문단으로 잇고 기초 문법 실수를 줄여 가요.';

  @override
  String get levelB1Body =>
      '익숙한 주제로 경험, 계획, 짧은 의견을 분명하게 문단으로 쓸 수 있어요. 문장 늘리기와 생각 잇기 연습에 알맞아요.';

  @override
  String get levelB2Body =>
      '구조가 분명하고 꽤 자연스러운 문장과 문단으로 의견과 논거를 자세히 표현할 수 있어요. 바꿔 쓰기와 문법 정확도 연습에 알맞아요.';

  @override
  String get levelC1Body =>
      '학업, 업무, 개인적인 목적에 맞게 조리 있고 유연하게 쓸 수 있어요. 문맥에 맞는 단어와 문장 구조를 고를 수 있어요.';

  @override
  String get levelC2Body =>
      '숙련자에 가깝게 정확하고 섬세하며 자연스럽게 쓸 수 있어요. 복잡한 생각도 분명하게 표현하고 미묘한 뉘앙스를 잘 다뤄요.';

  @override
  String get levelInfoTitle => '레벨 안내';

  @override
  String get changeLevelInSettings => '설정에서 레벨을 바꿀 수 있어요';

  @override
  String get currentLabel => '현재';

  @override
  String get noCategories => '아직 카테고리가 없어요';

  @override
  String get createModeCaps => '만들기 모드';

  @override
  String get categoriesCaps => '카테고리';

  @override
  String get yourTopicsCaps => '내 주제';

  @override
  String get relatedTopicsCaps => '관련 주제';

  @override
  String topicsCount(int count) {
    return '주제 $count개';
  }

  @override
  String get noTopics => '아직 주제가 없어요';

  @override
  String get noTopicsBody => '다른 카테고리를 고르거나 AI로 주제를 만들어 보세요.';

  @override
  String get questionsShort => '문항';

  @override
  String get setsShort => '세트';

  @override
  String get lessonsTitle => '수업';

  @override
  String get collectionCaps => '모음';

  @override
  String get noLessons => '아직 수업이 없어요';

  @override
  String get noLessonsBody => '이 주제에는 아직 세트가 없어요.';

  @override
  String get levelCapsLabel => '레벨';

  @override
  String get createScenarioQ => '상황을 만들까요?';

  @override
  String get topicNotListed => '원하는 주제가 없나요?';

  @override
  String get roleplayAnything => 'AI와 어떤 상황이든 역할극';

  @override
  String get customGrammar => '맞춤 문법 연습 만들기';

  @override
  String get createCustom => '직접 만들기';

  @override
  String get pronounceTooltip => '발음 듣기';

  @override
  String get saveWord => '단어 저장';

  @override
  String savedWord(String word) {
    return '$word 저장함';
  }

  @override
  String get refresh => '새로고침';

  @override
  String get endlessMode => '무한 모드';

  @override
  String get endlessBody => '끝없이 배워요';

  @override
  String get leaveExerciseTitle => '연습을 나갈까요?';

  @override
  String get leaveExerciseBody => '아직 끝내지 않았어요. 지금 나가면 진행 상황이 저장되지 않아요.';

  @override
  String get aiHint => 'AI 힌트';

  @override
  String get analysingDraft => '초안을 분석하는 중...';

  @override
  String get backgroundColor => '배경 색상';

  @override
  String get lessonDictionary => '수업 사전';

  @override
  String get doneVi => '완료';

  @override
  String get hideHints => '힌트 숨기기';

  @override
  String get showHints => '힌트 보기';

  @override
  String get feedbackNoted => '이번 학습의 평가를 기록했어요';

  @override
  String get leaveExercise => '연습 나가기';

  @override
  String get lessonOptions => '수업 옵션';

  @override
  String get typeAnswer => '답을 입력하세요...';

  @override
  String get previousSentence => '이전 문장';

  @override
  String get hiddenHint => '숨겨진 힌트';

  @override
  String get like => '좋아요';

  @override
  String get dislike => '싫어요';

  @override
  String get next => '다음';

  @override
  String sentencesList(String list) {
    return '$list번 문장';
  }

  @override
  String saveItem(String word) {
    return '$word 저장';
  }

  @override
  String get excellentShort => '훌륭해요';

  @override
  String get fixCaps => '교정';

  @override
  String get tapWordToLookUp => '단어를 탭해 찾아보기';

  @override
  String get keyImprovementsCaps => '핵심 개선점';

  @override
  String get tipsCaps => '팁';

  @override
  String get tipKeepMeaning => '원문의 뜻과 시제를 지켜요.';

  @override
  String get tipSubjectVerb => '주어와 동사를 확인해요.';

  @override
  String get tipTapReference => '참고 문장의 단어를 탭해 뜻을 확인해요.';

  @override
  String get seeAiAnalysisBody => '내 답변에 대한 AI의 자세한 분석을 보세요.';

  @override
  String get seeAiAnalysis => 'AI 분석 보기';

  @override
  String get editEn => '수정';

  @override
  String get editVi => '수정';

  @override
  String get nextSentence => '다음 문장';

  @override
  String get nextEn => '다음';

  @override
  String get nextVi => '다음';

  @override
  String get helpful => '도움이 돼요';

  @override
  String get notHelpful => '도움이 안 돼요';

  @override
  String get gradingFailed => '답을 채점하지 못했어요';

  @override
  String get gradingFailedBody => '연결이나 AI 서비스에 문제가 있어요.';

  @override
  String get grading => '채점 중...';

  @override
  String get fixCapsStar => '✦  교정';

  @override
  String get gradeCorrect => '정답';

  @override
  String get gradeNear => '거의 맞음';

  @override
  String get gradeIncorrect => '오답';

  @override
  String get leaveChatTitle => '대화를 나갈까요?';

  @override
  String get leaveChatBody => '대화를 아직 끝내지 않았어요. 지금 나가면 이번 진행이 저장되지 않아요.';

  @override
  String get leaveChat => '대화 나가기';

  @override
  String get freeChat => '자유 대화';

  @override
  String get scriptMode => '시나리오 모드';

  @override
  String toneLabel(String tone) {
    return '말투: $tone';
  }

  @override
  String sayThis(String prompt) {
    return '말해 보세요: $prompt';
  }

  @override
  String get answerFreelyEnglish => '영어로 자유롭게 답하세요';

  @override
  String get sendAction => '보내기';

  @override
  String get listenToLine => '이 문장 듣기';

  @override
  String get hideTranslation => '번역 숨기기';

  @override
  String get showTranslation => '번역 보기';

  @override
  String hintWith(String answer) {
    return '힌트: $answer';
  }

  @override
  String get sendFailed => '답을 보내지 못했어요.';

  @override
  String get customCaps => '직접 입력';

  @override
  String get practiceFailed => '연습을 만들지 못했어요. 다시 시도하세요.';

  @override
  String get noSuggestions => '아직 추천이 없어요';

  @override
  String get describeOwnTopic => '연습하고 싶은 주제를 직접 설명해 주세요.';

  @override
  String get createOwnTopic => '나만의 주제를 만들어 보세요.';

  @override
  String get createWithAiCaps => 'AI로 만들기';

  @override
  String get chooseTopicCaps => '주제 선택';

  @override
  String get describeTopicCaps => '주제 설명';

  @override
  String get startPractice => '연습 시작';

  @override
  String get createScenario => '상황 만들기';

  @override
  String get createSentences => '연습 문장 만들기';

  @override
  String get customTopicHint => '예: \'get 구동사\', \'면접 질문\'...';

  @override
  String get startPracticeCaps => '연습 시작';

  @override
  String get settingsGuideTitle => '설정 안내';

  @override
  String get settingsGuideBody => '설정을 잘 알면 대화 연습을 더 알차게 할 수 있어요.';

  @override
  String get learningModeCaps => '학습 모드';

  @override
  String get freeChatBody => '자유로운 대화예요. AI가 답에 맞춰 반응해요. 실력을 높이는 연습에 알맞아요.';

  @override
  String get scriptModeBody => '정해진 시나리오를 따라가요. 명확한 안내가 필요한 초보자에게 알맞아요.';

  @override
  String get tonePersonalityCaps => '말투와 성격';

  @override
  String get toneFormal => '격식체';

  @override
  String get toneFormalBody => '전문적이고 공손해요. 업무와 격식 있는 상황에 알맞아요.';

  @override
  String get toneCasual => '편안함';

  @override
  String get toneCasualBody => '친구와 이야기하듯 자연스럽고 일상 표현을 많이 써요.';

  @override
  String get toneFriendly => '친근함';

  @override
  String get toneFriendlyBody => '부드럽고 격려하며, 시간이 더 필요할 때 기다려 줘요.';

  @override
  String get customizeLesson => '수업 맞춤 설정';

  @override
  String get customizeLessonTitle => '수업 맞춤 설정';

  @override
  String get customizeLessonBody => '자유 대화와 시나리오를 오가며 난이도, 말투, 문항 수를 조정해요.';

  @override
  String get closeTip => '팁 닫기';

  @override
  String get focusStart => '집중 시작';

  @override
  String focusDoneYoung(int minutes) {
    return '짧은 세션은 어린 나무만 자라요. $minutes분 이상 집중하면 다 자라고 꽃도 피울 수 있어요.';
  }

  @override
  String get focusDoneAncient => '희귀한 고목이에요! 90분 넘게 집중해서 나무가 빛나요.';

  @override
  String get timerSizeYoung => '25분 미만이면 어린 나무만 자라요';

  @override
  String get timerSizeAncient => '90분 이상: 희귀한 고목';

  @override
  String get focusShieldDenied => '앱을 차단하려면 설정에서 스크린 타임 접근을 허용하세요.';

  @override
  String get focusShieldOn => '다른 앱 차단 중';

  @override
  String focusShieldFailed(String reason) {
    return '다른 앱을 차단하지 못했어요: $reason';
  }

  @override
  String get focusChangeTree => '나무 바꾸기';

  @override
  String focusMinutes(int count) {
    return '$count분';
  }

  @override
  String get focusRunningHint => '휴대폰을 내려놓으세요. 집중하는 동안 나무가 자라요.';

  @override
  String focusCancel(int seconds) {
    return '취소 ($seconds)';
  }

  @override
  String get focusGiveUp => '포기';

  @override
  String get focusGiveUpTitle => '이번 세션을 포기할까요?';

  @override
  String get focusGiveUpBody => '이번 나무는 시들어 정원에 남아요.';

  @override
  String get focusKeepGoing => '계속하기';

  @override
  String focusDoneTitle(int count) {
    return '$count분 완료';
  }

  @override
  String focusDoneReview(int count) {
    return '5분 쉬어요. 곧 잊을 단어 $count개를 복습해 꽃을 피울까요?';
  }

  @override
  String get focusDoneRest => '5분 쉬고 다시 와요.';

  @override
  String focusReviewWords(int count) {
    return '단어 $count개 복습';
  }

  @override
  String get focusRest => '그냥 쉴래요';

  @override
  String get focusBloomed => '나무에 꽃이 피었어요';

  @override
  String get focusBreakDeck => '쉬는 시간 복습';

  @override
  String get focusWitheredTitle => '괜찮아요, 다시 해 봐요';

  @override
  String focusWitheredBody(int count) {
    return '이 나무는 $count분 만에 시들었어요. 새싹이 기다리고 있어요.';
  }

  @override
  String get focusReplant => '다시 심기';

  @override
  String get focusFinish => '완료';

  @override
  String get focusPickTree => '나무 고르기';

  @override
  String get focusTagEnglish => '영어 공부';

  @override
  String get focusTagWriting => '글쓰기';

  @override
  String get focusTagWork => '업무';

  @override
  String get focusTagOther => '기타';

  @override
  String get speciesOak => '참나무';

  @override
  String get speciesPine => '소나무';

  @override
  String get speciesSunflower => '해바라기';

  @override
  String get speciesTulip => '튤립';

  @override
  String get speciesCherry => '벚나무';

  @override
  String get speciesApple => '사과나무';

  @override
  String get speciesOrange => '오렌지나무';

  @override
  String get speciesMaple => '단풍나무';

  @override
  String get speciesBirch => '자작나무';

  @override
  String get speciesGinkgo => '은행나무';

  @override
  String get speciesWillow => '버드나무';

  @override
  String get speciesLavender => '라벤더';

  @override
  String get speciesMushroom => '버섯';

  @override
  String get speciesCactus => '선인장';

  @override
  String get speciesBonsai => '분재';

  @override
  String get speciesBaobab => '바오밥나무';

  @override
  String get speciesWisteria => '등나무';

  @override
  String get speciesBamboo => '대나무';

  @override
  String get speciesCoconut => '코코넛나무';

  @override
  String get speciesBanana => '바나나나무';

  @override
  String get speciesPhuong => '봉황목';

  @override
  String get speciesBang => '열대 아몬드나무';

  @override
  String get speciesMai => '노란 매화';

  @override
  String get speciesDao => '복숭아꽃';

  @override
  String get speciesLotus => '연꽃';

  @override
  String get speciesBanyan => '반얀나무';

  @override
  String get speciesSnowpine => '눈 덮인 소나무';

  @override
  String get speciesGalaxy => '은하수 나무';

  @override
  String get speciesOlive => '올리브나무';

  @override
  String get speciesMugunghwa => '무궁화';

  @override
  String get gardenGroupStart => '첫걸음';

  @override
  String get gardenGroupMemory => '기억';

  @override
  String get gardenGroupDiligence => '꾸준함';

  @override
  String get gardenGroupFocus => '집중';

  @override
  String get gardenGroupSeason => '계절';

  @override
  String get gardenGroupLegend => '전설';

  @override
  String get originVietnam => '베트남';

  @override
  String get originJapan => '일본';

  @override
  String get originKorea => '한국';

  @override
  String get originChina => '중국';

  @override
  String get originIndia => '인도';

  @override
  String get originGermany => '독일';

  @override
  String get originEngland => '영국';

  @override
  String get originNetherlands => '네덜란드';

  @override
  String get originFrance => '프랑스';

  @override
  String get originSpain => '스페인';

  @override
  String get originGreece => '그리스';

  @override
  String get originNorway => '노르웨이';

  @override
  String get originFinland => '핀란드';

  @override
  String get originRussia => '러시아';

  @override
  String get originKazakhstan => '카자흐스탄';

  @override
  String get originCanada => '캐나다';

  @override
  String get originUsa => '미국';

  @override
  String get originMexico => '멕시코';

  @override
  String get originMadagascar => '마다가스카르';

  @override
  String get originLegend => '전설 속';

  @override
  String get gardenTitle => '나의 정원';

  @override
  String get gardenDay => '일';

  @override
  String get gardenWeek => '주';

  @override
  String get gardenMonth => '월';

  @override
  String get gardenYear => '년';

  @override
  String gardenCounts(int trees, int withered) {
    return '나무 $trees그루 · 시든 나무 $withered그루';
  }

  @override
  String get gardenEmpty => '아직 나무가 없어요. 집중하거나 단어를 복습해 첫 나무를 심어요.';

  @override
  String get gardenStudyDays => '공부한 날';

  @override
  String gardenHoursMinutes(int hours, int minutes) {
    return '$hours시간 $minutes분';
  }

  @override
  String get gardenCollection => '컬렉션';

  @override
  String gardenUnlocked(int count, int total) {
    return '$total종 중 $count종 열림';
  }

  @override
  String get gardenStartFocus => '집중 시작';

  @override
  String get gardenSunLabel => '햇빛 · 집중';

  @override
  String get gardenWaterLabel => '물 · 물주기';

  @override
  String get gardenSunWater =>
      '햇빛은 집중에서, 물은 복습에서 와요. 집중 나무는 쉬는 시간에 물을 주면 꽃이 피고, 공부 나무는 25분 이상 집중한 날에 물을 받으면 꽃이 펴요.';

  @override
  String gardenGrowingDays(int count, int total, int days, int totalDays) {
    return '공부 나무 자라는 중 · 물 $count/$total · $days/$totalDays일';
  }

  @override
  String get gardenGrowingDaysHint =>
      '새 카드나 복습할 카드 하나가 물 한 방울이에요. 하루 최대 5방울. 서로 다른 3일 동안 물을 받으면 나무가 자라요. 간격 복습의 리듬이에요. 탭해서 종류를 바꿔요.';

  @override
  String get gardenWilting => '공부 나무가 3일 동안 물을 못 받아 시들었어요. 단어 몇 개를 복습해 살려 주세요.';

  @override
  String get gardenWeatherSunny => '맑음: 기다리는 단어가 거의 없어요.';

  @override
  String gardenWeatherCloudy(int count) {
    return '흐림: 단어 $count개가 기다리고 있어요. 복습하면 다시 맑아져요.';
  }

  @override
  String get gardenWeatherRain => '비가 와요: 방금 정원에 물을 줬어요.';

  @override
  String get gardenWeatherClearing => '비가 그쳤어요: 정원에 물을 줬어요.';

  @override
  String get gardenQuests => '이번 주 과제';

  @override
  String questFocus(int count, int goal) {
    return '25분 이상 집중 $count/$goal회';
  }

  @override
  String questStudy(int count, int goal) {
    return '복습한 날 $count/$goal일';
  }

  @override
  String questBloom(int count, int goal) {
    return '꽃 핀 나무 $count/$goal그루';
  }

  @override
  String questReward(int earned, int total) {
    return '세 가지를 모두 하면 정원 장식을 하나 받아요 · $earned/$total개 획득';
  }

  @override
  String gardenSeeds(int count) {
    return '씨앗 $count개 · 오래 기억한 단어 하나가 씨앗이에요. 충분히 모으면 새 종류가 열려요';
  }

  @override
  String get unlockAlways => '기본 제공';

  @override
  String unlockStudyTrees(int n) {
    return '공부 나무 $n그루 키우기';
  }

  @override
  String unlockWordsKnown(int n) {
    return '씨앗 $n개';
  }

  @override
  String unlockStreak(int n) {
    return '$n일 연속';
  }

  @override
  String unlockFocusHours(int n) {
    return '$n시간 집중';
  }

  @override
  String unlockFocusSessions(int n) {
    return '25분 세션 $n회';
  }

  @override
  String unlockLongSession(int n) {
    return '한 번에 $n분 집중';
  }

  @override
  String unlockReviews(int n) {
    return '복습 $n회';
  }

  @override
  String unlockStudyDays(int n) {
    return '$n일 공부';
  }

  @override
  String unlockBlooms(int n) {
    return '꽃 $n번 피우기';
  }

  @override
  String unlockEvenings(int n) {
    return '저녁 공부 $n번';
  }

  @override
  String unlockComeback(int n) {
    return '시든 뒤 25분 세션 $n회';
  }

  @override
  String unlockWeeks(int n) {
    return '$n주 연속 공부';
  }

  @override
  String unlockMonth(int n) {
    return '$n월에 공부';
  }

  @override
  String get focusWarnTitle => '나무가 곧 시들어요';

  @override
  String get focusWarnBody => '몇 초 안에 hifive로 돌아오면 계속 자라요.';

  @override
  String reviewWatered(int count) {
    return '공부 나무 물주기 +$count';
  }

  @override
  String get homeGardenTitle => '나의 정원';

  @override
  String get homeGardenBody => '집중하거나 단어를 복습해 나무를 키워요';

  @override
  String get homeGardenOpen => '열기';

  @override
  String get tagPickTitle => '태그';

  @override
  String get tagNew => '새 태그';

  @override
  String get tagEditTitle => '태그 편집';

  @override
  String get tagNameHint => '태그 이름, 예: 독서';

  @override
  String get tagSave => '저장';

  @override
  String get tagDelete => '태그 삭제';

  @override
  String get tagDeleteTitle => '이 태그를 삭제할까요?';

  @override
  String get tagDeleteBody => '이 태그의 세션은 \'기타\'로 바뀌어요. 집중 시간은 그대로예요.';

  @override
  String get gardenByTag => '태그별';

  @override
  String get gardenByTagEmpty => '집중을 한 번 마치면 태그별 시간을 볼 수 있어요.';

  @override
  String get gardenShare => '공유';

  @override
  String gardenShareText(int count) {
    return 'hifive 나의 정원: 공부와 집중으로 나무 $count그루를 키웠어요.';
  }

  @override
  String get gardenShareFailed => '공유 창을 열 수 없어요.';

  @override
  String get timerTitle => '타이머';

  @override
  String get timerSubtitle => '시간을 정하고 카운트다운해요';

  @override
  String get stopwatchTitle => '스톱워치';

  @override
  String get stopwatchSubtitle => '0부터 최대 180분까지 세요';

  @override
  String get sessionTitleHint => '세션 제목 추가...';

  @override
  String get sessionTitleSheet => '세션 제목';

  @override
  String get focusStop => '멈추기';

  @override
  String get focusStopShortTitle => '10분이 되기 전에 멈출까요?';

  @override
  String get focusStopShortBody => '10분 미만의 스톱워치 세션은 나무를 심지 않아요.';

  @override
  String get helpTitle0 => 'hifive 이야기';

  @override
  String get helpBody0 =>
      'hifive는 정원을 가꾸듯 매일 언어를 배우게 도와줘요. 하루에 조금씩, 어느 날 돌아보면 숲이 되어 있어요.\n\n로고의 의미\n\n• 둥근 막대 다섯 개는 하이파이브를 위해 든 다섯 손가락이에요. 공부를 마칠 때마다 보내는 축하예요.\n• 목소리의 음파이기도 해요. 언어를 배우는 건 말하고 서로 이해하기 위해서니까요.\n• 다섯 가지 색은 앱 속 배움의 방식이에요: 대화(청록), 글쓰기(파랑), hifive의 남색, 문법(보라), AI(진보라).\n\nhifive의 약속\n\nhifive 어디에서 만난 단어든, 플래시카드든 게임이든 사전이든, 쓸 수 있을 때까지 계속 챙겨요.';

  @override
  String get todayTitle => '오늘의 복습';

  @override
  String todaySummary(int due, int fresh) {
    return '복습 $due개 · 새 단어 $fresh개';
  }

  @override
  String get todayStart => '시작';

  @override
  String get todayAllDone => '오늘 복습 완료';

  @override
  String get exShowMeaning => '뜻 보기';

  @override
  String get exPlay => '다시 듣기';

  @override
  String get newPerDayTitle => '하루 새 단어';

  @override
  String get newPerDayBody => '복습은 제한이 없어요. 복습할 단어가 많으면 새 단어를 줄여요.';

  @override
  String get memorySettings => '단어 기억';

  @override
  String get reminderTitle => '매일 복습 알림';

  @override
  String reminderAt(String time) {
    return '$time · 잊을 단어 복습, 또는 새 단어';
  }

  @override
  String get reminderPickTime => '알림 시간';

  @override
  String get reminderDone => '완료';

  @override
  String get reminderDenied => 'hifive에 알림 권한이 없어요. 설정 → hifive → 알림에서 켜 주세요.';

  @override
  String get pushAllowed => '켜짐';

  @override
  String get pushUnasked => '아직 hifive를 허용하지 않았어요';

  @override
  String get pushAllow => '허용';

  @override
  String get reminderBlocked => '설정에서 알림이 꺼져 있어 알림을 받을 수 없어요.';

  @override
  String reminderNoteTitle(int count) {
    return '곧 잊을 단어 $count개';
  }

  @override
  String reminderNoteBody(int minutes) {
    return '$minutes분 정도 복습하면 오래 기억하고 공부 나무에도 물을 줘요.';
  }

  @override
  String get reminderNudgeTitle => '오늘 새 단어 몇 개 배워 봐요';

  @override
  String reminderNudgeBody(int count, int minutes) {
    return '새 단어 $count개, 약 $minutes분이면 공부 나무에도 물을 줄 수 있어요.';
  }

  @override
  String get memoryTitle => '단어 기억';

  @override
  String memoryCardBody(int known, int total) {
    return '익힌 단어 $known개 · 만난 단어 $total개';
  }

  @override
  String get levelFresh => '새 단어';

  @override
  String get levelLearning => '학습 중';

  @override
  String get levelRemembering => '기억 중';

  @override
  String get levelKnown => '익힘';

  @override
  String get levelMastered => '능숙';

  @override
  String get memoryLevels => '수준별 단어';

  @override
  String get memoryLevelsNote =>
      '익힘: 3주 이상 기억해요. 능숙: 익혔고 최근 60일 안에 직접 입력하거나 바르게 썼어요.';

  @override
  String get memoryRetention => '기억률';

  @override
  String memoryRetentionBody(int count) {
    return '최근 30일 동안 익힌 단어 복습 $count번 중. 목표는 약 90%예요.';
  }

  @override
  String get memoryRetentionWait => '며칠 더 복습하면 기억률을 잴 수 있어요.';

  @override
  String get memoryForecast => '앞으로 7일';

  @override
  String get memoryToday => '오늘';

  @override
  String get skillMeaning => '뜻 이해';

  @override
  String get skillRecall => '단어 떠올리기';

  @override
  String get skillForm => '소리와 철자';

  @override
  String get skillUse => '문장에서 쓰기';

  @override
  String get memoryHard => '어려운 단어';

  @override
  String get memoryHardEmpty => '아직 어려운 단어가 없어요. 4번 이상 잊은 단어가 여기에 나와요.';

  @override
  String get wordRecallNow => '지금 기억할 확률';

  @override
  String get wordNextReview => '다음 복습';

  @override
  String get wordStability => '기억 유지 약';

  @override
  String wordDays(int count) {
    return '$count일';
  }

  @override
  String get wordLapses => '잊은 횟수';

  @override
  String get wordHistory => '만난 기록';

  @override
  String get wordNoHistory => '아직 복습하지 않았어요.';

  @override
  String get wordNow => '지금';

  @override
  String get todayEyebrow => '오늘';

  @override
  String get todayHeadline => '단어 복습';

  @override
  String todayDueChip(int count) {
    return '복습 $count개';
  }

  @override
  String todayNewChip(int count) {
    return '새 단어 $count개';
  }

  @override
  String todayMinutes(int count) {
    return '약 $count분';
  }

  @override
  String get todayDoneBody => '내일 또 만나요';

  @override
  String get practiceTitle => '플립 카드로 복습';

  @override
  String get practiceBody => '뒤집어 뜻을 보고, 밀어서 기억 정도를 매겨요: 다시, 어려움, 좋음, 쉬움.';

  @override
  String get menuListen => '듣기';

  @override
  String get listenTitle => '듣기 연습';

  @override
  String get listenIntro => 'hifive가 수준별로 고른 듣기예요. 모르는 단어는 저장해 오늘의 복습에서 복습해요.';

  @override
  String listenPlaylist(String channel) {
    return 'YouTube 재생목록 · $channel';
  }

  @override
  String get listenSaveWord => '방금 들은 단어 저장';

  @override
  String get listenWord => '단어나 구';

  @override
  String get listenMeaning => '뜻';

  @override
  String get listenSave => '저장';

  @override
  String listenSaved(String word) {
    return '\'$word\'을(를) 저장한 단어에 넣었어요';
  }

  @override
  String get listenTip => '팁: 처음엔 요지를 듣고, 두 번째에는 쓰고 싶은 단어를 저장해요.';

  @override
  String listenEpisode(int n) {
    return '$n화';
  }

  @override
  String get listenNowPlaying => '재생 중';

  @override
  String get listenEpisodes => '에피소드 목록';

  @override
  String listenHeardCount(int done, int total) {
    return '$done/$total 들음';
  }

  @override
  String listenEpisodeCount(int n) {
    return '$n개 에피소드';
  }

  @override
  String listenAboutHours(int h) {
    return '약 $h시간';
  }

  @override
  String listenMinutesLeft(int m) {
    return '$m분 남음';
  }

  @override
  String listenMinutes(int m) {
    return '$m분';
  }

  @override
  String get listenResume => '이어 듣기';

  @override
  String get listenToday => '오늘';

  @override
  String listenTodayBody(int m, int goal) {
    return '$m/$goal분 들었어요';
  }

  @override
  String get listenGoalDone => '오늘의 듣기 목표 달성!';

  @override
  String get listenTodayHint => '매일 조금씩 들으면 귀가 영어에 익숙해져요. 1분만 들어도 연속 학습이 이어져요.';

  @override
  String get listenMinuteUnit => '분';

  @override
  String get listenSources => '듣기 자료';

  @override
  String listenEpisodeDone(int n, String title) {
    return '$n화 완료! 다음: $title';
  }

  @override
  String get listenAllDone => '이 목록을 모두 들었어요!';

  @override
  String get listenBack => '5초 뒤로';

  @override
  String get listenForward => '5초 앞으로';

  @override
  String get listenSpeed => '재생 속도';

  @override
  String get listenPlay => '재생';

  @override
  String get listenPause => '일시정지';

  @override
  String get shareDeck => '카드 묶음 공유';

  @override
  String get shareDeckBody =>
      '친구가 hifive에서 이 코드를 입력하거나 링크를 열면 돼요. 단어와 뜻만 공유되고 학습 진도는 공유되지 않아요.';

  @override
  String get shareDeckUpdated => '여기를 다시 열 때마다 공유된 묶음이 최신 단어로 업데이트돼요.';

  @override
  String get shareDeckSending => '코드를 만드는 중…';

  @override
  String get shareCopy => '복사';

  @override
  String get shareCopied => '복사했어요';

  @override
  String get shareSend => '친구에게 보내기';

  @override
  String get shareStop => '공유 중지';

  @override
  String get shareStopTitle => '이 묶음 공유를 중지할까요?';

  @override
  String get shareStopBody => '코드와 링크를 더 이상 쓸 수 없어요. 이미 추가한 사람은 자기 사본을 계속 가져요.';

  @override
  String get shareStopped => '공유를 중지했어요';

  @override
  String shareMessage(String title, String link, String code) {
    return 'hifive에서 \"$title\" 묶음을 학습해 보세요: $link\n또는 hifive를 열고 카드 묶음에서 코드 입력을 눌러 입력하세요: $code';
  }

  @override
  String get importDeck => '코드 입력';

  @override
  String get importTitle => '공유된 묶음 추가';

  @override
  String get importHint => '6자리 코드 또는 링크';

  @override
  String get importOpen => '묶음 보기';

  @override
  String get importAdd => '내 묶음에 추가';

  @override
  String importAdded(String title) {
    return '\"$title\"을(를) 추가했어요';
  }

  @override
  String get importBadCode => '코드는 K7M2QX처럼 영문자와 숫자 6자리예요.';

  @override
  String importWordCount(int n) {
    return '단어 $n개';
  }

  @override
  String importMore(int n) {
    return '외 $n개';
  }

  @override
  String get shareErrorNotFound => '이 코드의 묶음을 찾을 수 없어요. 공유가 중지됐을 수 있어요.';

  @override
  String get shareErrorOffline => '연결할 수 없어요. 네트워크를 확인하고 다시 시도하세요.';

  @override
  String get shareErrorSignIn => '공유하려면 로그인하고 온라인이어야 해요.';

  @override
  String get shareErrorTooMany => '이미 100개의 묶음을 공유 중이에요. 일부 공유를 중지하고 다시 시도하세요.';

  @override
  String get shareErrorRejected => '이 묶음은 너무 커서 공유할 수 없어요(최대 500단어).';

  @override
  String get helpTitle8 => '정원과 집중';

  @override
  String get helpBody8 =>
      '공부하는 날마다 정원이 조금씩 더 푸르러져요.\n\n공부로 자라는 나무\n\n• 새 단어나 복습할 단어를 1.5초 이상 떠올려 복습할 때마다 나무에 물을 줘요. 하루에 최대 5번까지 줄 수 있고, 서로 다른 3일에 걸쳐 10번 주면 정원에 공부 나무가 자라요.\n• 정원에서 공부 나무 종류를 골라요. 꾸준히 공부할수록 더 많은 종류가 열려요.\n\n집중 모드\n\n• 시간을 정하고 태그(영어, 쓰기, 업무…)를 고른 뒤 시작하면, 집중하는 동안 나무가 자라요.\n• iPhone에서는 집중하는 동안 방해되는 앱을 차단할 수 있어요.\n• 앱을 30초 넘게 떠나거나 포기하면 나무가 시들어요. 화면을 잠가도 나무는 계속 자라요.\n• 25분 이상 집중한 뒤 복습할 단어 몇 개를 복습해 나무에 꽃을 피워요.\n\n곧 출시\n\n• 편안한 소리와 호흡 연습.\n• 자라는 나무와 복습할 단어 수를 보여 주는 홈 화면 위젯.';

  @override
  String get helpTitle9 => '듣기 연습';

  @override
  String get helpBody9 =>
      '매일 조금씩 들으면 귀가 언어에 익숙해져요. 듣기에는 듣기와 받아쓰기, 두 탭이 있어요.\n\n듣기\n\n• 수준별로 고른 팟캐스트와 영상을 앱에서 바로 재생해요. 5초 뒤로·앞으로, 0.75× 또는 0.5×로 느리게.\n• 앱이 듣던 곳을 기억하고, 다음 에피소드로 넘어가며, 다 들은 에피소드를 표시해요.\n• 모르는 단어가 들리면 \'단어 저장\'을 누르세요. 오늘의 복습에 들어가요.\n\n받아쓰기\n\n• 실제 목소리로 녹음된 약 2,000개 레슨(대화, 이야기, 뉴스, TOEIC, IELTS, TED-Ed…): 한 문장씩 듣고 입력한 뒤 단어별로 확인해요. 필요하면 0.75×로 느리게.\n• 소리 내어 읽기: 문장을 다 쓰면 소리 내어 읽어요. 휴대폰이 목소리를 인식해 단어별로 채점해요.\n• 수준별, 주제별 또는 배우는 단어로 만든 짧은 문장을 기기 음성으로 들려줘요.\n\n목표\n\n• 1분만 들어도 그날은 연속 학습에 포함돼요. 추천 목표: 하루 30분.\n\n곧 출시\n\n• 음성에 맞춰 흐르는 이중 언어 자막.\n• 수준별 듣기 자료 추가.';

  @override
  String get helpTitle10 => '커뮤니티';

  @override
  String get helpBody10 =>
      '함께 공부하면 꾸준히 하기 쉬워요. 카드 묶음을 열고 지구본을 눌러 커뮤니티로 가요.\n\n묶음 공유\n\n• 묶음을 열고 •••에서 카드 묶음 공유를 누르면 6자리 코드와 보낼 링크가 생겨요.\n• 카드 묶음에서 코드 입력을 누르고 코드나 링크를 붙여 넣어 미리 본 뒤 내 묶음에 추가해요.\n• 단어와 뜻만 공유되고 학습 진도는 공유되지 않아요.\n\n둘러보기\n\n• 인기순이나 최신순으로 공개 묶음을 찾아 내 묶음에 추가해요.\n• 공유할 때 공개를 켜면 내 묶음이 여기에 나와요(처음에는 커뮤니티 규칙에 동의해요).\n• 부적절한 내용은 신고하거나 만든 사람을 차단할 수 있어요.\n\n스터디 그룹\n\n• 그룹을 만들고 주간 학습일 목표를 정한 뒤 친구에게 초대 코드를 보내요.\n• 주간 표에서 누가 어느 날 공부했는지, 누가 목표를 달성했는지 보여요. 단어 복습, 수업, 1분 듣기 모두 포함돼요.\n\n수업\n\n• 선생님이 수업을 만들고 학생에게 코드를 보내 마감이 있는 묶음을 내요.\n• 학생은 공부하기를 눌러 묶음을 추가하고 평소처럼 복습해요. 진도는 자동으로 업데이트돼요.\n• 선생님은 학생마다 몇 단어를 배웠는지, 누가 끝냈고 누가 늦었는지 봐요.';

  @override
  String get helpTitle11 => '말하기와 발음';

  @override
  String get helpBody11 =>
      '말하기를 연습하는 세 가지 방법, 모두 휴대폰에서 바로 채점돼요.\n\n따라 말하기\n\n• 녹음 레슨을 고르고, 문장마다 원어민 목소리를 듣고 따라 말해요. \'동시에\' 말하거나 \'듣고 나서\' 말할 수 있어요.\n• 앱이 단어별로 채점하고, 원문 대비 속도와 지연을 보여 준 뒤 원음과 내 목소리를 들려줘 비교하게 해요.\n• 멈추고 점수를 받아야 다음 문장으로 넘어가요.\n\n소리 내어 읽기\n\n• 받아쓰기에서 문장을 다 쓰면 소리 내어 읽으며 발음을 연습해요.\n\n4-3-2 말하기\n\n• 주제를 고르고 아이디어를 본 뒤 4분, 3분, 2분 세 라운드로 말해요. 같은 내용을 더 짧은 시간에 말하면 더 유창해져요.\n• 라운드마다 분당 단어 수, 멈춤 횟수, um·uh 같은 군말 수가 나와요.\n• 피드백을 요청하면 AI가 세 라운드를 보고 더 잘 말하는 방법을 알려 줘요.\n\n알아 두세요\n\n• 처음 쓸 때 앱이 마이크와 음성 인식 권한을 요청해요. 지금은 iPhone에서 쓸 수 있고, Android는 곧 나와요.';

  @override
  String get helpTitle12 => 'SQ3R 읽기';

  @override
  String get helpBody12 =>
      'SQ3R은 오래 기억하기 위한 다섯 단계 읽기 방법이에요. 읽을거리는 단편 소설, 어린이 이야기, 뉴스, TED-Ed로 A1부터 C2까지 있어요.\n\n다섯 단계\n\n1. 훑어보기: 제목, 길이, 첫 문장을 보고 무엇에 관한 글인지 짐작해요.\n2. 질문: 글이 답해 주었으면 하는 질문을 1–3개 써요.\n3. 읽기: 답을 찾으며 꼼꼼히 읽어요. 단어를 누르면 뜻을 찾고 저장할 수 있어요.\n4. 떠올리기: 글을 덮고 기억으로 요약해요. AI가 핵심 내용을 몇 개 기억했는지, 무엇이 빠졌고 무엇을 잘못 기억했는지 알려 줘요.\n5. 복습: 글이 1, 3, 7, 14, 30일 뒤 \'오늘 복습\'에 다시 나와요.\n\n팁\n\n• 모든 단어를 기억할 필요는 없어요. 내 말로 쓰세요. 핵심 내용이 가장 중요해요.';

  @override
  String get sharePublic => '둘러보기에 공개';

  @override
  String sharePublicOn(String name) {
    return '누구나 이 묶음을 찾을 수 있어요. 표시 이름: $name';
  }

  @override
  String get sharePublicOff => '코드나 링크가 있는 사람만 열 수 있어요.';

  @override
  String get rulesTitle => '커뮤니티 규칙';

  @override
  String get rulesBody =>
      '공개 묶음은 모두의 학습을 도와요. 묶음을 공개하면 다음에 동의하는 거예요:\n\n• 언어 학습 내용만 공유해요.\n• 모욕, 혐오, 선정적이거나 폭력적인 내용, 다른 사람의 개인정보는 올리지 않아요.\n• 스팸이나 광고는 안 돼요.\n• 공유할 권리가 있는 내용만 써요.\n\n여러 사람이 신고한 묶음은 검토를 위해 숨겨지고, 규칙을 어긴 계정은 정지될 수 있어요.';

  @override
  String get rulesAccept => '동의해요';

  @override
  String get exploreTitle => '묶음 둘러보기';

  @override
  String get exploreSearch => '묶음 검색';

  @override
  String get explorePopular => '인기';

  @override
  String get exploreNewest => '최신';

  @override
  String get exploreEmpty => '아직 공개 묶음이 없어요. 내 묶음을 공유하고 공개로 바꿔 첫 번째가 되어 보세요!';

  @override
  String get exploreNoResults => '맞는 묶음이 없어요.';

  @override
  String get exploreMore => '더 보기';

  @override
  String exploreMeta(int count, String author) {
    return '단어 $count개 · $author';
  }

  @override
  String exploreAdds(int count) {
    return '$count회 추가';
  }

  @override
  String get exploreAuthorUnknown => 'hifive 학습자';

  @override
  String get exploreUnblock => '차단한 모든 사람 차단 해제';

  @override
  String get exploreUnblocked => '차단을 해제했어요';

  @override
  String get reportDeck => '신고';

  @override
  String get reportTitle => '이 묶음 신고';

  @override
  String get reportOffensive => '모욕적이거나 부적절함';

  @override
  String get reportSpam => '스팸 또는 광고';

  @override
  String get reportWrong => '틀린 곳이 많음';

  @override
  String get reportCopyright => '저작권 침해';

  @override
  String get reportOther => '기타';

  @override
  String get reportDone => '고마워요. 이 묶음은 더 이상 보이지 않아요.';

  @override
  String get blockOwner => '만든 사람 차단';

  @override
  String blockTitle(String author) {
    return '$author님을 차단할까요?';
  }

  @override
  String get blockBody =>
      '둘러보기에서 이 사람의 묶음이 더 이상 보이지 않아요. 둘러보기 맨 아래에서 차단을 해제할 수 있어요.';

  @override
  String get blockDone => '차단했어요';

  @override
  String get editDeck => '묶음 편집';

  @override
  String get deckName => '묶음 이름';

  @override
  String get deckIcon => '아이콘';

  @override
  String get save => '저장';

  @override
  String get deckCreate => '묶음 만들기';

  @override
  String get deckOrAi => '또는 AI가 주제에 맞는 단어를 채우게 하기';

  @override
  String get deckMine => '내 묶음';

  @override
  String get addWords => '단어 추가';

  @override
  String get addWordTitle => '묶음에 단어 추가';

  @override
  String get addWordWord => '단어 또는 구';

  @override
  String get addWordMeaning => '뜻';

  @override
  String get addWordExample => '예문(선택)';

  @override
  String get addWordSave => '추가';

  @override
  String get addWordDone => '완료';

  @override
  String addWordAdded(int n) {
    return '$n개 추가했어요';
  }

  @override
  String get addWordExists => '이 단어는 이미 묶음에 있어요.';

  @override
  String get deckDescription => '설명(선택)';

  @override
  String get communityTitle => '커뮤니티';

  @override
  String get tabExplore => '둘러보기';

  @override
  String get tabGroups => '스터디 그룹';

  @override
  String get tabClasses => '수업';

  @override
  String get groupsIntro => '친구와 함께 공부해요: 주간 학습일 목표를 정하고 오늘 누가 공부했는지 봐요.';

  @override
  String get classesIntro => '선생님이 마감일이 있는 묶음을 내고 학생별 진도를 봐요.';

  @override
  String get groupCreate => '그룹 만들기';

  @override
  String get classCreate => '수업 만들기';

  @override
  String get circleJoin => '코드로 참여';

  @override
  String get groupsEmpty => '아직 그룹이 없어요. 그룹을 만들고 친구에게 코드를 보내요.';

  @override
  String get classesEmpty => '아직 수업이 없어요. 선생님이 보낸 코드를 입력하거나, 선생님이라면 수업을 만들어요.';

  @override
  String circleMembers(int n) {
    return '멤버 $n명';
  }

  @override
  String get circleTeacher => '선생님';

  @override
  String get circleOwner => '그룹장';

  @override
  String get circleYou => '나';

  @override
  String get circleMemberUnknown => '멤버';

  @override
  String circleGoal(int n) {
    return '목표: 주 $n일';
  }

  @override
  String get circleGoalLabel => '주간 목표';

  @override
  String circleDays(int n) {
    return '$n일';
  }

  @override
  String get circleNameHint => '이름';

  @override
  String get groupCreateTitle => '스터디 그룹 만들기';

  @override
  String get classCreateTitle => '수업 만들기';

  @override
  String get circleEditTitle => '이름과 목표 편집';

  @override
  String get circleJoinTitle => '그룹이나 수업 참여';

  @override
  String get circleJoinHint => '6자리 코드';

  @override
  String get circleCode => '초대 코드';

  @override
  String get circleInvite => '초대하기';

  @override
  String groupInviteMessage(String name, String link, String code) {
    return 'hifive의 \"$name\" 그룹에서 같이 공부해요: $link\n또는 hifive를 열고 카드 묶음, 커뮤니티, 스터디 그룹, 코드로 참여에서 입력하세요: $code';
  }

  @override
  String classInviteMessage(String name, String link, String code) {
    return 'hifive의 \"$name\" 수업에 참여하세요: $link\n또는 hifive를 열고 카드 묶음, 커뮤니티, 수업, 코드로 참여에서 입력하세요: $code';
  }

  @override
  String get circleThisWeek => '이번 주';

  @override
  String get circleReached => '목표 달성';

  @override
  String get circleLeave => '그룹 나가기';

  @override
  String get classLeave => '수업 나가기';

  @override
  String circleLeaveTitle(String name) {
    return '\"$name\"에서 나갈까요?';
  }

  @override
  String get circleLeaveBody => '초대 코드로 다시 참여할 수 있어요.';

  @override
  String get circleRemove => '내보내기';

  @override
  String circleRemoveTitle(String name) {
    return '$name님을 내보낼까요?';
  }

  @override
  String get circleRemoveBody => '코드가 있으면 다시 참여할 수 있어요.';

  @override
  String get circleEdit => '편집';

  @override
  String get circleErrorNotFound => '이 코드의 그룹이나 수업을 찾을 수 없어요.';

  @override
  String get circleErrorTooMany => '그룹이 꽉 찼거나 참여한 그룹과 수업이 너무 많아요.';

  @override
  String get classAssign => '묶음 내기';

  @override
  String get classAssignTitle => '수업에 묶음 내기';

  @override
  String get classPickDeck => '묶음 고르기';

  @override
  String get classDue => '마감일';

  @override
  String get classAssignments => '낸 묶음';

  @override
  String get classNoAssignments => '아직 낸 묶음이 없어요.';

  @override
  String classDueOn(String date) {
    return '마감 $date';
  }

  @override
  String classProgress(int done, int total) {
    return '$done/$total 단어';
  }

  @override
  String classDoneCount(int done, int all) {
    return '학생 $all명 중 $done명 완료';
  }

  @override
  String get classStudy => '공부하기';

  @override
  String get classDone => '완료';

  @override
  String get classLate => '마감 지남';

  @override
  String get classStudents => '학생';

  @override
  String get classUnassign => '내기 취소';

  @override
  String get classNoStudents => '아직 학생이 없어요. 수업에 초대 코드를 보내요.';

  @override
  String get classNoDecks => '먼저 단어가 있는 묶음을 만든 뒤 내 주세요.';

  @override
  String get continueWithEmail => '이메일로 계속하기';

  @override
  String get resetNeedsEmail => '비밀번호 재설정 링크를 받을 이메일을 입력하세요.';

  @override
  String get resetSent => '비밀번호 재설정 이메일을 보냈어요.';

  @override
  String get createAccountTitle => 'Hifive 계정 만들기';

  @override
  String get emailSignInTitle => '이메일로 로그인';

  @override
  String get emailSignInBody => '학습 기록을 저장하고 어느 기기에서든 이어서 공부하세요.';

  @override
  String get emailHint => '이메일';

  @override
  String get passwordHint => '비밀번호';

  @override
  String get working => '처리 중...';

  @override
  String get createAccount => '계정 만들기';

  @override
  String get signIn => '로그인';

  @override
  String get haveAccountSignIn => '계정이 있나요? 로그인';

  @override
  String get createNewAccount => '새 계정 만들기';

  @override
  String get forgotPassword => '비밀번호를 잊으셨나요?';

  @override
  String get dictTitle => '단어 찾기';

  @override
  String get dictSearchHint => '영어나 베트남어 단어를 입력하세요';

  @override
  String dictAddTo(String deck) {
    return '추가할 곳: $deck';
  }

  @override
  String get dictNewDeck => '새 묶음…';

  @override
  String get dictRecent => '최근';

  @override
  String get dictClearRecent => '기록 지우기';

  @override
  String dictAddedCount(int n) {
    return '$n개 추가';
  }

  @override
  String get dictAdd => '추가';

  @override
  String dictAddWord(String word, String deck) {
    return '$word을(를) $deck에 추가';
  }

  @override
  String dictUndoWord(String word, String deck) {
    return '$deck에서 $word 빼기';
  }

  @override
  String dictAddToDeck(String deck) {
    return '\"$deck\"에 추가';
  }

  @override
  String get dictInDeck => '이미 이 묶음에 있어요';

  @override
  String dictLearningIn(String deck) {
    return '\"$deck\"에서 학습 중';
  }

  @override
  String dictManual(String word) {
    return '\"$word\" 직접 입력';
  }

  @override
  String get dictManualPlain => '단어 직접 입력';

  @override
  String get dictDidYouMean => '혹시 이 단어인가요';

  @override
  String get dictMoreWords => '이렇게 시작하는 단어';

  @override
  String dictNotFound(String word) {
    return '\"$word\"을(를) 찾지 못했어요';
  }

  @override
  String get dictNotFoundBody => '철자를 확인하거나 단어와 뜻을 직접 입력하세요.';

  @override
  String get dictTooLong => '단어 하나나 짧은 구를 입력하세요.';

  @override
  String get dictFromVietnamese => '베트남어 → 영어';

  @override
  String dictFormPast(String lemma) {
    return '$lemma의 과거형';
  }

  @override
  String dictFormPastParticiple(String lemma) {
    return '$lemma의 과거분사';
  }

  @override
  String dictFormIng(String lemma) {
    return '$lemma의 -ing 형';
  }

  @override
  String dictFormPlural(String lemma) {
    return '$lemma의 복수형';
  }

  @override
  String dictFormComparative(String lemma) {
    return '$lemma의 비교급';
  }

  @override
  String dictFormSuperlative(String lemma) {
    return '$lemma의 최상급';
  }

  @override
  String dictFormThird(String lemma) {
    return '$lemma의 3인칭 단수형';
  }

  @override
  String dictFormOther(String lemma) {
    return '$lemma의 한 형태';
  }

  @override
  String get dictSpellingOf => '다른 철자';

  @override
  String dictContraction(String typed, String expansion) {
    return '$typed = $expansion';
  }

  @override
  String get dictNeedsMeaning => '아직 베트남어 뜻이 없어요';

  @override
  String get dictAddMeaning => '뜻 추가';

  @override
  String get dictDownloading => '오프라인 사전을 내려받는 중…';

  @override
  String get dictOffline => '오프라인 사전을 아직 내려받지 못해 hifive의 기본 단어만 찾을 수 있어요.';

  @override
  String get dictPickMeanings => '카드에 넣을 뜻 선택(최대 3개)';

  @override
  String get dictEditMeaning => '뜻 수정';

  @override
  String get dictMeaningHint => '카드에 들어갈 뜻';

  @override
  String get dictExample => '예문';

  @override
  String get dictDefinition => '영어 정의';

  @override
  String dictSource(String source) {
    return '출처: $source';
  }

  @override
  String get dictSpeak => '발음 듣기';

  @override
  String get dictClear => '검색어 지우기';

  @override
  String get dictLabelSlang => '속어';

  @override
  String get dictLabelInformal => '비격식';

  @override
  String get dictLabelFigurative => '비유';

  @override
  String get dictLabelUs => '미국';

  @override
  String get dictLabelUk => '영국';

  @override
  String get dictLabelLiterary => '문어';

  @override
  String get dictLabelHumorous => '익살';

  @override
  String get dictLabelFormal => '격식';

  @override
  String get dictLabelVulgar => '비속어';

  @override
  String get dictLabelOffensive => '모욕적';

  @override
  String get dictLabelDerogatory => '경멸적';

  @override
  String get dictDetails => '뜻풀이';

  @override
  String dictSynonyms(String words) {
    return '유의어: $words';
  }

  @override
  String dictAntonyms(String words) {
    return '반의어: $words';
  }

  @override
  String get dictPhrases => '구문';

  @override
  String get dictSignInForMore => '로그인하면 뜻풀이, 예문, 유의어를 볼 수 있어요.';

  @override
  String get dictDetailsLoading => '뜻풀이를 불러오는 중…';

  @override
  String get dictScan => '텍스트 스캔';

  @override
  String get scanTakePhoto => '사진 찍기';

  @override
  String get scanChoosePhoto => '사진 선택';

  @override
  String get scanAllowCamera => '카메라 허용';

  @override
  String get scanLiveHint => '글자를 탭해 찾아보거나, 사진을 찍어 단어를 골라 보세요';

  @override
  String get scanCapture => '촬영';

  @override
  String get scanReading => '사진에서 글자를 찾는 중…';

  @override
  String get scanNoText => '영어 글자를 찾지 못했어요';

  @override
  String get scanNoTextBody => '더 가까이, 밝은 곳에서 휴대폰을 반듯하게 들고 다시 찍어 보세요.';

  @override
  String get scanFailed => '이 사진을 읽을 수 없어요';

  @override
  String get scanCameraFailed => '카메라를 열 수 없어요';

  @override
  String get scanPhotoHint => '단어를 탭해 찾아보세요. 길게 눌러 끌면 구를 고를 수 있어요.';

  @override
  String get scanPickWord => '찾아볼 단어를 탭하세요';

  @override
  String get scanRetake => '다시 찍기';

  @override
  String dictTatoebaBy(String authors) {
    return 'Tatoeba · $authors';
  }

  @override
  String get wordNotesTitle => '잠금 화면 단어';

  @override
  String wordNotesBody(int n, String from, String to) {
    return '하루 $n개 단어를 $from부터 $to까지 나눠 보여줘요: 곧 잊을 단어와 곧 배울 새 단어. 잘 기억하는 단어는 빼요.';
  }

  @override
  String get deleteAccountTitle => '계정을 삭제할까요?';

  @override
  String get deleteAccountConfirm =>
      '계정, 단어, 학습 기록, 정원, 공유한 묶음이 모든 기기에서 영구 삭제돼요. 되돌릴 수 없어요.';

  @override
  String get deleteAccountAction => '영구 삭제';

  @override
  String get deleteAccountPassword => '확인을 위해 비밀번호를 입력하세요';

  @override
  String get deleteAccountDone => '계정이 삭제되었어요.';

  @override
  String get deleteAccountFailed => '계정을 삭제하지 못했어요. 연결을 확인하고 다시 시도하세요.';

  @override
  String get deleteAccountWorking => '계정을 삭제하는 중…';

  @override
  String get dictSearchBar => '단어를 찾아 묶음에 추가';

  @override
  String get homeDictSearch => '영어 단어 찾기';

  @override
  String get activityWords => '어휘';

  @override
  String get activityListening => '듣기';

  @override
  String get activityGames => '게임';

  @override
  String get activityFocus => '집중';

  @override
  String get activityFocusBreak => '집중 쉬는 시간';

  @override
  String activityWordsCount(int n) {
    return '단어 $n개';
  }

  @override
  String activityKnown(int known, int total) {
    return '$total개 중 $known개 기억';
  }

  @override
  String activityMinutes(int n) {
    return '$n분';
  }

  @override
  String activityScore(int n) {
    return '$n점';
  }

  @override
  String get activityBest => '최고 기록';

  @override
  String get activityFocusDone => '나무가 자랐어요';

  @override
  String get activityFocusWithered => '나무가 시들었어요';

  @override
  String get activityListenDone => '끝까지 들음';

  @override
  String get deleteDeck => '묶음 삭제';

  @override
  String get deleteDeckTitle => '이 묶음을 삭제할까요?';

  @override
  String get deleteDeckBody =>
      '묶음과 카드가 모든 기기에서 삭제돼요. 학습한 단어는 다시 추가하면 복습 기록이 남아 있어요.';

  @override
  String get deckDeleted => '묶음을 삭제했어요';

  @override
  String get guideForgot => '잊어버렸어요';

  @override
  String get guideForgotBody => '왼쪽으로 밀면 Hifive가 바로 다시 보여 줘요';

  @override
  String get guideHard => '조금 어려워요';

  @override
  String get guideHardBody => '아직 낯선 단어라면 아래로 밀어요';

  @override
  String get guideKnown => '기억해요';

  @override
  String get guideKnownBody => '뜻과 발음을 맞혔다면 위로 밀어요';

  @override
  String get guideEasy => '너무 쉬워요';

  @override
  String get guideEasyBody => '오른쪽으로 밀면 이 단어가 덜 나와요';

  @override
  String get todayNoWords => '아직 단어가 없어요';

  @override
  String get todayNoWordsBody => '단어장을 골라 시작하세요';

  @override
  String get listenLoading => '듣기 자료를 불러오는 중…';

  @override
  String get catalogFailed => '콘텐츠를 불러오지 못했어요. 연결을 확인하고 다시 시도해 주세요.';

  @override
  String get unitMinutes => '분';

  @override
  String get unitGames => '판';

  @override
  String get deckNoWords => '이 단어장에는 아직 단어가 없어요';

  @override
  String get newPerDayHint => '0~50개';

  @override
  String get newPerDayEdit => '하루 새 단어 수 입력';

  @override
  String get deckMadeWithAi => 'AI로 만든 단어장';

  @override
  String get generatingDeck => '만드는 중…';

  @override
  String get generateDailyLimit => '오늘 AI로 만들 수 있는 5번을 모두 썼어요. 내일 다시 해 보세요.';

  @override
  String get generateFailed => '단어장을 만들지 못했어요. 연결을 확인하고 다시 시도해 주세요.';

  @override
  String get generateNoWords => '이 주제에 맞는 단어를 찾지 못했어요. 다른 주제로 해 보세요.';

  @override
  String deckGenerated(int count) {
    return '카드 $count장을 만들었어요';
  }

  @override
  String get menuJournal => '일기';

  @override
  String get journalTitle => '일기';

  @override
  String get journalToday => '오늘';

  @override
  String get journalWriteToday => '오늘 일기 쓰기';

  @override
  String get journalContinue => '이어 쓰기';

  @override
  String get journalIdeaCaps => '오늘의 아이디어';

  @override
  String get journalHint => '오늘 하루를 영어로 써 보세요…';

  @override
  String journalWords(int n) {
    return '$n단어';
  }

  @override
  String journalStreak(int n) {
    return '$n일 연속';
  }

  @override
  String get journalReview => '첨삭 받기';

  @override
  String get journalReviewAgain => '다시 첨삭';

  @override
  String get journalReviewing => '첨삭 중…';

  @override
  String get journalTooShort => '첨삭을 받으려면 20자 이상 써 주세요.';

  @override
  String get journalDailyLimit => '오늘 첨삭 횟수를 다 썼어요. 내일 다시 와 주세요.';

  @override
  String get journalReviewFailed => '첨삭하지 못했어요. 연결을 확인하고 다시 시도해 주세요.';

  @override
  String get journalSignIn => '첨삭을 받으려면 로그인하세요.';

  @override
  String get journalScoreCaps => '점수';

  @override
  String get journalGrammar => '문법';

  @override
  String get journalSpelling => '철자';

  @override
  String get journalNaturalness => '자연스러움';

  @override
  String get journalIssuesCaps => '고칠 점';

  @override
  String get journalNoIssues => '틀린 곳이 없어요. 훌륭해요!';

  @override
  String get journalRewriteCaps => '더 자연스러운 표현';

  @override
  String get journalEdited => '첨삭 후에 글을 고쳤어요.';

  @override
  String get journalCopied => '복사했어요';

  @override
  String get journalPastCaps => '지난 날';

  @override
  String get journalEmpty => '아직 일기가 없어요. 오늘에 대해 몇 문장 써 보세요!';

  @override
  String get journalReminder => '일기 쓰기 알림';

  @override
  String journalReminderAt(String time) {
    return '매일 저녁 $time';
  }

  @override
  String get journalNoteTitle => '오늘의 일기를 써요 ✍️';

  @override
  String get journalNoteBody => '오늘 하루를 영어로 몇 문장 써 보세요. AI가 첨삭해 줘요.';

  @override
  String get journalFix => '수정';

  @override
  String get dictExplainVi => '베트남어 설명';

  @override
  String get dictExplainEn => '영어 정의';

  @override
  String get dictExplainKo => '한국어 정의';

  @override
  String get dictLevelBeginner => '초급';

  @override
  String get dictLevelIntermediate => '중급';

  @override
  String get dictLevelAdvanced => '고급';

  @override
  String get dictSynonymsTitle => '유의어';

  @override
  String get dictAntonymsTitle => '반의어';

  @override
  String get journalStepSpelling => '철자 확인 중…';

  @override
  String get journalStepGrammar => '문법 확인 중…';

  @override
  String get journalStepNatural => '자연스러운지 보는 중…';

  @override
  String get journalStepRewrite => '더 자연스럽게 고쳐 쓰는 중…';

  @override
  String get topicSheetBody => '사전에서 이 주제의 단어를 수준에 맞게 무작위로 골라 드려요. 개수만 정하세요.';

  @override
  String get surpriseSheetBody => '사전 전체에서 수준에 맞는 단어를 무작위로 골라 드려요. 개수만 정하세요.';

  @override
  String get avatarTitle => '프로필 사진';

  @override
  String get avatarBody => '정원의 식물을 골라 보세요. 잠긴 식물은 정원에서 잠금을 풀면 쓸 수 있어요.';

  @override
  String get avatarNone => '기본';

  @override
  String get avatarLocked => '정원에서 이 식물의 잠금을 풀면 쓸 수 있어요.';

  @override
  String get gardenSessions => '집중 기록';

  @override
  String gardenSessionsCount(int n) {
    return '$n회';
  }

  @override
  String get gardenSessionsEmpty => '아직 집중 기록이 없어요';

  @override
  String get gardenSessionsEmptyHint => '집중을 시작해 이 기간에 나무를 심어 보세요.';

  @override
  String get focusOutcomeDone => '심음';

  @override
  String get focusOutcomeWithered => '시듦';

  @override
  String get focusOutcomeCancelled => '취소됨';

  @override
  String focusMinutesOf(int minutes, int planned) {
    return '$minutes/$planned분';
  }

  @override
  String get focusBloomedTag => '꽃핌';

  @override
  String get journalApplyFix => '제안대로 고치기';

  @override
  String get journalFixed => '고침';

  @override
  String journalMarked(int n) {
    return '고칠 곳 $n개에 밑줄을 그었어요';
  }

  @override
  String get journalTapWord => '단어를 눌러 뜻을 찾고 덱에 저장하세요.';

  @override
  String get journalProgressCaps => '최근 30일 변화';

  @override
  String get journalAverage => '평균 점수';

  @override
  String journalChangeUp(int n) {
    return '이전 30일보다 +$n';
  }

  @override
  String journalChangeDown(int n) {
    return '이전 30일보다 −$n';
  }

  @override
  String get journalProgressEmpty => '2일 이상 첨삭을 받으면 변화 그래프가 보여요.';

  @override
  String journalWrittenDays(int n) {
    return '$n일 작성';
  }

  @override
  String journalIssueCount(int n) {
    return '오류 $n개';
  }

  @override
  String get journalProgressNote => '하루 첫 첨삭을 기준으로 해요.';

  @override
  String get journalMonthCaps => '이달의 일기';

  @override
  String get journalMonthEmpty => '이달에는 아직 일기가 없어요.';

  @override
  String get journalPrevMonth => '이전 달';

  @override
  String get journalNextMonth => '다음 달';

  @override
  String get journalAttemptsCaps => '첨삭 기록';

  @override
  String journalAttempt(int n) {
    return '$n번째';
  }

  @override
  String get journalAttemptLatest => '최신';

  @override
  String get journalAttemptText => '첨삭 당시 글';

  @override
  String get journalEdit => '일기 수정';

  @override
  String get journalStepReading => '일기를 읽고 있어요…';

  @override
  String get gameDueWords => '오늘 복습할 단어';

  @override
  String get dictationTitle => '받아쓰기';

  @override
  String get dictationTagline => '문장을 듣고 들은 대로 입력한 뒤 원문과 비교해요.';

  @override
  String get dictationDailyTip => '매일 30분 이상 연습하면 더 빨리 늘어요!';

  @override
  String get dictationStepListen => '듣기';

  @override
  String get dictationStepType => '받아쓰기';

  @override
  String get dictationStepCheck => '확인';

  @override
  String get dictationStepSpeak => '소리 내어 읽기';

  @override
  String get dictationLevelsCaps => '레벨별';

  @override
  String get dictationTopicsCaps => '주제별';

  @override
  String get dictationMine => '내가 배우는 단어의 문장';

  @override
  String get dictationMineHint => '내 단어장의 예문';

  @override
  String get dictationYourLevel => '내 레벨';

  @override
  String dictationSentences(int n) {
    return '$n문장';
  }

  @override
  String get dictationPlay => '듣기';

  @override
  String get dictationSlow => '느리게';

  @override
  String get dictationHint => '힌트';

  @override
  String get dictationTypeHint => '들은 내용을 입력하세요…';

  @override
  String get dictationCheck => '확인';

  @override
  String get dictationRetry => '다시 고치기';

  @override
  String get dictationNext => '다음 문장';

  @override
  String get dictationFinish => '결과 보기';

  @override
  String get dictationSpeak => '소리 내어 읽으며 발음을 연습해요';

  @override
  String dictationAccuracy(int n) {
    return '정확도 $n%';
  }

  @override
  String get dictationPerfect => '완벽해요!';

  @override
  String get dictationMissing => '빠진 단어';

  @override
  String dictationExtra(String words) {
    return '불필요: $words';
  }

  @override
  String get dictationResultTitle => '받아쓰기 완료';

  @override
  String dictationResultPerfect(int n, int total) {
    return '$total문장 중 $n문장 완벽';
  }

  @override
  String dictationMinutes(int n) {
    return '듣기 $n분';
  }

  @override
  String get dictationMissedCaps => '잘못 들은 단어';

  @override
  String get dictationAgain => '새 연습';

  @override
  String get dictationEmpty => '이 연습에는 문장이 없어요. 다른 레벨이나 주제를 골라 주세요.';

  @override
  String get dictationNeedPack => '사전을 내려받는 중이에요. 곧 레벨·주제별 연습이 열려요.';

  @override
  String get choiceTitle => '단어 고르기';

  @override
  String get choiceTagline => '베트남어 뜻을 보고 맞는 단어를 고르세요.';

  @override
  String get choicePlayHint => '10문제 · 빨리 고를수록 점수가 올라가요';

  @override
  String get choiceDecksCaps => '내 단어장';

  @override
  String get choiceTopicsCaps => '사전 주제';

  @override
  String choiceTimed(int n) {
    return '문제당 $n초';
  }

  @override
  String get choiceRelaxed => '끄면 시간 제한 없이 천천히 할 수 있어요.';

  @override
  String get choiceHint => '힌트 (−5)';

  @override
  String get choiceTimeUp => '시간 초과!';

  @override
  String get choiceGreat => '훌륭해요!';

  @override
  String get choiceGood => '잘했어요!';

  @override
  String get choiceKeep => '힘내요!';

  @override
  String choiceRight(int n, int total) {
    return '$total문제 중 $n개 정답';
  }

  @override
  String choiceXp(int n) {
    return '+$n XP';
  }

  @override
  String choiceBest(int n) {
    return '최고 $n';
  }

  @override
  String get choiceNewBest => '신기록!';

  @override
  String choiceReviewed(int n) {
    return '복습할 단어 $n개 완료';
  }

  @override
  String get choiceMissedCaps => '틀린 단어';

  @override
  String get choiceSave => '저장';

  @override
  String get choiceSaved => '저장됨';

  @override
  String get choiceReplayMissed => '틀린 단어 다시 하기';

  @override
  String get choiceAgain => '새 게임';

  @override
  String get choiceNotEnough => '단어가 부족해요. 다른 단어장이나 주제를 골라 주세요.';

  @override
  String get choiceQuit => '이번 게임을 그만할까요?';

  @override
  String get choiceQuitBody => '이번 점수는 기록되지 않아요. 이미 답한 단어는 복습에 남아요.';

  @override
  String get gameDueHint => '철자를 맞히면 복습으로 기록돼요';

  @override
  String gameReviewed(int n) {
    return '복습할 단어 $n개를 복습했어요';
  }

  @override
  String get dictPhrasesHint => '구를 눌러 뜻을 보고 별도 카드로 학습하세요.';

  @override
  String dictPhraseAdded(String phrase) {
    return '“$phrase” 추가됨';
  }

  @override
  String get cardMoreExamples => '눌러서 다른 문장 보기';

  @override
  String homeAssignmentFrom(String name) {
    return '새 과제 · $name';
  }

  @override
  String homeAssignmentDue(String date, int n) {
    return '$date까지 · 단어 $n개';
  }

  @override
  String homeAssignmentMore(int n) {
    return '외 $n개';
  }

  @override
  String get widgetTitle => '오늘의 복습';

  @override
  String get widgetDue => '복습할 단어';

  @override
  String get widgetDone => '오늘 완료';

  @override
  String widgetNew(int n) {
    return '새 단어 +$n';
  }

  @override
  String widgetTree(int n, int total) {
    return '공부 나무 · 물 주기 $n/$total';
  }

  @override
  String widgetStreak(int n) {
    return '$n일';
  }

  @override
  String importOtherLanguage(String language) {
    return '이 묶음은 $language 묶음이에요. $language 학습으로 바꾸면 묶음 목록에 보여요.';
  }

  @override
  String listenSoon(String language) {
    return '$language 듣기 영상은 곧 나와요. 그동안 위의 받아쓰기를 연습해 보세요.';
  }

  @override
  String topikLevel(int n, String name) {
    return 'TOPIK $n급 - $name';
  }

  @override
  String get topikBody =>
      '한국어능력시험(TOPIK)은 6등급이에요. 1–2급은 초급, 3–4급은 중급, 5–6급은 고급이에요.';

  @override
  String get leaderTitle => '랭킹';

  @override
  String get leaderStudy => '학습';

  @override
  String get leaderFocus => '집중';

  @override
  String get leaderWeek => '이번 주';

  @override
  String get leaderMonth => '이번 달';

  @override
  String get leaderStudyHint => '카드 복습, 듣기, 받아쓰기 시간';

  @override
  String get leaderFocusHint => '끝까지 마친 집중 시간';

  @override
  String get leaderJoinTitle => '랭킹에 내 이름 보이기';

  @override
  String get leaderJoinBody =>
      '모두가 내 이름, 프로필 사진, 학습 시간을 볼 수 있어요. 언제든 나갈 수 있어요.';

  @override
  String get leaderJoin => '참여하기';

  @override
  String get leaderLeave => '랭킹에서 나가기';

  @override
  String get leaderNeedName => '먼저 프로필에서 이름을 정해 주세요.';

  @override
  String get leaderSignIn => '프로필에서 로그인하면 랭킹을 보고 다른 사람과 겨룰 수 있어요.';

  @override
  String get leaderEmpty => '아직 아무도 없어요. 첫 번째가 되어 보세요!';

  @override
  String get leaderYou => '나';

  @override
  String leaderRank(int rank) {
    return '$rank위';
  }

  @override
  String get leaderNotRanked => '순위 없음';

  @override
  String get leaderFailed => '랭킹을 불러오지 못했어요. 다시 시도해 주세요.';

  @override
  String get leaderAnonymous => '학습자';

  @override
  String get leaderOpenFocus => '집중 랭킹';

  @override
  String get leaderOpenStudy => '학습 랭킹';

  @override
  String get leaderOpenHint => '이번 주 누가 가장 열심히 했는지 보세요';

  @override
  String get leaderCircle => '랭킹';

  @override
  String get homeWhatToLearn => '오늘 무엇을 공부할지 고민되나요?';

  @override
  String get homeAskAi => 'AI에게 추천받기';

  @override
  String get coachScanTitle => 'AI가 오늘의 학습을 분석하고 있어요';

  @override
  String get coachScanReady => '이렇게 추천해요';

  @override
  String coachScanDue(int n) {
    return '복습할 단어 $n개';
  }

  @override
  String get coachScanNoDue => '복습할 단어가 없어요';

  @override
  String get coachScanReviewed => '오늘 단어를 복습했어요';

  @override
  String get coachScanListened => '오늘 듣기를 했어요';

  @override
  String get coachScanNotListened => '오늘 아직 듣기를 안 했어요';

  @override
  String get coachScanJournal => '오늘 일기를 썼어요';

  @override
  String get coachScanNoJournal => '오늘 일기를 아직 안 썼어요';

  @override
  String coachScanStreak(int n) {
    return '$n일 연속 학습';
  }

  @override
  String get coachScanNoStreak => '아직 연속 학습이 없어요';

  @override
  String get vocabGamesTitle => '단어 게임';

  @override
  String get vocabGamesTagline => '놀면서 단어를 오래 기억해요';

  @override
  String get vocabGamesPromo => '글자 맞추고 단어 고르며 오래 기억해요';

  @override
  String gameBest(int n) {
    return '최고 $n';
  }

  @override
  String get gameSetupFlow => '맞출 단어 고르기';

  @override
  String get flowNoWords => '맞출 단어가 없어요. 글자나 음절이 2개 이상인 단어가 필요해요.';

  @override
  String get gameAgain => '다시 하기';

  @override
  String get dictationRecordedCaps => '실제 음성 듣기';

  @override
  String get dictationRecordedHint => '대화, 뉴스, 시험 연습… 각 강의는 열 때 내려받아요.';

  @override
  String get dictationRecordedLoading => '강의 목록을 불러오는 중…';

  @override
  String dictationLessonCount(int n) {
    return '강의 $n개';
  }

  @override
  String dictationSentenceCount(int n) {
    return '$n문장';
  }

  @override
  String get dictationAllLevels => '전체';

  @override
  String dictationAudioDownloading(int percent) {
    return '오디오 내려받는 중… $percent%';
  }

  @override
  String get dictationAudioFailed => '강의 오디오를 내려받지 못했어요. 연결을 확인하고 다시 시도하세요.';

  @override
  String get dictationStorage => '내려받은 오디오';

  @override
  String get dictationStorageTitle => '내려받은 오디오를 삭제할까요?';

  @override
  String dictationStorageText(String size) {
    return '내려받은 오디오가 $size를 차지해요. 강의를 열면 다시 내려받아요.';
  }

  @override
  String get dictationStorageDelete => '삭제';

  @override
  String get dictationCourseConversations => '일상 대화';

  @override
  String get dictationCourseStories => '짧은 이야기';

  @override
  String get dictationCourseKids => '어린이 이야기';

  @override
  String get dictationCourseNumbers => '숫자와 알파벳';

  @override
  String get dictationCourseSpelling => '이름 철자';

  @override
  String get dictationCourseNews => '뉴스';

  @override
  String get dictationCourseMedical => '의료 영어 (OET)';

  @override
  String get dictationCourseYoutube => '유튜브 영상';

  @override
  String get listenTabListen => '듣기';

  @override
  String get listenTabIntro => '팟캐스트와 영상을 끝까지 듣고 요점을 파악해요.';

  @override
  String get dictationContinueCaps => '이어서 학습';

  @override
  String get dictationSentencesCaps => '짧은 문장 · 기기 음성';

  @override
  String get dictationSentencesHint => '사전 예문을 기기가 읽어 줘요. 수준이나 주제로 골라요.';

  @override
  String get zoomLetters => '글자 크기';

  @override
  String get deckGeneratingTitle => '단어장 만드는 중';

  @override
  String deckGeneratingBody(int n) {
    return '$n개 단어를 고르는 중…';
  }

  @override
  String get deckGeneratingPlay => '기다리는 동안 틱택토 한 판';

  @override
  String get deckReadyBanner => '단어장이 준비됐어요!';

  @override
  String get ticCaps => '틱택토';

  @override
  String get ticYourTurn => '내 차례';

  @override
  String get ticBotTurn => '봇 차례';

  @override
  String get ticYouWin => '이겼어요! 🎉';

  @override
  String get ticBotWin => '봇이 이겼어요! 🤖';

  @override
  String get ticDraw => '무승부! 🤝';

  @override
  String get ticYou => '나';

  @override
  String get ticBot => '봇';

  @override
  String get ticAgain => '다시 하기';

  @override
  String get ticMedium => '보통';

  @override
  String get deckReviewTitle => '단어 고르기';

  @override
  String get deckReviewCaps => '단어 목록';

  @override
  String deckReviewSelected(int n, int total) {
    return '$n/$total개 선택';
  }

  @override
  String get deckReviewAll => '모두 선택';

  @override
  String get deckReviewNone => '모두 해제';

  @override
  String deckReviewAdd(int n) {
    return '$n개 단어 추가';
  }

  @override
  String get deckCreateEmpty => '또는 빈 묶음을 만들어 직접 단어 추가';

  @override
  String get helpTips => '알아 두면 좋아요';

  @override
  String get flowTipRotate => '가로로 돌리면 글자가 커져요';

  @override
  String get flowTipZoom => '글자 아래 눈금자를 끌어 크기를 바꿔요';

  @override
  String get flowTipHint => '힌트를 누르면 첫 글자가 보여요';

  @override
  String get choiceHowToTitle => '단어 고르기 방법';

  @override
  String get choiceGoalBody => '베트남어 뜻을 보고 네 개 중 알맞은 단어를 골라요.';

  @override
  String get choicePointsTitle => '점수';

  @override
  String get choicePointsBody => '정답 10점, 빨리 맞히면 더 받아요. 3연속 ×1.5, 5연속 ×2.';

  @override
  String get choiceReviewTitle => '복습';

  @override
  String get choiceReviewBody => '복습할 단어를 맞히면 복습한 것으로 쳐요.';

  @override
  String get choiceTipTimer => '타이머: 문제당 10초';

  @override
  String get choiceTipHint => '힌트(−5)는 빈칸 예문을 보여 줘요';

  @override
  String get choiceTipMissed => '판이 끝나면 틀린 단어를 다시 풀어요';

  @override
  String get helpTryIt => '답을 눌러 보세요';

  @override
  String get journalReviewReady => '일기 검토가 끝났어요!';

  @override
  String get dictationAudioReady => '강의가 준비됐어요!';

  @override
  String get readAloudStart => '소리 내어 읽기';

  @override
  String get readAloudStop => '멈추기';

  @override
  String get readAloudListening => '듣고 있어요… 다 읽으면 멈추기를 누르세요';

  @override
  String get readAloudPerfect => '모든 단어를 정확히 읽었어요!';

  @override
  String get readAloudAgain => '다시 읽기';

  @override
  String get readAloudCompare => '원어민 발음 다음에 내 목소리 듣기';

  @override
  String get readAloudNothing => '아무것도 들리지 않았어요. 마이크 가까이에서 더 크게 읽어 보세요.';

  @override
  String get readAloudFailed => '녹음을 시작할 수 없어요. 다시 시도해 주세요.';

  @override
  String get readAloudInterrupted => '녹음이 중단됐어요. 다시 읽어 주세요.';

  @override
  String get readAloudDenied => '발음을 확인하려면 마이크와 음성 인식이 필요해요. 설정에서 허용할 수 있어요.';

  @override
  String get readAloudSettings => '설정 열기';

  @override
  String readAloudScore(int n) {
    return '$n% 정확해요';
  }

  @override
  String get shadowTitle => '따라 말하기';

  @override
  String get shadowAlong => '동시에';

  @override
  String get shadowAfter => '듣고 나서';

  @override
  String get shadowAlongHint => '마이크를 누르면 문장이 재생돼요. 함께 따라 말하세요';

  @override
  String get shadowAfterHint => '문장을 듣고 마이크를 눌러 똑같이 말해 보세요';

  @override
  String get shadowUnsupported => '문장마다 듣고 따라 하세요. 이 휴대폰에서는 아직 채점할 수 없어요';

  @override
  String shadowPace(int n) {
    return '원본 대비 속도 $n%';
  }

  @override
  String shadowLag(String s) {
    return '$s초 늦음';
  }

  @override
  String get speakTitle => '4-3-2 말하기';

  @override
  String get speakIntro =>
      '한 주제로 세 번 말해요: 4분, 3분, 그리고 2분. 같은 내용을 점점 짧은 시간에 말하면서 더 유창해져요.';

  @override
  String get speakSoon => '이 언어의 말하기 주제는 곧 추가돼요.';

  @override
  String get speakPickTopic => '주제 고르기';

  @override
  String get speakUnsupported => '이 휴대폰은 아직 녹음과 음성 인식을 지원하지 않아 4-3-2를 쓸 수 없어요.';

  @override
  String get speakIdeas => '아이디어';

  @override
  String get speakPrep =>
      '아이디어를 읽고 무엇을 말할지 생각해 보세요. 준비되면 1라운드를 시작해 시간이 끝날 때까지 말하세요.';

  @override
  String get speakFinishEarly => '일찍 끝내기';

  @override
  String get speakListening => '듣고 있어요… 시간이 끝날 때까지 계속 말하세요';

  @override
  String get speakNextHint => '다음 라운드: 같은 내용을 더 짧은 시간에, 덜 멈추며 말해 보세요.';

  @override
  String get speakWpm => '단어/분';

  @override
  String get speakPauses => '멈춤';

  @override
  String get speakFillers => '군말';

  @override
  String get speakDone => '세 라운드 모두 완료!';

  @override
  String get speakAskAi => 'AI 피드백 받기';

  @override
  String get speakAgain => '이 주제 다시 연습하기';

  @override
  String get speakFluency => '유창성';

  @override
  String get speakVocabulary => '어휘';

  @override
  String get speakGrammar => '문법';

  @override
  String get speakErrLimit => '오늘의 피드백을 모두 사용했어요. 내일 다시 와 주세요.';

  @override
  String get speakErrLength => '피드백을 하기에는 말한 내용이 너무 적어요.';

  @override
  String get speakErrUnauthorized => '피드백을 받으려면 다시 로그인하세요.';

  @override
  String get speakErrUnavailable => '지금은 피드백을 받을 수 없어요. 나중에 다시 시도하세요.';

  @override
  String speakMinutes(int n) {
    return '$n분';
  }

  @override
  String speakStartRound(int n, int minutes) {
    return '$n라운드 시작 · $minutes분';
  }

  @override
  String speakRoundDone(int n) {
    return '$n라운드 완료!';
  }

  @override
  String speakPlayRound(int n) {
    return '$n라운드 다시 듣기';
  }

  @override
  String get combineTitle => '문장 합치기';

  @override
  String get combineCard => '짧은 문장을 더 좋은 한 문장으로';

  @override
  String get combineIntro =>
      '짧은 문장들을 모든 뜻을 살려 한 문장으로 합치세요. 세트마다 and/but/so, because, although, who/which 같은 패턴을 연습해요. 정답은 여러 개이고 AI가 확인해 줘요.';

  @override
  String get combineSoon => '이 언어의 문장 합치기는 곧 추가돼요.';

  @override
  String get combineAsk => '한 문장으로 합치세요:';

  @override
  String get combineHint => '합친 문장을 쓰세요…';

  @override
  String get combineOffline => '지금은 AI로 확인할 수 없어요. 모범 답안과 비교해 보세요.';

  @override
  String get combineLimit => '오늘의 AI 확인을 모두 사용했어요. 모범 답안과 비교해 보세요.';

  @override
  String get combineBetter => '고친 문장';

  @override
  String get combineOthers => '다른 좋은 표현';

  @override
  String combinePattern(String words) {
    return '연습: $words';
  }

  @override
  String combineRight(int n) {
    return '맞아요! $n%';
  }

  @override
  String combineScore(int n) {
    return '$n%';
  }

  @override
  String get readingTitle => 'SQ3R 읽기';

  @override
  String get readingIntro =>
      '다섯 단계로 오래 기억하는 읽기: 훑어보기, 질문 만들기, 읽기, 글을 덮고 기억으로 요약하기, 그리고 1, 3, 7…일 뒤 복습하기.';

  @override
  String get readingCoursesCaps => '글 고르기';

  @override
  String get readingNoTexts => '아직 휴대폰에 글이 없어요. 인터넷에 연결해 내려받으세요.';

  @override
  String get sq3rSurvey => '훑어보기';

  @override
  String get sq3rQuestion => '질문';

  @override
  String get sq3rRead => '읽기';

  @override
  String get sq3rRecite => '떠올리기';

  @override
  String get sq3rReview => '복습';

  @override
  String get readingSurveyTip => '훑어보기: 제목, 길이, 첫 문장. 읽기 전에 무슨 내용일지 짐작해 보세요.';

  @override
  String get readingOpening => '첫 문장';

  @override
  String get readingNextQuestion => '다음: 질문 만들기';

  @override
  String get readingQuestionTip =>
      '글이 답해 주길 바라는 질문을 1–3개 써 보세요. 목적을 갖고 읽으면 더 잘 기억해요.';

  @override
  String get readingNextRead => '다음: 읽기';

  @override
  String get readingReadTip => '꼼꼼히 읽으며 답을 찾아보세요. 단어를 누르면 뜻을 찾고 저장할 수 있어요.';

  @override
  String get readingNextRecite => '다 읽었어요, 글 덮기';

  @override
  String get readingReciteTip =>
      '글을 보지 말고 기억나는 것을 요약하고 질문에 답해 보세요. AI가 원문과 비교해 줘요.';

  @override
  String get readingReviewTip => '복습: 글을 열지 말고 아직 기억나는 내용을 써 보세요.';

  @override
  String get readingSummaryHint => '내 말로 요약하기…';

  @override
  String get readingErrLength => 'AI가 비교할 수 있도록 조금 더 써 주세요.';

  @override
  String get readingErrLimit => '오늘의 AI 확인을 모두 사용했어요. 아래 원문과 비교해 보세요.';

  @override
  String get readingErrOffline => '지금은 AI로 확인할 수 없어요. 아래 원문과 비교해 보세요.';

  @override
  String get readingCoverage => '기억한 요점';

  @override
  String get readingAccuracy => '정확도';

  @override
  String get readingMissed => '빠진 요점';

  @override
  String get readingMistakes => '잘못 기억한 부분';

  @override
  String get readingAnswers => '질문에 대한 글의 답';

  @override
  String get readingCompare => '원문';

  @override
  String get readingDone => '완료';

  @override
  String get readingYourQuestions => '내 질문';

  @override
  String readingDueCaps(int n) {
    return '오늘 복습 ($n)';
  }

  @override
  String readingTextCount(int n) {
    return '$n편';
  }

  @override
  String readingMinutes(int n) {
    return '$n분 읽기';
  }

  @override
  String readingParagraphs(int n) {
    return '$n문단';
  }

  @override
  String readingNextReview(String date) {
    return '$date에 복습';
  }

  @override
  String get recallTitle => '단어 떠올리기';

  @override
  String get recallBody => '베트남어 뜻을 보고 단어를 입력하세요. 카드 넘기기보다 어려워서 더 오래 기억돼요.';

  @override
  String get recallAsk => '어떤 단어의 뜻일까요';

  @override
  String get recallTypeHint => '단어 입력…';

  @override
  String get recallHint => '힌트';

  @override
  String get recallGiveUp => '모르겠어요';

  @override
  String get recallRight => '정답!';

  @override
  String get recallWrong => '정답은';

  @override
  String get recallSpeak => '단어 듣기';

  @override
  String get recallEmpty => '아직 떠올릴 단어가 없어요. 먼저 카드로 몇 단어를 배워 보세요.';

  @override
  String get recallPractice =>
      '오늘 복습할 단어가 없어요. 곧 복습할 단어를 미리 연습하며, 복습 일정은 바뀌지 않아요.';

  @override
  String recallDone(int right, int total) {
    return '$total개 중 $right개 기억';
  }

  @override
  String get practiceListenTag => '듣기';

  @override
  String get practiceListenTitle => '듣기';

  @override
  String get practiceListenBlurb => '팟캐스트, 영상, 그리고 실제 목소리로 한 문장씩 받아쓰기.';

  @override
  String get practiceShadowTag => '발음';

  @override
  String get practiceShadowTitle => '따라 말하기';

  @override
  String get practiceShadowBlurb => '원어민 목소리를 듣고 따라 말하면 단어별 점수와 속도, 지연을 알려 줘요.';

  @override
  String get practiceTalkTag => '말하기';

  @override
  String get practiceTalkTitle => '말하기 연습';

  @override
  String get practiceTalkBlurb =>
      '4-3-2 기법: 한 주제로 4분, 3분, 2분 세 번 말하고 AI 피드백을 받아요.';

  @override
  String get practiceReadTag => '읽기';

  @override
  String get practiceReadTitle => '읽기';

  @override
  String get practiceReadBlurb =>
      'SQ3R로 이야기, 뉴스, TED-Ed 읽기: 읽고, 기억으로 요약하고, 복습해요.';

  @override
  String get practiceCombineTag => '쓰기';

  @override
  String get practiceCombineTitle => '문장 합치기';

  @override
  String get practiceCombineBlurb => '짧은 문장을 더 좋은 한 문장으로 합치면 AI가 확인해 줘요.';

  @override
  String get shadowingIntro => '녹음 강좌를 고르세요. 문장마다 원어민 목소리를 듣고 따라 말해요.';

  @override
  String get scanTranslate => '문장 번역';

  @override
  String get scanTranslateLimit => '오늘 문장 번역 횟수를 모두 썼어요.';

  @override
  String get scanTranslateSignIn => '로그인하면 문장을 번역할 수 있어요.';

  @override
  String get scanTranslateFailed => '이 문장을 번역하지 못했어요. 나중에 다시 시도해 주세요.';
}
