// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appLanguageTitle => 'Ngôn ngữ ứng dụng';

  @override
  String get appLanguageSystem => 'Theo ngôn ngữ máy';

  @override
  String get appLanguageHint =>
      'Áp dụng cho chữ trong ứng dụng. Nội dung bài học vẫn giữ nguyên.';

  @override
  String get comingSoon => 'Sắp ra mắt';

  @override
  String get loading => 'Đang tải...';

  @override
  String get loadFailedTitle => 'Không tải được nội dung';

  @override
  String get loadFailedSubtitle => 'Kiểm tra kết nối mạng rồi thử lại.';

  @override
  String get retry => 'Thử lại';

  @override
  String get emptyTitle => 'Chưa có nội dung';

  @override
  String get emptySubtitle => 'Hãy thử danh mục khác hoặc làm mới.';

  @override
  String get leave => 'Thoát';

  @override
  String get stay => 'Ở lại';

  @override
  String get close => 'Đóng';

  @override
  String get back => 'Quay lại';

  @override
  String get exitGame => 'Thoát game';

  @override
  String get vietnamFlag => 'Cờ Việt Nam';

  @override
  String get greetingNight => 'Chúc ngủ ngon,';

  @override
  String get greetingMorning => 'Chào buổi sáng,';

  @override
  String get greetingAfternoon => 'Chào buổi chiều,';

  @override
  String get greetingEvening => 'Chào buổi tối,';

  @override
  String get coachTitle => 'HIFIVE CÙNG BẠN';

  @override
  String coachReview(int n, int m) {
    return 'Có $n từ đang chờ bạn ôn. Chỉ khoảng $m phút là xong thôi!';
  }

  @override
  String coachReviewEvening(int n, int m) {
    return 'Trước khi hết ngày, ôn nốt $n từ nhé? Khoảng $m phút thôi.';
  }

  @override
  String coachNewWords(int n) {
    return 'Hôm nay mình học từ mới cùng nhau nhé? Có $n từ đang chờ bạn.';
  }

  @override
  String get coachListen =>
      'Hôm nay bạn chưa luyện nghe. Nghe một đoạn ngắn cho tai quen nhé!';

  @override
  String get coachJournal =>
      'Viết vài câu nhật ký hôm nay đi, mình sẽ chấm giúp bạn.';

  @override
  String get coachJournalEvening =>
      'Một ngày sắp qua rồi. Kể cho mình nghe hôm nay của bạn bằng vài câu nhé?';

  @override
  String get coachCheckJournal =>
      'Bạn viết nhật ký rồi nè! Để mình chấm xem có gì cần sửa nhé.';

  @override
  String coachKeepStreak(int n) {
    return 'Chuỗi $n ngày của bạn sắp mất! Ôn vài từ là giữ được ngay.';
  }

  @override
  String get coachAllDone =>
      'Tuyệt vời! Hôm nay bạn đã học đủ từ vựng, nghe và nhật ký rồi.';

  @override
  String get coachRest => 'Muộn rồi, nghỉ ngơi thôi. Mai mình học tiếp nhé!';

  @override
  String coachActionReview(int n) {
    return 'Ôn $n từ';
  }

  @override
  String get coachActionLearn => 'Học từ mới';

  @override
  String get coachActionListen => 'Luyện nghe';

  @override
  String get coachActionJournal => 'Viết nhật ký';

  @override
  String get coachActionCheck => 'Chấm bài';

  @override
  String get coachActionStreak => 'Giữ chuỗi ngay';

  @override
  String get coachLater => 'Để sau';

  @override
  String get coachTaskVocab => 'Từ vựng';

  @override
  String get coachTaskListen => 'Nghe';

  @override
  String get coachTaskJournal => 'Nhật ký';

  @override
  String get homeModesTitle => 'Chế độ học tập';

  @override
  String get homeModesSubtitle =>
      'Nghe, nói, đọc, viết và phát âm, có AI nhận xét.';

  @override
  String get homeSuggestTitle => 'Hifive đề xuất';

  @override
  String get homeSuggestSubtitle =>
      'Các chủ đề được chọn lọc để giúp bạn học nhanh hơn.';

  @override
  String get topicSurprise => 'Làm tôi bất ngờ';

  @override
  String get topicTravel => 'Du lịch';

  @override
  String get topicBusiness => 'Kinh doanh';

  @override
  String get topicFood => 'Ẩm thực';

  @override
  String get topicShopping => 'Mua sắm';

  @override
  String get topicHealth => 'Sức khỏe';

  @override
  String get topicSocial => 'Xã hội';

  @override
  String get topicLife => 'Đời sống';

  @override
  String get topicEntertainment => 'Giải trí';

  @override
  String get home101Body =>
      'Tất cả những gì bạn cần biết về Hifive và cách ứng dụng giúp bạn học tập hiệu quả.';

  @override
  String get openFlashcards => 'Mở Flashcard';

  @override
  String get flashPromoTitle => 'VOCABULARY\nFLASHCARD';

  @override
  String get flashPromoBody =>
      'Lưu từ mới, ôn tập theo\nSRS và theo dõi tiến bộ mỗi\nngày.';

  @override
  String get sampleResilientMeaning => 'Kiên cường';

  @override
  String get sampleAcquireMeaning => 'Tiếp thu';

  @override
  String get tryNow => 'Thử ngay';

  @override
  String get flowTagline => 'Xếp chữ cái thành từ vựng';

  @override
  String get modeGrammarBlurb => 'Sửa lỗi nhanh với các câu ngắn.';

  @override
  String get modeWritingBlurb => 'Rèn luyện dịch và viết các\nđoạn văn.';

  @override
  String get modeChatBlurb => 'Mô phỏng đa dạng các\ntình huống.';

  @override
  String get explore => 'KHÁM PHÁ';

  @override
  String get modeWritingTitle => 'Đoạn văn';

  @override
  String get modeGrammarTitle => 'Sửa câu';

  @override
  String get modeChatTitle => 'Hội thoại';

  @override
  String get modeWritingCategory => 'LUYỆN VIẾT';

  @override
  String get modeGrammarCategory => 'NGỮ PHÁP';

  @override
  String get modeChatCategory => 'GIAO TIẾP';

  @override
  String get modeWritingHeadline => 'Viết nên';

  @override
  String get modeGrammarHeadline => 'Hoàn thiện';

  @override
  String get modeChatHeadline => 'Thực hành';

  @override
  String get modeWritingAccent => 'câu chuyện';

  @override
  String get modeGrammarAccent => 'ngữ pháp';

  @override
  String get modeChatAccent => 'giao tiếp';

  @override
  String get modeWritingAction => 'Bắt đầu';

  @override
  String get modeGrammarAction => 'Sửa nhanh';

  @override
  String get modeChatAction => 'Bắt đầu chat';

  @override
  String get menuInsight => 'Insight';

  @override
  String get menuPlus => 'Nâng cấp Hifive Plus';

  @override
  String get menuFlashcards => 'Học flashcard';

  @override
  String get menuStreak => 'Chuỗi của tôi';

  @override
  String get menuGame => 'Trò chơi từ vựng';

  @override
  String get streakLabel => 'Chuỗi:';

  @override
  String streakDays(int count) {
    return '$count ngày';
  }

  @override
  String get menu => 'Menu';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileStudying => 'Đang học';

  @override
  String get profileGeneral => 'Cài đặt chung';

  @override
  String get profileEdit => 'Chỉnh sửa hồ sơ';

  @override
  String get profileLessonSettings => 'Cài đặt bài học';

  @override
  String get profileVoice => 'Giọng đọc';

  @override
  String get profileAppearance => 'Giao diện';

  @override
  String get profileNotifications => 'Thông báo';

  @override
  String get profileSubscription => 'Gói đăng ký';

  @override
  String get profileRedeem => 'Nhập mã ưu đãi';

  @override
  String get profileInvite => 'Mời bạn bè';

  @override
  String get profileRate => 'Đánh giá ứng dụng';

  @override
  String get profileOther => 'Khác';

  @override
  String get profileFeedback => 'Gửi phản hồi';

  @override
  String get profileTerms => 'Điều khoản dịch vụ';

  @override
  String get profilePrivacy => 'Chính sách quyền riêng tư';

  @override
  String get notSignedIn => 'Bạn chưa đăng nhập.';

  @override
  String get signOutTitle => 'Đăng xuất?';

  @override
  String get signOutSynced =>
      'Dữ liệu học đã được lưu vào tài khoản và sẽ bị xoá khỏi máy này.';

  @override
  String get signOutLocal => 'Dữ liệu học trên máy này vẫn được giữ lại.';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get cancel => 'Huỷ';

  @override
  String get syncUnfinishedTitle => 'Chưa đồng bộ xong';

  @override
  String get syncUnfinishedBody =>
      'Một số thay đổi chưa được lưu vào tài khoản và sẽ bị mất. Vẫn đăng xuất?';

  @override
  String get signOutAnyway => 'Vẫn đăng xuất';

  @override
  String get cannotOpenHere => 'Thiết bị này chưa mở được mục này.';

  @override
  String get planFree => 'Free';

  @override
  String get trialLine1 => 'Nâng cấp để có giới hạn cao hơn';

  @override
  String get trialLine2 => 'Truy cập sớm các tính năng mới';

  @override
  String get trialLine3 => 'Mở khóa toàn bộ sức mạnh AI';

  @override
  String get trialTitle => 'Dùng thử Hifive Plus';

  @override
  String get upgrade => 'Upgrade';

  @override
  String get footerMotto => 'Học một chút mỗi ngày';

  @override
  String get footerCredit => 'Develop and Design by Anz in VietNam';

  @override
  String get redeemOffer => 'Redeem Offer';

  @override
  String get redeemCodeHint => 'Code';

  @override
  String get redeemLocalNote =>
      'Bản cục bộ không kết nối App Store hoặc đổi mã.';

  @override
  String get continueAction => 'Continue';

  @override
  String get optionalHint => 'Optional';

  @override
  String get send => 'Send';

  @override
  String get reviewLocalNote => 'Bản cục bộ không gửi đánh giá đi đâu cả.';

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
  String get saveChanges => 'Lưu thay đổi';

  @override
  String get displayName => 'Tên hiển thị';

  @override
  String get emailAddress => 'Địa chỉ Email';

  @override
  String get noEmail => 'Tài khoản không có email';

  @override
  String get signedInWith => 'Kết nối qua';

  @override
  String get notSignedInShort => 'Chưa đăng nhập';

  @override
  String get connected => 'Đã kết nối';

  @override
  String get dangerZone => 'Vùng nguy hiểm';

  @override
  String get deleteAccount => 'Xóa tài khoản';

  @override
  String get deleteAccountBody => 'Xóa vĩnh viễn tất cả dữ liệu của bạn';

  @override
  String get countryUS => 'United States';

  @override
  String get countryUK => 'United Kingdom';

  @override
  String get countryAU => 'Australia';

  @override
  String get voiceHowTo => 'Cách cài đặt giọng đọc';

  @override
  String get voiceEngineBody =>
      'Hifive sử dụng công nghệ Neural Audio của Apple để mang lại trải nghiệm nghe tự nhiên và sống động nhất.';

  @override
  String get voiceModels => 'Voice Models';

  @override
  String get voiceNormal => 'Normal';

  @override
  String get voiceStep1Title => 'Mở Cài đặt (Settings)';

  @override
  String get voiceStep1Body =>
      'Truy cập ứng dụng Cài đặt trên màn hình chính của iPhone.';

  @override
  String get voiceStep2Title => 'Vào Trợ năng (Accessibility)';

  @override
  String get voiceStep2Body =>
      'Tìm và chọn mục Trợ năng trong danh sách\ncài đặt.';

  @override
  String get voiceStep3Title => 'Mở Nội dung được đọc';

  @override
  String get voiceStep3Body =>
      'Chọn \'Đọc & Nói\' (Read & Speak) -> \'Giọng nói\' (Voices).';

  @override
  String get voiceStep4Title => 'Tải giọng Premium hoặc Enhanced';

  @override
  String get voiceStep4Body =>
      'Chọn \'Tiếng Anh\' (English) -> Chọn 1 giọng (ví dụ: Ava, Tom) -> Tải về bản \'Cao cấp\' (Premium) hoặc \'Nâng cao\' (Enhanced).';

  @override
  String get voiceHelpIntro =>
      'Để có trải nghiệm nghe tốt nhất, hãy tải về các gói giọng đọc Neural chất lượng cao từ Apple trên chính Iphone của bạn.';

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
  String get pushNotifications => 'Thông báo đẩy';

  @override
  String get notEnabledInSettings => 'Chưa bật trong Cài đặt';

  @override
  String get cannotOpenSettings => 'Không mở được Cài đặt.';

  @override
  String get settingsAction => 'Cài đặt';

  @override
  String get smartReminders => 'Lịch nhắc thông minh';

  @override
  String get smartRemindersBody =>
      'hifive tính trước từ nào sắp quên. Đến giờ nhắc, nếu có từ cần ôn bạn sẽ biết số từ và thời gian ôn ước tính; hôm nào không có, hifive gợi ý học vài từ mới.';

  @override
  String get lessonSettingsTitle => 'Lesson Settings';

  @override
  String get inputColor => 'Màu ô nhập';

  @override
  String get hintSettings => 'Cài đặt gợi ý';

  @override
  String get alwaysShowHints => 'Luôn hiển thị gợi ý';

  @override
  String get showHintsWithoutTap => 'Hiển thị từ gợi ý mà\nkhông cần chạm';

  @override
  String get typeTranslation => 'Nhập bản dịch của bạn...';

  @override
  String get chooseLevel => 'Chọn cấp độ';

  @override
  String get confirm => 'Xác nhận';

  @override
  String get cefrBody =>
      'Khung tham chiếu ngôn ngữ chung châu Âu (CEFR) chia trình độ thành 6 cấp, từ người mới bắt đầu đến thành thạo.';

  @override
  String get levelAiNote =>
      'AI sẽ tạo ra các bài viết dựa theo trình độ của bạn, hãy chọn mức độ phù hợp nhất.';

  @override
  String get yourLevel => 'Trình độ của bạn';

  @override
  String get noCourses => 'Chưa có khoá học';

  @override
  String get comeBackLater => 'Hãy quay lại sau.';

  @override
  String get studyLanguage => 'Ngôn ngữ học';

  @override
  String get chooseStudyLanguage => 'Chọn ngôn ngữ học';

  @override
  String get studyLanguageBody =>
      'Hifive hiện hỗ trợ lên tới 4 ngôn ngữ và sẽ mở rộng thêm trong tương lai.';

  @override
  String get languagesSection => 'Ngôn ngữ';

  @override
  String get currentLevel => 'TRÌNH ĐỘ HIỆN TẠI';

  @override
  String get languageSoonTag => 'Coming soon';

  @override
  String get continueWithApple => 'Tiếp tục với Apple';

  @override
  String get continueWithGoogle => 'Tiếp tục với Google';

  @override
  String introPage(int index, int count) {
    return 'Giới thiệu $index trên $count';
  }

  @override
  String get agreePrefix => 'Khi tiếp tục, bạn đồng ý với ';

  @override
  String get agreeTerms => 'Điều khoản';

  @override
  String get agreeAnd => ' và ';

  @override
  String get agreeSuffix => '';

  @override
  String get cannotOpenTerms => 'Không mở được điều khoản dịch vụ.';

  @override
  String get loadingYourData => 'Đang tải dữ liệu của bạn';

  @override
  String get loadingYourDataDetail =>
      'Lấy tiến độ từ tài khoản về thiết bị này.';

  @override
  String get signingIn => 'Đang đăng nhập';

  @override
  String get authWrongCredentials => 'Email hoặc mật khẩu không đúng.';

  @override
  String get authEmailInUse => 'Email này đã có tài khoản. Hãy đăng nhập.';

  @override
  String get authWeakPassword => 'Mật khẩu cần ít nhất 6 ký tự.';

  @override
  String get authInvalidEmail => 'Email không hợp lệ.';

  @override
  String get authTooManyRequests =>
      'Bạn thử quá nhiều lần. Vui lòng đợi một lát.';

  @override
  String get authNetwork => 'Không có kết nối mạng. Vui lòng thử lại.';

  @override
  String get authUnavailable => 'Cách đăng nhập này chưa được bật.';

  @override
  String get authUnknown => 'Không đăng nhập được. Vui lòng thử lại.';

  @override
  String get sceneWritingTitle => 'Viết thật nhiều,\nsửa từng câu';

  @override
  String get sceneWritingBody =>
      'Viết bằng ngôn ngữ bạn học, nhận góp ý ngay cho từng câu.';

  @override
  String get sceneChatTitle => 'Trò chuyện\nkhông sợ sai';

  @override
  String get sceneChatBody =>
      'Luyện hội thoại theo tình huống, lỗi được chỉ ra nhẹ nhàng.';

  @override
  String get sceneWordsTitle => 'Nhớ từ mới\nlâu hơn';

  @override
  String get sceneWordsBody => 'Bộ thẻ nhắc bạn ôn lại đúng lúc sắp quên.';

  @override
  String get demoSourceLanguage => 'TIẾNG VIỆT';

  @override
  String get demoSourceSentence => 'Cuối tuần này mình đi biển nhé!';

  @override
  String get demoYouWrote => 'BẠN VIẾT';

  @override
  String get demoNatural => 'Tự nhiên · 96';

  @override
  String get demoPastTense => 'Quá khứ: go → went';

  @override
  String get demoRememberMeaning => 'ghi nhớ';

  @override
  String get rateHard => 'Khó';

  @override
  String get rateOkay => 'Ổn';

  @override
  String get rateEasy => 'Dễ';

  @override
  String reviewInDays(int count) {
    return 'Ôn lại sau $count ngày';
  }

  @override
  String preparingSavingProfile(String name) {
    return 'Đang lưu hồ sơ của $name';
  }

  @override
  String preparingChoosingLessons(String level) {
    return 'Chọn bài học trình độ $level';
  }

  @override
  String get preparingSorting => 'Sắp xếp theo mục tiêu của bạn';

  @override
  String get preparingDetail => 'Chỉ một chút nữa thôi.';

  @override
  String get finish => 'Hoàn tất';

  @override
  String get continueStep => 'Tiếp tục';

  @override
  String stepOf(int step, int count) {
    return 'Bước $step trên $count';
  }

  @override
  String get nameStepTitle => 'Chào bạn!';

  @override
  String get nameStepAccent => 'Bạn tên là gì?';

  @override
  String get nameStepBody =>
      'Hifive sẽ gọi bạn bằng tên này. Bạn có thể đổi trong Hồ sơ.';

  @override
  String get yourName => 'Tên của bạn';

  @override
  String get levelLineA1 => 'Biết vài từ và câu chào hỏi.';

  @override
  String get levelLineA2 => 'Viết được câu đơn giản về bản thân.';

  @override
  String get levelLineB1 => 'Viết được đoạn ngắn về chủ đề quen thuộc.';

  @override
  String get levelLineB2 => 'Nêu quan điểm khá tự nhiên, có lập luận.';

  @override
  String get levelLineC1 => 'Viết mạch lạc cho học tập và công việc.';

  @override
  String get levelLineC2 => 'Gần như người bản ngữ.';

  @override
  String get levelStepTitle => 'Trình độ hiện tại';

  @override
  String get levelStepAccent => 'của bạn là gì?';

  @override
  String get levelStepBody =>
      'Bài học bắt đầu từ mức này. Chưa chắc thì chọn thấp hơn một bậc.';

  @override
  String get goalDaily => 'Giao tiếp';

  @override
  String get goalDailyBody => 'Trò chuyện hằng ngày';

  @override
  String get goalTravel => 'Du lịch';

  @override
  String get goalTravelBody => 'Hỏi đường, gọi món';

  @override
  String get goalWork => 'Công việc';

  @override
  String get goalWorkBody => 'Email, họp, thuyết trình';

  @override
  String get goalExam => 'Thi chứng chỉ';

  @override
  String get goalExamBody => 'IELTS, TOEIC, TOEFL';

  @override
  String get goalStudy => 'Du học';

  @override
  String get goalStudyBody => 'Bài giảng, bài luận';

  @override
  String get goalWriting => 'Viết tốt hơn';

  @override
  String get goalWritingBody => 'Câu rõ ý, ít lỗi';

  @override
  String get goalMedia => 'Phim và nhạc';

  @override
  String get goalMediaBody => 'Hiểu không cần phụ đề';

  @override
  String get goalFamily => 'Cùng gia đình';

  @override
  String get goalFamilyBody => 'Học cùng con, người thân';

  @override
  String get goalStepTitle => 'Bạn học';

  @override
  String get goalStepAccent => 'để làm gì?';

  @override
  String goalPickUpTo(int max) {
    return 'Chọn tối đa $max mục tiêu.';
  }

  @override
  String goalPicked(int count, int max) {
    return 'Đã chọn $count/$max mục tiêu.';
  }

  @override
  String get welcomeStepTitle => 'Chào mừng';

  @override
  String get welcomeStepAccent => 'đến với Hifive';

  @override
  String get welcomeStepBody =>
      'Học ngoại ngữ bằng cách viết, nói và ôn từ mỗi ngày. Mỗi lượt ôn và mỗi phiên tập trung trồng thêm cây trong vườn của bạn.';

  @override
  String get practiceWriting => 'Viết đoạn văn';

  @override
  String get practiceWritingBody =>
      'Dịch và viết lại từng câu theo chủ đề bạn thích.';

  @override
  String get practiceGrammar => 'Sửa câu';

  @override
  String get practiceGrammarBody => 'Câu ngắn, sửa nhanh, hiểu vì sao sai.';

  @override
  String get practiceChat => 'Hội thoại';

  @override
  String get practiceChatBody => 'Đóng vai trong những tình huống thật.';

  @override
  String get practiceCards => 'Thẻ từ vựng';

  @override
  String get practiceCardsBody => 'Lưu từ mới, ôn đúng lúc sắp quên.';

  @override
  String get practiceGarden => 'Vườn và tập trung';

  @override
  String get practiceGardenBody => 'Ôn từ và hẹn giờ tập trung để trồng cây.';

  @override
  String get gardenStepTitle => 'Ôn từ mỗi ngày,';

  @override
  String get gardenStepAccent => 'vườn xanh dần';

  @override
  String get gardenStepBody =>
      'Mỗi từ mới hoặc đến hạn bạn ôn là một giọt nước, tối đa 5 giọt mỗi ngày. Tưới đủ 3 ngày là một cây mọc trong vườn.';

  @override
  String get gardenDemoCaps => 'CÂY HỌC ĐANG LỚN';

  @override
  String gardenDemoSpecies(String species) {
    return '$species · Đổi';
  }

  @override
  String gardenDemoDay(int n) {
    return 'Ngày $n';
  }

  @override
  String get gardenDemoNextDay => 'Đủ 5 giọt hôm nay · sang ngày mới';

  @override
  String gardenDemoPlanted(String species) {
    return 'Một cây $species đã mọc trong vườn';
  }

  @override
  String get gardenDemoCollection =>
      '30 loài cây từ Việt Nam và khắp nơi, mở khoá dần khi bạn học đều.';

  @override
  String get focusStepTitle => 'Đặt máy xuống,';

  @override
  String get focusStepAccent => 'cây lớn dần';

  @override
  String get focusStepBody =>
      'Hẹn giờ khi học, viết hay làm việc. Cây lớn theo thời gian bạn tập trung, và héo nếu bạn rời Hifive quá 30 giây.';

  @override
  String get focusDemoTry => 'Bắt đầu thử';

  @override
  String get focusDemoLeave => 'Thử rời ứng dụng';

  @override
  String get focusDemoReturn => 'Quay lại Hifive';

  @override
  String focusDemoWarnBody(int seconds) {
    return 'Quay lại Hifive trong $seconds giây để giữ cây.';
  }

  @override
  String get focusDemoAgain => 'Thử lại';

  @override
  String get focusFactShieldTitle => 'Tự chặn ứng dụng khác';

  @override
  String get focusFactShieldBody =>
      'Bấm Bắt đầu là các ứng dụng gây xao nhãng bị chặn đến hết phiên.';

  @override
  String get focusFactLockTitle => 'Khoá màn hình vẫn tính';

  @override
  String get focusFactLockBody => 'Chỉ mở ứng dụng khác mới làm cây héo.';

  @override
  String get preparingSeeding => 'Gieo hạt cho cây học đầu tiên';

  @override
  String get tapForNextWay => 'Chạm để xem cách học tiếp theo';

  @override
  String get cardsStepTitle => 'Lưu từ mới mọi lúc,';

  @override
  String get cardsStepAccent => 'ôn đúng lúc sắp quên';

  @override
  String get cardsStepBody =>
      'Lưu từ ngay khi học và ôn lại bằng bộ thẻ. Chạm vào thẻ để lật, rồi cho Hifive biết bạn đã nhớ chưa.';

  @override
  String get posAdjective => 'TÍNH TỪ';

  @override
  String get posNoun => 'DANH TỪ';

  @override
  String get posVerb => 'ĐỘNG TỪ';

  @override
  String get meaningCurious => 'tò mò';

  @override
  String get meaningJourney => 'chuyến đi';

  @override
  String get meaningImprove => 'cải thiện';

  @override
  String get meaningBrave => 'dũng cảm';

  @override
  String get reviewTomorrow => 'Ôn lại vào ngày mai';

  @override
  String get tapToFlip => 'Chạm để lật';

  @override
  String get tapToFlipCaps => 'CHẠM ĐỂ LẬT';

  @override
  String listenTo(String word) {
    return 'Nghe \"$word\"';
  }

  @override
  String get notRemembered => 'Chưa nhớ';

  @override
  String get remembered => 'Đã nhớ';

  @override
  String get demoWriteTitle => 'Viết một câu,';

  @override
  String get demoWriteAccent => 'nhận góp ý ngay';

  @override
  String get demoWriteBody =>
      'Hifive chấm từng câu bạn viết và chỉ cách nói tự nhiên hơn. Thử chấm câu dưới đây.';

  @override
  String get demoTranslateToEnglish => 'DỊCH SANG TIẾNG ANH';

  @override
  String get demoWriteSource => 'Tôi đã sống ở Đà Nẵng ba năm.';

  @override
  String get scoreIt => 'Chấm điểm';

  @override
  String get scored => 'Đã chấm';

  @override
  String get scoring => 'Đang chấm';

  @override
  String get scoringEllipsis => 'Đang chấm...';

  @override
  String get almostRight => 'Gần đúng';

  @override
  String get correctSentenceCaps => 'CÂU ĐÚNG';

  @override
  String get explanationCaps => 'GIẢI THÍCH';

  @override
  String get demoWriteExplanation =>
      'Việc bắt đầu trong quá khứ và vẫn còn tiếp diễn nên dùng thì hiện tại hoàn thành.';

  @override
  String get demoGrammarTitle => 'Sửa lỗi ngữ pháp';

  @override
  String get demoGrammarAccent => 'trong từng câu';

  @override
  String get demoGrammarBody =>
      'Câu ngắn, giải thích rõ, để lỗi quen không lặp lại. Chọn từ đúng cho chỗ trống.';

  @override
  String get fillTheBlankCaps => 'ĐIỀN VÀO CHỖ TRỐNG';

  @override
  String get correctExclaim => 'Chính xác!';

  @override
  String get notQuiteTryAgain => 'Chưa đúng, thử lại nhé';

  @override
  String get demoGrammarRule =>
      'Chủ ngữ số ít (she) ở thì hiện tại đơn thì động từ thêm -s hoặc -es.';

  @override
  String get demoGrammarHint =>
      'Gợi ý: \"every day\" là thói quen, và chủ ngữ là \"she\".';

  @override
  String get demoChatPolite =>
      'Lịch sự hơn: \"Could I have a coffee, please?\"';

  @override
  String get demoChatTitle => 'Luyện nói';

  @override
  String get demoChatAccent => 'như ngoài đời';

  @override
  String get demoChatBody =>
      'Luyện nói theo tình huống thật. Chọn một câu để trả lời.';

  @override
  String get hint => 'Gợi ý';

  @override
  String get noDecks => 'Chưa có bộ thẻ';

  @override
  String get noDecksBody => 'Thêm bộ từ vựng đầu tiên của bạn.';

  @override
  String get addDeck => 'Thêm bộ thẻ';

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
  String get topicSuggestCaps => 'CHỦ ĐỀ CÓ SẴN';

  @override
  String get deckFromTopic => 'Từ điển theo chủ đề';

  @override
  String get topicPeople => 'Con người';

  @override
  String get topicFeelings => 'Cảm xúc';

  @override
  String get topicWork => 'Công việc';

  @override
  String get topicEducation => 'Giáo dục';

  @override
  String get topicPlaces => 'Địa điểm';

  @override
  String get topicHome => 'Nhà cửa';

  @override
  String get topicClothes => 'Quần áo';

  @override
  String get topicBody => 'Cơ thể';

  @override
  String get topicSports => 'Thể thao';

  @override
  String get topicArts => 'Nghệ thuật';

  @override
  String get topicAnimals => 'Động vật';

  @override
  String get topicNature => 'Thiên nhiên';

  @override
  String get topicScience => 'Khoa học';

  @override
  String get topicTechnology => 'Công nghệ';

  @override
  String get topicMoney => 'Tiền bạc';

  @override
  String get topicPolitics => 'Chính trị';

  @override
  String get topicLaw => 'Pháp luật';

  @override
  String get topicMilitary => 'Quân sự';

  @override
  String get topicReligion => 'Tôn giáo';

  @override
  String get topicLanguage => 'Ngôn ngữ';

  @override
  String get topicTime => 'Thời gian';

  @override
  String get topicNumbers => 'Con số';

  @override
  String get generateDeck => 'Tạo bằng AI';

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
  String get restartDeck => 'Học lại từ đầu';

  @override
  String get restartDeckTitle => 'Học lại từ đầu?';

  @override
  String get restartDeckBody => 'Đặt lại lịch ôn của bộ thẻ cục bộ này?';

  @override
  String get resetAction => 'Đặt lại';

  @override
  String get deckOptions => 'Tùy chọn bộ thẻ';

  @override
  String get reviewAll => 'Ôn tập tất cả';

  @override
  String reviewDue(int count) {
    return 'Ôn tập ($count)';
  }

  @override
  String get searchCards => 'Tìm kiếm thẻ';

  @override
  String get searchWordsHint => 'Tìm kiếm từ vựng...';

  @override
  String get cancelEn => 'Cancel';

  @override
  String get statNew => 'Mới';

  @override
  String get statLearning => 'Đang học';

  @override
  String get statReview => 'Ôn tập';

  @override
  String get deckProgress => 'Deck Progress';

  @override
  String cardsCount(int count) {
    return '$count cards';
  }

  @override
  String get pillNew => 'MỚI';

  @override
  String get pillLearning => 'ĐANG HỌC';

  @override
  String get pillReview => 'ÔN TẬP';

  @override
  String pronounceWord(String word) {
    return 'Phát âm $word';
  }

  @override
  String get pronounce => 'Phát âm';

  @override
  String get example => 'Ví dụ';

  @override
  String get excellent => 'Xuất sắc!';

  @override
  String get masteredMost => 'Bạn đã nắm vững hầu hết các thẻ!';

  @override
  String get seen => 'Đã xem';

  @override
  String get known => 'Thuộc';

  @override
  String get relearn => 'Học lại';

  @override
  String get rateAgain => 'Học lại';

  @override
  String get rateHardCard => 'Khó';

  @override
  String get rateGood => 'Tốt';

  @override
  String get rateEasyCard => 'Dễ';

  @override
  String get closeReview => 'Đóng ôn tập';

  @override
  String get reviewOptions => 'Tùy chọn ôn tập';

  @override
  String get smartLearning => 'Cơ chế học thông minh';

  @override
  String get swipeToRate => 'Vuốt thẻ bài để đánh giá mức độ ghi nhớ của bạn';

  @override
  String get gotItStart => 'Đã hiểu, bắt đầu học';

  @override
  String get autoPlay => 'Tự động phát';

  @override
  String get cardColor => 'Màu thẻ';

  @override
  String get guide => 'Hướng dẫn';

  @override
  String get colorful => 'Màu sắc';

  @override
  String get monochrome => 'Đơn sắc';

  @override
  String get gameHowToTitle => 'Cách chơi Flow Letter';

  @override
  String get gameGoal => 'Mục tiêu';

  @override
  String get gameGoalBody => 'Sắp xếp các chữ cái thành từ vựng đúng.';

  @override
  String get gameMove => 'Cách di chuyển';

  @override
  String get gameMoveBody => 'Chạm vào một chữ, kéo tới chỗ đúng rồi thả tay.';

  @override
  String get gameDone => 'Hoàn thành';

  @override
  String get gameDoneBody => 'Đúng từ sẽ tự động chuyển sang từ tiếp theo.';

  @override
  String get tapToSee => 'Nhấn để xem';

  @override
  String get chooseDeck => 'Chọn bộ từ vựng';

  @override
  String wordsCount(int count) {
    return '$count từ';
  }

  @override
  String get flowGuideLabel => 'Hướng dẫn Flow Letter';

  @override
  String get rotateForBetter => 'Trải nghiệm tốt hơn khi xoay điện thoại';

  @override
  String get levelOne => 'Level 1';

  @override
  String bestScore(int score) {
    return 'Best $score';
  }

  @override
  String totalXp(int xp) {
    return 'XP tổng: $xp';
  }

  @override
  String get comboZero => 'Combo x0';

  @override
  String gamesPlayed(int count) {
    return 'Lần chơi: $count';
  }

  @override
  String get startFirstSession => 'Bắt đầu session đầu tiên';

  @override
  String continueTitle(String title) {
    return 'Tiếp tục $title';
  }

  @override
  String get play => 'Chơi';

  @override
  String get difficulty => 'Độ khó';

  @override
  String get rotate => 'Xoay';

  @override
  String get difficultyEasy => 'Dễ';

  @override
  String get difficultyMedium => 'Vừa';

  @override
  String get difficultyHard => 'Khó';

  @override
  String get sound => 'Âm thanh';

  @override
  String get hapticFeedback => 'Rung phản hồi';

  @override
  String get resumeLater => 'Bạn có thể tiếp tục từ trang Flow Letter.';

  @override
  String get progressLost => 'Tiến độ chơi hiện tại sẽ bị mất.';

  @override
  String get exitGameTitle => 'Thoát game?';

  @override
  String levelCaps(int level) {
    return 'LEVEL $level';
  }

  @override
  String get swipeToSeeLetters => '← Vuốt ngang để xem các chữ →';

  @override
  String get arrangeLetters => 'Sắp xếp các chữ cái';

  @override
  String firstLetter(String letter) {
    return 'Chữ đầu tiên: $letter';
  }

  @override
  String get skip => 'Bỏ qua';

  @override
  String get completed => 'Hoàn thành!';

  @override
  String get points => 'Điểm';

  @override
  String get accuracy => 'Accuracy';

  @override
  String get combo => 'Combo';

  @override
  String get hintStat => 'Hint';

  @override
  String levelNumber(int level) {
    return 'Level $level';
  }

  @override
  String get backHome => 'Về trang chủ';

  @override
  String get daysCaps => 'DAYS';

  @override
  String monthSummary(int count, String month, int yearCount) {
    return 'Bạn đã hoàn thành $count buổi tập trong $month, và $yearCount buổi trong năm nay.';
  }

  @override
  String get mistakesPrefix => 'Bạn đã mắc';

  @override
  String mistakesCount(int count) {
    return '$count lỗi ngữ pháp';
  }

  @override
  String get mistakesMiddle => 'trong tháng này, chủ yếu là';

  @override
  String get mistakesTopic => 'từ vựng';

  @override
  String get seeSuggestions => 'Xem gợi ý cải thiện';

  @override
  String get suggestionsTitle => 'Gợi ý cải thiện';

  @override
  String get madeByAi => 'Tạo bởi AI';

  @override
  String get madeByAiBody =>
      'Phần thống kê và gợi ý cải thiện được AI tổng hợp từ các buổi học trong tháng của bạn. Nội dung có thể chưa chính xác hoàn toàn; hãy dùng như lời khuyên tham khảo.';

  @override
  String get weekdaysMonFirst => 'Mon,Tue,Wed,Thu,Fri,Sat,Sun';

  @override
  String get weekdaysSunFirst => 'CN,T2,T3,T4,T5,T6,T7';

  @override
  String get thisWeekActivity => 'Hoạt động tuần này';

  @override
  String get withHifive => 'Cùng Hifive';

  @override
  String get withPrefix => 'Bạn đã ở cùng';

  @override
  String get withMiddle => 'được';

  @override
  String withDays(int days) {
    return '$days ngày. ';
  }

  @override
  String get thanksForJourney => 'Cảm ơn bạn đã đồng hành!';

  @override
  String monthYearShort(int month, int year) {
    return 'Tháng $month, $year';
  }

  @override
  String get currentStreak => 'Streak hiện tại';

  @override
  String updatedToday(String time) {
    return 'Cập nhật lúc $time hôm nay';
  }

  @override
  String get unitWords => 'TỪ';

  @override
  String get vocabularyLearned => 'Từ vựng học';

  @override
  String get unitHours => 'GIỜ';

  @override
  String get studyTime => 'Thời lượng';

  @override
  String get unitSessions => 'BUỔI';

  @override
  String get sessionsDone => 'Buổi hoàn thành';

  @override
  String get noMistakesMonth =>
      'Bạn chưa có lỗi ngữ pháp nào trong tháng này. Tuyệt vời!';

  @override
  String get makingSuggestions => 'Đang tạo gợi ý...';

  @override
  String get suggestionsFailed => 'Không tạo được gợi ý';

  @override
  String get aiServiceDown => 'Dịch vụ AI đang gặp sự cố. Vui lòng thử lại.';

  @override
  String get streakTitle => 'Chuỗi Streak';

  @override
  String get onFire => 'ON FIRE';

  @override
  String get daysInARow => 'ngày liên tiếp';

  @override
  String get startStreakToday => 'Bắt đầu chuỗi học tập ngay hôm nay!';

  @override
  String get keepHabit => 'Tiếp tục duy trì thói quen tuyệt vời này!';

  @override
  String get previousMonth => 'Tháng trước';

  @override
  String get nextMonth => 'Tháng sau';

  @override
  String studiedDays(int count) {
    return 'Đã học $count ngày';
  }

  @override
  String get currentCaps => 'HIỆN TẠI';

  @override
  String get longestCaps => 'DÀI NHẤT';

  @override
  String get sectionParagraph => 'Đoạn văn';

  @override
  String get sectionSentence => 'Câu';

  @override
  String get sectionChat => 'Hội thoại';

  @override
  String get clearAll => 'Xóa tất cả';

  @override
  String get clearHistoryTitle => 'Xóa lịch sử cục bộ?';

  @override
  String get clearHistoryBody =>
      'Chỉ xóa kết quả trên bản ứng dụng này. Hành động không thể hoàn tác.';

  @override
  String get noReviewsYet => 'Chưa có bài ôn tập';

  @override
  String get noResultsFound => 'Không tìm thấy kết quả';

  @override
  String get finishLessonToSave =>
      'Hoàn thành một bài học để lưu lại tiến bộ của bạn.';

  @override
  String get tryAnotherKeyword => 'Thử một từ khóa khác.';

  @override
  String get reviewSection => 'Ôn tập';

  @override
  String sessionsCount(int count) {
    return '$count sessions';
  }

  @override
  String get historyOptions => 'Tùy chọn lịch sử';

  @override
  String get searchHistoryHint => 'Tìm kiếm tiêu đề, mô tả...';

  @override
  String get closeSearch => 'Đóng tìm kiếm';

  @override
  String get seeMore => 'Xem thêm';

  @override
  String get helpTitle1 => 'Chế độ học tập';

  @override
  String get helpTitle2 => 'AI trong hifive';

  @override
  String get helpTitle3 => 'Bộ thẻ & từ điển';

  @override
  String get helpTitle4 => 'Thẻ lật & lặp lại ngắt quãng';

  @override
  String get helpTitle5 => 'Theo dõi tiến độ';

  @override
  String get helpTitle6 => 'Nhật ký & Ghép câu';

  @override
  String get helpTitle7 => 'Trò chơi từ vựng';

  @override
  String get helpBody1 =>
      'Mỗi thẻ trong Chế độ học tập trên Home là một phương pháp học đã được kiểm chứng, dành cho một khó khăn người học hay gặp.\n\nNăm thẻ\n\n• Luyện nghe: nghe hiểu podcast, video và Nghe – Chép từng câu để tai quen tiếng.\n• Nói theo: shadowing, nghe giọng bản xứ rồi nói theo để sửa phát âm và ngữ điệu.\n• Luyện nói: kỹ thuật 4-3-2, nói một chủ đề ba lần trong 4, 3 rồi 2 phút để nói trôi chảy hơn.\n• Đọc hiểu: phương pháp SQ3R, đọc có mục đích rồi tóm tắt bằng trí nhớ để nhớ lâu.\n• Ghép câu: nối các câu ngắn thành một câu hay hơn để câu viết phong phú hơn.\n\nTừ vựng\n\n• Từ vựng được ôn bằng lặp lại ngắt quãng, với thẻ lật và Nhớ lại từ. Xem bài Thẻ lật & lặp lại ngắt quãng.\n\nSắp ra mắt\n\n• Viết đoạn văn, Ngữ pháp và Hội thoại sẽ trở lại đây khi có nội dung thật.';

  @override
  String get helpBody2 =>
      'AI giúp bạn biết nên học gì tiếp và mình đang tiến bộ ra sao. Các tính năng AI cần đăng nhập, có mạng, và có số lượt mỗi ngày.\n\nGợi ý mỗi ngày\n\n• Bấm Để AI gợi ý cho bạn trên Home: hifive xem ngày học của bạn, gợi ý việc nên làm tiếp và đánh dấu ba việc trong ngày: từ vựng, nghe và nhật ký.\n\nAI nhận xét\n\n• Nhật ký: chấm điểm, chỉ lỗi kèm cách sửa và viết lại cho tự nhiên hơn, 3 lần mỗi ngày.\n• Luyện nói: chấm độ trôi chảy, từ vựng, ngữ pháp qua ba vòng nói và gợi ý cách nói hay hơn, 3 lần mỗi ngày.\n• Ghép câu: chấm câu bạn ghép và gợi ý cách khác, 30 lần mỗi ngày. Câu giống đáp án mẫu được chấm ngay trên máy.\n• Đọc hiểu: so bản tóm tắt với bài gốc, chỉ ra ý còn sót và chỗ nhớ sai, 10 lần mỗi ngày.\n\nTạo bộ thẻ\n\n• Tạo bằng AI: nhập một chủ đề, AI chọn từ, còn nghĩa lấy từ từ điển của hifive. Xem bài Bộ thẻ & từ điển.\n\nKhi hết lượt hoặc mất mạng\n\n• Bạn vẫn học tiếp được: Ghép câu hiện đáp án mẫu, Đọc hiểu hiện bài gốc để bạn tự so.';

  @override
  String get helpBody3 =>
      'Từ để học đến từ nhiều nơi, và mỗi từ chỉ có một trí nhớ dù nằm trong bao nhiêu bộ thẻ.\n\nTra từ\n\n• Gõ vào ô Tra từ trên Home để tra từ điển Anh – Việt của hifive. Từ điển nằm trên máy nên tra được cả khi không có mạng.\n• Mở một từ để xem nghĩa, giải thích, ví dụ và từ đồng nghĩa (khi đã đăng nhập), rồi lưu vào Từ đã lưu.\n• Quét chữ: chụp hoặc chọn một ảnh có chữ, chạm vào một từ để tra và lưu, hoặc bấm Dịch cả câu để xem cả câu bằng tiếng Việt.\n\nTạo bộ thẻ\n\n• Chọn một chủ đề gợi ý như Ẩm thực hay Du lịch: bộ thẻ được tạo ngay từ từ điển trên máy, theo trình độ của bạn.\n• Tạo bằng AI: nhập chủ đề bất kỳ, AI chọn từ phù hợp, nghĩa lấy từ từ điển.\n• Thêm từ bằng tay, sửa, xoá hoặc chia sẻ bộ thẻ với bạn bè.';

  @override
  String get helpBody4 =>
      'hifive dùng lặp lại ngắt quãng (thuật toán FSRS): mỗi từ quay lại đúng lúc bạn sắp quên.\n\nÔn hôm nay\n\n• Thẻ Ôn từ vựng trên Home gom các từ đến hạn và từ mới trong ngày. Số từ mới mỗi ngày đổi được trong Hồ sơ.\n• Chạm để lật thẻ xem nghĩa, bấm loa để nghe phát âm.\n• Chấm mức nhớ bằng nút hoặc vuốt: trái là Học lại, xuống là Khó, lên là Tốt, phải là Dễ. Dưới mỗi nút là lúc từ sẽ quay lại.\n• Từ hẹn từ một ngày trở lên sẽ đến hạn lúc 4 giờ sáng hôm đó.\n\nNhớ lại từ\n\n• Trong Trí nhớ từ vựng, Nhớ lại từ cho bạn xem nghĩa rồi gõ lại từ. Khó hơn lật thẻ nên nhớ sâu hơn; cần thì bấm Gợi ý để hiện từng chữ cái.\n\nNhắc ôn\n\n• Bật Nhắc ôn từ mỗi ngày để nhận thông báo vào giờ bạn chọn.\n• Từ vựng trên màn hình khoá: mỗi ngày mười từ hiện trên màn hình khoá, chạm vào để mở từ.';

  @override
  String get helpBody5 =>
      'Nhìn lại chặng đường đã đi giúp bạn giữ nhịp học.\n\n• Chuỗi của tôi: số ngày học liên tiếp và lịch những ngày đã học. Ôn từ, nghe một phút, đọc to, nói theo, luyện nói, ghép câu hay đọc hiểu đều được tính.\n• Insight: số từ đã học, thời gian học, phút nghe, số trò chơi và phút tập trung.\n• Trí nhớ từ vựng: số từ ở từng mức nhớ, lịch ôn bảy ngày tới và những từ khó.\n• Bảng xếp hạng: thời gian học và phút tập trung trong tuần hoặc tháng, trên toàn app hoặc trong nhóm, lớp của bạn.';

  @override
  String get helpBody6 =>
      'Viết mỗi ngày một chút là cách nhanh nhất để dùng được từ đã học.\n\nNhật ký\n\n• Menu → Nhật ký: mỗi ngày một trang, kèm gợi ý nên viết gì. Bài được lưu ngay khi bạn gõ, cả khi không có mạng.\n• Bấm Chấm bài để AI chấm điểm, chỉ lỗi kèm cách sửa và viết lại cho tự nhiên hơn.\n• Bật nhắc viết buổi tối nếu bạn muốn.\n\nGhép câu\n\n• Chế độ học tập → Ghép câu: nối hai, ba câu ngắn thành một câu bằng từ nối, mệnh đề quan hệ hay cụm phân từ.\n• Mỗi bộ ghi điểm cao nhất của bạn; làm lại bao nhiêu lần cũng được.';

  @override
  String get helpBody7 =>
      'Ôn từ nhẹ nhàng mà vẫn được tính vào trí nhớ.\n\n• Flow Letter: xếp các chữ cái bị xáo trộn thành từ đúng, dựa vào nghĩa.\n• Chọn từ: xem nghĩa tiếng Việt rồi chọn đúng từ trong bốn đáp án.\n• Với từ đã đến hạn ôn, câu trả lời được tính như một lần ôn. Từ chưa đến hạn chỉ là luyện thêm, lịch ôn không đổi.\n• Cần thì bấm Gợi ý: Flow Letter hiện chữ cái đầu, Chọn từ hiện câu ví dụ có chỗ trống.';

  @override
  String get privacyAiCoach => 'Huấn luyện viên AI';

  @override
  String get privacyAiCoachBody =>
      'Hifive đồng bộ dữ liệu học tập của bạn lên cơ sở dữ liệu riêng tư để bạn có thể truy cập từ mọi nơi. Khi bạn sử dụng Huấn luyện viên AI, hệ thống sẽ xử lý các yêu cầu một cách bảo mật để đưa ra gợi ý, hoàn toàn không chia sẻ hay lưu trữ dữ liệu này cho mục đích khác.';

  @override
  String get privacyCollectTitle => '1. Thông tin chúng tôi thu thập';

  @override
  String get privacyCollectBody =>
      'Chúng tôi thu thập thông tin để cung cấp dịch vụ tốt hơn cho tất cả người dùng. Bao gồm:\n• Dữ liệu cá nhân: Khi bạn đăng ký, chúng tôi có thể thu thập tên, địa chỉ email và ảnh đại diện của bạn.\n• Dữ liệu sử dụng: Chúng tôi thu thập thông tin về cách Dịch vụ được truy cập và sử dụng, chẳng hạn như loại thiết bị của bạn, phiên bản hệ điều hành và thời gian dành cho các trang.';

  @override
  String get privacyUseTitle => '2. Cách chúng tôi sử dụng thông tin của bạn';

  @override
  String get privacyUseBody =>
      'Chúng tôi sử dụng dữ liệu đã thu thập cho nhiều mục đích khác nhau:\n• Để cung cấp và duy trì Dịch vụ của chúng tôi\n• Để thông báo cho bạn về những thay đổi đối với Dịch vụ của chúng tôi\n• Để cho phép bạn tham gia vào các tính năng tương tác khi bạn chọn làm như vậy\n• Để cung cấp hỗ trợ khách hàng\n• Để thu thập phân tích hoặc thông tin có giá trị để chúng tôi có thể cải thiện Dịch vụ của mình';

  @override
  String get privacyKeepTitle => '3. Lưu giữ dữ liệu';

  @override
  String get privacyKeepBody =>
      'Hifive sẽ chỉ lưu giữ Dữ liệu cá nhân của bạn trong khoảng thời gian cần thiết cho các mục đích được nêu trong Chính sách quyền riêng tư này. Chúng tôi sẽ lưu giữ và sử dụng Dữ liệu cá nhân của bạn trong phạm vi cần thiết để tuân thủ các nghĩa vụ pháp lý của chúng tôi, giải quyết tranh chấp và thực thi các thỏa thuận và chính sách pháp lý của chúng tôi.';

  @override
  String get privacySecurityTitle => '4. Bảo mật dữ liệu của bạn';

  @override
  String get privacySecurityBody =>
      'Bảo mật dữ liệu của bạn rất quan trọng đối với chúng tôi, nhưng hãy nhớ rằng không có phương thức truyền qua Internet hoặc phương thức lưu trữ điện tử nào là an toàn 100%. Mặc dù chúng tôi cố gắng sử dụng các phương tiện thương mại có thể chấp nhận được để bảo vệ Dữ liệu cá nhân của bạn, chúng tôi không thể đảm bảo tính bảo mật tuyệt đối của nó.';

  @override
  String get privacyChildrenTitle => '5. Quyền riêng tư của trẻ em';

  @override
  String get privacyChildrenBody =>
      'Dịch vụ của chúng tôi không giải quyết bất kỳ ai dưới 13 tuổi. Chúng tôi không cố ý thu thập thông tin nhận dạng cá nhân từ bất kỳ ai dưới 13 tuổi. Nếu bạn là cha mẹ hoặc người giám hộ và bạn biết rằng Con bạn đã cung cấp cho chúng tôi Dữ liệu cá nhân, vui lòng liên hệ với chúng tôi.';

  @override
  String get privacyHeadline1 => 'Hiểu những gì bạn cần,';

  @override
  String get privacyHeadline2 => 'chứ không phải bạn là ai';

  @override
  String get privacyUpdated => 'Cập nhật lần cuối: 07/01/2026';

  @override
  String get privacyIntro =>
      'Quyền riêng tư của bạn là ưu tiên hàng đầu. Chúng tôi kinh doanh dựa trên sự ủng hộ (đăng ký) của bạn, không phải dữ liệu của bạn. Thông tin của bạn được lưu trữ an toàn trong cơ sở dữ liệu được mã hóa của chúng tôi. Chúng tôi tuyệt đối không chia sẻ dữ liệu cá nhân hay nội dung bạn sử dụng với AI cho bất kỳ bên thứ ba nào, và không sử dụng chúng để huấn luyện các mô hình AI công cộng.';

  @override
  String get done => 'Done';

  @override
  String get plusNoTransaction =>
      'Bản cục bộ này không có giao dịch hoặc đăng ký.';

  @override
  String get plusYearlyNote =>
      'Dùng thử miễn phí 7 ngày. Sau đó tự động gia hạn với giá 349.000đ/năm. Hủy bất cứ lúc nào.';

  @override
  String get plusMonthlyNote =>
      'Dùng thử miễn phí 3 ngày. Sau đó tự động gia hạn với giá 49.000đ/tháng. Hủy bất cứ lúc nào.';

  @override
  String get plusTitle => 'Nâng cấp Hifive+';

  @override
  String get plusYearlyCta => 'Dùng thử 7 ngày • sau đó 349.000đ/năm';

  @override
  String get plusMonthlyCta => 'Dùng thử 3 ngày • sau đó 49.000đ/tháng';

  @override
  String get planYearly => 'Hàng năm';

  @override
  String get planYearlyPerMonth => '₫29.083 / tháng';

  @override
  String get perYear => ' / năm';

  @override
  String get planYearlyTrial => '7 ngày miễn phí, sau\nđó 349.000đ';

  @override
  String get save40 => 'Giảm 40%';

  @override
  String get planMonthly => 'Hàng tháng';

  @override
  String get planMonthlyPerMonth => '₫49.000 / tháng';

  @override
  String get perMonth => ' / tháng';

  @override
  String get planMonthlyTrial => '3 ngày miễn phí, sau đó 49.000đ';

  @override
  String get priceYearly => '349.000đ';

  @override
  String get priceMonthly => '49.000đ';

  @override
  String get plusPerksTitle => 'Đặc quyền gói Hifive Plus';

  @override
  String get plusPerksBody =>
      'Mở khóa toàn bộ tính năng cao cấp để học ngoại ngữ hiệu quả hơn, nhanh hơn và thú vị hơn.';

  @override
  String get plusRenewalNote =>
      'Sau khi mua, bạn có thể quản lý và tắt tính năng tự động gia hạn trong cài đặt tài khoản iTunes & App Store của mình.';

  @override
  String get cannotOpenTermsPage => 'Không mở được trang điều khoản.';

  @override
  String get privacyShort => 'Quyền riêng tư';

  @override
  String get restore => 'Khôi phục';

  @override
  String get perkLimitsTitle => 'Hạn mức cao hơn';

  @override
  String get perkLimitsBody =>
      'Mức sử dụng AI cao hơn mỗi ngày so với gói Miễn phí. Học từ vựng, ngữ pháp và giao tiếp theo phong cách riêng của bạn.';

  @override
  String get perkDecksTitle => 'Kho Flashcard mở rộng';

  @override
  String get perkDecksBody =>
      'Tạo và quản lý bộ từ vựng với số lượng cực lớn. Học thông minh với flashcard được cá nhân hóa theo tiến độ của bạn.';

  @override
  String get perkChatTitle => 'Chat AI nhiều hơn';

  @override
  String get perkChatBody =>
      'Luyện tập hội thoại thực tế với mức sử dụng cao hơn. Nhận phản hồi chi tiết để cải thiện kỹ năng giao tiếp nhanh chóng.';

  @override
  String get perkInfiniteTitle => 'Chế độ Vô cực';

  @override
  String get perkInfiniteBody =>
      'Truy cập chế độ luyện câu nâng cao với độ khó tăng dần. Thử thách bản thân và đạt điểm số cao nhất.';

  @override
  String get perkEarlyTitle => 'Truy cập sớm các tính năng';

  @override
  String get perkEarlyBody =>
      'Trải nghiệm trước những tính năng mới nhất cùng các nội dung độc quyền.';

  @override
  String get perkLanguagesTitle => 'Tất cả ngôn ngữ';

  @override
  String get perkLanguagesBody =>
      'Mở khóa toàn bộ ngôn ngữ hỗ trợ. Học bất kỳ ngôn ngữ nào bạn muốn với cùng một tài khoản.';

  @override
  String get comingSoonLower => 'coming soon';

  @override
  String get heroSlide1Top => 'hifive';

  @override
  String get heroSlide1Bottom => 'plus';

  @override
  String get heroSlide1Body =>
      'Mở khóa toàn bộ tính năng AI cao cấp với mức sử dụng cao hơn.';

  @override
  String get heroSlide2Top => 'hạn mức';

  @override
  String get heroSlide2Bottom => 'cao hơn';

  @override
  String get heroSlide2Body =>
      'Mức sử dụng AI cao hơn so với gói Miễn phí. Tạo flashcard và học mọi chủ đề.';

  @override
  String get heroSlide3Top => 'chinh phục';

  @override
  String get heroSlide3Bottom => 'ngoại ngữ';

  @override
  String get heroSlide3Body =>
      'Sửa lỗi ngữ pháp và dịch thuật tức thì với AI, giúp bạn tự tin giao tiếp mọi lúc.';

  @override
  String get more => 'Thêm';

  @override
  String get accuracyLabel => 'Độ chính xác';

  @override
  String get timeLabel => 'Thời gian';

  @override
  String get correctAnswers => 'Câu đúng';

  @override
  String get originalTextCaps => 'VĂN BẢN GỐC';

  @override
  String get yourAnswerCaps => 'CÂU TRẢ LỜI CỦA BẠN';

  @override
  String get redoExercise => 'Làm lại bài tập';

  @override
  String get excellentEn => 'Excellent!';

  @override
  String get keepGoing => 'Tiếp tục cố gắng!';

  @override
  String get masteredLesson => 'You have mastered this lesson';

  @override
  String get everySessionStep => 'Mỗi buổi học là một bước tiến.';

  @override
  String get timeEn => 'Time';

  @override
  String get correctEn => 'Correct';

  @override
  String get newStreakStarted => 'Khởi động chuỗi mới!';

  @override
  String get greatStart =>
      'Một khởi đầu tuyệt vời. Hãy duy trì thói quen học tập mỗi ngày nhé!';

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
      'Có thể viết lại và hoàn thành các câu rất ngắn với từ vựng quen thuộc. Phù hợp để luyện mẫu câu cơ bản và diễn đạt ý đơn giản.';

  @override
  String get levelA2Body =>
      'Có thể viết và chỉnh sửa các câu đơn giản về chủ đề quen thuộc. Bắt đầu nối ý ngắn thành đoạn và giảm lỗi ngữ pháp cơ bản.';

  @override
  String get levelB1Body =>
      'Có thể viết đoạn văn rõ ý về chủ đề quen thuộc, diễn đạt trải nghiệm, kế hoạch và quan điểm ngắn. Phù hợp để luyện mở rộng câu và liên kết ý.';

  @override
  String get levelB2Body =>
      'Có thể viết câu và đoạn văn khá tự nhiên, có cấu trúc rõ ràng, diễn đạt quan điểm và lập luận chi tiết hơn. Phù hợp để luyện paraphrase và kiểm soát ngữ pháp tốt hơn.';

  @override
  String get levelC1Body =>
      'Có thể viết mạch lạc, linh hoạt theo nhiều mục đích học thuật, công việc và cá nhân. Có thể chọn từ ngữ và cấu trúc câu phù hợp với ngữ cảnh.';

  @override
  String get levelC2Body =>
      'Có thể viết chính xác, tinh tế và tự nhiên gần như người thành thạo. Có thể diễn đạt ý phức tạp rõ ràng và kiểm soát sắc thái ngôn ngữ tốt.';

  @override
  String get levelInfoTitle => 'Thông tin cấp độ';

  @override
  String get changeLevelInSettings =>
      'Bạn có thể thay đổi cấp độ trong Cài đặt';

  @override
  String get currentLabel => 'Hiện tại';

  @override
  String get noCategories => 'Chưa có danh mục';

  @override
  String get createModeCaps => 'CHẾ ĐỘ TẠO';

  @override
  String get categoriesCaps => 'DANH MỤC';

  @override
  String get yourTopicsCaps => 'CHỦ ĐỀ CỦA BẠN';

  @override
  String get relatedTopicsCaps => 'CHỦ ĐỀ LIÊN QUAN';

  @override
  String topicsCount(int count) {
    return '$count chủ đề';
  }

  @override
  String get noTopics => 'Chưa có chủ đề';

  @override
  String get noTopicsBody => 'Hãy thử danh mục khác hoặc tạo chủ đề bằng AI.';

  @override
  String get questionsShort => 'Qs';

  @override
  String get setsShort => 'Sets';

  @override
  String get lessonsTitle => 'Bài học';

  @override
  String get collectionCaps => 'BỘ SƯU TẬP';

  @override
  String get noLessons => 'Chưa có bài học';

  @override
  String get noLessonsBody => 'Chủ đề này chưa có bộ bài nào.';

  @override
  String get levelCapsLabel => 'CẤP ĐỘ';

  @override
  String get createScenarioQ => 'Tạo tình huống?';

  @override
  String get topicNotListed => 'Chủ đề không có trong danh sách?';

  @override
  String get roleplayAnything => 'Nhập vai mọi tình huống với AI';

  @override
  String get customGrammar => 'Tạo bài tập ngữ pháp tùy chỉnh';

  @override
  String get createCustom => 'Tạo tùy chỉnh';

  @override
  String get pronounceTooltip => 'Phát âm';

  @override
  String get saveWord => 'Lưu từ';

  @override
  String savedWord(String word) {
    return 'Đã lưu $word';
  }

  @override
  String get refresh => 'Làm mới';

  @override
  String get endlessMode => 'Chế độ Vô tận';

  @override
  String get endlessBody => 'Học tập không ngừng';

  @override
  String get leaveExerciseTitle => 'Thoát bài tập?';

  @override
  String get leaveExerciseBody =>
      'Bạn chưa hoàn thành bài tập. Tiến độ sẽ không được lưu nếu bạn thoát bây giờ.';

  @override
  String get aiHint => 'Gợi ý AI';

  @override
  String get analysingDraft => 'Đang phân tích bản nháp...';

  @override
  String get backgroundColor => 'Màu nền';

  @override
  String get lessonDictionary => 'Từ điển bài';

  @override
  String get doneVi => 'Xong';

  @override
  String get hideHints => 'Ẩn gợi ý';

  @override
  String get showHints => 'Hiển thị gợi ý';

  @override
  String get feedbackNoted => 'Đã ghi nhận đánh giá trong phiên học này';

  @override
  String get leaveExercise => 'Thoát bài tập';

  @override
  String get lessonOptions => 'Tùy chọn bài học';

  @override
  String get typeAnswer => 'Nhập câu trả lời...';

  @override
  String get previousSentence => 'Câu trước';

  @override
  String get hiddenHint => 'Gợi ý ẩn';

  @override
  String get like => 'Thích';

  @override
  String get dislike => 'Không thích';

  @override
  String get next => 'Chuyển tiếp';

  @override
  String sentencesList(String list) {
    return 'Câu $list';
  }

  @override
  String saveItem(String word) {
    return 'Lưu $word';
  }

  @override
  String get excellentShort => 'Xuất sắc';

  @override
  String get fixCaps => 'SỬA LỖI';

  @override
  String get tapWordToLookUp => 'Chạm từ để tra cứu';

  @override
  String get keyImprovementsCaps => 'KEY IMPROVEMENTS';

  @override
  String get tipsCaps => 'MẸO';

  @override
  String get tipKeepMeaning => 'Giữ đúng ý và thời gian của câu gốc.';

  @override
  String get tipSubjectVerb => 'Đối chiếu chủ ngữ và động từ.';

  @override
  String get tipTapReference => 'Chạm từ trong câu tham khảo để tra nghĩa.';

  @override
  String get seeAiAnalysisBody =>
      'Xem phân tích chi tiết từ AI cho câu trả lời của bạn.';

  @override
  String get seeAiAnalysis => 'Xem phân tích AI';

  @override
  String get editEn => 'Edit';

  @override
  String get editVi => 'Sửa';

  @override
  String get nextSentence => 'Câu tiếp theo';

  @override
  String get nextEn => 'Next';

  @override
  String get nextVi => 'Tiếp theo';

  @override
  String get helpful => 'Hữu ích';

  @override
  String get notHelpful => 'Chưa hữu ích';

  @override
  String get gradingFailed => 'Không chấm được câu trả lời';

  @override
  String get gradingFailedBody => 'Kết nối hoặc dịch vụ AI đang gặp sự cố.';

  @override
  String get grading => 'Đang chấm điểm...';

  @override
  String get fixCapsStar => '✦  SỬA LỖI';

  @override
  String get gradeCorrect => 'Chính xác';

  @override
  String get gradeNear => 'Gần đúng';

  @override
  String get gradeIncorrect => 'Chưa đúng';

  @override
  String get leaveChatTitle => 'Thoát hội thoại?';

  @override
  String get leaveChatBody =>
      'Bạn chưa hoàn thành hội thoại. Tiến độ của phiên này sẽ không được lưu nếu bạn thoát bây giờ.';

  @override
  String get leaveChat => 'Thoát hội thoại';

  @override
  String get freeChat => 'Trò chuyện Tự do';

  @override
  String get scriptMode => 'Chế độ Kịch bản';

  @override
  String toneLabel(String tone) {
    return 'Giọng: $tone';
  }

  @override
  String sayThis(String prompt) {
    return 'Hãy nói: $prompt';
  }

  @override
  String get answerFreelyEnglish => 'Trả lời tự do bằng tiếng Anh';

  @override
  String get sendAction => 'Gửi';

  @override
  String get listenToLine => 'Nghe câu này';

  @override
  String get hideTranslation => 'Ẩn bản dịch';

  @override
  String get showTranslation => 'Xem bản dịch';

  @override
  String hintWith(String answer) {
    return 'Gợi ý: $answer';
  }

  @override
  String get sendFailed => 'Không gửi được câu trả lời.';

  @override
  String get customCaps => 'TÙY CHỈNH';

  @override
  String get practiceFailed =>
      'Không tạo được bài luyện tập. Vui lòng thử lại.';

  @override
  String get noSuggestions => 'Chưa có gợi ý';

  @override
  String get describeOwnTopic => 'Hãy tự mô tả chủ đề bạn muốn luyện tập.';

  @override
  String get createOwnTopic => 'Tạo chủ đề độc đáo của riêng bạn.';

  @override
  String get createWithAiCaps => 'TẠO BẰNG AI';

  @override
  String get chooseTopicCaps => 'CHỌN CHỦ ĐỀ';

  @override
  String get describeTopicCaps => 'MÔ TẢ CHỦ ĐỀ';

  @override
  String get startPractice => 'Bắt đầu luyện tập';

  @override
  String get createScenario => 'Tạo tình huống';

  @override
  String get createSentences => 'Tạo Câu Luyện Tập';

  @override
  String get customTopicHint =>
      'VD: \'Phrasal Verbs với Get\', \'Câu hỏi phỏng vấn\'...';

  @override
  String get startPracticeCaps => 'Bắt Đầu Luyện Tập';

  @override
  String get settingsGuideTitle => 'Hướng dẫn Cài đặt';

  @override
  String get settingsGuideBody =>
      'Hiểu rõ các cài đặt giúp bạn tối ưu hóa việc luyện tập hội thoại.';

  @override
  String get learningModeCaps => 'CHẾ ĐỘ HỌC';

  @override
  String get freeChatBody =>
      'Hội thoại mở. AI thích ứng với câu trả lời của bạn. Phù hợp cho luyện tập nâng cao.';

  @override
  String get scriptModeBody =>
      'Tuân theo kịch bản cụ thể. Phù hợp cho người mới bắt đầu cần hướng dẫn rõ ràng.';

  @override
  String get tonePersonalityCaps => 'GIỌNG & TÍNH CÁCH';

  @override
  String get toneFormal => 'Trang trọng';

  @override
  String get toneFormalBody =>
      'Chuyên nghiệp và lịch sự. Phù hợp cho công việc và các tình huống trang trọng.';

  @override
  String get toneCasual => 'Thoải mái';

  @override
  String get toneCasualBody =>
      'Tự nhiên như trò chuyện với bạn bè, dùng nhiều cách nói đời thường.';

  @override
  String get toneFriendly => 'Thân thiện';

  @override
  String get toneFriendlyBody =>
      'Nhẹ nhàng, khích lệ và kiên nhẫn khi bạn cần thêm thời gian.';

  @override
  String get customizeLesson => 'Tùy chỉnh bài học';

  @override
  String get customizeLessonTitle => 'Tùy chỉnh Bài học';

  @override
  String get customizeLessonBody =>
      'Chuyển đổi giữa Trò chuyện Tự do và Kịch bản. Điều chỉnh độ khó, giọng và số câu hỏi.';

  @override
  String get closeTip => 'Đóng gợi ý';

  @override
  String get focusStart => 'Bắt đầu tập trung';

  @override
  String focusDoneYoung(int minutes) {
    return 'Phiên ngắn mọc một cây non. Tập trung từ $minutes phút để cây trưởng thành và nở hoa được.';
  }

  @override
  String get focusDoneAncient =>
      'Một cây cổ thụ hiếm! Hơn 90 phút tập trung làm cây toả sáng.';

  @override
  String get timerSizeYoung => 'Dưới 25 phút chỉ mọc cây non';

  @override
  String get timerSizeAncient => 'Từ 90 phút: cây cổ thụ hiếm';

  @override
  String get focusShieldDenied =>
      'Hãy cho phép quyền Thời gian sử dụng trong Cài đặt để chặn ứng dụng.';

  @override
  String get focusShieldOn => 'Đang chặn ứng dụng khác';

  @override
  String focusShieldFailed(String reason) {
    return 'Chưa chặn được ứng dụng khác: $reason';
  }

  @override
  String get focusChangeTree => 'Đổi cây';

  @override
  String focusMinutes(int count) {
    return '$count phút';
  }

  @override
  String get focusRunningHint =>
      'Đặt máy xuống. Cây lớn dần theo thời gian bạn tập trung.';

  @override
  String focusCancel(int seconds) {
    return 'Huỷ ($seconds)';
  }

  @override
  String get focusGiveUp => 'Bỏ cuộc';

  @override
  String get focusGiveUpTitle => 'Bỏ phiên này?';

  @override
  String get focusGiveUpBody =>
      'Cây của phiên này sẽ héo và nằm lại trong vườn.';

  @override
  String get focusKeepGoing => 'Tiếp tục';

  @override
  String focusDoneTitle(int count) {
    return 'Hoàn thành $count phút';
  }

  @override
  String focusDoneReview(int count) {
    return 'Nghỉ 5 phút. Ôn $count từ sắp quên để cây nở hoa?';
  }

  @override
  String get focusDoneRest => 'Nghỉ 5 phút rồi quay lại nhé.';

  @override
  String focusReviewWords(int count) {
    return 'Ôn $count từ';
  }

  @override
  String get focusRest => 'Nghỉ thôi';

  @override
  String get focusBloomed => 'Cây đã nở hoa';

  @override
  String get focusBreakDeck => 'Ôn trong giờ nghỉ';

  @override
  String get focusWitheredTitle => 'Không sao, thử lại nhé';

  @override
  String focusWitheredBody(int count) {
    return 'Cây này đã héo sau $count phút. Một mầm mới đang chờ bạn.';
  }

  @override
  String get focusReplant => 'Trồng lại';

  @override
  String get focusFinish => 'Xong';

  @override
  String get focusPickTree => 'Chọn cây';

  @override
  String get focusTagEnglish => 'Học tiếng Anh';

  @override
  String get focusTagWriting => 'Viết';

  @override
  String get focusTagWork => 'Làm việc';

  @override
  String get focusTagOther => 'Khác';

  @override
  String get speciesOak => 'Sồi';

  @override
  String get speciesPine => 'Thông';

  @override
  String get speciesSunflower => 'Hướng dương';

  @override
  String get speciesTulip => 'Tulip';

  @override
  String get speciesCherry => 'Anh đào';

  @override
  String get speciesApple => 'Táo';

  @override
  String get speciesOrange => 'Cam';

  @override
  String get speciesMaple => 'Phong đỏ';

  @override
  String get speciesBirch => 'Bạch dương';

  @override
  String get speciesGinkgo => 'Rẻ quạt';

  @override
  String get speciesWillow => 'Liễu';

  @override
  String get speciesLavender => 'Oải hương';

  @override
  String get speciesMushroom => 'Nấm';

  @override
  String get speciesCactus => 'Xương rồng';

  @override
  String get speciesBonsai => 'Bonsai';

  @override
  String get speciesBaobab => 'Bao báp';

  @override
  String get speciesWisteria => 'Tử đằng';

  @override
  String get speciesBamboo => 'Tre';

  @override
  String get speciesCoconut => 'Dừa';

  @override
  String get speciesBanana => 'Chuối';

  @override
  String get speciesPhuong => 'Phượng vĩ';

  @override
  String get speciesBang => 'Bàng';

  @override
  String get speciesMai => 'Hoa mai';

  @override
  String get speciesDao => 'Hoa đào';

  @override
  String get speciesLotus => 'Sen';

  @override
  String get speciesBanyan => 'Đa';

  @override
  String get speciesSnowpine => 'Thông tuyết';

  @override
  String get speciesGalaxy => 'Ngân hà';

  @override
  String get speciesOlive => 'Ô liu';

  @override
  String get speciesMugunghwa => 'Mộc cận';

  @override
  String get gardenGroupStart => 'Khởi đầu';

  @override
  String get gardenGroupMemory => 'Ghi nhớ';

  @override
  String get gardenGroupDiligence => 'Chuyên cần';

  @override
  String get gardenGroupFocus => 'Tập trung';

  @override
  String get gardenGroupSeason => 'Theo mùa';

  @override
  String get gardenGroupLegend => 'Huyền thoại';

  @override
  String get originVietnam => 'Việt Nam';

  @override
  String get originJapan => 'Nhật Bản';

  @override
  String get originKorea => 'Hàn Quốc';

  @override
  String get originChina => 'Trung Quốc';

  @override
  String get originIndia => 'Ấn Độ';

  @override
  String get originGermany => 'Đức';

  @override
  String get originEngland => 'Anh';

  @override
  String get originNetherlands => 'Hà Lan';

  @override
  String get originFrance => 'Pháp';

  @override
  String get originSpain => 'Tây Ban Nha';

  @override
  String get originGreece => 'Hy Lạp';

  @override
  String get originNorway => 'Na Uy';

  @override
  String get originFinland => 'Phần Lan';

  @override
  String get originRussia => 'Nga';

  @override
  String get originKazakhstan => 'Kazakhstan';

  @override
  String get originCanada => 'Canada';

  @override
  String get originUsa => 'Mỹ';

  @override
  String get originMexico => 'Mexico';

  @override
  String get originMadagascar => 'Madagascar';

  @override
  String get originLegend => 'Truyền thuyết';

  @override
  String get gardenTitle => 'Vườn của bạn';

  @override
  String get gardenDay => 'Ngày';

  @override
  String get gardenWeek => 'Tuần';

  @override
  String get gardenMonth => 'Tháng';

  @override
  String get gardenYear => 'Năm';

  @override
  String gardenCounts(int trees, int withered) {
    return '$trees cây · $withered cây héo';
  }

  @override
  String get gardenEmpty =>
      'Chưa có cây nào. Tập trung hoặc ôn từ để trồng cây đầu tiên.';

  @override
  String get gardenStudyDays => 'Ngày học';

  @override
  String gardenHoursMinutes(int hours, int minutes) {
    return '${hours}g ${minutes}p';
  }

  @override
  String get gardenCollection => 'Bộ sưu tập';

  @override
  String gardenUnlocked(int count, int total) {
    return 'Đã mở $count/$total loài';
  }

  @override
  String get gardenStartFocus => 'Bắt đầu tập trung';

  @override
  String get gardenSunLabel => 'Nắng · tập trung';

  @override
  String get gardenWaterLabel => 'Nước · lượt tưới';

  @override
  String get gardenSunWater =>
      'Nắng đến từ tập trung, nước từ ôn từ. Cây tập trung được tưới trong giờ nghỉ thì nở hoa; cây học có ngày tập trung từ 25 phút cũng nở hoa.';

  @override
  String gardenGrowingDays(int count, int total, int days, int totalDays) {
    return 'Cây học đang lớn · $count/$total giọt nước · $days/$totalDays ngày';
  }

  @override
  String get gardenGrowingDaysHint =>
      'Mỗi thẻ mới hoặc đến hạn bạn ôn là một giọt nước, tối đa 5 giọt mỗi ngày. Cây lớn khi được tưới vào 3 ngày khác nhau, đúng nhịp ôn cách quãng. Chạm để đổi loài.';

  @override
  String get gardenWilting =>
      'Cây học đang rũ vì 3 ngày chưa được tưới. Ôn vài từ để cây tươi lại.';

  @override
  String get gardenWeatherSunny => 'Trời nắng: không còn nhiều từ chờ ôn.';

  @override
  String gardenWeatherCloudy(int count) {
    return 'Trời âm u: $count từ đang chờ ôn. Ôn để vườn nắng lại.';
  }

  @override
  String get gardenWeatherRain => 'Vừa có mưa: bạn vừa tưới vườn.';

  @override
  String get gardenWeatherClearing => 'Mưa vừa tạnh: vườn đã được tưới.';

  @override
  String get gardenQuests => 'Nhiệm vụ tuần';

  @override
  String questFocus(int count, int goal) {
    return '$count/$goal phiên tập trung từ 25 phút';
  }

  @override
  String questStudy(int count, int goal) {
    return '$count/$goal ngày ôn từ';
  }

  @override
  String questBloom(int count, int goal) {
    return '$count/$goal cây nở hoa';
  }

  @override
  String questReward(int earned, int total) {
    return 'Xong cả 3 nhiệm vụ để nhận một đồ trang trí cho vườn · đã có $earned/$total';
  }

  @override
  String gardenSeeds(int count) {
    return '$count hạt giống · mỗi từ nhớ lâu là một hạt, gieo đủ hạt để mở loài mới';
  }

  @override
  String get unlockAlways => 'Có sẵn';

  @override
  String unlockStudyTrees(int n) {
    return 'Trồng $n cây học';
  }

  @override
  String unlockWordsKnown(int n) {
    return '$n hạt giống';
  }

  @override
  String unlockStreak(int n) {
    return 'Chuỗi $n ngày';
  }

  @override
  String unlockFocusHours(int n) {
    return 'Tập trung $n giờ';
  }

  @override
  String unlockFocusSessions(int n) {
    return '$n phiên từ 25 phút';
  }

  @override
  String unlockLongSession(int n) {
    return 'Một phiên $n phút';
  }

  @override
  String unlockReviews(int n) {
    return 'Ôn $n lượt';
  }

  @override
  String unlockStudyDays(int n) {
    return 'Học $n ngày';
  }

  @override
  String unlockBlooms(int n) {
    return 'Nở hoa $n lần';
  }

  @override
  String unlockEvenings(int n) {
    return 'Học $n buổi tối';
  }

  @override
  String unlockComeback(int n) {
    return '$n phiên từ 25 phút sau cây héo';
  }

  @override
  String unlockWeeks(int n) {
    return 'Học $n tuần liền';
  }

  @override
  String unlockMonth(int n) {
    return 'Học trong tháng $n';
  }

  @override
  String get focusWarnTitle => 'Cây của bạn sắp héo';

  @override
  String get focusWarnBody =>
      'Quay lại hifive trong vài giây để cây tiếp tục lớn.';

  @override
  String reviewWatered(int count) {
    return 'Cây học +$count lượt tưới';
  }

  @override
  String get homeGardenTitle => 'Vườn của bạn';

  @override
  String get homeGardenBody => 'Tập trung hoặc ôn từ để cây lớn';

  @override
  String get homeGardenOpen => 'Mở vườn';

  @override
  String get tagPickTitle => 'Nhãn việc';

  @override
  String get tagNew => 'Tạo nhãn';

  @override
  String get tagEditTitle => 'Sửa nhãn';

  @override
  String get tagNameHint => 'Tên nhãn, ví dụ Đọc sách';

  @override
  String get tagSave => 'Lưu';

  @override
  String get tagDelete => 'Xoá nhãn';

  @override
  String get tagDeleteTitle => 'Xoá nhãn này?';

  @override
  String get tagDeleteBody =>
      'Các phiên đã gắn nhãn này sẽ chuyển sang \"Khác\". Thời gian tập trung vẫn giữ nguyên.';

  @override
  String get gardenByTag => 'Theo nhãn';

  @override
  String get gardenByTagEmpty =>
      'Hoàn thành một phiên tập trung để xem thời gian theo từng nhãn.';

  @override
  String get gardenShare => 'Chia sẻ';

  @override
  String gardenShareText(int count) {
    return 'Khu vườn của mình trên hifive: $count cây từ việc học và tập trung.';
  }

  @override
  String get gardenShareFailed => 'Không mở được bảng chia sẻ.';

  @override
  String get timerTitle => 'Hẹn giờ';

  @override
  String get timerSubtitle => 'Đặt thời lượng rồi đếm ngược';

  @override
  String get stopwatchTitle => 'Bấm giờ';

  @override
  String get stopwatchSubtitle => 'Đếm lên từ 0, tối đa 180 phút';

  @override
  String get sessionTitleHint => 'Thêm tiêu đề phiên...';

  @override
  String get sessionTitleSheet => 'Tiêu đề phiên';

  @override
  String get focusStop => 'Dừng';

  @override
  String get focusStopShortTitle => 'Dừng khi chưa đủ 10 phút?';

  @override
  String get focusStopShortBody =>
      'Phiên bấm giờ dưới 10 phút sẽ không trồng cây.';

  @override
  String get helpTitle0 => 'Câu chuyện của hifive';

  @override
  String get helpBody0 =>
      'hifive giúp bạn học ngôn ngữ mỗi ngày như vun trồng một khu vườn: mỗi ngày một chút, rồi một ngày nhìn lại đã thấy cả một khu rừng.\n\nÝ nghĩa logo\n\n• Năm vạch bo tròn là năm ngón tay giơ lên cho một cú high five, lời chúc mừng sau mỗi buổi học.\n• Năm vạch cũng là sóng âm của giọng nói, vì học ngôn ngữ là để nói và hiểu nhau.\n• Năm màu là các cách học trong app: hội thoại (xanh ngọc), viết (xanh dương), màu chàm của hifive, ngữ pháp (tím) và AI (tím đậm).\n\nLời hứa của hifive\n\nMỗi từ bạn gặp ở bất cứ đâu trong hifive, từ thẻ ghi nhớ, trò chơi đến từ điển, đều được theo dõi cho đến khi bạn dùng được nó.';

  @override
  String get todayTitle => 'Ôn hôm nay';

  @override
  String todaySummary(int due, int fresh) {
    return '$due từ cần ôn · $fresh từ mới';
  }

  @override
  String get todayStart => 'Bắt đầu';

  @override
  String get todayAllDone => 'Hôm nay đã ôn xong';

  @override
  String get exShowMeaning => 'Xem nghĩa';

  @override
  String get exPlay => 'Nghe lại';

  @override
  String get newPerDayTitle => 'Từ mới mỗi ngày';

  @override
  String get newPerDayBody =>
      'Ôn tập không giới hạn. Khi còn nhiều từ cần ôn, app tự giảm từ mới.';

  @override
  String get memorySettings => 'Ghi nhớ từ vựng';

  @override
  String get reminderTitle => 'Nhắc ôn từ mỗi ngày';

  @override
  String reminderAt(String time) {
    return 'Lúc $time · ôn từ sắp quên, hoặc học từ mới';
  }

  @override
  String get reminderPickTime => 'Giờ nhắc';

  @override
  String get reminderDone => 'Xong';

  @override
  String get reminderDenied =>
      'hifive chưa được phép gửi thông báo. Bật trong Cài đặt → hifive → Thông báo.';

  @override
  String get pushAllowed => 'Đang bật';

  @override
  String get pushUnasked => 'Chưa cấp quyền cho hifive';

  @override
  String get pushAllow => 'Cho phép';

  @override
  String get reminderBlocked =>
      'Thông báo đang tắt trong Cài đặt nên lời nhắc chưa thể đến.';

  @override
  String reminderNoteTitle(int count) {
    return '$count từ sắp quên';
  }

  @override
  String reminderNoteBody(int minutes) {
    return 'Ôn khoảng $minutes phút để nhớ lâu hơn, và tưới cây học của bạn.';
  }

  @override
  String get reminderNudgeTitle => 'Học vài từ mới hôm nay nhé';

  @override
  String reminderNudgeBody(int count, int minutes) {
    return '$count từ mới, khoảng $minutes phút, và cây học của bạn được tưới.';
  }

  @override
  String get memoryTitle => 'Trí nhớ từ vựng';

  @override
  String memoryCardBody(int known, int total) {
    return '$known từ đã thuộc · $total từ đã gặp';
  }

  @override
  String get levelFresh => 'Mới';

  @override
  String get levelLearning => 'Đang học';

  @override
  String get levelRemembering => 'Đang nhớ';

  @override
  String get levelKnown => 'Thuộc';

  @override
  String get levelMastered => 'Thành thạo';

  @override
  String get memoryLevels => 'Từ theo mức độ';

  @override
  String get memoryLevelsNote =>
      'Thuộc: nhớ được ít nhất 3 tuần. Thành thạo: thuộc và đã tự gõ hoặc dùng đúng trong 60 ngày qua.';

  @override
  String get memoryRetention => 'Tỉ lệ nhớ';

  @override
  String memoryRetentionBody(int count) {
    return 'Trong $count lần ôn từ đã thuộc, 30 ngày qua. Mục tiêu khoảng 90%.';
  }

  @override
  String get memoryRetentionWait => 'Ôn thêm vài ngày để đo được tỉ lệ nhớ.';

  @override
  String get memoryForecast => 'Dự báo 7 ngày';

  @override
  String get memoryToday => 'Hôm nay';

  @override
  String get skillMeaning => 'Hiểu nghĩa';

  @override
  String get skillRecall => 'Nhớ ra từ';

  @override
  String get skillForm => 'Nghe và chính tả';

  @override
  String get skillUse => 'Dùng trong câu';

  @override
  String get memoryHard => 'Từ khó';

  @override
  String get memoryHardEmpty =>
      'Chưa có từ khó. Từ quên từ 4 lần trở lên sẽ hiện ở đây.';

  @override
  String get wordRecallNow => 'Khả năng nhớ lúc này';

  @override
  String get wordNextReview => 'Lần ôn tới';

  @override
  String get wordStability => 'Nhớ được khoảng';

  @override
  String wordDays(int count) {
    return '$count ngày';
  }

  @override
  String get wordLapses => 'Số lần quên';

  @override
  String get wordHistory => 'Các lần gặp';

  @override
  String get wordNoHistory => 'Chưa ôn lần nào.';

  @override
  String get wordNow => 'Bây giờ';

  @override
  String get todayEyebrow => 'HÔM NAY';

  @override
  String get todayHeadline => 'Ôn từ vựng';

  @override
  String todayDueChip(int count) {
    return '$count cần ôn';
  }

  @override
  String todayNewChip(int count) {
    return '$count từ mới';
  }

  @override
  String todayMinutes(int count) {
    return 'khoảng $count phút';
  }

  @override
  String get todayDoneBody => 'Quay lại ngày mai nhé';

  @override
  String get practiceTitle => 'Ôn bằng thẻ lật';

  @override
  String get practiceBody =>
      'Lật thẻ để xem nghĩa, rồi vuốt để chấm mức độ nhớ: Học lại, Khó, Tốt hoặc Dễ.';

  @override
  String get menuListen => 'Nghe';

  @override
  String get listenTitle => 'Luyện nghe';

  @override
  String get listenIntro =>
      'Nguồn nghe hifive chọn lọc theo trình độ. Gặp từ lạ thì lưu lại để ôn trong Ôn hôm nay.';

  @override
  String listenPlaylist(String channel) {
    return 'Playlist YouTube · $channel';
  }

  @override
  String get listenSaveWord => 'Lưu từ vừa nghe';

  @override
  String get listenWord => 'Từ hoặc cụm từ';

  @override
  String get listenMeaning => 'Nghĩa';

  @override
  String get listenSave => 'Lưu';

  @override
  String listenSaved(String word) {
    return 'Đã lưu \"$word\" vào Từ đã lưu';
  }

  @override
  String get listenTip =>
      'Mẹo: nghe một lần để hiểu ý chính, nghe lần hai và lưu những từ bạn muốn dùng được.';

  @override
  String listenEpisode(int n) {
    return 'Tập $n';
  }

  @override
  String get listenNowPlaying => 'Đang phát';

  @override
  String get listenEpisodes => 'Danh sách tập';

  @override
  String listenHeardCount(int done, int total) {
    return 'Đã nghe $done/$total';
  }

  @override
  String listenEpisodeCount(int n) {
    return '$n tập';
  }

  @override
  String listenAboutHours(int h) {
    return 'khoảng $h giờ';
  }

  @override
  String listenMinutesLeft(int m) {
    return 'còn $m phút';
  }

  @override
  String listenMinutes(int m) {
    return '$m phút';
  }

  @override
  String get listenResume => 'Nghe tiếp';

  @override
  String get listenToday => 'Hôm nay';

  @override
  String listenTodayBody(int m, int goal) {
    return 'Bạn đã nghe $m/$goal phút';
  }

  @override
  String get listenGoalDone => 'Đạt mục tiêu nghe hôm nay rồi!';

  @override
  String get listenTodayHint =>
      'Nghe mỗi ngày một chút để tai quen tiếng Anh. Một phút nghe cũng giữ chuỗi ngày học.';

  @override
  String get listenMinuteUnit => 'phút';

  @override
  String get listenSources => 'Nguồn nghe';

  @override
  String listenEpisodeDone(int n, String title) {
    return 'Xong tập $n! Tiếp theo: $title';
  }

  @override
  String get listenAllDone => 'Bạn đã nghe hết danh sách này!';

  @override
  String get listenBack => 'Lùi 5 giây';

  @override
  String get listenForward => 'Tới 5 giây';

  @override
  String get listenSpeed => 'Tốc độ phát';

  @override
  String get listenPlay => 'Phát';

  @override
  String get listenPause => 'Tạm dừng';

  @override
  String get shareDeck => 'Chia sẻ bộ thẻ';

  @override
  String get shareDeckBody =>
      'Bạn bè nhập mã này trong hifive, hoặc mở liên kết. Chỉ từ và nghĩa được chia sẻ, tiến độ học của bạn thì không.';

  @override
  String get shareDeckUpdated =>
      'Mỗi lần mở lại đây, bộ thẻ được chia sẻ cập nhật theo các từ mới nhất.';

  @override
  String get shareDeckSending => 'Đang tạo mã…';

  @override
  String get shareCopy => 'Sao chép';

  @override
  String get shareCopied => 'Đã sao chép';

  @override
  String get shareSend => 'Gửi cho bạn bè';

  @override
  String get shareStop => 'Ngừng chia sẻ';

  @override
  String get shareStopTitle => 'Ngừng chia sẻ bộ thẻ?';

  @override
  String get shareStopBody =>
      'Mã và liên kết sẽ không dùng được nữa. Ai đã thêm bộ thẻ vẫn giữ bản của họ.';

  @override
  String get shareStopped => 'Đã ngừng chia sẻ';

  @override
  String shareMessage(String title, String link, String code) {
    return 'Học bộ thẻ \"$title\" trên hifive: $link\nHoặc mở hifive, vào Bộ thẻ, chọn Nhập mã: $code';
  }

  @override
  String get importDeck => 'Nhập mã';

  @override
  String get importTitle => 'Nhập bộ thẻ được chia sẻ';

  @override
  String get importHint => 'Mã 6 ký tự hoặc liên kết';

  @override
  String get importOpen => 'Xem bộ thẻ';

  @override
  String get importAdd => 'Thêm vào bộ thẻ của tôi';

  @override
  String importAdded(String title) {
    return 'Đã thêm \"$title\"';
  }

  @override
  String get importBadCode => 'Mã gồm 6 chữ và số, ví dụ K7M2QX.';

  @override
  String importWordCount(int n) {
    return '$n từ';
  }

  @override
  String importMore(int n) {
    return 'và $n từ nữa';
  }

  @override
  String get shareErrorNotFound =>
      'Không tìm thấy bộ thẻ với mã này. Có thể nó đã ngừng được chia sẻ.';

  @override
  String get shareErrorOffline =>
      'Không kết nối được. Kiểm tra mạng rồi thử lại.';

  @override
  String get shareErrorSignIn =>
      'Bạn cần đăng nhập và có kết nối mạng để chia sẻ.';

  @override
  String get shareErrorTooMany =>
      'Bạn đã chia sẻ 100 bộ thẻ. Hãy ngừng chia sẻ bớt rồi thử lại.';

  @override
  String get shareErrorRejected =>
      'Bộ thẻ này quá lớn để chia sẻ (tối đa 500 từ).';

  @override
  String get helpTitle8 => 'Khu vườn & Tập trung';

  @override
  String get helpBody8 =>
      'Mỗi ngày bạn học, khu vườn của bạn lại xanh thêm một chút.\n\nCây lớn lên từ việc học\n\n• Mỗi lần ôn một từ mới hoặc một từ đến hạn là một lần tưới cây, nếu bạn dành ít nhất 1,5 giây để nhớ. Mỗi ngày cây nhận tối đa 5 lần tưới; đủ 10 lần trong 3 ngày khác nhau, một cây học mọc trong vườn.\n• Chọn loài cây học trong mục Vườn. Học càng đều, càng mở khoá thêm nhiều loài.\n\nChế độ Tập trung\n\n• Đặt thời gian, gắn nhãn (Tiếng Anh, Viết, Công việc…) rồi bắt đầu: cây lớn dần theo thời gian bạn tập trung.\n• Trên iPhone, bạn có thể chặn các app gây xao nhãng trong lúc tập trung.\n• Rời app quá 30 giây hoặc bỏ cuộc thì cây héo. Khoá màn hình thì cây vẫn lớn.\n• Sau phiên từ 25 phút, ôn vài từ đến hạn để cây nở hoa.\n\nSắp ra mắt\n\n• Âm thanh thư giãn và bài tập thở.\n• Widget màn hình chính cho cây đang lớn và số từ cần ôn.';

  @override
  String get helpTitle9 => 'Luyện nghe';

  @override
  String get helpBody9 =>
      'Tai quen tiếng nhờ nghe mỗi ngày một chút. Luyện nghe có hai thẻ: Nghe hiểu và Nghe – Chép.\n\nNghe hiểu\n\n• Podcast và video chọn lọc theo trình độ, phát ngay trong app: lùi hoặc tới 5 giây, nghe chậm 0.75× hay 0.5×.\n• App nhớ chỗ bạn đang nghe, tự chuyển sang tập tiếp theo và đánh dấu tập đã nghe xong.\n• Gặp từ lạ thì bấm Lưu từ, từ đó sẽ có trong Ôn hôm nay.\n\nNghe – Chép\n\n• Gần 2.000 bài thu âm giọng thật (hội thoại, truyện, tin tức, TOEIC, IELTS, TED-Ed…): nghe từng câu, gõ lại rồi kiểm tra từng từ. Cần thì nghe chậm 0.75×.\n• Đọc to: chép xong một câu thì đọc to câu đó, điện thoại nhận giọng và chấm từng từ.\n• Câu ngắn theo trình độ, theo chủ đề hoặc từ bạn đang học, đọc bằng giọng máy.\n\nMục tiêu\n\n• Nghe đủ 1 phút là ngày đó được tính vào chuỗi. Mục tiêu gợi ý: 30 phút mỗi ngày.\n\nSắp ra mắt\n\n• Phụ đề song ngữ chạy theo lời.\n• Thêm nhiều nguồn nghe cho từng trình độ.';

  @override
  String get helpTitle10 => 'Cộng đồng';

  @override
  String get helpBody10 =>
      'Học cùng nhau thì dễ giữ nhịp hơn. Mở Bộ thẻ rồi bấm biểu tượng quả địa cầu để vào Cộng đồng.\n\nChia sẻ bộ thẻ\n\n• Mở bộ thẻ, chọn ••• rồi Chia sẻ bộ thẻ để nhận mã 6 ký tự và liên kết gửi cho bạn bè.\n• Trong Bộ thẻ, bấm Nhập mã, dán mã hoặc liên kết, xem trước rồi thêm vào bộ của bạn.\n• Chỉ từ và nghĩa được chia sẻ, tiến độ học của bạn thì không.\n\nKhám phá\n\n• Tìm bộ thẻ công khai, xem phổ biến hay mới nhất và thêm vào bộ của bạn.\n• Bật Công khai khi chia sẻ để bộ thẻ của bạn hiện ở đây (lần đầu cần đồng ý quy tắc cộng đồng).\n• Gặp bộ thẻ không phù hợp thì Báo cáo, hoặc Chặn người tạo.\n\nNhóm học\n\n• Tạo nhóm, đặt mục tiêu số ngày học mỗi tuần rồi gửi mã mời cho bạn bè.\n• Bảng tuần cho thấy ai đã học ngày nào và ai đạt mục tiêu. Ôn từ, học bài hay nghe một phút đều được tính.\n\nLớp học\n\n• Giáo viên tạo lớp, gửi mã cho học sinh và giao bộ thẻ có hạn chót.\n• Học sinh bấm Học để thêm bộ thẻ và ôn như bình thường; tiến độ tự cập nhật.\n• Giáo viên xem từng học sinh đã học bao nhiêu từ, ai đã xong, ai trễ hạn.';

  @override
  String get helpTitle11 => 'Nói & phát âm';

  @override
  String get helpBody11 =>
      'Ba cách luyện nói, đều được chấm ngay trên điện thoại.\n\nNói theo\n\n• Chọn một bài thu âm; với mỗi câu, nghe giọng bản xứ rồi nói theo: Nói cùng lúc với giọng mẫu, hoặc Nghe xong rồi nói.\n• App chấm từng từ, cho biết tốc độ so với bản gốc và độ trễ, rồi phát giọng mẫu và giọng bạn để so.\n• Bấm dừng và chấm xong thì mới sang câu tiếp theo.\n\nĐọc to\n\n• Trong Nghe – Chép, chép xong một câu thì đọc to câu đó để luyện phát âm.\n\nLuyện nói 4-3-2\n\n• Chọn một chủ đề, xem gợi ý ý tưởng, rồi nói ba vòng: 4 phút, 3 phút và 2 phút. Nói lại cùng nội dung trong ít thời gian hơn giúp bạn nói trôi chảy hơn.\n• Sau mỗi vòng: số từ mỗi phút, số lần ngập ngừng và số từ đệm như um, uh.\n• Bấm nhận xét để AI xem cả ba vòng và gợi ý cách nói hay hơn.\n\nLưu ý\n\n• Lần đầu dùng, app xin quyền micro và nhận dạng giọng nói. Hiện có trên iPhone; Android sắp ra mắt.';

  @override
  String get helpTitle12 => 'Đọc hiểu SQ3R';

  @override
  String get helpBody12 =>
      'SQ3R là phương pháp đọc để nhớ lâu, gồm năm bước. Bài đọc là truyện ngắn, truyện thiếu nhi, tin tức và bài TED-Ed từ A1 đến C2.\n\nNăm bước\n\n1. Xem lướt: tiêu đề, độ dài, câu mở đầu; đoán xem bài nói về gì.\n2. Đặt câu hỏi: viết 1–3 câu hỏi bạn muốn bài trả lời.\n3. Đọc: đọc kỹ để tìm câu trả lời; chạm vào một từ để tra nghĩa và lưu.\n4. Nhớ lại: gấp bài lại và tóm tắt bằng trí nhớ. AI cho biết bạn nhớ được bao nhiêu ý chính, ý nào còn sót, chỗ nào nhớ sai.\n5. Ôn lại: bài quay lại sau 1, 3, 7, 14 rồi 30 ngày, trong mục Ôn lại hôm nay.\n\nMẹo\n\n• Không cần nhớ từng chữ: viết bằng lời của bạn, ý chính mới là điều quan trọng.';

  @override
  String get sharePublic => 'Công khai trong Khám phá';

  @override
  String sharePublicOn(String name) {
    return 'Mọi người đều tìm thấy bộ thẻ này. Tên hiển thị: $name';
  }

  @override
  String get sharePublicOff => 'Chỉ ai có mã hoặc liên kết mới mở được.';

  @override
  String get rulesTitle => 'Quy tắc cộng đồng';

  @override
  String get rulesBody =>
      'Bộ thẻ công khai giúp mọi người cùng học. Khi công khai, bạn đồng ý:\n\n• Chỉ chia sẻ nội dung học ngôn ngữ.\n• Không có nội dung xúc phạm, thù ghét, khiêu dâm, bạo lực hay thông tin cá nhân của người khác.\n• Không spam, không quảng cáo.\n• Chỉ dùng nội dung bạn có quyền chia sẻ.\n\nBộ thẻ bị nhiều người báo cáo sẽ tạm ẩn để xem xét; tài khoản vi phạm có thể bị khoá.';

  @override
  String get rulesAccept => 'Tôi đồng ý';

  @override
  String get exploreTitle => 'Khám phá bộ thẻ';

  @override
  String get exploreSearch => 'Tìm bộ thẻ';

  @override
  String get explorePopular => 'Phổ biến';

  @override
  String get exploreNewest => 'Mới nhất';

  @override
  String get exploreEmpty =>
      'Chưa có bộ thẻ công khai nào. Hãy chia sẻ bộ thẻ của bạn và bật Công khai để là người đầu tiên!';

  @override
  String get exploreNoResults => 'Không tìm thấy bộ thẻ nào khớp.';

  @override
  String get exploreMore => 'Xem thêm';

  @override
  String exploreMeta(int count, String author) {
    return '$count từ · $author';
  }

  @override
  String exploreAdds(int count) {
    return '$count lượt thêm';
  }

  @override
  String get exploreAuthorUnknown => 'Người học hifive';

  @override
  String get exploreUnblock => 'Bỏ chặn mọi người bạn đã chặn';

  @override
  String get exploreUnblocked => 'Đã bỏ chặn';

  @override
  String get reportDeck => 'Báo cáo';

  @override
  String get reportTitle => 'Báo cáo bộ thẻ này';

  @override
  String get reportOffensive => 'Xúc phạm hoặc không phù hợp';

  @override
  String get reportSpam => 'Spam hoặc quảng cáo';

  @override
  String get reportWrong => 'Nhiều chỗ sai';

  @override
  String get reportCopyright => 'Vi phạm bản quyền';

  @override
  String get reportOther => 'Lý do khác';

  @override
  String get reportDone => 'Cảm ơn bạn. Bộ thẻ này sẽ không hiện với bạn nữa.';

  @override
  String get blockOwner => 'Chặn người tạo';

  @override
  String blockTitle(String author) {
    return 'Chặn $author?';
  }

  @override
  String get blockBody =>
      'Bạn sẽ không thấy bộ thẻ nào của người này trong Khám phá nữa. Có thể bỏ chặn ở cuối trang Khám phá.';

  @override
  String get blockDone => 'Đã chặn';

  @override
  String get editDeck => 'Sửa bộ thẻ';

  @override
  String get deckName => 'Tên bộ thẻ';

  @override
  String get deckIcon => 'Biểu tượng';

  @override
  String get save => 'Lưu';

  @override
  String get deckCreate => 'Tạo bộ thẻ';

  @override
  String get deckOrAi => 'Hoặc để AI tạo sẵn từ theo chủ đề';

  @override
  String get deckMine => 'Bộ thẻ của bạn';

  @override
  String get addWords => 'Thêm từ';

  @override
  String get addWordTitle => 'Thêm từ vào bộ';

  @override
  String get addWordWord => 'Từ hoặc cụm từ';

  @override
  String get addWordMeaning => 'Nghĩa';

  @override
  String get addWordExample => 'Câu ví dụ (không bắt buộc)';

  @override
  String get addWordSave => 'Thêm';

  @override
  String get addWordDone => 'Xong';

  @override
  String addWordAdded(int n) {
    return 'Đã thêm $n từ';
  }

  @override
  String get addWordExists => 'Từ này đã có trong bộ thẻ.';

  @override
  String get deckDescription => 'Mô tả (không bắt buộc)';

  @override
  String get communityTitle => 'Cộng đồng';

  @override
  String get tabExplore => 'Khám phá';

  @override
  String get tabGroups => 'Nhóm học';

  @override
  String get tabClasses => 'Lớp học';

  @override
  String get groupsIntro =>
      'Học cùng bạn bè: đặt mục tiêu số ngày học mỗi tuần và xem ai đã học hôm nay.';

  @override
  String get classesIntro =>
      'Giáo viên giao bộ thẻ có hạn chót và xem tiến độ từng học sinh.';

  @override
  String get groupCreate => 'Tạo nhóm';

  @override
  String get classCreate => 'Tạo lớp';

  @override
  String get circleJoin => 'Vào bằng mã';

  @override
  String get groupsEmpty =>
      'Bạn chưa ở nhóm nào. Tạo nhóm rồi gửi mã cho bạn bè.';

  @override
  String get classesEmpty =>
      'Bạn chưa ở lớp nào. Nhập mã giáo viên gửi, hoặc tạo lớp nếu bạn là giáo viên.';

  @override
  String circleMembers(int n) {
    return '$n thành viên';
  }

  @override
  String get circleTeacher => 'Giáo viên';

  @override
  String get circleOwner => 'Trưởng nhóm';

  @override
  String get circleYou => 'Bạn';

  @override
  String get circleMemberUnknown => 'Thành viên';

  @override
  String circleGoal(int n) {
    return 'Mục tiêu $n ngày/tuần';
  }

  @override
  String get circleGoalLabel => 'Mục tiêu mỗi tuần';

  @override
  String circleDays(int n) {
    return '$n ngày';
  }

  @override
  String get circleNameHint => 'Tên';

  @override
  String get groupCreateTitle => 'Tạo nhóm học';

  @override
  String get classCreateTitle => 'Tạo lớp học';

  @override
  String get circleEditTitle => 'Sửa tên và mục tiêu';

  @override
  String get circleJoinTitle => 'Vào nhóm hoặc lớp';

  @override
  String get circleJoinHint => 'Mã 6 ký tự';

  @override
  String get circleCode => 'Mã mời';

  @override
  String get circleInvite => 'Mời bạn';

  @override
  String groupInviteMessage(String name, String link, String code) {
    return 'Học cùng mình trong nhóm \"$name\" trên hifive: $link\nHoặc mở hifive, vào Bộ thẻ, chọn Cộng đồng, Nhóm học, Vào bằng mã: $code';
  }

  @override
  String classInviteMessage(String name, String link, String code) {
    return 'Vào lớp \"$name\" trên hifive: $link\nHoặc mở hifive, vào Bộ thẻ, chọn Cộng đồng, Lớp học, Vào bằng mã: $code';
  }

  @override
  String get circleThisWeek => 'Tuần này';

  @override
  String get circleReached => 'Đạt mục tiêu';

  @override
  String get circleLeave => 'Rời nhóm';

  @override
  String get classLeave => 'Rời lớp';

  @override
  String circleLeaveTitle(String name) {
    return 'Rời \"$name\"?';
  }

  @override
  String get circleLeaveBody => 'Bạn có thể vào lại bằng mã mời.';

  @override
  String get circleRemove => 'Mời ra';

  @override
  String circleRemoveTitle(String name) {
    return 'Mời $name ra khỏi nhóm?';
  }

  @override
  String get circleRemoveBody => 'Người này có thể vào lại nếu còn mã mời.';

  @override
  String get circleEdit => 'Sửa';

  @override
  String get circleErrorNotFound => 'Không tìm thấy nhóm hoặc lớp với mã này.';

  @override
  String get circleErrorTooMany =>
      'Nhóm đã đủ người, hoặc bạn đã ở quá nhiều nhóm và lớp.';

  @override
  String get classAssign => 'Giao bộ thẻ';

  @override
  String get classAssignTitle => 'Giao bộ thẻ cho lớp';

  @override
  String get classPickDeck => 'Chọn bộ thẻ';

  @override
  String get classDue => 'Hạn chót';

  @override
  String get classAssignments => 'Bộ thẻ được giao';

  @override
  String get classNoAssignments => 'Chưa có bộ thẻ nào được giao.';

  @override
  String classDueOn(String date) {
    return 'Hạn $date';
  }

  @override
  String classProgress(int done, int total) {
    return '$done/$total từ';
  }

  @override
  String classDoneCount(int done, int all) {
    return '$done/$all học sinh đã xong';
  }

  @override
  String get classStudy => 'Học';

  @override
  String get classDone => 'Xong';

  @override
  String get classLate => 'Trễ hạn';

  @override
  String get classStudents => 'Học sinh';

  @override
  String get classUnassign => 'Bỏ giao';

  @override
  String get classNoStudents => 'Chưa có học sinh. Gửi mã mời cho lớp.';

  @override
  String get classNoDecks =>
      'Hãy tạo một bộ thẻ có từ trước, rồi giao cho lớp.';

  @override
  String get continueWithEmail => 'Tiếp tục với email';

  @override
  String get resetNeedsEmail => 'Nhập email để nhận liên kết đặt lại mật khẩu.';

  @override
  String get resetSent => 'Đã gửi email đặt lại mật khẩu.';

  @override
  String get createAccountTitle => 'Tạo tài khoản Hifive';

  @override
  String get emailSignInTitle => 'Đăng nhập bằng email';

  @override
  String get emailSignInBody => 'Lưu tiến độ và học tiếp trên mọi thiết bị.';

  @override
  String get emailHint => 'Email';

  @override
  String get passwordHint => 'Mật khẩu';

  @override
  String get working => 'Đang xử lý...';

  @override
  String get createAccount => 'Tạo tài khoản';

  @override
  String get signIn => 'Đăng nhập';

  @override
  String get haveAccountSignIn => 'Đã có tài khoản? Đăng nhập';

  @override
  String get createNewAccount => 'Tạo tài khoản mới';

  @override
  String get forgotPassword => 'Quên mật khẩu?';

  @override
  String get dictTitle => 'Tra từ';

  @override
  String get dictSearchHint => 'Nhập từ tiếng Anh hoặc Việt';

  @override
  String dictAddTo(String deck) {
    return 'Thêm vào: $deck';
  }

  @override
  String get dictNewDeck => 'Bộ mới…';

  @override
  String get dictRecent => 'Gần đây';

  @override
  String get dictClearRecent => 'Xóa lịch sử tra';

  @override
  String dictAddedCount(int n) {
    return 'Đã thêm $n';
  }

  @override
  String get dictAdd => 'Thêm';

  @override
  String dictAddWord(String word, String deck) {
    return 'Thêm $word vào $deck';
  }

  @override
  String dictUndoWord(String word, String deck) {
    return 'Bỏ $word khỏi $deck';
  }

  @override
  String dictAddToDeck(String deck) {
    return 'Thêm vào \"$deck\"';
  }

  @override
  String get dictInDeck => 'Đã có trong bộ này';

  @override
  String dictLearningIn(String deck) {
    return 'Đang học ở \"$deck\"';
  }

  @override
  String dictManual(String word) {
    return 'Tự nhập \"$word\"';
  }

  @override
  String get dictManualPlain => 'Tự nhập từ mới';

  @override
  String get dictDidYouMean => 'Có phải bạn muốn tìm';

  @override
  String get dictMoreWords => 'Các từ bắt đầu như vậy';

  @override
  String dictNotFound(String word) {
    return 'Không tìm thấy \"$word\"';
  }

  @override
  String get dictNotFoundBody =>
      'Kiểm tra chính tả, hoặc tự nhập từ này cùng nghĩa của nó.';

  @override
  String get dictTooLong => 'Hãy nhập một từ hoặc một cụm từ ngắn.';

  @override
  String get dictFromVietnamese => 'Tiếng Việt → tiếng Anh';

  @override
  String dictFormPast(String lemma) {
    return 'quá khứ của $lemma';
  }

  @override
  String dictFormPastParticiple(String lemma) {
    return 'quá khứ phân từ của $lemma';
  }

  @override
  String dictFormIng(String lemma) {
    return 'dạng -ing của $lemma';
  }

  @override
  String dictFormPlural(String lemma) {
    return 'số nhiều của $lemma';
  }

  @override
  String dictFormComparative(String lemma) {
    return 'so sánh hơn của $lemma';
  }

  @override
  String dictFormSuperlative(String lemma) {
    return 'so sánh nhất của $lemma';
  }

  @override
  String dictFormThird(String lemma) {
    return 'ngôi thứ ba số ít của $lemma';
  }

  @override
  String dictFormOther(String lemma) {
    return 'một dạng của $lemma';
  }

  @override
  String get dictSpellingOf => 'cách viết khác';

  @override
  String dictContraction(String typed, String expansion) {
    return '$typed = $expansion';
  }

  @override
  String get dictNeedsMeaning => 'Chưa có nghĩa tiếng Việt';

  @override
  String get dictAddMeaning => 'Thêm nghĩa';

  @override
  String get dictDownloading => 'Đang tải từ điển ngoại tuyến…';

  @override
  String get dictOffline =>
      'Chưa tải được từ điển ngoại tuyến, nên chỉ tìm được từ có sẵn của hifive.';

  @override
  String get dictPickMeanings => 'Chọn nghĩa cho thẻ (tối đa 3)';

  @override
  String get dictEditMeaning => 'Sửa nghĩa';

  @override
  String get dictMeaningHint => 'Nghĩa trên thẻ';

  @override
  String get dictExample => 'Ví dụ';

  @override
  String get dictDefinition => 'Định nghĩa tiếng Anh';

  @override
  String dictSource(String source) {
    return 'Nguồn: $source';
  }

  @override
  String get dictSpeak => 'Nghe phát âm';

  @override
  String get dictClear => 'Xóa nội dung tìm';

  @override
  String get dictLabelSlang => 'tiếng lóng';

  @override
  String get dictLabelInformal => 'thân mật';

  @override
  String get dictLabelFigurative => 'nghĩa bóng';

  @override
  String get dictLabelUs => 'Mỹ';

  @override
  String get dictLabelUk => 'Anh';

  @override
  String get dictLabelLiterary => 'văn chương';

  @override
  String get dictLabelHumorous => 'đùa';

  @override
  String get dictLabelFormal => 'trang trọng';

  @override
  String get dictLabelVulgar => 'thô tục';

  @override
  String get dictLabelOffensive => 'xúc phạm';

  @override
  String get dictLabelDerogatory => 'miệt thị';

  @override
  String get dictDetails => 'Giải nghĩa';

  @override
  String dictSynonyms(String words) {
    return 'Đồng nghĩa: $words';
  }

  @override
  String dictAntonyms(String words) {
    return 'Trái nghĩa: $words';
  }

  @override
  String get dictPhrases => 'Cụm từ';

  @override
  String get dictSignInForMore =>
      'Đăng nhập để xem giải nghĩa, ví dụ và từ đồng nghĩa.';

  @override
  String get dictDetailsLoading => 'Đang tải giải nghĩa…';

  @override
  String get dictScan => 'Quét chữ';

  @override
  String get scanTakePhoto => 'Chụp ảnh';

  @override
  String get scanChoosePhoto => 'Chọn ảnh';

  @override
  String get scanAllowCamera => 'Cho phép dùng camera';

  @override
  String get scanLiveHint =>
      'Chạm vào chữ để tra, hoặc chụp lại để chọn từng từ';

  @override
  String get scanCapture => 'Chụp';

  @override
  String get scanReading => 'Đang tìm chữ trong ảnh…';

  @override
  String get scanNoText => 'Không thấy chữ tiếng Anh nào';

  @override
  String get scanNoTextBody => 'Thử chụp gần hơn, đủ sáng và giữ máy thẳng.';

  @override
  String get scanFailed => 'Không đọc được ảnh này';

  @override
  String get scanCameraFailed => 'Không mở được camera';

  @override
  String get scanPhotoHint =>
      'Chạm vào một từ để tra. Giữ rồi kéo để chọn cả cụm.';

  @override
  String get scanPickWord => 'Chạm vào từ cần tra';

  @override
  String get scanRetake => 'Chụp lại';

  @override
  String dictTatoebaBy(String authors) {
    return 'Tatoeba · $authors';
  }

  @override
  String get wordNotesTitle => 'Từ vựng trên màn hình khóa';

  @override
  String wordNotesBody(int n, String from, String to) {
    return '$n từ mỗi ngày, rải từ $from đến $to: những từ bạn sắp quên và từ mới sắp học; từ bạn đang nhớ tốt sẽ không bị nhắc.';
  }

  @override
  String get deleteAccountTitle => 'Xóa tài khoản?';

  @override
  String get deleteAccountConfirm =>
      'Tài khoản, từ vựng, lịch sử học, khu vườn và các bộ thẻ bạn đã chia sẻ sẽ bị xóa vĩnh viễn trên mọi thiết bị. Không thể khôi phục.';

  @override
  String get deleteAccountAction => 'Xóa vĩnh viễn';

  @override
  String get deleteAccountPassword => 'Nhập mật khẩu để xác nhận';

  @override
  String get deleteAccountDone => 'Đã xóa tài khoản của bạn.';

  @override
  String get deleteAccountFailed =>
      'Chưa xóa được tài khoản. Kiểm tra kết nối mạng rồi thử lại.';

  @override
  String get deleteAccountWorking => 'Đang xóa tài khoản…';

  @override
  String get dictSearchBar => 'Tra từ để thêm vào bộ';

  @override
  String get homeDictSearch => 'Tra từ Anh – Việt';

  @override
  String get activityWords => 'Từ vựng';

  @override
  String get activityListening => 'Nghe';

  @override
  String get activityGames => 'Trò chơi';

  @override
  String get activityFocus => 'Tập trung';

  @override
  String get activityFocusBreak => 'Giờ nghỉ tập trung';

  @override
  String activityWordsCount(int n) {
    return '$n từ';
  }

  @override
  String activityKnown(int known, int total) {
    return 'Nhớ $known/$total';
  }

  @override
  String activityMinutes(int n) {
    return '$n phút';
  }

  @override
  String activityScore(int n) {
    return '$n điểm';
  }

  @override
  String get activityBest => 'Kỷ lục';

  @override
  String get activityFocusDone => 'Cây đã lớn';

  @override
  String get activityFocusWithered => 'Cây bị héo';

  @override
  String get activityListenDone => 'Đã nghe hết';

  @override
  String get deleteDeck => 'Xóa bộ thẻ';

  @override
  String get deleteDeckTitle => 'Xóa bộ thẻ này?';

  @override
  String get deleteDeckBody =>
      'Bộ thẻ và các thẻ trong đó sẽ bị xóa trên mọi thiết bị. Từ bạn đã học vẫn giữ lịch sử ôn nếu bạn thêm lại.';

  @override
  String get deckDeleted => 'Đã xóa bộ thẻ';

  @override
  String get guideForgot => 'Quên bài';

  @override
  String get guideForgotBody => 'Vuốt trái để Hifive sắp xếp học lại ngay';

  @override
  String get guideHard => 'Hơi khó nhớ';

  @override
  String get guideHardBody => 'Vuốt xuống nếu bạn thấy từ này còn lạ lẫm';

  @override
  String get guideKnown => 'Đã nhớ';

  @override
  String get guideKnownBody => 'Vuốt lên khi bạn trả lời đúng nghĩa và phát âm';

  @override
  String get guideEasy => 'Quá dễ';

  @override
  String get guideEasyBody => 'Vuốt phải để ít gặp lại từ này hơn';

  @override
  String get todayNoWords => 'Chưa có từ để ôn';

  @override
  String get todayNoWordsBody => 'Chọn một bộ thẻ để bắt đầu';

  @override
  String get listenLoading => 'Đang tải nguồn nghe…';

  @override
  String get catalogFailed =>
      'Chưa tải được nội dung. Hãy kiểm tra kết nối mạng rồi thử lại.';

  @override
  String get unitMinutes => 'PHÚT';

  @override
  String get unitGames => 'LƯỢT';

  @override
  String get deckNoWords => 'Bộ thẻ này chưa có từ nào';

  @override
  String get newPerDayHint => 'Từ 0 đến 50 từ';

  @override
  String get newPerDayEdit => 'Nhập số từ mới mỗi ngày';

  @override
  String get deckMadeWithAi => 'Bộ thẻ tạo bằng AI';

  @override
  String get generatingDeck => 'Đang tạo…';

  @override
  String get generateDailyLimit =>
      'Hôm nay bạn đã dùng hết 5 lượt tạo bằng AI. Hãy thử lại vào ngày mai.';

  @override
  String get generateFailed =>
      'Chưa tạo được bộ thẻ. Hãy kiểm tra kết nối mạng rồi thử lại.';

  @override
  String get generateNoWords =>
      'Không tìm được từ phù hợp với chủ đề này. Hãy thử một chủ đề khác.';

  @override
  String deckGenerated(int count) {
    return 'Đã tạo $count thẻ';
  }

  @override
  String get menuJournal => 'Nhật ký';

  @override
  String get journalTitle => 'Nhật ký';

  @override
  String get journalToday => 'Hôm nay';

  @override
  String get journalWriteToday => 'Viết nhật ký hôm nay';

  @override
  String get journalContinue => 'Viết tiếp';

  @override
  String get journalIdeaCaps => 'GỢI Ý HÔM NAY';

  @override
  String get journalHint => 'Viết bằng tiếng Anh về ngày của bạn…';

  @override
  String journalWords(int n) {
    return '$n từ';
  }

  @override
  String journalStreak(int n) {
    return '$n ngày liên tiếp';
  }

  @override
  String get journalReview => 'Chấm bài';

  @override
  String get journalReviewAgain => 'Chấm lại';

  @override
  String get journalReviewing => 'Đang chấm…';

  @override
  String get journalTooShort => 'Viết ít nhất 20 ký tự để được chấm.';

  @override
  String get journalDailyLimit =>
      'Hôm nay bạn đã dùng hết lượt chấm. Mai quay lại nhé.';

  @override
  String get journalReviewFailed =>
      'Chưa chấm được. Kiểm tra kết nối rồi thử lại.';

  @override
  String get journalSignIn => 'Đăng nhập để được chấm bài.';

  @override
  String get journalScoreCaps => 'ĐIỂM';

  @override
  String get journalGrammar => 'Ngữ pháp';

  @override
  String get journalSpelling => 'Chính tả';

  @override
  String get journalNaturalness => 'Độ tự nhiên';

  @override
  String get journalIssuesCaps => 'CẦN SỬA';

  @override
  String get journalNoIssues => 'Không thấy lỗi nào. Tuyệt vời!';

  @override
  String get journalRewriteCaps => 'BẢN VIẾT TỰ NHIÊN HƠN';

  @override
  String get journalEdited => 'Bạn đã sửa bài sau lần chấm này.';

  @override
  String get journalCopied => 'Đã sao chép';

  @override
  String get journalPastCaps => 'NHỮNG NGÀY TRƯỚC';

  @override
  String get journalEmpty => 'Chưa có bài nào. Viết vài câu về hôm nay nhé!';

  @override
  String get journalReminder => 'Nhắc tôi viết nhật ký';

  @override
  String journalReminderAt(String time) {
    return 'Mỗi tối lúc $time';
  }

  @override
  String get journalNoteTitle => 'Viết nhật ký hôm nay ✍️';

  @override
  String get journalNoteBody =>
      'Viết vài câu tiếng Anh về ngày của bạn, AI sẽ chấm giúp.';

  @override
  String get journalFix => 'Sửa';

  @override
  String get dictExplainVi => 'Giải nghĩa tiếng Việt';

  @override
  String get dictExplainEn => 'Định nghĩa tiếng Anh';

  @override
  String get dictExplainKo => 'Định nghĩa tiếng Hàn';

  @override
  String get dictLevelBeginner => 'Sơ cấp';

  @override
  String get dictLevelIntermediate => 'Trung cấp';

  @override
  String get dictLevelAdvanced => 'Cao cấp';

  @override
  String get dictSynonymsTitle => 'Đồng nghĩa';

  @override
  String get dictAntonymsTitle => 'Trái nghĩa';

  @override
  String get journalStepSpelling => 'Đang soát chính tả…';

  @override
  String get journalStepGrammar => 'Đang kiểm tra ngữ pháp…';

  @override
  String get journalStepNatural => 'Đang xem câu đã tự nhiên chưa…';

  @override
  String get journalStepRewrite => 'Đang viết lại cho tự nhiên hơn…';

  @override
  String get topicSheetBody =>
      'Hifive chọn ngẫu nhiên các từ về chủ đề này trong từ điển, hợp với trình độ của bạn. Bạn chỉ cần chọn số lượng.';

  @override
  String get surpriseSheetBody =>
      'Hifive chọn ngẫu nhiên các từ trong cả từ điển, hợp với trình độ của bạn. Bạn chỉ cần chọn số lượng.';

  @override
  String get avatarTitle => 'Ảnh đại diện';

  @override
  String get avatarBody =>
      'Chọn một cây trong khu vườn của bạn. Cây chưa mở khoá sẽ dùng được khi bạn mở khoá nó trong Vườn.';

  @override
  String get avatarNone => 'Mặc định';

  @override
  String get avatarLocked =>
      'Mở khoá cây này trong Vườn để dùng làm ảnh đại diện.';

  @override
  String get gardenSessions => 'Các phiên tập trung';

  @override
  String gardenSessionsCount(int n) {
    return '$n phiên';
  }

  @override
  String get gardenSessionsEmpty => 'Chưa có phiên nào';

  @override
  String get gardenSessionsEmptyHint =>
      'Bắt đầu một phiên tập trung để trồng cây vào khoảng thời gian này.';

  @override
  String get focusOutcomeDone => 'Đã trồng';

  @override
  String get focusOutcomeWithered => 'Đã héo';

  @override
  String get focusOutcomeCancelled => 'Đã huỷ';

  @override
  String focusMinutesOf(int minutes, int planned) {
    return '$minutes/$planned phút';
  }

  @override
  String get focusBloomedTag => 'Nở hoa';

  @override
  String get journalApplyFix => 'Sửa theo gợi ý';

  @override
  String get journalFixed => 'Đã sửa';

  @override
  String journalMarked(int n) {
    return 'Đã gạch chân $n chỗ cần sửa';
  }

  @override
  String get journalTapWord =>
      'Chạm vào một từ để tra nghĩa và lưu vào bộ thẻ.';

  @override
  String get journalProgressCaps => 'TIẾN BỘ 30 NGÀY';

  @override
  String get journalAverage => 'Điểm trung bình';

  @override
  String journalChangeUp(int n) {
    return '+$n so với 30 ngày trước';
  }

  @override
  String journalChangeDown(int n) {
    return '−$n so với 30 ngày trước';
  }

  @override
  String get journalProgressEmpty =>
      'Chấm bài ít nhất 2 ngày để thấy đường tiến bộ của bạn.';

  @override
  String journalWrittenDays(int n) {
    return '$n ngày đã viết';
  }

  @override
  String journalIssueCount(int n) {
    return '$n lỗi';
  }

  @override
  String get journalProgressNote => 'Tính theo lần chấm đầu tiên mỗi ngày.';

  @override
  String get journalMonthCaps => 'BÀI VIẾT TRONG THÁNG';

  @override
  String get journalMonthEmpty => 'Tháng này chưa có bài nào.';

  @override
  String get journalPrevMonth => 'Tháng trước';

  @override
  String get journalNextMonth => 'Tháng sau';

  @override
  String get journalAttemptsCaps => 'CÁC LẦN CHẤM';

  @override
  String journalAttempt(int n) {
    return 'Lần $n';
  }

  @override
  String get journalAttemptLatest => 'Mới nhất';

  @override
  String get journalAttemptText => 'BÀI KHI CHẤM';

  @override
  String get journalEdit => 'Sửa bài';

  @override
  String get journalStepReading => 'Đang đọc bài của bạn…';

  @override
  String get gameDueWords => 'Từ cần ôn hôm nay';

  @override
  String get dictationTitle => 'Nghe – Chép';

  @override
  String get dictationTagline =>
      'Nghe một câu, gõ lại những gì bạn nghe, rồi so với câu gốc.';

  @override
  String get dictationDailyTip =>
      'Luyện ít nhất 30 phút mỗi ngày để tiến bộ nhanh hơn!';

  @override
  String get dictationStepListen => 'Nghe';

  @override
  String get dictationStepType => 'Chép';

  @override
  String get dictationStepCheck => 'Sửa';

  @override
  String get dictationStepSpeak => 'Đọc to';

  @override
  String get dictationLevelsCaps => 'THEO CẤP ĐỘ';

  @override
  String get dictationTopicsCaps => 'THEO CHỦ ĐỀ';

  @override
  String get dictationMine => 'Câu của từ bạn đang học';

  @override
  String get dictationMineHint => 'Ví dụ trong các bộ thẻ của bạn';

  @override
  String get dictationYourLevel => 'Cấp độ của bạn';

  @override
  String dictationSentences(int n) {
    return '$n câu';
  }

  @override
  String get dictationPlay => 'Nghe';

  @override
  String get dictationSlow => 'Chậm';

  @override
  String get dictationHint => 'Gợi ý';

  @override
  String get dictationTypeHint => 'Gõ những gì bạn nghe được…';

  @override
  String get dictationCheck => 'Kiểm tra';

  @override
  String get dictationRetry => 'Sửa lại';

  @override
  String get dictationNext => 'Câu tiếp';

  @override
  String get dictationFinish => 'Xem kết quả';

  @override
  String get dictationSpeak => 'Đọc to câu này để luyện phát âm';

  @override
  String dictationAccuracy(int n) {
    return 'Chính xác $n%';
  }

  @override
  String get dictationPerfect => 'Chính xác hoàn toàn!';

  @override
  String get dictationMissing => 'Còn thiếu';

  @override
  String dictationExtra(String words) {
    return 'Thừa: $words';
  }

  @override
  String get dictationResultTitle => 'Hoàn thành bài nghe';

  @override
  String dictationResultPerfect(int n, int total) {
    return '$n/$total câu đúng hoàn toàn';
  }

  @override
  String dictationMinutes(int n) {
    return '$n phút luyện nghe';
  }

  @override
  String get dictationMissedCaps => 'TỪ HAY NGHE SAI';

  @override
  String get dictationAgain => 'Bài mới';

  @override
  String get dictationEmpty =>
      'Chưa có câu nào cho bài này. Hãy chọn cấp độ hoặc chủ đề khác.';

  @override
  String get dictationNeedPack =>
      'Từ điển đang tải về, bài nghe theo cấp độ và chủ đề sẽ có ngay sau đó.';

  @override
  String get choiceTitle => 'Chọn từ';

  @override
  String get choiceTagline => 'Nhìn nghĩa tiếng Việt, chọn đúng từ.';

  @override
  String get choicePlayHint => '10 câu · chọn nhanh để được thêm điểm';

  @override
  String get choiceDecksCaps => 'BỘ THẺ CỦA BẠN';

  @override
  String get choiceTopicsCaps => 'CHỦ ĐỀ TRONG TỪ ĐIỂN';

  @override
  String choiceTimed(int n) {
    return 'Tính giờ $n giây mỗi câu';
  }

  @override
  String get choiceRelaxed => 'Tắt để chơi thư thả, không giới hạn thời gian.';

  @override
  String get choiceHint => 'Gợi ý (−5)';

  @override
  String get choiceTimeUp => 'Hết giờ!';

  @override
  String get choiceGreat => 'Xuất sắc!';

  @override
  String get choiceGood => 'Làm tốt lắm!';

  @override
  String get choiceKeep => 'Cố lên nhé!';

  @override
  String choiceRight(int n, int total) {
    return '$n/$total câu đúng';
  }

  @override
  String choiceXp(int n) {
    return '+$n XP';
  }

  @override
  String choiceBest(int n) {
    return 'Kỷ lục $n';
  }

  @override
  String get choiceNewBest => 'Kỷ lục mới!';

  @override
  String choiceReviewed(int n) {
    return '$n từ đến hạn đã được ôn';
  }

  @override
  String get choiceMissedCaps => 'TỪ CHỌN SAI';

  @override
  String get choiceSave => 'Lưu';

  @override
  String get choiceSaved => 'Đã lưu';

  @override
  String get choiceReplayMissed => 'Chơi lại các từ sai';

  @override
  String get choiceAgain => 'Chơi ván mới';

  @override
  String get choiceNotEnough =>
      'Chưa đủ từ để chơi. Hãy chọn bộ thẻ khác hoặc một chủ đề.';

  @override
  String get choiceQuit => 'Thoát ván chơi?';

  @override
  String get choiceQuitBody =>
      'Điểm ván này sẽ không được tính. Các từ đã trả lời vẫn được ghi vào lịch ôn.';

  @override
  String get gameDueHint => 'Xếp đúng chữ sẽ tính là một lượt ôn';

  @override
  String gameReviewed(int n) {
    return 'Đã ôn $n từ đến hạn';
  }

  @override
  String get dictPhrasesHint =>
      'Chạm vào một cụm để xem nghĩa và học thành thẻ riêng.';

  @override
  String dictPhraseAdded(String phrase) {
    return 'Đã thêm “$phrase”';
  }

  @override
  String get cardMoreExamples => 'Chạm để xem câu khác';

  @override
  String homeAssignmentFrom(String name) {
    return 'Bài mới · $name';
  }

  @override
  String homeAssignmentDue(String date, int n) {
    return 'Hạn $date · $n từ';
  }

  @override
  String homeAssignmentMore(int n) {
    return 'và $n bài khác';
  }

  @override
  String get widgetTitle => 'Ôn hôm nay';

  @override
  String get widgetDue => 'từ cần ôn';

  @override
  String get widgetDone => 'Xong hôm nay';

  @override
  String widgetNew(int n) {
    return '+$n từ mới';
  }

  @override
  String widgetTree(int n, int total) {
    return 'Cây học · $n/$total lượt tưới';
  }

  @override
  String widgetStreak(int n) {
    return '$n ngày';
  }

  @override
  String importOtherLanguage(String language) {
    return 'Bộ thẻ này dành cho $language. Nó sẽ hiện trong danh sách bộ thẻ khi bạn chuyển sang học $language.';
  }

  @override
  String listenSoon(String language) {
    return 'Video để nghe bằng $language sắp ra mắt. Trong lúc chờ, hãy luyện Nghe – Chép ở trên.';
  }

  @override
  String topikLevel(int n, String name) {
    return 'TOPIK $n - $name';
  }

  @override
  String get topikBody =>
      'Kỳ thi năng lực tiếng Hàn (TOPIK) chia trình độ thành 6 cấp: cấp 1–2 là sơ cấp, 3–4 trung cấp, 5–6 cao cấp.';

  @override
  String get leaderTitle => 'Bảng xếp hạng';

  @override
  String get leaderStudy => 'Học tập';

  @override
  String get leaderFocus => 'Tập trung';

  @override
  String get leaderWeek => 'Tuần này';

  @override
  String get leaderMonth => 'Tháng này';

  @override
  String get leaderStudyHint => 'Thời gian ôn thẻ, nghe và Nghe – Chép';

  @override
  String get leaderFocusHint => 'Số phút của các phiên trồng cây đã hoàn thành';

  @override
  String get leaderJoinTitle => 'Hiện tên bạn trên bảng xếp hạng';

  @override
  String get leaderJoinBody =>
      'Mọi người sẽ thấy tên, ảnh đại diện và thời gian học của bạn. Bạn có thể rời bảng bất cứ lúc nào.';

  @override
  String get leaderJoin => 'Tham gia';

  @override
  String get leaderLeave => 'Rời bảng xếp hạng';

  @override
  String get leaderNeedName => 'Đặt tên trong Hồ sơ trước để tham gia.';

  @override
  String get leaderSignIn =>
      'Đăng nhập trong Hồ sơ để xem bảng xếp hạng và so tài với mọi người.';

  @override
  String get leaderEmpty => 'Chưa có ai trên bảng. Hãy là người đầu tiên!';

  @override
  String get leaderYou => 'Bạn';

  @override
  String leaderRank(int rank) {
    return 'Hạng $rank';
  }

  @override
  String get leaderNotRanked => 'Chưa có hạng';

  @override
  String get leaderFailed => 'Chưa tải được bảng xếp hạng. Hãy thử lại.';

  @override
  String get leaderAnonymous => 'Người học';

  @override
  String get leaderOpenFocus => 'Bảng xếp hạng tập trung';

  @override
  String get leaderOpenStudy => 'Bảng xếp hạng học tập';

  @override
  String get leaderOpenHint => 'Xem ai chăm nhất tuần này';

  @override
  String get leaderCircle => 'Bảng xếp hạng';

  @override
  String get homeWhatToLearn => 'Bạn chưa biết học gì hôm nay?';

  @override
  String get homeAskAi => 'Để AI gợi ý cho bạn';

  @override
  String get coachScanTitle => 'AI đang phân tích ngày học của bạn';

  @override
  String get coachScanReady => 'Đây là gợi ý cho bạn';

  @override
  String coachScanDue(int n) {
    return '$n từ đang chờ ôn';
  }

  @override
  String get coachScanNoDue => 'Không có từ nào đến hạn ôn';

  @override
  String get coachScanReviewed => 'Hôm nay bạn đã ôn từ';

  @override
  String get coachScanListened => 'Hôm nay bạn đã luyện nghe';

  @override
  String get coachScanNotListened => 'Hôm nay bạn chưa luyện nghe';

  @override
  String get coachScanJournal => 'Nhật ký hôm nay đã viết';

  @override
  String get coachScanNoJournal => 'Nhật ký hôm nay chưa viết';

  @override
  String coachScanStreak(int n) {
    return 'Chuỗi $n ngày học liên tiếp';
  }

  @override
  String get coachScanNoStreak => 'Chưa có chuỗi ngày học';

  @override
  String get vocabGamesTitle => 'Trò chơi từ vựng';

  @override
  String get vocabGamesTagline => 'Chơi vui mà nhớ từ lâu';

  @override
  String get vocabGamesPromo => 'Xếp chữ, chọn từ – nhớ lâu hơn';

  @override
  String gameBest(int n) {
    return 'Kỷ lục $n';
  }

  @override
  String get gameSetupFlow => 'Chọn từ để xếp chữ';

  @override
  String get flowNoWords =>
      'Không có từ nào để xếp chữ: cần từ có ít nhất 2 chữ cái hoặc 2 âm tiết.';

  @override
  String get gameAgain => 'Chơi tiếp';

  @override
  String get dictationRecordedCaps => 'BÀI NGHE GIỌNG THẬT';

  @override
  String get dictationRecordedHint =>
      'Hội thoại, tin tức, đề thi… Mỗi bài tải về khi bạn mở.';

  @override
  String get dictationRecordedLoading => 'Đang tải danh sách bài nghe…';

  @override
  String dictationLessonCount(int n) {
    return '$n bài';
  }

  @override
  String dictationSentenceCount(int n) {
    return '$n câu';
  }

  @override
  String get dictationAllLevels => 'Tất cả';

  @override
  String dictationAudioDownloading(int percent) {
    return 'Đang tải audio… $percent%';
  }

  @override
  String get dictationAudioFailed =>
      'Không tải được audio của bài. Kiểm tra mạng rồi thử lại.';

  @override
  String get dictationStorage => 'Audio đã tải';

  @override
  String get dictationStorageTitle => 'Xoá audio đã tải?';

  @override
  String dictationStorageText(String size) {
    return 'Audio đã tải đang dùng $size. Bài nào mở lại sẽ tự tải về.';
  }

  @override
  String get dictationStorageDelete => 'Xoá';

  @override
  String get dictationCourseConversations => 'Hội thoại hằng ngày';

  @override
  String get dictationCourseStories => 'Truyện ngắn';

  @override
  String get dictationCourseKids => 'Truyện thiếu nhi';

  @override
  String get dictationCourseNumbers => 'Con số và chữ cái';

  @override
  String get dictationCourseSpelling => 'Đánh vần tên';

  @override
  String get dictationCourseNews => 'Tin tức';

  @override
  String get dictationCourseMedical => 'Tiếng Anh y khoa (OET)';

  @override
  String get dictationCourseYoutube => 'Video YouTube';

  @override
  String get listenTabListen => 'Nghe hiểu';

  @override
  String get listenTabIntro => 'Nghe cả bài podcast, video để nắm ý chính.';

  @override
  String get dictationContinueCaps => 'HỌC TIẾP';

  @override
  String get dictationSentencesCaps => 'CÂU NGẮN · GIỌNG MÁY';

  @override
  String get dictationSentencesHint =>
      'Câu ví dụ trong từ điển, máy đọc, chọn theo cấp độ hoặc chủ đề.';

  @override
  String get zoomLetters => 'Cỡ chữ cái';

  @override
  String get deckGeneratingTitle => 'Đang tạo bộ từ';

  @override
  String deckGeneratingBody(int n) {
    return 'Đang chọn $n từ cho bạn…';
  }

  @override
  String get deckGeneratingPlay => 'Chờ lâu? Chơi cờ caro';

  @override
  String get deckReadyBanner => 'Bộ từ đã sẵn sàng!';

  @override
  String get ticCaps => 'CỜ CARO';

  @override
  String get ticYourTurn => 'Lượt của bạn';

  @override
  String get ticBotTurn => 'Lượt của máy';

  @override
  String get ticYouWin => 'Bạn thắng! 🎉';

  @override
  String get ticBotWin => 'Máy thắng! 🤖';

  @override
  String get ticDraw => 'Hòa! 🤝';

  @override
  String get ticYou => 'Bạn';

  @override
  String get ticBot => 'Máy';

  @override
  String get ticAgain => 'Chơi lại';

  @override
  String get ticMedium => 'Trung bình';

  @override
  String get deckReviewTitle => 'Chọn từ';

  @override
  String get deckReviewCaps => 'DANH SÁCH TỪ';

  @override
  String deckReviewSelected(int n, int total) {
    return 'Đã chọn $n/$total';
  }

  @override
  String get deckReviewAll => 'Chọn tất cả';

  @override
  String get deckReviewNone => 'Bỏ chọn tất cả';

  @override
  String deckReviewAdd(int n) {
    return 'Thêm $n từ vào bộ thẻ';
  }

  @override
  String get deckCreateEmpty => 'Hoặc tạo bộ trống để tự thêm từ';

  @override
  String get helpTips => 'Mẹo hay';

  @override
  String get flowTipRotate => 'Xoay ngang màn hình để chữ to và dễ kéo hơn';

  @override
  String get flowTipZoom => 'Kéo thanh vạch dưới hàng chữ để phóng to, thu nhỏ';

  @override
  String get flowTipHint => 'Bấm Gợi ý để thấy chữ cái đầu';

  @override
  String get choiceHowToTitle => 'Cách chơi Chọn từ';

  @override
  String get choiceGoalBody =>
      'Nhìn nghĩa tiếng Việt, chọn đúng từ trong bốn đáp án.';

  @override
  String get choicePointsTitle => 'Tính điểm';

  @override
  String get choicePointsBody =>
      'Đúng được 10 điểm, trả lời nhanh được thêm. Đúng liền 3 câu nhân 1,5; liền 5 câu nhân 2.';

  @override
  String get choiceReviewTitle => 'Ôn tập';

  @override
  String get choiceReviewBody =>
      'Từ đến hạn ôn mà bạn chọn đúng được tính là một lần ôn.';

  @override
  String get choiceTipTimer => 'Bật tính giờ: 10 giây mỗi câu';

  @override
  String get choiceTipHint => 'Gợi ý (−5) hiện câu ví dụ có chỗ trống';

  @override
  String get choiceTipMissed => 'Hết ván, chơi lại các từ bạn chọn sai';

  @override
  String get helpTryIt => 'Chạm vào một đáp án';

  @override
  String get journalReviewReady => 'Đã chấm xong bài viết!';

  @override
  String get dictationAudioReady => 'Đã tải xong bài nghe!';

  @override
  String get readAloudStart => 'Đọc to';

  @override
  String get readAloudStop => 'Dừng';

  @override
  String get readAloudListening => 'Đang nghe… đọc xong thì bấm dừng';

  @override
  String get readAloudPerfect => 'Phát âm chuẩn cả câu!';

  @override
  String get readAloudAgain => 'Đọc lại';

  @override
  String get readAloudCompare => 'Nghe giọng bản xứ rồi giọng bạn';

  @override
  String get readAloudNothing =>
      'Chưa nghe thấy gì. Hãy đọc to hơn, gần micro hơn nhé.';

  @override
  String get readAloudFailed => 'Không bắt đầu ghi âm được, thử lại nhé.';

  @override
  String get readAloudInterrupted => 'Bản ghi bị ngắt. Đọc lại nhé.';

  @override
  String get readAloudDenied =>
      'hifive cần micro và nhận dạng giọng nói để chấm phát âm. Bạn có thể bật trong Cài đặt.';

  @override
  String get readAloudSettings => 'Mở Cài đặt';

  @override
  String readAloudScore(int n) {
    return 'Phát âm đúng $n%';
  }

  @override
  String get shadowTitle => 'Nói theo';

  @override
  String get shadowAlong => 'Nói cùng lúc';

  @override
  String get shadowAfter => 'Nghe xong rồi nói';

  @override
  String get shadowAlongHint =>
      'Bấm micro: câu sẽ phát, bạn nói cùng lúc với giọng đọc';

  @override
  String get shadowAfterHint => 'Nghe câu, rồi bấm micro và nói lại y như vậy';

  @override
  String get shadowUnsupported =>
      'Nghe rồi nói theo từng câu; chấm điểm giọng nói chưa có trên máy này';

  @override
  String shadowPace(int n) {
    return 'Tốc độ $n% so với bản gốc';
  }

  @override
  String shadowLag(String s) {
    return 'trễ $s giây';
  }

  @override
  String get speakTitle => 'Luyện nói 4-3-2';

  @override
  String get speakIntro =>
      'Nói về một chủ đề ba lần: 4 phút, rồi 3 phút, rồi 2 phút. Cùng những ý đó, mỗi vòng ít thời gian hơn, nên bạn sẽ nói ngày càng trôi chảy.';

  @override
  String get speakSoon => 'Chủ đề luyện nói cho ngôn ngữ này sắp ra mắt.';

  @override
  String get speakPickTopic => 'Chọn chủ đề';

  @override
  String get speakUnsupported =>
      'Máy này chưa ghi âm và nhận dạng giọng nói được, nên chưa luyện nói 4-3-2 được.';

  @override
  String get speakIdeas => 'Gợi ý ý tưởng';

  @override
  String get speakPrep =>
      'Đọc gợi ý và nghĩ xem bạn sẽ nói gì. Khi sẵn sàng, bắt đầu vòng 1 và cứ nói đến hết giờ.';

  @override
  String get speakFinishEarly => 'Xong sớm';

  @override
  String get speakListening => 'Đang nghe… cứ nói tiếp đến hết giờ';

  @override
  String get speakNextHint =>
      'Vòng tiếp: nói lại cùng nội dung trong ít thời gian hơn. Bớt ngập ngừng, nói liền mạch hơn.';

  @override
  String get speakWpm => 'từ/phút';

  @override
  String get speakPauses => 'lần ngập ngừng';

  @override
  String get speakFillers => 'từ đệm';

  @override
  String get speakDone => 'Xong cả ba vòng!';

  @override
  String get speakAskAi => 'Nhận xét bằng AI';

  @override
  String get speakAgain => 'Luyện lại chủ đề này';

  @override
  String get speakFluency => 'Trôi chảy';

  @override
  String get speakVocabulary => 'Từ vựng';

  @override
  String get speakGrammar => 'Ngữ pháp';

  @override
  String get speakErrLimit =>
      'Hôm nay bạn đã dùng hết lượt nhận xét. Mai quay lại nhé.';

  @override
  String get speakErrLength => 'Bạn nói còn ít quá để nhận xét.';

  @override
  String get speakErrUnauthorized => 'Hãy đăng nhập lại để nhận xét.';

  @override
  String get speakErrUnavailable =>
      'Chưa nhận xét được lúc này, thử lại sau nhé.';

  @override
  String speakMinutes(int n) {
    return '$n phút';
  }

  @override
  String speakStartRound(int n, int minutes) {
    return 'Bắt đầu vòng $n · $minutes phút';
  }

  @override
  String speakRoundDone(int n) {
    return 'Xong vòng $n!';
  }

  @override
  String speakPlayRound(int n) {
    return 'Nghe lại vòng $n';
  }

  @override
  String get combineTitle => 'Ghép câu';

  @override
  String get combineCard => 'Nối các câu ngắn thành một câu hay hơn';

  @override
  String get combineIntro =>
      'Gộp các câu ngắn thành một câu duy nhất, giữ đủ ý. Mỗi bộ luyện một mẫu câu: and/but/so, because, although, who/which… Có nhiều cách đúng; AI sẽ chấm câu của bạn.';

  @override
  String get combineSoon => 'Bài ghép câu cho ngôn ngữ này sắp ra mắt.';

  @override
  String get combineAsk => 'Gộp thành một câu:';

  @override
  String get combineHint => 'Viết câu đã ghép…';

  @override
  String get combineOffline =>
      'Chưa chấm bằng AI được lúc này. So sánh với đáp án mẫu nhé.';

  @override
  String get combineLimit =>
      'Hôm nay đã hết lượt chấm bằng AI. So sánh với đáp án mẫu nhé.';

  @override
  String get combineBetter => 'Câu đã sửa';

  @override
  String get combineOthers => 'Cách viết khác';

  @override
  String combinePattern(String words) {
    return 'Luyện: $words';
  }

  @override
  String combineRight(int n) {
    return 'Đúng rồi! $n%';
  }

  @override
  String combineScore(int n) {
    return 'Được $n%';
  }

  @override
  String get readingTitle => 'Đọc hiểu SQ3R';

  @override
  String get readingIntro =>
      'Đọc để nhớ lâu theo 5 bước: xem lướt, tự đặt câu hỏi, đọc kỹ, gấp bài lại và tóm tắt bằng trí nhớ, rồi ôn lại sau 1, 3, 7… ngày.';

  @override
  String get readingCoursesCaps => 'Chọn bài đọc';

  @override
  String get readingNoTexts =>
      'Chưa có bài đọc trên máy. Hãy kết nối mạng để tải gói bài.';

  @override
  String get sq3rSurvey => 'Xem lướt';

  @override
  String get sq3rQuestion => 'Đặt câu hỏi';

  @override
  String get sq3rRead => 'Đọc';

  @override
  String get sq3rRecite => 'Nhớ lại';

  @override
  String get sq3rReview => 'Ôn lại';

  @override
  String get readingSurveyTip =>
      'Xem lướt: tiêu đề, độ dài, câu mở đầu. Đoán xem bài nói về gì trước khi đọc.';

  @override
  String get readingOpening => 'Câu mở đầu';

  @override
  String get readingNextQuestion => 'Tiếp: đặt câu hỏi';

  @override
  String get readingQuestionTip =>
      'Viết 1–3 câu hỏi bạn muốn bài trả lời (bằng tiếng Anh). Đọc có mục đích sẽ nhớ lâu hơn.';

  @override
  String get readingNextRead => 'Tiếp: đọc bài';

  @override
  String get readingReadTip =>
      'Đọc kỹ và tìm câu trả lời. Chạm vào một từ để tra nghĩa và lưu lại.';

  @override
  String get readingNextRecite => 'Đọc xong, gấp bài lại';

  @override
  String get readingReciteTip =>
      'Không nhìn bài: tóm tắt những gì bạn nhớ và trả lời câu hỏi của mình. AI sẽ so với bài gốc.';

  @override
  String get readingReviewTip =>
      'Ôn lại: không mở bài, viết những gì bạn còn nhớ về bài này.';

  @override
  String get readingSummaryHint => 'Tóm tắt bằng lời của bạn…';

  @override
  String get readingErrLength => 'Viết thêm một chút nữa để AI so sánh nhé.';

  @override
  String get readingErrLimit =>
      'Hôm nay đã hết lượt chấm bằng AI. So sánh với bài gốc bên dưới nhé.';

  @override
  String get readingErrOffline =>
      'Chưa chấm bằng AI được lúc này. So sánh với bài gốc bên dưới nhé.';

  @override
  String get readingCoverage => 'Nhớ được ý chính';

  @override
  String get readingAccuracy => 'Chính xác';

  @override
  String get readingMissed => 'Ý chính còn sót';

  @override
  String get readingMistakes => 'Nhớ chưa đúng';

  @override
  String get readingAnswers => 'Bài trả lời câu hỏi của bạn';

  @override
  String get readingCompare => 'Bài gốc';

  @override
  String get readingDone => 'Xong';

  @override
  String get readingYourQuestions => 'Câu hỏi của bạn';

  @override
  String readingDueCaps(int n) {
    return 'Ôn lại hôm nay ($n)';
  }

  @override
  String readingTextCount(int n) {
    return '$n bài';
  }

  @override
  String readingMinutes(int n) {
    return '$n phút đọc';
  }

  @override
  String readingParagraphs(int n) {
    return '$n đoạn';
  }

  @override
  String readingNextReview(String date) {
    return 'Ôn lại vào $date';
  }

  @override
  String get recallTitle => 'Nhớ lại từ';

  @override
  String get recallBody =>
      'Xem nghĩa tiếng Việt rồi gõ lại từ tiếng Anh: khó hơn lật thẻ nên nhớ sâu hơn.';

  @override
  String get recallAsk => 'Từ nào có nghĩa là';

  @override
  String get recallTypeHint => 'Gõ từ…';

  @override
  String get recallHint => 'Gợi ý';

  @override
  String get recallGiveUp => 'Không nhớ';

  @override
  String get recallRight => 'Chính xác!';

  @override
  String get recallWrong => 'Từ đúng là';

  @override
  String get recallSpeak => 'Nghe từ';

  @override
  String get recallEmpty =>
      'Chưa có từ đã học để nhớ lại. Học vài từ bằng thẻ lật trước nhé.';

  @override
  String get recallPractice =>
      'Hôm nay chưa có từ đến hạn ôn: đây là luyện thêm các từ sắp đến hạn, không đổi lịch ôn.';

  @override
  String recallDone(int right, int total) {
    return 'Nhớ đúng $right/$total từ';
  }

  @override
  String get practiceListenTag => 'NGHE';

  @override
  String get practiceListenTitle => 'Luyện nghe';

  @override
  String get practiceListenBlurb =>
      'Podcast, video và Nghe – Chép từng câu với giọng thật.';

  @override
  String get practiceShadowTag => 'PHÁT ÂM';

  @override
  String get practiceShadowTitle => 'Nói theo';

  @override
  String get practiceShadowBlurb =>
      'Nghe giọng bản xứ rồi nói theo, chấm từng từ, nhịp và độ trễ.';

  @override
  String get practiceTalkTag => 'NÓI';

  @override
  String get practiceTalkTitle => 'Luyện nói';

  @override
  String get practiceTalkBlurb =>
      'Kỹ thuật 4-3-2: một chủ đề, ba vòng 4, 3 rồi 2 phút, AI nhận xét.';

  @override
  String get practiceReadTag => 'ĐỌC';

  @override
  String get practiceReadTitle => 'Đọc hiểu';

  @override
  String get practiceReadBlurb =>
      'Truyện, tin tức, TED-Ed theo SQ3R: đọc, tóm tắt bằng trí nhớ, ôn lại.';

  @override
  String get practiceCombineTag => 'VIẾT';

  @override
  String get practiceCombineTitle => 'Ghép câu';

  @override
  String get practiceCombineBlurb =>
      'Nối các câu ngắn thành một câu hay hơn, AI chấm từng câu.';

  @override
  String get shadowingIntro =>
      'Chọn một khoá thu âm: mỗi câu, nghe giọng bản xứ rồi nói theo.';

  @override
  String get scanTranslate => 'Dịch cả câu';

  @override
  String get scanTranslateLimit => 'Hôm nay bạn đã dùng hết lượt dịch câu.';

  @override
  String get scanTranslateSignIn => 'Đăng nhập để dịch cả câu.';

  @override
  String get scanTranslateFailed => 'Chưa dịch được câu này. Thử lại sau nhé.';
}
