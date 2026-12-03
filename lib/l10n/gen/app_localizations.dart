import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ko'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// No description provided for @appLanguageTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ngôn ngữ ứng dụng'**
  String get appLanguageTitle;

  /// No description provided for @appLanguageSystem.
  ///
  /// In vi, this message translates to:
  /// **'Theo ngôn ngữ máy'**
  String get appLanguageSystem;

  /// No description provided for @appLanguageHint.
  ///
  /// In vi, this message translates to:
  /// **'Áp dụng cho chữ trong ứng dụng. Nội dung bài học vẫn giữ nguyên.'**
  String get appLanguageHint;

  /// No description provided for @comingSoon.
  ///
  /// In vi, this message translates to:
  /// **'Sắp ra mắt'**
  String get comingSoon;

  /// No description provided for @loading.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải...'**
  String get loading;

  /// No description provided for @loadFailedTitle.
  ///
  /// In vi, this message translates to:
  /// **'Không tải được nội dung'**
  String get loadFailedTitle;

  /// No description provided for @loadFailedSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra kết nối mạng rồi thử lại.'**
  String get loadFailedSubtitle;

  /// No description provided for @retry.
  ///
  /// In vi, this message translates to:
  /// **'Thử lại'**
  String get retry;

  /// No description provided for @emptyTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có nội dung'**
  String get emptyTitle;

  /// No description provided for @emptySubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Hãy thử danh mục khác hoặc làm mới.'**
  String get emptySubtitle;

  /// No description provided for @leave.
  ///
  /// In vi, this message translates to:
  /// **'Thoát'**
  String get leave;

  /// No description provided for @stay.
  ///
  /// In vi, this message translates to:
  /// **'Ở lại'**
  String get stay;

  /// No description provided for @close.
  ///
  /// In vi, this message translates to:
  /// **'Đóng'**
  String get close;

  /// No description provided for @back.
  ///
  /// In vi, this message translates to:
  /// **'Quay lại'**
  String get back;

  /// No description provided for @exitGame.
  ///
  /// In vi, this message translates to:
  /// **'Thoát game'**
  String get exitGame;

  /// No description provided for @vietnamFlag.
  ///
  /// In vi, this message translates to:
  /// **'Cờ Việt Nam'**
  String get vietnamFlag;

  /// No description provided for @greetingNight.
  ///
  /// In vi, this message translates to:
  /// **'Chúc ngủ ngon,'**
  String get greetingNight;

  /// No description provided for @greetingMorning.
  ///
  /// In vi, this message translates to:
  /// **'Chào buổi sáng,'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In vi, this message translates to:
  /// **'Chào buổi chiều,'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In vi, this message translates to:
  /// **'Chào buổi tối,'**
  String get greetingEvening;

  /// No description provided for @coachTitle.
  ///
  /// In vi, this message translates to:
  /// **'HIFIVE CÙNG BẠN'**
  String get coachTitle;

  /// No description provided for @coachReview.
  ///
  /// In vi, this message translates to:
  /// **'Có {n} từ đang chờ bạn ôn. Chỉ khoảng {m} phút là xong thôi!'**
  String coachReview(int n, int m);

  /// No description provided for @coachReviewEvening.
  ///
  /// In vi, this message translates to:
  /// **'Trước khi hết ngày, ôn nốt {n} từ nhé? Khoảng {m} phút thôi.'**
  String coachReviewEvening(int n, int m);

  /// No description provided for @coachNewWords.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay mình học từ mới cùng nhau nhé? Có {n} từ đang chờ bạn.'**
  String coachNewWords(int n);

  /// No description provided for @coachListen.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay bạn chưa luyện nghe. Nghe một đoạn ngắn cho tai quen nhé!'**
  String get coachListen;

  /// No description provided for @coachJournal.
  ///
  /// In vi, this message translates to:
  /// **'Viết vài câu nhật ký hôm nay đi, mình sẽ chấm giúp bạn.'**
  String get coachJournal;

  /// No description provided for @coachJournalEvening.
  ///
  /// In vi, this message translates to:
  /// **'Một ngày sắp qua rồi. Kể cho mình nghe hôm nay của bạn bằng vài câu nhé?'**
  String get coachJournalEvening;

  /// No description provided for @coachCheckJournal.
  ///
  /// In vi, this message translates to:
  /// **'Bạn viết nhật ký rồi nè! Để mình chấm xem có gì cần sửa nhé.'**
  String get coachCheckJournal;

  /// No description provided for @coachKeepStreak.
  ///
  /// In vi, this message translates to:
  /// **'Chuỗi {n} ngày của bạn sắp mất! Ôn vài từ là giữ được ngay.'**
  String coachKeepStreak(int n);

  /// No description provided for @coachAllDone.
  ///
  /// In vi, this message translates to:
  /// **'Tuyệt vời! Hôm nay bạn đã học đủ từ vựng, nghe và nhật ký rồi.'**
  String get coachAllDone;

  /// No description provided for @coachRest.
  ///
  /// In vi, this message translates to:
  /// **'Muộn rồi, nghỉ ngơi thôi. Mai mình học tiếp nhé!'**
  String get coachRest;

  /// No description provided for @coachActionReview.
  ///
  /// In vi, this message translates to:
  /// **'Ôn {n} từ'**
  String coachActionReview(int n);

  /// No description provided for @coachActionLearn.
  ///
  /// In vi, this message translates to:
  /// **'Học từ mới'**
  String get coachActionLearn;

  /// No description provided for @coachActionListen.
  ///
  /// In vi, this message translates to:
  /// **'Luyện nghe'**
  String get coachActionListen;

  /// No description provided for @coachActionJournal.
  ///
  /// In vi, this message translates to:
  /// **'Viết nhật ký'**
  String get coachActionJournal;

  /// No description provided for @coachActionCheck.
  ///
  /// In vi, this message translates to:
  /// **'Chấm bài'**
  String get coachActionCheck;

  /// No description provided for @coachActionStreak.
  ///
  /// In vi, this message translates to:
  /// **'Giữ chuỗi ngay'**
  String get coachActionStreak;

  /// No description provided for @coachLater.
  ///
  /// In vi, this message translates to:
  /// **'Để sau'**
  String get coachLater;

  /// No description provided for @coachTaskVocab.
  ///
  /// In vi, this message translates to:
  /// **'Từ vựng'**
  String get coachTaskVocab;

  /// No description provided for @coachTaskListen.
  ///
  /// In vi, this message translates to:
  /// **'Nghe'**
  String get coachTaskListen;

  /// No description provided for @coachTaskJournal.
  ///
  /// In vi, this message translates to:
  /// **'Nhật ký'**
  String get coachTaskJournal;

  /// No description provided for @homeModesTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chế độ học tập'**
  String get homeModesTitle;

  /// No description provided for @homeModesSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Nghe, nói, đọc, viết và phát âm, có AI nhận xét.'**
  String get homeModesSubtitle;

  /// No description provided for @homeSuggestTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hifive đề xuất'**
  String get homeSuggestTitle;

  /// No description provided for @homeSuggestSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Các chủ đề được chọn lọc để giúp bạn học nhanh hơn.'**
  String get homeSuggestSubtitle;

  /// No description provided for @topicSurprise.
  ///
  /// In vi, this message translates to:
  /// **'Làm tôi bất ngờ'**
  String get topicSurprise;

  /// No description provided for @topicTravel.
  ///
  /// In vi, this message translates to:
  /// **'Du lịch'**
  String get topicTravel;

  /// No description provided for @topicBusiness.
  ///
  /// In vi, this message translates to:
  /// **'Kinh doanh'**
  String get topicBusiness;

  /// No description provided for @topicFood.
  ///
  /// In vi, this message translates to:
  /// **'Ẩm thực'**
  String get topicFood;

  /// No description provided for @topicShopping.
  ///
  /// In vi, this message translates to:
  /// **'Mua sắm'**
  String get topicShopping;

  /// No description provided for @topicHealth.
  ///
  /// In vi, this message translates to:
  /// **'Sức khỏe'**
  String get topicHealth;

  /// No description provided for @topicSocial.
  ///
  /// In vi, this message translates to:
  /// **'Xã hội'**
  String get topicSocial;

  /// No description provided for @topicLife.
  ///
  /// In vi, this message translates to:
  /// **'Đời sống'**
  String get topicLife;

  /// No description provided for @topicEntertainment.
  ///
  /// In vi, this message translates to:
  /// **'Giải trí'**
  String get topicEntertainment;

  /// No description provided for @home101Body.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả những gì bạn cần biết về Hifive và cách ứng dụng giúp bạn học tập hiệu quả.'**
  String get home101Body;

  /// No description provided for @openFlashcards.
  ///
  /// In vi, this message translates to:
  /// **'Mở Flashcard'**
  String get openFlashcards;

  /// No description provided for @flashPromoTitle.
  ///
  /// In vi, this message translates to:
  /// **'VOCABULARY\nFLASHCARD'**
  String get flashPromoTitle;

  /// No description provided for @flashPromoBody.
  ///
  /// In vi, this message translates to:
  /// **'Lưu từ mới, ôn tập theo\nSRS và theo dõi tiến bộ mỗi\nngày.'**
  String get flashPromoBody;

  /// No description provided for @sampleResilientMeaning.
  ///
  /// In vi, this message translates to:
  /// **'Kiên cường'**
  String get sampleResilientMeaning;

  /// No description provided for @sampleAcquireMeaning.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp thu'**
  String get sampleAcquireMeaning;

  /// No description provided for @tryNow.
  ///
  /// In vi, this message translates to:
  /// **'Thử ngay'**
  String get tryNow;

  /// No description provided for @flowTagline.
  ///
  /// In vi, this message translates to:
  /// **'Xếp chữ cái thành từ vựng'**
  String get flowTagline;

  /// No description provided for @modeGrammarBlurb.
  ///
  /// In vi, this message translates to:
  /// **'Sửa lỗi nhanh với các câu ngắn.'**
  String get modeGrammarBlurb;

  /// No description provided for @modeWritingBlurb.
  ///
  /// In vi, this message translates to:
  /// **'Rèn luyện dịch và viết các\nđoạn văn.'**
  String get modeWritingBlurb;

  /// No description provided for @modeChatBlurb.
  ///
  /// In vi, this message translates to:
  /// **'Mô phỏng đa dạng các\ntình huống.'**
  String get modeChatBlurb;

  /// No description provided for @explore.
  ///
  /// In vi, this message translates to:
  /// **'KHÁM PHÁ'**
  String get explore;

  /// No description provided for @modeWritingTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đoạn văn'**
  String get modeWritingTitle;

  /// No description provided for @modeGrammarTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sửa câu'**
  String get modeGrammarTitle;

  /// No description provided for @modeChatTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hội thoại'**
  String get modeChatTitle;

  /// No description provided for @modeWritingCategory.
  ///
  /// In vi, this message translates to:
  /// **'LUYỆN VIẾT'**
  String get modeWritingCategory;

  /// No description provided for @modeGrammarCategory.
  ///
  /// In vi, this message translates to:
  /// **'NGỮ PHÁP'**
  String get modeGrammarCategory;

  /// No description provided for @modeChatCategory.
  ///
  /// In vi, this message translates to:
  /// **'GIAO TIẾP'**
  String get modeChatCategory;

  /// No description provided for @modeWritingHeadline.
  ///
  /// In vi, this message translates to:
  /// **'Viết nên'**
  String get modeWritingHeadline;

  /// No description provided for @modeGrammarHeadline.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn thiện'**
  String get modeGrammarHeadline;

  /// No description provided for @modeChatHeadline.
  ///
  /// In vi, this message translates to:
  /// **'Thực hành'**
  String get modeChatHeadline;

  /// No description provided for @modeWritingAccent.
  ///
  /// In vi, this message translates to:
  /// **'câu chuyện'**
  String get modeWritingAccent;

  /// No description provided for @modeGrammarAccent.
  ///
  /// In vi, this message translates to:
  /// **'ngữ pháp'**
  String get modeGrammarAccent;

  /// No description provided for @modeChatAccent.
  ///
  /// In vi, this message translates to:
  /// **'giao tiếp'**
  String get modeChatAccent;

  /// No description provided for @modeWritingAction.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu'**
  String get modeWritingAction;

  /// No description provided for @modeGrammarAction.
  ///
  /// In vi, this message translates to:
  /// **'Sửa nhanh'**
  String get modeGrammarAction;

  /// No description provided for @modeChatAction.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu chat'**
  String get modeChatAction;

  /// No description provided for @menuInsight.
  ///
  /// In vi, this message translates to:
  /// **'Insight'**
  String get menuInsight;

  /// No description provided for @menuPlus.
  ///
  /// In vi, this message translates to:
  /// **'Nâng cấp Hifive Plus'**
  String get menuPlus;

  /// No description provided for @menuFlashcards.
  ///
  /// In vi, this message translates to:
  /// **'Học flashcard'**
  String get menuFlashcards;

  /// No description provided for @menuStreak.
  ///
  /// In vi, this message translates to:
  /// **'Chuỗi của tôi'**
  String get menuStreak;

  /// No description provided for @menuGame.
  ///
  /// In vi, this message translates to:
  /// **'Trò chơi từ vựng'**
  String get menuGame;

  /// No description provided for @streakLabel.
  ///
  /// In vi, this message translates to:
  /// **'Chuỗi:'**
  String get streakLabel;

  /// No description provided for @streakDays.
  ///
  /// In vi, this message translates to:
  /// **'{count} ngày'**
  String streakDays(int count);

  /// No description provided for @menu.
  ///
  /// In vi, this message translates to:
  /// **'Menu'**
  String get menu;

  /// No description provided for @profileTitle.
  ///
  /// In vi, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileStudying.
  ///
  /// In vi, this message translates to:
  /// **'Đang học'**
  String get profileStudying;

  /// No description provided for @profileGeneral.
  ///
  /// In vi, this message translates to:
  /// **'Cài đặt chung'**
  String get profileGeneral;

  /// No description provided for @profileEdit.
  ///
  /// In vi, this message translates to:
  /// **'Chỉnh sửa hồ sơ'**
  String get profileEdit;

  /// No description provided for @profileLessonSettings.
  ///
  /// In vi, this message translates to:
  /// **'Cài đặt bài học'**
  String get profileLessonSettings;

  /// No description provided for @profileVoice.
  ///
  /// In vi, this message translates to:
  /// **'Giọng đọc'**
  String get profileVoice;

  /// No description provided for @profileAppearance.
  ///
  /// In vi, this message translates to:
  /// **'Giao diện'**
  String get profileAppearance;

  /// No description provided for @profileNotifications.
  ///
  /// In vi, this message translates to:
  /// **'Thông báo'**
  String get profileNotifications;

  /// No description provided for @profileSubscription.
  ///
  /// In vi, this message translates to:
  /// **'Gói đăng ký'**
  String get profileSubscription;

  /// No description provided for @profileRedeem.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mã ưu đãi'**
  String get profileRedeem;

  /// No description provided for @profileInvite.
  ///
  /// In vi, this message translates to:
  /// **'Mời bạn bè'**
  String get profileInvite;

  /// No description provided for @profileRate.
  ///
  /// In vi, this message translates to:
  /// **'Đánh giá ứng dụng'**
  String get profileRate;

  /// No description provided for @profileOther.
  ///
  /// In vi, this message translates to:
  /// **'Khác'**
  String get profileOther;

  /// No description provided for @profileFeedback.
  ///
  /// In vi, this message translates to:
  /// **'Gửi phản hồi'**
  String get profileFeedback;

  /// No description provided for @profileTerms.
  ///
  /// In vi, this message translates to:
  /// **'Điều khoản dịch vụ'**
  String get profileTerms;

  /// No description provided for @profilePrivacy.
  ///
  /// In vi, this message translates to:
  /// **'Chính sách quyền riêng tư'**
  String get profilePrivacy;

  /// No description provided for @notSignedIn.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa đăng nhập.'**
  String get notSignedIn;

  /// No description provided for @signOutTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đăng xuất?'**
  String get signOutTitle;

  /// No description provided for @signOutSynced.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu học đã được lưu vào tài khoản và sẽ bị xoá khỏi máy này.'**
  String get signOutSynced;

  /// No description provided for @signOutLocal.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu học trên máy này vẫn được giữ lại.'**
  String get signOutLocal;

  /// No description provided for @signOut.
  ///
  /// In vi, this message translates to:
  /// **'Đăng xuất'**
  String get signOut;

  /// No description provided for @cancel.
  ///
  /// In vi, this message translates to:
  /// **'Huỷ'**
  String get cancel;

  /// No description provided for @syncUnfinishedTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đồng bộ xong'**
  String get syncUnfinishedTitle;

  /// No description provided for @syncUnfinishedBody.
  ///
  /// In vi, this message translates to:
  /// **'Một số thay đổi chưa được lưu vào tài khoản và sẽ bị mất. Vẫn đăng xuất?'**
  String get syncUnfinishedBody;

  /// No description provided for @signOutAnyway.
  ///
  /// In vi, this message translates to:
  /// **'Vẫn đăng xuất'**
  String get signOutAnyway;

  /// No description provided for @cannotOpenHere.
  ///
  /// In vi, this message translates to:
  /// **'Thiết bị này chưa mở được mục này.'**
  String get cannotOpenHere;

  /// No description provided for @planFree.
  ///
  /// In vi, this message translates to:
  /// **'Free'**
  String get planFree;

  /// No description provided for @trialLine1.
  ///
  /// In vi, this message translates to:
  /// **'Nâng cấp để có giới hạn cao hơn'**
  String get trialLine1;

  /// No description provided for @trialLine2.
  ///
  /// In vi, this message translates to:
  /// **'Truy cập sớm các tính năng mới'**
  String get trialLine2;

  /// No description provided for @trialLine3.
  ///
  /// In vi, this message translates to:
  /// **'Mở khóa toàn bộ sức mạnh AI'**
  String get trialLine3;

  /// No description provided for @trialTitle.
  ///
  /// In vi, this message translates to:
  /// **'Dùng thử Hifive Plus'**
  String get trialTitle;

  /// No description provided for @upgrade.
  ///
  /// In vi, this message translates to:
  /// **'Upgrade'**
  String get upgrade;

  /// No description provided for @footerMotto.
  ///
  /// In vi, this message translates to:
  /// **'Học một chút mỗi ngày'**
  String get footerMotto;

  /// No description provided for @footerCredit.
  ///
  /// In vi, this message translates to:
  /// **'Develop and Design by Anz in VietNam'**
  String get footerCredit;

  /// No description provided for @redeemOffer.
  ///
  /// In vi, this message translates to:
  /// **'Redeem Offer'**
  String get redeemOffer;

  /// No description provided for @redeemCodeHint.
  ///
  /// In vi, this message translates to:
  /// **'Code'**
  String get redeemCodeHint;

  /// No description provided for @redeemLocalNote.
  ///
  /// In vi, this message translates to:
  /// **'Bản cục bộ không kết nối App Store hoặc đổi mã.'**
  String get redeemLocalNote;

  /// No description provided for @continueAction.
  ///
  /// In vi, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @optionalHint.
  ///
  /// In vi, this message translates to:
  /// **'Optional'**
  String get optionalHint;

  /// No description provided for @send.
  ///
  /// In vi, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @reviewLocalNote.
  ///
  /// In vi, this message translates to:
  /// **'Bản cục bộ không gửi đánh giá đi đâu cả.'**
  String get reviewLocalNote;

  /// No description provided for @writeReview.
  ///
  /// In vi, this message translates to:
  /// **'Write a Review'**
  String get writeReview;

  /// No description provided for @appCategoryEducation.
  ///
  /// In vi, this message translates to:
  /// **'Education'**
  String get appCategoryEducation;

  /// No description provided for @tapToRate.
  ///
  /// In vi, this message translates to:
  /// **'Tap to Rate:'**
  String get tapToRate;

  /// No description provided for @reviewTitleField.
  ///
  /// In vi, this message translates to:
  /// **'Title'**
  String get reviewTitleField;

  /// No description provided for @reviewBodyField.
  ///
  /// In vi, this message translates to:
  /// **'Review'**
  String get reviewBodyField;

  /// No description provided for @addNickname.
  ///
  /// In vi, this message translates to:
  /// **'Add Nickname'**
  String get addNickname;

  /// No description provided for @saveChanges.
  ///
  /// In vi, this message translates to:
  /// **'Lưu thay đổi'**
  String get saveChanges;

  /// No description provided for @displayName.
  ///
  /// In vi, this message translates to:
  /// **'Tên hiển thị'**
  String get displayName;

  /// No description provided for @emailAddress.
  ///
  /// In vi, this message translates to:
  /// **'Địa chỉ Email'**
  String get emailAddress;

  /// No description provided for @noEmail.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản không có email'**
  String get noEmail;

  /// No description provided for @signedInWith.
  ///
  /// In vi, this message translates to:
  /// **'Kết nối qua'**
  String get signedInWith;

  /// No description provided for @notSignedInShort.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đăng nhập'**
  String get notSignedInShort;

  /// No description provided for @connected.
  ///
  /// In vi, this message translates to:
  /// **'Đã kết nối'**
  String get connected;

  /// No description provided for @dangerZone.
  ///
  /// In vi, this message translates to:
  /// **'Vùng nguy hiểm'**
  String get dangerZone;

  /// No description provided for @deleteAccount.
  ///
  /// In vi, this message translates to:
  /// **'Xóa tài khoản'**
  String get deleteAccount;

  /// No description provided for @deleteAccountBody.
  ///
  /// In vi, this message translates to:
  /// **'Xóa vĩnh viễn tất cả dữ liệu của bạn'**
  String get deleteAccountBody;

  /// No description provided for @countryUS.
  ///
  /// In vi, this message translates to:
  /// **'United States'**
  String get countryUS;

  /// No description provided for @countryUK.
  ///
  /// In vi, this message translates to:
  /// **'United Kingdom'**
  String get countryUK;

  /// No description provided for @countryAU.
  ///
  /// In vi, this message translates to:
  /// **'Australia'**
  String get countryAU;

  /// No description provided for @voiceHowTo.
  ///
  /// In vi, this message translates to:
  /// **'Cách cài đặt giọng đọc'**
  String get voiceHowTo;

  /// No description provided for @voiceEngineBody.
  ///
  /// In vi, this message translates to:
  /// **'Hifive sử dụng công nghệ Neural Audio của Apple để mang lại trải nghiệm nghe tự nhiên và sống động nhất.'**
  String get voiceEngineBody;

  /// No description provided for @voiceModels.
  ///
  /// In vi, this message translates to:
  /// **'Voice Models'**
  String get voiceModels;

  /// No description provided for @voiceNormal.
  ///
  /// In vi, this message translates to:
  /// **'Normal'**
  String get voiceNormal;

  /// No description provided for @voiceStep1Title.
  ///
  /// In vi, this message translates to:
  /// **'Mở Cài đặt (Settings)'**
  String get voiceStep1Title;

  /// No description provided for @voiceStep1Body.
  ///
  /// In vi, this message translates to:
  /// **'Truy cập ứng dụng Cài đặt trên màn hình chính của iPhone.'**
  String get voiceStep1Body;

  /// No description provided for @voiceStep2Title.
  ///
  /// In vi, this message translates to:
  /// **'Vào Trợ năng (Accessibility)'**
  String get voiceStep2Title;

  /// No description provided for @voiceStep2Body.
  ///
  /// In vi, this message translates to:
  /// **'Tìm và chọn mục Trợ năng trong danh sách\ncài đặt.'**
  String get voiceStep2Body;

  /// No description provided for @voiceStep3Title.
  ///
  /// In vi, this message translates to:
  /// **'Mở Nội dung được đọc'**
  String get voiceStep3Title;

  /// No description provided for @voiceStep3Body.
  ///
  /// In vi, this message translates to:
  /// **'Chọn \'Đọc & Nói\' (Read & Speak) -> \'Giọng nói\' (Voices).'**
  String get voiceStep3Body;

  /// No description provided for @voiceStep4Title.
  ///
  /// In vi, this message translates to:
  /// **'Tải giọng Premium hoặc Enhanced'**
  String get voiceStep4Title;

  /// No description provided for @voiceStep4Body.
  ///
  /// In vi, this message translates to:
  /// **'Chọn \'Tiếng Anh\' (English) -> Chọn 1 giọng (ví dụ: Ava, Tom) -> Tải về bản \'Cao cấp\' (Premium) hoặc \'Nâng cao\' (Enhanced).'**
  String get voiceStep4Body;

  /// No description provided for @voiceHelpIntro.
  ///
  /// In vi, this message translates to:
  /// **'Để có trải nghiệm nghe tốt nhất, hãy tải về các gói giọng đọc Neural chất lượng cao từ Apple trên chính Iphone của bạn.'**
  String get voiceHelpIntro;

  /// No description provided for @appearanceTitle.
  ///
  /// In vi, this message translates to:
  /// **'Appearance'**
  String get appearanceTitle;

  /// No description provided for @styleRegular.
  ///
  /// In vi, this message translates to:
  /// **'Regular'**
  String get styleRegular;

  /// No description provided for @styleMono.
  ///
  /// In vi, this message translates to:
  /// **'Mono'**
  String get styleMono;

  /// No description provided for @styleMinimal.
  ///
  /// In vi, this message translates to:
  /// **'Minimal'**
  String get styleMinimal;

  /// No description provided for @styleGlass.
  ///
  /// In vi, this message translates to:
  /// **'Glass'**
  String get styleGlass;

  /// No description provided for @pushNotifications.
  ///
  /// In vi, this message translates to:
  /// **'Thông báo đẩy'**
  String get pushNotifications;

  /// No description provided for @notEnabledInSettings.
  ///
  /// In vi, this message translates to:
  /// **'Chưa bật trong Cài đặt'**
  String get notEnabledInSettings;

  /// No description provided for @cannotOpenSettings.
  ///
  /// In vi, this message translates to:
  /// **'Không mở được Cài đặt.'**
  String get cannotOpenSettings;

  /// No description provided for @settingsAction.
  ///
  /// In vi, this message translates to:
  /// **'Cài đặt'**
  String get settingsAction;

  /// No description provided for @smartReminders.
  ///
  /// In vi, this message translates to:
  /// **'Lịch nhắc thông minh'**
  String get smartReminders;

  /// No description provided for @smartRemindersBody.
  ///
  /// In vi, this message translates to:
  /// **'hifive tính trước từ nào sắp quên. Đến giờ nhắc, nếu có từ cần ôn bạn sẽ biết số từ và thời gian ôn ước tính; hôm nào không có, hifive gợi ý học vài từ mới.'**
  String get smartRemindersBody;

  /// No description provided for @lessonSettingsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Lesson Settings'**
  String get lessonSettingsTitle;

  /// No description provided for @inputColor.
  ///
  /// In vi, this message translates to:
  /// **'Màu ô nhập'**
  String get inputColor;

  /// No description provided for @hintSettings.
  ///
  /// In vi, this message translates to:
  /// **'Cài đặt gợi ý'**
  String get hintSettings;

  /// No description provided for @alwaysShowHints.
  ///
  /// In vi, this message translates to:
  /// **'Luôn hiển thị gợi ý'**
  String get alwaysShowHints;

  /// No description provided for @showHintsWithoutTap.
  ///
  /// In vi, this message translates to:
  /// **'Hiển thị từ gợi ý mà\nkhông cần chạm'**
  String get showHintsWithoutTap;

  /// No description provided for @typeTranslation.
  ///
  /// In vi, this message translates to:
  /// **'Nhập bản dịch của bạn...'**
  String get typeTranslation;

  /// No description provided for @chooseLevel.
  ///
  /// In vi, this message translates to:
  /// **'Chọn cấp độ'**
  String get chooseLevel;

  /// No description provided for @confirm.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận'**
  String get confirm;

  /// No description provided for @cefrBody.
  ///
  /// In vi, this message translates to:
  /// **'Khung tham chiếu ngôn ngữ chung châu Âu (CEFR) chia trình độ thành 6 cấp, từ người mới bắt đầu đến thành thạo.'**
  String get cefrBody;

  /// No description provided for @levelAiNote.
  ///
  /// In vi, this message translates to:
  /// **'AI sẽ tạo ra các bài viết dựa theo trình độ của bạn, hãy chọn mức độ phù hợp nhất.'**
  String get levelAiNote;

  /// No description provided for @yourLevel.
  ///
  /// In vi, this message translates to:
  /// **'Trình độ của bạn'**
  String get yourLevel;

  /// No description provided for @noCourses.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có khoá học'**
  String get noCourses;

  /// No description provided for @comeBackLater.
  ///
  /// In vi, this message translates to:
  /// **'Hãy quay lại sau.'**
  String get comeBackLater;

  /// No description provided for @studyLanguage.
  ///
  /// In vi, this message translates to:
  /// **'Ngôn ngữ học'**
  String get studyLanguage;

  /// No description provided for @chooseStudyLanguage.
  ///
  /// In vi, this message translates to:
  /// **'Chọn ngôn ngữ học'**
  String get chooseStudyLanguage;

  /// No description provided for @studyLanguageBody.
  ///
  /// In vi, this message translates to:
  /// **'Hifive hiện hỗ trợ lên tới 4 ngôn ngữ và sẽ mở rộng thêm trong tương lai.'**
  String get studyLanguageBody;

  /// No description provided for @languagesSection.
  ///
  /// In vi, this message translates to:
  /// **'Ngôn ngữ'**
  String get languagesSection;

  /// No description provided for @currentLevel.
  ///
  /// In vi, this message translates to:
  /// **'TRÌNH ĐỘ HIỆN TẠI'**
  String get currentLevel;

  /// No description provided for @languageSoonTag.
  ///
  /// In vi, this message translates to:
  /// **'Coming soon'**
  String get languageSoonTag;

  /// No description provided for @continueWithApple.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục với Apple'**
  String get continueWithApple;

  /// No description provided for @continueWithGoogle.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục với Google'**
  String get continueWithGoogle;

  /// No description provided for @introPage.
  ///
  /// In vi, this message translates to:
  /// **'Giới thiệu {index} trên {count}'**
  String introPage(int index, int count);

  /// No description provided for @agreePrefix.
  ///
  /// In vi, this message translates to:
  /// **'Khi tiếp tục, bạn đồng ý với '**
  String get agreePrefix;

  /// No description provided for @agreeTerms.
  ///
  /// In vi, this message translates to:
  /// **'Điều khoản'**
  String get agreeTerms;

  /// No description provided for @agreeAnd.
  ///
  /// In vi, this message translates to:
  /// **' và '**
  String get agreeAnd;

  /// No description provided for @agreeSuffix.
  ///
  /// In vi, this message translates to:
  /// **''**
  String get agreeSuffix;

  /// No description provided for @cannotOpenTerms.
  ///
  /// In vi, this message translates to:
  /// **'Không mở được điều khoản dịch vụ.'**
  String get cannotOpenTerms;

  /// No description provided for @loadingYourData.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải dữ liệu của bạn'**
  String get loadingYourData;

  /// No description provided for @loadingYourDataDetail.
  ///
  /// In vi, this message translates to:
  /// **'Lấy tiến độ từ tài khoản về thiết bị này.'**
  String get loadingYourDataDetail;

  /// No description provided for @signingIn.
  ///
  /// In vi, this message translates to:
  /// **'Đang đăng nhập'**
  String get signingIn;

  /// No description provided for @authWrongCredentials.
  ///
  /// In vi, this message translates to:
  /// **'Email hoặc mật khẩu không đúng.'**
  String get authWrongCredentials;

  /// No description provided for @authEmailInUse.
  ///
  /// In vi, this message translates to:
  /// **'Email này đã có tài khoản. Hãy đăng nhập.'**
  String get authEmailInUse;

  /// No description provided for @authWeakPassword.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu cần ít nhất 6 ký tự.'**
  String get authWeakPassword;

  /// No description provided for @authInvalidEmail.
  ///
  /// In vi, this message translates to:
  /// **'Email không hợp lệ.'**
  String get authInvalidEmail;

  /// No description provided for @authTooManyRequests.
  ///
  /// In vi, this message translates to:
  /// **'Bạn thử quá nhiều lần. Vui lòng đợi một lát.'**
  String get authTooManyRequests;

  /// No description provided for @authNetwork.
  ///
  /// In vi, this message translates to:
  /// **'Không có kết nối mạng. Vui lòng thử lại.'**
  String get authNetwork;

  /// No description provided for @authUnavailable.
  ///
  /// In vi, this message translates to:
  /// **'Cách đăng nhập này chưa được bật.'**
  String get authUnavailable;

  /// No description provided for @authUnknown.
  ///
  /// In vi, this message translates to:
  /// **'Không đăng nhập được. Vui lòng thử lại.'**
  String get authUnknown;

  /// No description provided for @sceneWritingTitle.
  ///
  /// In vi, this message translates to:
  /// **'Viết thật nhiều,\nsửa từng câu'**
  String get sceneWritingTitle;

  /// No description provided for @sceneWritingBody.
  ///
  /// In vi, this message translates to:
  /// **'Viết bằng ngôn ngữ bạn học, nhận góp ý ngay cho từng câu.'**
  String get sceneWritingBody;

  /// No description provided for @sceneChatTitle.
  ///
  /// In vi, this message translates to:
  /// **'Trò chuyện\nkhông sợ sai'**
  String get sceneChatTitle;

  /// No description provided for @sceneChatBody.
  ///
  /// In vi, this message translates to:
  /// **'Luyện hội thoại theo tình huống, lỗi được chỉ ra nhẹ nhàng.'**
  String get sceneChatBody;

  /// No description provided for @sceneWordsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhớ từ mới\nlâu hơn'**
  String get sceneWordsTitle;

  /// No description provided for @sceneWordsBody.
  ///
  /// In vi, this message translates to:
  /// **'Bộ thẻ nhắc bạn ôn lại đúng lúc sắp quên.'**
  String get sceneWordsBody;

  /// No description provided for @demoSourceLanguage.
  ///
  /// In vi, this message translates to:
  /// **'TIẾNG VIỆT'**
  String get demoSourceLanguage;

  /// No description provided for @demoSourceSentence.
  ///
  /// In vi, this message translates to:
  /// **'Cuối tuần này mình đi biển nhé!'**
  String get demoSourceSentence;

  /// No description provided for @demoYouWrote.
  ///
  /// In vi, this message translates to:
  /// **'BẠN VIẾT'**
  String get demoYouWrote;

  /// No description provided for @demoNatural.
  ///
  /// In vi, this message translates to:
  /// **'Tự nhiên · 96'**
  String get demoNatural;

  /// No description provided for @demoPastTense.
  ///
  /// In vi, this message translates to:
  /// **'Quá khứ: go → went'**
  String get demoPastTense;

  /// No description provided for @demoRememberMeaning.
  ///
  /// In vi, this message translates to:
  /// **'ghi nhớ'**
  String get demoRememberMeaning;

  /// No description provided for @rateHard.
  ///
  /// In vi, this message translates to:
  /// **'Khó'**
  String get rateHard;

  /// No description provided for @rateOkay.
  ///
  /// In vi, this message translates to:
  /// **'Ổn'**
  String get rateOkay;

  /// No description provided for @rateEasy.
  ///
  /// In vi, this message translates to:
  /// **'Dễ'**
  String get rateEasy;

  /// No description provided for @reviewInDays.
  ///
  /// In vi, this message translates to:
  /// **'Ôn lại sau {count} ngày'**
  String reviewInDays(int count);

  /// No description provided for @preparingSavingProfile.
  ///
  /// In vi, this message translates to:
  /// **'Đang lưu hồ sơ của {name}'**
  String preparingSavingProfile(String name);

  /// No description provided for @preparingChoosingLessons.
  ///
  /// In vi, this message translates to:
  /// **'Chọn bài học trình độ {level}'**
  String preparingChoosingLessons(String level);

  /// No description provided for @preparingSorting.
  ///
  /// In vi, this message translates to:
  /// **'Sắp xếp theo mục tiêu của bạn'**
  String get preparingSorting;

  /// No description provided for @preparingDetail.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ một chút nữa thôi.'**
  String get preparingDetail;

  /// No description provided for @finish.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn tất'**
  String get finish;

  /// No description provided for @continueStep.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục'**
  String get continueStep;

  /// No description provided for @stepOf.
  ///
  /// In vi, this message translates to:
  /// **'Bước {step} trên {count}'**
  String stepOf(int step, int count);

  /// No description provided for @nameStepTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chào bạn!'**
  String get nameStepTitle;

  /// No description provided for @nameStepAccent.
  ///
  /// In vi, this message translates to:
  /// **'Bạn tên là gì?'**
  String get nameStepAccent;

  /// No description provided for @nameStepBody.
  ///
  /// In vi, this message translates to:
  /// **'Hifive sẽ gọi bạn bằng tên này. Bạn có thể đổi trong Hồ sơ.'**
  String get nameStepBody;

  /// No description provided for @yourName.
  ///
  /// In vi, this message translates to:
  /// **'Tên của bạn'**
  String get yourName;

  /// No description provided for @levelLineA1.
  ///
  /// In vi, this message translates to:
  /// **'Biết vài từ và câu chào hỏi.'**
  String get levelLineA1;

  /// No description provided for @levelLineA2.
  ///
  /// In vi, this message translates to:
  /// **'Viết được câu đơn giản về bản thân.'**
  String get levelLineA2;

  /// No description provided for @levelLineB1.
  ///
  /// In vi, this message translates to:
  /// **'Viết được đoạn ngắn về chủ đề quen thuộc.'**
  String get levelLineB1;

  /// No description provided for @levelLineB2.
  ///
  /// In vi, this message translates to:
  /// **'Nêu quan điểm khá tự nhiên, có lập luận.'**
  String get levelLineB2;

  /// No description provided for @levelLineC1.
  ///
  /// In vi, this message translates to:
  /// **'Viết mạch lạc cho học tập và công việc.'**
  String get levelLineC1;

  /// No description provided for @levelLineC2.
  ///
  /// In vi, this message translates to:
  /// **'Gần như người bản ngữ.'**
  String get levelLineC2;

  /// No description provided for @levelStepTitle.
  ///
  /// In vi, this message translates to:
  /// **'Trình độ hiện tại'**
  String get levelStepTitle;

  /// No description provided for @levelStepAccent.
  ///
  /// In vi, this message translates to:
  /// **'của bạn là gì?'**
  String get levelStepAccent;

  /// No description provided for @levelStepBody.
  ///
  /// In vi, this message translates to:
  /// **'Bài học bắt đầu từ mức này. Chưa chắc thì chọn thấp hơn một bậc.'**
  String get levelStepBody;

  /// No description provided for @goalDaily.
  ///
  /// In vi, this message translates to:
  /// **'Giao tiếp'**
  String get goalDaily;

  /// No description provided for @goalDailyBody.
  ///
  /// In vi, this message translates to:
  /// **'Trò chuyện hằng ngày'**
  String get goalDailyBody;

  /// No description provided for @goalTravel.
  ///
  /// In vi, this message translates to:
  /// **'Du lịch'**
  String get goalTravel;

  /// No description provided for @goalTravelBody.
  ///
  /// In vi, this message translates to:
  /// **'Hỏi đường, gọi món'**
  String get goalTravelBody;

  /// No description provided for @goalWork.
  ///
  /// In vi, this message translates to:
  /// **'Công việc'**
  String get goalWork;

  /// No description provided for @goalWorkBody.
  ///
  /// In vi, this message translates to:
  /// **'Email, họp, thuyết trình'**
  String get goalWorkBody;

  /// No description provided for @goalExam.
  ///
  /// In vi, this message translates to:
  /// **'Thi chứng chỉ'**
  String get goalExam;

  /// No description provided for @goalExamBody.
  ///
  /// In vi, this message translates to:
  /// **'IELTS, TOEIC, TOEFL'**
  String get goalExamBody;

  /// No description provided for @goalStudy.
  ///
  /// In vi, this message translates to:
  /// **'Du học'**
  String get goalStudy;

  /// No description provided for @goalStudyBody.
  ///
  /// In vi, this message translates to:
  /// **'Bài giảng, bài luận'**
  String get goalStudyBody;

  /// No description provided for @goalWriting.
  ///
  /// In vi, this message translates to:
  /// **'Viết tốt hơn'**
  String get goalWriting;

  /// No description provided for @goalWritingBody.
  ///
  /// In vi, this message translates to:
  /// **'Câu rõ ý, ít lỗi'**
  String get goalWritingBody;

  /// No description provided for @goalMedia.
  ///
  /// In vi, this message translates to:
  /// **'Phim và nhạc'**
  String get goalMedia;

  /// No description provided for @goalMediaBody.
  ///
  /// In vi, this message translates to:
  /// **'Hiểu không cần phụ đề'**
  String get goalMediaBody;

  /// No description provided for @goalFamily.
  ///
  /// In vi, this message translates to:
  /// **'Cùng gia đình'**
  String get goalFamily;

  /// No description provided for @goalFamilyBody.
  ///
  /// In vi, this message translates to:
  /// **'Học cùng con, người thân'**
  String get goalFamilyBody;

  /// No description provided for @goalStepTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bạn học'**
  String get goalStepTitle;

  /// No description provided for @goalStepAccent.
  ///
  /// In vi, this message translates to:
  /// **'để làm gì?'**
  String get goalStepAccent;

  /// No description provided for @goalPickUpTo.
  ///
  /// In vi, this message translates to:
  /// **'Chọn tối đa {max} mục tiêu.'**
  String goalPickUpTo(int max);

  /// No description provided for @goalPicked.
  ///
  /// In vi, this message translates to:
  /// **'Đã chọn {count}/{max} mục tiêu.'**
  String goalPicked(int count, int max);

  /// No description provided for @welcomeStepTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chào mừng'**
  String get welcomeStepTitle;

  /// No description provided for @welcomeStepAccent.
  ///
  /// In vi, this message translates to:
  /// **'đến với Hifive'**
  String get welcomeStepAccent;

  /// No description provided for @welcomeStepBody.
  ///
  /// In vi, this message translates to:
  /// **'Học ngoại ngữ bằng cách viết, nói và ôn từ mỗi ngày. Mỗi lượt ôn và mỗi phiên tập trung trồng thêm cây trong vườn của bạn.'**
  String get welcomeStepBody;

  /// No description provided for @practiceWriting.
  ///
  /// In vi, this message translates to:
  /// **'Viết đoạn văn'**
  String get practiceWriting;

  /// No description provided for @practiceWritingBody.
  ///
  /// In vi, this message translates to:
  /// **'Dịch và viết lại từng câu theo chủ đề bạn thích.'**
  String get practiceWritingBody;

  /// No description provided for @practiceGrammar.
  ///
  /// In vi, this message translates to:
  /// **'Sửa câu'**
  String get practiceGrammar;

  /// No description provided for @practiceGrammarBody.
  ///
  /// In vi, this message translates to:
  /// **'Câu ngắn, sửa nhanh, hiểu vì sao sai.'**
  String get practiceGrammarBody;

  /// No description provided for @practiceChat.
  ///
  /// In vi, this message translates to:
  /// **'Hội thoại'**
  String get practiceChat;

  /// No description provided for @practiceChatBody.
  ///
  /// In vi, this message translates to:
  /// **'Đóng vai trong những tình huống thật.'**
  String get practiceChatBody;

  /// No description provided for @practiceCards.
  ///
  /// In vi, this message translates to:
  /// **'Thẻ từ vựng'**
  String get practiceCards;

  /// No description provided for @practiceCardsBody.
  ///
  /// In vi, this message translates to:
  /// **'Lưu từ mới, ôn đúng lúc sắp quên.'**
  String get practiceCardsBody;

  /// No description provided for @practiceGarden.
  ///
  /// In vi, this message translates to:
  /// **'Vườn và tập trung'**
  String get practiceGarden;

  /// No description provided for @practiceGardenBody.
  ///
  /// In vi, this message translates to:
  /// **'Ôn từ và hẹn giờ tập trung để trồng cây.'**
  String get practiceGardenBody;

  /// No description provided for @gardenStepTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ôn từ mỗi ngày,'**
  String get gardenStepTitle;

  /// No description provided for @gardenStepAccent.
  ///
  /// In vi, this message translates to:
  /// **'vườn xanh dần'**
  String get gardenStepAccent;

  /// No description provided for @gardenStepBody.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi từ mới hoặc đến hạn bạn ôn là một giọt nước, tối đa 5 giọt mỗi ngày. Tưới đủ 3 ngày là một cây mọc trong vườn.'**
  String get gardenStepBody;

  /// No description provided for @gardenDemoCaps.
  ///
  /// In vi, this message translates to:
  /// **'CÂY HỌC ĐANG LỚN'**
  String get gardenDemoCaps;

  /// No description provided for @gardenDemoSpecies.
  ///
  /// In vi, this message translates to:
  /// **'{species} · Đổi'**
  String gardenDemoSpecies(String species);

  /// No description provided for @gardenDemoDay.
  ///
  /// In vi, this message translates to:
  /// **'Ngày {n}'**
  String gardenDemoDay(int n);

  /// No description provided for @gardenDemoNextDay.
  ///
  /// In vi, this message translates to:
  /// **'Đủ 5 giọt hôm nay · sang ngày mới'**
  String get gardenDemoNextDay;

  /// No description provided for @gardenDemoPlanted.
  ///
  /// In vi, this message translates to:
  /// **'Một cây {species} đã mọc trong vườn'**
  String gardenDemoPlanted(String species);

  /// No description provided for @gardenDemoCollection.
  ///
  /// In vi, this message translates to:
  /// **'30 loài cây từ Việt Nam và khắp nơi, mở khoá dần khi bạn học đều.'**
  String get gardenDemoCollection;

  /// No description provided for @focusStepTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đặt máy xuống,'**
  String get focusStepTitle;

  /// No description provided for @focusStepAccent.
  ///
  /// In vi, this message translates to:
  /// **'cây lớn dần'**
  String get focusStepAccent;

  /// No description provided for @focusStepBody.
  ///
  /// In vi, this message translates to:
  /// **'Hẹn giờ khi học, viết hay làm việc. Cây lớn theo thời gian bạn tập trung, và héo nếu bạn rời Hifive quá 30 giây.'**
  String get focusStepBody;

  /// No description provided for @focusDemoTry.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu thử'**
  String get focusDemoTry;

  /// No description provided for @focusDemoLeave.
  ///
  /// In vi, this message translates to:
  /// **'Thử rời ứng dụng'**
  String get focusDemoLeave;

  /// No description provided for @focusDemoReturn.
  ///
  /// In vi, this message translates to:
  /// **'Quay lại Hifive'**
  String get focusDemoReturn;

  /// No description provided for @focusDemoWarnBody.
  ///
  /// In vi, this message translates to:
  /// **'Quay lại Hifive trong {seconds} giây để giữ cây.'**
  String focusDemoWarnBody(int seconds);

  /// No description provided for @focusDemoAgain.
  ///
  /// In vi, this message translates to:
  /// **'Thử lại'**
  String get focusDemoAgain;

  /// No description provided for @focusFactShieldTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tự chặn ứng dụng khác'**
  String get focusFactShieldTitle;

  /// No description provided for @focusFactShieldBody.
  ///
  /// In vi, this message translates to:
  /// **'Bấm Bắt đầu là các ứng dụng gây xao nhãng bị chặn đến hết phiên.'**
  String get focusFactShieldBody;

  /// No description provided for @focusFactLockTitle.
  ///
  /// In vi, this message translates to:
  /// **'Khoá màn hình vẫn tính'**
  String get focusFactLockTitle;

  /// No description provided for @focusFactLockBody.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ mở ứng dụng khác mới làm cây héo.'**
  String get focusFactLockBody;

  /// No description provided for @preparingSeeding.
  ///
  /// In vi, this message translates to:
  /// **'Gieo hạt cho cây học đầu tiên'**
  String get preparingSeeding;

  /// No description provided for @tapForNextWay.
  ///
  /// In vi, this message translates to:
  /// **'Chạm để xem cách học tiếp theo'**
  String get tapForNextWay;

  /// No description provided for @cardsStepTitle.
  ///
  /// In vi, this message translates to:
  /// **'Lưu từ mới mọi lúc,'**
  String get cardsStepTitle;

  /// No description provided for @cardsStepAccent.
  ///
  /// In vi, this message translates to:
  /// **'ôn đúng lúc sắp quên'**
  String get cardsStepAccent;

  /// No description provided for @cardsStepBody.
  ///
  /// In vi, this message translates to:
  /// **'Lưu từ ngay khi học và ôn lại bằng bộ thẻ. Chạm vào thẻ để lật, rồi cho Hifive biết bạn đã nhớ chưa.'**
  String get cardsStepBody;

  /// No description provided for @posAdjective.
  ///
  /// In vi, this message translates to:
  /// **'TÍNH TỪ'**
  String get posAdjective;

  /// No description provided for @posNoun.
  ///
  /// In vi, this message translates to:
  /// **'DANH TỪ'**
  String get posNoun;

  /// No description provided for @posVerb.
  ///
  /// In vi, this message translates to:
  /// **'ĐỘNG TỪ'**
  String get posVerb;

  /// No description provided for @meaningCurious.
  ///
  /// In vi, this message translates to:
  /// **'tò mò'**
  String get meaningCurious;

  /// No description provided for @meaningJourney.
  ///
  /// In vi, this message translates to:
  /// **'chuyến đi'**
  String get meaningJourney;

  /// No description provided for @meaningImprove.
  ///
  /// In vi, this message translates to:
  /// **'cải thiện'**
  String get meaningImprove;

  /// No description provided for @meaningBrave.
  ///
  /// In vi, this message translates to:
  /// **'dũng cảm'**
  String get meaningBrave;

  /// No description provided for @reviewTomorrow.
  ///
  /// In vi, this message translates to:
  /// **'Ôn lại vào ngày mai'**
  String get reviewTomorrow;

  /// No description provided for @tapToFlip.
  ///
  /// In vi, this message translates to:
  /// **'Chạm để lật'**
  String get tapToFlip;

  /// No description provided for @tapToFlipCaps.
  ///
  /// In vi, this message translates to:
  /// **'CHẠM ĐỂ LẬT'**
  String get tapToFlipCaps;

  /// No description provided for @listenTo.
  ///
  /// In vi, this message translates to:
  /// **'Nghe \"{word}\"'**
  String listenTo(String word);

  /// No description provided for @notRemembered.
  ///
  /// In vi, this message translates to:
  /// **'Chưa nhớ'**
  String get notRemembered;

  /// No description provided for @remembered.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhớ'**
  String get remembered;

  /// No description provided for @demoWriteTitle.
  ///
  /// In vi, this message translates to:
  /// **'Viết một câu,'**
  String get demoWriteTitle;

  /// No description provided for @demoWriteAccent.
  ///
  /// In vi, this message translates to:
  /// **'nhận góp ý ngay'**
  String get demoWriteAccent;

  /// No description provided for @demoWriteBody.
  ///
  /// In vi, this message translates to:
  /// **'Hifive chấm từng câu bạn viết và chỉ cách nói tự nhiên hơn. Thử chấm câu dưới đây.'**
  String get demoWriteBody;

  /// No description provided for @demoTranslateToEnglish.
  ///
  /// In vi, this message translates to:
  /// **'DỊCH SANG TIẾNG ANH'**
  String get demoTranslateToEnglish;

  /// No description provided for @demoWriteSource.
  ///
  /// In vi, this message translates to:
  /// **'Tôi đã sống ở Đà Nẵng ba năm.'**
  String get demoWriteSource;

  /// No description provided for @scoreIt.
  ///
  /// In vi, this message translates to:
  /// **'Chấm điểm'**
  String get scoreIt;

  /// No description provided for @scored.
  ///
  /// In vi, this message translates to:
  /// **'Đã chấm'**
  String get scored;

  /// No description provided for @scoring.
  ///
  /// In vi, this message translates to:
  /// **'Đang chấm'**
  String get scoring;

  /// No description provided for @scoringEllipsis.
  ///
  /// In vi, this message translates to:
  /// **'Đang chấm...'**
  String get scoringEllipsis;

  /// No description provided for @almostRight.
  ///
  /// In vi, this message translates to:
  /// **'Gần đúng'**
  String get almostRight;

  /// No description provided for @correctSentenceCaps.
  ///
  /// In vi, this message translates to:
  /// **'CÂU ĐÚNG'**
  String get correctSentenceCaps;

  /// No description provided for @explanationCaps.
  ///
  /// In vi, this message translates to:
  /// **'GIẢI THÍCH'**
  String get explanationCaps;

  /// No description provided for @demoWriteExplanation.
  ///
  /// In vi, this message translates to:
  /// **'Việc bắt đầu trong quá khứ và vẫn còn tiếp diễn nên dùng thì hiện tại hoàn thành.'**
  String get demoWriteExplanation;

  /// No description provided for @demoGrammarTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sửa lỗi ngữ pháp'**
  String get demoGrammarTitle;

  /// No description provided for @demoGrammarAccent.
  ///
  /// In vi, this message translates to:
  /// **'trong từng câu'**
  String get demoGrammarAccent;

  /// No description provided for @demoGrammarBody.
  ///
  /// In vi, this message translates to:
  /// **'Câu ngắn, giải thích rõ, để lỗi quen không lặp lại. Chọn từ đúng cho chỗ trống.'**
  String get demoGrammarBody;

  /// No description provided for @fillTheBlankCaps.
  ///
  /// In vi, this message translates to:
  /// **'ĐIỀN VÀO CHỖ TRỐNG'**
  String get fillTheBlankCaps;

  /// No description provided for @correctExclaim.
  ///
  /// In vi, this message translates to:
  /// **'Chính xác!'**
  String get correctExclaim;

  /// No description provided for @notQuiteTryAgain.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đúng, thử lại nhé'**
  String get notQuiteTryAgain;

  /// No description provided for @demoGrammarRule.
  ///
  /// In vi, this message translates to:
  /// **'Chủ ngữ số ít (she) ở thì hiện tại đơn thì động từ thêm -s hoặc -es.'**
  String get demoGrammarRule;

  /// No description provided for @demoGrammarHint.
  ///
  /// In vi, this message translates to:
  /// **'Gợi ý: \"every day\" là thói quen, và chủ ngữ là \"she\".'**
  String get demoGrammarHint;

  /// No description provided for @demoChatPolite.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sự hơn: \"Could I have a coffee, please?\"'**
  String get demoChatPolite;

  /// No description provided for @demoChatTitle.
  ///
  /// In vi, this message translates to:
  /// **'Luyện nói'**
  String get demoChatTitle;

  /// No description provided for @demoChatAccent.
  ///
  /// In vi, this message translates to:
  /// **'như ngoài đời'**
  String get demoChatAccent;

  /// No description provided for @demoChatBody.
  ///
  /// In vi, this message translates to:
  /// **'Luyện nói theo tình huống thật. Chọn một câu để trả lời.'**
  String get demoChatBody;

  /// No description provided for @hint.
  ///
  /// In vi, this message translates to:
  /// **'Gợi ý'**
  String get hint;

  /// No description provided for @noDecks.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có bộ thẻ'**
  String get noDecks;

  /// No description provided for @noDecksBody.
  ///
  /// In vi, this message translates to:
  /// **'Thêm bộ từ vựng đầu tiên của bạn.'**
  String get noDecksBody;

  /// No description provided for @addDeck.
  ///
  /// In vi, this message translates to:
  /// **'Thêm bộ thẻ'**
  String get addDeck;

  /// No description provided for @newDeck.
  ///
  /// In vi, this message translates to:
  /// **'New Deck'**
  String get newDeck;

  /// No description provided for @topicNameCaps.
  ///
  /// In vi, this message translates to:
  /// **'TOPIC NAME'**
  String get topicNameCaps;

  /// No description provided for @topicNameHint.
  ///
  /// In vi, this message translates to:
  /// **'Space, Cooking, Travel...'**
  String get topicNameHint;

  /// No description provided for @wordsUnit.
  ///
  /// In vi, this message translates to:
  /// **'words'**
  String get wordsUnit;

  /// No description provided for @wordsToGenerateCaps.
  ///
  /// In vi, this message translates to:
  /// **'WORDS TO GENERATE'**
  String get wordsToGenerateCaps;

  /// No description provided for @topicSuggestCaps.
  ///
  /// In vi, this message translates to:
  /// **'CHỦ ĐỀ CÓ SẴN'**
  String get topicSuggestCaps;

  /// No description provided for @deckFromTopic.
  ///
  /// In vi, this message translates to:
  /// **'Từ điển theo chủ đề'**
  String get deckFromTopic;

  /// No description provided for @topicPeople.
  ///
  /// In vi, this message translates to:
  /// **'Con người'**
  String get topicPeople;

  /// No description provided for @topicFeelings.
  ///
  /// In vi, this message translates to:
  /// **'Cảm xúc'**
  String get topicFeelings;

  /// No description provided for @topicWork.
  ///
  /// In vi, this message translates to:
  /// **'Công việc'**
  String get topicWork;

  /// No description provided for @topicEducation.
  ///
  /// In vi, this message translates to:
  /// **'Giáo dục'**
  String get topicEducation;

  /// No description provided for @topicPlaces.
  ///
  /// In vi, this message translates to:
  /// **'Địa điểm'**
  String get topicPlaces;

  /// No description provided for @topicHome.
  ///
  /// In vi, this message translates to:
  /// **'Nhà cửa'**
  String get topicHome;

  /// No description provided for @topicClothes.
  ///
  /// In vi, this message translates to:
  /// **'Quần áo'**
  String get topicClothes;

  /// No description provided for @topicBody.
  ///
  /// In vi, this message translates to:
  /// **'Cơ thể'**
  String get topicBody;

  /// No description provided for @topicSports.
  ///
  /// In vi, this message translates to:
  /// **'Thể thao'**
  String get topicSports;

  /// No description provided for @topicArts.
  ///
  /// In vi, this message translates to:
  /// **'Nghệ thuật'**
  String get topicArts;

  /// No description provided for @topicAnimals.
  ///
  /// In vi, this message translates to:
  /// **'Động vật'**
  String get topicAnimals;

  /// No description provided for @topicNature.
  ///
  /// In vi, this message translates to:
  /// **'Thiên nhiên'**
  String get topicNature;

  /// No description provided for @topicScience.
  ///
  /// In vi, this message translates to:
  /// **'Khoa học'**
  String get topicScience;

  /// No description provided for @topicTechnology.
  ///
  /// In vi, this message translates to:
  /// **'Công nghệ'**
  String get topicTechnology;

  /// No description provided for @topicMoney.
  ///
  /// In vi, this message translates to:
  /// **'Tiền bạc'**
  String get topicMoney;

  /// No description provided for @topicPolitics.
  ///
  /// In vi, this message translates to:
  /// **'Chính trị'**
  String get topicPolitics;

  /// No description provided for @topicLaw.
  ///
  /// In vi, this message translates to:
  /// **'Pháp luật'**
  String get topicLaw;

  /// No description provided for @topicMilitary.
  ///
  /// In vi, this message translates to:
  /// **'Quân sự'**
  String get topicMilitary;

  /// No description provided for @topicReligion.
  ///
  /// In vi, this message translates to:
  /// **'Tôn giáo'**
  String get topicReligion;

  /// No description provided for @topicLanguage.
  ///
  /// In vi, this message translates to:
  /// **'Ngôn ngữ'**
  String get topicLanguage;

  /// No description provided for @topicTime.
  ///
  /// In vi, this message translates to:
  /// **'Thời gian'**
  String get topicTime;

  /// No description provided for @topicNumbers.
  ///
  /// In vi, this message translates to:
  /// **'Con số'**
  String get topicNumbers;

  /// No description provided for @generateDeck.
  ///
  /// In vi, this message translates to:
  /// **'Tạo bằng AI'**
  String get generateDeck;

  /// No description provided for @sortNewest.
  ///
  /// In vi, this message translates to:
  /// **'Newest'**
  String get sortNewest;

  /// No description provided for @sortOldest.
  ///
  /// In vi, this message translates to:
  /// **'Oldest'**
  String get sortOldest;

  /// No description provided for @sortAZ.
  ///
  /// In vi, this message translates to:
  /// **'A-Z'**
  String get sortAZ;

  /// No description provided for @filterAll.
  ///
  /// In vi, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filters.
  ///
  /// In vi, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @filterNotStudied.
  ///
  /// In vi, this message translates to:
  /// **'Not studied'**
  String get filterNotStudied;

  /// No description provided for @filterLearning.
  ///
  /// In vi, this message translates to:
  /// **'Learning'**
  String get filterLearning;

  /// No description provided for @filterMastered.
  ///
  /// In vi, this message translates to:
  /// **'Mastered'**
  String get filterMastered;

  /// No description provided for @restartDeck.
  ///
  /// In vi, this message translates to:
  /// **'Học lại từ đầu'**
  String get restartDeck;

  /// No description provided for @restartDeckTitle.
  ///
  /// In vi, this message translates to:
  /// **'Học lại từ đầu?'**
  String get restartDeckTitle;

  /// No description provided for @restartDeckBody.
  ///
  /// In vi, this message translates to:
  /// **'Đặt lại lịch ôn của bộ thẻ cục bộ này?'**
  String get restartDeckBody;

  /// No description provided for @resetAction.
  ///
  /// In vi, this message translates to:
  /// **'Đặt lại'**
  String get resetAction;

  /// No description provided for @deckOptions.
  ///
  /// In vi, this message translates to:
  /// **'Tùy chọn bộ thẻ'**
  String get deckOptions;

  /// No description provided for @reviewAll.
  ///
  /// In vi, this message translates to:
  /// **'Ôn tập tất cả'**
  String get reviewAll;

  /// No description provided for @reviewDue.
  ///
  /// In vi, this message translates to:
  /// **'Ôn tập ({count})'**
  String reviewDue(int count);

  /// No description provided for @searchCards.
  ///
  /// In vi, this message translates to:
  /// **'Tìm kiếm thẻ'**
  String get searchCards;

  /// No description provided for @searchWordsHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm kiếm từ vựng...'**
  String get searchWordsHint;

  /// No description provided for @cancelEn.
  ///
  /// In vi, this message translates to:
  /// **'Cancel'**
  String get cancelEn;

  /// No description provided for @statNew.
  ///
  /// In vi, this message translates to:
  /// **'Mới'**
  String get statNew;

  /// No description provided for @statLearning.
  ///
  /// In vi, this message translates to:
  /// **'Đang học'**
  String get statLearning;

  /// No description provided for @statReview.
  ///
  /// In vi, this message translates to:
  /// **'Ôn tập'**
  String get statReview;

  /// No description provided for @deckProgress.
  ///
  /// In vi, this message translates to:
  /// **'Deck Progress'**
  String get deckProgress;

  /// No description provided for @cardsCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} cards'**
  String cardsCount(int count);

  /// No description provided for @pillNew.
  ///
  /// In vi, this message translates to:
  /// **'MỚI'**
  String get pillNew;

  /// No description provided for @pillLearning.
  ///
  /// In vi, this message translates to:
  /// **'ĐANG HỌC'**
  String get pillLearning;

  /// No description provided for @pillReview.
  ///
  /// In vi, this message translates to:
  /// **'ÔN TẬP'**
  String get pillReview;

  /// No description provided for @pronounceWord.
  ///
  /// In vi, this message translates to:
  /// **'Phát âm {word}'**
  String pronounceWord(String word);

  /// No description provided for @pronounce.
  ///
  /// In vi, this message translates to:
  /// **'Phát âm'**
  String get pronounce;

  /// No description provided for @example.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ'**
  String get example;

  /// No description provided for @excellent.
  ///
  /// In vi, this message translates to:
  /// **'Xuất sắc!'**
  String get excellent;

  /// No description provided for @masteredMost.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã nắm vững hầu hết các thẻ!'**
  String get masteredMost;

  /// No description provided for @seen.
  ///
  /// In vi, this message translates to:
  /// **'Đã xem'**
  String get seen;

  /// No description provided for @known.
  ///
  /// In vi, this message translates to:
  /// **'Thuộc'**
  String get known;

  /// No description provided for @relearn.
  ///
  /// In vi, this message translates to:
  /// **'Học lại'**
  String get relearn;

  /// No description provided for @rateAgain.
  ///
  /// In vi, this message translates to:
  /// **'Học lại'**
  String get rateAgain;

  /// No description provided for @rateHardCard.
  ///
  /// In vi, this message translates to:
  /// **'Khó'**
  String get rateHardCard;

  /// No description provided for @rateGood.
  ///
  /// In vi, this message translates to:
  /// **'Tốt'**
  String get rateGood;

  /// No description provided for @rateEasyCard.
  ///
  /// In vi, this message translates to:
  /// **'Dễ'**
  String get rateEasyCard;

  /// No description provided for @closeReview.
  ///
  /// In vi, this message translates to:
  /// **'Đóng ôn tập'**
  String get closeReview;

  /// No description provided for @reviewOptions.
  ///
  /// In vi, this message translates to:
  /// **'Tùy chọn ôn tập'**
  String get reviewOptions;

  /// No description provided for @smartLearning.
  ///
  /// In vi, this message translates to:
  /// **'Cơ chế học thông minh'**
  String get smartLearning;

  /// No description provided for @swipeToRate.
  ///
  /// In vi, this message translates to:
  /// **'Vuốt thẻ bài để đánh giá mức độ ghi nhớ của bạn'**
  String get swipeToRate;

  /// No description provided for @gotItStart.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiểu, bắt đầu học'**
  String get gotItStart;

  /// No description provided for @autoPlay.
  ///
  /// In vi, this message translates to:
  /// **'Tự động phát'**
  String get autoPlay;

  /// No description provided for @cardColor.
  ///
  /// In vi, this message translates to:
  /// **'Màu thẻ'**
  String get cardColor;

  /// No description provided for @guide.
  ///
  /// In vi, this message translates to:
  /// **'Hướng dẫn'**
  String get guide;

  /// No description provided for @colorful.
  ///
  /// In vi, this message translates to:
  /// **'Màu sắc'**
  String get colorful;

  /// No description provided for @monochrome.
  ///
  /// In vi, this message translates to:
  /// **'Đơn sắc'**
  String get monochrome;

  /// No description provided for @gameHowToTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cách chơi Flow Letter'**
  String get gameHowToTitle;

  /// No description provided for @gameGoal.
  ///
  /// In vi, this message translates to:
  /// **'Mục tiêu'**
  String get gameGoal;

  /// No description provided for @gameGoalBody.
  ///
  /// In vi, this message translates to:
  /// **'Sắp xếp các chữ cái thành từ vựng đúng.'**
  String get gameGoalBody;

  /// No description provided for @gameMove.
  ///
  /// In vi, this message translates to:
  /// **'Cách di chuyển'**
  String get gameMove;

  /// No description provided for @gameMoveBody.
  ///
  /// In vi, this message translates to:
  /// **'Chạm vào một chữ, kéo tới chỗ đúng rồi thả tay.'**
  String get gameMoveBody;

  /// No description provided for @gameDone.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn thành'**
  String get gameDone;

  /// No description provided for @gameDoneBody.
  ///
  /// In vi, this message translates to:
  /// **'Đúng từ sẽ tự động chuyển sang từ tiếp theo.'**
  String get gameDoneBody;

  /// No description provided for @tapToSee.
  ///
  /// In vi, this message translates to:
  /// **'Nhấn để xem'**
  String get tapToSee;

  /// No description provided for @chooseDeck.
  ///
  /// In vi, this message translates to:
  /// **'Chọn bộ từ vựng'**
  String get chooseDeck;

  /// No description provided for @wordsCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} từ'**
  String wordsCount(int count);

  /// No description provided for @flowGuideLabel.
  ///
  /// In vi, this message translates to:
  /// **'Hướng dẫn Flow Letter'**
  String get flowGuideLabel;

  /// No description provided for @rotateForBetter.
  ///
  /// In vi, this message translates to:
  /// **'Trải nghiệm tốt hơn khi xoay điện thoại'**
  String get rotateForBetter;

  /// No description provided for @levelOne.
  ///
  /// In vi, this message translates to:
  /// **'Level 1'**
  String get levelOne;

  /// No description provided for @bestScore.
  ///
  /// In vi, this message translates to:
  /// **'Best {score}'**
  String bestScore(int score);

  /// No description provided for @totalXp.
  ///
  /// In vi, this message translates to:
  /// **'XP tổng: {xp}'**
  String totalXp(int xp);

  /// No description provided for @comboZero.
  ///
  /// In vi, this message translates to:
  /// **'Combo x0'**
  String get comboZero;

  /// No description provided for @gamesPlayed.
  ///
  /// In vi, this message translates to:
  /// **'Lần chơi: {count}'**
  String gamesPlayed(int count);

  /// No description provided for @startFirstSession.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu session đầu tiên'**
  String get startFirstSession;

  /// No description provided for @continueTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục {title}'**
  String continueTitle(String title);

  /// No description provided for @play.
  ///
  /// In vi, this message translates to:
  /// **'Chơi'**
  String get play;

  /// No description provided for @difficulty.
  ///
  /// In vi, this message translates to:
  /// **'Độ khó'**
  String get difficulty;

  /// No description provided for @rotate.
  ///
  /// In vi, this message translates to:
  /// **'Xoay'**
  String get rotate;

  /// No description provided for @difficultyEasy.
  ///
  /// In vi, this message translates to:
  /// **'Dễ'**
  String get difficultyEasy;

  /// No description provided for @difficultyMedium.
  ///
  /// In vi, this message translates to:
  /// **'Vừa'**
  String get difficultyMedium;

  /// No description provided for @difficultyHard.
  ///
  /// In vi, this message translates to:
  /// **'Khó'**
  String get difficultyHard;

  /// No description provided for @sound.
  ///
  /// In vi, this message translates to:
  /// **'Âm thanh'**
  String get sound;

  /// No description provided for @hapticFeedback.
  ///
  /// In vi, this message translates to:
  /// **'Rung phản hồi'**
  String get hapticFeedback;

  /// No description provided for @resumeLater.
  ///
  /// In vi, this message translates to:
  /// **'Bạn có thể tiếp tục từ trang Flow Letter.'**
  String get resumeLater;

  /// No description provided for @progressLost.
  ///
  /// In vi, this message translates to:
  /// **'Tiến độ chơi hiện tại sẽ bị mất.'**
  String get progressLost;

  /// No description provided for @exitGameTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thoát game?'**
  String get exitGameTitle;

  /// No description provided for @levelCaps.
  ///
  /// In vi, this message translates to:
  /// **'LEVEL {level}'**
  String levelCaps(int level);

  /// No description provided for @swipeToSeeLetters.
  ///
  /// In vi, this message translates to:
  /// **'← Vuốt ngang để xem các chữ →'**
  String get swipeToSeeLetters;

  /// No description provided for @arrangeLetters.
  ///
  /// In vi, this message translates to:
  /// **'Sắp xếp các chữ cái'**
  String get arrangeLetters;

  /// No description provided for @firstLetter.
  ///
  /// In vi, this message translates to:
  /// **'Chữ đầu tiên: {letter}'**
  String firstLetter(String letter);

  /// No description provided for @skip.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ qua'**
  String get skip;

  /// No description provided for @completed.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn thành!'**
  String get completed;

  /// No description provided for @points.
  ///
  /// In vi, this message translates to:
  /// **'Điểm'**
  String get points;

  /// No description provided for @accuracy.
  ///
  /// In vi, this message translates to:
  /// **'Accuracy'**
  String get accuracy;

  /// No description provided for @combo.
  ///
  /// In vi, this message translates to:
  /// **'Combo'**
  String get combo;

  /// No description provided for @hintStat.
  ///
  /// In vi, this message translates to:
  /// **'Hint'**
  String get hintStat;

  /// No description provided for @levelNumber.
  ///
  /// In vi, this message translates to:
  /// **'Level {level}'**
  String levelNumber(int level);

  /// No description provided for @backHome.
  ///
  /// In vi, this message translates to:
  /// **'Về trang chủ'**
  String get backHome;

  /// No description provided for @daysCaps.
  ///
  /// In vi, this message translates to:
  /// **'DAYS'**
  String get daysCaps;

  /// No description provided for @monthSummary.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã hoàn thành {count} buổi tập trong {month}, và {yearCount} buổi trong năm nay.'**
  String monthSummary(int count, String month, int yearCount);

  /// No description provided for @mistakesPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã mắc'**
  String get mistakesPrefix;

  /// No description provided for @mistakesCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} lỗi ngữ pháp'**
  String mistakesCount(int count);

  /// No description provided for @mistakesMiddle.
  ///
  /// In vi, this message translates to:
  /// **'trong tháng này, chủ yếu là'**
  String get mistakesMiddle;

  /// No description provided for @mistakesTopic.
  ///
  /// In vi, this message translates to:
  /// **'từ vựng'**
  String get mistakesTopic;

  /// No description provided for @seeSuggestions.
  ///
  /// In vi, this message translates to:
  /// **'Xem gợi ý cải thiện'**
  String get seeSuggestions;

  /// No description provided for @suggestionsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Gợi ý cải thiện'**
  String get suggestionsTitle;

  /// No description provided for @madeByAi.
  ///
  /// In vi, this message translates to:
  /// **'Tạo bởi AI'**
  String get madeByAi;

  /// No description provided for @madeByAiBody.
  ///
  /// In vi, this message translates to:
  /// **'Phần thống kê và gợi ý cải thiện được AI tổng hợp từ các buổi học trong tháng của bạn. Nội dung có thể chưa chính xác hoàn toàn; hãy dùng như lời khuyên tham khảo.'**
  String get madeByAiBody;

  /// No description provided for @weekdaysMonFirst.
  ///
  /// In vi, this message translates to:
  /// **'Mon,Tue,Wed,Thu,Fri,Sat,Sun'**
  String get weekdaysMonFirst;

  /// No description provided for @weekdaysSunFirst.
  ///
  /// In vi, this message translates to:
  /// **'CN,T2,T3,T4,T5,T6,T7'**
  String get weekdaysSunFirst;

  /// No description provided for @thisWeekActivity.
  ///
  /// In vi, this message translates to:
  /// **'Hoạt động tuần này'**
  String get thisWeekActivity;

  /// No description provided for @withHifive.
  ///
  /// In vi, this message translates to:
  /// **'Cùng Hifive'**
  String get withHifive;

  /// No description provided for @withPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã ở cùng'**
  String get withPrefix;

  /// No description provided for @withMiddle.
  ///
  /// In vi, this message translates to:
  /// **'được'**
  String get withMiddle;

  /// No description provided for @withDays.
  ///
  /// In vi, this message translates to:
  /// **'{days} ngày. '**
  String withDays(int days);

  /// No description provided for @thanksForJourney.
  ///
  /// In vi, this message translates to:
  /// **'Cảm ơn bạn đã đồng hành!'**
  String get thanksForJourney;

  /// No description provided for @monthYearShort.
  ///
  /// In vi, this message translates to:
  /// **'Tháng {month}, {year}'**
  String monthYearShort(int month, int year);

  /// No description provided for @currentStreak.
  ///
  /// In vi, this message translates to:
  /// **'Streak hiện tại'**
  String get currentStreak;

  /// No description provided for @updatedToday.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật lúc {time} hôm nay'**
  String updatedToday(String time);

  /// No description provided for @unitWords.
  ///
  /// In vi, this message translates to:
  /// **'TỪ'**
  String get unitWords;

  /// No description provided for @vocabularyLearned.
  ///
  /// In vi, this message translates to:
  /// **'Từ vựng học'**
  String get vocabularyLearned;

  /// No description provided for @unitHours.
  ///
  /// In vi, this message translates to:
  /// **'GIỜ'**
  String get unitHours;

  /// No description provided for @studyTime.
  ///
  /// In vi, this message translates to:
  /// **'Thời lượng'**
  String get studyTime;

  /// No description provided for @unitSessions.
  ///
  /// In vi, this message translates to:
  /// **'BUỔI'**
  String get unitSessions;

  /// No description provided for @sessionsDone.
  ///
  /// In vi, this message translates to:
  /// **'Buổi hoàn thành'**
  String get sessionsDone;

  /// No description provided for @noMistakesMonth.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có lỗi ngữ pháp nào trong tháng này. Tuyệt vời!'**
  String get noMistakesMonth;

  /// No description provided for @makingSuggestions.
  ///
  /// In vi, this message translates to:
  /// **'Đang tạo gợi ý...'**
  String get makingSuggestions;

  /// No description provided for @suggestionsFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không tạo được gợi ý'**
  String get suggestionsFailed;

  /// No description provided for @aiServiceDown.
  ///
  /// In vi, this message translates to:
  /// **'Dịch vụ AI đang gặp sự cố. Vui lòng thử lại.'**
  String get aiServiceDown;

  /// No description provided for @streakTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chuỗi Streak'**
  String get streakTitle;

  /// No description provided for @onFire.
  ///
  /// In vi, this message translates to:
  /// **'ON FIRE'**
  String get onFire;

  /// No description provided for @daysInARow.
  ///
  /// In vi, this message translates to:
  /// **'ngày liên tiếp'**
  String get daysInARow;

  /// No description provided for @startStreakToday.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu chuỗi học tập ngay hôm nay!'**
  String get startStreakToday;

  /// No description provided for @keepHabit.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục duy trì thói quen tuyệt vời này!'**
  String get keepHabit;

  /// No description provided for @previousMonth.
  ///
  /// In vi, this message translates to:
  /// **'Tháng trước'**
  String get previousMonth;

  /// No description provided for @nextMonth.
  ///
  /// In vi, this message translates to:
  /// **'Tháng sau'**
  String get nextMonth;

  /// No description provided for @studiedDays.
  ///
  /// In vi, this message translates to:
  /// **'Đã học {count} ngày'**
  String studiedDays(int count);

  /// No description provided for @currentCaps.
  ///
  /// In vi, this message translates to:
  /// **'HIỆN TẠI'**
  String get currentCaps;

  /// No description provided for @longestCaps.
  ///
  /// In vi, this message translates to:
  /// **'DÀI NHẤT'**
  String get longestCaps;

  /// No description provided for @sectionParagraph.
  ///
  /// In vi, this message translates to:
  /// **'Đoạn văn'**
  String get sectionParagraph;

  /// No description provided for @sectionSentence.
  ///
  /// In vi, this message translates to:
  /// **'Câu'**
  String get sectionSentence;

  /// No description provided for @sectionChat.
  ///
  /// In vi, this message translates to:
  /// **'Hội thoại'**
  String get sectionChat;

  /// No description provided for @clearAll.
  ///
  /// In vi, this message translates to:
  /// **'Xóa tất cả'**
  String get clearAll;

  /// No description provided for @clearHistoryTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xóa lịch sử cục bộ?'**
  String get clearHistoryTitle;

  /// No description provided for @clearHistoryBody.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ xóa kết quả trên bản ứng dụng này. Hành động không thể hoàn tác.'**
  String get clearHistoryBody;

  /// No description provided for @noReviewsYet.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có bài ôn tập'**
  String get noReviewsYet;

  /// No description provided for @noResultsFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy kết quả'**
  String get noResultsFound;

  /// No description provided for @finishLessonToSave.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn thành một bài học để lưu lại tiến bộ của bạn.'**
  String get finishLessonToSave;

  /// No description provided for @tryAnotherKeyword.
  ///
  /// In vi, this message translates to:
  /// **'Thử một từ khóa khác.'**
  String get tryAnotherKeyword;

  /// No description provided for @reviewSection.
  ///
  /// In vi, this message translates to:
  /// **'Ôn tập'**
  String get reviewSection;

  /// No description provided for @sessionsCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} sessions'**
  String sessionsCount(int count);

  /// No description provided for @historyOptions.
  ///
  /// In vi, this message translates to:
  /// **'Tùy chọn lịch sử'**
  String get historyOptions;

  /// No description provided for @searchHistoryHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm kiếm tiêu đề, mô tả...'**
  String get searchHistoryHint;

  /// No description provided for @closeSearch.
  ///
  /// In vi, this message translates to:
  /// **'Đóng tìm kiếm'**
  String get closeSearch;

  /// No description provided for @seeMore.
  ///
  /// In vi, this message translates to:
  /// **'Xem thêm'**
  String get seeMore;

  /// No description provided for @helpTitle1.
  ///
  /// In vi, this message translates to:
  /// **'Chế độ học tập'**
  String get helpTitle1;

  /// No description provided for @helpTitle2.
  ///
  /// In vi, this message translates to:
  /// **'AI trong hifive'**
  String get helpTitle2;

  /// No description provided for @helpTitle3.
  ///
  /// In vi, this message translates to:
  /// **'Bộ thẻ & từ điển'**
  String get helpTitle3;

  /// No description provided for @helpTitle4.
  ///
  /// In vi, this message translates to:
  /// **'Thẻ lật & lặp lại ngắt quãng'**
  String get helpTitle4;

  /// No description provided for @helpTitle5.
  ///
  /// In vi, this message translates to:
  /// **'Theo dõi tiến độ'**
  String get helpTitle5;

  /// No description provided for @helpTitle6.
  ///
  /// In vi, this message translates to:
  /// **'Nhật ký & Ghép câu'**
  String get helpTitle6;

  /// No description provided for @helpTitle7.
  ///
  /// In vi, this message translates to:
  /// **'Trò chơi từ vựng'**
  String get helpTitle7;

  /// No description provided for @helpBody1.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi thẻ trong Chế độ học tập trên Home là một phương pháp học đã được kiểm chứng, dành cho một khó khăn người học hay gặp.\n\nNăm thẻ\n\n• Luyện nghe: nghe hiểu podcast, video và Nghe – Chép từng câu để tai quen tiếng.\n• Nói theo: shadowing, nghe giọng bản xứ rồi nói theo để sửa phát âm và ngữ điệu.\n• Luyện nói: kỹ thuật 4-3-2, nói một chủ đề ba lần trong 4, 3 rồi 2 phút để nói trôi chảy hơn.\n• Đọc hiểu: phương pháp SQ3R, đọc có mục đích rồi tóm tắt bằng trí nhớ để nhớ lâu.\n• Ghép câu: nối các câu ngắn thành một câu hay hơn để câu viết phong phú hơn.\n\nTừ vựng\n\n• Từ vựng được ôn bằng lặp lại ngắt quãng, với thẻ lật và Nhớ lại từ. Xem bài Thẻ lật & lặp lại ngắt quãng.\n\nSắp ra mắt\n\n• Viết đoạn văn, Ngữ pháp và Hội thoại sẽ trở lại đây khi có nội dung thật.'**
  String get helpBody1;

  /// No description provided for @helpBody2.
  ///
  /// In vi, this message translates to:
  /// **'AI giúp bạn biết nên học gì tiếp và mình đang tiến bộ ra sao. Các tính năng AI cần đăng nhập, có mạng, và có số lượt mỗi ngày.\n\nGợi ý mỗi ngày\n\n• Bấm Để AI gợi ý cho bạn trên Home: hifive xem ngày học của bạn, gợi ý việc nên làm tiếp và đánh dấu ba việc trong ngày: từ vựng, nghe và nhật ký.\n\nAI nhận xét\n\n• Nhật ký: chấm điểm, chỉ lỗi kèm cách sửa và viết lại cho tự nhiên hơn, 3 lần mỗi ngày.\n• Luyện nói: chấm độ trôi chảy, từ vựng, ngữ pháp qua ba vòng nói và gợi ý cách nói hay hơn, 3 lần mỗi ngày.\n• Ghép câu: chấm câu bạn ghép và gợi ý cách khác, 30 lần mỗi ngày. Câu giống đáp án mẫu được chấm ngay trên máy.\n• Đọc hiểu: so bản tóm tắt với bài gốc, chỉ ra ý còn sót và chỗ nhớ sai, 10 lần mỗi ngày.\n\nTạo bộ thẻ\n\n• Tạo bằng AI: nhập một chủ đề, AI chọn từ, còn nghĩa lấy từ từ điển của hifive. Xem bài Bộ thẻ & từ điển.\n\nKhi hết lượt hoặc mất mạng\n\n• Bạn vẫn học tiếp được: Ghép câu hiện đáp án mẫu, Đọc hiểu hiện bài gốc để bạn tự so.'**
  String get helpBody2;

  /// No description provided for @helpBody3.
  ///
  /// In vi, this message translates to:
  /// **'Từ để học đến từ nhiều nơi, và mỗi từ chỉ có một trí nhớ dù nằm trong bao nhiêu bộ thẻ.\n\nTra từ\n\n• Gõ vào ô Tra từ trên Home để tra từ điển Anh – Việt của hifive. Từ điển nằm trên máy nên tra được cả khi không có mạng.\n• Mở một từ để xem nghĩa, giải thích, ví dụ và từ đồng nghĩa (khi đã đăng nhập), rồi lưu vào Từ đã lưu.\n• Quét chữ: chụp hoặc chọn một ảnh có chữ, chạm vào một từ để tra và lưu, hoặc bấm Dịch cả câu để xem cả câu bằng tiếng Việt.\n\nTạo bộ thẻ\n\n• Chọn một chủ đề gợi ý như Ẩm thực hay Du lịch: bộ thẻ được tạo ngay từ từ điển trên máy, theo trình độ của bạn.\n• Tạo bằng AI: nhập chủ đề bất kỳ, AI chọn từ phù hợp, nghĩa lấy từ từ điển.\n• Thêm từ bằng tay, sửa, xoá hoặc chia sẻ bộ thẻ với bạn bè.'**
  String get helpBody3;

  /// No description provided for @helpBody4.
  ///
  /// In vi, this message translates to:
  /// **'hifive dùng lặp lại ngắt quãng (thuật toán FSRS): mỗi từ quay lại đúng lúc bạn sắp quên.\n\nÔn hôm nay\n\n• Thẻ Ôn từ vựng trên Home gom các từ đến hạn và từ mới trong ngày. Số từ mới mỗi ngày đổi được trong Hồ sơ.\n• Chạm để lật thẻ xem nghĩa, bấm loa để nghe phát âm.\n• Chấm mức nhớ bằng nút hoặc vuốt: trái là Học lại, xuống là Khó, lên là Tốt, phải là Dễ. Dưới mỗi nút là lúc từ sẽ quay lại.\n• Từ hẹn từ một ngày trở lên sẽ đến hạn lúc 4 giờ sáng hôm đó.\n\nNhớ lại từ\n\n• Trong Trí nhớ từ vựng, Nhớ lại từ cho bạn xem nghĩa rồi gõ lại từ. Khó hơn lật thẻ nên nhớ sâu hơn; cần thì bấm Gợi ý để hiện từng chữ cái.\n\nNhắc ôn\n\n• Bật Nhắc ôn từ mỗi ngày để nhận thông báo vào giờ bạn chọn.\n• Từ vựng trên màn hình khoá: mỗi ngày mười từ hiện trên màn hình khoá, chạm vào để mở từ.'**
  String get helpBody4;

  /// No description provided for @helpBody5.
  ///
  /// In vi, this message translates to:
  /// **'Nhìn lại chặng đường đã đi giúp bạn giữ nhịp học.\n\n• Chuỗi của tôi: số ngày học liên tiếp và lịch những ngày đã học. Ôn từ, nghe một phút, đọc to, nói theo, luyện nói, ghép câu hay đọc hiểu đều được tính.\n• Insight: số từ đã học, thời gian học, phút nghe, số trò chơi và phút tập trung.\n• Trí nhớ từ vựng: số từ ở từng mức nhớ, lịch ôn bảy ngày tới và những từ khó.\n• Bảng xếp hạng: thời gian học và phút tập trung trong tuần hoặc tháng, trên toàn app hoặc trong nhóm, lớp của bạn.'**
  String get helpBody5;

  /// No description provided for @helpBody6.
  ///
  /// In vi, this message translates to:
  /// **'Viết mỗi ngày một chút là cách nhanh nhất để dùng được từ đã học.\n\nNhật ký\n\n• Menu → Nhật ký: mỗi ngày một trang, kèm gợi ý nên viết gì. Bài được lưu ngay khi bạn gõ, cả khi không có mạng.\n• Bấm Chấm bài để AI chấm điểm, chỉ lỗi kèm cách sửa và viết lại cho tự nhiên hơn.\n• Bật nhắc viết buổi tối nếu bạn muốn.\n\nGhép câu\n\n• Chế độ học tập → Ghép câu: nối hai, ba câu ngắn thành một câu bằng từ nối, mệnh đề quan hệ hay cụm phân từ.\n• Mỗi bộ ghi điểm cao nhất của bạn; làm lại bao nhiêu lần cũng được.'**
  String get helpBody6;

  /// No description provided for @helpBody7.
  ///
  /// In vi, this message translates to:
  /// **'Ôn từ nhẹ nhàng mà vẫn được tính vào trí nhớ.\n\n• Flow Letter: xếp các chữ cái bị xáo trộn thành từ đúng, dựa vào nghĩa.\n• Chọn từ: xem nghĩa tiếng Việt rồi chọn đúng từ trong bốn đáp án.\n• Với từ đã đến hạn ôn, câu trả lời được tính như một lần ôn. Từ chưa đến hạn chỉ là luyện thêm, lịch ôn không đổi.\n• Cần thì bấm Gợi ý: Flow Letter hiện chữ cái đầu, Chọn từ hiện câu ví dụ có chỗ trống.'**
  String get helpBody7;

  /// No description provided for @privacyAiCoach.
  ///
  /// In vi, this message translates to:
  /// **'Huấn luyện viên AI'**
  String get privacyAiCoach;

  /// No description provided for @privacyAiCoachBody.
  ///
  /// In vi, this message translates to:
  /// **'Hifive đồng bộ dữ liệu học tập của bạn lên cơ sở dữ liệu riêng tư để bạn có thể truy cập từ mọi nơi. Khi bạn sử dụng Huấn luyện viên AI, hệ thống sẽ xử lý các yêu cầu một cách bảo mật để đưa ra gợi ý, hoàn toàn không chia sẻ hay lưu trữ dữ liệu này cho mục đích khác.'**
  String get privacyAiCoachBody;

  /// No description provided for @privacyCollectTitle.
  ///
  /// In vi, this message translates to:
  /// **'1. Thông tin chúng tôi thu thập'**
  String get privacyCollectTitle;

  /// No description provided for @privacyCollectBody.
  ///
  /// In vi, this message translates to:
  /// **'Chúng tôi thu thập thông tin để cung cấp dịch vụ tốt hơn cho tất cả người dùng. Bao gồm:\n• Dữ liệu cá nhân: Khi bạn đăng ký, chúng tôi có thể thu thập tên, địa chỉ email và ảnh đại diện của bạn.\n• Dữ liệu sử dụng: Chúng tôi thu thập thông tin về cách Dịch vụ được truy cập và sử dụng, chẳng hạn như loại thiết bị của bạn, phiên bản hệ điều hành và thời gian dành cho các trang.'**
  String get privacyCollectBody;

  /// No description provided for @privacyUseTitle.
  ///
  /// In vi, this message translates to:
  /// **'2. Cách chúng tôi sử dụng thông tin của bạn'**
  String get privacyUseTitle;

  /// No description provided for @privacyUseBody.
  ///
  /// In vi, this message translates to:
  /// **'Chúng tôi sử dụng dữ liệu đã thu thập cho nhiều mục đích khác nhau:\n• Để cung cấp và duy trì Dịch vụ của chúng tôi\n• Để thông báo cho bạn về những thay đổi đối với Dịch vụ của chúng tôi\n• Để cho phép bạn tham gia vào các tính năng tương tác khi bạn chọn làm như vậy\n• Để cung cấp hỗ trợ khách hàng\n• Để thu thập phân tích hoặc thông tin có giá trị để chúng tôi có thể cải thiện Dịch vụ của mình'**
  String get privacyUseBody;

  /// No description provided for @privacyKeepTitle.
  ///
  /// In vi, this message translates to:
  /// **'3. Lưu giữ dữ liệu'**
  String get privacyKeepTitle;

  /// No description provided for @privacyKeepBody.
  ///
  /// In vi, this message translates to:
  /// **'Hifive sẽ chỉ lưu giữ Dữ liệu cá nhân của bạn trong khoảng thời gian cần thiết cho các mục đích được nêu trong Chính sách quyền riêng tư này. Chúng tôi sẽ lưu giữ và sử dụng Dữ liệu cá nhân của bạn trong phạm vi cần thiết để tuân thủ các nghĩa vụ pháp lý của chúng tôi, giải quyết tranh chấp và thực thi các thỏa thuận và chính sách pháp lý của chúng tôi.'**
  String get privacyKeepBody;

  /// No description provided for @privacySecurityTitle.
  ///
  /// In vi, this message translates to:
  /// **'4. Bảo mật dữ liệu của bạn'**
  String get privacySecurityTitle;

  /// No description provided for @privacySecurityBody.
  ///
  /// In vi, this message translates to:
  /// **'Bảo mật dữ liệu của bạn rất quan trọng đối với chúng tôi, nhưng hãy nhớ rằng không có phương thức truyền qua Internet hoặc phương thức lưu trữ điện tử nào là an toàn 100%. Mặc dù chúng tôi cố gắng sử dụng các phương tiện thương mại có thể chấp nhận được để bảo vệ Dữ liệu cá nhân của bạn, chúng tôi không thể đảm bảo tính bảo mật tuyệt đối của nó.'**
  String get privacySecurityBody;

  /// No description provided for @privacyChildrenTitle.
  ///
  /// In vi, this message translates to:
  /// **'5. Quyền riêng tư của trẻ em'**
  String get privacyChildrenTitle;

  /// No description provided for @privacyChildrenBody.
  ///
  /// In vi, this message translates to:
  /// **'Dịch vụ của chúng tôi không giải quyết bất kỳ ai dưới 13 tuổi. Chúng tôi không cố ý thu thập thông tin nhận dạng cá nhân từ bất kỳ ai dưới 13 tuổi. Nếu bạn là cha mẹ hoặc người giám hộ và bạn biết rằng Con bạn đã cung cấp cho chúng tôi Dữ liệu cá nhân, vui lòng liên hệ với chúng tôi.'**
  String get privacyChildrenBody;

  /// No description provided for @privacyHeadline1.
  ///
  /// In vi, this message translates to:
  /// **'Hiểu những gì bạn cần,'**
  String get privacyHeadline1;

  /// No description provided for @privacyHeadline2.
  ///
  /// In vi, this message translates to:
  /// **'chứ không phải bạn là ai'**
  String get privacyHeadline2;

  /// No description provided for @privacyUpdated.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật lần cuối: 07/01/2026'**
  String get privacyUpdated;

  /// No description provided for @privacyIntro.
  ///
  /// In vi, this message translates to:
  /// **'Quyền riêng tư của bạn là ưu tiên hàng đầu. Chúng tôi kinh doanh dựa trên sự ủng hộ (đăng ký) của bạn, không phải dữ liệu của bạn. Thông tin của bạn được lưu trữ an toàn trong cơ sở dữ liệu được mã hóa của chúng tôi. Chúng tôi tuyệt đối không chia sẻ dữ liệu cá nhân hay nội dung bạn sử dụng với AI cho bất kỳ bên thứ ba nào, và không sử dụng chúng để huấn luyện các mô hình AI công cộng.'**
  String get privacyIntro;

  /// No description provided for @done.
  ///
  /// In vi, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @plusNoTransaction.
  ///
  /// In vi, this message translates to:
  /// **'Bản cục bộ này không có giao dịch hoặc đăng ký.'**
  String get plusNoTransaction;

  /// No description provided for @plusYearlyNote.
  ///
  /// In vi, this message translates to:
  /// **'Dùng thử miễn phí 7 ngày. Sau đó tự động gia hạn với giá 349.000đ/năm. Hủy bất cứ lúc nào.'**
  String get plusYearlyNote;

  /// No description provided for @plusMonthlyNote.
  ///
  /// In vi, this message translates to:
  /// **'Dùng thử miễn phí 3 ngày. Sau đó tự động gia hạn với giá 49.000đ/tháng. Hủy bất cứ lúc nào.'**
  String get plusMonthlyNote;

  /// No description provided for @plusTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nâng cấp Hifive+'**
  String get plusTitle;

  /// No description provided for @plusYearlyCta.
  ///
  /// In vi, this message translates to:
  /// **'Dùng thử 7 ngày • sau đó 349.000đ/năm'**
  String get plusYearlyCta;

  /// No description provided for @plusMonthlyCta.
  ///
  /// In vi, this message translates to:
  /// **'Dùng thử 3 ngày • sau đó 49.000đ/tháng'**
  String get plusMonthlyCta;

  /// No description provided for @planYearly.
  ///
  /// In vi, this message translates to:
  /// **'Hàng năm'**
  String get planYearly;

  /// No description provided for @planYearlyPerMonth.
  ///
  /// In vi, this message translates to:
  /// **'₫29.083 / tháng'**
  String get planYearlyPerMonth;

  /// No description provided for @perYear.
  ///
  /// In vi, this message translates to:
  /// **' / năm'**
  String get perYear;

  /// No description provided for @planYearlyTrial.
  ///
  /// In vi, this message translates to:
  /// **'7 ngày miễn phí, sau\nđó 349.000đ'**
  String get planYearlyTrial;

  /// No description provided for @save40.
  ///
  /// In vi, this message translates to:
  /// **'Giảm 40%'**
  String get save40;

  /// No description provided for @planMonthly.
  ///
  /// In vi, this message translates to:
  /// **'Hàng tháng'**
  String get planMonthly;

  /// No description provided for @planMonthlyPerMonth.
  ///
  /// In vi, this message translates to:
  /// **'₫49.000 / tháng'**
  String get planMonthlyPerMonth;

  /// No description provided for @perMonth.
  ///
  /// In vi, this message translates to:
  /// **' / tháng'**
  String get perMonth;

  /// No description provided for @planMonthlyTrial.
  ///
  /// In vi, this message translates to:
  /// **'3 ngày miễn phí, sau đó 49.000đ'**
  String get planMonthlyTrial;

  /// No description provided for @priceYearly.
  ///
  /// In vi, this message translates to:
  /// **'349.000đ'**
  String get priceYearly;

  /// No description provided for @priceMonthly.
  ///
  /// In vi, this message translates to:
  /// **'49.000đ'**
  String get priceMonthly;

  /// No description provided for @plusPerksTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đặc quyền gói Hifive Plus'**
  String get plusPerksTitle;

  /// No description provided for @plusPerksBody.
  ///
  /// In vi, this message translates to:
  /// **'Mở khóa toàn bộ tính năng cao cấp để học ngoại ngữ hiệu quả hơn, nhanh hơn và thú vị hơn.'**
  String get plusPerksBody;

  /// No description provided for @plusRenewalNote.
  ///
  /// In vi, this message translates to:
  /// **'Sau khi mua, bạn có thể quản lý và tắt tính năng tự động gia hạn trong cài đặt tài khoản iTunes & App Store của mình.'**
  String get plusRenewalNote;

  /// No description provided for @cannotOpenTermsPage.
  ///
  /// In vi, this message translates to:
  /// **'Không mở được trang điều khoản.'**
  String get cannotOpenTermsPage;

  /// No description provided for @privacyShort.
  ///
  /// In vi, this message translates to:
  /// **'Quyền riêng tư'**
  String get privacyShort;

  /// No description provided for @restore.
  ///
  /// In vi, this message translates to:
  /// **'Khôi phục'**
  String get restore;

  /// No description provided for @perkLimitsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hạn mức cao hơn'**
  String get perkLimitsTitle;

  /// No description provided for @perkLimitsBody.
  ///
  /// In vi, this message translates to:
  /// **'Mức sử dụng AI cao hơn mỗi ngày so với gói Miễn phí. Học từ vựng, ngữ pháp và giao tiếp theo phong cách riêng của bạn.'**
  String get perkLimitsBody;

  /// No description provided for @perkDecksTitle.
  ///
  /// In vi, this message translates to:
  /// **'Kho Flashcard mở rộng'**
  String get perkDecksTitle;

  /// No description provided for @perkDecksBody.
  ///
  /// In vi, this message translates to:
  /// **'Tạo và quản lý bộ từ vựng với số lượng cực lớn. Học thông minh với flashcard được cá nhân hóa theo tiến độ của bạn.'**
  String get perkDecksBody;

  /// No description provided for @perkChatTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chat AI nhiều hơn'**
  String get perkChatTitle;

  /// No description provided for @perkChatBody.
  ///
  /// In vi, this message translates to:
  /// **'Luyện tập hội thoại thực tế với mức sử dụng cao hơn. Nhận phản hồi chi tiết để cải thiện kỹ năng giao tiếp nhanh chóng.'**
  String get perkChatBody;

  /// No description provided for @perkInfiniteTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chế độ Vô cực'**
  String get perkInfiniteTitle;

  /// No description provided for @perkInfiniteBody.
  ///
  /// In vi, this message translates to:
  /// **'Truy cập chế độ luyện câu nâng cao với độ khó tăng dần. Thử thách bản thân và đạt điểm số cao nhất.'**
  String get perkInfiniteBody;

  /// No description provided for @perkEarlyTitle.
  ///
  /// In vi, this message translates to:
  /// **'Truy cập sớm các tính năng'**
  String get perkEarlyTitle;

  /// No description provided for @perkEarlyBody.
  ///
  /// In vi, this message translates to:
  /// **'Trải nghiệm trước những tính năng mới nhất cùng các nội dung độc quyền.'**
  String get perkEarlyBody;

  /// No description provided for @perkLanguagesTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả ngôn ngữ'**
  String get perkLanguagesTitle;

  /// No description provided for @perkLanguagesBody.
  ///
  /// In vi, this message translates to:
  /// **'Mở khóa toàn bộ ngôn ngữ hỗ trợ. Học bất kỳ ngôn ngữ nào bạn muốn với cùng một tài khoản.'**
  String get perkLanguagesBody;

  /// No description provided for @comingSoonLower.
  ///
  /// In vi, this message translates to:
  /// **'coming soon'**
  String get comingSoonLower;

  /// No description provided for @heroSlide1Top.
  ///
  /// In vi, this message translates to:
  /// **'hifive'**
  String get heroSlide1Top;

  /// No description provided for @heroSlide1Bottom.
  ///
  /// In vi, this message translates to:
  /// **'plus'**
  String get heroSlide1Bottom;

  /// No description provided for @heroSlide1Body.
  ///
  /// In vi, this message translates to:
  /// **'Mở khóa toàn bộ tính năng AI cao cấp với mức sử dụng cao hơn.'**
  String get heroSlide1Body;

  /// No description provided for @heroSlide2Top.
  ///
  /// In vi, this message translates to:
  /// **'hạn mức'**
  String get heroSlide2Top;

  /// No description provided for @heroSlide2Bottom.
  ///
  /// In vi, this message translates to:
  /// **'cao hơn'**
  String get heroSlide2Bottom;

  /// No description provided for @heroSlide2Body.
  ///
  /// In vi, this message translates to:
  /// **'Mức sử dụng AI cao hơn so với gói Miễn phí. Tạo flashcard và học mọi chủ đề.'**
  String get heroSlide2Body;

  /// No description provided for @heroSlide3Top.
  ///
  /// In vi, this message translates to:
  /// **'chinh phục'**
  String get heroSlide3Top;

  /// No description provided for @heroSlide3Bottom.
  ///
  /// In vi, this message translates to:
  /// **'ngoại ngữ'**
  String get heroSlide3Bottom;

  /// No description provided for @heroSlide3Body.
  ///
  /// In vi, this message translates to:
  /// **'Sửa lỗi ngữ pháp và dịch thuật tức thì với AI, giúp bạn tự tin giao tiếp mọi lúc.'**
  String get heroSlide3Body;

  /// No description provided for @more.
  ///
  /// In vi, this message translates to:
  /// **'Thêm'**
  String get more;

  /// No description provided for @accuracyLabel.
  ///
  /// In vi, this message translates to:
  /// **'Độ chính xác'**
  String get accuracyLabel;

  /// No description provided for @timeLabel.
  ///
  /// In vi, this message translates to:
  /// **'Thời gian'**
  String get timeLabel;

  /// No description provided for @correctAnswers.
  ///
  /// In vi, this message translates to:
  /// **'Câu đúng'**
  String get correctAnswers;

  /// No description provided for @originalTextCaps.
  ///
  /// In vi, this message translates to:
  /// **'VĂN BẢN GỐC'**
  String get originalTextCaps;

  /// No description provided for @yourAnswerCaps.
  ///
  /// In vi, this message translates to:
  /// **'CÂU TRẢ LỜI CỦA BẠN'**
  String get yourAnswerCaps;

  /// No description provided for @redoExercise.
  ///
  /// In vi, this message translates to:
  /// **'Làm lại bài tập'**
  String get redoExercise;

  /// No description provided for @excellentEn.
  ///
  /// In vi, this message translates to:
  /// **'Excellent!'**
  String get excellentEn;

  /// No description provided for @keepGoing.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục cố gắng!'**
  String get keepGoing;

  /// No description provided for @masteredLesson.
  ///
  /// In vi, this message translates to:
  /// **'You have mastered this lesson'**
  String get masteredLesson;

  /// No description provided for @everySessionStep.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi buổi học là một bước tiến.'**
  String get everySessionStep;

  /// No description provided for @timeEn.
  ///
  /// In vi, this message translates to:
  /// **'Time'**
  String get timeEn;

  /// No description provided for @correctEn.
  ///
  /// In vi, this message translates to:
  /// **'Correct'**
  String get correctEn;

  /// No description provided for @newStreakStarted.
  ///
  /// In vi, this message translates to:
  /// **'Khởi động chuỗi mới!'**
  String get newStreakStarted;

  /// No description provided for @greatStart.
  ///
  /// In vi, this message translates to:
  /// **'Một khởi đầu tuyệt vời. Hãy duy trì thói quen học tập mỗi ngày nhé!'**
  String get greatStart;

  /// No description provided for @levelA1Title.
  ///
  /// In vi, this message translates to:
  /// **'A1 - Beginner'**
  String get levelA1Title;

  /// No description provided for @levelA2Title.
  ///
  /// In vi, this message translates to:
  /// **'A2 - Elementary'**
  String get levelA2Title;

  /// No description provided for @levelB1Title.
  ///
  /// In vi, this message translates to:
  /// **'B1 - Intermediate'**
  String get levelB1Title;

  /// No description provided for @levelB2Title.
  ///
  /// In vi, this message translates to:
  /// **'B2 - Upper Intermediate'**
  String get levelB2Title;

  /// No description provided for @levelC1Title.
  ///
  /// In vi, this message translates to:
  /// **'C1 - Advanced'**
  String get levelC1Title;

  /// No description provided for @levelC2Title.
  ///
  /// In vi, this message translates to:
  /// **'C2 - Proficient'**
  String get levelC2Title;

  /// No description provided for @levelA1Body.
  ///
  /// In vi, this message translates to:
  /// **'Có thể viết lại và hoàn thành các câu rất ngắn với từ vựng quen thuộc. Phù hợp để luyện mẫu câu cơ bản và diễn đạt ý đơn giản.'**
  String get levelA1Body;

  /// No description provided for @levelA2Body.
  ///
  /// In vi, this message translates to:
  /// **'Có thể viết và chỉnh sửa các câu đơn giản về chủ đề quen thuộc. Bắt đầu nối ý ngắn thành đoạn và giảm lỗi ngữ pháp cơ bản.'**
  String get levelA2Body;

  /// No description provided for @levelB1Body.
  ///
  /// In vi, this message translates to:
  /// **'Có thể viết đoạn văn rõ ý về chủ đề quen thuộc, diễn đạt trải nghiệm, kế hoạch và quan điểm ngắn. Phù hợp để luyện mở rộng câu và liên kết ý.'**
  String get levelB1Body;

  /// No description provided for @levelB2Body.
  ///
  /// In vi, this message translates to:
  /// **'Có thể viết câu và đoạn văn khá tự nhiên, có cấu trúc rõ ràng, diễn đạt quan điểm và lập luận chi tiết hơn. Phù hợp để luyện paraphrase và kiểm soát ngữ pháp tốt hơn.'**
  String get levelB2Body;

  /// No description provided for @levelC1Body.
  ///
  /// In vi, this message translates to:
  /// **'Có thể viết mạch lạc, linh hoạt theo nhiều mục đích học thuật, công việc và cá nhân. Có thể chọn từ ngữ và cấu trúc câu phù hợp với ngữ cảnh.'**
  String get levelC1Body;

  /// No description provided for @levelC2Body.
  ///
  /// In vi, this message translates to:
  /// **'Có thể viết chính xác, tinh tế và tự nhiên gần như người thành thạo. Có thể diễn đạt ý phức tạp rõ ràng và kiểm soát sắc thái ngôn ngữ tốt.'**
  String get levelC2Body;

  /// No description provided for @levelInfoTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin cấp độ'**
  String get levelInfoTitle;

  /// No description provided for @changeLevelInSettings.
  ///
  /// In vi, this message translates to:
  /// **'Bạn có thể thay đổi cấp độ trong Cài đặt'**
  String get changeLevelInSettings;

  /// No description provided for @currentLabel.
  ///
  /// In vi, this message translates to:
  /// **'Hiện tại'**
  String get currentLabel;

  /// No description provided for @noCategories.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có danh mục'**
  String get noCategories;

  /// No description provided for @createModeCaps.
  ///
  /// In vi, this message translates to:
  /// **'CHẾ ĐỘ TẠO'**
  String get createModeCaps;

  /// No description provided for @categoriesCaps.
  ///
  /// In vi, this message translates to:
  /// **'DANH MỤC'**
  String get categoriesCaps;

  /// No description provided for @yourTopicsCaps.
  ///
  /// In vi, this message translates to:
  /// **'CHỦ ĐỀ CỦA BẠN'**
  String get yourTopicsCaps;

  /// No description provided for @relatedTopicsCaps.
  ///
  /// In vi, this message translates to:
  /// **'CHỦ ĐỀ LIÊN QUAN'**
  String get relatedTopicsCaps;

  /// No description provided for @topicsCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} chủ đề'**
  String topicsCount(int count);

  /// No description provided for @noTopics.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có chủ đề'**
  String get noTopics;

  /// No description provided for @noTopicsBody.
  ///
  /// In vi, this message translates to:
  /// **'Hãy thử danh mục khác hoặc tạo chủ đề bằng AI.'**
  String get noTopicsBody;

  /// No description provided for @questionsShort.
  ///
  /// In vi, this message translates to:
  /// **'Qs'**
  String get questionsShort;

  /// No description provided for @setsShort.
  ///
  /// In vi, this message translates to:
  /// **'Sets'**
  String get setsShort;

  /// No description provided for @lessonsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bài học'**
  String get lessonsTitle;

  /// No description provided for @collectionCaps.
  ///
  /// In vi, this message translates to:
  /// **'BỘ SƯU TẬP'**
  String get collectionCaps;

  /// No description provided for @noLessons.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có bài học'**
  String get noLessons;

  /// No description provided for @noLessonsBody.
  ///
  /// In vi, this message translates to:
  /// **'Chủ đề này chưa có bộ bài nào.'**
  String get noLessonsBody;

  /// No description provided for @levelCapsLabel.
  ///
  /// In vi, this message translates to:
  /// **'CẤP ĐỘ'**
  String get levelCapsLabel;

  /// No description provided for @createScenarioQ.
  ///
  /// In vi, this message translates to:
  /// **'Tạo tình huống?'**
  String get createScenarioQ;

  /// No description provided for @topicNotListed.
  ///
  /// In vi, this message translates to:
  /// **'Chủ đề không có trong danh sách?'**
  String get topicNotListed;

  /// No description provided for @roleplayAnything.
  ///
  /// In vi, this message translates to:
  /// **'Nhập vai mọi tình huống với AI'**
  String get roleplayAnything;

  /// No description provided for @customGrammar.
  ///
  /// In vi, this message translates to:
  /// **'Tạo bài tập ngữ pháp tùy chỉnh'**
  String get customGrammar;

  /// No description provided for @createCustom.
  ///
  /// In vi, this message translates to:
  /// **'Tạo tùy chỉnh'**
  String get createCustom;

  /// No description provided for @pronounceTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Phát âm'**
  String get pronounceTooltip;

  /// No description provided for @saveWord.
  ///
  /// In vi, this message translates to:
  /// **'Lưu từ'**
  String get saveWord;

  /// No description provided for @savedWord.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu {word}'**
  String savedWord(String word);

  /// No description provided for @refresh.
  ///
  /// In vi, this message translates to:
  /// **'Làm mới'**
  String get refresh;

  /// No description provided for @endlessMode.
  ///
  /// In vi, this message translates to:
  /// **'Chế độ Vô tận'**
  String get endlessMode;

  /// No description provided for @endlessBody.
  ///
  /// In vi, this message translates to:
  /// **'Học tập không ngừng'**
  String get endlessBody;

  /// No description provided for @leaveExerciseTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thoát bài tập?'**
  String get leaveExerciseTitle;

  /// No description provided for @leaveExerciseBody.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa hoàn thành bài tập. Tiến độ sẽ không được lưu nếu bạn thoát bây giờ.'**
  String get leaveExerciseBody;

  /// No description provided for @aiHint.
  ///
  /// In vi, this message translates to:
  /// **'Gợi ý AI'**
  String get aiHint;

  /// No description provided for @analysingDraft.
  ///
  /// In vi, this message translates to:
  /// **'Đang phân tích bản nháp...'**
  String get analysingDraft;

  /// No description provided for @backgroundColor.
  ///
  /// In vi, this message translates to:
  /// **'Màu nền'**
  String get backgroundColor;

  /// No description provided for @lessonDictionary.
  ///
  /// In vi, this message translates to:
  /// **'Từ điển bài'**
  String get lessonDictionary;

  /// No description provided for @doneVi.
  ///
  /// In vi, this message translates to:
  /// **'Xong'**
  String get doneVi;

  /// No description provided for @hideHints.
  ///
  /// In vi, this message translates to:
  /// **'Ẩn gợi ý'**
  String get hideHints;

  /// No description provided for @showHints.
  ///
  /// In vi, this message translates to:
  /// **'Hiển thị gợi ý'**
  String get showHints;

  /// No description provided for @feedbackNoted.
  ///
  /// In vi, this message translates to:
  /// **'Đã ghi nhận đánh giá trong phiên học này'**
  String get feedbackNoted;

  /// No description provided for @leaveExercise.
  ///
  /// In vi, this message translates to:
  /// **'Thoát bài tập'**
  String get leaveExercise;

  /// No description provided for @lessonOptions.
  ///
  /// In vi, this message translates to:
  /// **'Tùy chọn bài học'**
  String get lessonOptions;

  /// No description provided for @typeAnswer.
  ///
  /// In vi, this message translates to:
  /// **'Nhập câu trả lời...'**
  String get typeAnswer;

  /// No description provided for @previousSentence.
  ///
  /// In vi, this message translates to:
  /// **'Câu trước'**
  String get previousSentence;

  /// No description provided for @hiddenHint.
  ///
  /// In vi, this message translates to:
  /// **'Gợi ý ẩn'**
  String get hiddenHint;

  /// No description provided for @like.
  ///
  /// In vi, this message translates to:
  /// **'Thích'**
  String get like;

  /// No description provided for @dislike.
  ///
  /// In vi, this message translates to:
  /// **'Không thích'**
  String get dislike;

  /// No description provided for @next.
  ///
  /// In vi, this message translates to:
  /// **'Chuyển tiếp'**
  String get next;

  /// No description provided for @sentencesList.
  ///
  /// In vi, this message translates to:
  /// **'Câu {list}'**
  String sentencesList(String list);

  /// No description provided for @saveItem.
  ///
  /// In vi, this message translates to:
  /// **'Lưu {word}'**
  String saveItem(String word);

  /// No description provided for @excellentShort.
  ///
  /// In vi, this message translates to:
  /// **'Xuất sắc'**
  String get excellentShort;

  /// No description provided for @fixCaps.
  ///
  /// In vi, this message translates to:
  /// **'SỬA LỖI'**
  String get fixCaps;

  /// No description provided for @tapWordToLookUp.
  ///
  /// In vi, this message translates to:
  /// **'Chạm từ để tra cứu'**
  String get tapWordToLookUp;

  /// No description provided for @keyImprovementsCaps.
  ///
  /// In vi, this message translates to:
  /// **'KEY IMPROVEMENTS'**
  String get keyImprovementsCaps;

  /// No description provided for @tipsCaps.
  ///
  /// In vi, this message translates to:
  /// **'MẸO'**
  String get tipsCaps;

  /// No description provided for @tipKeepMeaning.
  ///
  /// In vi, this message translates to:
  /// **'Giữ đúng ý và thời gian của câu gốc.'**
  String get tipKeepMeaning;

  /// No description provided for @tipSubjectVerb.
  ///
  /// In vi, this message translates to:
  /// **'Đối chiếu chủ ngữ và động từ.'**
  String get tipSubjectVerb;

  /// No description provided for @tipTapReference.
  ///
  /// In vi, this message translates to:
  /// **'Chạm từ trong câu tham khảo để tra nghĩa.'**
  String get tipTapReference;

  /// No description provided for @seeAiAnalysisBody.
  ///
  /// In vi, this message translates to:
  /// **'Xem phân tích chi tiết từ AI cho câu trả lời của bạn.'**
  String get seeAiAnalysisBody;

  /// No description provided for @seeAiAnalysis.
  ///
  /// In vi, this message translates to:
  /// **'Xem phân tích AI'**
  String get seeAiAnalysis;

  /// No description provided for @editEn.
  ///
  /// In vi, this message translates to:
  /// **'Edit'**
  String get editEn;

  /// No description provided for @editVi.
  ///
  /// In vi, this message translates to:
  /// **'Sửa'**
  String get editVi;

  /// No description provided for @nextSentence.
  ///
  /// In vi, this message translates to:
  /// **'Câu tiếp theo'**
  String get nextSentence;

  /// No description provided for @nextEn.
  ///
  /// In vi, this message translates to:
  /// **'Next'**
  String get nextEn;

  /// No description provided for @nextVi.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp theo'**
  String get nextVi;

  /// No description provided for @helpful.
  ///
  /// In vi, this message translates to:
  /// **'Hữu ích'**
  String get helpful;

  /// No description provided for @notHelpful.
  ///
  /// In vi, this message translates to:
  /// **'Chưa hữu ích'**
  String get notHelpful;

  /// No description provided for @gradingFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không chấm được câu trả lời'**
  String get gradingFailed;

  /// No description provided for @gradingFailedBody.
  ///
  /// In vi, this message translates to:
  /// **'Kết nối hoặc dịch vụ AI đang gặp sự cố.'**
  String get gradingFailedBody;

  /// No description provided for @grading.
  ///
  /// In vi, this message translates to:
  /// **'Đang chấm điểm...'**
  String get grading;

  /// No description provided for @fixCapsStar.
  ///
  /// In vi, this message translates to:
  /// **'✦  SỬA LỖI'**
  String get fixCapsStar;

  /// No description provided for @gradeCorrect.
  ///
  /// In vi, this message translates to:
  /// **'Chính xác'**
  String get gradeCorrect;

  /// No description provided for @gradeNear.
  ///
  /// In vi, this message translates to:
  /// **'Gần đúng'**
  String get gradeNear;

  /// No description provided for @gradeIncorrect.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đúng'**
  String get gradeIncorrect;

  /// No description provided for @leaveChatTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thoát hội thoại?'**
  String get leaveChatTitle;

  /// No description provided for @leaveChatBody.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa hoàn thành hội thoại. Tiến độ của phiên này sẽ không được lưu nếu bạn thoát bây giờ.'**
  String get leaveChatBody;

  /// No description provided for @leaveChat.
  ///
  /// In vi, this message translates to:
  /// **'Thoát hội thoại'**
  String get leaveChat;

  /// No description provided for @freeChat.
  ///
  /// In vi, this message translates to:
  /// **'Trò chuyện Tự do'**
  String get freeChat;

  /// No description provided for @scriptMode.
  ///
  /// In vi, this message translates to:
  /// **'Chế độ Kịch bản'**
  String get scriptMode;

  /// No description provided for @toneLabel.
  ///
  /// In vi, this message translates to:
  /// **'Giọng: {tone}'**
  String toneLabel(String tone);

  /// No description provided for @sayThis.
  ///
  /// In vi, this message translates to:
  /// **'Hãy nói: {prompt}'**
  String sayThis(String prompt);

  /// No description provided for @answerFreelyEnglish.
  ///
  /// In vi, this message translates to:
  /// **'Trả lời tự do bằng tiếng Anh'**
  String get answerFreelyEnglish;

  /// No description provided for @sendAction.
  ///
  /// In vi, this message translates to:
  /// **'Gửi'**
  String get sendAction;

  /// No description provided for @listenToLine.
  ///
  /// In vi, this message translates to:
  /// **'Nghe câu này'**
  String get listenToLine;

  /// No description provided for @hideTranslation.
  ///
  /// In vi, this message translates to:
  /// **'Ẩn bản dịch'**
  String get hideTranslation;

  /// No description provided for @showTranslation.
  ///
  /// In vi, this message translates to:
  /// **'Xem bản dịch'**
  String get showTranslation;

  /// No description provided for @hintWith.
  ///
  /// In vi, this message translates to:
  /// **'Gợi ý: {answer}'**
  String hintWith(String answer);

  /// No description provided for @sendFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không gửi được câu trả lời.'**
  String get sendFailed;

  /// No description provided for @customCaps.
  ///
  /// In vi, this message translates to:
  /// **'TÙY CHỈNH'**
  String get customCaps;

  /// No description provided for @practiceFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không tạo được bài luyện tập. Vui lòng thử lại.'**
  String get practiceFailed;

  /// No description provided for @noSuggestions.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có gợi ý'**
  String get noSuggestions;

  /// No description provided for @describeOwnTopic.
  ///
  /// In vi, this message translates to:
  /// **'Hãy tự mô tả chủ đề bạn muốn luyện tập.'**
  String get describeOwnTopic;

  /// No description provided for @createOwnTopic.
  ///
  /// In vi, this message translates to:
  /// **'Tạo chủ đề độc đáo của riêng bạn.'**
  String get createOwnTopic;

  /// No description provided for @createWithAiCaps.
  ///
  /// In vi, this message translates to:
  /// **'TẠO BẰNG AI'**
  String get createWithAiCaps;

  /// No description provided for @chooseTopicCaps.
  ///
  /// In vi, this message translates to:
  /// **'CHỌN CHỦ ĐỀ'**
  String get chooseTopicCaps;

  /// No description provided for @describeTopicCaps.
  ///
  /// In vi, this message translates to:
  /// **'MÔ TẢ CHỦ ĐỀ'**
  String get describeTopicCaps;

  /// No description provided for @startPractice.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu luyện tập'**
  String get startPractice;

  /// No description provided for @createScenario.
  ///
  /// In vi, this message translates to:
  /// **'Tạo tình huống'**
  String get createScenario;

  /// No description provided for @createSentences.
  ///
  /// In vi, this message translates to:
  /// **'Tạo Câu Luyện Tập'**
  String get createSentences;

  /// No description provided for @customTopicHint.
  ///
  /// In vi, this message translates to:
  /// **'VD: \'Phrasal Verbs với Get\', \'Câu hỏi phỏng vấn\'...'**
  String get customTopicHint;

  /// No description provided for @startPracticeCaps.
  ///
  /// In vi, this message translates to:
  /// **'Bắt Đầu Luyện Tập'**
  String get startPracticeCaps;

  /// No description provided for @settingsGuideTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hướng dẫn Cài đặt'**
  String get settingsGuideTitle;

  /// No description provided for @settingsGuideBody.
  ///
  /// In vi, this message translates to:
  /// **'Hiểu rõ các cài đặt giúp bạn tối ưu hóa việc luyện tập hội thoại.'**
  String get settingsGuideBody;

  /// No description provided for @learningModeCaps.
  ///
  /// In vi, this message translates to:
  /// **'CHẾ ĐỘ HỌC'**
  String get learningModeCaps;

  /// No description provided for @freeChatBody.
  ///
  /// In vi, this message translates to:
  /// **'Hội thoại mở. AI thích ứng với câu trả lời của bạn. Phù hợp cho luyện tập nâng cao.'**
  String get freeChatBody;

  /// No description provided for @scriptModeBody.
  ///
  /// In vi, this message translates to:
  /// **'Tuân theo kịch bản cụ thể. Phù hợp cho người mới bắt đầu cần hướng dẫn rõ ràng.'**
  String get scriptModeBody;

  /// No description provided for @tonePersonalityCaps.
  ///
  /// In vi, this message translates to:
  /// **'GIỌNG & TÍNH CÁCH'**
  String get tonePersonalityCaps;

  /// No description provided for @toneFormal.
  ///
  /// In vi, this message translates to:
  /// **'Trang trọng'**
  String get toneFormal;

  /// No description provided for @toneFormalBody.
  ///
  /// In vi, this message translates to:
  /// **'Chuyên nghiệp và lịch sự. Phù hợp cho công việc và các tình huống trang trọng.'**
  String get toneFormalBody;

  /// No description provided for @toneCasual.
  ///
  /// In vi, this message translates to:
  /// **'Thoải mái'**
  String get toneCasual;

  /// No description provided for @toneCasualBody.
  ///
  /// In vi, this message translates to:
  /// **'Tự nhiên như trò chuyện với bạn bè, dùng nhiều cách nói đời thường.'**
  String get toneCasualBody;

  /// No description provided for @toneFriendly.
  ///
  /// In vi, this message translates to:
  /// **'Thân thiện'**
  String get toneFriendly;

  /// No description provided for @toneFriendlyBody.
  ///
  /// In vi, this message translates to:
  /// **'Nhẹ nhàng, khích lệ và kiên nhẫn khi bạn cần thêm thời gian.'**
  String get toneFriendlyBody;

  /// No description provided for @customizeLesson.
  ///
  /// In vi, this message translates to:
  /// **'Tùy chỉnh bài học'**
  String get customizeLesson;

  /// No description provided for @customizeLessonTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tùy chỉnh Bài học'**
  String get customizeLessonTitle;

  /// No description provided for @customizeLessonBody.
  ///
  /// In vi, this message translates to:
  /// **'Chuyển đổi giữa Trò chuyện Tự do và Kịch bản. Điều chỉnh độ khó, giọng và số câu hỏi.'**
  String get customizeLessonBody;

  /// No description provided for @closeTip.
  ///
  /// In vi, this message translates to:
  /// **'Đóng gợi ý'**
  String get closeTip;

  /// No description provided for @focusStart.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu tập trung'**
  String get focusStart;

  /// No description provided for @focusDoneYoung.
  ///
  /// In vi, this message translates to:
  /// **'Phiên ngắn mọc một cây non. Tập trung từ {minutes} phút để cây trưởng thành và nở hoa được.'**
  String focusDoneYoung(int minutes);

  /// No description provided for @focusDoneAncient.
  ///
  /// In vi, this message translates to:
  /// **'Một cây cổ thụ hiếm! Hơn 90 phút tập trung làm cây toả sáng.'**
  String get focusDoneAncient;

  /// No description provided for @timerSizeYoung.
  ///
  /// In vi, this message translates to:
  /// **'Dưới 25 phút chỉ mọc cây non'**
  String get timerSizeYoung;

  /// No description provided for @timerSizeAncient.
  ///
  /// In vi, this message translates to:
  /// **'Từ 90 phút: cây cổ thụ hiếm'**
  String get timerSizeAncient;

  /// No description provided for @focusShieldDenied.
  ///
  /// In vi, this message translates to:
  /// **'Hãy cho phép quyền Thời gian sử dụng trong Cài đặt để chặn ứng dụng.'**
  String get focusShieldDenied;

  /// No description provided for @focusShieldOn.
  ///
  /// In vi, this message translates to:
  /// **'Đang chặn ứng dụng khác'**
  String get focusShieldOn;

  /// No description provided for @focusShieldFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa chặn được ứng dụng khác: {reason}'**
  String focusShieldFailed(String reason);

  /// No description provided for @focusChangeTree.
  ///
  /// In vi, this message translates to:
  /// **'Đổi cây'**
  String get focusChangeTree;

  /// No description provided for @focusMinutes.
  ///
  /// In vi, this message translates to:
  /// **'{count} phút'**
  String focusMinutes(int count);

  /// No description provided for @focusRunningHint.
  ///
  /// In vi, this message translates to:
  /// **'Đặt máy xuống. Cây lớn dần theo thời gian bạn tập trung.'**
  String get focusRunningHint;

  /// No description provided for @focusCancel.
  ///
  /// In vi, this message translates to:
  /// **'Huỷ ({seconds})'**
  String focusCancel(int seconds);

  /// No description provided for @focusGiveUp.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ cuộc'**
  String get focusGiveUp;

  /// No description provided for @focusGiveUpTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ phiên này?'**
  String get focusGiveUpTitle;

  /// No description provided for @focusGiveUpBody.
  ///
  /// In vi, this message translates to:
  /// **'Cây của phiên này sẽ héo và nằm lại trong vườn.'**
  String get focusGiveUpBody;

  /// No description provided for @focusKeepGoing.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục'**
  String get focusKeepGoing;

  /// No description provided for @focusDoneTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn thành {count} phút'**
  String focusDoneTitle(int count);

  /// No description provided for @focusDoneReview.
  ///
  /// In vi, this message translates to:
  /// **'Nghỉ 5 phút. Ôn {count} từ sắp quên để cây nở hoa?'**
  String focusDoneReview(int count);

  /// No description provided for @focusDoneRest.
  ///
  /// In vi, this message translates to:
  /// **'Nghỉ 5 phút rồi quay lại nhé.'**
  String get focusDoneRest;

  /// No description provided for @focusReviewWords.
  ///
  /// In vi, this message translates to:
  /// **'Ôn {count} từ'**
  String focusReviewWords(int count);

  /// No description provided for @focusRest.
  ///
  /// In vi, this message translates to:
  /// **'Nghỉ thôi'**
  String get focusRest;

  /// No description provided for @focusBloomed.
  ///
  /// In vi, this message translates to:
  /// **'Cây đã nở hoa'**
  String get focusBloomed;

  /// No description provided for @focusBreakDeck.
  ///
  /// In vi, this message translates to:
  /// **'Ôn trong giờ nghỉ'**
  String get focusBreakDeck;

  /// No description provided for @focusWitheredTitle.
  ///
  /// In vi, this message translates to:
  /// **'Không sao, thử lại nhé'**
  String get focusWitheredTitle;

  /// No description provided for @focusWitheredBody.
  ///
  /// In vi, this message translates to:
  /// **'Cây này đã héo sau {count} phút. Một mầm mới đang chờ bạn.'**
  String focusWitheredBody(int count);

  /// No description provided for @focusReplant.
  ///
  /// In vi, this message translates to:
  /// **'Trồng lại'**
  String get focusReplant;

  /// No description provided for @focusFinish.
  ///
  /// In vi, this message translates to:
  /// **'Xong'**
  String get focusFinish;

  /// No description provided for @focusPickTree.
  ///
  /// In vi, this message translates to:
  /// **'Chọn cây'**
  String get focusPickTree;

  /// No description provided for @focusTagEnglish.
  ///
  /// In vi, this message translates to:
  /// **'Học tiếng Anh'**
  String get focusTagEnglish;

  /// No description provided for @focusTagWriting.
  ///
  /// In vi, this message translates to:
  /// **'Viết'**
  String get focusTagWriting;

  /// No description provided for @focusTagWork.
  ///
  /// In vi, this message translates to:
  /// **'Làm việc'**
  String get focusTagWork;

  /// No description provided for @focusTagOther.
  ///
  /// In vi, this message translates to:
  /// **'Khác'**
  String get focusTagOther;

  /// No description provided for @speciesOak.
  ///
  /// In vi, this message translates to:
  /// **'Sồi'**
  String get speciesOak;

  /// No description provided for @speciesPine.
  ///
  /// In vi, this message translates to:
  /// **'Thông'**
  String get speciesPine;

  /// No description provided for @speciesSunflower.
  ///
  /// In vi, this message translates to:
  /// **'Hướng dương'**
  String get speciesSunflower;

  /// No description provided for @speciesTulip.
  ///
  /// In vi, this message translates to:
  /// **'Tulip'**
  String get speciesTulip;

  /// No description provided for @speciesCherry.
  ///
  /// In vi, this message translates to:
  /// **'Anh đào'**
  String get speciesCherry;

  /// No description provided for @speciesApple.
  ///
  /// In vi, this message translates to:
  /// **'Táo'**
  String get speciesApple;

  /// No description provided for @speciesOrange.
  ///
  /// In vi, this message translates to:
  /// **'Cam'**
  String get speciesOrange;

  /// No description provided for @speciesMaple.
  ///
  /// In vi, this message translates to:
  /// **'Phong đỏ'**
  String get speciesMaple;

  /// No description provided for @speciesBirch.
  ///
  /// In vi, this message translates to:
  /// **'Bạch dương'**
  String get speciesBirch;

  /// No description provided for @speciesGinkgo.
  ///
  /// In vi, this message translates to:
  /// **'Rẻ quạt'**
  String get speciesGinkgo;

  /// No description provided for @speciesWillow.
  ///
  /// In vi, this message translates to:
  /// **'Liễu'**
  String get speciesWillow;

  /// No description provided for @speciesLavender.
  ///
  /// In vi, this message translates to:
  /// **'Oải hương'**
  String get speciesLavender;

  /// No description provided for @speciesMushroom.
  ///
  /// In vi, this message translates to:
  /// **'Nấm'**
  String get speciesMushroom;

  /// No description provided for @speciesCactus.
  ///
  /// In vi, this message translates to:
  /// **'Xương rồng'**
  String get speciesCactus;

  /// No description provided for @speciesBonsai.
  ///
  /// In vi, this message translates to:
  /// **'Bonsai'**
  String get speciesBonsai;

  /// No description provided for @speciesBaobab.
  ///
  /// In vi, this message translates to:
  /// **'Bao báp'**
  String get speciesBaobab;

  /// No description provided for @speciesWisteria.
  ///
  /// In vi, this message translates to:
  /// **'Tử đằng'**
  String get speciesWisteria;

  /// No description provided for @speciesBamboo.
  ///
  /// In vi, this message translates to:
  /// **'Tre'**
  String get speciesBamboo;

  /// No description provided for @speciesCoconut.
  ///
  /// In vi, this message translates to:
  /// **'Dừa'**
  String get speciesCoconut;

  /// No description provided for @speciesBanana.
  ///
  /// In vi, this message translates to:
  /// **'Chuối'**
  String get speciesBanana;

  /// No description provided for @speciesPhuong.
  ///
  /// In vi, this message translates to:
  /// **'Phượng vĩ'**
  String get speciesPhuong;

  /// No description provided for @speciesBang.
  ///
  /// In vi, this message translates to:
  /// **'Bàng'**
  String get speciesBang;

  /// No description provided for @speciesMai.
  ///
  /// In vi, this message translates to:
  /// **'Hoa mai'**
  String get speciesMai;

  /// No description provided for @speciesDao.
  ///
  /// In vi, this message translates to:
  /// **'Hoa đào'**
  String get speciesDao;

  /// No description provided for @speciesLotus.
  ///
  /// In vi, this message translates to:
  /// **'Sen'**
  String get speciesLotus;

  /// No description provided for @speciesBanyan.
  ///
  /// In vi, this message translates to:
  /// **'Đa'**
  String get speciesBanyan;

  /// No description provided for @speciesSnowpine.
  ///
  /// In vi, this message translates to:
  /// **'Thông tuyết'**
  String get speciesSnowpine;

  /// No description provided for @speciesGalaxy.
  ///
  /// In vi, this message translates to:
  /// **'Ngân hà'**
  String get speciesGalaxy;

  /// No description provided for @speciesOlive.
  ///
  /// In vi, this message translates to:
  /// **'Ô liu'**
  String get speciesOlive;

  /// No description provided for @speciesMugunghwa.
  ///
  /// In vi, this message translates to:
  /// **'Mộc cận'**
  String get speciesMugunghwa;

  /// No description provided for @gardenGroupStart.
  ///
  /// In vi, this message translates to:
  /// **'Khởi đầu'**
  String get gardenGroupStart;

  /// No description provided for @gardenGroupMemory.
  ///
  /// In vi, this message translates to:
  /// **'Ghi nhớ'**
  String get gardenGroupMemory;

  /// No description provided for @gardenGroupDiligence.
  ///
  /// In vi, this message translates to:
  /// **'Chuyên cần'**
  String get gardenGroupDiligence;

  /// No description provided for @gardenGroupFocus.
  ///
  /// In vi, this message translates to:
  /// **'Tập trung'**
  String get gardenGroupFocus;

  /// No description provided for @gardenGroupSeason.
  ///
  /// In vi, this message translates to:
  /// **'Theo mùa'**
  String get gardenGroupSeason;

  /// No description provided for @gardenGroupLegend.
  ///
  /// In vi, this message translates to:
  /// **'Huyền thoại'**
  String get gardenGroupLegend;

  /// No description provided for @originVietnam.
  ///
  /// In vi, this message translates to:
  /// **'Việt Nam'**
  String get originVietnam;

  /// No description provided for @originJapan.
  ///
  /// In vi, this message translates to:
  /// **'Nhật Bản'**
  String get originJapan;

  /// No description provided for @originKorea.
  ///
  /// In vi, this message translates to:
  /// **'Hàn Quốc'**
  String get originKorea;

  /// No description provided for @originChina.
  ///
  /// In vi, this message translates to:
  /// **'Trung Quốc'**
  String get originChina;

  /// No description provided for @originIndia.
  ///
  /// In vi, this message translates to:
  /// **'Ấn Độ'**
  String get originIndia;

  /// No description provided for @originGermany.
  ///
  /// In vi, this message translates to:
  /// **'Đức'**
  String get originGermany;

  /// No description provided for @originEngland.
  ///
  /// In vi, this message translates to:
  /// **'Anh'**
  String get originEngland;

  /// No description provided for @originNetherlands.
  ///
  /// In vi, this message translates to:
  /// **'Hà Lan'**
  String get originNetherlands;

  /// No description provided for @originFrance.
  ///
  /// In vi, this message translates to:
  /// **'Pháp'**
  String get originFrance;

  /// No description provided for @originSpain.
  ///
  /// In vi, this message translates to:
  /// **'Tây Ban Nha'**
  String get originSpain;

  /// No description provided for @originGreece.
  ///
  /// In vi, this message translates to:
  /// **'Hy Lạp'**
  String get originGreece;

  /// No description provided for @originNorway.
  ///
  /// In vi, this message translates to:
  /// **'Na Uy'**
  String get originNorway;

  /// No description provided for @originFinland.
  ///
  /// In vi, this message translates to:
  /// **'Phần Lan'**
  String get originFinland;

  /// No description provided for @originRussia.
  ///
  /// In vi, this message translates to:
  /// **'Nga'**
  String get originRussia;

  /// No description provided for @originKazakhstan.
  ///
  /// In vi, this message translates to:
  /// **'Kazakhstan'**
  String get originKazakhstan;

  /// No description provided for @originCanada.
  ///
  /// In vi, this message translates to:
  /// **'Canada'**
  String get originCanada;

  /// No description provided for @originUsa.
  ///
  /// In vi, this message translates to:
  /// **'Mỹ'**
  String get originUsa;

  /// No description provided for @originMexico.
  ///
  /// In vi, this message translates to:
  /// **'Mexico'**
  String get originMexico;

  /// No description provided for @originMadagascar.
  ///
  /// In vi, this message translates to:
  /// **'Madagascar'**
  String get originMadagascar;

  /// No description provided for @originLegend.
  ///
  /// In vi, this message translates to:
  /// **'Truyền thuyết'**
  String get originLegend;

  /// No description provided for @gardenTitle.
  ///
  /// In vi, this message translates to:
  /// **'Vườn của bạn'**
  String get gardenTitle;

  /// No description provided for @gardenDay.
  ///
  /// In vi, this message translates to:
  /// **'Ngày'**
  String get gardenDay;

  /// No description provided for @gardenWeek.
  ///
  /// In vi, this message translates to:
  /// **'Tuần'**
  String get gardenWeek;

  /// No description provided for @gardenMonth.
  ///
  /// In vi, this message translates to:
  /// **'Tháng'**
  String get gardenMonth;

  /// No description provided for @gardenYear.
  ///
  /// In vi, this message translates to:
  /// **'Năm'**
  String get gardenYear;

  /// No description provided for @gardenCounts.
  ///
  /// In vi, this message translates to:
  /// **'{trees} cây · {withered} cây héo'**
  String gardenCounts(int trees, int withered);

  /// No description provided for @gardenEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có cây nào. Tập trung hoặc ôn từ để trồng cây đầu tiên.'**
  String get gardenEmpty;

  /// No description provided for @gardenStudyDays.
  ///
  /// In vi, this message translates to:
  /// **'Ngày học'**
  String get gardenStudyDays;

  /// No description provided for @gardenHoursMinutes.
  ///
  /// In vi, this message translates to:
  /// **'{hours}g {minutes}p'**
  String gardenHoursMinutes(int hours, int minutes);

  /// No description provided for @gardenCollection.
  ///
  /// In vi, this message translates to:
  /// **'Bộ sưu tập'**
  String get gardenCollection;

  /// No description provided for @gardenUnlocked.
  ///
  /// In vi, this message translates to:
  /// **'Đã mở {count}/{total} loài'**
  String gardenUnlocked(int count, int total);

  /// No description provided for @gardenStartFocus.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu tập trung'**
  String get gardenStartFocus;

  /// No description provided for @gardenSunLabel.
  ///
  /// In vi, this message translates to:
  /// **'Nắng · tập trung'**
  String get gardenSunLabel;

  /// No description provided for @gardenWaterLabel.
  ///
  /// In vi, this message translates to:
  /// **'Nước · lượt tưới'**
  String get gardenWaterLabel;

  /// No description provided for @gardenSunWater.
  ///
  /// In vi, this message translates to:
  /// **'Nắng đến từ tập trung, nước từ ôn từ. Cây tập trung được tưới trong giờ nghỉ thì nở hoa; cây học có ngày tập trung từ 25 phút cũng nở hoa.'**
  String get gardenSunWater;

  /// No description provided for @gardenGrowingDays.
  ///
  /// In vi, this message translates to:
  /// **'Cây học đang lớn · {count}/{total} giọt nước · {days}/{totalDays} ngày'**
  String gardenGrowingDays(int count, int total, int days, int totalDays);

  /// No description provided for @gardenGrowingDaysHint.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi thẻ mới hoặc đến hạn bạn ôn là một giọt nước, tối đa 5 giọt mỗi ngày. Cây lớn khi được tưới vào 3 ngày khác nhau, đúng nhịp ôn cách quãng. Chạm để đổi loài.'**
  String get gardenGrowingDaysHint;

  /// No description provided for @gardenWilting.
  ///
  /// In vi, this message translates to:
  /// **'Cây học đang rũ vì 3 ngày chưa được tưới. Ôn vài từ để cây tươi lại.'**
  String get gardenWilting;

  /// No description provided for @gardenWeatherSunny.
  ///
  /// In vi, this message translates to:
  /// **'Trời nắng: không còn nhiều từ chờ ôn.'**
  String get gardenWeatherSunny;

  /// No description provided for @gardenWeatherCloudy.
  ///
  /// In vi, this message translates to:
  /// **'Trời âm u: {count} từ đang chờ ôn. Ôn để vườn nắng lại.'**
  String gardenWeatherCloudy(int count);

  /// No description provided for @gardenWeatherRain.
  ///
  /// In vi, this message translates to:
  /// **'Vừa có mưa: bạn vừa tưới vườn.'**
  String get gardenWeatherRain;

  /// No description provided for @gardenWeatherClearing.
  ///
  /// In vi, this message translates to:
  /// **'Mưa vừa tạnh: vườn đã được tưới.'**
  String get gardenWeatherClearing;

  /// No description provided for @gardenQuests.
  ///
  /// In vi, this message translates to:
  /// **'Nhiệm vụ tuần'**
  String get gardenQuests;

  /// No description provided for @questFocus.
  ///
  /// In vi, this message translates to:
  /// **'{count}/{goal} phiên tập trung từ 25 phút'**
  String questFocus(int count, int goal);

  /// No description provided for @questStudy.
  ///
  /// In vi, this message translates to:
  /// **'{count}/{goal} ngày ôn từ'**
  String questStudy(int count, int goal);

  /// No description provided for @questBloom.
  ///
  /// In vi, this message translates to:
  /// **'{count}/{goal} cây nở hoa'**
  String questBloom(int count, int goal);

  /// No description provided for @questReward.
  ///
  /// In vi, this message translates to:
  /// **'Xong cả 3 nhiệm vụ để nhận một đồ trang trí cho vườn · đã có {earned}/{total}'**
  String questReward(int earned, int total);

  /// No description provided for @gardenSeeds.
  ///
  /// In vi, this message translates to:
  /// **'{count} hạt giống · mỗi từ nhớ lâu là một hạt, gieo đủ hạt để mở loài mới'**
  String gardenSeeds(int count);

  /// No description provided for @unlockAlways.
  ///
  /// In vi, this message translates to:
  /// **'Có sẵn'**
  String get unlockAlways;

  /// No description provided for @unlockStudyTrees.
  ///
  /// In vi, this message translates to:
  /// **'Trồng {n} cây học'**
  String unlockStudyTrees(int n);

  /// No description provided for @unlockWordsKnown.
  ///
  /// In vi, this message translates to:
  /// **'{n} hạt giống'**
  String unlockWordsKnown(int n);

  /// No description provided for @unlockStreak.
  ///
  /// In vi, this message translates to:
  /// **'Chuỗi {n} ngày'**
  String unlockStreak(int n);

  /// No description provided for @unlockFocusHours.
  ///
  /// In vi, this message translates to:
  /// **'Tập trung {n} giờ'**
  String unlockFocusHours(int n);

  /// No description provided for @unlockFocusSessions.
  ///
  /// In vi, this message translates to:
  /// **'{n} phiên từ 25 phút'**
  String unlockFocusSessions(int n);

  /// No description provided for @unlockLongSession.
  ///
  /// In vi, this message translates to:
  /// **'Một phiên {n} phút'**
  String unlockLongSession(int n);

  /// No description provided for @unlockReviews.
  ///
  /// In vi, this message translates to:
  /// **'Ôn {n} lượt'**
  String unlockReviews(int n);

  /// No description provided for @unlockStudyDays.
  ///
  /// In vi, this message translates to:
  /// **'Học {n} ngày'**
  String unlockStudyDays(int n);

  /// No description provided for @unlockBlooms.
  ///
  /// In vi, this message translates to:
  /// **'Nở hoa {n} lần'**
  String unlockBlooms(int n);

  /// No description provided for @unlockEvenings.
  ///
  /// In vi, this message translates to:
  /// **'Học {n} buổi tối'**
  String unlockEvenings(int n);

  /// No description provided for @unlockComeback.
  ///
  /// In vi, this message translates to:
  /// **'{n} phiên từ 25 phút sau cây héo'**
  String unlockComeback(int n);

  /// No description provided for @unlockWeeks.
  ///
  /// In vi, this message translates to:
  /// **'Học {n} tuần liền'**
  String unlockWeeks(int n);

  /// No description provided for @unlockMonth.
  ///
  /// In vi, this message translates to:
  /// **'Học trong tháng {n}'**
  String unlockMonth(int n);

  /// No description provided for @focusWarnTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cây của bạn sắp héo'**
  String get focusWarnTitle;

  /// No description provided for @focusWarnBody.
  ///
  /// In vi, this message translates to:
  /// **'Quay lại hifive trong vài giây để cây tiếp tục lớn.'**
  String get focusWarnBody;

  /// No description provided for @reviewWatered.
  ///
  /// In vi, this message translates to:
  /// **'Cây học +{count} lượt tưới'**
  String reviewWatered(int count);

  /// No description provided for @homeGardenTitle.
  ///
  /// In vi, this message translates to:
  /// **'Vườn của bạn'**
  String get homeGardenTitle;

  /// No description provided for @homeGardenBody.
  ///
  /// In vi, this message translates to:
  /// **'Tập trung hoặc ôn từ để cây lớn'**
  String get homeGardenBody;

  /// No description provided for @homeGardenOpen.
  ///
  /// In vi, this message translates to:
  /// **'Mở vườn'**
  String get homeGardenOpen;

  /// No description provided for @tagPickTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhãn việc'**
  String get tagPickTitle;

  /// No description provided for @tagNew.
  ///
  /// In vi, this message translates to:
  /// **'Tạo nhãn'**
  String get tagNew;

  /// No description provided for @tagEditTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sửa nhãn'**
  String get tagEditTitle;

  /// No description provided for @tagNameHint.
  ///
  /// In vi, this message translates to:
  /// **'Tên nhãn, ví dụ Đọc sách'**
  String get tagNameHint;

  /// No description provided for @tagSave.
  ///
  /// In vi, this message translates to:
  /// **'Lưu'**
  String get tagSave;

  /// No description provided for @tagDelete.
  ///
  /// In vi, this message translates to:
  /// **'Xoá nhãn'**
  String get tagDelete;

  /// No description provided for @tagDeleteTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xoá nhãn này?'**
  String get tagDeleteTitle;

  /// No description provided for @tagDeleteBody.
  ///
  /// In vi, this message translates to:
  /// **'Các phiên đã gắn nhãn này sẽ chuyển sang \"Khác\". Thời gian tập trung vẫn giữ nguyên.'**
  String get tagDeleteBody;

  /// No description provided for @gardenByTag.
  ///
  /// In vi, this message translates to:
  /// **'Theo nhãn'**
  String get gardenByTag;

  /// No description provided for @gardenByTagEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn thành một phiên tập trung để xem thời gian theo từng nhãn.'**
  String get gardenByTagEmpty;

  /// No description provided for @gardenShare.
  ///
  /// In vi, this message translates to:
  /// **'Chia sẻ'**
  String get gardenShare;

  /// No description provided for @gardenShareText.
  ///
  /// In vi, this message translates to:
  /// **'Khu vườn của mình trên hifive: {count} cây từ việc học và tập trung.'**
  String gardenShareText(int count);

  /// No description provided for @gardenShareFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không mở được bảng chia sẻ.'**
  String get gardenShareFailed;

  /// No description provided for @timerTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hẹn giờ'**
  String get timerTitle;

  /// No description provided for @timerSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Đặt thời lượng rồi đếm ngược'**
  String get timerSubtitle;

  /// No description provided for @stopwatchTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bấm giờ'**
  String get stopwatchTitle;

  /// No description provided for @stopwatchSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Đếm lên từ 0, tối đa 180 phút'**
  String get stopwatchSubtitle;

  /// No description provided for @sessionTitleHint.
  ///
  /// In vi, this message translates to:
  /// **'Thêm tiêu đề phiên...'**
  String get sessionTitleHint;

  /// No description provided for @sessionTitleSheet.
  ///
  /// In vi, this message translates to:
  /// **'Tiêu đề phiên'**
  String get sessionTitleSheet;

  /// No description provided for @focusStop.
  ///
  /// In vi, this message translates to:
  /// **'Dừng'**
  String get focusStop;

  /// No description provided for @focusStopShortTitle.
  ///
  /// In vi, this message translates to:
  /// **'Dừng khi chưa đủ 10 phút?'**
  String get focusStopShortTitle;

  /// No description provided for @focusStopShortBody.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bấm giờ dưới 10 phút sẽ không trồng cây.'**
  String get focusStopShortBody;

  /// No description provided for @helpTitle0.
  ///
  /// In vi, this message translates to:
  /// **'Câu chuyện của hifive'**
  String get helpTitle0;

  /// No description provided for @helpBody0.
  ///
  /// In vi, this message translates to:
  /// **'hifive giúp bạn học ngôn ngữ mỗi ngày như vun trồng một khu vườn: mỗi ngày một chút, rồi một ngày nhìn lại đã thấy cả một khu rừng.\n\nÝ nghĩa logo\n\n• Năm vạch bo tròn là năm ngón tay giơ lên cho một cú high five, lời chúc mừng sau mỗi buổi học.\n• Năm vạch cũng là sóng âm của giọng nói, vì học ngôn ngữ là để nói và hiểu nhau.\n• Năm màu là các cách học trong app: hội thoại (xanh ngọc), viết (xanh dương), màu chàm của hifive, ngữ pháp (tím) và AI (tím đậm).\n\nLời hứa của hifive\n\nMỗi từ bạn gặp ở bất cứ đâu trong hifive, từ thẻ ghi nhớ, trò chơi đến từ điển, đều được theo dõi cho đến khi bạn dùng được nó.'**
  String get helpBody0;

  /// No description provided for @todayTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ôn hôm nay'**
  String get todayTitle;

  /// No description provided for @todaySummary.
  ///
  /// In vi, this message translates to:
  /// **'{due} từ cần ôn · {fresh} từ mới'**
  String todaySummary(int due, int fresh);

  /// No description provided for @todayStart.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu'**
  String get todayStart;

  /// No description provided for @todayAllDone.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay đã ôn xong'**
  String get todayAllDone;

  /// No description provided for @exShowMeaning.
  ///
  /// In vi, this message translates to:
  /// **'Xem nghĩa'**
  String get exShowMeaning;

  /// No description provided for @exPlay.
  ///
  /// In vi, this message translates to:
  /// **'Nghe lại'**
  String get exPlay;

  /// No description provided for @newPerDayTitle.
  ///
  /// In vi, this message translates to:
  /// **'Từ mới mỗi ngày'**
  String get newPerDayTitle;

  /// No description provided for @newPerDayBody.
  ///
  /// In vi, this message translates to:
  /// **'Ôn tập không giới hạn. Khi còn nhiều từ cần ôn, app tự giảm từ mới.'**
  String get newPerDayBody;

  /// No description provided for @memorySettings.
  ///
  /// In vi, this message translates to:
  /// **'Ghi nhớ từ vựng'**
  String get memorySettings;

  /// No description provided for @reminderTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhắc ôn từ mỗi ngày'**
  String get reminderTitle;

  /// No description provided for @reminderAt.
  ///
  /// In vi, this message translates to:
  /// **'Lúc {time} · ôn từ sắp quên, hoặc học từ mới'**
  String reminderAt(String time);

  /// No description provided for @reminderPickTime.
  ///
  /// In vi, this message translates to:
  /// **'Giờ nhắc'**
  String get reminderPickTime;

  /// No description provided for @reminderDone.
  ///
  /// In vi, this message translates to:
  /// **'Xong'**
  String get reminderDone;

  /// No description provided for @reminderDenied.
  ///
  /// In vi, this message translates to:
  /// **'hifive chưa được phép gửi thông báo. Bật trong Cài đặt → hifive → Thông báo.'**
  String get reminderDenied;

  /// No description provided for @pushAllowed.
  ///
  /// In vi, this message translates to:
  /// **'Đang bật'**
  String get pushAllowed;

  /// No description provided for @pushUnasked.
  ///
  /// In vi, this message translates to:
  /// **'Chưa cấp quyền cho hifive'**
  String get pushUnasked;

  /// No description provided for @pushAllow.
  ///
  /// In vi, this message translates to:
  /// **'Cho phép'**
  String get pushAllow;

  /// No description provided for @reminderBlocked.
  ///
  /// In vi, this message translates to:
  /// **'Thông báo đang tắt trong Cài đặt nên lời nhắc chưa thể đến.'**
  String get reminderBlocked;

  /// No description provided for @reminderNoteTitle.
  ///
  /// In vi, this message translates to:
  /// **'{count} từ sắp quên'**
  String reminderNoteTitle(int count);

  /// No description provided for @reminderNoteBody.
  ///
  /// In vi, this message translates to:
  /// **'Ôn khoảng {minutes} phút để nhớ lâu hơn, và tưới cây học của bạn.'**
  String reminderNoteBody(int minutes);

  /// No description provided for @reminderNudgeTitle.
  ///
  /// In vi, this message translates to:
  /// **'Học vài từ mới hôm nay nhé'**
  String get reminderNudgeTitle;

  /// No description provided for @reminderNudgeBody.
  ///
  /// In vi, this message translates to:
  /// **'{count} từ mới, khoảng {minutes} phút, và cây học của bạn được tưới.'**
  String reminderNudgeBody(int count, int minutes);

  /// No description provided for @memoryTitle.
  ///
  /// In vi, this message translates to:
  /// **'Trí nhớ từ vựng'**
  String get memoryTitle;

  /// No description provided for @memoryCardBody.
  ///
  /// In vi, this message translates to:
  /// **'{known} từ đã thuộc · {total} từ đã gặp'**
  String memoryCardBody(int known, int total);

  /// No description provided for @levelFresh.
  ///
  /// In vi, this message translates to:
  /// **'Mới'**
  String get levelFresh;

  /// No description provided for @levelLearning.
  ///
  /// In vi, this message translates to:
  /// **'Đang học'**
  String get levelLearning;

  /// No description provided for @levelRemembering.
  ///
  /// In vi, this message translates to:
  /// **'Đang nhớ'**
  String get levelRemembering;

  /// No description provided for @levelKnown.
  ///
  /// In vi, this message translates to:
  /// **'Thuộc'**
  String get levelKnown;

  /// No description provided for @levelMastered.
  ///
  /// In vi, this message translates to:
  /// **'Thành thạo'**
  String get levelMastered;

  /// No description provided for @memoryLevels.
  ///
  /// In vi, this message translates to:
  /// **'Từ theo mức độ'**
  String get memoryLevels;

  /// No description provided for @memoryLevelsNote.
  ///
  /// In vi, this message translates to:
  /// **'Thuộc: nhớ được ít nhất 3 tuần. Thành thạo: thuộc và đã tự gõ hoặc dùng đúng trong 60 ngày qua.'**
  String get memoryLevelsNote;

  /// No description provided for @memoryRetention.
  ///
  /// In vi, this message translates to:
  /// **'Tỉ lệ nhớ'**
  String get memoryRetention;

  /// No description provided for @memoryRetentionBody.
  ///
  /// In vi, this message translates to:
  /// **'Trong {count} lần ôn từ đã thuộc, 30 ngày qua. Mục tiêu khoảng 90%.'**
  String memoryRetentionBody(int count);

  /// No description provided for @memoryRetentionWait.
  ///
  /// In vi, this message translates to:
  /// **'Ôn thêm vài ngày để đo được tỉ lệ nhớ.'**
  String get memoryRetentionWait;

  /// No description provided for @memoryForecast.
  ///
  /// In vi, this message translates to:
  /// **'Dự báo 7 ngày'**
  String get memoryForecast;

  /// No description provided for @memoryToday.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay'**
  String get memoryToday;

  /// No description provided for @skillMeaning.
  ///
  /// In vi, this message translates to:
  /// **'Hiểu nghĩa'**
  String get skillMeaning;

  /// No description provided for @skillRecall.
  ///
  /// In vi, this message translates to:
  /// **'Nhớ ra từ'**
  String get skillRecall;

  /// No description provided for @skillForm.
  ///
  /// In vi, this message translates to:
  /// **'Nghe và chính tả'**
  String get skillForm;

  /// No description provided for @skillUse.
  ///
  /// In vi, this message translates to:
  /// **'Dùng trong câu'**
  String get skillUse;

  /// No description provided for @memoryHard.
  ///
  /// In vi, this message translates to:
  /// **'Từ khó'**
  String get memoryHard;

  /// No description provided for @memoryHardEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có từ khó. Từ quên từ 4 lần trở lên sẽ hiện ở đây.'**
  String get memoryHardEmpty;

  /// No description provided for @wordRecallNow.
  ///
  /// In vi, this message translates to:
  /// **'Khả năng nhớ lúc này'**
  String get wordRecallNow;

  /// No description provided for @wordNextReview.
  ///
  /// In vi, this message translates to:
  /// **'Lần ôn tới'**
  String get wordNextReview;

  /// No description provided for @wordStability.
  ///
  /// In vi, this message translates to:
  /// **'Nhớ được khoảng'**
  String get wordStability;

  /// No description provided for @wordDays.
  ///
  /// In vi, this message translates to:
  /// **'{count} ngày'**
  String wordDays(int count);

  /// No description provided for @wordLapses.
  ///
  /// In vi, this message translates to:
  /// **'Số lần quên'**
  String get wordLapses;

  /// No description provided for @wordHistory.
  ///
  /// In vi, this message translates to:
  /// **'Các lần gặp'**
  String get wordHistory;

  /// No description provided for @wordNoHistory.
  ///
  /// In vi, this message translates to:
  /// **'Chưa ôn lần nào.'**
  String get wordNoHistory;

  /// No description provided for @wordNow.
  ///
  /// In vi, this message translates to:
  /// **'Bây giờ'**
  String get wordNow;

  /// No description provided for @todayEyebrow.
  ///
  /// In vi, this message translates to:
  /// **'HÔM NAY'**
  String get todayEyebrow;

  /// No description provided for @todayHeadline.
  ///
  /// In vi, this message translates to:
  /// **'Ôn từ vựng'**
  String get todayHeadline;

  /// No description provided for @todayDueChip.
  ///
  /// In vi, this message translates to:
  /// **'{count} cần ôn'**
  String todayDueChip(int count);

  /// No description provided for @todayNewChip.
  ///
  /// In vi, this message translates to:
  /// **'{count} từ mới'**
  String todayNewChip(int count);

  /// No description provided for @todayMinutes.
  ///
  /// In vi, this message translates to:
  /// **'khoảng {count} phút'**
  String todayMinutes(int count);

  /// No description provided for @todayDoneBody.
  ///
  /// In vi, this message translates to:
  /// **'Quay lại ngày mai nhé'**
  String get todayDoneBody;

  /// No description provided for @practiceTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ôn bằng thẻ lật'**
  String get practiceTitle;

  /// No description provided for @practiceBody.
  ///
  /// In vi, this message translates to:
  /// **'Lật thẻ để xem nghĩa, rồi vuốt để chấm mức độ nhớ: Học lại, Khó, Tốt hoặc Dễ.'**
  String get practiceBody;

  /// No description provided for @menuListen.
  ///
  /// In vi, this message translates to:
  /// **'Nghe'**
  String get menuListen;

  /// No description provided for @listenTitle.
  ///
  /// In vi, this message translates to:
  /// **'Luyện nghe'**
  String get listenTitle;

  /// No description provided for @listenIntro.
  ///
  /// In vi, this message translates to:
  /// **'Nguồn nghe hifive chọn lọc theo trình độ. Gặp từ lạ thì lưu lại để ôn trong Ôn hôm nay.'**
  String get listenIntro;

  /// No description provided for @listenPlaylist.
  ///
  /// In vi, this message translates to:
  /// **'Playlist YouTube · {channel}'**
  String listenPlaylist(String channel);

  /// No description provided for @listenSaveWord.
  ///
  /// In vi, this message translates to:
  /// **'Lưu từ vừa nghe'**
  String get listenSaveWord;

  /// No description provided for @listenWord.
  ///
  /// In vi, this message translates to:
  /// **'Từ hoặc cụm từ'**
  String get listenWord;

  /// No description provided for @listenMeaning.
  ///
  /// In vi, this message translates to:
  /// **'Nghĩa'**
  String get listenMeaning;

  /// No description provided for @listenSave.
  ///
  /// In vi, this message translates to:
  /// **'Lưu'**
  String get listenSave;

  /// No description provided for @listenSaved.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu \"{word}\" vào Từ đã lưu'**
  String listenSaved(String word);

  /// No description provided for @listenTip.
  ///
  /// In vi, this message translates to:
  /// **'Mẹo: nghe một lần để hiểu ý chính, nghe lần hai và lưu những từ bạn muốn dùng được.'**
  String get listenTip;

  /// No description provided for @listenEpisode.
  ///
  /// In vi, this message translates to:
  /// **'Tập {n}'**
  String listenEpisode(int n);

  /// No description provided for @listenNowPlaying.
  ///
  /// In vi, this message translates to:
  /// **'Đang phát'**
  String get listenNowPlaying;

  /// No description provided for @listenEpisodes.
  ///
  /// In vi, this message translates to:
  /// **'Danh sách tập'**
  String get listenEpisodes;

  /// No description provided for @listenHeardCount.
  ///
  /// In vi, this message translates to:
  /// **'Đã nghe {done}/{total}'**
  String listenHeardCount(int done, int total);

  /// No description provided for @listenEpisodeCount.
  ///
  /// In vi, this message translates to:
  /// **'{n} tập'**
  String listenEpisodeCount(int n);

  /// No description provided for @listenAboutHours.
  ///
  /// In vi, this message translates to:
  /// **'khoảng {h} giờ'**
  String listenAboutHours(int h);

  /// No description provided for @listenMinutesLeft.
  ///
  /// In vi, this message translates to:
  /// **'còn {m} phút'**
  String listenMinutesLeft(int m);

  /// No description provided for @listenMinutes.
  ///
  /// In vi, this message translates to:
  /// **'{m} phút'**
  String listenMinutes(int m);

  /// No description provided for @listenResume.
  ///
  /// In vi, this message translates to:
  /// **'Nghe tiếp'**
  String get listenResume;

  /// No description provided for @listenToday.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay'**
  String get listenToday;

  /// No description provided for @listenTodayBody.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã nghe {m}/{goal} phút'**
  String listenTodayBody(int m, int goal);

  /// No description provided for @listenGoalDone.
  ///
  /// In vi, this message translates to:
  /// **'Đạt mục tiêu nghe hôm nay rồi!'**
  String get listenGoalDone;

  /// No description provided for @listenTodayHint.
  ///
  /// In vi, this message translates to:
  /// **'Nghe mỗi ngày một chút để tai quen tiếng Anh. Một phút nghe cũng giữ chuỗi ngày học.'**
  String get listenTodayHint;

  /// No description provided for @listenMinuteUnit.
  ///
  /// In vi, this message translates to:
  /// **'phút'**
  String get listenMinuteUnit;

  /// No description provided for @listenSources.
  ///
  /// In vi, this message translates to:
  /// **'Nguồn nghe'**
  String get listenSources;

  /// No description provided for @listenEpisodeDone.
  ///
  /// In vi, this message translates to:
  /// **'Xong tập {n}! Tiếp theo: {title}'**
  String listenEpisodeDone(int n, String title);

  /// No description provided for @listenAllDone.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã nghe hết danh sách này!'**
  String get listenAllDone;

  /// No description provided for @listenBack.
  ///
  /// In vi, this message translates to:
  /// **'Lùi 5 giây'**
  String get listenBack;

  /// No description provided for @listenForward.
  ///
  /// In vi, this message translates to:
  /// **'Tới 5 giây'**
  String get listenForward;

  /// No description provided for @listenSpeed.
  ///
  /// In vi, this message translates to:
  /// **'Tốc độ phát'**
  String get listenSpeed;

  /// No description provided for @listenPlay.
  ///
  /// In vi, this message translates to:
  /// **'Phát'**
  String get listenPlay;

  /// No description provided for @listenPause.
  ///
  /// In vi, this message translates to:
  /// **'Tạm dừng'**
  String get listenPause;

  /// No description provided for @shareDeck.
  ///
  /// In vi, this message translates to:
  /// **'Chia sẻ bộ thẻ'**
  String get shareDeck;

  /// No description provided for @shareDeckBody.
  ///
  /// In vi, this message translates to:
  /// **'Bạn bè nhập mã này trong hifive, hoặc mở liên kết. Chỉ từ và nghĩa được chia sẻ, tiến độ học của bạn thì không.'**
  String get shareDeckBody;

  /// No description provided for @shareDeckUpdated.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi lần mở lại đây, bộ thẻ được chia sẻ cập nhật theo các từ mới nhất.'**
  String get shareDeckUpdated;

  /// No description provided for @shareDeckSending.
  ///
  /// In vi, this message translates to:
  /// **'Đang tạo mã…'**
  String get shareDeckSending;

  /// No description provided for @shareCopy.
  ///
  /// In vi, this message translates to:
  /// **'Sao chép'**
  String get shareCopy;

  /// No description provided for @shareCopied.
  ///
  /// In vi, this message translates to:
  /// **'Đã sao chép'**
  String get shareCopied;

  /// No description provided for @shareSend.
  ///
  /// In vi, this message translates to:
  /// **'Gửi cho bạn bè'**
  String get shareSend;

  /// No description provided for @shareStop.
  ///
  /// In vi, this message translates to:
  /// **'Ngừng chia sẻ'**
  String get shareStop;

  /// No description provided for @shareStopTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ngừng chia sẻ bộ thẻ?'**
  String get shareStopTitle;

  /// No description provided for @shareStopBody.
  ///
  /// In vi, this message translates to:
  /// **'Mã và liên kết sẽ không dùng được nữa. Ai đã thêm bộ thẻ vẫn giữ bản của họ.'**
  String get shareStopBody;

  /// No description provided for @shareStopped.
  ///
  /// In vi, this message translates to:
  /// **'Đã ngừng chia sẻ'**
  String get shareStopped;

  /// No description provided for @shareMessage.
  ///
  /// In vi, this message translates to:
  /// **'Học bộ thẻ \"{title}\" trên hifive: {link}\nHoặc mở hifive, vào Bộ thẻ, chọn Nhập mã: {code}'**
  String shareMessage(String title, String link, String code);

  /// No description provided for @importDeck.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mã'**
  String get importDeck;

  /// No description provided for @importTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhập bộ thẻ được chia sẻ'**
  String get importTitle;

  /// No description provided for @importHint.
  ///
  /// In vi, this message translates to:
  /// **'Mã 6 ký tự hoặc liên kết'**
  String get importHint;

  /// No description provided for @importOpen.
  ///
  /// In vi, this message translates to:
  /// **'Xem bộ thẻ'**
  String get importOpen;

  /// No description provided for @importAdd.
  ///
  /// In vi, this message translates to:
  /// **'Thêm vào bộ thẻ của tôi'**
  String get importAdd;

  /// No description provided for @importAdded.
  ///
  /// In vi, this message translates to:
  /// **'Đã thêm \"{title}\"'**
  String importAdded(String title);

  /// No description provided for @importBadCode.
  ///
  /// In vi, this message translates to:
  /// **'Mã gồm 6 chữ và số, ví dụ K7M2QX.'**
  String get importBadCode;

  /// No description provided for @importWordCount.
  ///
  /// In vi, this message translates to:
  /// **'{n} từ'**
  String importWordCount(int n);

  /// No description provided for @importMore.
  ///
  /// In vi, this message translates to:
  /// **'và {n} từ nữa'**
  String importMore(int n);

  /// No description provided for @shareErrorNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy bộ thẻ với mã này. Có thể nó đã ngừng được chia sẻ.'**
  String get shareErrorNotFound;

  /// No description provided for @shareErrorOffline.
  ///
  /// In vi, this message translates to:
  /// **'Không kết nối được. Kiểm tra mạng rồi thử lại.'**
  String get shareErrorOffline;

  /// No description provided for @shareErrorSignIn.
  ///
  /// In vi, this message translates to:
  /// **'Bạn cần đăng nhập và có kết nối mạng để chia sẻ.'**
  String get shareErrorSignIn;

  /// No description provided for @shareErrorTooMany.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã chia sẻ 100 bộ thẻ. Hãy ngừng chia sẻ bớt rồi thử lại.'**
  String get shareErrorTooMany;

  /// No description provided for @shareErrorRejected.
  ///
  /// In vi, this message translates to:
  /// **'Bộ thẻ này quá lớn để chia sẻ (tối đa 500 từ).'**
  String get shareErrorRejected;

  /// No description provided for @helpTitle8.
  ///
  /// In vi, this message translates to:
  /// **'Khu vườn & Tập trung'**
  String get helpTitle8;

  /// No description provided for @helpBody8.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi ngày bạn học, khu vườn của bạn lại xanh thêm một chút.\n\nCây lớn lên từ việc học\n\n• Mỗi lần ôn một từ mới hoặc một từ đến hạn là một lần tưới cây, nếu bạn dành ít nhất 1,5 giây để nhớ. Mỗi ngày cây nhận tối đa 5 lần tưới; đủ 10 lần trong 3 ngày khác nhau, một cây học mọc trong vườn.\n• Chọn loài cây học trong mục Vườn. Học càng đều, càng mở khoá thêm nhiều loài.\n\nChế độ Tập trung\n\n• Đặt thời gian, gắn nhãn (Tiếng Anh, Viết, Công việc…) rồi bắt đầu: cây lớn dần theo thời gian bạn tập trung.\n• Trên iPhone, bạn có thể chặn các app gây xao nhãng trong lúc tập trung.\n• Rời app quá 30 giây hoặc bỏ cuộc thì cây héo. Khoá màn hình thì cây vẫn lớn.\n• Sau phiên từ 25 phút, ôn vài từ đến hạn để cây nở hoa.\n\nSắp ra mắt\n\n• Âm thanh thư giãn và bài tập thở.\n• Widget màn hình chính cho cây đang lớn và số từ cần ôn.'**
  String get helpBody8;

  /// No description provided for @helpTitle9.
  ///
  /// In vi, this message translates to:
  /// **'Luyện nghe'**
  String get helpTitle9;

  /// No description provided for @helpBody9.
  ///
  /// In vi, this message translates to:
  /// **'Tai quen tiếng nhờ nghe mỗi ngày một chút. Luyện nghe có hai thẻ: Nghe hiểu và Nghe – Chép.\n\nNghe hiểu\n\n• Podcast và video chọn lọc theo trình độ, phát ngay trong app: lùi hoặc tới 5 giây, nghe chậm 0.75× hay 0.5×.\n• App nhớ chỗ bạn đang nghe, tự chuyển sang tập tiếp theo và đánh dấu tập đã nghe xong.\n• Gặp từ lạ thì bấm Lưu từ, từ đó sẽ có trong Ôn hôm nay.\n\nNghe – Chép\n\n• Gần 2.000 bài thu âm giọng thật (hội thoại, truyện, tin tức, TOEIC, IELTS, TED-Ed…): nghe từng câu, gõ lại rồi kiểm tra từng từ. Cần thì nghe chậm 0.75×.\n• Đọc to: chép xong một câu thì đọc to câu đó, điện thoại nhận giọng và chấm từng từ.\n• Câu ngắn theo trình độ, theo chủ đề hoặc từ bạn đang học, đọc bằng giọng máy.\n\nMục tiêu\n\n• Nghe đủ 1 phút là ngày đó được tính vào chuỗi. Mục tiêu gợi ý: 30 phút mỗi ngày.\n\nSắp ra mắt\n\n• Phụ đề song ngữ chạy theo lời.\n• Thêm nhiều nguồn nghe cho từng trình độ.'**
  String get helpBody9;

  /// No description provided for @helpTitle10.
  ///
  /// In vi, this message translates to:
  /// **'Cộng đồng'**
  String get helpTitle10;

  /// No description provided for @helpBody10.
  ///
  /// In vi, this message translates to:
  /// **'Học cùng nhau thì dễ giữ nhịp hơn. Mở Bộ thẻ rồi bấm biểu tượng quả địa cầu để vào Cộng đồng.\n\nChia sẻ bộ thẻ\n\n• Mở bộ thẻ, chọn ••• rồi Chia sẻ bộ thẻ để nhận mã 6 ký tự và liên kết gửi cho bạn bè.\n• Trong Bộ thẻ, bấm Nhập mã, dán mã hoặc liên kết, xem trước rồi thêm vào bộ của bạn.\n• Chỉ từ và nghĩa được chia sẻ, tiến độ học của bạn thì không.\n\nKhám phá\n\n• Tìm bộ thẻ công khai, xem phổ biến hay mới nhất và thêm vào bộ của bạn.\n• Bật Công khai khi chia sẻ để bộ thẻ của bạn hiện ở đây (lần đầu cần đồng ý quy tắc cộng đồng).\n• Gặp bộ thẻ không phù hợp thì Báo cáo, hoặc Chặn người tạo.\n\nNhóm học\n\n• Tạo nhóm, đặt mục tiêu số ngày học mỗi tuần rồi gửi mã mời cho bạn bè.\n• Bảng tuần cho thấy ai đã học ngày nào và ai đạt mục tiêu. Ôn từ, học bài hay nghe một phút đều được tính.\n\nLớp học\n\n• Giáo viên tạo lớp, gửi mã cho học sinh và giao bộ thẻ có hạn chót.\n• Học sinh bấm Học để thêm bộ thẻ và ôn như bình thường; tiến độ tự cập nhật.\n• Giáo viên xem từng học sinh đã học bao nhiêu từ, ai đã xong, ai trễ hạn.'**
  String get helpBody10;

  /// No description provided for @helpTitle11.
  ///
  /// In vi, this message translates to:
  /// **'Nói & phát âm'**
  String get helpTitle11;

  /// No description provided for @helpBody11.
  ///
  /// In vi, this message translates to:
  /// **'Ba cách luyện nói, đều được chấm ngay trên điện thoại.\n\nNói theo\n\n• Chọn một bài thu âm; với mỗi câu, nghe giọng bản xứ rồi nói theo: Nói cùng lúc với giọng mẫu, hoặc Nghe xong rồi nói.\n• App chấm từng từ, cho biết tốc độ so với bản gốc và độ trễ, rồi phát giọng mẫu và giọng bạn để so.\n• Bấm dừng và chấm xong thì mới sang câu tiếp theo.\n\nĐọc to\n\n• Trong Nghe – Chép, chép xong một câu thì đọc to câu đó để luyện phát âm.\n\nLuyện nói 4-3-2\n\n• Chọn một chủ đề, xem gợi ý ý tưởng, rồi nói ba vòng: 4 phút, 3 phút và 2 phút. Nói lại cùng nội dung trong ít thời gian hơn giúp bạn nói trôi chảy hơn.\n• Sau mỗi vòng: số từ mỗi phút, số lần ngập ngừng và số từ đệm như um, uh.\n• Bấm nhận xét để AI xem cả ba vòng và gợi ý cách nói hay hơn.\n\nLưu ý\n\n• Lần đầu dùng, app xin quyền micro và nhận dạng giọng nói. Hiện có trên iPhone; Android sắp ra mắt.'**
  String get helpBody11;

  /// No description provided for @helpTitle12.
  ///
  /// In vi, this message translates to:
  /// **'Đọc hiểu SQ3R'**
  String get helpTitle12;

  /// No description provided for @helpBody12.
  ///
  /// In vi, this message translates to:
  /// **'SQ3R là phương pháp đọc để nhớ lâu, gồm năm bước. Bài đọc là truyện ngắn, truyện thiếu nhi, tin tức và bài TED-Ed từ A1 đến C2.\n\nNăm bước\n\n1. Xem lướt: tiêu đề, độ dài, câu mở đầu; đoán xem bài nói về gì.\n2. Đặt câu hỏi: viết 1–3 câu hỏi bạn muốn bài trả lời.\n3. Đọc: đọc kỹ để tìm câu trả lời; chạm vào một từ để tra nghĩa và lưu.\n4. Nhớ lại: gấp bài lại và tóm tắt bằng trí nhớ. AI cho biết bạn nhớ được bao nhiêu ý chính, ý nào còn sót, chỗ nào nhớ sai.\n5. Ôn lại: bài quay lại sau 1, 3, 7, 14 rồi 30 ngày, trong mục Ôn lại hôm nay.\n\nMẹo\n\n• Không cần nhớ từng chữ: viết bằng lời của bạn, ý chính mới là điều quan trọng.'**
  String get helpBody12;

  /// No description provided for @sharePublic.
  ///
  /// In vi, this message translates to:
  /// **'Công khai trong Khám phá'**
  String get sharePublic;

  /// No description provided for @sharePublicOn.
  ///
  /// In vi, this message translates to:
  /// **'Mọi người đều tìm thấy bộ thẻ này. Tên hiển thị: {name}'**
  String sharePublicOn(String name);

  /// No description provided for @sharePublicOff.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ ai có mã hoặc liên kết mới mở được.'**
  String get sharePublicOff;

  /// No description provided for @rulesTitle.
  ///
  /// In vi, this message translates to:
  /// **'Quy tắc cộng đồng'**
  String get rulesTitle;

  /// No description provided for @rulesBody.
  ///
  /// In vi, this message translates to:
  /// **'Bộ thẻ công khai giúp mọi người cùng học. Khi công khai, bạn đồng ý:\n\n• Chỉ chia sẻ nội dung học ngôn ngữ.\n• Không có nội dung xúc phạm, thù ghét, khiêu dâm, bạo lực hay thông tin cá nhân của người khác.\n• Không spam, không quảng cáo.\n• Chỉ dùng nội dung bạn có quyền chia sẻ.\n\nBộ thẻ bị nhiều người báo cáo sẽ tạm ẩn để xem xét; tài khoản vi phạm có thể bị khoá.'**
  String get rulesBody;

  /// No description provided for @rulesAccept.
  ///
  /// In vi, this message translates to:
  /// **'Tôi đồng ý'**
  String get rulesAccept;

  /// No description provided for @exploreTitle.
  ///
  /// In vi, this message translates to:
  /// **'Khám phá bộ thẻ'**
  String get exploreTitle;

  /// No description provided for @exploreSearch.
  ///
  /// In vi, this message translates to:
  /// **'Tìm bộ thẻ'**
  String get exploreSearch;

  /// No description provided for @explorePopular.
  ///
  /// In vi, this message translates to:
  /// **'Phổ biến'**
  String get explorePopular;

  /// No description provided for @exploreNewest.
  ///
  /// In vi, this message translates to:
  /// **'Mới nhất'**
  String get exploreNewest;

  /// No description provided for @exploreEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có bộ thẻ công khai nào. Hãy chia sẻ bộ thẻ của bạn và bật Công khai để là người đầu tiên!'**
  String get exploreEmpty;

  /// No description provided for @exploreNoResults.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy bộ thẻ nào khớp.'**
  String get exploreNoResults;

  /// No description provided for @exploreMore.
  ///
  /// In vi, this message translates to:
  /// **'Xem thêm'**
  String get exploreMore;

  /// No description provided for @exploreMeta.
  ///
  /// In vi, this message translates to:
  /// **'{count} từ · {author}'**
  String exploreMeta(int count, String author);

  /// No description provided for @exploreAdds.
  ///
  /// In vi, this message translates to:
  /// **'{count} lượt thêm'**
  String exploreAdds(int count);

  /// No description provided for @exploreAuthorUnknown.
  ///
  /// In vi, this message translates to:
  /// **'Người học hifive'**
  String get exploreAuthorUnknown;

  /// No description provided for @exploreUnblock.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ chặn mọi người bạn đã chặn'**
  String get exploreUnblock;

  /// No description provided for @exploreUnblocked.
  ///
  /// In vi, this message translates to:
  /// **'Đã bỏ chặn'**
  String get exploreUnblocked;

  /// No description provided for @reportDeck.
  ///
  /// In vi, this message translates to:
  /// **'Báo cáo'**
  String get reportDeck;

  /// No description provided for @reportTitle.
  ///
  /// In vi, this message translates to:
  /// **'Báo cáo bộ thẻ này'**
  String get reportTitle;

  /// No description provided for @reportOffensive.
  ///
  /// In vi, this message translates to:
  /// **'Xúc phạm hoặc không phù hợp'**
  String get reportOffensive;

  /// No description provided for @reportSpam.
  ///
  /// In vi, this message translates to:
  /// **'Spam hoặc quảng cáo'**
  String get reportSpam;

  /// No description provided for @reportWrong.
  ///
  /// In vi, this message translates to:
  /// **'Nhiều chỗ sai'**
  String get reportWrong;

  /// No description provided for @reportCopyright.
  ///
  /// In vi, this message translates to:
  /// **'Vi phạm bản quyền'**
  String get reportCopyright;

  /// No description provided for @reportOther.
  ///
  /// In vi, this message translates to:
  /// **'Lý do khác'**
  String get reportOther;

  /// No description provided for @reportDone.
  ///
  /// In vi, this message translates to:
  /// **'Cảm ơn bạn. Bộ thẻ này sẽ không hiện với bạn nữa.'**
  String get reportDone;

  /// No description provided for @blockOwner.
  ///
  /// In vi, this message translates to:
  /// **'Chặn người tạo'**
  String get blockOwner;

  /// No description provided for @blockTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chặn {author}?'**
  String blockTitle(String author);

  /// No description provided for @blockBody.
  ///
  /// In vi, this message translates to:
  /// **'Bạn sẽ không thấy bộ thẻ nào của người này trong Khám phá nữa. Có thể bỏ chặn ở cuối trang Khám phá.'**
  String get blockBody;

  /// No description provided for @blockDone.
  ///
  /// In vi, this message translates to:
  /// **'Đã chặn'**
  String get blockDone;

  /// No description provided for @editDeck.
  ///
  /// In vi, this message translates to:
  /// **'Sửa bộ thẻ'**
  String get editDeck;

  /// No description provided for @deckName.
  ///
  /// In vi, this message translates to:
  /// **'Tên bộ thẻ'**
  String get deckName;

  /// No description provided for @deckIcon.
  ///
  /// In vi, this message translates to:
  /// **'Biểu tượng'**
  String get deckIcon;

  /// No description provided for @save.
  ///
  /// In vi, this message translates to:
  /// **'Lưu'**
  String get save;

  /// No description provided for @deckCreate.
  ///
  /// In vi, this message translates to:
  /// **'Tạo bộ thẻ'**
  String get deckCreate;

  /// No description provided for @deckOrAi.
  ///
  /// In vi, this message translates to:
  /// **'Hoặc để AI tạo sẵn từ theo chủ đề'**
  String get deckOrAi;

  /// No description provided for @deckMine.
  ///
  /// In vi, this message translates to:
  /// **'Bộ thẻ của bạn'**
  String get deckMine;

  /// No description provided for @addWords.
  ///
  /// In vi, this message translates to:
  /// **'Thêm từ'**
  String get addWords;

  /// No description provided for @addWordTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thêm từ vào bộ'**
  String get addWordTitle;

  /// No description provided for @addWordWord.
  ///
  /// In vi, this message translates to:
  /// **'Từ hoặc cụm từ'**
  String get addWordWord;

  /// No description provided for @addWordMeaning.
  ///
  /// In vi, this message translates to:
  /// **'Nghĩa'**
  String get addWordMeaning;

  /// No description provided for @addWordExample.
  ///
  /// In vi, this message translates to:
  /// **'Câu ví dụ (không bắt buộc)'**
  String get addWordExample;

  /// No description provided for @addWordSave.
  ///
  /// In vi, this message translates to:
  /// **'Thêm'**
  String get addWordSave;

  /// No description provided for @addWordDone.
  ///
  /// In vi, this message translates to:
  /// **'Xong'**
  String get addWordDone;

  /// No description provided for @addWordAdded.
  ///
  /// In vi, this message translates to:
  /// **'Đã thêm {n} từ'**
  String addWordAdded(int n);

  /// No description provided for @addWordExists.
  ///
  /// In vi, this message translates to:
  /// **'Từ này đã có trong bộ thẻ.'**
  String get addWordExists;

  /// No description provided for @deckDescription.
  ///
  /// In vi, this message translates to:
  /// **'Mô tả (không bắt buộc)'**
  String get deckDescription;

  /// No description provided for @communityTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cộng đồng'**
  String get communityTitle;

  /// No description provided for @tabExplore.
  ///
  /// In vi, this message translates to:
  /// **'Khám phá'**
  String get tabExplore;

  /// No description provided for @tabGroups.
  ///
  /// In vi, this message translates to:
  /// **'Nhóm học'**
  String get tabGroups;

  /// No description provided for @tabClasses.
  ///
  /// In vi, this message translates to:
  /// **'Lớp học'**
  String get tabClasses;

  /// No description provided for @groupsIntro.
  ///
  /// In vi, this message translates to:
  /// **'Học cùng bạn bè: đặt mục tiêu số ngày học mỗi tuần và xem ai đã học hôm nay.'**
  String get groupsIntro;

  /// No description provided for @classesIntro.
  ///
  /// In vi, this message translates to:
  /// **'Giáo viên giao bộ thẻ có hạn chót và xem tiến độ từng học sinh.'**
  String get classesIntro;

  /// No description provided for @groupCreate.
  ///
  /// In vi, this message translates to:
  /// **'Tạo nhóm'**
  String get groupCreate;

  /// No description provided for @classCreate.
  ///
  /// In vi, this message translates to:
  /// **'Tạo lớp'**
  String get classCreate;

  /// No description provided for @circleJoin.
  ///
  /// In vi, this message translates to:
  /// **'Vào bằng mã'**
  String get circleJoin;

  /// No description provided for @groupsEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa ở nhóm nào. Tạo nhóm rồi gửi mã cho bạn bè.'**
  String get groupsEmpty;

  /// No description provided for @classesEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa ở lớp nào. Nhập mã giáo viên gửi, hoặc tạo lớp nếu bạn là giáo viên.'**
  String get classesEmpty;

  /// No description provided for @circleMembers.
  ///
  /// In vi, this message translates to:
  /// **'{n} thành viên'**
  String circleMembers(int n);

  /// No description provided for @circleTeacher.
  ///
  /// In vi, this message translates to:
  /// **'Giáo viên'**
  String get circleTeacher;

  /// No description provided for @circleOwner.
  ///
  /// In vi, this message translates to:
  /// **'Trưởng nhóm'**
  String get circleOwner;

  /// No description provided for @circleYou.
  ///
  /// In vi, this message translates to:
  /// **'Bạn'**
  String get circleYou;

  /// No description provided for @circleMemberUnknown.
  ///
  /// In vi, this message translates to:
  /// **'Thành viên'**
  String get circleMemberUnknown;

  /// No description provided for @circleGoal.
  ///
  /// In vi, this message translates to:
  /// **'Mục tiêu {n} ngày/tuần'**
  String circleGoal(int n);

  /// No description provided for @circleGoalLabel.
  ///
  /// In vi, this message translates to:
  /// **'Mục tiêu mỗi tuần'**
  String get circleGoalLabel;

  /// No description provided for @circleDays.
  ///
  /// In vi, this message translates to:
  /// **'{n} ngày'**
  String circleDays(int n);

  /// No description provided for @circleNameHint.
  ///
  /// In vi, this message translates to:
  /// **'Tên'**
  String get circleNameHint;

  /// No description provided for @groupCreateTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tạo nhóm học'**
  String get groupCreateTitle;

  /// No description provided for @classCreateTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tạo lớp học'**
  String get classCreateTitle;

  /// No description provided for @circleEditTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sửa tên và mục tiêu'**
  String get circleEditTitle;

  /// No description provided for @circleJoinTitle.
  ///
  /// In vi, this message translates to:
  /// **'Vào nhóm hoặc lớp'**
  String get circleJoinTitle;

  /// No description provided for @circleJoinHint.
  ///
  /// In vi, this message translates to:
  /// **'Mã 6 ký tự'**
  String get circleJoinHint;

  /// No description provided for @circleCode.
  ///
  /// In vi, this message translates to:
  /// **'Mã mời'**
  String get circleCode;

  /// No description provided for @circleInvite.
  ///
  /// In vi, this message translates to:
  /// **'Mời bạn'**
  String get circleInvite;

  /// No description provided for @groupInviteMessage.
  ///
  /// In vi, this message translates to:
  /// **'Học cùng mình trong nhóm \"{name}\" trên hifive: {link}\nHoặc mở hifive, vào Bộ thẻ, chọn Cộng đồng, Nhóm học, Vào bằng mã: {code}'**
  String groupInviteMessage(String name, String link, String code);

  /// No description provided for @classInviteMessage.
  ///
  /// In vi, this message translates to:
  /// **'Vào lớp \"{name}\" trên hifive: {link}\nHoặc mở hifive, vào Bộ thẻ, chọn Cộng đồng, Lớp học, Vào bằng mã: {code}'**
  String classInviteMessage(String name, String link, String code);

  /// No description provided for @circleThisWeek.
  ///
  /// In vi, this message translates to:
  /// **'Tuần này'**
  String get circleThisWeek;

  /// No description provided for @circleReached.
  ///
  /// In vi, this message translates to:
  /// **'Đạt mục tiêu'**
  String get circleReached;

  /// No description provided for @circleLeave.
  ///
  /// In vi, this message translates to:
  /// **'Rời nhóm'**
  String get circleLeave;

  /// No description provided for @classLeave.
  ///
  /// In vi, this message translates to:
  /// **'Rời lớp'**
  String get classLeave;

  /// No description provided for @circleLeaveTitle.
  ///
  /// In vi, this message translates to:
  /// **'Rời \"{name}\"?'**
  String circleLeaveTitle(String name);

  /// No description provided for @circleLeaveBody.
  ///
  /// In vi, this message translates to:
  /// **'Bạn có thể vào lại bằng mã mời.'**
  String get circleLeaveBody;

  /// No description provided for @circleRemove.
  ///
  /// In vi, this message translates to:
  /// **'Mời ra'**
  String get circleRemove;

  /// No description provided for @circleRemoveTitle.
  ///
  /// In vi, this message translates to:
  /// **'Mời {name} ra khỏi nhóm?'**
  String circleRemoveTitle(String name);

  /// No description provided for @circleRemoveBody.
  ///
  /// In vi, this message translates to:
  /// **'Người này có thể vào lại nếu còn mã mời.'**
  String get circleRemoveBody;

  /// No description provided for @circleEdit.
  ///
  /// In vi, this message translates to:
  /// **'Sửa'**
  String get circleEdit;

  /// No description provided for @circleErrorNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy nhóm hoặc lớp với mã này.'**
  String get circleErrorNotFound;

  /// No description provided for @circleErrorTooMany.
  ///
  /// In vi, this message translates to:
  /// **'Nhóm đã đủ người, hoặc bạn đã ở quá nhiều nhóm và lớp.'**
  String get circleErrorTooMany;

  /// No description provided for @classAssign.
  ///
  /// In vi, this message translates to:
  /// **'Giao bộ thẻ'**
  String get classAssign;

  /// No description provided for @classAssignTitle.
  ///
  /// In vi, this message translates to:
  /// **'Giao bộ thẻ cho lớp'**
  String get classAssignTitle;

  /// No description provided for @classPickDeck.
  ///
  /// In vi, this message translates to:
  /// **'Chọn bộ thẻ'**
  String get classPickDeck;

  /// No description provided for @classDue.
  ///
  /// In vi, this message translates to:
  /// **'Hạn chót'**
  String get classDue;

  /// No description provided for @classAssignments.
  ///
  /// In vi, this message translates to:
  /// **'Bộ thẻ được giao'**
  String get classAssignments;

  /// No description provided for @classNoAssignments.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có bộ thẻ nào được giao.'**
  String get classNoAssignments;

  /// No description provided for @classDueOn.
  ///
  /// In vi, this message translates to:
  /// **'Hạn {date}'**
  String classDueOn(String date);

  /// No description provided for @classProgress.
  ///
  /// In vi, this message translates to:
  /// **'{done}/{total} từ'**
  String classProgress(int done, int total);

  /// No description provided for @classDoneCount.
  ///
  /// In vi, this message translates to:
  /// **'{done}/{all} học sinh đã xong'**
  String classDoneCount(int done, int all);

  /// No description provided for @classStudy.
  ///
  /// In vi, this message translates to:
  /// **'Học'**
  String get classStudy;

  /// No description provided for @classDone.
  ///
  /// In vi, this message translates to:
  /// **'Xong'**
  String get classDone;

  /// No description provided for @classLate.
  ///
  /// In vi, this message translates to:
  /// **'Trễ hạn'**
  String get classLate;

  /// No description provided for @classStudents.
  ///
  /// In vi, this message translates to:
  /// **'Học sinh'**
  String get classStudents;

  /// No description provided for @classUnassign.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ giao'**
  String get classUnassign;

  /// No description provided for @classNoStudents.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có học sinh. Gửi mã mời cho lớp.'**
  String get classNoStudents;

  /// No description provided for @classNoDecks.
  ///
  /// In vi, this message translates to:
  /// **'Hãy tạo một bộ thẻ có từ trước, rồi giao cho lớp.'**
  String get classNoDecks;

  /// No description provided for @continueWithEmail.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục với email'**
  String get continueWithEmail;

  /// No description provided for @resetNeedsEmail.
  ///
  /// In vi, this message translates to:
  /// **'Nhập email để nhận liên kết đặt lại mật khẩu.'**
  String get resetNeedsEmail;

  /// No description provided for @resetSent.
  ///
  /// In vi, this message translates to:
  /// **'Đã gửi email đặt lại mật khẩu.'**
  String get resetSent;

  /// No description provided for @createAccountTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tạo tài khoản Hifive'**
  String get createAccountTitle;

  /// No description provided for @emailSignInTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập bằng email'**
  String get emailSignInTitle;

  /// No description provided for @emailSignInBody.
  ///
  /// In vi, this message translates to:
  /// **'Lưu tiến độ và học tiếp trên mọi thiết bị.'**
  String get emailSignInBody;

  /// No description provided for @emailHint.
  ///
  /// In vi, this message translates to:
  /// **'Email'**
  String get emailHint;

  /// No description provided for @passwordHint.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu'**
  String get passwordHint;

  /// No description provided for @working.
  ///
  /// In vi, this message translates to:
  /// **'Đang xử lý...'**
  String get working;

  /// No description provided for @createAccount.
  ///
  /// In vi, this message translates to:
  /// **'Tạo tài khoản'**
  String get createAccount;

  /// No description provided for @signIn.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập'**
  String get signIn;

  /// No description provided for @haveAccountSignIn.
  ///
  /// In vi, this message translates to:
  /// **'Đã có tài khoản? Đăng nhập'**
  String get haveAccountSignIn;

  /// No description provided for @createNewAccount.
  ///
  /// In vi, this message translates to:
  /// **'Tạo tài khoản mới'**
  String get createNewAccount;

  /// No description provided for @forgotPassword.
  ///
  /// In vi, this message translates to:
  /// **'Quên mật khẩu?'**
  String get forgotPassword;

  /// No description provided for @dictTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tra từ'**
  String get dictTitle;

  /// No description provided for @dictSearchHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập từ tiếng Anh hoặc Việt'**
  String get dictSearchHint;

  /// No description provided for @dictAddTo.
  ///
  /// In vi, this message translates to:
  /// **'Thêm vào: {deck}'**
  String dictAddTo(String deck);

  /// No description provided for @dictNewDeck.
  ///
  /// In vi, this message translates to:
  /// **'Bộ mới…'**
  String get dictNewDeck;

  /// No description provided for @dictRecent.
  ///
  /// In vi, this message translates to:
  /// **'Gần đây'**
  String get dictRecent;

  /// No description provided for @dictClearRecent.
  ///
  /// In vi, this message translates to:
  /// **'Xóa lịch sử tra'**
  String get dictClearRecent;

  /// No description provided for @dictAddedCount.
  ///
  /// In vi, this message translates to:
  /// **'Đã thêm {n}'**
  String dictAddedCount(int n);

  /// No description provided for @dictAdd.
  ///
  /// In vi, this message translates to:
  /// **'Thêm'**
  String get dictAdd;

  /// No description provided for @dictAddWord.
  ///
  /// In vi, this message translates to:
  /// **'Thêm {word} vào {deck}'**
  String dictAddWord(String word, String deck);

  /// No description provided for @dictUndoWord.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ {word} khỏi {deck}'**
  String dictUndoWord(String word, String deck);

  /// No description provided for @dictAddToDeck.
  ///
  /// In vi, this message translates to:
  /// **'Thêm vào \"{deck}\"'**
  String dictAddToDeck(String deck);

  /// No description provided for @dictInDeck.
  ///
  /// In vi, this message translates to:
  /// **'Đã có trong bộ này'**
  String get dictInDeck;

  /// No description provided for @dictLearningIn.
  ///
  /// In vi, this message translates to:
  /// **'Đang học ở \"{deck}\"'**
  String dictLearningIn(String deck);

  /// No description provided for @dictManual.
  ///
  /// In vi, this message translates to:
  /// **'Tự nhập \"{word}\"'**
  String dictManual(String word);

  /// No description provided for @dictManualPlain.
  ///
  /// In vi, this message translates to:
  /// **'Tự nhập từ mới'**
  String get dictManualPlain;

  /// No description provided for @dictDidYouMean.
  ///
  /// In vi, this message translates to:
  /// **'Có phải bạn muốn tìm'**
  String get dictDidYouMean;

  /// No description provided for @dictMoreWords.
  ///
  /// In vi, this message translates to:
  /// **'Các từ bắt đầu như vậy'**
  String get dictMoreWords;

  /// No description provided for @dictNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy \"{word}\"'**
  String dictNotFound(String word);

  /// No description provided for @dictNotFoundBody.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra chính tả, hoặc tự nhập từ này cùng nghĩa của nó.'**
  String get dictNotFoundBody;

  /// No description provided for @dictTooLong.
  ///
  /// In vi, this message translates to:
  /// **'Hãy nhập một từ hoặc một cụm từ ngắn.'**
  String get dictTooLong;

  /// No description provided for @dictFromVietnamese.
  ///
  /// In vi, this message translates to:
  /// **'Tiếng Việt → tiếng Anh'**
  String get dictFromVietnamese;

  /// No description provided for @dictFormPast.
  ///
  /// In vi, this message translates to:
  /// **'quá khứ của {lemma}'**
  String dictFormPast(String lemma);

  /// No description provided for @dictFormPastParticiple.
  ///
  /// In vi, this message translates to:
  /// **'quá khứ phân từ của {lemma}'**
  String dictFormPastParticiple(String lemma);

  /// No description provided for @dictFormIng.
  ///
  /// In vi, this message translates to:
  /// **'dạng -ing của {lemma}'**
  String dictFormIng(String lemma);

  /// No description provided for @dictFormPlural.
  ///
  /// In vi, this message translates to:
  /// **'số nhiều của {lemma}'**
  String dictFormPlural(String lemma);

  /// No description provided for @dictFormComparative.
  ///
  /// In vi, this message translates to:
  /// **'so sánh hơn của {lemma}'**
  String dictFormComparative(String lemma);

  /// No description provided for @dictFormSuperlative.
  ///
  /// In vi, this message translates to:
  /// **'so sánh nhất của {lemma}'**
  String dictFormSuperlative(String lemma);

  /// No description provided for @dictFormThird.
  ///
  /// In vi, this message translates to:
  /// **'ngôi thứ ba số ít của {lemma}'**
  String dictFormThird(String lemma);

  /// No description provided for @dictFormOther.
  ///
  /// In vi, this message translates to:
  /// **'một dạng của {lemma}'**
  String dictFormOther(String lemma);

  /// No description provided for @dictSpellingOf.
  ///
  /// In vi, this message translates to:
  /// **'cách viết khác'**
  String get dictSpellingOf;

  /// No description provided for @dictContraction.
  ///
  /// In vi, this message translates to:
  /// **'{typed} = {expansion}'**
  String dictContraction(String typed, String expansion);

  /// No description provided for @dictNeedsMeaning.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có nghĩa tiếng Việt'**
  String get dictNeedsMeaning;

  /// No description provided for @dictAddMeaning.
  ///
  /// In vi, this message translates to:
  /// **'Thêm nghĩa'**
  String get dictAddMeaning;

  /// No description provided for @dictDownloading.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải từ điển ngoại tuyến…'**
  String get dictDownloading;

  /// No description provided for @dictOffline.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải được từ điển ngoại tuyến, nên chỉ tìm được từ có sẵn của hifive.'**
  String get dictOffline;

  /// No description provided for @dictPickMeanings.
  ///
  /// In vi, this message translates to:
  /// **'Chọn nghĩa cho thẻ (tối đa 3)'**
  String get dictPickMeanings;

  /// No description provided for @dictEditMeaning.
  ///
  /// In vi, this message translates to:
  /// **'Sửa nghĩa'**
  String get dictEditMeaning;

  /// No description provided for @dictMeaningHint.
  ///
  /// In vi, this message translates to:
  /// **'Nghĩa trên thẻ'**
  String get dictMeaningHint;

  /// No description provided for @dictExample.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ'**
  String get dictExample;

  /// No description provided for @dictDefinition.
  ///
  /// In vi, this message translates to:
  /// **'Định nghĩa tiếng Anh'**
  String get dictDefinition;

  /// No description provided for @dictSource.
  ///
  /// In vi, this message translates to:
  /// **'Nguồn: {source}'**
  String dictSource(String source);

  /// No description provided for @dictSpeak.
  ///
  /// In vi, this message translates to:
  /// **'Nghe phát âm'**
  String get dictSpeak;

  /// No description provided for @dictClear.
  ///
  /// In vi, this message translates to:
  /// **'Xóa nội dung tìm'**
  String get dictClear;

  /// No description provided for @dictLabelSlang.
  ///
  /// In vi, this message translates to:
  /// **'tiếng lóng'**
  String get dictLabelSlang;

  /// No description provided for @dictLabelInformal.
  ///
  /// In vi, this message translates to:
  /// **'thân mật'**
  String get dictLabelInformal;

  /// No description provided for @dictLabelFigurative.
  ///
  /// In vi, this message translates to:
  /// **'nghĩa bóng'**
  String get dictLabelFigurative;

  /// No description provided for @dictLabelUs.
  ///
  /// In vi, this message translates to:
  /// **'Mỹ'**
  String get dictLabelUs;

  /// No description provided for @dictLabelUk.
  ///
  /// In vi, this message translates to:
  /// **'Anh'**
  String get dictLabelUk;

  /// No description provided for @dictLabelLiterary.
  ///
  /// In vi, this message translates to:
  /// **'văn chương'**
  String get dictLabelLiterary;

  /// No description provided for @dictLabelHumorous.
  ///
  /// In vi, this message translates to:
  /// **'đùa'**
  String get dictLabelHumorous;

  /// No description provided for @dictLabelFormal.
  ///
  /// In vi, this message translates to:
  /// **'trang trọng'**
  String get dictLabelFormal;

  /// No description provided for @dictLabelVulgar.
  ///
  /// In vi, this message translates to:
  /// **'thô tục'**
  String get dictLabelVulgar;

  /// No description provided for @dictLabelOffensive.
  ///
  /// In vi, this message translates to:
  /// **'xúc phạm'**
  String get dictLabelOffensive;

  /// No description provided for @dictLabelDerogatory.
  ///
  /// In vi, this message translates to:
  /// **'miệt thị'**
  String get dictLabelDerogatory;

  /// No description provided for @dictDetails.
  ///
  /// In vi, this message translates to:
  /// **'Giải nghĩa'**
  String get dictDetails;

  /// No description provided for @dictSynonyms.
  ///
  /// In vi, this message translates to:
  /// **'Đồng nghĩa: {words}'**
  String dictSynonyms(String words);

  /// No description provided for @dictAntonyms.
  ///
  /// In vi, this message translates to:
  /// **'Trái nghĩa: {words}'**
  String dictAntonyms(String words);

  /// No description provided for @dictPhrases.
  ///
  /// In vi, this message translates to:
  /// **'Cụm từ'**
  String get dictPhrases;

  /// No description provided for @dictSignInForMore.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập để xem giải nghĩa, ví dụ và từ đồng nghĩa.'**
  String get dictSignInForMore;

  /// No description provided for @dictDetailsLoading.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải giải nghĩa…'**
  String get dictDetailsLoading;

  /// No description provided for @dictScan.
  ///
  /// In vi, this message translates to:
  /// **'Quét chữ'**
  String get dictScan;

  /// No description provided for @scanTakePhoto.
  ///
  /// In vi, this message translates to:
  /// **'Chụp ảnh'**
  String get scanTakePhoto;

  /// No description provided for @scanChoosePhoto.
  ///
  /// In vi, this message translates to:
  /// **'Chọn ảnh'**
  String get scanChoosePhoto;

  /// No description provided for @scanAllowCamera.
  ///
  /// In vi, this message translates to:
  /// **'Cho phép dùng camera'**
  String get scanAllowCamera;

  /// No description provided for @scanLiveHint.
  ///
  /// In vi, this message translates to:
  /// **'Chạm vào chữ để tra, hoặc chụp lại để chọn từng từ'**
  String get scanLiveHint;

  /// No description provided for @scanCapture.
  ///
  /// In vi, this message translates to:
  /// **'Chụp'**
  String get scanCapture;

  /// No description provided for @scanReading.
  ///
  /// In vi, this message translates to:
  /// **'Đang tìm chữ trong ảnh…'**
  String get scanReading;

  /// No description provided for @scanNoText.
  ///
  /// In vi, this message translates to:
  /// **'Không thấy chữ tiếng Anh nào'**
  String get scanNoText;

  /// No description provided for @scanNoTextBody.
  ///
  /// In vi, this message translates to:
  /// **'Thử chụp gần hơn, đủ sáng và giữ máy thẳng.'**
  String get scanNoTextBody;

  /// No description provided for @scanFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không đọc được ảnh này'**
  String get scanFailed;

  /// No description provided for @scanCameraFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không mở được camera'**
  String get scanCameraFailed;

  /// No description provided for @scanPhotoHint.
  ///
  /// In vi, this message translates to:
  /// **'Chạm vào một từ để tra. Giữ rồi kéo để chọn cả cụm.'**
  String get scanPhotoHint;

  /// No description provided for @scanPickWord.
  ///
  /// In vi, this message translates to:
  /// **'Chạm vào từ cần tra'**
  String get scanPickWord;

  /// No description provided for @scanRetake.
  ///
  /// In vi, this message translates to:
  /// **'Chụp lại'**
  String get scanRetake;

  /// No description provided for @dictTatoebaBy.
  ///
  /// In vi, this message translates to:
  /// **'Tatoeba · {authors}'**
  String dictTatoebaBy(String authors);

  /// No description provided for @wordNotesTitle.
  ///
  /// In vi, this message translates to:
  /// **'Từ vựng trên màn hình khóa'**
  String get wordNotesTitle;

  /// No description provided for @wordNotesBody.
  ///
  /// In vi, this message translates to:
  /// **'{n} từ mỗi ngày, rải từ {from} đến {to}: những từ bạn sắp quên và từ mới sắp học; từ bạn đang nhớ tốt sẽ không bị nhắc.'**
  String wordNotesBody(int n, String from, String to);

  /// No description provided for @deleteAccountTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xóa tài khoản?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản, từ vựng, lịch sử học, khu vườn và các bộ thẻ bạn đã chia sẻ sẽ bị xóa vĩnh viễn trên mọi thiết bị. Không thể khôi phục.'**
  String get deleteAccountConfirm;

  /// No description provided for @deleteAccountAction.
  ///
  /// In vi, this message translates to:
  /// **'Xóa vĩnh viễn'**
  String get deleteAccountAction;

  /// No description provided for @deleteAccountPassword.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mật khẩu để xác nhận'**
  String get deleteAccountPassword;

  /// No description provided for @deleteAccountDone.
  ///
  /// In vi, this message translates to:
  /// **'Đã xóa tài khoản của bạn.'**
  String get deleteAccountDone;

  /// No description provided for @deleteAccountFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xóa được tài khoản. Kiểm tra kết nối mạng rồi thử lại.'**
  String get deleteAccountFailed;

  /// No description provided for @deleteAccountWorking.
  ///
  /// In vi, this message translates to:
  /// **'Đang xóa tài khoản…'**
  String get deleteAccountWorking;

  /// No description provided for @dictSearchBar.
  ///
  /// In vi, this message translates to:
  /// **'Tra từ để thêm vào bộ'**
  String get dictSearchBar;

  /// No description provided for @homeDictSearch.
  ///
  /// In vi, this message translates to:
  /// **'Tra từ Anh – Việt'**
  String get homeDictSearch;

  /// No description provided for @activityWords.
  ///
  /// In vi, this message translates to:
  /// **'Từ vựng'**
  String get activityWords;

  /// No description provided for @activityListening.
  ///
  /// In vi, this message translates to:
  /// **'Nghe'**
  String get activityListening;

  /// No description provided for @activityGames.
  ///
  /// In vi, this message translates to:
  /// **'Trò chơi'**
  String get activityGames;

  /// No description provided for @activityFocus.
  ///
  /// In vi, this message translates to:
  /// **'Tập trung'**
  String get activityFocus;

  /// No description provided for @activityFocusBreak.
  ///
  /// In vi, this message translates to:
  /// **'Giờ nghỉ tập trung'**
  String get activityFocusBreak;

  /// No description provided for @activityWordsCount.
  ///
  /// In vi, this message translates to:
  /// **'{n} từ'**
  String activityWordsCount(int n);

  /// No description provided for @activityKnown.
  ///
  /// In vi, this message translates to:
  /// **'Nhớ {known}/{total}'**
  String activityKnown(int known, int total);

  /// No description provided for @activityMinutes.
  ///
  /// In vi, this message translates to:
  /// **'{n} phút'**
  String activityMinutes(int n);

  /// No description provided for @activityScore.
  ///
  /// In vi, this message translates to:
  /// **'{n} điểm'**
  String activityScore(int n);

  /// No description provided for @activityBest.
  ///
  /// In vi, this message translates to:
  /// **'Kỷ lục'**
  String get activityBest;

  /// No description provided for @activityFocusDone.
  ///
  /// In vi, this message translates to:
  /// **'Cây đã lớn'**
  String get activityFocusDone;

  /// No description provided for @activityFocusWithered.
  ///
  /// In vi, this message translates to:
  /// **'Cây bị héo'**
  String get activityFocusWithered;

  /// No description provided for @activityListenDone.
  ///
  /// In vi, this message translates to:
  /// **'Đã nghe hết'**
  String get activityListenDone;

  /// No description provided for @deleteDeck.
  ///
  /// In vi, this message translates to:
  /// **'Xóa bộ thẻ'**
  String get deleteDeck;

  /// No description provided for @deleteDeckTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xóa bộ thẻ này?'**
  String get deleteDeckTitle;

  /// No description provided for @deleteDeckBody.
  ///
  /// In vi, this message translates to:
  /// **'Bộ thẻ và các thẻ trong đó sẽ bị xóa trên mọi thiết bị. Từ bạn đã học vẫn giữ lịch sử ôn nếu bạn thêm lại.'**
  String get deleteDeckBody;

  /// No description provided for @deckDeleted.
  ///
  /// In vi, this message translates to:
  /// **'Đã xóa bộ thẻ'**
  String get deckDeleted;

  /// No description provided for @guideForgot.
  ///
  /// In vi, this message translates to:
  /// **'Quên bài'**
  String get guideForgot;

  /// No description provided for @guideForgotBody.
  ///
  /// In vi, this message translates to:
  /// **'Vuốt trái để Hifive sắp xếp học lại ngay'**
  String get guideForgotBody;

  /// No description provided for @guideHard.
  ///
  /// In vi, this message translates to:
  /// **'Hơi khó nhớ'**
  String get guideHard;

  /// No description provided for @guideHardBody.
  ///
  /// In vi, this message translates to:
  /// **'Vuốt xuống nếu bạn thấy từ này còn lạ lẫm'**
  String get guideHardBody;

  /// No description provided for @guideKnown.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhớ'**
  String get guideKnown;

  /// No description provided for @guideKnownBody.
  ///
  /// In vi, this message translates to:
  /// **'Vuốt lên khi bạn trả lời đúng nghĩa và phát âm'**
  String get guideKnownBody;

  /// No description provided for @guideEasy.
  ///
  /// In vi, this message translates to:
  /// **'Quá dễ'**
  String get guideEasy;

  /// No description provided for @guideEasyBody.
  ///
  /// In vi, this message translates to:
  /// **'Vuốt phải để ít gặp lại từ này hơn'**
  String get guideEasyBody;

  /// No description provided for @todayNoWords.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có từ để ôn'**
  String get todayNoWords;

  /// No description provided for @todayNoWordsBody.
  ///
  /// In vi, this message translates to:
  /// **'Chọn một bộ thẻ để bắt đầu'**
  String get todayNoWordsBody;

  /// No description provided for @listenLoading.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải nguồn nghe…'**
  String get listenLoading;

  /// No description provided for @catalogFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải được nội dung. Hãy kiểm tra kết nối mạng rồi thử lại.'**
  String get catalogFailed;

  /// No description provided for @unitMinutes.
  ///
  /// In vi, this message translates to:
  /// **'PHÚT'**
  String get unitMinutes;

  /// No description provided for @unitGames.
  ///
  /// In vi, this message translates to:
  /// **'LƯỢT'**
  String get unitGames;

  /// No description provided for @deckNoWords.
  ///
  /// In vi, this message translates to:
  /// **'Bộ thẻ này chưa có từ nào'**
  String get deckNoWords;

  /// No description provided for @newPerDayHint.
  ///
  /// In vi, this message translates to:
  /// **'Từ 0 đến 50 từ'**
  String get newPerDayHint;

  /// No description provided for @newPerDayEdit.
  ///
  /// In vi, this message translates to:
  /// **'Nhập số từ mới mỗi ngày'**
  String get newPerDayEdit;

  /// No description provided for @deckMadeWithAi.
  ///
  /// In vi, this message translates to:
  /// **'Bộ thẻ tạo bằng AI'**
  String get deckMadeWithAi;

  /// No description provided for @generatingDeck.
  ///
  /// In vi, this message translates to:
  /// **'Đang tạo…'**
  String get generatingDeck;

  /// No description provided for @generateDailyLimit.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay bạn đã dùng hết 5 lượt tạo bằng AI. Hãy thử lại vào ngày mai.'**
  String get generateDailyLimit;

  /// No description provided for @generateFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tạo được bộ thẻ. Hãy kiểm tra kết nối mạng rồi thử lại.'**
  String get generateFailed;

  /// No description provided for @generateNoWords.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm được từ phù hợp với chủ đề này. Hãy thử một chủ đề khác.'**
  String get generateNoWords;

  /// No description provided for @deckGenerated.
  ///
  /// In vi, this message translates to:
  /// **'Đã tạo {count} thẻ'**
  String deckGenerated(int count);

  /// No description provided for @menuJournal.
  ///
  /// In vi, this message translates to:
  /// **'Nhật ký'**
  String get menuJournal;

  /// No description provided for @journalTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhật ký'**
  String get journalTitle;

  /// No description provided for @journalToday.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay'**
  String get journalToday;

  /// No description provided for @journalWriteToday.
  ///
  /// In vi, this message translates to:
  /// **'Viết nhật ký hôm nay'**
  String get journalWriteToday;

  /// No description provided for @journalContinue.
  ///
  /// In vi, this message translates to:
  /// **'Viết tiếp'**
  String get journalContinue;

  /// No description provided for @journalIdeaCaps.
  ///
  /// In vi, this message translates to:
  /// **'GỢI Ý HÔM NAY'**
  String get journalIdeaCaps;

  /// No description provided for @journalHint.
  ///
  /// In vi, this message translates to:
  /// **'Viết bằng tiếng Anh về ngày của bạn…'**
  String get journalHint;

  /// No description provided for @journalWords.
  ///
  /// In vi, this message translates to:
  /// **'{n} từ'**
  String journalWords(int n);

  /// No description provided for @journalStreak.
  ///
  /// In vi, this message translates to:
  /// **'{n} ngày liên tiếp'**
  String journalStreak(int n);

  /// No description provided for @journalReview.
  ///
  /// In vi, this message translates to:
  /// **'Chấm bài'**
  String get journalReview;

  /// No description provided for @journalReviewAgain.
  ///
  /// In vi, this message translates to:
  /// **'Chấm lại'**
  String get journalReviewAgain;

  /// No description provided for @journalReviewing.
  ///
  /// In vi, this message translates to:
  /// **'Đang chấm…'**
  String get journalReviewing;

  /// No description provided for @journalTooShort.
  ///
  /// In vi, this message translates to:
  /// **'Viết ít nhất 20 ký tự để được chấm.'**
  String get journalTooShort;

  /// No description provided for @journalDailyLimit.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay bạn đã dùng hết lượt chấm. Mai quay lại nhé.'**
  String get journalDailyLimit;

  /// No description provided for @journalReviewFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa chấm được. Kiểm tra kết nối rồi thử lại.'**
  String get journalReviewFailed;

  /// No description provided for @journalSignIn.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập để được chấm bài.'**
  String get journalSignIn;

  /// No description provided for @journalScoreCaps.
  ///
  /// In vi, this message translates to:
  /// **'ĐIỂM'**
  String get journalScoreCaps;

  /// No description provided for @journalGrammar.
  ///
  /// In vi, this message translates to:
  /// **'Ngữ pháp'**
  String get journalGrammar;

  /// No description provided for @journalSpelling.
  ///
  /// In vi, this message translates to:
  /// **'Chính tả'**
  String get journalSpelling;

  /// No description provided for @journalNaturalness.
  ///
  /// In vi, this message translates to:
  /// **'Độ tự nhiên'**
  String get journalNaturalness;

  /// No description provided for @journalIssuesCaps.
  ///
  /// In vi, this message translates to:
  /// **'CẦN SỬA'**
  String get journalIssuesCaps;

  /// No description provided for @journalNoIssues.
  ///
  /// In vi, this message translates to:
  /// **'Không thấy lỗi nào. Tuyệt vời!'**
  String get journalNoIssues;

  /// No description provided for @journalRewriteCaps.
  ///
  /// In vi, this message translates to:
  /// **'BẢN VIẾT TỰ NHIÊN HƠN'**
  String get journalRewriteCaps;

  /// No description provided for @journalEdited.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã sửa bài sau lần chấm này.'**
  String get journalEdited;

  /// No description provided for @journalCopied.
  ///
  /// In vi, this message translates to:
  /// **'Đã sao chép'**
  String get journalCopied;

  /// No description provided for @journalPastCaps.
  ///
  /// In vi, this message translates to:
  /// **'NHỮNG NGÀY TRƯỚC'**
  String get journalPastCaps;

  /// No description provided for @journalEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có bài nào. Viết vài câu về hôm nay nhé!'**
  String get journalEmpty;

  /// No description provided for @journalReminder.
  ///
  /// In vi, this message translates to:
  /// **'Nhắc tôi viết nhật ký'**
  String get journalReminder;

  /// No description provided for @journalReminderAt.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi tối lúc {time}'**
  String journalReminderAt(String time);

  /// No description provided for @journalNoteTitle.
  ///
  /// In vi, this message translates to:
  /// **'Viết nhật ký hôm nay ✍️'**
  String get journalNoteTitle;

  /// No description provided for @journalNoteBody.
  ///
  /// In vi, this message translates to:
  /// **'Viết vài câu tiếng Anh về ngày của bạn, AI sẽ chấm giúp.'**
  String get journalNoteBody;

  /// No description provided for @journalFix.
  ///
  /// In vi, this message translates to:
  /// **'Sửa'**
  String get journalFix;

  /// No description provided for @dictExplainVi.
  ///
  /// In vi, this message translates to:
  /// **'Giải nghĩa tiếng Việt'**
  String get dictExplainVi;

  /// No description provided for @dictExplainEn.
  ///
  /// In vi, this message translates to:
  /// **'Định nghĩa tiếng Anh'**
  String get dictExplainEn;

  /// No description provided for @dictExplainKo.
  ///
  /// In vi, this message translates to:
  /// **'Định nghĩa tiếng Hàn'**
  String get dictExplainKo;

  /// No description provided for @dictLevelBeginner.
  ///
  /// In vi, this message translates to:
  /// **'Sơ cấp'**
  String get dictLevelBeginner;

  /// No description provided for @dictLevelIntermediate.
  ///
  /// In vi, this message translates to:
  /// **'Trung cấp'**
  String get dictLevelIntermediate;

  /// No description provided for @dictLevelAdvanced.
  ///
  /// In vi, this message translates to:
  /// **'Cao cấp'**
  String get dictLevelAdvanced;

  /// No description provided for @dictSynonymsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đồng nghĩa'**
  String get dictSynonymsTitle;

  /// No description provided for @dictAntonymsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Trái nghĩa'**
  String get dictAntonymsTitle;

  /// No description provided for @journalStepSpelling.
  ///
  /// In vi, this message translates to:
  /// **'Đang soát chính tả…'**
  String get journalStepSpelling;

  /// No description provided for @journalStepGrammar.
  ///
  /// In vi, this message translates to:
  /// **'Đang kiểm tra ngữ pháp…'**
  String get journalStepGrammar;

  /// No description provided for @journalStepNatural.
  ///
  /// In vi, this message translates to:
  /// **'Đang xem câu đã tự nhiên chưa…'**
  String get journalStepNatural;

  /// No description provided for @journalStepRewrite.
  ///
  /// In vi, this message translates to:
  /// **'Đang viết lại cho tự nhiên hơn…'**
  String get journalStepRewrite;

  /// No description provided for @topicSheetBody.
  ///
  /// In vi, this message translates to:
  /// **'Hifive chọn ngẫu nhiên các từ về chủ đề này trong từ điển, hợp với trình độ của bạn. Bạn chỉ cần chọn số lượng.'**
  String get topicSheetBody;

  /// No description provided for @surpriseSheetBody.
  ///
  /// In vi, this message translates to:
  /// **'Hifive chọn ngẫu nhiên các từ trong cả từ điển, hợp với trình độ của bạn. Bạn chỉ cần chọn số lượng.'**
  String get surpriseSheetBody;

  /// No description provided for @avatarTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh đại diện'**
  String get avatarTitle;

  /// No description provided for @avatarBody.
  ///
  /// In vi, this message translates to:
  /// **'Chọn một cây trong khu vườn của bạn. Cây chưa mở khoá sẽ dùng được khi bạn mở khoá nó trong Vườn.'**
  String get avatarBody;

  /// No description provided for @avatarNone.
  ///
  /// In vi, this message translates to:
  /// **'Mặc định'**
  String get avatarNone;

  /// No description provided for @avatarLocked.
  ///
  /// In vi, this message translates to:
  /// **'Mở khoá cây này trong Vườn để dùng làm ảnh đại diện.'**
  String get avatarLocked;

  /// No description provided for @gardenSessions.
  ///
  /// In vi, this message translates to:
  /// **'Các phiên tập trung'**
  String get gardenSessions;

  /// No description provided for @gardenSessionsCount.
  ///
  /// In vi, this message translates to:
  /// **'{n} phiên'**
  String gardenSessionsCount(int n);

  /// No description provided for @gardenSessionsEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có phiên nào'**
  String get gardenSessionsEmpty;

  /// No description provided for @gardenSessionsEmptyHint.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu một phiên tập trung để trồng cây vào khoảng thời gian này.'**
  String get gardenSessionsEmptyHint;

  /// No description provided for @focusOutcomeDone.
  ///
  /// In vi, this message translates to:
  /// **'Đã trồng'**
  String get focusOutcomeDone;

  /// No description provided for @focusOutcomeWithered.
  ///
  /// In vi, this message translates to:
  /// **'Đã héo'**
  String get focusOutcomeWithered;

  /// No description provided for @focusOutcomeCancelled.
  ///
  /// In vi, this message translates to:
  /// **'Đã huỷ'**
  String get focusOutcomeCancelled;

  /// No description provided for @focusMinutesOf.
  ///
  /// In vi, this message translates to:
  /// **'{minutes}/{planned} phút'**
  String focusMinutesOf(int minutes, int planned);

  /// No description provided for @focusBloomedTag.
  ///
  /// In vi, this message translates to:
  /// **'Nở hoa'**
  String get focusBloomedTag;

  /// No description provided for @journalApplyFix.
  ///
  /// In vi, this message translates to:
  /// **'Sửa theo gợi ý'**
  String get journalApplyFix;

  /// No description provided for @journalFixed.
  ///
  /// In vi, this message translates to:
  /// **'Đã sửa'**
  String get journalFixed;

  /// No description provided for @journalMarked.
  ///
  /// In vi, this message translates to:
  /// **'Đã gạch chân {n} chỗ cần sửa'**
  String journalMarked(int n);

  /// No description provided for @journalTapWord.
  ///
  /// In vi, this message translates to:
  /// **'Chạm vào một từ để tra nghĩa và lưu vào bộ thẻ.'**
  String get journalTapWord;

  /// No description provided for @journalProgressCaps.
  ///
  /// In vi, this message translates to:
  /// **'TIẾN BỘ 30 NGÀY'**
  String get journalProgressCaps;

  /// No description provided for @journalAverage.
  ///
  /// In vi, this message translates to:
  /// **'Điểm trung bình'**
  String get journalAverage;

  /// No description provided for @journalChangeUp.
  ///
  /// In vi, this message translates to:
  /// **'+{n} so với 30 ngày trước'**
  String journalChangeUp(int n);

  /// No description provided for @journalChangeDown.
  ///
  /// In vi, this message translates to:
  /// **'−{n} so với 30 ngày trước'**
  String journalChangeDown(int n);

  /// No description provided for @journalProgressEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chấm bài ít nhất 2 ngày để thấy đường tiến bộ của bạn.'**
  String get journalProgressEmpty;

  /// No description provided for @journalWrittenDays.
  ///
  /// In vi, this message translates to:
  /// **'{n} ngày đã viết'**
  String journalWrittenDays(int n);

  /// No description provided for @journalIssueCount.
  ///
  /// In vi, this message translates to:
  /// **'{n} lỗi'**
  String journalIssueCount(int n);

  /// No description provided for @journalProgressNote.
  ///
  /// In vi, this message translates to:
  /// **'Tính theo lần chấm đầu tiên mỗi ngày.'**
  String get journalProgressNote;

  /// No description provided for @journalMonthCaps.
  ///
  /// In vi, this message translates to:
  /// **'BÀI VIẾT TRONG THÁNG'**
  String get journalMonthCaps;

  /// No description provided for @journalMonthEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Tháng này chưa có bài nào.'**
  String get journalMonthEmpty;

  /// No description provided for @journalPrevMonth.
  ///
  /// In vi, this message translates to:
  /// **'Tháng trước'**
  String get journalPrevMonth;

  /// No description provided for @journalNextMonth.
  ///
  /// In vi, this message translates to:
  /// **'Tháng sau'**
  String get journalNextMonth;

  /// No description provided for @journalAttemptsCaps.
  ///
  /// In vi, this message translates to:
  /// **'CÁC LẦN CHẤM'**
  String get journalAttemptsCaps;

  /// No description provided for @journalAttempt.
  ///
  /// In vi, this message translates to:
  /// **'Lần {n}'**
  String journalAttempt(int n);

  /// No description provided for @journalAttemptLatest.
  ///
  /// In vi, this message translates to:
  /// **'Mới nhất'**
  String get journalAttemptLatest;

  /// No description provided for @journalAttemptText.
  ///
  /// In vi, this message translates to:
  /// **'BÀI KHI CHẤM'**
  String get journalAttemptText;

  /// No description provided for @journalEdit.
  ///
  /// In vi, this message translates to:
  /// **'Sửa bài'**
  String get journalEdit;

  /// No description provided for @journalStepReading.
  ///
  /// In vi, this message translates to:
  /// **'Đang đọc bài của bạn…'**
  String get journalStepReading;

  /// No description provided for @gameDueWords.
  ///
  /// In vi, this message translates to:
  /// **'Từ cần ôn hôm nay'**
  String get gameDueWords;

  /// No description provided for @dictationTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nghe – Chép'**
  String get dictationTitle;

  /// No description provided for @dictationTagline.
  ///
  /// In vi, this message translates to:
  /// **'Nghe một câu, gõ lại những gì bạn nghe, rồi so với câu gốc.'**
  String get dictationTagline;

  /// No description provided for @dictationDailyTip.
  ///
  /// In vi, this message translates to:
  /// **'Luyện ít nhất 30 phút mỗi ngày để tiến bộ nhanh hơn!'**
  String get dictationDailyTip;

  /// No description provided for @dictationStepListen.
  ///
  /// In vi, this message translates to:
  /// **'Nghe'**
  String get dictationStepListen;

  /// No description provided for @dictationStepType.
  ///
  /// In vi, this message translates to:
  /// **'Chép'**
  String get dictationStepType;

  /// No description provided for @dictationStepCheck.
  ///
  /// In vi, this message translates to:
  /// **'Sửa'**
  String get dictationStepCheck;

  /// No description provided for @dictationStepSpeak.
  ///
  /// In vi, this message translates to:
  /// **'Đọc to'**
  String get dictationStepSpeak;

  /// No description provided for @dictationLevelsCaps.
  ///
  /// In vi, this message translates to:
  /// **'THEO CẤP ĐỘ'**
  String get dictationLevelsCaps;

  /// No description provided for @dictationTopicsCaps.
  ///
  /// In vi, this message translates to:
  /// **'THEO CHỦ ĐỀ'**
  String get dictationTopicsCaps;

  /// No description provided for @dictationMine.
  ///
  /// In vi, this message translates to:
  /// **'Câu của từ bạn đang học'**
  String get dictationMine;

  /// No description provided for @dictationMineHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ trong các bộ thẻ của bạn'**
  String get dictationMineHint;

  /// No description provided for @dictationYourLevel.
  ///
  /// In vi, this message translates to:
  /// **'Cấp độ của bạn'**
  String get dictationYourLevel;

  /// No description provided for @dictationSentences.
  ///
  /// In vi, this message translates to:
  /// **'{n} câu'**
  String dictationSentences(int n);

  /// No description provided for @dictationPlay.
  ///
  /// In vi, this message translates to:
  /// **'Nghe'**
  String get dictationPlay;

  /// No description provided for @dictationSlow.
  ///
  /// In vi, this message translates to:
  /// **'Chậm'**
  String get dictationSlow;

  /// No description provided for @dictationHint.
  ///
  /// In vi, this message translates to:
  /// **'Gợi ý'**
  String get dictationHint;

  /// No description provided for @dictationTypeHint.
  ///
  /// In vi, this message translates to:
  /// **'Gõ những gì bạn nghe được…'**
  String get dictationTypeHint;

  /// No description provided for @dictationCheck.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra'**
  String get dictationCheck;

  /// No description provided for @dictationRetry.
  ///
  /// In vi, this message translates to:
  /// **'Sửa lại'**
  String get dictationRetry;

  /// No description provided for @dictationNext.
  ///
  /// In vi, this message translates to:
  /// **'Câu tiếp'**
  String get dictationNext;

  /// No description provided for @dictationFinish.
  ///
  /// In vi, this message translates to:
  /// **'Xem kết quả'**
  String get dictationFinish;

  /// No description provided for @dictationSpeak.
  ///
  /// In vi, this message translates to:
  /// **'Đọc to câu này để luyện phát âm'**
  String get dictationSpeak;

  /// No description provided for @dictationAccuracy.
  ///
  /// In vi, this message translates to:
  /// **'Chính xác {n}%'**
  String dictationAccuracy(int n);

  /// No description provided for @dictationPerfect.
  ///
  /// In vi, this message translates to:
  /// **'Chính xác hoàn toàn!'**
  String get dictationPerfect;

  /// No description provided for @dictationMissing.
  ///
  /// In vi, this message translates to:
  /// **'Còn thiếu'**
  String get dictationMissing;

  /// No description provided for @dictationExtra.
  ///
  /// In vi, this message translates to:
  /// **'Thừa: {words}'**
  String dictationExtra(String words);

  /// No description provided for @dictationResultTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn thành bài nghe'**
  String get dictationResultTitle;

  /// No description provided for @dictationResultPerfect.
  ///
  /// In vi, this message translates to:
  /// **'{n}/{total} câu đúng hoàn toàn'**
  String dictationResultPerfect(int n, int total);

  /// No description provided for @dictationMinutes.
  ///
  /// In vi, this message translates to:
  /// **'{n} phút luyện nghe'**
  String dictationMinutes(int n);

  /// No description provided for @dictationMissedCaps.
  ///
  /// In vi, this message translates to:
  /// **'TỪ HAY NGHE SAI'**
  String get dictationMissedCaps;

  /// No description provided for @dictationAgain.
  ///
  /// In vi, this message translates to:
  /// **'Bài mới'**
  String get dictationAgain;

  /// No description provided for @dictationEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có câu nào cho bài này. Hãy chọn cấp độ hoặc chủ đề khác.'**
  String get dictationEmpty;

  /// No description provided for @dictationNeedPack.
  ///
  /// In vi, this message translates to:
  /// **'Từ điển đang tải về, bài nghe theo cấp độ và chủ đề sẽ có ngay sau đó.'**
  String get dictationNeedPack;

  /// No description provided for @choiceTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chọn từ'**
  String get choiceTitle;

  /// No description provided for @choiceTagline.
  ///
  /// In vi, this message translates to:
  /// **'Nhìn nghĩa tiếng Việt, chọn đúng từ.'**
  String get choiceTagline;

  /// No description provided for @choicePlayHint.
  ///
  /// In vi, this message translates to:
  /// **'10 câu · chọn nhanh để được thêm điểm'**
  String get choicePlayHint;

  /// No description provided for @choiceDecksCaps.
  ///
  /// In vi, this message translates to:
  /// **'BỘ THẺ CỦA BẠN'**
  String get choiceDecksCaps;

  /// No description provided for @choiceTopicsCaps.
  ///
  /// In vi, this message translates to:
  /// **'CHỦ ĐỀ TRONG TỪ ĐIỂN'**
  String get choiceTopicsCaps;

  /// No description provided for @choiceTimed.
  ///
  /// In vi, this message translates to:
  /// **'Tính giờ {n} giây mỗi câu'**
  String choiceTimed(int n);

  /// No description provided for @choiceRelaxed.
  ///
  /// In vi, this message translates to:
  /// **'Tắt để chơi thư thả, không giới hạn thời gian.'**
  String get choiceRelaxed;

  /// No description provided for @choiceHint.
  ///
  /// In vi, this message translates to:
  /// **'Gợi ý (−5)'**
  String get choiceHint;

  /// No description provided for @choiceTimeUp.
  ///
  /// In vi, this message translates to:
  /// **'Hết giờ!'**
  String get choiceTimeUp;

  /// No description provided for @choiceGreat.
  ///
  /// In vi, this message translates to:
  /// **'Xuất sắc!'**
  String get choiceGreat;

  /// No description provided for @choiceGood.
  ///
  /// In vi, this message translates to:
  /// **'Làm tốt lắm!'**
  String get choiceGood;

  /// No description provided for @choiceKeep.
  ///
  /// In vi, this message translates to:
  /// **'Cố lên nhé!'**
  String get choiceKeep;

  /// No description provided for @choiceRight.
  ///
  /// In vi, this message translates to:
  /// **'{n}/{total} câu đúng'**
  String choiceRight(int n, int total);

  /// No description provided for @choiceXp.
  ///
  /// In vi, this message translates to:
  /// **'+{n} XP'**
  String choiceXp(int n);

  /// No description provided for @choiceBest.
  ///
  /// In vi, this message translates to:
  /// **'Kỷ lục {n}'**
  String choiceBest(int n);

  /// No description provided for @choiceNewBest.
  ///
  /// In vi, this message translates to:
  /// **'Kỷ lục mới!'**
  String get choiceNewBest;

  /// No description provided for @choiceReviewed.
  ///
  /// In vi, this message translates to:
  /// **'{n} từ đến hạn đã được ôn'**
  String choiceReviewed(int n);

  /// No description provided for @choiceMissedCaps.
  ///
  /// In vi, this message translates to:
  /// **'TỪ CHỌN SAI'**
  String get choiceMissedCaps;

  /// No description provided for @choiceSave.
  ///
  /// In vi, this message translates to:
  /// **'Lưu'**
  String get choiceSave;

  /// No description provided for @choiceSaved.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu'**
  String get choiceSaved;

  /// No description provided for @choiceReplayMissed.
  ///
  /// In vi, this message translates to:
  /// **'Chơi lại các từ sai'**
  String get choiceReplayMissed;

  /// No description provided for @choiceAgain.
  ///
  /// In vi, this message translates to:
  /// **'Chơi ván mới'**
  String get choiceAgain;

  /// No description provided for @choiceNotEnough.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đủ từ để chơi. Hãy chọn bộ thẻ khác hoặc một chủ đề.'**
  String get choiceNotEnough;

  /// No description provided for @choiceQuit.
  ///
  /// In vi, this message translates to:
  /// **'Thoát ván chơi?'**
  String get choiceQuit;

  /// No description provided for @choiceQuitBody.
  ///
  /// In vi, this message translates to:
  /// **'Điểm ván này sẽ không được tính. Các từ đã trả lời vẫn được ghi vào lịch ôn.'**
  String get choiceQuitBody;

  /// No description provided for @gameDueHint.
  ///
  /// In vi, this message translates to:
  /// **'Xếp đúng chữ sẽ tính là một lượt ôn'**
  String get gameDueHint;

  /// No description provided for @gameReviewed.
  ///
  /// In vi, this message translates to:
  /// **'Đã ôn {n} từ đến hạn'**
  String gameReviewed(int n);

  /// No description provided for @dictPhrasesHint.
  ///
  /// In vi, this message translates to:
  /// **'Chạm vào một cụm để xem nghĩa và học thành thẻ riêng.'**
  String get dictPhrasesHint;

  /// No description provided for @dictPhraseAdded.
  ///
  /// In vi, this message translates to:
  /// **'Đã thêm “{phrase}”'**
  String dictPhraseAdded(String phrase);

  /// No description provided for @cardMoreExamples.
  ///
  /// In vi, this message translates to:
  /// **'Chạm để xem câu khác'**
  String get cardMoreExamples;

  /// No description provided for @homeAssignmentFrom.
  ///
  /// In vi, this message translates to:
  /// **'Bài mới · {name}'**
  String homeAssignmentFrom(String name);

  /// No description provided for @homeAssignmentDue.
  ///
  /// In vi, this message translates to:
  /// **'Hạn {date} · {n} từ'**
  String homeAssignmentDue(String date, int n);

  /// No description provided for @homeAssignmentMore.
  ///
  /// In vi, this message translates to:
  /// **'và {n} bài khác'**
  String homeAssignmentMore(int n);

  /// No description provided for @widgetTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ôn hôm nay'**
  String get widgetTitle;

  /// No description provided for @widgetDue.
  ///
  /// In vi, this message translates to:
  /// **'từ cần ôn'**
  String get widgetDue;

  /// No description provided for @widgetDone.
  ///
  /// In vi, this message translates to:
  /// **'Xong hôm nay'**
  String get widgetDone;

  /// No description provided for @widgetNew.
  ///
  /// In vi, this message translates to:
  /// **'+{n} từ mới'**
  String widgetNew(int n);

  /// No description provided for @widgetTree.
  ///
  /// In vi, this message translates to:
  /// **'Cây học · {n}/{total} lượt tưới'**
  String widgetTree(int n, int total);

  /// No description provided for @widgetStreak.
  ///
  /// In vi, this message translates to:
  /// **'{n} ngày'**
  String widgetStreak(int n);

  /// No description provided for @importOtherLanguage.
  ///
  /// In vi, this message translates to:
  /// **'Bộ thẻ này dành cho {language}. Nó sẽ hiện trong danh sách bộ thẻ khi bạn chuyển sang học {language}.'**
  String importOtherLanguage(String language);

  /// No description provided for @listenSoon.
  ///
  /// In vi, this message translates to:
  /// **'Video để nghe bằng {language} sắp ra mắt. Trong lúc chờ, hãy luyện Nghe – Chép ở trên.'**
  String listenSoon(String language);

  /// No description provided for @topikLevel.
  ///
  /// In vi, this message translates to:
  /// **'TOPIK {n} - {name}'**
  String topikLevel(int n, String name);

  /// No description provided for @topikBody.
  ///
  /// In vi, this message translates to:
  /// **'Kỳ thi năng lực tiếng Hàn (TOPIK) chia trình độ thành 6 cấp: cấp 1–2 là sơ cấp, 3–4 trung cấp, 5–6 cao cấp.'**
  String get topikBody;

  /// No description provided for @leaderTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bảng xếp hạng'**
  String get leaderTitle;

  /// No description provided for @leaderStudy.
  ///
  /// In vi, this message translates to:
  /// **'Học tập'**
  String get leaderStudy;

  /// No description provided for @leaderFocus.
  ///
  /// In vi, this message translates to:
  /// **'Tập trung'**
  String get leaderFocus;

  /// No description provided for @leaderWeek.
  ///
  /// In vi, this message translates to:
  /// **'Tuần này'**
  String get leaderWeek;

  /// No description provided for @leaderMonth.
  ///
  /// In vi, this message translates to:
  /// **'Tháng này'**
  String get leaderMonth;

  /// No description provided for @leaderStudyHint.
  ///
  /// In vi, this message translates to:
  /// **'Thời gian ôn thẻ, nghe và Nghe – Chép'**
  String get leaderStudyHint;

  /// No description provided for @leaderFocusHint.
  ///
  /// In vi, this message translates to:
  /// **'Số phút của các phiên trồng cây đã hoàn thành'**
  String get leaderFocusHint;

  /// No description provided for @leaderJoinTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hiện tên bạn trên bảng xếp hạng'**
  String get leaderJoinTitle;

  /// No description provided for @leaderJoinBody.
  ///
  /// In vi, this message translates to:
  /// **'Mọi người sẽ thấy tên, ảnh đại diện và thời gian học của bạn. Bạn có thể rời bảng bất cứ lúc nào.'**
  String get leaderJoinBody;

  /// No description provided for @leaderJoin.
  ///
  /// In vi, this message translates to:
  /// **'Tham gia'**
  String get leaderJoin;

  /// No description provided for @leaderLeave.
  ///
  /// In vi, this message translates to:
  /// **'Rời bảng xếp hạng'**
  String get leaderLeave;

  /// No description provided for @leaderNeedName.
  ///
  /// In vi, this message translates to:
  /// **'Đặt tên trong Hồ sơ trước để tham gia.'**
  String get leaderNeedName;

  /// No description provided for @leaderSignIn.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập trong Hồ sơ để xem bảng xếp hạng và so tài với mọi người.'**
  String get leaderSignIn;

  /// No description provided for @leaderEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có ai trên bảng. Hãy là người đầu tiên!'**
  String get leaderEmpty;

  /// No description provided for @leaderYou.
  ///
  /// In vi, this message translates to:
  /// **'Bạn'**
  String get leaderYou;

  /// No description provided for @leaderRank.
  ///
  /// In vi, this message translates to:
  /// **'Hạng {rank}'**
  String leaderRank(int rank);

  /// No description provided for @leaderNotRanked.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có hạng'**
  String get leaderNotRanked;

  /// No description provided for @leaderFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải được bảng xếp hạng. Hãy thử lại.'**
  String get leaderFailed;

  /// No description provided for @leaderAnonymous.
  ///
  /// In vi, this message translates to:
  /// **'Người học'**
  String get leaderAnonymous;

  /// No description provided for @leaderOpenFocus.
  ///
  /// In vi, this message translates to:
  /// **'Bảng xếp hạng tập trung'**
  String get leaderOpenFocus;

  /// No description provided for @leaderOpenStudy.
  ///
  /// In vi, this message translates to:
  /// **'Bảng xếp hạng học tập'**
  String get leaderOpenStudy;

  /// No description provided for @leaderOpenHint.
  ///
  /// In vi, this message translates to:
  /// **'Xem ai chăm nhất tuần này'**
  String get leaderOpenHint;

  /// No description provided for @leaderCircle.
  ///
  /// In vi, this message translates to:
  /// **'Bảng xếp hạng'**
  String get leaderCircle;

  /// No description provided for @homeWhatToLearn.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa biết học gì hôm nay?'**
  String get homeWhatToLearn;

  /// No description provided for @homeAskAi.
  ///
  /// In vi, this message translates to:
  /// **'Để AI gợi ý cho bạn'**
  String get homeAskAi;

  /// No description provided for @coachScanTitle.
  ///
  /// In vi, this message translates to:
  /// **'AI đang phân tích ngày học của bạn'**
  String get coachScanTitle;

  /// No description provided for @coachScanReady.
  ///
  /// In vi, this message translates to:
  /// **'Đây là gợi ý cho bạn'**
  String get coachScanReady;

  /// No description provided for @coachScanDue.
  ///
  /// In vi, this message translates to:
  /// **'{n} từ đang chờ ôn'**
  String coachScanDue(int n);

  /// No description provided for @coachScanNoDue.
  ///
  /// In vi, this message translates to:
  /// **'Không có từ nào đến hạn ôn'**
  String get coachScanNoDue;

  /// No description provided for @coachScanReviewed.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay bạn đã ôn từ'**
  String get coachScanReviewed;

  /// No description provided for @coachScanListened.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay bạn đã luyện nghe'**
  String get coachScanListened;

  /// No description provided for @coachScanNotListened.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay bạn chưa luyện nghe'**
  String get coachScanNotListened;

  /// No description provided for @coachScanJournal.
  ///
  /// In vi, this message translates to:
  /// **'Nhật ký hôm nay đã viết'**
  String get coachScanJournal;

  /// No description provided for @coachScanNoJournal.
  ///
  /// In vi, this message translates to:
  /// **'Nhật ký hôm nay chưa viết'**
  String get coachScanNoJournal;

  /// No description provided for @coachScanStreak.
  ///
  /// In vi, this message translates to:
  /// **'Chuỗi {n} ngày học liên tiếp'**
  String coachScanStreak(int n);

  /// No description provided for @coachScanNoStreak.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có chuỗi ngày học'**
  String get coachScanNoStreak;

  /// No description provided for @vocabGamesTitle.
  ///
  /// In vi, this message translates to:
  /// **'Trò chơi từ vựng'**
  String get vocabGamesTitle;

  /// No description provided for @vocabGamesTagline.
  ///
  /// In vi, this message translates to:
  /// **'Chơi vui mà nhớ từ lâu'**
  String get vocabGamesTagline;

  /// No description provided for @vocabGamesPromo.
  ///
  /// In vi, this message translates to:
  /// **'Xếp chữ, chọn từ – nhớ lâu hơn'**
  String get vocabGamesPromo;

  /// No description provided for @gameBest.
  ///
  /// In vi, this message translates to:
  /// **'Kỷ lục {n}'**
  String gameBest(int n);

  /// No description provided for @gameSetupFlow.
  ///
  /// In vi, this message translates to:
  /// **'Chọn từ để xếp chữ'**
  String get gameSetupFlow;

  /// No description provided for @flowNoWords.
  ///
  /// In vi, this message translates to:
  /// **'Không có từ nào để xếp chữ: cần từ có ít nhất 2 chữ cái hoặc 2 âm tiết.'**
  String get flowNoWords;

  /// No description provided for @gameAgain.
  ///
  /// In vi, this message translates to:
  /// **'Chơi tiếp'**
  String get gameAgain;

  /// No description provided for @dictationRecordedCaps.
  ///
  /// In vi, this message translates to:
  /// **'BÀI NGHE GIỌNG THẬT'**
  String get dictationRecordedCaps;

  /// No description provided for @dictationRecordedHint.
  ///
  /// In vi, this message translates to:
  /// **'Hội thoại, tin tức, đề thi… Mỗi bài tải về khi bạn mở.'**
  String get dictationRecordedHint;

  /// No description provided for @dictationRecordedLoading.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải danh sách bài nghe…'**
  String get dictationRecordedLoading;

  /// No description provided for @dictationLessonCount.
  ///
  /// In vi, this message translates to:
  /// **'{n} bài'**
  String dictationLessonCount(int n);

  /// No description provided for @dictationSentenceCount.
  ///
  /// In vi, this message translates to:
  /// **'{n} câu'**
  String dictationSentenceCount(int n);

  /// No description provided for @dictationAllLevels.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả'**
  String get dictationAllLevels;

  /// No description provided for @dictationAudioDownloading.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải audio… {percent}%'**
  String dictationAudioDownloading(int percent);

  /// No description provided for @dictationAudioFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không tải được audio của bài. Kiểm tra mạng rồi thử lại.'**
  String get dictationAudioFailed;

  /// No description provided for @dictationStorage.
  ///
  /// In vi, this message translates to:
  /// **'Audio đã tải'**
  String get dictationStorage;

  /// No description provided for @dictationStorageTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xoá audio đã tải?'**
  String get dictationStorageTitle;

  /// No description provided for @dictationStorageText.
  ///
  /// In vi, this message translates to:
  /// **'Audio đã tải đang dùng {size}. Bài nào mở lại sẽ tự tải về.'**
  String dictationStorageText(String size);

  /// No description provided for @dictationStorageDelete.
  ///
  /// In vi, this message translates to:
  /// **'Xoá'**
  String get dictationStorageDelete;

  /// No description provided for @dictationCourseConversations.
  ///
  /// In vi, this message translates to:
  /// **'Hội thoại hằng ngày'**
  String get dictationCourseConversations;

  /// No description provided for @dictationCourseStories.
  ///
  /// In vi, this message translates to:
  /// **'Truyện ngắn'**
  String get dictationCourseStories;

  /// No description provided for @dictationCourseKids.
  ///
  /// In vi, this message translates to:
  /// **'Truyện thiếu nhi'**
  String get dictationCourseKids;

  /// No description provided for @dictationCourseNumbers.
  ///
  /// In vi, this message translates to:
  /// **'Con số và chữ cái'**
  String get dictationCourseNumbers;

  /// No description provided for @dictationCourseSpelling.
  ///
  /// In vi, this message translates to:
  /// **'Đánh vần tên'**
  String get dictationCourseSpelling;

  /// No description provided for @dictationCourseNews.
  ///
  /// In vi, this message translates to:
  /// **'Tin tức'**
  String get dictationCourseNews;

  /// No description provided for @dictationCourseMedical.
  ///
  /// In vi, this message translates to:
  /// **'Tiếng Anh y khoa (OET)'**
  String get dictationCourseMedical;

  /// No description provided for @dictationCourseYoutube.
  ///
  /// In vi, this message translates to:
  /// **'Video YouTube'**
  String get dictationCourseYoutube;

  /// No description provided for @listenTabListen.
  ///
  /// In vi, this message translates to:
  /// **'Nghe hiểu'**
  String get listenTabListen;

  /// No description provided for @listenTabIntro.
  ///
  /// In vi, this message translates to:
  /// **'Nghe cả bài podcast, video để nắm ý chính.'**
  String get listenTabIntro;

  /// No description provided for @dictationContinueCaps.
  ///
  /// In vi, this message translates to:
  /// **'HỌC TIẾP'**
  String get dictationContinueCaps;

  /// No description provided for @dictationSentencesCaps.
  ///
  /// In vi, this message translates to:
  /// **'CÂU NGẮN · GIỌNG MÁY'**
  String get dictationSentencesCaps;

  /// No description provided for @dictationSentencesHint.
  ///
  /// In vi, this message translates to:
  /// **'Câu ví dụ trong từ điển, máy đọc, chọn theo cấp độ hoặc chủ đề.'**
  String get dictationSentencesHint;

  /// No description provided for @zoomLetters.
  ///
  /// In vi, this message translates to:
  /// **'Cỡ chữ cái'**
  String get zoomLetters;

  /// No description provided for @deckGeneratingTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đang tạo bộ từ'**
  String get deckGeneratingTitle;

  /// No description provided for @deckGeneratingBody.
  ///
  /// In vi, this message translates to:
  /// **'Đang chọn {n} từ cho bạn…'**
  String deckGeneratingBody(int n);

  /// No description provided for @deckGeneratingPlay.
  ///
  /// In vi, this message translates to:
  /// **'Chờ lâu? Chơi cờ caro'**
  String get deckGeneratingPlay;

  /// No description provided for @deckReadyBanner.
  ///
  /// In vi, this message translates to:
  /// **'Bộ từ đã sẵn sàng!'**
  String get deckReadyBanner;

  /// No description provided for @ticCaps.
  ///
  /// In vi, this message translates to:
  /// **'CỜ CARO'**
  String get ticCaps;

  /// No description provided for @ticYourTurn.
  ///
  /// In vi, this message translates to:
  /// **'Lượt của bạn'**
  String get ticYourTurn;

  /// No description provided for @ticBotTurn.
  ///
  /// In vi, this message translates to:
  /// **'Lượt của máy'**
  String get ticBotTurn;

  /// No description provided for @ticYouWin.
  ///
  /// In vi, this message translates to:
  /// **'Bạn thắng! 🎉'**
  String get ticYouWin;

  /// No description provided for @ticBotWin.
  ///
  /// In vi, this message translates to:
  /// **'Máy thắng! 🤖'**
  String get ticBotWin;

  /// No description provided for @ticDraw.
  ///
  /// In vi, this message translates to:
  /// **'Hòa! 🤝'**
  String get ticDraw;

  /// No description provided for @ticYou.
  ///
  /// In vi, this message translates to:
  /// **'Bạn'**
  String get ticYou;

  /// No description provided for @ticBot.
  ///
  /// In vi, this message translates to:
  /// **'Máy'**
  String get ticBot;

  /// No description provided for @ticAgain.
  ///
  /// In vi, this message translates to:
  /// **'Chơi lại'**
  String get ticAgain;

  /// No description provided for @ticMedium.
  ///
  /// In vi, this message translates to:
  /// **'Trung bình'**
  String get ticMedium;

  /// No description provided for @deckReviewTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chọn từ'**
  String get deckReviewTitle;

  /// No description provided for @deckReviewCaps.
  ///
  /// In vi, this message translates to:
  /// **'DANH SÁCH TỪ'**
  String get deckReviewCaps;

  /// No description provided for @deckReviewSelected.
  ///
  /// In vi, this message translates to:
  /// **'Đã chọn {n}/{total}'**
  String deckReviewSelected(int n, int total);

  /// No description provided for @deckReviewAll.
  ///
  /// In vi, this message translates to:
  /// **'Chọn tất cả'**
  String get deckReviewAll;

  /// No description provided for @deckReviewNone.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ chọn tất cả'**
  String get deckReviewNone;

  /// No description provided for @deckReviewAdd.
  ///
  /// In vi, this message translates to:
  /// **'Thêm {n} từ vào bộ thẻ'**
  String deckReviewAdd(int n);

  /// No description provided for @deckCreateEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Hoặc tạo bộ trống để tự thêm từ'**
  String get deckCreateEmpty;

  /// No description provided for @helpTips.
  ///
  /// In vi, this message translates to:
  /// **'Mẹo hay'**
  String get helpTips;

  /// No description provided for @flowTipRotate.
  ///
  /// In vi, this message translates to:
  /// **'Xoay ngang màn hình để chữ to và dễ kéo hơn'**
  String get flowTipRotate;

  /// No description provided for @flowTipZoom.
  ///
  /// In vi, this message translates to:
  /// **'Kéo thanh vạch dưới hàng chữ để phóng to, thu nhỏ'**
  String get flowTipZoom;

  /// No description provided for @flowTipHint.
  ///
  /// In vi, this message translates to:
  /// **'Bấm Gợi ý để thấy chữ cái đầu'**
  String get flowTipHint;

  /// No description provided for @choiceHowToTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cách chơi Chọn từ'**
  String get choiceHowToTitle;

  /// No description provided for @choiceGoalBody.
  ///
  /// In vi, this message translates to:
  /// **'Nhìn nghĩa tiếng Việt, chọn đúng từ trong bốn đáp án.'**
  String get choiceGoalBody;

  /// No description provided for @choicePointsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tính điểm'**
  String get choicePointsTitle;

  /// No description provided for @choicePointsBody.
  ///
  /// In vi, this message translates to:
  /// **'Đúng được 10 điểm, trả lời nhanh được thêm. Đúng liền 3 câu nhân 1,5; liền 5 câu nhân 2.'**
  String get choicePointsBody;

  /// No description provided for @choiceReviewTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ôn tập'**
  String get choiceReviewTitle;

  /// No description provided for @choiceReviewBody.
  ///
  /// In vi, this message translates to:
  /// **'Từ đến hạn ôn mà bạn chọn đúng được tính là một lần ôn.'**
  String get choiceReviewBody;

  /// No description provided for @choiceTipTimer.
  ///
  /// In vi, this message translates to:
  /// **'Bật tính giờ: 10 giây mỗi câu'**
  String get choiceTipTimer;

  /// No description provided for @choiceTipHint.
  ///
  /// In vi, this message translates to:
  /// **'Gợi ý (−5) hiện câu ví dụ có chỗ trống'**
  String get choiceTipHint;

  /// No description provided for @choiceTipMissed.
  ///
  /// In vi, this message translates to:
  /// **'Hết ván, chơi lại các từ bạn chọn sai'**
  String get choiceTipMissed;

  /// No description provided for @helpTryIt.
  ///
  /// In vi, this message translates to:
  /// **'Chạm vào một đáp án'**
  String get helpTryIt;

  /// No description provided for @journalReviewReady.
  ///
  /// In vi, this message translates to:
  /// **'Đã chấm xong bài viết!'**
  String get journalReviewReady;

  /// No description provided for @dictationAudioReady.
  ///
  /// In vi, this message translates to:
  /// **'Đã tải xong bài nghe!'**
  String get dictationAudioReady;

  /// No description provided for @readAloudStart.
  ///
  /// In vi, this message translates to:
  /// **'Đọc to'**
  String get readAloudStart;

  /// No description provided for @readAloudStop.
  ///
  /// In vi, this message translates to:
  /// **'Dừng'**
  String get readAloudStop;

  /// No description provided for @readAloudListening.
  ///
  /// In vi, this message translates to:
  /// **'Đang nghe… đọc xong thì bấm dừng'**
  String get readAloudListening;

  /// No description provided for @readAloudPerfect.
  ///
  /// In vi, this message translates to:
  /// **'Phát âm chuẩn cả câu!'**
  String get readAloudPerfect;

  /// No description provided for @readAloudAgain.
  ///
  /// In vi, this message translates to:
  /// **'Đọc lại'**
  String get readAloudAgain;

  /// No description provided for @readAloudCompare.
  ///
  /// In vi, this message translates to:
  /// **'Nghe giọng bản xứ rồi giọng bạn'**
  String get readAloudCompare;

  /// No description provided for @readAloudNothing.
  ///
  /// In vi, this message translates to:
  /// **'Chưa nghe thấy gì. Hãy đọc to hơn, gần micro hơn nhé.'**
  String get readAloudNothing;

  /// No description provided for @readAloudFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không bắt đầu ghi âm được, thử lại nhé.'**
  String get readAloudFailed;

  /// No description provided for @readAloudInterrupted.
  ///
  /// In vi, this message translates to:
  /// **'Bản ghi bị ngắt. Đọc lại nhé.'**
  String get readAloudInterrupted;

  /// No description provided for @readAloudDenied.
  ///
  /// In vi, this message translates to:
  /// **'hifive cần micro và nhận dạng giọng nói để chấm phát âm. Bạn có thể bật trong Cài đặt.'**
  String get readAloudDenied;

  /// No description provided for @readAloudSettings.
  ///
  /// In vi, this message translates to:
  /// **'Mở Cài đặt'**
  String get readAloudSettings;

  /// No description provided for @readAloudScore.
  ///
  /// In vi, this message translates to:
  /// **'Phát âm đúng {n}%'**
  String readAloudScore(int n);

  /// No description provided for @shadowTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nói theo'**
  String get shadowTitle;

  /// No description provided for @shadowAlong.
  ///
  /// In vi, this message translates to:
  /// **'Nói cùng lúc'**
  String get shadowAlong;

  /// No description provided for @shadowAfter.
  ///
  /// In vi, this message translates to:
  /// **'Nghe xong rồi nói'**
  String get shadowAfter;

  /// No description provided for @shadowAlongHint.
  ///
  /// In vi, this message translates to:
  /// **'Bấm micro: câu sẽ phát, bạn nói cùng lúc với giọng đọc'**
  String get shadowAlongHint;

  /// No description provided for @shadowAfterHint.
  ///
  /// In vi, this message translates to:
  /// **'Nghe câu, rồi bấm micro và nói lại y như vậy'**
  String get shadowAfterHint;

  /// No description provided for @shadowUnsupported.
  ///
  /// In vi, this message translates to:
  /// **'Nghe rồi nói theo từng câu; chấm điểm giọng nói chưa có trên máy này'**
  String get shadowUnsupported;

  /// No description provided for @shadowPace.
  ///
  /// In vi, this message translates to:
  /// **'Tốc độ {n}% so với bản gốc'**
  String shadowPace(int n);

  /// No description provided for @shadowLag.
  ///
  /// In vi, this message translates to:
  /// **'trễ {s} giây'**
  String shadowLag(String s);

  /// No description provided for @speakTitle.
  ///
  /// In vi, this message translates to:
  /// **'Luyện nói 4-3-2'**
  String get speakTitle;

  /// No description provided for @speakIntro.
  ///
  /// In vi, this message translates to:
  /// **'Nói về một chủ đề ba lần: 4 phút, rồi 3 phút, rồi 2 phút. Cùng những ý đó, mỗi vòng ít thời gian hơn, nên bạn sẽ nói ngày càng trôi chảy.'**
  String get speakIntro;

  /// No description provided for @speakSoon.
  ///
  /// In vi, this message translates to:
  /// **'Chủ đề luyện nói cho ngôn ngữ này sắp ra mắt.'**
  String get speakSoon;

  /// No description provided for @speakPickTopic.
  ///
  /// In vi, this message translates to:
  /// **'Chọn chủ đề'**
  String get speakPickTopic;

  /// No description provided for @speakUnsupported.
  ///
  /// In vi, this message translates to:
  /// **'Máy này chưa ghi âm và nhận dạng giọng nói được, nên chưa luyện nói 4-3-2 được.'**
  String get speakUnsupported;

  /// No description provided for @speakIdeas.
  ///
  /// In vi, this message translates to:
  /// **'Gợi ý ý tưởng'**
  String get speakIdeas;

  /// No description provided for @speakPrep.
  ///
  /// In vi, this message translates to:
  /// **'Đọc gợi ý và nghĩ xem bạn sẽ nói gì. Khi sẵn sàng, bắt đầu vòng 1 và cứ nói đến hết giờ.'**
  String get speakPrep;

  /// No description provided for @speakFinishEarly.
  ///
  /// In vi, this message translates to:
  /// **'Xong sớm'**
  String get speakFinishEarly;

  /// No description provided for @speakListening.
  ///
  /// In vi, this message translates to:
  /// **'Đang nghe… cứ nói tiếp đến hết giờ'**
  String get speakListening;

  /// No description provided for @speakNextHint.
  ///
  /// In vi, this message translates to:
  /// **'Vòng tiếp: nói lại cùng nội dung trong ít thời gian hơn. Bớt ngập ngừng, nói liền mạch hơn.'**
  String get speakNextHint;

  /// No description provided for @speakWpm.
  ///
  /// In vi, this message translates to:
  /// **'từ/phút'**
  String get speakWpm;

  /// No description provided for @speakPauses.
  ///
  /// In vi, this message translates to:
  /// **'lần ngập ngừng'**
  String get speakPauses;

  /// No description provided for @speakFillers.
  ///
  /// In vi, this message translates to:
  /// **'từ đệm'**
  String get speakFillers;

  /// No description provided for @speakDone.
  ///
  /// In vi, this message translates to:
  /// **'Xong cả ba vòng!'**
  String get speakDone;

  /// No description provided for @speakAskAi.
  ///
  /// In vi, this message translates to:
  /// **'Nhận xét bằng AI'**
  String get speakAskAi;

  /// No description provided for @speakAgain.
  ///
  /// In vi, this message translates to:
  /// **'Luyện lại chủ đề này'**
  String get speakAgain;

  /// No description provided for @speakFluency.
  ///
  /// In vi, this message translates to:
  /// **'Trôi chảy'**
  String get speakFluency;

  /// No description provided for @speakVocabulary.
  ///
  /// In vi, this message translates to:
  /// **'Từ vựng'**
  String get speakVocabulary;

  /// No description provided for @speakGrammar.
  ///
  /// In vi, this message translates to:
  /// **'Ngữ pháp'**
  String get speakGrammar;

  /// No description provided for @speakErrLimit.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay bạn đã dùng hết lượt nhận xét. Mai quay lại nhé.'**
  String get speakErrLimit;

  /// No description provided for @speakErrLength.
  ///
  /// In vi, this message translates to:
  /// **'Bạn nói còn ít quá để nhận xét.'**
  String get speakErrLength;

  /// No description provided for @speakErrUnauthorized.
  ///
  /// In vi, this message translates to:
  /// **'Hãy đăng nhập lại để nhận xét.'**
  String get speakErrUnauthorized;

  /// No description provided for @speakErrUnavailable.
  ///
  /// In vi, this message translates to:
  /// **'Chưa nhận xét được lúc này, thử lại sau nhé.'**
  String get speakErrUnavailable;

  /// No description provided for @speakMinutes.
  ///
  /// In vi, this message translates to:
  /// **'{n} phút'**
  String speakMinutes(int n);

  /// No description provided for @speakStartRound.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu vòng {n} · {minutes} phút'**
  String speakStartRound(int n, int minutes);

  /// No description provided for @speakRoundDone.
  ///
  /// In vi, this message translates to:
  /// **'Xong vòng {n}!'**
  String speakRoundDone(int n);

  /// No description provided for @speakPlayRound.
  ///
  /// In vi, this message translates to:
  /// **'Nghe lại vòng {n}'**
  String speakPlayRound(int n);

  /// No description provided for @combineTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ghép câu'**
  String get combineTitle;

  /// No description provided for @combineCard.
  ///
  /// In vi, this message translates to:
  /// **'Nối các câu ngắn thành một câu hay hơn'**
  String get combineCard;

  /// No description provided for @combineIntro.
  ///
  /// In vi, this message translates to:
  /// **'Gộp các câu ngắn thành một câu duy nhất, giữ đủ ý. Mỗi bộ luyện một mẫu câu: and/but/so, because, although, who/which… Có nhiều cách đúng; AI sẽ chấm câu của bạn.'**
  String get combineIntro;

  /// No description provided for @combineSoon.
  ///
  /// In vi, this message translates to:
  /// **'Bài ghép câu cho ngôn ngữ này sắp ra mắt.'**
  String get combineSoon;

  /// No description provided for @combineAsk.
  ///
  /// In vi, this message translates to:
  /// **'Gộp thành một câu:'**
  String get combineAsk;

  /// No description provided for @combineHint.
  ///
  /// In vi, this message translates to:
  /// **'Viết câu đã ghép…'**
  String get combineHint;

  /// No description provided for @combineOffline.
  ///
  /// In vi, this message translates to:
  /// **'Chưa chấm bằng AI được lúc này. So sánh với đáp án mẫu nhé.'**
  String get combineOffline;

  /// No description provided for @combineLimit.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay đã hết lượt chấm bằng AI. So sánh với đáp án mẫu nhé.'**
  String get combineLimit;

  /// No description provided for @combineBetter.
  ///
  /// In vi, this message translates to:
  /// **'Câu đã sửa'**
  String get combineBetter;

  /// No description provided for @combineOthers.
  ///
  /// In vi, this message translates to:
  /// **'Cách viết khác'**
  String get combineOthers;

  /// No description provided for @combinePattern.
  ///
  /// In vi, this message translates to:
  /// **'Luyện: {words}'**
  String combinePattern(String words);

  /// No description provided for @combineRight.
  ///
  /// In vi, this message translates to:
  /// **'Đúng rồi! {n}%'**
  String combineRight(int n);

  /// No description provided for @combineScore.
  ///
  /// In vi, this message translates to:
  /// **'Được {n}%'**
  String combineScore(int n);

  /// No description provided for @readingTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đọc hiểu SQ3R'**
  String get readingTitle;

  /// No description provided for @readingIntro.
  ///
  /// In vi, this message translates to:
  /// **'Đọc để nhớ lâu theo 5 bước: xem lướt, tự đặt câu hỏi, đọc kỹ, gấp bài lại và tóm tắt bằng trí nhớ, rồi ôn lại sau 1, 3, 7… ngày.'**
  String get readingIntro;

  /// No description provided for @readingCoursesCaps.
  ///
  /// In vi, this message translates to:
  /// **'Chọn bài đọc'**
  String get readingCoursesCaps;

  /// No description provided for @readingNoTexts.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có bài đọc trên máy. Hãy kết nối mạng để tải gói bài.'**
  String get readingNoTexts;

  /// No description provided for @sq3rSurvey.
  ///
  /// In vi, this message translates to:
  /// **'Xem lướt'**
  String get sq3rSurvey;

  /// No description provided for @sq3rQuestion.
  ///
  /// In vi, this message translates to:
  /// **'Đặt câu hỏi'**
  String get sq3rQuestion;

  /// No description provided for @sq3rRead.
  ///
  /// In vi, this message translates to:
  /// **'Đọc'**
  String get sq3rRead;

  /// No description provided for @sq3rRecite.
  ///
  /// In vi, this message translates to:
  /// **'Nhớ lại'**
  String get sq3rRecite;

  /// No description provided for @sq3rReview.
  ///
  /// In vi, this message translates to:
  /// **'Ôn lại'**
  String get sq3rReview;

  /// No description provided for @readingSurveyTip.
  ///
  /// In vi, this message translates to:
  /// **'Xem lướt: tiêu đề, độ dài, câu mở đầu. Đoán xem bài nói về gì trước khi đọc.'**
  String get readingSurveyTip;

  /// No description provided for @readingOpening.
  ///
  /// In vi, this message translates to:
  /// **'Câu mở đầu'**
  String get readingOpening;

  /// No description provided for @readingNextQuestion.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp: đặt câu hỏi'**
  String get readingNextQuestion;

  /// No description provided for @readingQuestionTip.
  ///
  /// In vi, this message translates to:
  /// **'Viết 1–3 câu hỏi bạn muốn bài trả lời (bằng tiếng Anh). Đọc có mục đích sẽ nhớ lâu hơn.'**
  String get readingQuestionTip;

  /// No description provided for @readingNextRead.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp: đọc bài'**
  String get readingNextRead;

  /// No description provided for @readingReadTip.
  ///
  /// In vi, this message translates to:
  /// **'Đọc kỹ và tìm câu trả lời. Chạm vào một từ để tra nghĩa và lưu lại.'**
  String get readingReadTip;

  /// No description provided for @readingNextRecite.
  ///
  /// In vi, this message translates to:
  /// **'Đọc xong, gấp bài lại'**
  String get readingNextRecite;

  /// No description provided for @readingReciteTip.
  ///
  /// In vi, this message translates to:
  /// **'Không nhìn bài: tóm tắt những gì bạn nhớ và trả lời câu hỏi của mình. AI sẽ so với bài gốc.'**
  String get readingReciteTip;

  /// No description provided for @readingReviewTip.
  ///
  /// In vi, this message translates to:
  /// **'Ôn lại: không mở bài, viết những gì bạn còn nhớ về bài này.'**
  String get readingReviewTip;

  /// No description provided for @readingSummaryHint.
  ///
  /// In vi, this message translates to:
  /// **'Tóm tắt bằng lời của bạn…'**
  String get readingSummaryHint;

  /// No description provided for @readingErrLength.
  ///
  /// In vi, this message translates to:
  /// **'Viết thêm một chút nữa để AI so sánh nhé.'**
  String get readingErrLength;

  /// No description provided for @readingErrLimit.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay đã hết lượt chấm bằng AI. So sánh với bài gốc bên dưới nhé.'**
  String get readingErrLimit;

  /// No description provided for @readingErrOffline.
  ///
  /// In vi, this message translates to:
  /// **'Chưa chấm bằng AI được lúc này. So sánh với bài gốc bên dưới nhé.'**
  String get readingErrOffline;

  /// No description provided for @readingCoverage.
  ///
  /// In vi, this message translates to:
  /// **'Nhớ được ý chính'**
  String get readingCoverage;

  /// No description provided for @readingAccuracy.
  ///
  /// In vi, this message translates to:
  /// **'Chính xác'**
  String get readingAccuracy;

  /// No description provided for @readingMissed.
  ///
  /// In vi, this message translates to:
  /// **'Ý chính còn sót'**
  String get readingMissed;

  /// No description provided for @readingMistakes.
  ///
  /// In vi, this message translates to:
  /// **'Nhớ chưa đúng'**
  String get readingMistakes;

  /// No description provided for @readingAnswers.
  ///
  /// In vi, this message translates to:
  /// **'Bài trả lời câu hỏi của bạn'**
  String get readingAnswers;

  /// No description provided for @readingCompare.
  ///
  /// In vi, this message translates to:
  /// **'Bài gốc'**
  String get readingCompare;

  /// No description provided for @readingDone.
  ///
  /// In vi, this message translates to:
  /// **'Xong'**
  String get readingDone;

  /// No description provided for @readingYourQuestions.
  ///
  /// In vi, this message translates to:
  /// **'Câu hỏi của bạn'**
  String get readingYourQuestions;

  /// No description provided for @readingDueCaps.
  ///
  /// In vi, this message translates to:
  /// **'Ôn lại hôm nay ({n})'**
  String readingDueCaps(int n);

  /// No description provided for @readingTextCount.
  ///
  /// In vi, this message translates to:
  /// **'{n} bài'**
  String readingTextCount(int n);

  /// No description provided for @readingMinutes.
  ///
  /// In vi, this message translates to:
  /// **'{n} phút đọc'**
  String readingMinutes(int n);

  /// No description provided for @readingParagraphs.
  ///
  /// In vi, this message translates to:
  /// **'{n} đoạn'**
  String readingParagraphs(int n);

  /// No description provided for @readingNextReview.
  ///
  /// In vi, this message translates to:
  /// **'Ôn lại vào {date}'**
  String readingNextReview(String date);

  /// No description provided for @recallTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhớ lại từ'**
  String get recallTitle;

  /// No description provided for @recallBody.
  ///
  /// In vi, this message translates to:
  /// **'Xem nghĩa tiếng Việt rồi gõ lại từ tiếng Anh: khó hơn lật thẻ nên nhớ sâu hơn.'**
  String get recallBody;

  /// No description provided for @recallAsk.
  ///
  /// In vi, this message translates to:
  /// **'Từ nào có nghĩa là'**
  String get recallAsk;

  /// No description provided for @recallTypeHint.
  ///
  /// In vi, this message translates to:
  /// **'Gõ từ…'**
  String get recallTypeHint;

  /// No description provided for @recallHint.
  ///
  /// In vi, this message translates to:
  /// **'Gợi ý'**
  String get recallHint;

  /// No description provided for @recallGiveUp.
  ///
  /// In vi, this message translates to:
  /// **'Không nhớ'**
  String get recallGiveUp;

  /// No description provided for @recallRight.
  ///
  /// In vi, this message translates to:
  /// **'Chính xác!'**
  String get recallRight;

  /// No description provided for @recallWrong.
  ///
  /// In vi, this message translates to:
  /// **'Từ đúng là'**
  String get recallWrong;

  /// No description provided for @recallSpeak.
  ///
  /// In vi, this message translates to:
  /// **'Nghe từ'**
  String get recallSpeak;

  /// No description provided for @recallEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có từ đã học để nhớ lại. Học vài từ bằng thẻ lật trước nhé.'**
  String get recallEmpty;

  /// No description provided for @recallPractice.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay chưa có từ đến hạn ôn: đây là luyện thêm các từ sắp đến hạn, không đổi lịch ôn.'**
  String get recallPractice;

  /// No description provided for @recallDone.
  ///
  /// In vi, this message translates to:
  /// **'Nhớ đúng {right}/{total} từ'**
  String recallDone(int right, int total);

  /// No description provided for @practiceListenTag.
  ///
  /// In vi, this message translates to:
  /// **'NGHE'**
  String get practiceListenTag;

  /// No description provided for @practiceListenTitle.
  ///
  /// In vi, this message translates to:
  /// **'Luyện nghe'**
  String get practiceListenTitle;

  /// No description provided for @practiceListenBlurb.
  ///
  /// In vi, this message translates to:
  /// **'Podcast, video và Nghe – Chép từng câu với giọng thật.'**
  String get practiceListenBlurb;

  /// No description provided for @practiceShadowTag.
  ///
  /// In vi, this message translates to:
  /// **'PHÁT ÂM'**
  String get practiceShadowTag;

  /// No description provided for @practiceShadowTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nói theo'**
  String get practiceShadowTitle;

  /// No description provided for @practiceShadowBlurb.
  ///
  /// In vi, this message translates to:
  /// **'Nghe giọng bản xứ rồi nói theo, chấm từng từ, nhịp và độ trễ.'**
  String get practiceShadowBlurb;

  /// No description provided for @practiceTalkTag.
  ///
  /// In vi, this message translates to:
  /// **'NÓI'**
  String get practiceTalkTag;

  /// No description provided for @practiceTalkTitle.
  ///
  /// In vi, this message translates to:
  /// **'Luyện nói'**
  String get practiceTalkTitle;

  /// No description provided for @practiceTalkBlurb.
  ///
  /// In vi, this message translates to:
  /// **'Kỹ thuật 4-3-2: một chủ đề, ba vòng 4, 3 rồi 2 phút, AI nhận xét.'**
  String get practiceTalkBlurb;

  /// No description provided for @practiceReadTag.
  ///
  /// In vi, this message translates to:
  /// **'ĐỌC'**
  String get practiceReadTag;

  /// No description provided for @practiceReadTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đọc hiểu'**
  String get practiceReadTitle;

  /// No description provided for @practiceReadBlurb.
  ///
  /// In vi, this message translates to:
  /// **'Truyện, tin tức, TED-Ed theo SQ3R: đọc, tóm tắt bằng trí nhớ, ôn lại.'**
  String get practiceReadBlurb;

  /// No description provided for @practiceCombineTag.
  ///
  /// In vi, this message translates to:
  /// **'VIẾT'**
  String get practiceCombineTag;

  /// No description provided for @practiceCombineTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ghép câu'**
  String get practiceCombineTitle;

  /// No description provided for @practiceCombineBlurb.
  ///
  /// In vi, this message translates to:
  /// **'Nối các câu ngắn thành một câu hay hơn, AI chấm từng câu.'**
  String get practiceCombineBlurb;

  /// No description provided for @shadowingIntro.
  ///
  /// In vi, this message translates to:
  /// **'Chọn một khoá thu âm: mỗi câu, nghe giọng bản xứ rồi nói theo.'**
  String get shadowingIntro;

  /// No description provided for @scanTranslate.
  ///
  /// In vi, this message translates to:
  /// **'Dịch cả câu'**
  String get scanTranslate;

  /// No description provided for @scanTranslateLimit.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay bạn đã dùng hết lượt dịch câu.'**
  String get scanTranslateLimit;

  /// No description provided for @scanTranslateSignIn.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập để dịch cả câu.'**
  String get scanTranslateSignIn;

  /// No description provided for @scanTranslateFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa dịch được câu này. Thử lại sau nhé.'**
  String get scanTranslateFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ko', 'vi', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ko':
      return AppLocalizationsKo();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
