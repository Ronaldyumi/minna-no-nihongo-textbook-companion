import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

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
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @homeBackupDetail.
  ///
  /// In zh, this message translates to:
  /// **'导出或恢复本机学习进度。'**
  String get homeBackupDetail;

  /// No description provided for @homeReviewDetail.
  ///
  /// In zh, this message translates to:
  /// **'重做已到复习时间的错题；不是每五课或每二十五课的复习。'**
  String get homeReviewDetail;

  /// No description provided for @homeToolsHeading.
  ///
  /// In zh, this message translates to:
  /// **'复习与进度'**
  String get homeToolsHeading;

  /// No description provided for @homeReferenceDetail.
  ///
  /// In zh, this message translates to:
  /// **'查入门单词和句型，也能做单词听辨。'**
  String get homeReferenceDetail;

  /// No description provided for @homeReferenceTitle.
  ///
  /// In zh, this message translates to:
  /// **'词汇语法速查'**
  String get homeReferenceTitle;

  /// No description provided for @homeReadingDetail.
  ///
  /// In zh, this message translates to:
  /// **'读独立短文，查看假名和释义，完成理解题。'**
  String get homeReadingDetail;

  /// No description provided for @homeReadingTitle.
  ///
  /// In zh, this message translates to:
  /// **'短文阅读练习'**
  String get homeReadingTitle;

  /// No description provided for @homeDialogueDetail.
  ///
  /// In zh, this message translates to:
  /// **'自由选场景，练听懂、跟读或回应，不限当前课。'**
  String get homeDialogueDetail;

  /// No description provided for @homeDialogueTitle.
  ///
  /// In zh, this message translates to:
  /// **'情境会话练习'**
  String get homeDialogueTitle;

  /// No description provided for @homeKanaDetail.
  ///
  /// In zh, this message translates to:
  /// **'查平假名、片假名，听发音并做认读测验。'**
  String get homeKanaDetail;

  /// No description provided for @homePracticeDescription.
  ///
  /// In zh, this message translates to:
  /// **'不用先选课。这里是独立练习；课内的同类入口只学习本课内容。'**
  String get homePracticeDescription;

  /// No description provided for @homePracticeHeading.
  ///
  /// In zh, this message translates to:
  /// **'专项练习'**
  String get homePracticeHeading;

  /// No description provided for @homeLessonCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 课原创日语课程'**
  String homeLessonCount(int count);

  /// No description provided for @breadcrumbCourses.
  ///
  /// In zh, this message translates to:
  /// **'课程目录'**
  String get breadcrumbCourses;

  /// No description provided for @breadcrumbLesson.
  ///
  /// In zh, this message translates to:
  /// **'返回本课'**
  String get breadcrumbLesson;

  /// No description provided for @appTitle.
  ///
  /// In zh, this message translates to:
  /// **'日语学习'**
  String get appTitle;

  /// No description provided for @homeTitle.
  ///
  /// In zh, this message translates to:
  /// **'首页'**
  String get homeTitle;

  /// No description provided for @homeHeadline.
  ///
  /// In zh, this message translates to:
  /// **'有条理地学日语'**
  String get homeHeadline;

  /// No description provided for @homeIntro.
  ///
  /// In zh, this message translates to:
  /// **'从课程目录按课学习。每一课都围绕自己的课文，配有汉字与阅读、听力与会话、语法与词汇和练一练。'**
  String get homeIntro;

  /// No description provided for @browseCourses.
  ///
  /// In zh, this message translates to:
  /// **'浏览课程'**
  String get browseCourses;

  /// No description provided for @coursesTitle.
  ///
  /// In zh, this message translates to:
  /// **'课程'**
  String get coursesTitle;

  /// No description provided for @coursesIntro.
  ///
  /// In zh, this message translates to:
  /// **'这是规划中的学习路径。课程内容尚未导入，目前不能开始学习。'**
  String get coursesIntro;

  /// No description provided for @beginnerOne.
  ///
  /// In zh, this message translates to:
  /// **'初级 I'**
  String get beginnerOne;

  /// No description provided for @beginnerTwo.
  ///
  /// In zh, this message translates to:
  /// **'初级 II'**
  String get beginnerTwo;

  /// No description provided for @intermediate.
  ///
  /// In zh, this message translates to:
  /// **'中级'**
  String get intermediate;

  /// No description provided for @notAvailable.
  ///
  /// In zh, this message translates to:
  /// **'内容尚未导入'**
  String get notAvailable;

  /// No description provided for @language.
  ///
  /// In zh, this message translates to:
  /// **'界面语言'**
  String get language;

  /// No description provided for @notFound.
  ///
  /// In zh, this message translates to:
  /// **'找不到此页面'**
  String get notFound;

  /// No description provided for @returnHome.
  ///
  /// In zh, this message translates to:
  /// **'返回首页'**
  String get returnHome;

  /// No description provided for @catalogLoading.
  ///
  /// In zh, this message translates to:
  /// **'正在读取课程…'**
  String get catalogLoading;

  /// No description provided for @catalogEmpty.
  ///
  /// In zh, this message translates to:
  /// **'还没有导入课程。'**
  String get catalogEmpty;

  /// No description provided for @catalogStorageUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'本地存储不可用，无法读取课程。'**
  String get catalogStorageUnavailable;

  /// No description provided for @catalogReadError.
  ///
  /// In zh, this message translates to:
  /// **'无法读取本地课程。'**
  String get catalogReadError;

  /// No description provided for @catalogRetry.
  ///
  /// In zh, this message translates to:
  /// **'重试'**
  String get catalogRetry;

  /// No description provided for @catalogCompleted.
  ///
  /// In zh, this message translates to:
  /// **'已完成'**
  String get catalogCompleted;

  /// No description provided for @catalogNotCompleted.
  ///
  /// In zh, this message translates to:
  /// **'未完成'**
  String get catalogNotCompleted;

  /// No description provided for @introTitle.
  ///
  /// In zh, this message translates to:
  /// **'第 1 课：自我介绍'**
  String get introTitle;

  /// No description provided for @introCourse.
  ///
  /// In zh, this message translates to:
  /// **'原创日语入门'**
  String get introCourse;

  /// No description provided for @introLevel.
  ///
  /// In zh, this message translates to:
  /// **'初学者'**
  String get introLevel;

  /// No description provided for @introAim.
  ///
  /// In zh, this message translates to:
  /// **'用三句话介绍自己'**
  String get introAim;

  /// No description provided for @introExercise.
  ///
  /// In zh, this message translates to:
  /// **'练一练'**
  String get introExercise;

  /// No description provided for @introDirections.
  ///
  /// In zh, this message translates to:
  /// **'每题选一个答案，三题答对后保存完成记录。'**
  String get introDirections;

  /// No description provided for @introCorrect.
  ///
  /// In zh, this message translates to:
  /// **'答对了。'**
  String get introCorrect;

  /// No description provided for @introTryAgain.
  ///
  /// In zh, this message translates to:
  /// **'再试一次。'**
  String get introTryAgain;

  /// No description provided for @introCheck.
  ///
  /// In zh, this message translates to:
  /// **'检查答案'**
  String get introCheck;

  /// No description provided for @introSaving.
  ///
  /// In zh, this message translates to:
  /// **'正在保存…'**
  String get introSaving;

  /// No description provided for @introSaved.
  ///
  /// In zh, this message translates to:
  /// **'已完成，进度已保存。'**
  String get introSaved;

  /// No description provided for @introSaveFailed.
  ///
  /// In zh, this message translates to:
  /// **'进度没有保存，请再点一次「检查答案」。'**
  String get introSaveFailed;

  /// No description provided for @lesson2Title.
  ///
  /// In zh, this message translates to:
  /// **'第 2 课：这是什么？'**
  String get lesson2Title;

  /// No description provided for @lesson2Aim.
  ///
  /// In zh, this message translates to:
  /// **'目标：用日语询问并介绍身边的物品'**
  String get lesson2Aim;

  /// No description provided for @lesson3Title.
  ///
  /// In zh, this message translates to:
  /// **'第 3 课：点饮料与结账'**
  String get lesson3Title;

  /// No description provided for @lesson3Aim.
  ///
  /// In zh, this message translates to:
  /// **'目标：礼貌地点饮料和请店员结账'**
  String get lesson3Aim;

  /// No description provided for @reviewTitle.
  ///
  /// In zh, this message translates to:
  /// **'今日复习'**
  String get reviewTitle;

  /// No description provided for @reviewEmpty.
  ///
  /// In zh, this message translates to:
  /// **'暂时没有到期的题。做完练习后，答错的题现在就能重练；答对的题按计划复习。'**
  String get reviewEmpty;

  /// No description provided for @reviewAgain.
  ///
  /// In zh, this message translates to:
  /// **'重新练习'**
  String get reviewAgain;

  /// No description provided for @reviewNext.
  ///
  /// In zh, this message translates to:
  /// **'继续复习'**
  String get reviewNext;

  /// No description provided for @reviewRetryLater.
  ///
  /// In zh, this message translates to:
  /// **'这道题会留在待复习列表。'**
  String get reviewRetryLater;

  /// No description provided for @reviewDue.
  ///
  /// In zh, this message translates to:
  /// **'到期题目'**
  String get reviewDue;

  /// No description provided for @reviewSaveError.
  ///
  /// In zh, this message translates to:
  /// **'没有保存这次复习，请重试。'**
  String get reviewSaveError;

  /// No description provided for @reviewAdded.
  ///
  /// In zh, this message translates to:
  /// **'错题已加入今日复习。'**
  String get reviewAdded;

  /// No description provided for @studyOffline.
  ///
  /// In zh, this message translates to:
  /// **'学习记录只保存在当前设备和浏览器。'**
  String get studyOffline;

  /// No description provided for @kanaTitle.
  ///
  /// In zh, this message translates to:
  /// **'五十音'**
  String get kanaTitle;

  /// No description provided for @kanaDescription.
  ///
  /// In zh, this message translates to:
  /// **'46 个基础假名。先选平假名或片假名，再查表或答题。'**
  String get kanaDescription;

  /// No description provided for @kanaHiragana.
  ///
  /// In zh, this message translates to:
  /// **'平假名'**
  String get kanaHiragana;

  /// No description provided for @kanaKatakana.
  ///
  /// In zh, this message translates to:
  /// **'片假名'**
  String get kanaKatakana;

  /// No description provided for @kanaAll.
  ///
  /// In zh, this message translates to:
  /// **'全部行'**
  String get kanaAll;

  /// No description provided for @kanaGuessReading.
  ///
  /// In zh, this message translates to:
  /// **'看假名选读音'**
  String get kanaGuessReading;

  /// No description provided for @kanaGuessCharacter.
  ///
  /// In zh, this message translates to:
  /// **'看读音选假名'**
  String get kanaGuessCharacter;

  /// No description provided for @kanaWoNote.
  ///
  /// In zh, this message translates to:
  /// **'を／ヲ 写作 wo；现代日语用作助词时读 o。'**
  String get kanaWoNote;

  /// No description provided for @kanaScore.
  ///
  /// In zh, this message translates to:
  /// **'本次成绩'**
  String get kanaScore;

  /// No description provided for @kanaSessionNote.
  ///
  /// In zh, this message translates to:
  /// **'这里的分数只统计本次练习。'**
  String get kanaSessionNote;

  /// No description provided for @kanaBackToChart.
  ///
  /// In zh, this message translates to:
  /// **'回到假名表'**
  String get kanaBackToChart;

  /// No description provided for @kanaCorrection.
  ///
  /// In zh, this message translates to:
  /// **'正确答案：'**
  String get kanaCorrection;

  /// No description provided for @kanaNext.
  ///
  /// In zh, this message translates to:
  /// **'下一题'**
  String get kanaNext;

  /// No description provided for @referenceTitle.
  ///
  /// In zh, this message translates to:
  /// **'词汇与语法'**
  String get referenceTitle;

  /// No description provided for @referenceWords.
  ///
  /// In zh, this message translates to:
  /// **'词汇'**
  String get referenceWords;

  /// No description provided for @referenceGrammar.
  ///
  /// In zh, this message translates to:
  /// **'语法'**
  String get referenceGrammar;

  /// No description provided for @referencePractice.
  ///
  /// In zh, this message translates to:
  /// **'小测'**
  String get referencePractice;

  /// No description provided for @referenceSearch.
  ///
  /// In zh, this message translates to:
  /// **'搜汉字、假名、罗马字或中文'**
  String get referenceSearch;

  /// No description provided for @referenceNoResults.
  ///
  /// In zh, this message translates to:
  /// **'没找到匹配词汇。'**
  String get referenceNoResults;

  /// No description provided for @dialogueTitle.
  ///
  /// In zh, this message translates to:
  /// **'听力与会话'**
  String get dialogueTitle;

  /// No description provided for @dialogueListen.
  ///
  /// In zh, this message translates to:
  /// **'听力'**
  String get dialogueListen;

  /// No description provided for @dialogueShadow.
  ///
  /// In zh, this message translates to:
  /// **'跟读'**
  String get dialogueShadow;

  /// No description provided for @dialogueReply.
  ///
  /// In zh, this message translates to:
  /// **'情境应答'**
  String get dialogueReply;

  /// No description provided for @dialogueShadowHelp.
  ///
  /// In zh, this message translates to:
  /// **'先听一遍，再跟读。听不清就用慢速，也可以对照原句。'**
  String get dialogueShadowHelp;

  /// No description provided for @dialogueNormal.
  ///
  /// In zh, this message translates to:
  /// **'正常语速'**
  String get dialogueNormal;

  /// No description provided for @dialogueSlow.
  ///
  /// In zh, this message translates to:
  /// **'慢速播放'**
  String get dialogueSlow;

  /// No description provided for @dialogueStop.
  ///
  /// In zh, this message translates to:
  /// **'停止播放'**
  String get dialogueStop;

  /// No description provided for @dialoguePlaying.
  ///
  /// In zh, this message translates to:
  /// **'正在播放日语。'**
  String get dialoguePlaying;

  /// No description provided for @dialogueUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'这台设备没有可用的本地日语语音。你可以显示原句，继续做文字练习。'**
  String get dialogueUnavailable;

  /// No description provided for @dialogueAudioError.
  ///
  /// In zh, this message translates to:
  /// **'这次没能播放。请重试，或显示原句。'**
  String get dialogueAudioError;

  /// No description provided for @dialogueReveal.
  ///
  /// In zh, this message translates to:
  /// **'显示原句'**
  String get dialogueReveal;

  /// No description provided for @dialogueHide.
  ///
  /// In zh, this message translates to:
  /// **'隐藏原句'**
  String get dialogueHide;

  /// No description provided for @dialogueNoScore.
  ///
  /// In zh, this message translates to:
  /// **'跟读不录音，也不评发音。'**
  String get dialogueNoScore;

  /// No description provided for @dialoguePrevious.
  ///
  /// In zh, this message translates to:
  /// **'上一句'**
  String get dialoguePrevious;

  /// No description provided for @dialogueNext.
  ///
  /// In zh, this message translates to:
  /// **'下一句'**
  String get dialogueNext;

  /// No description provided for @dialogueBundledNotice.
  ///
  /// In zh, this message translates to:
  /// **'内置合成日语，可离线播放。不录音或评分。'**
  String get dialogueBundledNotice;

  /// No description provided for @dialogueLocalNotice.
  ///
  /// In zh, this message translates to:
  /// **'只使用设备上的日语语音，不联网合成。'**
  String get dialogueLocalNotice;

  /// No description provided for @readingTitle.
  ///
  /// In zh, this message translates to:
  /// **'汉字与阅读'**
  String get readingTitle;

  /// No description provided for @readingStudy.
  ///
  /// In zh, this message translates to:
  /// **'分级阅读'**
  String get readingStudy;

  /// No description provided for @readingTest.
  ///
  /// In zh, this message translates to:
  /// **'入门测验'**
  String get readingTest;

  /// No description provided for @readingTestNote.
  ///
  /// In zh, this message translates to:
  /// **'六题练习只检查这三篇内容，不代表 JLPT 等级。'**
  String get readingTestNote;

  /// No description provided for @readingHints.
  ///
  /// In zh, this message translates to:
  /// **'显示假名与释义'**
  String get readingHints;

  /// No description provided for @readingReady.
  ///
  /// In zh, this message translates to:
  /// **'这组阅读表现不错，试试不看提示复读。'**
  String get readingReady;

  /// No description provided for @readingReview.
  ///
  /// In zh, this message translates to:
  /// **'建议先查假名和词义，再重做测验。'**
  String get readingReview;

  /// No description provided for @backupTitle.
  ///
  /// In zh, this message translates to:
  /// **'进度备份'**
  String get backupTitle;

  /// No description provided for @backupIntro.
  ///
  /// In zh, this message translates to:
  /// **'只在本机导出课程完成和复习进度。不包括本次小测分数。恢复时只新增，不覆盖已有记录。'**
  String get backupIntro;

  /// No description provided for @backupExport.
  ///
  /// In zh, this message translates to:
  /// **'生成 JSON 备份'**
  String get backupExport;

  /// No description provided for @backupCopy.
  ///
  /// In zh, this message translates to:
  /// **'复制 JSON'**
  String get backupCopy;

  /// No description provided for @backupDownload.
  ///
  /// In zh, this message translates to:
  /// **'下载 JSON'**
  String get backupDownload;

  /// No description provided for @backupCopied.
  ///
  /// In zh, this message translates to:
  /// **'已复制 JSON。'**
  String get backupCopied;

  /// No description provided for @backupPaste.
  ///
  /// In zh, this message translates to:
  /// **'粘贴备份文件里的 JSON'**
  String get backupPaste;

  /// No description provided for @backupValidate.
  ///
  /// In zh, this message translates to:
  /// **'检查备份'**
  String get backupValidate;

  /// No description provided for @backupInvalid.
  ///
  /// In zh, this message translates to:
  /// **'不支持此备份或内容无效，没有导入。'**
  String get backupInvalid;

  /// No description provided for @backupPreview.
  ///
  /// In zh, this message translates to:
  /// **'备份包含'**
  String get backupPreview;

  /// No description provided for @backupCompleted.
  ///
  /// In zh, this message translates to:
  /// **'已完成课程'**
  String get backupCompleted;

  /// No description provided for @backupReviews.
  ///
  /// In zh, this message translates to:
  /// **'复习记录'**
  String get backupReviews;

  /// No description provided for @backupRestore.
  ///
  /// In zh, this message translates to:
  /// **'确认补充恢复'**
  String get backupRestore;

  /// No description provided for @backupAdded.
  ///
  /// In zh, this message translates to:
  /// **'实际新增'**
  String get backupAdded;

  /// No description provided for @backupFailed.
  ///
  /// In zh, this message translates to:
  /// **'操作未完成，请重试。'**
  String get backupFailed;

  /// No description provided for @backupOpen.
  ///
  /// In zh, this message translates to:
  /// **'选择 JSON 备份文件'**
  String get backupOpen;

  /// No description provided for @lesson4Title.
  ///
  /// In zh, this message translates to:
  /// **'第 4 课：时间与日常'**
  String get lesson4Title;

  /// No description provided for @lesson4Aim.
  ///
  /// In zh, this message translates to:
  /// **'能问别人几点起床，也能说出自己的时间。'**
  String get lesson4Aim;

  /// No description provided for @lesson5Title.
  ///
  /// In zh, this message translates to:
  /// **'第 5 课：出行与地点'**
  String get lesson5Title;

  /// No description provided for @lesson5Aim.
  ///
  /// In zh, this message translates to:
  /// **'能问车站在哪，也能说乘什么车、在哪儿见人。'**
  String get lesson5Aim;

  /// No description provided for @lesson6Title.
  ///
  /// In zh, this message translates to:
  /// **'第 6 课：购物与数量'**
  String get lesson6Title;

  /// No description provided for @lesson6Aim.
  ///
  /// In zh, this message translates to:
  /// **'能问单价，并在商店里说清楚要买几个。'**
  String get lesson6Aim;

  /// No description provided for @lessonListenPractice.
  ///
  /// In zh, this message translates to:
  /// **'练这一课的听力与跟读'**
  String get lessonListenPractice;

  /// No description provided for @wordListeningTitle.
  ///
  /// In zh, this message translates to:
  /// **'听音选词'**
  String get wordListeningTitle;

  /// No description provided for @wordListen.
  ///
  /// In zh, this message translates to:
  /// **'播放单词'**
  String get wordListen;

  /// No description provided for @wordListeningDirections.
  ///
  /// In zh, this message translates to:
  /// **'先听完发音，再选你听到的词。可重播或慢放。不录音，也不评你的发音。'**
  String get wordListeningDirections;

  /// No description provided for @kanaTapHelp.
  ///
  /// In zh, this message translates to:
  /// **'点任一假名就能听发音。'**
  String get kanaTapHelp;

  /// No description provided for @kanaPlay.
  ///
  /// In zh, this message translates to:
  /// **'播放假名'**
  String get kanaPlay;

  /// No description provided for @voiceTitle.
  ///
  /// In zh, this message translates to:
  /// **'日语音色'**
  String get voiceTitle;

  /// No description provided for @voiceMei.
  ///
  /// In zh, this message translates to:
  /// **'女声 Mei'**
  String get voiceMei;

  /// No description provided for @voiceNitech.
  ///
  /// In zh, this message translates to:
  /// **'男声 NIT'**
  String get voiceNitech;

  /// No description provided for @voiceSaveFailed.
  ///
  /// In zh, this message translates to:
  /// **'无法保存音色，仍使用原来的声音。'**
  String get voiceSaveFailed;

  /// No description provided for @unitKanjiReading.
  ///
  /// In zh, this message translates to:
  /// **'汉字与阅读'**
  String get unitKanjiReading;

  /// No description provided for @unitGrammarVocabulary.
  ///
  /// In zh, this message translates to:
  /// **'语法与词汇'**
  String get unitGrammarVocabulary;

  /// No description provided for @unitPassage.
  ///
  /// In zh, this message translates to:
  /// **'本课短文'**
  String get unitPassage;

  /// No description provided for @unitTranslation.
  ///
  /// In zh, this message translates to:
  /// **'显示中文'**
  String get unitTranslation;

  /// No description provided for @chapterTitle.
  ///
  /// In zh, this message translates to:
  /// **'第 {start}–{end} 课综合复习'**
  String chapterTitle(int start, int end);

  /// No description provided for @chapterBlurb.
  ///
  /// In zh, this message translates to:
  /// **'阅读、听力与语法词汇 · 15 题'**
  String get chapterBlurb;

  /// No description provided for @chapterNote.
  ///
  /// In zh, this message translates to:
  /// **'这是本单元的练习成绩，不会改动已保存的课程或错题进度。'**
  String get chapterNote;

  /// No description provided for @lessonText.
  ///
  /// In zh, this message translates to:
  /// **'课文'**
  String get lessonText;

  /// No description provided for @lessonReadAloud.
  ///
  /// In zh, this message translates to:
  /// **'播放课文'**
  String get lessonReadAloud;

  /// No description provided for @lesson7Title.
  ///
  /// In zh, this message translates to:
  /// **'第 7 课：兴趣爱好'**
  String get lesson7Title;

  /// No description provided for @lesson7Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「が好きです」说出喜欢的事，也能问对方喜欢什么。'**
  String get lesson7Aim;

  /// No description provided for @lesson8Title.
  ///
  /// In zh, this message translates to:
  /// **'第 8 课：昨天做了什么'**
  String get lesson8Title;

  /// No description provided for @lesson8Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「ました」和「ませんでした」说昨天做了和没做的事。'**
  String get lesson8Aim;

  /// No description provided for @lesson9Title.
  ///
  /// In zh, this message translates to:
  /// **'第 9 课：周末邀约'**
  String get lesson9Title;

  /// No description provided for @lesson9Aim.
  ///
  /// In zh, this message translates to:
  /// **'能发出邀请，也能一起商量时间和见面地点。'**
  String get lesson9Aim;

  /// No description provided for @lesson10Title.
  ///
  /// In zh, this message translates to:
  /// **'第 10 课：房间里有什么'**
  String get lesson10Title;

  /// No description provided for @lesson10Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「あります／います」说某处有什么或谁。'**
  String get lesson10Aim;

  /// No description provided for @lesson11Title.
  ///
  /// In zh, this message translates to:
  /// **'第 11 课：一周几次，一次多久'**
  String get lesson11Title;

  /// No description provided for @lesson11Aim.
  ///
  /// In zh, this message translates to:
  /// **'能问一周做几次，并说出每次做多久。'**
  String get lesson11Aim;

  /// No description provided for @lesson12Title.
  ///
  /// In zh, this message translates to:
  /// **'第 12 课：比一比哪种交通方式更合适'**
  String get lesson12Title;

  /// No description provided for @lesson12Aim.
  ///
  /// In zh, this message translates to:
  /// **'能问两种选择哪一个更快，并回答谁比谁快。'**
  String get lesson12Aim;

  /// No description provided for @lesson13Title.
  ///
  /// In zh, this message translates to:
  /// **'第 13 课：出门要去做什么'**
  String get lesson13Title;

  /// No description provided for @lesson13Aim.
  ///
  /// In zh, this message translates to:
  /// **'能说明去哪个地方，以及去那里做什么。'**
  String get lesson13Aim;

  /// No description provided for @lesson14Title.
  ///
  /// In zh, this message translates to:
  /// **'第 14 课：请帮我做一件事'**
  String get lesson14Title;

  /// No description provided for @lesson14Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「〜てください」礼貌请求，并认出常见て形。'**
  String get lesson14Aim;

  /// No description provided for @lesson15Title.
  ///
  /// In zh, this message translates to:
  /// **'第 15 课：可以吗，不可以吗'**
  String get lesson15Title;

  /// No description provided for @lesson15Aim.
  ///
  /// In zh, this message translates to:
  /// **'能询问是否获准做某事，并理解禁止的规则。'**
  String get lesson15Aim;

  /// No description provided for @lesson16Title.
  ///
  /// In zh, this message translates to:
  /// **'第 16 课：现在正在做什么'**
  String get lesson16Title;

  /// No description provided for @lesson16Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「〜ています」描述此刻正在进行的动作。'**
  String get lesson16Aim;

  /// No description provided for @lesson17Title.
  ///
  /// In zh, this message translates to:
  /// **'第 17 课：先做这件，再做那件'**
  String get lesson17Title;

  /// No description provided for @lesson17Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「〜てから」把两件事按先后说清楚。'**
  String get lesson17Aim;

  /// No description provided for @lesson18Title.
  ///
  /// In zh, this message translates to:
  /// **'第 18 课：有没有过这个经历'**
  String get lesson18Title;

  /// No description provided for @lesson18Aim.
  ///
  /// In zh, this message translates to:
  /// **'能问别人去过哪里，并说自己有过或没有某种经历。'**
  String get lesson18Aim;

  /// No description provided for @lesson19Title.
  ///
  /// In zh, this message translates to:
  /// **'第 19 课：下周打算做什么'**
  String get lesson19Title;

  /// No description provided for @lesson19Aim.
  ///
  /// In zh, this message translates to:
  /// **'能说明自己的打算，也能说出决定不做的事。'**
  String get lesson19Aim;

  /// No description provided for @reviewAudioPlay.
  ///
  /// In zh, this message translates to:
  /// **'播放选项'**
  String get reviewAudioPlay;

  /// No description provided for @reviewAudioWords.
  ///
  /// In zh, this message translates to:
  /// **'点读本课词汇'**
  String get reviewAudioWords;

  /// No description provided for @stageTitle.
  ///
  /// In zh, this message translates to:
  /// **'第 {start}–{end} 课阶段复习'**
  String stageTitle(int start, int end);

  /// No description provided for @stageBlurb.
  ///
  /// In zh, this message translates to:
  /// **'每课抽一题，25 题覆盖整个阶段。'**
  String get stageBlurb;

  /// No description provided for @reviewRandomNote.
  ///
  /// In zh, this message translates to:
  /// **'题目随机抽取，分数不影响课程进度。'**
  String get reviewRandomNote;

  /// No description provided for @lesson20Title.
  ///
  /// In zh, this message translates to:
  /// **'第 20 课：和朋友说话'**
  String get lesson20Title;

  /// No description provided for @lesson20Aim.
  ///
  /// In zh, this message translates to:
  /// **'能在日常情景中和朋友说话。'**
  String get lesson20Aim;

  /// No description provided for @lesson21Title.
  ///
  /// In zh, this message translates to:
  /// **'第 21 课：转述一条消息'**
  String get lesson21Title;

  /// No description provided for @lesson21Aim.
  ///
  /// In zh, this message translates to:
  /// **'能在日常情景中转述一条消息。'**
  String get lesson21Aim;

  /// No description provided for @lesson22Title.
  ///
  /// In zh, this message translates to:
  /// **'第 22 课：表达自己的看法'**
  String get lesson22Title;

  /// No description provided for @lesson22Aim.
  ///
  /// In zh, this message translates to:
  /// **'能在日常情景中表达自己的看法。'**
  String get lesson22Aim;

  /// No description provided for @lesson23Title.
  ///
  /// In zh, this message translates to:
  /// **'第 23 课：用短句描述东西'**
  String get lesson23Title;

  /// No description provided for @lesson23Aim.
  ///
  /// In zh, this message translates to:
  /// **'能在日常情景中用短句描述东西。'**
  String get lesson23Aim;

  /// No description provided for @lesson24Title.
  ///
  /// In zh, this message translates to:
  /// **'第 24 课：说清楚什么时候做'**
  String get lesson24Title;

  /// No description provided for @lesson24Aim.
  ///
  /// In zh, this message translates to:
  /// **'能在日常情景中说清楚什么时候做。'**
  String get lesson24Aim;

  /// No description provided for @lesson25Title.
  ///
  /// In zh, this message translates to:
  /// **'第 25 课：读懂自动提示'**
  String get lesson25Title;

  /// No description provided for @lesson25Aim.
  ///
  /// In zh, this message translates to:
  /// **'能在日常情景中读懂自动提示。'**
  String get lesson25Aim;

  /// No description provided for @lesson26Title.
  ///
  /// In zh, this message translates to:
  /// **'第 26 课：说谁帮了谁'**
  String get lesson26Title;

  /// No description provided for @lesson26Aim.
  ///
  /// In zh, this message translates to:
  /// **'能在日常情景中说谁帮了谁。'**
  String get lesson26Aim;

  /// No description provided for @lesson27Title.
  ///
  /// In zh, this message translates to:
  /// **'第 27 课：按天气做计划'**
  String get lesson27Title;

  /// No description provided for @lesson27Aim.
  ///
  /// In zh, this message translates to:
  /// **'能在日常情景中按天气做计划。'**
  String get lesson27Aim;

  /// No description provided for @lesson28Title.
  ///
  /// In zh, this message translates to:
  /// **'第 28 课：说会做的事'**
  String get lesson28Title;

  /// No description provided for @lesson28Aim.
  ///
  /// In zh, this message translates to:
  /// **'能在日常情景中说会做的事。'**
  String get lesson28Aim;

  /// No description provided for @lesson29Title.
  ///
  /// In zh, this message translates to:
  /// **'第 29 课：边做一件事边做另一件事'**
  String get lesson29Title;

  /// No description provided for @lesson29Aim.
  ///
  /// In zh, this message translates to:
  /// **'能在日常情景中边做一件事边做另一件事。'**
  String get lesson29Aim;

  /// No description provided for @lesson30Title.
  ///
  /// In zh, this message translates to:
  /// **'第 30 课：看出事先准备好的状态'**
  String get lesson30Title;

  /// No description provided for @lesson30Aim.
  ///
  /// In zh, this message translates to:
  /// **'能说出物品已经由别人准备好，并区分动作留下的状态。'**
  String get lesson30Aim;

  /// No description provided for @lesson31Title.
  ///
  /// In zh, this message translates to:
  /// **'第 31 课：为接下来的事提前准备'**
  String get lesson31Title;

  /// No description provided for @lesson31Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～ておく」说一件要提前做的准备。'**
  String get lesson31Aim;

  /// No description provided for @lesson32Title.
  ///
  /// In zh, this message translates to:
  /// **'第 32 课：提出试一试'**
  String get lesson32Title;

  /// No description provided for @lesson32Aim.
  ///
  /// In zh, this message translates to:
  /// **'能说自己打算试做某事，也能自然地请别人试一试。'**
  String get lesson32Aim;

  /// No description provided for @lesson33Title.
  ///
  /// In zh, this message translates to:
  /// **'第 33 课：用眼前线索说「看起来」'**
  String get lesson33Title;

  /// No description provided for @lesson33Aim.
  ///
  /// In zh, this message translates to:
  /// **'能根据看到的样子，描述食物或物品给人的印象。'**
  String get lesson33Aim;

  /// No description provided for @lesson34Title.
  ///
  /// In zh, this message translates to:
  /// **'第 34 课：给出具体的建议'**
  String get lesson34Title;

  /// No description provided for @lesson34Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「最好做／最好别做」给朋友一个简短建议。'**
  String get lesson34Aim;

  /// No description provided for @lesson35Title.
  ///
  /// In zh, this message translates to:
  /// **'第 35 课：怎样省电'**
  String get lesson35Title;

  /// No description provided for @lesson35Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～ば」说一个条件。'**
  String get lesson35Aim;

  /// No description provided for @lesson36Title.
  ///
  /// In zh, this message translates to:
  /// **'第 36 课：说说现在会做什么'**
  String get lesson36Title;

  /// No description provided for @lesson36Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～ようになる」描述能力上的变化。'**
  String get lesson36Aim;

  /// No description provided for @lesson37Title.
  ///
  /// In zh, this message translates to:
  /// **'第 37 课：坚持一个小习惯'**
  String get lesson37Title;

  /// No description provided for @lesson37Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～ようにしている」表示一直有意识地做某事。'**
  String get lesson37Aim;

  /// No description provided for @lesson38Title.
  ///
  /// In zh, this message translates to:
  /// **'第 38 课：在展览上受到表扬'**
  String get lesson38Title;

  /// No description provided for @lesson38Aim.
  ///
  /// In zh, this message translates to:
  /// **'用直接被动句从接受动作的人来讲。'**
  String get lesson38Aim;

  /// No description provided for @lesson39Title.
  ///
  /// In zh, this message translates to:
  /// **'第 39 课：为了目标做准备'**
  String get lesson39Title;

  /// No description provided for @lesson39Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～ために」表达主动要实现的目标。'**
  String get lesson39Aim;

  /// No description provided for @lesson40Title.
  ///
  /// In zh, this message translates to:
  /// **'第 40 课：把喜欢做的事说清楚'**
  String get lesson40Title;

  /// No description provided for @lesson40Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「动词＋のが」谈喜欢或不擅长做的事。'**
  String get lesson40Aim;

  /// No description provided for @lesson41Title.
  ///
  /// In zh, this message translates to:
  /// **'第 41 课：趁一段时间做完一件事'**
  String get lesson41Title;

  /// No description provided for @lesson41Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～間に」表示在一段时间内发生或完成另一件事。'**
  String get lesson41Aim;

  /// No description provided for @lesson42Title.
  ///
  /// In zh, this message translates to:
  /// **'第 42 课：把听来的消息转告别人'**
  String get lesson42Title;

  /// No description provided for @lesson42Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用传闻「～そうです」转告消息，并与表示外观判断的「～そうです」区分。'**
  String get lesson42Aim;

  /// No description provided for @lesson43Title.
  ///
  /// In zh, this message translates to:
  /// **'第 43 课：确认一件事是不是这样'**
  String get lesson43Title;

  /// No description provided for @lesson43Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～かどうか」把一个是非问题嵌进句子。'**
  String get lesson43Aim;

  /// No description provided for @lesson44Title.
  ///
  /// In zh, this message translates to:
  /// **'第 44 课：在柜台礼貌地请人帮忙'**
  String get lesson44Title;

  /// No description provided for @lesson44Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～ていただけませんか」对不熟悉的人提出请求。'**
  String get lesson44Aim;

  /// No description provided for @lesson45Title.
  ///
  /// In zh, this message translates to:
  /// **'第 45 课：决定开始新习惯'**
  String get lesson45Title;

  /// No description provided for @lesson45Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～ことにする」说自己的决定。'**
  String get lesson45Aim;

  /// No description provided for @lesson46Title.
  ///
  /// In zh, this message translates to:
  /// **'第 46 课：读懂馆内规定'**
  String get lesson46Title;

  /// No description provided for @lesson46Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～ことになっている」说明已经订好的规矩。'**
  String get lesson46Aim;

  /// No description provided for @lesson47Title.
  ///
  /// In zh, this message translates to:
  /// **'第 47 课：礼貌询问客人的行动'**
  String get lesson47Title;

  /// No description provided for @lesson47Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「お～になる」尊敬地表述对方或第三方的动作。'**
  String get lesson47Aim;

  /// No description provided for @lesson48Title.
  ///
  /// In zh, this message translates to:
  /// **'第 48 课：礼貌地提供帮助'**
  String get lesson48Title;

  /// No description provided for @lesson48Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「お～する」和「ご～する」说自己为对方做的事。'**
  String get lesson48Aim;

  /// No description provided for @lesson49Title.
  ///
  /// In zh, this message translates to:
  /// **'第 49 课：让孩子自己选择'**
  String get lesson49Title;

  /// No description provided for @lesson49Aim.
  ///
  /// In zh, this message translates to:
  /// **'用使役形表示允许，并根据情境区分命令与许可。'**
  String get lesson49Aim;

  /// No description provided for @lesson50Title.
  ///
  /// In zh, this message translates to:
  /// **'第 50 课：礼貌地请对方允许自己做事'**
  String get lesson50Title;

  /// No description provided for @lesson50Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～させていただけませんか」礼貌地请求允许，并听出谁要做这个动作。'**
  String get lesson50Aim;

  /// No description provided for @lesson51Title.
  ///
  /// In zh, this message translates to:
  /// **'第 51 课：根据眼前情况说「看样子不会」'**
  String get lesson51Title;

  /// No description provided for @lesson51Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～そうにない」表达根据眼前情况作出的否定预判。'**
  String get lesson51Aim;

  /// No description provided for @lesson52Title.
  ///
  /// In zh, this message translates to:
  /// **'第 52 课：说一件不小心做了的事'**
  String get lesson52Title;

  /// No description provided for @lesson52Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～てしまった」说明已经发生、让自己懊恼的事情。'**
  String get lesson52Aim;

  /// No description provided for @lesson53Title.
  ///
  /// In zh, this message translates to:
  /// **'第 53 课：趁条件还没变先行动'**
  String get lesson53Title;

  /// No description provided for @lesson53Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～うちに」说明需要把握的时机。'**
  String get lesson53Aim;

  /// No description provided for @lesson54Title.
  ///
  /// In zh, this message translates to:
  /// **'第 54 课：说明自己刚做过某事'**
  String get lesson54Title;

  /// No description provided for @lesson54Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～たばかり」说明自己刚开始或刚完成某事。'**
  String get lesson54Aim;

  /// No description provided for @lesson55Title.
  ///
  /// In zh, this message translates to:
  /// **'第 55 课：根据安排作出判断'**
  String get lesson55Title;

  /// No description provided for @lesson55Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～はず」表示有根据的预期。'**
  String get lesson55Aim;

  /// No description provided for @lesson56Title.
  ///
  /// In zh, this message translates to:
  /// **'第 56 课：说说不太确定的可能'**
  String get lesson56Title;

  /// No description provided for @lesson56Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～かもしれない」保留不确定性。'**
  String get lesson56Aim;

  /// No description provided for @lesson57Title.
  ///
  /// In zh, this message translates to:
  /// **'第 57 课：从线索推断发生了什么'**
  String get lesson57Title;

  /// No description provided for @lesson57Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～ようだ」根据线索作推断。'**
  String get lesson57Aim;

  /// No description provided for @lesson58Title.
  ///
  /// In zh, this message translates to:
  /// **'第 58 课：说明并不是那么回事'**
  String get lesson58Title;

  /// No description provided for @lesson58Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～わけではない」否定过度推断。'**
  String get lesson58Aim;

  /// No description provided for @lesson59Title.
  ///
  /// In zh, this message translates to:
  /// **'第 59 课：说说多亏有谁帮忙'**
  String get lesson59Title;

  /// No description provided for @lesson59Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～おかげで」表达好结果及感谢。'**
  String get lesson59Aim;

  /// No description provided for @lesson60Title.
  ///
  /// In zh, this message translates to:
  /// **'第 60 课：转告别人受托要做的事'**
  String get lesson60Title;

  /// No description provided for @lesson60Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～ように頼む」说明谁被请托做什么。'**
  String get lesson60Aim;

  /// No description provided for @lesson61Title.
  ///
  /// In zh, this message translates to:
  /// **'第 61 课：用「早知道就……」表达后悔'**
  String get lesson61Title;

  /// No description provided for @lesson61Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～ばよかった」表达对过去没做的一件事感到后悔。'**
  String get lesson61Aim;

  /// No description provided for @lesson62Title.
  ///
  /// In zh, this message translates to:
  /// **'第 62 课：用「即使……也……」说明决定'**
  String get lesson62Title;

  /// No description provided for @lesson62Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～ても」表达即使出现某个条件，结果或打算仍不改变。'**
  String get lesson62Aim;

  /// No description provided for @lesson63Title.
  ///
  /// In zh, this message translates to:
  /// **'第 63 课：说清「越……越……」'**
  String get lesson63Title;

  /// No description provided for @lesson63Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～ば～ほど」描述一个程度增加时另一个程度也随之改变。'**
  String get lesson63Aim;

  /// No description provided for @lesson64Title.
  ///
  /// In zh, this message translates to:
  /// **'第 64 课：用「不仅……还……」增加信息'**
  String get lesson64Title;

  /// No description provided for @lesson64Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～だけでなく～も」把两项真实的信息连在一起。'**
  String get lesson64Aim;

  /// No description provided for @lesson65Title.
  ///
  /// In zh, this message translates to:
  /// **'第 65 课：只剩一张票'**
  String get lesson65Title;

  /// No description provided for @lesson65Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～しか…ない」说数量有限。'**
  String get lesson65Aim;

  /// No description provided for @lesson66Title.
  ///
  /// In zh, this message translates to:
  /// **'第 66 课：忙得连午饭都没吃'**
  String get lesson66Title;

  /// No description provided for @lesson66Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～さえ」举一个超出预期的例子。'**
  String get lesson66Aim;

  /// No description provided for @lesson67Title.
  ///
  /// In zh, this message translates to:
  /// **'第 67 课：不同地方有不同做法'**
  String get lesson67Title;

  /// No description provided for @lesson67Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～によって違う」说明差异取决于什么。'**
  String get lesson67Aim;

  /// No description provided for @lesson68Title.
  ///
  /// In zh, this message translates to:
  /// **'第 68 课：和以前比一比'**
  String get lesson68Title;

  /// No description provided for @lesson68Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～に比べて」说清比较的基准。'**
  String get lesson68Aim;

  /// No description provided for @lesson69Title.
  ///
  /// In zh, this message translates to:
  /// **'第 69 课：从当事人的角度看'**
  String get lesson69Title;

  /// No description provided for @lesson69Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～にとって」表达评价立场。'**
  String get lesson69Aim;

  /// No description provided for @lesson70Title.
  ///
  /// In zh, this message translates to:
  /// **'第 70 课：说明谈话的主题'**
  String get lesson70Title;

  /// No description provided for @lesson70Aim.
  ///
  /// In zh, this message translates to:
  /// **'能说明谈话的主题，并在日常对话中选用合适的表达。'**
  String get lesson70Aim;

  /// No description provided for @lesson71Title.
  ///
  /// In zh, this message translates to:
  /// **'第 71 课：说明通过什么经历有了收获'**
  String get lesson71Title;

  /// No description provided for @lesson71Aim.
  ///
  /// In zh, this message translates to:
  /// **'能说明通过什么经历有了收获，并在日常对话中选用合适的表达。'**
  String get lesson71Aim;

  /// No description provided for @lesson72Title.
  ///
  /// In zh, this message translates to:
  /// **'第 72 课：为了达到希望的结果'**
  String get lesson72Title;

  /// No description provided for @lesson72Aim.
  ///
  /// In zh, this message translates to:
  /// **'能为了达到希望的结果，并在日常对话中选用合适的表达。'**
  String get lesson72Aim;

  /// No description provided for @lesson73Title.
  ///
  /// In zh, this message translates to:
  /// **'第 73 课：说明每次都会发生的事'**
  String get lesson73Title;

  /// No description provided for @lesson73Aim.
  ///
  /// In zh, this message translates to:
  /// **'能说明每次都会发生的事，并在日常对话中选用合适的表达。'**
  String get lesson73Aim;

  /// No description provided for @lesson74Title.
  ///
  /// In zh, this message translates to:
  /// **'第 74 课：借办一件事的机会顺便办另一件'**
  String get lesson74Title;

  /// No description provided for @lesson74Aim.
  ///
  /// In zh, this message translates to:
  /// **'能借办一件事的机会顺便办另一件，并在日常对话中选用合适的表达。'**
  String get lesson74Aim;

  /// No description provided for @lesson75Title.
  ///
  /// In zh, this message translates to:
  /// **'第 75 课：正在做某事时突然被打断'**
  String get lesson75Title;

  /// No description provided for @lesson75Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～最中に」强调某事发生时，另一项活动正在进行。'**
  String get lesson75Aim;

  /// No description provided for @lesson76Title.
  ///
  /// In zh, this message translates to:
  /// **'第 76 课：保持原状就做了另一件事'**
  String get lesson76Title;

  /// No description provided for @lesson76Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～まま」表示在一个状态没变的情况下做另一件事。'**
  String get lesson76Aim;

  /// No description provided for @lesson77Title.
  ///
  /// In zh, this message translates to:
  /// **'第 77 课：没有做前一件事就做了后一件事'**
  String get lesson77Title;

  /// No description provided for @lesson77Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～ずに」表示省去了某个动作，并记住「する→せずに」。'**
  String get lesson77Aim;

  /// No description provided for @lesson78Title.
  ///
  /// In zh, this message translates to:
  /// **'第 78 课：说一件有时会发生的事'**
  String get lesson78Title;

  /// No description provided for @lesson78Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用非过去形加「ことがある」描述偶尔发生的事，并与第18课的经历表达区分。'**
  String get lesson78Aim;

  /// No description provided for @lesson79Title.
  ///
  /// In zh, this message translates to:
  /// **'第 79 课：说明正要做某件事'**
  String get lesson79Title;

  /// No description provided for @lesson79Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～ようとする」说明正要或试图做某件事，不误解为事情已经做完。'**
  String get lesson79Aim;

  /// No description provided for @lessonPrevious.
  ///
  /// In zh, this message translates to:
  /// **'上一课'**
  String get lessonPrevious;

  /// No description provided for @lessonNext.
  ///
  /// In zh, this message translates to:
  /// **'下一课'**
  String get lessonNext;

  /// No description provided for @lesson80Title.
  ///
  /// In zh, this message translates to:
  /// **'第 80 课：说明「差一点就……」'**
  String get lesson80Title;

  /// No description provided for @lesson80Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「もう少しで～ところだった」说一件差点发生但最终没发生的事。'**
  String get lesson80Aim;

  /// No description provided for @lesson81Title.
  ///
  /// In zh, this message translates to:
  /// **'第 81 课：说明一个动作刚刚结束'**
  String get lesson81Title;

  /// No description provided for @lesson81Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～たところ」说出就在刚才完成的动作，并和第 54 课区分。'**
  String get lesson81Aim;

  /// No description provided for @lesson82Title.
  ///
  /// In zh, this message translates to:
  /// **'第 82 课：说清「全部做完」'**
  String get lesson82Title;

  /// No description provided for @lesson82Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～きる」表达做到底、全部用完或读完。'**
  String get lesson82Aim;

  /// No description provided for @lesson83Title.
  ///
  /// In zh, this message translates to:
  /// **'第 83 课：说明一种动作开始发生'**
  String get lesson83Title;

  /// No description provided for @lesson83Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～始める」说出动作或变化从何时开始。'**
  String get lesson83Aim;

  /// No description provided for @lesson84Title.
  ///
  /// In zh, this message translates to:
  /// **'第 84 课：说明一件事持续做了多久'**
  String get lesson84Title;

  /// No description provided for @lesson84Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用「～続ける」说明一件事持续做了一段时间。'**
  String get lesson84Aim;

  /// No description provided for @lesson85Title.
  ///
  /// In zh, this message translates to:
  /// **'第 85 课：说明试过后的结果'**
  String get lesson85Title;

  /// No description provided for @lesson85Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～た結果」报告实际观察到的结果。'**
  String get lesson85Aim;

  /// No description provided for @lesson86Title.
  ///
  /// In zh, this message translates to:
  /// **'第 86 课：描述两件事一起变化'**
  String get lesson86Title;

  /// No description provided for @lesson86Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～につれて」说两个相伴的渐进变化。'**
  String get lesson86Aim;

  /// No description provided for @lesson87Title.
  ///
  /// In zh, this message translates to:
  /// **'第 87 课：按固定间隔做记录'**
  String get lesson87Title;

  /// No description provided for @lesson87Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～ごとに」表示每隔多久做一次。'**
  String get lesson87Aim;

  /// No description provided for @lesson88Title.
  ///
  /// In zh, this message translates to:
  /// **'第 88 课：说清截止时间'**
  String get lesson88Title;

  /// No description provided for @lesson88Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～までに」说最迟何时完成。'**
  String get lesson88Aim;

  /// No description provided for @lesson89Title.
  ///
  /// In zh, this message translates to:
  /// **'第 89 课：来得及赶上车吗'**
  String get lesson89Title;

  /// No description provided for @lesson89Aim.
  ///
  /// In zh, this message translates to:
  /// **'用「～に間に合う」说是否能赶上。'**
  String get lesson89Aim;

  /// No description provided for @lesson90Title.
  ///
  /// In zh, this message translates to:
  /// **'第 90 课：在原有项目上再加一项'**
  String get lesson90Title;

  /// No description provided for @lesson90Aim.
  ///
  /// In zh, this message translates to:
  /// **'能在原有项目上再加一项，并在对话中听懂和使用这一表达。'**
  String get lesson90Aim;

  /// No description provided for @lesson91Title.
  ///
  /// In zh, this message translates to:
  /// **'第 91 课：替别人出面办事'**
  String get lesson91Title;

  /// No description provided for @lesson91Aim.
  ///
  /// In zh, this message translates to:
  /// **'能替别人出面办事，并在对话中听懂和使用这一表达。'**
  String get lesson91Aim;

  /// No description provided for @lesson92Title.
  ///
  /// In zh, this message translates to:
  /// **'第 92 课：用另一种东西替代'**
  String get lesson92Title;

  /// No description provided for @lesson92Aim.
  ///
  /// In zh, this message translates to:
  /// **'能用另一种东西替代，并在对话中听懂和使用这一表达。'**
  String get lesson92Aim;

  /// No description provided for @lesson93Title.
  ///
  /// In zh, this message translates to:
  /// **'第 93 课：沿着路线或按指引行动'**
  String get lesson93Title;

  /// No description provided for @lesson93Aim.
  ///
  /// In zh, this message translates to:
  /// **'能沿着路线或按指引行动，并在对话中听懂和使用这一表达。'**
  String get lesson93Aim;

  /// No description provided for @lesson94Title.
  ///
  /// In zh, this message translates to:
  /// **'第 94 课：说明主要关注的范围'**
  String get lesson94Title;

  /// No description provided for @lesson94Aim.
  ///
  /// In zh, this message translates to:
  /// **'能说明主要关注的范围，并在对话中听懂和使用这一表达。'**
  String get lesson94Aim;

  /// No description provided for @lesson95Title.
  ///
  /// In zh, this message translates to:
  /// **'第 95 课：说明资料涉及什么'**
  String get lesson95Title;

  /// No description provided for @lesson95Aim.
  ///
  /// In zh, this message translates to:
  /// **'能在实际场景中说明资料涉及什么。'**
  String get lesson95Aim;

  /// No description provided for @lesson96Title.
  ///
  /// In zh, this message translates to:
  /// **'第 96 课：介绍某个名字'**
  String get lesson96Title;

  /// No description provided for @lesson96Aim.
  ///
  /// In zh, this message translates to:
  /// **'能在实际场景中介绍某个名字。'**
  String get lesson96Aim;

  /// No description provided for @lesson97Title.
  ///
  /// In zh, this message translates to:
  /// **'第 97 课：转述信息时交代来源'**
  String get lesson97Title;

  /// No description provided for @lesson97Aim.
  ///
  /// In zh, this message translates to:
  /// **'能在实际场景中转述信息时交代来源。'**
  String get lesson97Aim;

  /// No description provided for @lesson98Title.
  ///
  /// In zh, this message translates to:
  /// **'第 98 课：说明判断或行动的依据'**
  String get lesson98Title;

  /// No description provided for @lesson98Aim.
  ///
  /// In zh, this message translates to:
  /// **'能在实际场景中说明判断或行动的依据。'**
  String get lesson98Aim;

  /// No description provided for @lesson99Title.
  ///
  /// In zh, this message translates to:
  /// **'第 99 课：说明从哪件事开始改变'**
  String get lesson99Title;

  /// No description provided for @lesson99Aim.
  ///
  /// In zh, this message translates to:
  /// **'能在实际场景中说明从哪件事开始改变。'**
  String get lesson99Aim;

  /// No description provided for @lesson100Title.
  ///
  /// In zh, this message translates to:
  /// **'第 100 课：回顾进步并确定下一步'**
  String get lesson100Title;

  /// No description provided for @lesson100Aim.
  ///
  /// In zh, this message translates to:
  /// **'能在实际场景中回顾进步并确定下一步。'**
  String get lesson100Aim;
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
      <String>['zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hans':
            return AppLocalizationsZhHans();
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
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
