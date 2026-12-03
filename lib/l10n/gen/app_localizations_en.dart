// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appLanguageTitle => 'App language';

  @override
  String get appLanguageSystem => 'Same as device';

  @override
  String get appLanguageHint =>
      'Applies to the app\'s text. Lesson content stays the same.';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get loading => 'Loading...';

  @override
  String get loadFailedTitle => 'Couldn\'t load this';

  @override
  String get loadFailedSubtitle => 'Check your connection and try again.';

  @override
  String get retry => 'Try again';

  @override
  String get emptyTitle => 'Nothing here yet';

  @override
  String get emptySubtitle => 'Try another category or refresh.';

  @override
  String get leave => 'Leave';

  @override
  String get stay => 'Stay';

  @override
  String get close => 'Close';

  @override
  String get back => 'Back';

  @override
  String get exitGame => 'Exit game';

  @override
  String get vietnamFlag => 'Flag of Vietnam';

  @override
  String get greetingNight => 'Good night,';

  @override
  String get greetingMorning => 'Good morning,';

  @override
  String get greetingAfternoon => 'Good afternoon,';

  @override
  String get greetingEvening => 'Good evening,';

  @override
  String get coachTitle => 'HIFIVE WITH YOU';

  @override
  String coachReview(int n, int m) {
    return '$n words are waiting for review. About $m minutes and you\'re done!';
  }

  @override
  String coachReviewEvening(int n, int m) {
    return 'Before the day ends, review the last $n words? Just $m minutes.';
  }

  @override
  String coachNewWords(int n) {
    return 'Shall we learn some new words today? $n are waiting for you.';
  }

  @override
  String get coachListen =>
      'You haven\'t listened today. A short clip keeps your ears sharp!';

  @override
  String get coachJournal =>
      'Write a few lines in today\'s journal, and I\'ll check them for you.';

  @override
  String get coachJournalEvening =>
      'The day is almost over. Tell me about it in a few sentences?';

  @override
  String get coachCheckJournal =>
      'You wrote your journal! Let me check what could be better.';

  @override
  String coachKeepStreak(int n) {
    return 'Your $n-day streak is about to end! A few words keep it alive.';
  }

  @override
  String get coachAllDone =>
      'Amazing! You did your words, listening and journal today.';

  @override
  String get coachRest => 'It\'s late, time to rest. Let\'s carry on tomorrow!';

  @override
  String coachActionReview(int n) {
    return 'Review $n words';
  }

  @override
  String get coachActionLearn => 'Learn new words';

  @override
  String get coachActionListen => 'Listen';

  @override
  String get coachActionJournal => 'Write journal';

  @override
  String get coachActionCheck => 'Check it';

  @override
  String get coachActionStreak => 'Keep my streak';

  @override
  String get coachLater => 'Later';

  @override
  String get coachTaskVocab => 'Words';

  @override
  String get coachTaskListen => 'Listening';

  @override
  String get coachTaskJournal => 'Journal';

  @override
  String get homeModesTitle => 'Study modes';

  @override
  String get homeModesSubtitle =>
      'Listen, speak, read, write and pronounce, with AI feedback.';

  @override
  String get homeSuggestTitle => 'Picked by Hifive';

  @override
  String get homeSuggestSubtitle =>
      'Hand-picked topics to help you learn faster.';

  @override
  String get topicSurprise => 'Surprise me';

  @override
  String get topicTravel => 'Travel';

  @override
  String get topicBusiness => 'Business';

  @override
  String get topicFood => 'Food';

  @override
  String get topicShopping => 'Shopping';

  @override
  String get topicHealth => 'Health';

  @override
  String get topicSocial => 'Social';

  @override
  String get topicLife => 'Daily life';

  @override
  String get topicEntertainment => 'Entertainment';

  @override
  String get home101Body =>
      'Everything you need to know about Hifive and how it helps you learn well.';

  @override
  String get openFlashcards => 'Open flashcards';

  @override
  String get flashPromoTitle => 'VOCABULARY\nFLASHCARDS';

  @override
  String get flashPromoBody =>
      'Save new words, review with\nspaced repetition and track\nyour progress every day.';

  @override
  String get sampleResilientMeaning => 'Tough';

  @override
  String get sampleAcquireMeaning => 'To gain';

  @override
  String get tryNow => 'Try now';

  @override
  String get flowTagline => 'Arrange letters into words';

  @override
  String get modeGrammarBlurb => 'Fix mistakes fast in short sentences.';

  @override
  String get modeWritingBlurb =>
      'Practise translating and\nwriting paragraphs.';

  @override
  String get modeChatBlurb => 'Role-play a wide range\nof situations.';

  @override
  String get explore => 'EXPLORE';

  @override
  String get modeWritingTitle => 'Paragraphs';

  @override
  String get modeGrammarTitle => 'Sentence fixes';

  @override
  String get modeChatTitle => 'Conversation';

  @override
  String get modeWritingCategory => 'WRITING';

  @override
  String get modeGrammarCategory => 'GRAMMAR';

  @override
  String get modeChatCategory => 'SPEAKING';

  @override
  String get modeWritingHeadline => 'Write your';

  @override
  String get modeGrammarHeadline => 'Perfect your';

  @override
  String get modeChatHeadline => 'Practise';

  @override
  String get modeWritingAccent => 'story';

  @override
  String get modeGrammarAccent => 'grammar';

  @override
  String get modeChatAccent => 'conversation';

  @override
  String get modeWritingAction => 'Start';

  @override
  String get modeGrammarAction => 'Quick fix';

  @override
  String get modeChatAction => 'Start chatting';

  @override
  String get menuInsight => 'Insights';

  @override
  String get menuPlus => 'Upgrade to Hifive Plus';

  @override
  String get menuFlashcards => 'Study flashcards';

  @override
  String get menuStreak => 'My streak';

  @override
  String get menuGame => 'Word games';

  @override
  String get streakLabel => 'Streak:';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get menu => 'Menu';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileStudying => 'Studying';

  @override
  String get profileGeneral => 'General';

  @override
  String get profileEdit => 'Edit profile';

  @override
  String get profileLessonSettings => 'Lesson settings';

  @override
  String get profileVoice => 'Voice';

  @override
  String get profileAppearance => 'Appearance';

  @override
  String get profileNotifications => 'Notifications';

  @override
  String get profileSubscription => 'Subscription';

  @override
  String get profileRedeem => 'Redeem a code';

  @override
  String get profileInvite => 'Invite friends';

  @override
  String get profileRate => 'Rate the app';

  @override
  String get profileOther => 'More';

  @override
  String get profileFeedback => 'Send feedback';

  @override
  String get profileTerms => 'Terms of service';

  @override
  String get profilePrivacy => 'Privacy policy';

  @override
  String get notSignedIn => 'You\'re not signed in.';

  @override
  String get signOutTitle => 'Sign out?';

  @override
  String get signOutSynced =>
      'Your progress is saved to your account and will be removed from this device.';

  @override
  String get signOutLocal => 'Your progress stays on this device.';

  @override
  String get signOut => 'Sign out';

  @override
  String get cancel => 'Cancel';

  @override
  String get syncUnfinishedTitle => 'Not fully synced';

  @override
  String get syncUnfinishedBody =>
      'Some changes aren\'t saved to your account yet and will be lost. Sign out anyway?';

  @override
  String get signOutAnyway => 'Sign out anyway';

  @override
  String get cannotOpenHere => 'This device can\'t open that yet.';

  @override
  String get planFree => 'Free';

  @override
  String get trialLine1 => 'Upgrade for higher limits';

  @override
  String get trialLine2 => 'Get new features early';

  @override
  String get trialLine3 => 'Unlock the full power of AI';

  @override
  String get trialTitle => 'Try Hifive Plus';

  @override
  String get upgrade => 'Upgrade';

  @override
  String get footerMotto => 'Learn a little every day';

  @override
  String get footerCredit => 'Developed and designed by Anz in Vietnam';

  @override
  String get redeemOffer => 'Redeem Offer';

  @override
  String get redeemCodeHint => 'Code';

  @override
  String get redeemLocalNote =>
      'This build doesn\'t connect to the App Store or redeem codes.';

  @override
  String get continueAction => 'Continue';

  @override
  String get optionalHint => 'Optional';

  @override
  String get send => 'Send';

  @override
  String get reviewLocalNote =>
      'This build doesn\'t send your review anywhere.';

  @override
  String get writeReview => 'Write a Review';

  @override
  String get appCategoryEducation => 'Education';

  @override
  String get tapToRate => 'Tap to Rate:';

  @override
  String get reviewTitleField => 'Title';

  @override
  String get reviewBodyField => 'Review';

  @override
  String get addNickname => 'Add Nickname';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get displayName => 'Display name';

  @override
  String get emailAddress => 'Email address';

  @override
  String get noEmail => 'This account has no email';

  @override
  String get signedInWith => 'Signed in with';

  @override
  String get notSignedInShort => 'Not signed in';

  @override
  String get connected => 'Connected';

  @override
  String get dangerZone => 'Danger zone';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountBody => 'Permanently delete all your data';

  @override
  String get countryUS => 'United States';

  @override
  String get countryUK => 'United Kingdom';

  @override
  String get countryAU => 'Australia';

  @override
  String get voiceHowTo => 'How to set up voices';

  @override
  String get voiceEngineBody =>
      'Hifive uses Apple\'s neural audio to make listening sound as natural and lively as possible.';

  @override
  String get voiceModels => 'Voice models';

  @override
  String get voiceNormal => 'Normal';

  @override
  String get voiceStep1Title => 'Open Settings';

  @override
  String get voiceStep1Body =>
      'Open the Settings app from your iPhone\'s Home Screen.';

  @override
  String get voiceStep2Title => 'Go to Accessibility';

  @override
  String get voiceStep2Body =>
      'Find and tap Accessibility in the\nlist of settings.';

  @override
  String get voiceStep3Title => 'Open Spoken Content';

  @override
  String get voiceStep3Body => 'Choose Read & Speak, then Voices.';

  @override
  String get voiceStep4Title => 'Download a Premium or Enhanced voice';

  @override
  String get voiceStep4Body =>
      'Choose English, pick a voice (such as Ava or Tom), then download its Premium or Enhanced version.';

  @override
  String get voiceHelpIntro =>
      'For the best listening experience, download Apple\'s high-quality neural voices on your iPhone.';

  @override
  String get appearanceTitle => 'Appearance';

  @override
  String get styleRegular => 'Regular';

  @override
  String get styleMono => 'Mono';

  @override
  String get styleMinimal => 'Minimal';

  @override
  String get styleGlass => 'Glass';

  @override
  String get pushNotifications => 'Push notifications';

  @override
  String get notEnabledInSettings => 'Not turned on in Settings';

  @override
  String get cannotOpenSettings => 'Couldn\'t open Settings.';

  @override
  String get settingsAction => 'Settings';

  @override
  String get smartReminders => 'Smart reminders';

  @override
  String get smartRemindersBody =>
      'hifive works out which words are fading. At your reminder time you hear how many are due and about how long they take; on days with none, hifive suggests a few new words.';

  @override
  String get lessonSettingsTitle => 'Lesson settings';

  @override
  String get inputColor => 'Input colour';

  @override
  String get hintSettings => 'Hints';

  @override
  String get alwaysShowHints => 'Always show hints';

  @override
  String get showHintsWithoutTap => 'Show hint words without\ntapping';

  @override
  String get typeTranslation => 'Type your translation...';

  @override
  String get chooseLevel => 'Choose your level';

  @override
  String get confirm => 'Confirm';

  @override
  String get cefrBody =>
      'The Common European Framework of Reference (CEFR) has 6 levels, from beginner to proficient.';

  @override
  String get levelAiNote =>
      'AI writes lessons for your level, so pick the one that fits best.';

  @override
  String get yourLevel => 'Your level';

  @override
  String get noCourses => 'No courses yet';

  @override
  String get comeBackLater => 'Please check back later.';

  @override
  String get studyLanguage => 'Study language';

  @override
  String get chooseStudyLanguage => 'Choose a language to learn';

  @override
  String get studyLanguageBody =>
      'Hifive supports up to 4 languages and will add more.';

  @override
  String get languagesSection => 'Languages';

  @override
  String get currentLevel => 'CURRENT LEVEL';

  @override
  String get languageSoonTag => 'Coming soon';

  @override
  String get continueWithApple => 'Continue with Apple';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String introPage(int index, int count) {
    return 'Intro $index of $count';
  }

  @override
  String get agreePrefix => 'By continuing, you agree to the ';

  @override
  String get agreeTerms => 'Terms';

  @override
  String get agreeAnd => ' and ';

  @override
  String get agreeSuffix => '.';

  @override
  String get cannotOpenTerms => 'Couldn\'t open the terms of service.';

  @override
  String get loadingYourData => 'Loading your data';

  @override
  String get loadingYourDataDetail =>
      'Bringing your progress from your account to this device.';

  @override
  String get signingIn => 'Signing in';

  @override
  String get authWrongCredentials => 'Wrong email or password.';

  @override
  String get authEmailInUse =>
      'This email already has an account. Please sign in.';

  @override
  String get authWeakPassword => 'Your password needs at least 6 characters.';

  @override
  String get authInvalidEmail => 'That email isn\'t valid.';

  @override
  String get authTooManyRequests => 'Too many tries. Please wait a moment.';

  @override
  String get authNetwork => 'No internet connection. Please try again.';

  @override
  String get authUnavailable => 'This sign-in method isn\'t turned on yet.';

  @override
  String get authUnknown => 'Couldn\'t sign in. Please try again.';

  @override
  String get sceneWritingTitle => 'Write a lot,\nfix every line';

  @override
  String get sceneWritingBody =>
      'Write in the language you\'re learning and get feedback on every sentence.';

  @override
  String get sceneChatTitle => 'Chat without\nfear of mistakes';

  @override
  String get sceneChatBody =>
      'Practise real situations, with gentle notes on your mistakes.';

  @override
  String get sceneWordsTitle => 'Remember new\nwords longer';

  @override
  String get sceneWordsBody =>
      'Your cards remind you to review right before you\'d forget.';

  @override
  String get demoSourceLanguage => 'VIETNAMESE';

  @override
  String get demoSourceSentence => 'Cuối tuần này mình đi biển nhé!';

  @override
  String get demoYouWrote => 'YOU WROTE';

  @override
  String get demoNatural => 'Natural · 96';

  @override
  String get demoPastTense => 'Past tense: go → went';

  @override
  String get demoRememberMeaning => 'to keep in mind';

  @override
  String get rateHard => 'Hard';

  @override
  String get rateOkay => 'Okay';

  @override
  String get rateEasy => 'Easy';

  @override
  String reviewInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Review in $count days',
      one: 'Review in 1 day',
    );
    return '$_temp0';
  }

  @override
  String preparingSavingProfile(String name) {
    return 'Saving $name\'s profile';
  }

  @override
  String preparingChoosingLessons(String level) {
    return 'Choosing $level lessons';
  }

  @override
  String get preparingSorting => 'Arranging them around your goals';

  @override
  String get preparingDetail => 'Just a moment more.';

  @override
  String get finish => 'Finish';

  @override
  String get continueStep => 'Continue';

  @override
  String stepOf(int step, int count) {
    return 'Step $step of $count';
  }

  @override
  String get nameStepTitle => 'Hi there!';

  @override
  String get nameStepAccent => 'What\'s your name?';

  @override
  String get nameStepBody =>
      'Hifive will call you by this name. You can change it in your profile.';

  @override
  String get yourName => 'Your name';

  @override
  String get levelLineA1 => 'You know a few words and greetings.';

  @override
  String get levelLineA2 => 'You can write simple sentences about yourself.';

  @override
  String get levelLineB1 =>
      'You can write short paragraphs on familiar topics.';

  @override
  String get levelLineB2 =>
      'You give your views fairly naturally, with reasons.';

  @override
  String get levelLineC1 => 'You write clearly for study and work.';

  @override
  String get levelLineC2 => 'Close to a native speaker.';

  @override
  String get levelStepTitle => 'What\'s your';

  @override
  String get levelStepAccent => 'current level?';

  @override
  String get levelStepBody =>
      'Lessons start at this level. Not sure? Pick one step lower.';

  @override
  String get goalDaily => 'Everyday talk';

  @override
  String get goalDailyBody => 'Chat day to day';

  @override
  String get goalTravel => 'Travel';

  @override
  String get goalTravelBody => 'Directions, ordering food';

  @override
  String get goalWork => 'Work';

  @override
  String get goalWorkBody => 'Email, meetings, presentations';

  @override
  String get goalExam => 'Exams';

  @override
  String get goalExamBody => 'IELTS, TOEIC, TOEFL';

  @override
  String get goalStudy => 'Study abroad';

  @override
  String get goalStudyBody => 'Lectures, essays';

  @override
  String get goalWriting => 'Write better';

  @override
  String get goalWritingBody => 'Clear sentences, fewer mistakes';

  @override
  String get goalMedia => 'Films and music';

  @override
  String get goalMediaBody => 'Understand without subtitles';

  @override
  String get goalFamily => 'With family';

  @override
  String get goalFamilyBody => 'Learn with your kids and family';

  @override
  String get goalStepTitle => 'Why are you';

  @override
  String get goalStepAccent => 'learning?';

  @override
  String goalPickUpTo(int max) {
    return 'Pick up to $max goals.';
  }

  @override
  String goalPicked(int count, int max) {
    return '$count of $max goals picked.';
  }

  @override
  String get welcomeStepTitle => 'Welcome';

  @override
  String get welcomeStepAccent => 'to Hifive';

  @override
  String get welcomeStepBody =>
      'Learn a language by writing, speaking and reviewing words every day. Every review and every focus session grows your garden.';

  @override
  String get practiceWriting => 'Write paragraphs';

  @override
  String get practiceWritingBody =>
      'Translate and rewrite each sentence on topics you like.';

  @override
  String get practiceGrammar => 'Fix sentences';

  @override
  String get practiceGrammarBody =>
      'Short sentences, quick fixes, and why they were wrong.';

  @override
  String get practiceChat => 'Conversation';

  @override
  String get practiceChatBody => 'Role-play real situations.';

  @override
  String get practiceCards => 'Word cards';

  @override
  String get practiceCardsBody =>
      'Save new words and review right before you\'d forget.';

  @override
  String get practiceGarden => 'Garden and focus';

  @override
  String get practiceGardenBody => 'Review words and focus to grow trees.';

  @override
  String get gardenStepTitle => 'Review a little each day,';

  @override
  String get gardenStepAccent => 'and your garden grows';

  @override
  String get gardenStepBody =>
      'Every new or due word you review is a drop of water, up to 5 a day. Water on 3 different days and a tree grows in your garden.';

  @override
  String get gardenDemoCaps => 'STUDY TREE GROWING';

  @override
  String gardenDemoSpecies(String species) {
    return '$species · Change';
  }

  @override
  String gardenDemoDay(int n) {
    return 'Day $n';
  }

  @override
  String get gardenDemoNextDay => '5 drops today · on to the next day';

  @override
  String gardenDemoPlanted(String species) {
    return 'A $species tree now grows in your garden';
  }

  @override
  String get gardenDemoCollection =>
      '30 kinds of trees from Vietnam and around the world, unlocked as you keep studying.';

  @override
  String get focusStepTitle => 'Put your phone down,';

  @override
  String get focusStepAccent => 'and a tree grows';

  @override
  String get focusStepBody =>
      'Set a timer to study, write or work. The tree grows while you focus, and withers if you leave Hifive for more than 30 seconds.';

  @override
  String get focusDemoTry => 'Try it';

  @override
  String get focusDemoLeave => 'Try leaving the app';

  @override
  String get focusDemoReturn => 'Back to Hifive';

  @override
  String focusDemoWarnBody(int seconds) {
    return 'Come back to Hifive within $seconds seconds to keep your tree.';
  }

  @override
  String get focusDemoAgain => 'Try again';

  @override
  String get focusFactShieldTitle => 'Other apps are blocked';

  @override
  String get focusFactShieldBody =>
      'Press Start and distracting apps stay blocked until the session ends.';

  @override
  String get focusFactLockTitle => 'Locking the screen is fine';

  @override
  String get focusFactLockBody => 'Only opening another app withers the tree.';

  @override
  String get preparingSeeding => 'Planting the seed of your first tree';

  @override
  String get tapForNextWay => 'Tap to see the next way to learn';

  @override
  String get cardsStepTitle => 'Save new words anytime,';

  @override
  String get cardsStepAccent => 'review right before you forget';

  @override
  String get cardsStepBody =>
      'Save words as you learn and review them with cards. Tap a card to flip it, then tell Hifive whether you remembered.';

  @override
  String get posAdjective => 'ADJECTIVE';

  @override
  String get posNoun => 'NOUN';

  @override
  String get posVerb => 'VERB';

  @override
  String get meaningCurious => 'eager to know';

  @override
  String get meaningJourney => 'a trip';

  @override
  String get meaningImprove => 'to get better';

  @override
  String get meaningBrave => 'showing courage';

  @override
  String get reviewTomorrow => 'Review tomorrow';

  @override
  String get tapToFlip => 'Tap to flip';

  @override
  String get tapToFlipCaps => 'TAP TO FLIP';

  @override
  String listenTo(String word) {
    return 'Listen to \"$word\"';
  }

  @override
  String get notRemembered => 'Not yet';

  @override
  String get remembered => 'Got it';

  @override
  String get demoWriteTitle => 'Write a sentence,';

  @override
  String get demoWriteAccent => 'get feedback at once';

  @override
  String get demoWriteBody =>
      'Hifive scores every sentence you write and shows a more natural way to say it. Try scoring the sentence below.';

  @override
  String get demoTranslateToEnglish => 'TRANSLATE INTO ENGLISH';

  @override
  String get demoWriteSource => 'Tôi đã sống ở Đà Nẵng ba năm.';

  @override
  String get scoreIt => 'Check';

  @override
  String get scored => 'Checked';

  @override
  String get scoring => 'Checking';

  @override
  String get scoringEllipsis => 'Checking...';

  @override
  String get almostRight => 'Almost right';

  @override
  String get correctSentenceCaps => 'CORRECT SENTENCE';

  @override
  String get explanationCaps => 'EXPLANATION';

  @override
  String get demoWriteExplanation =>
      'It started in the past and is still going on, so use the present perfect.';

  @override
  String get demoGrammarTitle => 'Fix grammar';

  @override
  String get demoGrammarAccent => 'sentence by sentence';

  @override
  String get demoGrammarBody =>
      'Short sentences with clear explanations, so old mistakes don\'t come back. Pick the right word for the blank.';

  @override
  String get fillTheBlankCaps => 'FILL IN THE BLANK';

  @override
  String get correctExclaim => 'Correct!';

  @override
  String get notQuiteTryAgain => 'Not quite, try again';

  @override
  String get demoGrammarRule =>
      'With a singular subject (she) in the present simple, the verb takes -s or -es.';

  @override
  String get demoGrammarHint =>
      'Hint: \"every day\" is a habit, and the subject is \"she\".';

  @override
  String get demoChatPolite =>
      'More polite: \"Could I have a coffee, please?\"';

  @override
  String get demoChatTitle => 'Practise speaking';

  @override
  String get demoChatAccent => 'like real life';

  @override
  String get demoChatBody =>
      'Practise with real situations. Pick a sentence to reply.';

  @override
  String get hint => 'Hint';

  @override
  String get noDecks => 'No decks yet';

  @override
  String get noDecksBody => 'Add your first vocabulary deck.';

  @override
  String get addDeck => 'Add deck';

  @override
  String get newDeck => 'New Deck';

  @override
  String get topicNameCaps => 'TOPIC NAME';

  @override
  String get topicNameHint => 'Space, Cooking, Travel...';

  @override
  String get wordsUnit => 'words';

  @override
  String get wordsToGenerateCaps => 'WORDS TO GENERATE';

  @override
  String get topicSuggestCaps => 'READY-MADE TOPICS';

  @override
  String get deckFromTopic => 'From the dictionary, by topic';

  @override
  String get topicPeople => 'People';

  @override
  String get topicFeelings => 'Feelings';

  @override
  String get topicWork => 'Work';

  @override
  String get topicEducation => 'Education';

  @override
  String get topicPlaces => 'Places';

  @override
  String get topicHome => 'Home';

  @override
  String get topicClothes => 'Clothes';

  @override
  String get topicBody => 'Body';

  @override
  String get topicSports => 'Sports';

  @override
  String get topicArts => 'Arts';

  @override
  String get topicAnimals => 'Animals';

  @override
  String get topicNature => 'Nature';

  @override
  String get topicScience => 'Science';

  @override
  String get topicTechnology => 'Technology';

  @override
  String get topicMoney => 'Money';

  @override
  String get topicPolitics => 'Politics';

  @override
  String get topicLaw => 'Law';

  @override
  String get topicMilitary => 'Military';

  @override
  String get topicReligion => 'Religion';

  @override
  String get topicLanguage => 'Language';

  @override
  String get topicTime => 'Time';

  @override
  String get topicNumbers => 'Numbers';

  @override
  String get generateDeck => 'Generate Deck';

  @override
  String get sortNewest => 'Newest';

  @override
  String get sortOldest => 'Oldest';

  @override
  String get sortAZ => 'A-Z';

  @override
  String get filterAll => 'All';

  @override
  String get filters => 'Filters';

  @override
  String get filterNotStudied => 'Not studied';

  @override
  String get filterLearning => 'Learning';

  @override
  String get filterMastered => 'Mastered';

  @override
  String get restartDeck => 'Start over';

  @override
  String get restartDeckTitle => 'Start over?';

  @override
  String get restartDeckBody => 'Reset the review schedule of this deck?';

  @override
  String get resetAction => 'Reset';

  @override
  String get deckOptions => 'Deck options';

  @override
  String get reviewAll => 'Review all';

  @override
  String reviewDue(int count) {
    return 'Review ($count)';
  }

  @override
  String get searchCards => 'Search cards';

  @override
  String get searchWordsHint => 'Search words...';

  @override
  String get cancelEn => 'Cancel';

  @override
  String get statNew => 'New';

  @override
  String get statLearning => 'Learning';

  @override
  String get statReview => 'Review';

  @override
  String get deckProgress => 'Deck progress';

  @override
  String cardsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards',
      one: '1 card',
    );
    return '$_temp0';
  }

  @override
  String get pillNew => 'NEW';

  @override
  String get pillLearning => 'LEARNING';

  @override
  String get pillReview => 'REVIEW';

  @override
  String pronounceWord(String word) {
    return 'Pronounce $word';
  }

  @override
  String get pronounce => 'Pronounce';

  @override
  String get example => 'Example';

  @override
  String get excellent => 'Excellent!';

  @override
  String get masteredMost => 'You\'ve mastered most of the cards!';

  @override
  String get seen => 'Seen';

  @override
  String get known => 'Known';

  @override
  String get relearn => 'Relearn';

  @override
  String get rateAgain => 'Again';

  @override
  String get rateHardCard => 'Hard';

  @override
  String get rateGood => 'Good';

  @override
  String get rateEasyCard => 'Easy';

  @override
  String get closeReview => 'Close review';

  @override
  String get reviewOptions => 'Review options';

  @override
  String get smartLearning => 'How smart review works';

  @override
  String get swipeToRate => 'Swipe a card to say how well you remember it';

  @override
  String get gotItStart => 'Got it, let\'s start';

  @override
  String get autoPlay => 'Autoplay';

  @override
  String get cardColor => 'Card colour';

  @override
  String get guide => 'Guide';

  @override
  String get colorful => 'Colourful';

  @override
  String get monochrome => 'Monochrome';

  @override
  String get gameHowToTitle => 'How to play Flow Letter';

  @override
  String get gameGoal => 'Goal';

  @override
  String get gameGoalBody => 'Arrange the letters into the right word.';

  @override
  String get gameMove => 'How to move';

  @override
  String get gameMoveBody => 'Touch a letter, drag it to its place and let go.';

  @override
  String get gameDone => 'Finish';

  @override
  String get gameDoneBody =>
      'A correct word moves on to the next one by itself.';

  @override
  String get tapToSee => 'Tap to see';

  @override
  String get chooseDeck => 'Choose a deck';

  @override
  String wordsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count words',
      one: '1 word',
    );
    return '$_temp0';
  }

  @override
  String get flowGuideLabel => 'Flow Letter guide';

  @override
  String get rotateForBetter => 'Better with your phone turned sideways';

  @override
  String get levelOne => 'Level 1';

  @override
  String bestScore(int score) {
    return 'Best $score';
  }

  @override
  String totalXp(int xp) {
    return 'Total XP: $xp';
  }

  @override
  String get comboZero => 'Combo x0';

  @override
  String gamesPlayed(int count) {
    return 'Games played: $count';
  }

  @override
  String get startFirstSession => 'Start your first session';

  @override
  String continueTitle(String title) {
    return 'Continue $title';
  }

  @override
  String get play => 'Play';

  @override
  String get difficulty => 'Difficulty';

  @override
  String get rotate => 'Rotate';

  @override
  String get difficultyEasy => 'Easy';

  @override
  String get difficultyMedium => 'Medium';

  @override
  String get difficultyHard => 'Hard';

  @override
  String get sound => 'Sound';

  @override
  String get hapticFeedback => 'Haptic feedback';

  @override
  String get resumeLater => 'You can pick up again from the Flow Letter page.';

  @override
  String get progressLost => 'Your current progress will be lost.';

  @override
  String get exitGameTitle => 'Exit the game?';

  @override
  String levelCaps(int level) {
    return 'LEVEL $level';
  }

  @override
  String get swipeToSeeLetters => '← Swipe sideways to see the letters →';

  @override
  String get arrangeLetters => 'Arrange the letters';

  @override
  String firstLetter(String letter) {
    return 'First letter: $letter';
  }

  @override
  String get skip => 'Skip';

  @override
  String get completed => 'Complete!';

  @override
  String get points => 'Points';

  @override
  String get accuracy => 'Accuracy';

  @override
  String get combo => 'Combo';

  @override
  String get hintStat => 'Hints';

  @override
  String levelNumber(int level) {
    return 'Level $level';
  }

  @override
  String get backHome => 'Back to Home';

  @override
  String get daysCaps => 'DAYS';

  @override
  String monthSummary(int count, String month, int yearCount) {
    return 'You finished $count sessions in $month, and $yearCount this year.';
  }

  @override
  String get mistakesPrefix => 'You made';

  @override
  String mistakesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grammar mistakes',
      one: '1 grammar mistake',
    );
    return '$_temp0';
  }

  @override
  String get mistakesMiddle => 'this month, mostly about';

  @override
  String get mistakesTopic => 'vocabulary';

  @override
  String get seeSuggestions => 'See tips to improve';

  @override
  String get suggestionsTitle => 'Tips to improve';

  @override
  String get madeByAi => 'Made by AI';

  @override
  String get madeByAiBody =>
      'These stats and tips are put together by AI from your sessions this month. They may not be fully accurate, so treat them as advice.';

  @override
  String get weekdaysMonFirst => 'Mon,Tue,Wed,Thu,Fri,Sat,Sun';

  @override
  String get weekdaysSunFirst => 'S,M,T,W,T,F,S';

  @override
  String get thisWeekActivity => 'This week\'s activity';

  @override
  String get withHifive => 'With Hifive';

  @override
  String get withPrefix => 'You\'ve been with';

  @override
  String get withMiddle => 'for';

  @override
  String withDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days. ',
      one: '1 day. ',
    );
    return '$_temp0';
  }

  @override
  String get thanksForJourney => 'Thanks for coming along!';

  @override
  String monthYearShort(int month, int year) {
    return '$month/$year';
  }

  @override
  String get currentStreak => 'Current streak';

  @override
  String updatedToday(String time) {
    return 'Updated at $time today';
  }

  @override
  String get unitWords => 'WORDS';

  @override
  String get vocabularyLearned => 'Words learned';

  @override
  String get unitHours => 'HRS';

  @override
  String get studyTime => 'Study time';

  @override
  String get unitSessions => 'SESSIONS';

  @override
  String get sessionsDone => 'Sessions done';

  @override
  String get noMistakesMonth => 'No grammar mistakes this month. Great work!';

  @override
  String get makingSuggestions => 'Making tips...';

  @override
  String get suggestionsFailed => 'Couldn\'t make tips';

  @override
  String get aiServiceDown =>
      'The AI service is having trouble. Please try again.';

  @override
  String get streakTitle => 'Streak';

  @override
  String get onFire => 'ON FIRE';

  @override
  String get daysInARow => 'days in a row';

  @override
  String get startStreakToday => 'Start your streak today!';

  @override
  String get keepHabit => 'Keep up this great habit!';

  @override
  String get previousMonth => 'Previous month';

  @override
  String get nextMonth => 'Next month';

  @override
  String studiedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Studied $count days',
      one: 'Studied 1 day',
    );
    return '$_temp0';
  }

  @override
  String get currentCaps => 'CURRENT';

  @override
  String get longestCaps => 'LONGEST';

  @override
  String get sectionParagraph => 'Paragraphs';

  @override
  String get sectionSentence => 'Sentences';

  @override
  String get sectionChat => 'Conversations';

  @override
  String get clearAll => 'Clear all';

  @override
  String get clearHistoryTitle => 'Clear history?';

  @override
  String get clearHistoryBody =>
      'This only clears results in this app and can\'t be undone.';

  @override
  String get noReviewsYet => 'No results yet';

  @override
  String get noResultsFound => 'No results found';

  @override
  String get finishLessonToSave => 'Finish a lesson to save your progress.';

  @override
  String get tryAnotherKeyword => 'Try another keyword.';

  @override
  String get reviewSection => 'Review';

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions',
      one: '1 session',
    );
    return '$_temp0';
  }

  @override
  String get historyOptions => 'History options';

  @override
  String get searchHistoryHint => 'Search titles and descriptions...';

  @override
  String get closeSearch => 'Close search';

  @override
  String get seeMore => 'See more';

  @override
  String get helpTitle1 => 'Study modes';

  @override
  String get helpTitle2 => 'AI in hifive';

  @override
  String get helpTitle3 => 'Decks & dictionary';

  @override
  String get helpTitle4 => 'Flip cards & spaced repetition';

  @override
  String get helpTitle5 => 'Tracking progress';

  @override
  String get helpTitle6 => 'Journal & Sentence combining';

  @override
  String get helpTitle7 => 'Word games';

  @override
  String get helpBody1 =>
      'Each card under Study modes on Home is a proven learning method, aimed at something learners often find hard.\n\nThe five cards\n\n• Listening: podcasts and videos to understand, and Listen & Type sentence by sentence, so your ear gets used to the language.\n• Shadowing: hear a native voice, then speak along to fix pronunciation and intonation.\n• Speaking: the 4-3-2 technique, talking about one topic three times in 4, 3, then 2 minutes to speak more fluently.\n• Reading: the SQ3R method, reading with a purpose and then summarising from memory so it stays.\n• Combining: join short sentences into one better sentence to write richer sentences.\n\nVocabulary\n\n• Words are reviewed with spaced repetition, through flip cards and Recall the word. See Flip cards & spaced repetition.\n\nComing soon\n\n• Paragraph writing, Grammar and Conversation will come back here once their content is real.';

  @override
  String get helpBody2 =>
      'AI helps you know what to study next and how you are improving. AI features need you signed in, online, and have a number of uses a day.\n\nA suggestion every day\n\n• Tap Let AI suggest for you on Home: hifive looks at your day, suggests what to do next and ticks off the day\'s three tasks: words, listening and journal.\n\nAI feedback\n\n• Journal: a score, the mistakes with how to fix them, and a more natural rewrite, 3 times a day.\n• Speaking: fluency, vocabulary and grammar across the three rounds, with tips to say it better, 3 times a day.\n• Sentence combining: your sentence checked with other ways to write it, 30 times a day. A sentence matching the model answer is checked right on the phone.\n• Reading: your summary compared with the text, showing the ideas missed and what you remembered wrong, 10 times a day.\n\nMaking decks\n\n• Generate Deck: type a topic, AI picks the words, and their meanings come from hifive\'s dictionary. See Decks & dictionary.\n\nOut of uses or offline\n\n• You can keep studying: Sentence combining shows the model answers, and Reading shows the text for you to compare yourself.';

  @override
  String get helpBody3 =>
      'Words to learn come from many places, and each word has one memory however many decks it is in.\n\nLooking up\n\n• Type in the search bar on Home to look up hifive\'s English – Vietnamese dictionary. The dictionary is on your phone, so it works offline too.\n• Open a word to see its meanings, explanations, examples and synonyms (when signed in), then save it to Saved words.\n• Scan text: take or pick a photo with text, and tap a word to look it up and save it, or tap Translate sentence to read the whole sentence in Vietnamese.\n\nMaking decks\n\n• Pick a suggested topic such as Food or Travel: the deck is made straight from the dictionary on your phone, at your level.\n• Generate Deck: type any topic, AI picks fitting words, and their meanings come from the dictionary.\n• Add words by hand, edit, delete or share decks with friends.';

  @override
  String get helpBody4 =>
      'hifive uses spaced repetition (the FSRS algorithm): each word comes back just as you are about to forget it.\n\nToday\'s review\n\n• The word review card on Home gathers the day\'s due and new words. The number of new words a day can be changed in Profile.\n• Tap to flip a card and see its meaning; tap the speaker to hear it.\n• Rate how well you remembered with the buttons or a swipe: left is Again, down is Hard, up is Good, right is Easy. Under each button is when the word comes back.\n• A word put away for a day or more comes due at 4 a.m. on its day.\n\nRecall\n\n• In Word memory, Recall the word shows you the meaning and you type the word. It is harder than flipping, so it sticks deeper; tap Hint to show it letter by letter if needed.\n\nReminders\n\n• Turn on Daily review reminder to get a notification at the time you choose.\n• Words on the lock screen: ten words a day show on your lock screen; tap one to open it.';

  @override
  String get helpBody5 =>
      'Looking back at how far you have come helps you keep going.\n\n• My streak: how many days in a row you have studied, and a calendar of the days you studied. Reviewing words, a minute of listening, reading aloud, shadowing, speaking, sentence combining or reading all count.\n• Insights: words learned, time studied, minutes listened, games played and minutes of focus.\n• Word memory: how many words are at each memory level, the next seven days of reviews and your hard words.\n• Leaderboards: time studied and minutes of focus this week or month, across the app or in your group or class.';

  @override
  String get helpBody6 =>
      'Writing a little every day is the quickest way to use the words you have learned.\n\nJournal\n\n• Menu → Journal: one page a day, with an idea of what to write. Your entry is saved as you type, even offline.\n• Tap Check my writing to have AI score it, point out mistakes with how to fix them and rewrite it more naturally.\n• Turn on an evening writing reminder if you like.\n\nSentence combining\n\n• Study modes → Combining: join two or three short sentences into one with linking words, relative clauses or participle phrases.\n• Each set keeps your best score; redo it as often as you like.';

  @override
  String get helpBody7 =>
      'Review words the light way, and it still counts towards your memory.\n\n• Flow Letter: arrange jumbled letters into the right word, from its meaning.\n• Pick the word: see a Vietnamese meaning and pick the right word of four.\n• For a word that is due, your answer counts as its review. A word not yet due is extra practice, and its schedule doesn\'t change.\n• Tap Hint if you need it: Flow Letter shows the first letter, and Pick the word shows an example sentence with a gap.';

  @override
  String get privacyAiCoach => 'AI Coach';

  @override
  String get privacyAiCoachBody =>
      'Hifive syncs your learning data to a private database so you can reach it from anywhere. When you use the AI Coach, requests are handled securely to give suggestions, and this data is never shared or kept for any other purpose.';

  @override
  String get privacyCollectTitle => '1. Information we collect';

  @override
  String get privacyCollectBody =>
      'We collect information to provide a better service to everyone. This includes:\n• Personal data: When you sign up, we may collect your name, email address and profile photo.\n• Usage data: We collect how the Service is accessed and used, such as your device type, operating system version and time spent on pages.';

  @override
  String get privacyUseTitle => '2. How we use your information';

  @override
  String get privacyUseBody =>
      'We use the data we collect for several purposes:\n• To provide and maintain our Service\n• To tell you about changes to our Service\n• To let you take part in interactive features when you choose to\n• To provide customer support\n• To gather analysis or useful information so we can improve our Service';

  @override
  String get privacyKeepTitle => '3. Keeping data';

  @override
  String get privacyKeepBody =>
      'Hifive keeps your Personal Data only as long as needed for the purposes in this Privacy Policy. We keep and use your Personal Data as far as needed to meet our legal obligations, resolve disputes and enforce our legal agreements and policies.';

  @override
  String get privacySecurityTitle => '4. Keeping your data safe';

  @override
  String get privacySecurityBody =>
      'Keeping your data safe matters to us, but no method of sending data over the Internet or storing it electronically is 100% secure. While we use commercially acceptable means to protect your Personal Data, we can\'t guarantee its absolute security.';

  @override
  String get privacyChildrenTitle => '5. Children\'s privacy';

  @override
  String get privacyChildrenBody =>
      'Our Service is not meant for anyone under 13. We don\'t knowingly collect personally identifiable information from anyone under 13. If you are a parent or guardian and know that your child has given us Personal Data, please contact us.';

  @override
  String get privacyHeadline1 => 'We understand what you need,';

  @override
  String get privacyHeadline2 => 'not who you are';

  @override
  String get privacyUpdated => 'Last updated: 7 January 2026';

  @override
  String get privacyIntro =>
      'Your privacy comes first. Our business runs on your support (subscriptions), not your data. Your information is stored safely in our encrypted database. We never share your personal data or what you use with AI with any third party, and we don\'t use it to train public AI models.';

  @override
  String get done => 'Done';

  @override
  String get plusNoTransaction =>
      'This build has no purchases or subscriptions.';

  @override
  String get plusYearlyNote =>
      'Free for 7 days, then renews automatically at 349,000₫ a year. Cancel anytime.';

  @override
  String get plusMonthlyNote =>
      'Free for 3 days, then renews automatically at 49,000₫ a month. Cancel anytime.';

  @override
  String get plusTitle => 'Upgrade to Hifive+';

  @override
  String get plusYearlyCta => 'Try 7 days • then 349,000₫/year';

  @override
  String get plusMonthlyCta => 'Try 3 days • then 49,000₫/month';

  @override
  String get planYearly => 'Yearly';

  @override
  String get planYearlyPerMonth => '₫29,083 / month';

  @override
  String get perYear => ' / year';

  @override
  String get planYearlyTrial => '7 days free, then\n349,000₫';

  @override
  String get save40 => 'Save 40%';

  @override
  String get planMonthly => 'Monthly';

  @override
  String get planMonthlyPerMonth => '₫49,000 / month';

  @override
  String get perMonth => ' / month';

  @override
  String get planMonthlyTrial => '3 days free, then 49,000₫';

  @override
  String get priceYearly => '349,000₫';

  @override
  String get priceMonthly => '49,000₫';

  @override
  String get plusPerksTitle => 'Hifive Plus perks';

  @override
  String get plusPerksBody =>
      'Unlock every premium feature to learn languages better, faster and with more fun.';

  @override
  String get plusRenewalNote =>
      'After buying, you can manage and turn off auto-renewal in your iTunes & App Store account settings.';

  @override
  String get cannotOpenTermsPage => 'Couldn\'t open the terms page.';

  @override
  String get privacyShort => 'Privacy';

  @override
  String get restore => 'Restore';

  @override
  String get perkLimitsTitle => 'Higher limits';

  @override
  String get perkLimitsBody =>
      'More AI use every day than the Free plan. Learn words, grammar and conversation your own way.';

  @override
  String get perkDecksTitle => 'Bigger flashcard library';

  @override
  String get perkDecksBody =>
      'Create and manage huge word decks. Study smart with flashcards tailored to your progress.';

  @override
  String get perkChatTitle => 'More AI chat';

  @override
  String get perkChatBody =>
      'Practise real conversations with higher limits, and get detailed feedback to improve quickly.';

  @override
  String get perkInfiniteTitle => 'Infinite mode';

  @override
  String get perkInfiniteBody =>
      'Get the advanced sentence mode with rising difficulty. Challenge yourself and chase the top score.';

  @override
  String get perkEarlyTitle => 'Early access to features';

  @override
  String get perkEarlyBody =>
      'Try the newest features first, plus exclusive content.';

  @override
  String get perkLanguagesTitle => 'Every language';

  @override
  String get perkLanguagesBody =>
      'Unlock every supported language. Learn any language you like with one account.';

  @override
  String get comingSoonLower => 'coming soon';

  @override
  String get heroSlide1Top => 'hifive';

  @override
  String get heroSlide1Bottom => 'plus';

  @override
  String get heroSlide1Body =>
      'Unlock every premium AI feature with higher limits.';

  @override
  String get heroSlide2Top => 'higher';

  @override
  String get heroSlide2Bottom => 'limits';

  @override
  String get heroSlide2Body =>
      'More AI use than the Free plan. Make flashcards and learn any topic.';

  @override
  String get heroSlide3Top => 'master';

  @override
  String get heroSlide3Bottom => 'a language';

  @override
  String get heroSlide3Body =>
      'Fix grammar and translate instantly with AI, so you can speak with confidence anytime.';

  @override
  String get more => 'More';

  @override
  String get accuracyLabel => 'Accuracy';

  @override
  String get timeLabel => 'Time';

  @override
  String get correctAnswers => 'Correct';

  @override
  String get originalTextCaps => 'ORIGINAL TEXT';

  @override
  String get yourAnswerCaps => 'YOUR ANSWER';

  @override
  String get redoExercise => 'Redo exercise';

  @override
  String get excellentEn => 'Excellent!';

  @override
  String get keepGoing => 'Keep going!';

  @override
  String get masteredLesson => 'You\'ve mastered this lesson';

  @override
  String get everySessionStep => 'Every session is a step forward.';

  @override
  String get timeEn => 'Time';

  @override
  String get correctEn => 'Correct';

  @override
  String get newStreakStarted => 'New streak started!';

  @override
  String get greatStart => 'A great start. Keep up the daily habit!';

  @override
  String get levelA1Title => 'A1 - Beginner';

  @override
  String get levelA2Title => 'A2 - Elementary';

  @override
  String get levelB1Title => 'B1 - Intermediate';

  @override
  String get levelB2Title => 'B2 - Upper Intermediate';

  @override
  String get levelC1Title => 'C1 - Advanced';

  @override
  String get levelC2Title => 'C2 - Proficient';

  @override
  String get levelA1Body =>
      'Can rewrite and complete very short sentences with familiar words. Good for practising basic patterns and simple ideas.';

  @override
  String get levelA2Body =>
      'Can write and fix simple sentences on familiar topics. Starting to join short ideas into paragraphs with fewer basic grammar mistakes.';

  @override
  String get levelB1Body =>
      'Can write clear paragraphs on familiar topics about experiences, plans and short opinions. Good for practising longer sentences and linking ideas.';

  @override
  String get levelB2Body =>
      'Can write fairly natural, well-structured sentences and paragraphs with more detailed views and arguments. Good for practising paraphrasing and better grammar control.';

  @override
  String get levelC1Body =>
      'Can write clearly and flexibly for study, work and personal purposes, choosing words and structures that fit the context.';

  @override
  String get levelC2Body =>
      'Can write accurately, subtly and naturally, close to a proficient speaker, expressing complex ideas clearly with fine control of nuance.';

  @override
  String get levelInfoTitle => 'About levels';

  @override
  String get changeLevelInSettings => 'You can change your level in Settings';

  @override
  String get currentLabel => 'Current';

  @override
  String get noCategories => 'No categories yet';

  @override
  String get createModeCaps => 'CREATE MODE';

  @override
  String get categoriesCaps => 'CATEGORIES';

  @override
  String get yourTopicsCaps => 'YOUR TOPICS';

  @override
  String get relatedTopicsCaps => 'RELATED TOPICS';

  @override
  String topicsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count topics',
      one: '1 topic',
    );
    return '$_temp0';
  }

  @override
  String get noTopics => 'No topics yet';

  @override
  String get noTopicsBody => 'Try another category or create a topic with AI.';

  @override
  String get questionsShort => 'Qs';

  @override
  String get setsShort => 'Sets';

  @override
  String get lessonsTitle => 'Lessons';

  @override
  String get collectionCaps => 'COLLECTION';

  @override
  String get noLessons => 'No lessons yet';

  @override
  String get noLessonsBody => 'This topic has no sets yet.';

  @override
  String get levelCapsLabel => 'LEVEL';

  @override
  String get createScenarioQ => 'Create a situation?';

  @override
  String get topicNotListed => 'Topic not on the list?';

  @override
  String get roleplayAnything => 'Role-play any situation with AI';

  @override
  String get customGrammar => 'Create custom grammar practice';

  @override
  String get createCustom => 'Create custom';

  @override
  String get pronounceTooltip => 'Pronounce';

  @override
  String get saveWord => 'Save word';

  @override
  String savedWord(String word) {
    return 'Saved $word';
  }

  @override
  String get refresh => 'Refresh';

  @override
  String get endlessMode => 'Endless mode';

  @override
  String get endlessBody => 'Keep learning without end';

  @override
  String get leaveExerciseTitle => 'Leave the exercise?';

  @override
  String get leaveExerciseBody =>
      'You haven\'t finished. Your progress won\'t be saved if you leave now.';

  @override
  String get aiHint => 'AI hint';

  @override
  String get analysingDraft => 'Looking at your draft...';

  @override
  String get backgroundColor => 'Background';

  @override
  String get lessonDictionary => 'Lesson dictionary';

  @override
  String get doneVi => 'Done';

  @override
  String get hideHints => 'Hide hints';

  @override
  String get showHints => 'Show hints';

  @override
  String get feedbackNoted => 'Thanks, noted for this session';

  @override
  String get leaveExercise => 'Leave exercise';

  @override
  String get lessonOptions => 'Lesson options';

  @override
  String get typeAnswer => 'Type your answer...';

  @override
  String get previousSentence => 'Previous sentence';

  @override
  String get hiddenHint => 'Hidden hint';

  @override
  String get like => 'Like';

  @override
  String get dislike => 'Dislike';

  @override
  String get next => 'Next';

  @override
  String sentencesList(String list) {
    return 'Sentence $list';
  }

  @override
  String saveItem(String word) {
    return 'Save $word';
  }

  @override
  String get excellentShort => 'Excellent';

  @override
  String get fixCaps => 'CORRECTIONS';

  @override
  String get tapWordToLookUp => 'Tap a word to look it up';

  @override
  String get keyImprovementsCaps => 'KEY IMPROVEMENTS';

  @override
  String get tipsCaps => 'TIPS';

  @override
  String get tipKeepMeaning => 'Keep the original meaning and tense.';

  @override
  String get tipSubjectVerb => 'Check the subject and the verb.';

  @override
  String get tipTapReference =>
      'Tap words in the reference sentence to see their meaning.';

  @override
  String get seeAiAnalysisBody => 'See AI\'s detailed analysis of your answer.';

  @override
  String get seeAiAnalysis => 'See AI analysis';

  @override
  String get editEn => 'Edit';

  @override
  String get editVi => 'Edit';

  @override
  String get nextSentence => 'Next sentence';

  @override
  String get nextEn => 'Next';

  @override
  String get nextVi => 'Next';

  @override
  String get helpful => 'Helpful';

  @override
  String get notHelpful => 'Not helpful';

  @override
  String get gradingFailed => 'Couldn\'t check your answer';

  @override
  String get gradingFailedBody =>
      'The connection or the AI service is having trouble.';

  @override
  String get grading => 'Checking...';

  @override
  String get fixCapsStar => '✦  CORRECTIONS';

  @override
  String get gradeCorrect => 'Correct';

  @override
  String get gradeNear => 'Almost';

  @override
  String get gradeIncorrect => 'Not quite';

  @override
  String get leaveChatTitle => 'Leave the conversation?';

  @override
  String get leaveChatBody =>
      'You haven\'t finished the conversation. This session won\'t be saved if you leave now.';

  @override
  String get leaveChat => 'Leave conversation';

  @override
  String get freeChat => 'Free chat';

  @override
  String get scriptMode => 'Scripted mode';

  @override
  String toneLabel(String tone) {
    return 'Tone: $tone';
  }

  @override
  String sayThis(String prompt) {
    return 'Say: $prompt';
  }

  @override
  String get answerFreelyEnglish => 'Answer freely in English';

  @override
  String get sendAction => 'Send';

  @override
  String get listenToLine => 'Listen to this line';

  @override
  String get hideTranslation => 'Hide translation';

  @override
  String get showTranslation => 'Show translation';

  @override
  String hintWith(String answer) {
    return 'Hint: $answer';
  }

  @override
  String get sendFailed => 'Couldn\'t send your reply.';

  @override
  String get customCaps => 'CUSTOM';

  @override
  String get practiceFailed =>
      'Couldn\'t create the practice. Please try again.';

  @override
  String get noSuggestions => 'No suggestions yet';

  @override
  String get describeOwnTopic => 'Describe the topic you\'d like to practise.';

  @override
  String get createOwnTopic => 'Create a topic all your own.';

  @override
  String get createWithAiCaps => 'CREATE WITH AI';

  @override
  String get chooseTopicCaps => 'CHOOSE A TOPIC';

  @override
  String get describeTopicCaps => 'TOPIC DESCRIPTION';

  @override
  String get startPractice => 'Start practising';

  @override
  String get createScenario => 'Create a situation';

  @override
  String get createSentences => 'Create practice sentences';

  @override
  String get customTopicHint =>
      'e.g. \'Phrasal verbs with get\', \'Interview questions\'...';

  @override
  String get startPracticeCaps => 'Start Practising';

  @override
  String get settingsGuideTitle => 'Settings guide';

  @override
  String get settingsGuideBody =>
      'Knowing the settings helps you get the most from conversation practice.';

  @override
  String get learningModeCaps => 'LEARNING MODE';

  @override
  String get freeChatBody =>
      'Open conversation. AI adapts to your answers. Good for advanced practice.';

  @override
  String get scriptModeBody =>
      'Follows a set script. Good for beginners who want clear guidance.';

  @override
  String get tonePersonalityCaps => 'TONE & PERSONALITY';

  @override
  String get toneFormal => 'Formal';

  @override
  String get toneFormalBody =>
      'Professional and polite. Good for work and formal situations.';

  @override
  String get toneCasual => 'Casual';

  @override
  String get toneCasualBody =>
      'Natural, like chatting with friends, with lots of everyday phrases.';

  @override
  String get toneFriendly => 'Friendly';

  @override
  String get toneFriendlyBody =>
      'Gentle, encouraging and patient when you need more time.';

  @override
  String get customizeLesson => 'Customise lesson';

  @override
  String get customizeLessonTitle => 'Customise Lesson';

  @override
  String get customizeLessonBody =>
      'Switch between Free chat and Scripted. Adjust difficulty, tone and the number of questions.';

  @override
  String get closeTip => 'Close tip';

  @override
  String get focusStart => 'Start focusing';

  @override
  String focusDoneYoung(int minutes) {
    return 'A short session grows a young plant. Focus for $minutes minutes or more for a full tree that can bloom.';
  }

  @override
  String get focusDoneAncient =>
      'A rare ancient tree! Over 90 minutes of focus made it glow.';

  @override
  String get timerSizeYoung => 'Under 25 minutes grows only a young plant';

  @override
  String get timerSizeAncient => '90 minutes or more: a rare ancient tree';

  @override
  String get focusShieldDenied =>
      'Allow Screen Time access in Settings to block apps.';

  @override
  String get focusShieldOn => 'Other apps are blocked';

  @override
  String focusShieldFailed(String reason) {
    return 'Couldn\'t block other apps: $reason';
  }

  @override
  String get focusChangeTree => 'Change tree';

  @override
  String focusMinutes(int count) {
    return '$count min';
  }

  @override
  String get focusRunningHint =>
      'Put your phone down. Your tree grows while you focus.';

  @override
  String focusCancel(int seconds) {
    return 'Cancel ($seconds)';
  }

  @override
  String get focusGiveUp => 'Give up';

  @override
  String get focusGiveUpTitle => 'Give up this session?';

  @override
  String get focusGiveUpBody =>
      'This session\'s tree will wither and stay in your garden.';

  @override
  String get focusKeepGoing => 'Keep going';

  @override
  String focusDoneTitle(int count) {
    return '$count minutes done';
  }

  @override
  String focusDoneReview(int count) {
    return 'Take 5. Review $count words you\'re about to forget to make it bloom?';
  }

  @override
  String get focusDoneRest => 'Take a 5-minute break, then come back.';

  @override
  String focusReviewWords(int count) {
    return 'Review $count words';
  }

  @override
  String get focusRest => 'Just rest';

  @override
  String get focusBloomed => 'Your tree bloomed';

  @override
  String get focusBreakDeck => 'Break review';

  @override
  String get focusWitheredTitle => 'That\'s okay, try again';

  @override
  String focusWitheredBody(int count) {
    return 'This tree withered after $count min. A new sprout is waiting.';
  }

  @override
  String get focusReplant => 'Plant again';

  @override
  String get focusFinish => 'Done';

  @override
  String get focusPickTree => 'Choose a tree';

  @override
  String get focusTagEnglish => 'English';

  @override
  String get focusTagWriting => 'Writing';

  @override
  String get focusTagWork => 'Work';

  @override
  String get focusTagOther => 'Other';

  @override
  String get speciesOak => 'Oak';

  @override
  String get speciesPine => 'Pine';

  @override
  String get speciesSunflower => 'Sunflower';

  @override
  String get speciesTulip => 'Tulip';

  @override
  String get speciesCherry => 'Cherry';

  @override
  String get speciesApple => 'Apple';

  @override
  String get speciesOrange => 'Orange';

  @override
  String get speciesMaple => 'Red maple';

  @override
  String get speciesBirch => 'Birch';

  @override
  String get speciesGinkgo => 'Ginkgo';

  @override
  String get speciesWillow => 'Willow';

  @override
  String get speciesLavender => 'Lavender';

  @override
  String get speciesMushroom => 'Mushroom';

  @override
  String get speciesCactus => 'Cactus';

  @override
  String get speciesBonsai => 'Bonsai';

  @override
  String get speciesBaobab => 'Baobab';

  @override
  String get speciesWisteria => 'Wisteria';

  @override
  String get speciesBamboo => 'Bamboo';

  @override
  String get speciesCoconut => 'Coconut';

  @override
  String get speciesBanana => 'Banana';

  @override
  String get speciesPhuong => 'Flame tree';

  @override
  String get speciesBang => 'Tropical almond';

  @override
  String get speciesMai => 'Yellow apricot';

  @override
  String get speciesDao => 'Peach blossom';

  @override
  String get speciesLotus => 'Lotus';

  @override
  String get speciesBanyan => 'Banyan';

  @override
  String get speciesSnowpine => 'Snow pine';

  @override
  String get speciesGalaxy => 'Galaxy';

  @override
  String get speciesOlive => 'Olive';

  @override
  String get speciesMugunghwa => 'Mugunghwa';

  @override
  String get gardenGroupStart => 'First steps';

  @override
  String get gardenGroupMemory => 'Memory';

  @override
  String get gardenGroupDiligence => 'Diligence';

  @override
  String get gardenGroupFocus => 'Focus';

  @override
  String get gardenGroupSeason => 'Seasons';

  @override
  String get gardenGroupLegend => 'Legends';

  @override
  String get originVietnam => 'Vietnam';

  @override
  String get originJapan => 'Japan';

  @override
  String get originKorea => 'Korea';

  @override
  String get originChina => 'China';

  @override
  String get originIndia => 'India';

  @override
  String get originGermany => 'Germany';

  @override
  String get originEngland => 'England';

  @override
  String get originNetherlands => 'Netherlands';

  @override
  String get originFrance => 'France';

  @override
  String get originSpain => 'Spain';

  @override
  String get originGreece => 'Greece';

  @override
  String get originNorway => 'Norway';

  @override
  String get originFinland => 'Finland';

  @override
  String get originRussia => 'Russia';

  @override
  String get originKazakhstan => 'Kazakhstan';

  @override
  String get originCanada => 'Canada';

  @override
  String get originUsa => 'United States';

  @override
  String get originMexico => 'Mexico';

  @override
  String get originMadagascar => 'Madagascar';

  @override
  String get originLegend => 'Legend';

  @override
  String get gardenTitle => 'Your garden';

  @override
  String get gardenDay => 'Day';

  @override
  String get gardenWeek => 'Week';

  @override
  String get gardenMonth => 'Month';

  @override
  String get gardenYear => 'Year';

  @override
  String gardenCounts(int trees, int withered) {
    return '$trees trees · $withered withered';
  }

  @override
  String get gardenEmpty =>
      'No trees yet. Focus or review words to plant your first.';

  @override
  String get gardenStudyDays => 'Study days';

  @override
  String gardenHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get gardenCollection => 'Collection';

  @override
  String gardenUnlocked(int count, int total) {
    return '$count of $total species unlocked';
  }

  @override
  String get gardenStartFocus => 'Start focusing';

  @override
  String get gardenSunLabel => 'Sun · focus';

  @override
  String get gardenWaterLabel => 'Water · waterings';

  @override
  String get gardenSunWater =>
      'Sun comes from focusing, water from reviewing. A focus tree watered in its break blooms; a study tree blooms when one of its days had 25 minutes of focus.';

  @override
  String gardenGrowingDays(int count, int total, int days, int totalDays) {
    return 'Study tree growing · $count/$total drops · $days/$totalDays days';
  }

  @override
  String get gardenGrowingDaysHint =>
      'Each new or due card you review is a drop, up to 5 a day. The tree grows once watered on 3 different days, the rhythm of spaced review. Tap to change the species.';

  @override
  String get gardenWilting =>
      'Your study tree is drooping after 3 days without water. Review a few words to perk it up.';

  @override
  String get gardenWeatherSunny => 'Sunny: few words are waiting.';

  @override
  String gardenWeatherCloudy(int count) {
    return 'Cloudy: $count words are waiting. Review to bring the sun back.';
  }

  @override
  String get gardenWeatherRain => 'Rain: you just watered the garden.';

  @override
  String get gardenWeatherClearing =>
      'The rain has passed: the garden is watered.';

  @override
  String get gardenQuests => 'This week';

  @override
  String questFocus(int count, int goal) {
    return '$count/$goal focus sessions of 25 minutes';
  }

  @override
  String questStudy(int count, int goal) {
    return '$count/$goal days of review';
  }

  @override
  String questBloom(int count, int goal) {
    return '$count/$goal trees in bloom';
  }

  @override
  String questReward(int earned, int total) {
    return 'Finish all three to earn a decoration for your garden · $earned/$total earned';
  }

  @override
  String gardenSeeds(int count) {
    return '$count seeds · each long-remembered word is a seed; sow enough to unlock species';
  }

  @override
  String get unlockAlways => 'Ready';

  @override
  String unlockStudyTrees(int n) {
    return 'Grow $n study trees';
  }

  @override
  String unlockWordsKnown(int n) {
    return '$n seeds';
  }

  @override
  String unlockStreak(int n) {
    return '$n-day streak';
  }

  @override
  String unlockFocusHours(int n) {
    return 'Focus for $n hours';
  }

  @override
  String unlockFocusSessions(int n) {
    return '$n sessions of 25 min';
  }

  @override
  String unlockLongSession(int n) {
    return 'One $n-minute session';
  }

  @override
  String unlockReviews(int n) {
    return '$n reviews';
  }

  @override
  String unlockStudyDays(int n) {
    return 'Study on $n days';
  }

  @override
  String unlockBlooms(int n) {
    return 'Bloom $n times';
  }

  @override
  String unlockEvenings(int n) {
    return 'Study on $n evenings';
  }

  @override
  String unlockComeback(int n) {
    return '$n sessions of 25 min after a withered tree';
  }

  @override
  String unlockWeeks(int n) {
    return 'Study $n weeks in a row';
  }

  @override
  String unlockMonth(int n) {
    return 'Study in month $n';
  }

  @override
  String get focusWarnTitle => 'Your tree is about to wither';

  @override
  String get focusWarnBody =>
      'Come back to hifive in a few seconds to keep it growing.';

  @override
  String reviewWatered(int count) {
    return 'Study tree +$count waterings';
  }

  @override
  String get homeGardenTitle => 'Your garden';

  @override
  String get homeGardenBody => 'Focus or review words to grow trees';

  @override
  String get homeGardenOpen => 'Open';

  @override
  String get tagPickTitle => 'Tags';

  @override
  String get tagNew => 'New tag';

  @override
  String get tagEditTitle => 'Edit tag';

  @override
  String get tagNameHint => 'Tag name, e.g. Reading';

  @override
  String get tagSave => 'Save';

  @override
  String get tagDelete => 'Delete tag';

  @override
  String get tagDeleteTitle => 'Delete this tag?';

  @override
  String get tagDeleteBody =>
      'Sessions with this tag will show as \"Other\". Their focus time stays.';

  @override
  String get gardenByTag => 'By tag';

  @override
  String get gardenByTagEmpty => 'Finish a focus session to see time by tag.';

  @override
  String get gardenShare => 'Share';

  @override
  String gardenShareText(int count) {
    return 'My hifive garden: $count trees grown by studying and focusing.';
  }

  @override
  String get gardenShareFailed => 'Couldn\'t open the share sheet.';

  @override
  String get timerTitle => 'Timer';

  @override
  String get timerSubtitle => 'Set a length and count down';

  @override
  String get stopwatchTitle => 'Stopwatch';

  @override
  String get stopwatchSubtitle => 'Count up from zero, up to 180 minutes';

  @override
  String get sessionTitleHint => 'Add a session title...';

  @override
  String get sessionTitleSheet => 'Session title';

  @override
  String get focusStop => 'Stop';

  @override
  String get focusStopShortTitle => 'Stop before 10 minutes?';

  @override
  String get focusStopShortBody =>
      'A stopwatch session under 10 minutes plants no tree.';

  @override
  String get helpTitle0 => 'The story of hifive';

  @override
  String get helpBody0 =>
      'hifive helps you learn a language every day the way you tend a garden: a little each day, until one day you look back at a whole forest.\n\nWhat the logo means\n\n• The five rounded bars are five fingers raised for a high five, a cheer after every session.\n• They are also the sound wave of a voice, because learning a language is about speaking and understanding each other.\n• The five colors are the ways you learn here: conversation (cyan), writing (blue), hifive\'s own indigo, grammar (violet) and AI (purple).\n\nThe hifive promise\n\nEvery word you meet anywhere in hifive, in flashcards, games or the dictionary, is followed until you can use it.';

  @override
  String get todayTitle => 'Today\'s review';

  @override
  String todaySummary(int due, int fresh) {
    return '$due to review · $fresh new';
  }

  @override
  String get todayStart => 'Start';

  @override
  String get todayAllDone => 'All done for today';

  @override
  String get exShowMeaning => 'Show meaning';

  @override
  String get exPlay => 'Play again';

  @override
  String get newPerDayTitle => 'New words a day';

  @override
  String get newPerDayBody =>
      'Reviews are never capped. When many are waiting, new words slow down.';

  @override
  String get memorySettings => 'Word memory';

  @override
  String get reminderTitle => 'Daily review reminder';

  @override
  String reminderAt(String time) {
    return 'At $time · fading words, or new ones';
  }

  @override
  String get reminderPickTime => 'Reminder time';

  @override
  String get reminderDone => 'Done';

  @override
  String get reminderDenied =>
      'hifive isn\'t allowed to send notifications. Turn them on in Settings → hifive → Notifications.';

  @override
  String get pushAllowed => 'On';

  @override
  String get pushUnasked => 'hifive hasn\'t been allowed yet';

  @override
  String get pushAllow => 'Allow';

  @override
  String get reminderBlocked =>
      'Notifications are off in Settings, so reminders can\'t arrive.';

  @override
  String reminderNoteTitle(int count) {
    return '$count words are fading';
  }

  @override
  String reminderNoteBody(int minutes) {
    return 'About $minutes min of review keeps them, and waters your study tree.';
  }

  @override
  String get reminderNudgeTitle => 'Learn a few new words today';

  @override
  String reminderNudgeBody(int count, int minutes) {
    return '$count new words, about $minutes min, and your study tree gets watered.';
  }

  @override
  String get memoryTitle => 'Word memory';

  @override
  String memoryCardBody(int known, int total) {
    return '$known known · $total met';
  }

  @override
  String get levelFresh => 'New';

  @override
  String get levelLearning => 'Learning';

  @override
  String get levelRemembering => 'Remembering';

  @override
  String get levelKnown => 'Known';

  @override
  String get levelMastered => 'Mastered';

  @override
  String get memoryLevels => 'Words by level';

  @override
  String get memoryLevelsNote =>
      'Known: remembered for 3 weeks or more. Mastered: known, and typed or used right in the last 60 days.';

  @override
  String get memoryRetention => 'Retention';

  @override
  String memoryRetentionBody(int count) {
    return 'Of $count reviews of known words in 30 days. The aim is about 90%.';
  }

  @override
  String get memoryRetentionWait =>
      'Review a few more days to measure retention.';

  @override
  String get memoryForecast => 'Next 7 days';

  @override
  String get memoryToday => 'Today';

  @override
  String get skillMeaning => 'Meaning';

  @override
  String get skillRecall => 'Recall';

  @override
  String get skillForm => 'Sound and spelling';

  @override
  String get skillUse => 'Use in a sentence';

  @override
  String get memoryHard => 'Hard words';

  @override
  String get memoryHardEmpty =>
      'No hard words yet. Words forgotten four times or more show here.';

  @override
  String get wordRecallNow => 'Chance you remember now';

  @override
  String get wordNextReview => 'Next review';

  @override
  String get wordStability => 'Memory lasts about';

  @override
  String wordDays(int count) {
    return '$count days';
  }

  @override
  String get wordLapses => 'Times forgotten';

  @override
  String get wordHistory => 'Meetings';

  @override
  String get wordNoHistory => 'Not reviewed yet.';

  @override
  String get wordNow => 'Now';

  @override
  String get todayEyebrow => 'TODAY';

  @override
  String get todayHeadline => 'Review words';

  @override
  String todayDueChip(int count) {
    return '$count due';
  }

  @override
  String todayNewChip(int count) {
    return '$count new';
  }

  @override
  String todayMinutes(int count) {
    return 'about $count min';
  }

  @override
  String get todayDoneBody => 'See you tomorrow';

  @override
  String get practiceTitle => 'Review with flip cards';

  @override
  String get practiceBody =>
      'Flip to see the meaning, then swipe to rate it: Again, Hard, Good or Easy.';

  @override
  String get menuListen => 'Listen';

  @override
  String get listenTitle => 'Listening';

  @override
  String get listenIntro =>
      'Listening picked by hifive for your level. Save new words to review them in Today\'s review.';

  @override
  String listenPlaylist(String channel) {
    return 'YouTube playlist · $channel';
  }

  @override
  String get listenSaveWord => 'Save a word you heard';

  @override
  String get listenWord => 'Word or phrase';

  @override
  String get listenMeaning => 'Meaning';

  @override
  String get listenSave => 'Save';

  @override
  String listenSaved(String word) {
    return 'Saved \"$word\" to Saved words';
  }

  @override
  String get listenTip =>
      'Tip: listen once for the gist, then again and save the words you want to use.';

  @override
  String listenEpisode(int n) {
    return 'Episode $n';
  }

  @override
  String get listenNowPlaying => 'Now playing';

  @override
  String get listenEpisodes => 'Episodes';

  @override
  String listenHeardCount(int done, int total) {
    return '$done/$total heard';
  }

  @override
  String listenEpisodeCount(int n) {
    return '$n episodes';
  }

  @override
  String listenAboutHours(int h) {
    return 'about $h hours';
  }

  @override
  String listenMinutesLeft(int m) {
    return '$m min left';
  }

  @override
  String listenMinutes(int m) {
    return '$m min';
  }

  @override
  String get listenResume => 'Keep listening';

  @override
  String get listenToday => 'Today';

  @override
  String listenTodayBody(int m, int goal) {
    return 'You\'ve listened $m/$goal min';
  }

  @override
  String get listenGoalDone => 'Today\'s listening goal reached!';

  @override
  String get listenTodayHint =>
      'A little every day gets your ear used to English. A minute of listening keeps your streak.';

  @override
  String get listenMinuteUnit => 'min';

  @override
  String get listenSources => 'Sources';

  @override
  String listenEpisodeDone(int n, String title) {
    return 'Episode $n done! Next: $title';
  }

  @override
  String get listenAllDone => 'You\'ve heard every episode here!';

  @override
  String get listenBack => 'Back 5 seconds';

  @override
  String get listenForward => 'Forward 5 seconds';

  @override
  String get listenSpeed => 'Playback speed';

  @override
  String get listenPlay => 'Play';

  @override
  String get listenPause => 'Pause';

  @override
  String get shareDeck => 'Share deck';

  @override
  String get shareDeckBody =>
      'Friends enter this code in hifive, or open the link. Only the words and meanings are shared, never your progress.';

  @override
  String get shareDeckUpdated =>
      'Opening this again updates the shared deck with your latest words.';

  @override
  String get shareDeckSending => 'Creating a code…';

  @override
  String get shareCopy => 'Copy';

  @override
  String get shareCopied => 'Copied';

  @override
  String get shareSend => 'Send to friends';

  @override
  String get shareStop => 'Stop sharing';

  @override
  String get shareStopTitle => 'Stop sharing this deck?';

  @override
  String get shareStopBody =>
      'The code and link will stop working. Anyone who added the deck keeps their copy.';

  @override
  String get shareStopped => 'Sharing stopped';

  @override
  String shareMessage(String title, String link, String code) {
    return 'Learn the deck \"$title\" on hifive: $link\nOr open hifive, go to Decks and choose Enter code: $code';
  }

  @override
  String get importDeck => 'Enter code';

  @override
  String get importTitle => 'Add a shared deck';

  @override
  String get importHint => '6-character code or link';

  @override
  String get importOpen => 'View deck';

  @override
  String get importAdd => 'Add to my decks';

  @override
  String importAdded(String title) {
    return 'Added \"$title\"';
  }

  @override
  String get importBadCode => 'A code is 6 letters and digits, like K7M2QX.';

  @override
  String importWordCount(int n) {
    return '$n words';
  }

  @override
  String importMore(int n) {
    return 'and $n more';
  }

  @override
  String get shareErrorNotFound =>
      'No deck has this code. It may no longer be shared.';

  @override
  String get shareErrorOffline =>
      'Couldn\'t connect. Check your connection and try again.';

  @override
  String get shareErrorSignIn => 'Sharing needs you signed in and online.';

  @override
  String get shareErrorTooMany =>
      'You share 100 decks already. Stop sharing some and try again.';

  @override
  String get shareErrorRejected =>
      'This deck is too large to share (500 words at most).';

  @override
  String get helpTitle8 => 'Your garden & Focus';

  @override
  String get helpBody8 =>
      'Every day you study, your garden grows a little greener.\n\nTrees that grow from studying\n\n• Each new or due word you review waters your tree, if you take at least 1.5 seconds to recall it. A tree takes up to 5 waterings a day; ten over 3 different days grow a study tree in your garden.\n• Choose your study tree in Garden. The more regularly you study, the more species you unlock.\n\nFocus mode\n\n• Set a time, pick a tag (English, Writing, Work…) and start: your tree grows as you focus.\n• On iPhone, you can block distracting apps while you focus.\n• Leave the app for more than 30 seconds or give up and the tree withers. Locking the phone keeps it growing.\n• After a session of 25 minutes or more, review a few due words to make it bloom.\n\nComing soon\n\n• Relaxing sounds and breathing exercises.\n• A home screen widget with your growing tree and words to review.';

  @override
  String get helpTitle9 => 'Listening';

  @override
  String get helpBody9 =>
      'Your ear gets used to the language by listening a little every day. Listening has two tabs: Listening and Listen & Type.\n\nListening\n\n• Podcasts and videos picked by level, played right in the app: back or forward 5 seconds, slow down to 0.75× or 0.5×.\n• The app remembers where you are, moves on to the next episode and marks episodes you have finished.\n• Hear a new word? Tap Save word and it will be in today\'s review.\n\nListen & Type\n\n• Nearly 2,000 lessons recorded by real voices (conversations, stories, news, TOEIC, IELTS, TED-Ed…): hear each sentence, type it, then check it word by word. Slow it to 0.75× if needed.\n• Read aloud: once a sentence is typed, read it aloud; your phone recognises your voice and scores each word.\n• Short sentences by level, by topic or from the words you are learning, said by the device\'s voice.\n\nGoal\n\n• One minute of listening counts that day towards your streak. Suggested goal: 30 minutes a day.\n\nComing soon\n\n• Bilingual subtitles that follow the audio.\n• More listening sources for each level.';

  @override
  String get helpTitle10 => 'Community';

  @override
  String get helpBody10 =>
      'Studying together makes it easier to keep going. Open Decks and tap the globe to enter Community.\n\nShare a deck\n\n• Open a deck, tap ••• then Share deck to get a 6-character code and a link to send.\n• In Decks, tap Enter code, paste the code or link, preview it and add it to your decks.\n• Only the words and meanings are shared, never your progress.\n\nExplore\n\n• Find public decks, popular or newest, and add them to yours.\n• Turn on Public when sharing to list your deck here (the first time, you agree to the community rules).\n• See something wrong? Report the deck or block its creator.\n\nStudy groups\n\n• Make a group, set a goal of study days a week and send friends the invite code.\n• The week shows who studied which day and who met the goal. Reviewing words, a lesson or a minute of listening all count.\n\nClasses\n\n• Teachers make a class, send students the code and set decks with a due date.\n• Students tap Study to add the deck and review as usual; progress updates by itself.\n• Teachers see how many words each student learned, who finished and who is late.';

  @override
  String get helpTitle11 => 'Speaking & pronunciation';

  @override
  String get helpBody11 =>
      'Three ways to practise speaking, all scored right on your phone.\n\nShadowing\n\n• Pick a recorded lesson; for each sentence, hear the native voice and speak: Along with the voice, or Just after it.\n• The app scores each word, shows your pace against the original and your lag, then plays the model and your voice to compare.\n• Stop and get your score before moving on to the next sentence.\n\nRead aloud\n\n• In Listen & Type, once a sentence is typed, read it aloud to practise pronunciation.\n\nSpeaking 4-3-2\n\n• Pick a topic, look at the idea prompts, then speak three rounds: 4 minutes, 3 minutes and 2 minutes. Saying the same thing in less time helps you speak more fluently.\n• After each round: words a minute, pauses and fillers such as um and uh.\n• Ask for feedback to have AI look at all three rounds and suggest how to say it better.\n\nGood to know\n\n• The first time, the app asks for the microphone and speech recognition. Available on iPhone; Android is coming soon.';

  @override
  String get helpTitle12 => 'SQ3R reading';

  @override
  String get helpBody12 =>
      'SQ3R is a five-step way to read so that it stays. The texts are short stories, children\'s stories, news and TED-Ed talks from A1 to C2.\n\nThe five steps\n\n1. Survey: the title, the length, the opening line; guess what the text is about.\n2. Question: write 1–3 questions you want the text to answer.\n3. Read: read carefully for the answers; tap a word to look it up and save it.\n4. Recite: close the text and summarise it from memory. AI tells you how many main ideas you remembered, which are missing and what you remembered wrong.\n5. Review: the text comes back after 1, 3, 7, 14 and 30 days, under Review today.\n\nTip\n\n• You don\'t need every word: write it in your own words; the main ideas are what matter.';

  @override
  String get sharePublic => 'Public in Explore';

  @override
  String sharePublicOn(String name) {
    return 'Everyone can find this deck. Shown as: $name';
  }

  @override
  String get sharePublicOff => 'Only people with the code or link can open it.';

  @override
  String get rulesTitle => 'Community rules';

  @override
  String get rulesBody =>
      'Public decks help everyone learn. By making a deck public, you agree:\n\n• To share only language-learning content.\n• No offensive, hateful, sexual or violent content, and no one else\'s personal information.\n• No spam or advertising.\n• To use only content you have the right to share.\n\nDecks reported by several people are hidden for review; accounts that break these rules may be suspended.';

  @override
  String get rulesAccept => 'I agree';

  @override
  String get exploreTitle => 'Explore decks';

  @override
  String get exploreSearch => 'Search decks';

  @override
  String get explorePopular => 'Popular';

  @override
  String get exploreNewest => 'Newest';

  @override
  String get exploreEmpty =>
      'No public decks yet. Share one of yours and make it public to be the first!';

  @override
  String get exploreNoResults => 'No decks match.';

  @override
  String get exploreMore => 'Show more';

  @override
  String exploreMeta(int count, String author) {
    return '$count words · $author';
  }

  @override
  String exploreAdds(int count) {
    return '$count adds';
  }

  @override
  String get exploreAuthorUnknown => 'A hifive learner';

  @override
  String get exploreUnblock => 'Unblock everyone you blocked';

  @override
  String get exploreUnblocked => 'Unblocked';

  @override
  String get reportDeck => 'Report';

  @override
  String get reportTitle => 'Report this deck';

  @override
  String get reportOffensive => 'Offensive or inappropriate';

  @override
  String get reportSpam => 'Spam or advertising';

  @override
  String get reportWrong => 'Many mistakes';

  @override
  String get reportCopyright => 'Copyright infringement';

  @override
  String get reportOther => 'Something else';

  @override
  String get reportDone => 'Thank you. You won\'t see this deck again.';

  @override
  String get blockOwner => 'Block creator';

  @override
  String blockTitle(String author) {
    return 'Block $author?';
  }

  @override
  String get blockBody =>
      'You won\'t see any of their decks in Explore. You can unblock at the bottom of Explore.';

  @override
  String get blockDone => 'Blocked';

  @override
  String get editDeck => 'Edit deck';

  @override
  String get deckName => 'Deck name';

  @override
  String get deckIcon => 'Icon';

  @override
  String get save => 'Save';

  @override
  String get deckCreate => 'Create deck';

  @override
  String get deckOrAi => 'Or let AI fill it with words on the topic';

  @override
  String get deckMine => 'Your deck';

  @override
  String get addWords => 'Add words';

  @override
  String get addWordTitle => 'Add words to the deck';

  @override
  String get addWordWord => 'Word or phrase';

  @override
  String get addWordMeaning => 'Meaning';

  @override
  String get addWordExample => 'Example sentence (optional)';

  @override
  String get addWordSave => 'Add';

  @override
  String get addWordDone => 'Done';

  @override
  String addWordAdded(int n) {
    return '$n added';
  }

  @override
  String get addWordExists => 'This word is already in the deck.';

  @override
  String get deckDescription => 'Description (optional)';

  @override
  String get communityTitle => 'Community';

  @override
  String get tabExplore => 'Explore';

  @override
  String get tabGroups => 'Groups';

  @override
  String get tabClasses => 'Classes';

  @override
  String get groupsIntro =>
      'Study with friends: set a goal of study days a week and see who studied today.';

  @override
  String get classesIntro =>
      'Teachers set decks with a due date and see each student\'s progress.';

  @override
  String get groupCreate => 'New group';

  @override
  String get classCreate => 'New class';

  @override
  String get circleJoin => 'Join with code';

  @override
  String get groupsEmpty =>
      'You\'re not in a group yet. Make one and send friends the code.';

  @override
  String get classesEmpty =>
      'You\'re not in a class yet. Enter the code your teacher sent, or make a class if you teach.';

  @override
  String circleMembers(int n) {
    return '$n members';
  }

  @override
  String get circleTeacher => 'Teacher';

  @override
  String get circleOwner => 'Owner';

  @override
  String get circleYou => 'You';

  @override
  String get circleMemberUnknown => 'Member';

  @override
  String circleGoal(int n) {
    return 'Goal: $n days a week';
  }

  @override
  String get circleGoalLabel => 'Weekly goal';

  @override
  String circleDays(int n) {
    return '$n days';
  }

  @override
  String get circleNameHint => 'Name';

  @override
  String get groupCreateTitle => 'New study group';

  @override
  String get classCreateTitle => 'New class';

  @override
  String get circleEditTitle => 'Edit name and goal';

  @override
  String get circleJoinTitle => 'Join a group or class';

  @override
  String get circleJoinHint => '6-character code';

  @override
  String get circleCode => 'Invite code';

  @override
  String get circleInvite => 'Invite';

  @override
  String groupInviteMessage(String name, String link, String code) {
    return 'Study with me in the group \"$name\" on hifive: $link\nOr open hifive, go to Decks, choose Community, Groups, Join with code: $code';
  }

  @override
  String classInviteMessage(String name, String link, String code) {
    return 'Join the class \"$name\" on hifive: $link\nOr open hifive, go to Decks, choose Community, Classes, Join with code: $code';
  }

  @override
  String get circleThisWeek => 'This week';

  @override
  String get circleReached => 'Goal met';

  @override
  String get circleLeave => 'Leave group';

  @override
  String get classLeave => 'Leave class';

  @override
  String circleLeaveTitle(String name) {
    return 'Leave \"$name\"?';
  }

  @override
  String get circleLeaveBody => 'You can join again with the invite code.';

  @override
  String get circleRemove => 'Remove';

  @override
  String circleRemoveTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String get circleRemoveBody =>
      'They can join again if they still have the code.';

  @override
  String get circleEdit => 'Edit';

  @override
  String get circleErrorNotFound => 'No group or class has this code.';

  @override
  String get circleErrorTooMany =>
      'The group is full, or you\'re in too many groups and classes.';

  @override
  String get classAssign => 'Set a deck';

  @override
  String get classAssignTitle => 'Set a deck for the class';

  @override
  String get classPickDeck => 'Choose a deck';

  @override
  String get classDue => 'Due';

  @override
  String get classAssignments => 'Decks set';

  @override
  String get classNoAssignments => 'No decks set yet.';

  @override
  String classDueOn(String date) {
    return 'Due $date';
  }

  @override
  String classProgress(int done, int total) {
    return '$done/$total words';
  }

  @override
  String classDoneCount(int done, int all) {
    return '$done of $all students done';
  }

  @override
  String get classStudy => 'Study';

  @override
  String get classDone => 'Done';

  @override
  String get classLate => 'Late';

  @override
  String get classStudents => 'Students';

  @override
  String get classUnassign => 'Remove';

  @override
  String get classNoStudents =>
      'No students yet. Send the class the invite code.';

  @override
  String get classNoDecks => 'Make a deck with words first, then set it.';

  @override
  String get continueWithEmail => 'Continue with email';

  @override
  String get resetNeedsEmail =>
      'Enter your email to get a password reset link.';

  @override
  String get resetSent => 'Password reset email sent.';

  @override
  String get createAccountTitle => 'Create your Hifive account';

  @override
  String get emailSignInTitle => 'Sign in with email';

  @override
  String get emailSignInBody =>
      'Save your progress and keep learning on any device.';

  @override
  String get emailHint => 'Email';

  @override
  String get passwordHint => 'Password';

  @override
  String get working => 'Working...';

  @override
  String get createAccount => 'Create account';

  @override
  String get signIn => 'Sign in';

  @override
  String get haveAccountSignIn => 'Have an account? Sign in';

  @override
  String get createNewAccount => 'Create a new account';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get dictTitle => 'Look up';

  @override
  String get dictSearchHint => 'Type an English or Vietnamese word';

  @override
  String dictAddTo(String deck) {
    return 'Add to: $deck';
  }

  @override
  String get dictNewDeck => 'New deck…';

  @override
  String get dictRecent => 'Recent';

  @override
  String get dictClearRecent => 'Clear recent';

  @override
  String dictAddedCount(int n) {
    return '$n added';
  }

  @override
  String get dictAdd => 'Add';

  @override
  String dictAddWord(String word, String deck) {
    return 'Add $word to $deck';
  }

  @override
  String dictUndoWord(String word, String deck) {
    return 'Remove $word from $deck';
  }

  @override
  String dictAddToDeck(String deck) {
    return 'Add to \"$deck\"';
  }

  @override
  String get dictInDeck => 'Already in this deck';

  @override
  String dictLearningIn(String deck) {
    return 'Learning in \"$deck\"';
  }

  @override
  String dictManual(String word) {
    return 'Enter \"$word\" yourself';
  }

  @override
  String get dictManualPlain => 'Enter a word yourself';

  @override
  String get dictDidYouMean => 'Did you mean';

  @override
  String get dictMoreWords => 'Words that start like this';

  @override
  String dictNotFound(String word) {
    return 'No results for \"$word\"';
  }

  @override
  String get dictNotFoundBody =>
      'Check the spelling, or enter the word and its meaning yourself.';

  @override
  String get dictTooLong => 'Type one word or a short phrase.';

  @override
  String get dictFromVietnamese => 'Vietnamese → English';

  @override
  String dictFormPast(String lemma) {
    return 'past tense of $lemma';
  }

  @override
  String dictFormPastParticiple(String lemma) {
    return 'past participle of $lemma';
  }

  @override
  String dictFormIng(String lemma) {
    return '-ing form of $lemma';
  }

  @override
  String dictFormPlural(String lemma) {
    return 'plural of $lemma';
  }

  @override
  String dictFormComparative(String lemma) {
    return 'comparative of $lemma';
  }

  @override
  String dictFormSuperlative(String lemma) {
    return 'superlative of $lemma';
  }

  @override
  String dictFormThird(String lemma) {
    return 'third-person singular of $lemma';
  }

  @override
  String dictFormOther(String lemma) {
    return 'a form of $lemma';
  }

  @override
  String get dictSpellingOf => 'another spelling';

  @override
  String dictContraction(String typed, String expansion) {
    return '$typed = $expansion';
  }

  @override
  String get dictNeedsMeaning => 'No Vietnamese meaning yet';

  @override
  String get dictAddMeaning => 'Add meaning';

  @override
  String get dictDownloading => 'Downloading the offline dictionary…';

  @override
  String get dictOffline =>
      'The offline dictionary isn\'t downloaded yet, so only hifive\'s own words are found.';

  @override
  String get dictPickMeanings => 'Choose meanings for the card (up to 3)';

  @override
  String get dictEditMeaning => 'Edit meaning';

  @override
  String get dictMeaningHint => 'Meaning on the card';

  @override
  String get dictExample => 'Example';

  @override
  String get dictDefinition => 'English definition';

  @override
  String dictSource(String source) {
    return 'Source: $source';
  }

  @override
  String get dictSpeak => 'Play pronunciation';

  @override
  String get dictClear => 'Clear search';

  @override
  String get dictLabelSlang => 'slang';

  @override
  String get dictLabelInformal => 'informal';

  @override
  String get dictLabelFigurative => 'figurative';

  @override
  String get dictLabelUs => 'US';

  @override
  String get dictLabelUk => 'UK';

  @override
  String get dictLabelLiterary => 'literary';

  @override
  String get dictLabelHumorous => 'humorous';

  @override
  String get dictLabelFormal => 'formal';

  @override
  String get dictLabelVulgar => 'vulgar';

  @override
  String get dictLabelOffensive => 'offensive';

  @override
  String get dictLabelDerogatory => 'derogatory';

  @override
  String get dictDetails => 'Explanations';

  @override
  String dictSynonyms(String words) {
    return 'Synonyms: $words';
  }

  @override
  String dictAntonyms(String words) {
    return 'Antonyms: $words';
  }

  @override
  String get dictPhrases => 'Phrases';

  @override
  String get dictSignInForMore =>
      'Sign in to see explanations, examples and synonyms.';

  @override
  String get dictDetailsLoading => 'Loading explanations…';

  @override
  String get dictScan => 'Scan text';

  @override
  String get scanTakePhoto => 'Take a photo';

  @override
  String get scanChoosePhoto => 'Choose a photo';

  @override
  String get scanAllowCamera => 'Allow the camera';

  @override
  String get scanLiveHint =>
      'Tap text to look it up, or take a photo to pick single words';

  @override
  String get scanCapture => 'Take photo';

  @override
  String get scanReading => 'Finding text in the photo…';

  @override
  String get scanNoText => 'No English text found';

  @override
  String get scanNoTextBody =>
      'Try again closer, in good light, with the phone held straight.';

  @override
  String get scanFailed => 'Couldn\'t read this photo';

  @override
  String get scanCameraFailed => 'Couldn\'t open the camera';

  @override
  String get scanPhotoHint =>
      'Tap a word to look it up. Hold and drag to pick a phrase.';

  @override
  String get scanPickWord => 'Tap the word to look up';

  @override
  String get scanRetake => 'Retake';

  @override
  String dictTatoebaBy(String authors) {
    return 'Tatoeba · $authors';
  }

  @override
  String get wordNotesTitle => 'Words on the lock screen';

  @override
  String wordNotesBody(int n, String from, String to) {
    return '$n words a day, spread from $from to $to: the words you are about to forget and new ones coming up; words you still remember well are left out.';
  }

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountConfirm =>
      'Your account, words, study history, garden and shared decks will be deleted for good on every device. This cannot be undone.';

  @override
  String get deleteAccountAction => 'Delete for good';

  @override
  String get deleteAccountPassword => 'Enter your password to confirm';

  @override
  String get deleteAccountDone => 'Your account was deleted.';

  @override
  String get deleteAccountFailed =>
      'The account couldn\'t be deleted. Check your connection and try again.';

  @override
  String get deleteAccountWorking => 'Deleting your account…';

  @override
  String get dictSearchBar => 'Look up a word to add';

  @override
  String get homeDictSearch => 'Look up an English word';

  @override
  String get activityWords => 'Vocabulary';

  @override
  String get activityListening => 'Listening';

  @override
  String get activityGames => 'Games';

  @override
  String get activityFocus => 'Focus';

  @override
  String get activityFocusBreak => 'Focus break';

  @override
  String activityWordsCount(int n) {
    return '$n words';
  }

  @override
  String activityKnown(int known, int total) {
    return 'Knew $known/$total';
  }

  @override
  String activityMinutes(int n) {
    return '$n min';
  }

  @override
  String activityScore(int n) {
    return '$n points';
  }

  @override
  String get activityBest => 'Best';

  @override
  String get activityFocusDone => 'Tree grown';

  @override
  String get activityFocusWithered => 'Tree withered';

  @override
  String get activityListenDone => 'Finished';

  @override
  String get deleteDeck => 'Delete deck';

  @override
  String get deleteDeckTitle => 'Delete this deck?';

  @override
  String get deleteDeckBody =>
      'The deck and its cards will be deleted on every device. Words you studied keep their history if you add them again.';

  @override
  String get deckDeleted => 'Deck deleted';

  @override
  String get guideForgot => 'Forgot it';

  @override
  String get guideForgotBody =>
      'Swipe left and Hifive brings it back right away';

  @override
  String get guideHard => 'A bit hard';

  @override
  String get guideHardBody => 'Swipe down if the word still feels unfamiliar';

  @override
  String get guideKnown => 'Got it';

  @override
  String get guideKnownBody =>
      'Swipe up when you got the meaning and the sound right';

  @override
  String get guideEasy => 'Too easy';

  @override
  String get guideEasyBody => 'Swipe right to see this word less often';

  @override
  String get todayNoWords => 'No words yet';

  @override
  String get todayNoWordsBody => 'Pick a deck to start';

  @override
  String get listenLoading => 'Loading listening sources…';

  @override
  String get catalogFailed =>
      'Couldn\'t load the content. Check your connection and try again.';

  @override
  String get unitMinutes => 'MIN';

  @override
  String get unitGames => 'GAMES';

  @override
  String get deckNoWords => 'This deck has no words yet';

  @override
  String get newPerDayHint => '0 to 50 words';

  @override
  String get newPerDayEdit => 'Enter new words a day';

  @override
  String get deckMadeWithAi => 'Made with AI';

  @override
  String get generatingDeck => 'Generating…';

  @override
  String get generateDailyLimit =>
      'You\'ve used today\'s 5 decks made with AI. Try again tomorrow.';

  @override
  String get generateFailed =>
      'Couldn\'t make the deck. Check your connection and try again.';

  @override
  String get generateNoWords =>
      'No words found for this topic. Try another one.';

  @override
  String deckGenerated(int count) {
    return '$count cards made';
  }

  @override
  String get menuJournal => 'Journal';

  @override
  String get journalTitle => 'Journal';

  @override
  String get journalToday => 'Today';

  @override
  String get journalWriteToday => 'Write today\'s entry';

  @override
  String get journalContinue => 'Keep writing';

  @override
  String get journalIdeaCaps => 'TODAY\'S IDEA';

  @override
  String get journalHint => 'Write about your day in English…';

  @override
  String journalWords(int n) {
    return '$n words';
  }

  @override
  String journalStreak(int n) {
    return '$n-day streak';
  }

  @override
  String get journalReview => 'Check my writing';

  @override
  String get journalReviewAgain => 'Check again';

  @override
  String get journalReviewing => 'Checking…';

  @override
  String get journalTooShort => 'Write at least 20 characters to get feedback.';

  @override
  String get journalDailyLimit =>
      'You\'ve used today\'s checks. Come back tomorrow.';

  @override
  String get journalReviewFailed =>
      'Couldn\'t check it. Check your connection and try again.';

  @override
  String get journalSignIn => 'Sign in to get feedback.';

  @override
  String get journalScoreCaps => 'SCORE';

  @override
  String get journalGrammar => 'Grammar';

  @override
  String get journalSpelling => 'Spelling';

  @override
  String get journalNaturalness => 'Naturalness';

  @override
  String get journalIssuesCaps => 'TO FIX';

  @override
  String get journalNoIssues => 'No mistakes found. Great job!';

  @override
  String get journalRewriteCaps => 'A MORE NATURAL VERSION';

  @override
  String get journalEdited => 'You edited this entry after it was checked.';

  @override
  String get journalCopied => 'Copied';

  @override
  String get journalPastCaps => 'EARLIER DAYS';

  @override
  String get journalEmpty =>
      'No entries yet. Write a few sentences about today!';

  @override
  String get journalReminder => 'Remind me to write';

  @override
  String journalReminderAt(String time) {
    return 'Every evening at $time';
  }

  @override
  String get journalNoteTitle => 'Time for today\'s journal ✍️';

  @override
  String get journalNoteBody =>
      'Write a few sentences in English about your day; AI will check them.';

  @override
  String get journalFix => 'Fix';

  @override
  String get dictExplainVi => 'Explained in Vietnamese';

  @override
  String get dictExplainEn => 'English definition';

  @override
  String get dictExplainKo => 'Korean definition';

  @override
  String get dictLevelBeginner => 'Beginner';

  @override
  String get dictLevelIntermediate => 'Intermediate';

  @override
  String get dictLevelAdvanced => 'Advanced';

  @override
  String get dictSynonymsTitle => 'Synonyms';

  @override
  String get dictAntonymsTitle => 'Antonyms';

  @override
  String get journalStepSpelling => 'Checking spelling…';

  @override
  String get journalStepGrammar => 'Checking grammar…';

  @override
  String get journalStepNatural => 'Seeing how natural it sounds…';

  @override
  String get journalStepRewrite => 'Writing a more natural version…';

  @override
  String get topicSheetBody =>
      'Hifive picks words on this topic from the dictionary at random, at your level. Just choose how many.';

  @override
  String get surpriseSheetBody =>
      'Hifive picks words from the whole dictionary at random, at your level. Just choose how many.';

  @override
  String get avatarTitle => 'Profile picture';

  @override
  String get avatarBody =>
      'Choose a plant from your garden. Locked plants become available once you unlock them in the Garden.';

  @override
  String get avatarNone => 'Default';

  @override
  String get avatarLocked => 'Unlock this plant in the Garden to use it.';

  @override
  String get gardenSessions => 'Focus sessions';

  @override
  String gardenSessionsCount(int n) {
    return '$n sessions';
  }

  @override
  String get gardenSessionsEmpty => 'No sessions yet';

  @override
  String get gardenSessionsEmptyHint =>
      'Start a focus session to plant a tree in this period.';

  @override
  String get focusOutcomeDone => 'Planted';

  @override
  String get focusOutcomeWithered => 'Withered';

  @override
  String get focusOutcomeCancelled => 'Cancelled';

  @override
  String focusMinutesOf(int minutes, int planned) {
    return '$minutes/$planned min';
  }

  @override
  String get focusBloomedTag => 'Bloomed';

  @override
  String get journalApplyFix => 'Apply fix';

  @override
  String get journalFixed => 'Fixed';

  @override
  String journalMarked(int n) {
    return '$n mistakes underlined';
  }

  @override
  String get journalTapWord =>
      'Tap a word to look it up and save it to a deck.';

  @override
  String get journalProgressCaps => 'LAST 30 DAYS';

  @override
  String get journalAverage => 'Average score';

  @override
  String journalChangeUp(int n) {
    return '+$n on the 30 days before';
  }

  @override
  String journalChangeDown(int n) {
    return '−$n on the 30 days before';
  }

  @override
  String get journalProgressEmpty =>
      'Check your entry on at least 2 days to see your progress.';

  @override
  String journalWrittenDays(int n) {
    return '$n days written';
  }

  @override
  String journalIssueCount(int n) {
    return '$n mistakes';
  }

  @override
  String get journalProgressNote => 'Measured on each day\'s first check.';

  @override
  String get journalMonthCaps => 'ENTRIES THIS MONTH';

  @override
  String get journalMonthEmpty => 'No entries this month.';

  @override
  String get journalPrevMonth => 'Previous month';

  @override
  String get journalNextMonth => 'Next month';

  @override
  String get journalAttemptsCaps => 'CHECKS';

  @override
  String journalAttempt(int n) {
    return 'Check $n';
  }

  @override
  String get journalAttemptLatest => 'Latest';

  @override
  String get journalAttemptText => 'THE ENTRY AS CHECKED';

  @override
  String get journalEdit => 'Edit entry';

  @override
  String get journalStepReading => 'Reading your entry…';

  @override
  String get gameDueWords => 'Words due today';

  @override
  String get dictationTitle => 'Listen & Type';

  @override
  String get dictationTagline =>
      'Hear a sentence, type what you hear, then check it.';

  @override
  String get dictationDailyTip =>
      'Practice at least 30 minutes every day to improve faster!';

  @override
  String get dictationStepListen => 'Listen';

  @override
  String get dictationStepType => 'Type';

  @override
  String get dictationStepCheck => 'Check';

  @override
  String get dictationStepSpeak => 'Read aloud';

  @override
  String get dictationLevelsCaps => 'BY LEVEL';

  @override
  String get dictationTopicsCaps => 'BY TOPIC';

  @override
  String get dictationMine => 'Sentences of your words';

  @override
  String get dictationMineHint => 'Examples from your decks';

  @override
  String get dictationYourLevel => 'Your level';

  @override
  String dictationSentences(int n) {
    return '$n sentences';
  }

  @override
  String get dictationPlay => 'Play';

  @override
  String get dictationSlow => 'Slow';

  @override
  String get dictationHint => 'Hint';

  @override
  String get dictationTypeHint => 'Type what you hear…';

  @override
  String get dictationCheck => 'Check';

  @override
  String get dictationRetry => 'Try again';

  @override
  String get dictationNext => 'Next sentence';

  @override
  String get dictationFinish => 'See results';

  @override
  String get dictationSpeak => 'Read it aloud to practise speaking';

  @override
  String dictationAccuracy(int n) {
    return '$n% right';
  }

  @override
  String get dictationPerfect => 'Perfect!';

  @override
  String get dictationMissing => 'Missing';

  @override
  String dictationExtra(String words) {
    return 'Extra: $words';
  }

  @override
  String get dictationResultTitle => 'Lesson done';

  @override
  String dictationResultPerfect(int n, int total) {
    return '$n/$total sentences perfect';
  }

  @override
  String dictationMinutes(int n) {
    return '$n min of listening';
  }

  @override
  String get dictationMissedCaps => 'WORDS YOU MISHEARD';

  @override
  String get dictationAgain => 'New lesson';

  @override
  String get dictationEmpty =>
      'No sentences for this lesson. Pick another level or topic.';

  @override
  String get dictationNeedPack =>
      'The dictionary is downloading; lessons by level and topic come right after.';

  @override
  String get choiceTitle => 'Pick the word';

  @override
  String get choiceTagline =>
      'See the Vietnamese meaning, pick the right word.';

  @override
  String get choicePlayHint => '10 questions · quick answers score more';

  @override
  String get choiceDecksCaps => 'YOUR DECKS';

  @override
  String get choiceTopicsCaps => 'DICTIONARY TOPICS';

  @override
  String choiceTimed(int n) {
    return '$n seconds a question';
  }

  @override
  String get choiceRelaxed => 'Off to play at your own pace.';

  @override
  String get choiceHint => 'Hint (−5)';

  @override
  String get choiceTimeUp => 'Time\'s up!';

  @override
  String get choiceGreat => 'Brilliant!';

  @override
  String get choiceGood => 'Well done!';

  @override
  String get choiceKeep => 'Keep going!';

  @override
  String choiceRight(int n, int total) {
    return '$n/$total right';
  }

  @override
  String choiceXp(int n) {
    return '+$n XP';
  }

  @override
  String choiceBest(int n) {
    return 'Best $n';
  }

  @override
  String get choiceNewBest => 'New best!';

  @override
  String choiceReviewed(int n) {
    return '$n due words reviewed';
  }

  @override
  String get choiceMissedCaps => 'WORDS MISSED';

  @override
  String get choiceSave => 'Save';

  @override
  String get choiceSaved => 'Saved';

  @override
  String get choiceReplayMissed => 'Replay the missed words';

  @override
  String get choiceAgain => 'New round';

  @override
  String get choiceNotEnough =>
      'Not enough words to play. Pick another deck or a topic.';

  @override
  String get choiceQuit => 'Leave this round?';

  @override
  String get choiceQuitBody =>
      'This round won\'t score. Words already answered stay in your reviews.';

  @override
  String get gameDueHint => 'Spelling one right counts as a review';

  @override
  String gameReviewed(int n) {
    return '$n due words reviewed';
  }

  @override
  String get dictPhrasesHint =>
      'Tap a phrase to see it and learn it as its own card.';

  @override
  String dictPhraseAdded(String phrase) {
    return 'Added “$phrase”';
  }

  @override
  String get cardMoreExamples => 'Tap for another sentence';

  @override
  String homeAssignmentFrom(String name) {
    return 'New assignment · $name';
  }

  @override
  String homeAssignmentDue(String date, int n) {
    return 'Due $date · $n words';
  }

  @override
  String homeAssignmentMore(int n) {
    return 'and $n more';
  }

  @override
  String get widgetTitle => 'Today\'s review';

  @override
  String get widgetDue => 'words due';

  @override
  String get widgetDone => 'Done for today';

  @override
  String widgetNew(int n) {
    return '+$n new';
  }

  @override
  String widgetTree(int n, int total) {
    return 'Study tree · $n/$total waterings';
  }

  @override
  String widgetStreak(int n) {
    return '$n days';
  }

  @override
  String importOtherLanguage(String language) {
    return 'This deck is for $language. It shows in your decks when you switch to studying $language.';
  }

  @override
  String listenSoon(String language) {
    return 'Videos to listen to in $language are coming soon. Meanwhile, practise Listen & Type above.';
  }

  @override
  String topikLevel(int n, String name) {
    return 'TOPIK $n - $name';
  }

  @override
  String get topikBody =>
      'The Test of Proficiency in Korean (TOPIK) has 6 levels: 1–2 are beginner, 3–4 intermediate, 5–6 advanced.';

  @override
  String get leaderTitle => 'Leaderboard';

  @override
  String get leaderStudy => 'Study';

  @override
  String get leaderFocus => 'Focus';

  @override
  String get leaderWeek => 'This week';

  @override
  String get leaderMonth => 'This month';

  @override
  String get leaderStudyHint => 'Time on cards, listening and Listen & Type';

  @override
  String get leaderFocusHint => 'Minutes of finished focus sessions';

  @override
  String get leaderJoinTitle => 'Show your name on the leaderboard';

  @override
  String get leaderJoinBody =>
      'Everyone will see your name, picture and study time. You can leave any time.';

  @override
  String get leaderJoin => 'Join';

  @override
  String get leaderLeave => 'Leave the leaderboard';

  @override
  String get leaderNeedName => 'Set your name in Profile first to join.';

  @override
  String get leaderSignIn =>
      'Sign in from Profile to see the leaderboard and compare with others.';

  @override
  String get leaderEmpty => 'No one is on the board yet. Be the first!';

  @override
  String get leaderYou => 'You';

  @override
  String leaderRank(int rank) {
    return '#$rank';
  }

  @override
  String get leaderNotRanked => 'Not ranked';

  @override
  String get leaderFailed => 'Couldn\'t load the leaderboard. Try again.';

  @override
  String get leaderAnonymous => 'Learner';

  @override
  String get leaderOpenFocus => 'Focus leaderboard';

  @override
  String get leaderOpenStudy => 'Study leaderboard';

  @override
  String get leaderOpenHint => 'See who worked hardest this week';

  @override
  String get leaderCircle => 'Leaderboard';

  @override
  String get homeWhatToLearn => 'Not sure what to learn today?';

  @override
  String get homeAskAi => 'Let AI suggest for you';

  @override
  String get coachScanTitle => 'AI is looking at your day of study';

  @override
  String get coachScanReady => 'Here\'s what I suggest';

  @override
  String coachScanDue(int n) {
    return '$n words waiting for review';
  }

  @override
  String get coachScanNoDue => 'No words due for review';

  @override
  String get coachScanReviewed => 'You\'ve reviewed words today';

  @override
  String get coachScanListened => 'You\'ve listened today';

  @override
  String get coachScanNotListened => 'No listening yet today';

  @override
  String get coachScanJournal => 'Today\'s journal is written';

  @override
  String get coachScanNoJournal => 'Today\'s journal isn\'t written yet';

  @override
  String coachScanStreak(int n) {
    return 'A $n-day streak';
  }

  @override
  String get coachScanNoStreak => 'No streak yet';

  @override
  String get vocabGamesTitle => 'Word games';

  @override
  String get vocabGamesTagline => 'Play, and remember words longer';

  @override
  String get vocabGamesPromo => 'Spell and pick words to remember them';

  @override
  String gameBest(int n) {
    return 'Best $n';
  }

  @override
  String get gameSetupFlow => 'Pick words to spell';

  @override
  String get flowNoWords =>
      'No word to spell here: a word needs at least 2 letters or syllables.';

  @override
  String get gameAgain => 'Play again';

  @override
  String get dictationRecordedCaps => 'REAL VOICES';

  @override
  String get dictationRecordedHint =>
      'Conversations, news, test practice… Each lesson downloads when you open it.';

  @override
  String get dictationRecordedLoading => 'Loading the lessons…';

  @override
  String dictationLessonCount(int n) {
    return '$n lessons';
  }

  @override
  String dictationSentenceCount(int n) {
    return '$n sentences';
  }

  @override
  String get dictationAllLevels => 'All';

  @override
  String dictationAudioDownloading(int percent) {
    return 'Downloading audio… $percent%';
  }

  @override
  String get dictationAudioFailed =>
      'Couldn\'t download this lesson\'s audio. Check your connection and try again.';

  @override
  String get dictationStorage => 'Downloaded audio';

  @override
  String get dictationStorageTitle => 'Delete downloaded audio?';

  @override
  String dictationStorageText(String size) {
    return 'Downloaded audio uses $size. A lesson downloads it again when opened.';
  }

  @override
  String get dictationStorageDelete => 'Delete';

  @override
  String get dictationCourseConversations => 'Everyday conversations';

  @override
  String get dictationCourseStories => 'Short stories';

  @override
  String get dictationCourseKids => 'Stories for kids';

  @override
  String get dictationCourseNumbers => 'Numbers and letters';

  @override
  String get dictationCourseSpelling => 'Spelling names';

  @override
  String get dictationCourseNews => 'News';

  @override
  String get dictationCourseMedical => 'Medical English (OET)';

  @override
  String get dictationCourseYoutube => 'YouTube videos';

  @override
  String get listenTabListen => 'Listening';

  @override
  String get listenTabIntro =>
      'Listen to whole podcast episodes and videos for the gist.';

  @override
  String get dictationContinueCaps => 'CONTINUE';

  @override
  String get dictationSentencesCaps => 'SHORT SENTENCES · DEVICE VOICE';

  @override
  String get dictationSentencesHint =>
      'Dictionary example sentences read by the device, by level or topic.';

  @override
  String get zoomLetters => 'Letter size';

  @override
  String get deckGeneratingTitle => 'Making your deck';

  @override
  String deckGeneratingBody(int n) {
    return 'Picking $n words for you…';
  }

  @override
  String get deckGeneratingPlay => 'Waiting? Play tic-tac-toe';

  @override
  String get deckReadyBanner => 'Your deck is ready!';

  @override
  String get ticCaps => 'TIC-TAC-TOE';

  @override
  String get ticYourTurn => 'Your turn';

  @override
  String get ticBotTurn => 'Bot\'s turn';

  @override
  String get ticYouWin => 'You win! 🎉';

  @override
  String get ticBotWin => 'Bot wins! 🤖';

  @override
  String get ticDraw => 'Draw! 🤝';

  @override
  String get ticYou => 'You';

  @override
  String get ticBot => 'Bot';

  @override
  String get ticAgain => 'Play again';

  @override
  String get ticMedium => 'Medium';

  @override
  String get deckReviewTitle => 'Choose words';

  @override
  String get deckReviewCaps => 'WORD LIST';

  @override
  String deckReviewSelected(int n, int total) {
    return '$n/$total selected';
  }

  @override
  String get deckReviewAll => 'Select all';

  @override
  String get deckReviewNone => 'Clear all';

  @override
  String deckReviewAdd(int n) {
    return 'Add $n words';
  }

  @override
  String get deckCreateEmpty => 'Or start an empty deck and add words yourself';

  @override
  String get helpTips => 'Good to know';

  @override
  String get flowTipRotate => 'Turn the phone sideways for larger letters';

  @override
  String get flowTipZoom =>
      'Drag the ruler under the letters to make them larger or smaller';

  @override
  String get flowTipHint => 'Tap Hint to see the first letter';

  @override
  String get choiceHowToTitle => 'How to play Choose the word';

  @override
  String get choiceGoalBody =>
      'See the Vietnamese meaning and pick its word among four.';

  @override
  String get choicePointsTitle => 'Points';

  @override
  String get choicePointsBody =>
      '10 points a right answer, more when quick. Three in a row ×1.5, five ×2.';

  @override
  String get choiceReviewTitle => 'Review';

  @override
  String get choiceReviewBody =>
      'A due word you pick right counts as its review.';

  @override
  String get choiceTipTimer => 'Turn on the timer: 10 seconds a question';

  @override
  String get choiceTipHint => 'Hint (−5) shows an example with a gap';

  @override
  String get choiceTipMissed => 'After a round, replay the words you missed';

  @override
  String get helpTryIt => 'Tap an answer';

  @override
  String get journalReviewReady => 'Your entry has been checked!';

  @override
  String get dictationAudioReady => 'The lesson is ready!';

  @override
  String get readAloudStart => 'Read aloud';

  @override
  String get readAloudStop => 'Stop';

  @override
  String get readAloudListening => 'Listening… tap stop when you finish';

  @override
  String get readAloudPerfect => 'Every word came through!';

  @override
  String get readAloudAgain => 'Read again';

  @override
  String get readAloudCompare => 'Hear the original, then you';

  @override
  String get readAloudNothing =>
      'Nothing was heard. Try reading louder, closer to the microphone.';

  @override
  String get readAloudFailed => 'Recording couldn\'t start. Try again.';

  @override
  String get readAloudInterrupted =>
      'The recording was cut off. Read it again.';

  @override
  String get readAloudDenied =>
      'hifive needs the microphone and speech recognition to check your pronunciation. You can allow them in Settings.';

  @override
  String get readAloudSettings => 'Open Settings';

  @override
  String readAloudScore(int n) {
    return '$n% heard right';
  }

  @override
  String get shadowTitle => 'Shadowing';

  @override
  String get shadowAlong => 'Along';

  @override
  String get shadowAfter => 'Just after';

  @override
  String get shadowAlongHint =>
      'Tap the mic: the sentence plays and you speak along with it';

  @override
  String get shadowAfterHint =>
      'Hear the sentence, then tap the mic and say it the same way';

  @override
  String get shadowUnsupported =>
      'Listen and repeat each sentence; scoring isn\'t on this phone yet';

  @override
  String shadowPace(int n) {
    return 'Pace $n% of the original';
  }

  @override
  String shadowLag(String s) {
    return '$s s behind';
  }

  @override
  String get speakTitle => '4-3-2 speaking';

  @override
  String get speakIntro =>
      'Talk about one topic three times: 4 minutes, then 3, then 2. The same ideas in less time each round, so you speak more fluently.';

  @override
  String get speakSoon => 'Speaking topics for this language are coming soon.';

  @override
  String get speakPickTopic => 'Pick a topic';

  @override
  String get speakUnsupported =>
      'This phone can\'t record and recognise speech yet, so 4-3-2 isn\'t available here.';

  @override
  String get speakIdeas => 'Ideas';

  @override
  String get speakPrep =>
      'Read the ideas and think about what you will say. When ready, start round 1 and keep talking until time is up.';

  @override
  String get speakFinishEarly => 'Finish early';

  @override
  String get speakListening => 'Listening… keep talking until time is up';

  @override
  String get speakNextHint =>
      'Next round: say the same things in less time, with fewer pauses.';

  @override
  String get speakWpm => 'words/min';

  @override
  String get speakPauses => 'pauses';

  @override
  String get speakFillers => 'fillers';

  @override
  String get speakDone => 'All three rounds done!';

  @override
  String get speakAskAi => 'Get AI feedback';

  @override
  String get speakAgain => 'Practise this topic again';

  @override
  String get speakFluency => 'Fluency';

  @override
  String get speakVocabulary => 'Vocabulary';

  @override
  String get speakGrammar => 'Grammar';

  @override
  String get speakErrLimit =>
      'You\'ve used today\'s feedback. Come back tomorrow.';

  @override
  String get speakErrLength => 'Too little was said to give feedback.';

  @override
  String get speakErrUnauthorized => 'Sign in again to get feedback.';

  @override
  String get speakErrUnavailable =>
      'Feedback isn\'t available right now. Try again later.';

  @override
  String speakMinutes(int n) {
    return '$n min';
  }

  @override
  String speakStartRound(int n, int minutes) {
    return 'Start round $n · $minutes min';
  }

  @override
  String speakRoundDone(int n) {
    return 'Round $n done!';
  }

  @override
  String speakPlayRound(int n) {
    return 'Hear round $n';
  }

  @override
  String get combineTitle => 'Sentence combining';

  @override
  String get combineCard => 'Join short sentences into one better sentence';

  @override
  String get combineIntro =>
      'Join the short sentences into one that keeps every idea. Each set practises a pattern: and/but/so, because, although, who/which… Many answers are right; AI checks yours.';

  @override
  String get combineSoon =>
      'Sentence combining for this language is coming soon.';

  @override
  String get combineAsk => 'Join into one sentence:';

  @override
  String get combineHint => 'Write the combined sentence…';

  @override
  String get combineOffline =>
      'AI can\'t check it right now. Compare with the model answers.';

  @override
  String get combineLimit =>
      'Today\'s AI checks are used up. Compare with the model answers.';

  @override
  String get combineBetter => 'Corrected';

  @override
  String get combineOthers => 'Other good ways';

  @override
  String combinePattern(String words) {
    return 'Practise: $words';
  }

  @override
  String combineRight(int n) {
    return 'Right! $n%';
  }

  @override
  String combineScore(int n) {
    return '$n%';
  }

  @override
  String get readingTitle => 'SQ3R reading';

  @override
  String get readingIntro =>
      'Read to remember in five steps: survey, ask your own questions, read, close the text and summarise from memory, then review after 1, 3, 7… days.';

  @override
  String get readingCoursesCaps => 'Pick a text';

  @override
  String get readingNoTexts =>
      'No texts on this phone yet. Connect to download them.';

  @override
  String get sq3rSurvey => 'Survey';

  @override
  String get sq3rQuestion => 'Question';

  @override
  String get sq3rRead => 'Read';

  @override
  String get sq3rRecite => 'Recite';

  @override
  String get sq3rReview => 'Review';

  @override
  String get readingSurveyTip =>
      'Survey: the title, the length, the opening lines. Guess what it is about before reading.';

  @override
  String get readingOpening => 'Opening lines';

  @override
  String get readingNextQuestion => 'Next: ask questions';

  @override
  String get readingQuestionTip =>
      'Write 1–3 questions you want the text to answer. Reading with a purpose helps you remember.';

  @override
  String get readingNextRead => 'Next: read';

  @override
  String get readingReadTip =>
      'Read carefully and look for the answers. Tap a word to look it up and save it.';

  @override
  String get readingNextRecite => 'Done, close the text';

  @override
  String get readingReciteTip =>
      'Without looking: summarise what you remember and answer your questions. AI compares it with the text.';

  @override
  String get readingReviewTip =>
      'Review: without opening the text, write what you still remember of it.';

  @override
  String get readingSummaryHint => 'Summarise in your own words…';

  @override
  String get readingErrLength => 'Write a little more for AI to compare.';

  @override
  String get readingErrLimit =>
      'Today\'s AI checks are used up. Compare with the text below.';

  @override
  String get readingErrOffline =>
      'AI can\'t check it right now. Compare with the text below.';

  @override
  String get readingCoverage => 'Main points recalled';

  @override
  String get readingAccuracy => 'Accuracy';

  @override
  String get readingMissed => 'Main points missed';

  @override
  String get readingMistakes => 'Remembered wrongly';

  @override
  String get readingAnswers => 'What the text says to your questions';

  @override
  String get readingCompare => 'The text';

  @override
  String get readingDone => 'Done';

  @override
  String get readingYourQuestions => 'Your questions';

  @override
  String readingDueCaps(int n) {
    return 'Review today ($n)';
  }

  @override
  String readingTextCount(int n) {
    return '$n texts';
  }

  @override
  String readingMinutes(int n) {
    return '$n min read';
  }

  @override
  String readingParagraphs(int n) {
    return '$n paragraphs';
  }

  @override
  String readingNextReview(String date) {
    return 'Review on $date';
  }

  @override
  String get recallTitle => 'Recall the word';

  @override
  String get recallBody =>
      'See the Vietnamese meaning and type the word: harder than flipping, so it sticks better.';

  @override
  String get recallAsk => 'Which word means';

  @override
  String get recallTypeHint => 'Type the word…';

  @override
  String get recallHint => 'Hint';

  @override
  String get recallGiveUp => 'I don\'t know';

  @override
  String get recallRight => 'Correct!';

  @override
  String get recallWrong => 'The word is';

  @override
  String get recallSpeak => 'Hear the word';

  @override
  String get recallEmpty =>
      'No learned words to recall yet. Learn a few with the flip cards first.';

  @override
  String get recallPractice =>
      'No words are due today: this is extra practice on words coming due, and it leaves their schedule alone.';

  @override
  String recallDone(int right, int total) {
    return 'Recalled $right of $total';
  }

  @override
  String get practiceListenTag => 'LISTENING';

  @override
  String get practiceListenTitle => 'Listening';

  @override
  String get practiceListenBlurb =>
      'Podcasts, videos and sentence-by-sentence dictation with real voices.';

  @override
  String get practiceShadowTag => 'PRONUNCIATION';

  @override
  String get practiceShadowTitle => 'Shadowing';

  @override
  String get practiceShadowBlurb =>
      'Hear a native voice and speak along, scored word by word, with pace and lag.';

  @override
  String get practiceTalkTag => 'SPEAKING';

  @override
  String get practiceTalkTitle => 'Speaking';

  @override
  String get practiceTalkBlurb =>
      'The 4-3-2 technique: one topic, three rounds of 4, 3 and 2 minutes, with AI feedback.';

  @override
  String get practiceReadTag => 'READING';

  @override
  String get practiceReadTitle => 'Reading';

  @override
  String get practiceReadBlurb =>
      'Stories, news and TED-Ed with SQ3R: read, summarise from memory, review.';

  @override
  String get practiceCombineTag => 'WRITING';

  @override
  String get practiceCombineTitle => 'Combining';

  @override
  String get practiceCombineBlurb =>
      'Join short sentences into one better sentence, each checked by AI.';

  @override
  String get shadowingIntro =>
      'Pick a recorded course: for each sentence, hear the native voice, then speak along.';

  @override
  String get scanTranslate => 'Translate sentence';

  @override
  String get scanTranslateLimit =>
      'You\'ve used today\'s sentence translations.';

  @override
  String get scanTranslateSignIn => 'Sign in to translate sentences.';

  @override
  String get scanTranslateFailed =>
      'Couldn\'t translate this sentence. Try again later.';
}
