// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get homeBackupDetail => '导出或恢复本机学习进度。';

  @override
  String get homeReviewDetail => '重做已到复习时间的错题；不是每五课或每二十五课的复习。';

  @override
  String get homeToolsHeading => '复习与进度';

  @override
  String get homeReferenceDetail => '查入门单词和句型，也能做单词听辨。';

  @override
  String get homeReferenceTitle => '词汇语法速查';

  @override
  String get homeReadingDetail => '读独立短文，查看假名和释义，完成理解题。';

  @override
  String get homeReadingTitle => '短文阅读练习';

  @override
  String get homeDialogueDetail => '自由选场景，练听懂、跟读或回应，不限当前课。';

  @override
  String get homeDialogueTitle => '情境会话练习';

  @override
  String get homeKanaDetail => '查平假名、片假名，听发音并做认读测验。';

  @override
  String get homePracticeDescription => '不用先选课。这里是独立练习；课内的同类入口只学习本课内容。';

  @override
  String get homePracticeHeading => '专项练习';

  @override
  String homeLessonCount(int count) {
    return '$count 课原创日语课程';
  }

  @override
  String get breadcrumbCourses => '课程目录';

  @override
  String get breadcrumbLesson => '返回本课';

  @override
  String get appTitle => '日语学习';

  @override
  String get homeTitle => '首页';

  @override
  String get homeHeadline => '有条理地学日语';

  @override
  String get homeIntro => '从课程目录按课学习。每一课都围绕自己的课文，配有汉字与阅读、听力与会话、语法与词汇和练一练。';

  @override
  String get browseCourses => '浏览课程';

  @override
  String get coursesTitle => '课程';

  @override
  String get coursesIntro => '这是规划中的学习路径。课程内容尚未导入，目前不能开始学习。';

  @override
  String get beginnerOne => '初级 I';

  @override
  String get beginnerTwo => '初级 II';

  @override
  String get intermediate => '中级';

  @override
  String get notAvailable => '内容尚未导入';

  @override
  String get language => '界面语言';

  @override
  String get notFound => '找不到此页面';

  @override
  String get returnHome => '返回首页';

  @override
  String get catalogLoading => '正在读取课程…';

  @override
  String get catalogEmpty => '还没有导入课程。';

  @override
  String get catalogStorageUnavailable => '本地存储不可用，无法读取课程。';

  @override
  String get catalogReadError => '无法读取本地课程。';

  @override
  String get catalogRetry => '重试';

  @override
  String get catalogCompleted => '已完成';

  @override
  String get catalogNotCompleted => '未完成';

  @override
  String get introTitle => '第 1 课：自我介绍';

  @override
  String get introCourse => '原创日语入门';

  @override
  String get introLevel => '初学者';

  @override
  String get introAim => '用三句话介绍自己';

  @override
  String get introExercise => '练一练';

  @override
  String get introDirections => '每题选一个答案，三题答对后保存完成记录。';

  @override
  String get introCorrect => '答对了。';

  @override
  String get introTryAgain => '再试一次。';

  @override
  String get introCheck => '检查答案';

  @override
  String get introSaving => '正在保存…';

  @override
  String get introSaved => '已完成，进度已保存。';

  @override
  String get introSaveFailed => '进度没有保存，请再点一次「检查答案」。';

  @override
  String get lesson2Title => '第 2 课：这是什么？';

  @override
  String get lesson2Aim => '目标：用日语询问并介绍身边的物品';

  @override
  String get lesson3Title => '第 3 课：点饮料与结账';

  @override
  String get lesson3Aim => '目标：礼貌地点饮料和请店员结账';

  @override
  String get reviewTitle => '今日复习';

  @override
  String get reviewEmpty => '暂时没有到期的题。做完练习后，答错的题现在就能重练；答对的题按计划复习。';

  @override
  String get reviewAgain => '重新练习';

  @override
  String get reviewNext => '继续复习';

  @override
  String get reviewRetryLater => '这道题会留在待复习列表。';

  @override
  String get reviewDue => '到期题目';

  @override
  String get reviewSaveError => '没有保存这次复习，请重试。';

  @override
  String get reviewAdded => '错题已加入今日复习。';

  @override
  String get studyOffline => '学习记录只保存在当前设备和浏览器。';

  @override
  String get kanaTitle => '五十音';

  @override
  String get kanaDescription => '46 个基础假名。先选平假名或片假名，再查表或答题。';

  @override
  String get kanaHiragana => '平假名';

  @override
  String get kanaKatakana => '片假名';

  @override
  String get kanaAll => '全部行';

  @override
  String get kanaGuessReading => '看假名选读音';

  @override
  String get kanaGuessCharacter => '看读音选假名';

  @override
  String get kanaWoNote => 'を／ヲ 写作 wo；现代日语用作助词时读 o。';

  @override
  String get kanaScore => '本次成绩';

  @override
  String get kanaSessionNote => '这里的分数只统计本次练习。';

  @override
  String get kanaBackToChart => '回到假名表';

  @override
  String get kanaCorrection => '正确答案：';

  @override
  String get kanaNext => '下一题';

  @override
  String get referenceTitle => '词汇与语法';

  @override
  String get referenceWords => '词汇';

  @override
  String get referenceGrammar => '语法';

  @override
  String get referencePractice => '小测';

  @override
  String get referenceSearch => '搜汉字、假名、罗马字或中文';

  @override
  String get referenceNoResults => '没找到匹配词汇。';

  @override
  String get dialogueTitle => '听力与会话';

  @override
  String get dialogueListen => '听力';

  @override
  String get dialogueShadow => '跟读';

  @override
  String get dialogueReply => '情境应答';

  @override
  String get dialogueShadowHelp => '先听一遍，再跟读。听不清就用慢速，也可以对照原句。';

  @override
  String get dialogueNormal => '正常语速';

  @override
  String get dialogueSlow => '慢速播放';

  @override
  String get dialogueStop => '停止播放';

  @override
  String get dialoguePlaying => '正在播放日语。';

  @override
  String get dialogueUnavailable => '这台设备没有可用的本地日语语音。你可以显示原句，继续做文字练习。';

  @override
  String get dialogueAudioError => '这次没能播放。请重试，或显示原句。';

  @override
  String get dialogueReveal => '显示原句';

  @override
  String get dialogueHide => '隐藏原句';

  @override
  String get dialogueNoScore => '跟读不录音，也不评发音。';

  @override
  String get dialoguePrevious => '上一句';

  @override
  String get dialogueNext => '下一句';

  @override
  String get dialogueBundledNotice => '内置合成日语，可离线播放。不录音或评分。';

  @override
  String get dialogueLocalNotice => '只使用设备上的日语语音，不联网合成。';

  @override
  String get readingTitle => '汉字与阅读';

  @override
  String get readingStudy => '分级阅读';

  @override
  String get readingTest => '入门测验';

  @override
  String get readingTestNote => '六题练习只检查这三篇内容，不代表 JLPT 等级。';

  @override
  String get readingHints => '显示假名与释义';

  @override
  String get readingReady => '这组阅读表现不错，试试不看提示复读。';

  @override
  String get readingReview => '建议先查假名和词义，再重做测验。';

  @override
  String get backupTitle => '进度备份';

  @override
  String get backupIntro => '只在本机导出课程完成和复习进度。不包括本次小测分数。恢复时只新增，不覆盖已有记录。';

  @override
  String get backupExport => '生成 JSON 备份';

  @override
  String get backupCopy => '复制 JSON';

  @override
  String get backupDownload => '下载 JSON';

  @override
  String get backupCopied => '已复制 JSON。';

  @override
  String get backupPaste => '粘贴备份文件里的 JSON';

  @override
  String get backupValidate => '检查备份';

  @override
  String get backupInvalid => '不支持此备份或内容无效，没有导入。';

  @override
  String get backupPreview => '备份包含';

  @override
  String get backupCompleted => '已完成课程';

  @override
  String get backupReviews => '复习记录';

  @override
  String get backupRestore => '确认补充恢复';

  @override
  String get backupAdded => '实际新增';

  @override
  String get backupFailed => '操作未完成，请重试。';

  @override
  String get backupOpen => '选择 JSON 备份文件';

  @override
  String get lesson4Title => '第 4 课：时间与日常';

  @override
  String get lesson4Aim => '能问别人几点起床，也能说出自己的时间。';

  @override
  String get lesson5Title => '第 5 课：出行与地点';

  @override
  String get lesson5Aim => '能问车站在哪，也能说乘什么车、在哪儿见人。';

  @override
  String get lesson6Title => '第 6 课：购物与数量';

  @override
  String get lesson6Aim => '能问单价，并在商店里说清楚要买几个。';

  @override
  String get lessonListenPractice => '练这一课的听力与跟读';

  @override
  String get wordListeningTitle => '听音选词';

  @override
  String get wordListen => '播放单词';

  @override
  String get wordListeningDirections => '先听完发音，再选你听到的词。可重播或慢放。不录音，也不评你的发音。';

  @override
  String get kanaTapHelp => '点任一假名就能听发音。';

  @override
  String get kanaPlay => '播放假名';

  @override
  String get voiceTitle => '日语音色';

  @override
  String get voiceMei => '女声 Mei';

  @override
  String get voiceNitech => '男声 NIT';

  @override
  String get voiceSaveFailed => '无法保存音色，仍使用原来的声音。';

  @override
  String get unitKanjiReading => '汉字与阅读';

  @override
  String get unitGrammarVocabulary => '语法与词汇';

  @override
  String get unitPassage => '本课短文';

  @override
  String get unitTranslation => '显示中文';

  @override
  String chapterTitle(int start, int end) {
    return '第 $start–$end 课综合复习';
  }

  @override
  String get chapterBlurb => '阅读、听力与语法词汇 · 15 题';

  @override
  String get chapterNote => '这是本单元的练习成绩，不会改动已保存的课程或错题进度。';

  @override
  String get lessonText => '课文';

  @override
  String get lessonReadAloud => '播放课文';

  @override
  String get lesson7Title => '第 7 课：兴趣爱好';

  @override
  String get lesson7Aim => '能用「が好きです」说出喜欢的事，也能问对方喜欢什么。';

  @override
  String get lesson8Title => '第 8 课：昨天做了什么';

  @override
  String get lesson8Aim => '能用「ました」和「ませんでした」说昨天做了和没做的事。';

  @override
  String get lesson9Title => '第 9 课：周末邀约';

  @override
  String get lesson9Aim => '能发出邀请，也能一起商量时间和见面地点。';

  @override
  String get lesson10Title => '第 10 课：房间里有什么';

  @override
  String get lesson10Aim => '能用「あります／います」说某处有什么或谁。';

  @override
  String get lesson11Title => '第 11 课：一周几次，一次多久';

  @override
  String get lesson11Aim => '能问一周做几次，并说出每次做多久。';

  @override
  String get lesson12Title => '第 12 课：比一比哪种交通方式更合适';

  @override
  String get lesson12Aim => '能问两种选择哪一个更快，并回答谁比谁快。';

  @override
  String get lesson13Title => '第 13 课：出门要去做什么';

  @override
  String get lesson13Aim => '能说明去哪个地方，以及去那里做什么。';

  @override
  String get lesson14Title => '第 14 课：请帮我做一件事';

  @override
  String get lesson14Aim => '能用「〜てください」礼貌请求，并认出常见て形。';

  @override
  String get lesson15Title => '第 15 课：可以吗，不可以吗';

  @override
  String get lesson15Aim => '能询问是否获准做某事，并理解禁止的规则。';

  @override
  String get lesson16Title => '第 16 课：现在正在做什么';

  @override
  String get lesson16Aim => '能用「〜ています」描述此刻正在进行的动作。';

  @override
  String get lesson17Title => '第 17 课：先做这件，再做那件';

  @override
  String get lesson17Aim => '能用「〜てから」把两件事按先后说清楚。';

  @override
  String get lesson18Title => '第 18 课：有没有过这个经历';

  @override
  String get lesson18Aim => '能问别人去过哪里，并说自己有过或没有某种经历。';

  @override
  String get lesson19Title => '第 19 课：下周打算做什么';

  @override
  String get lesson19Aim => '能说明自己的打算，也能说出决定不做的事。';

  @override
  String get reviewAudioPlay => '播放选项';

  @override
  String get reviewAudioWords => '点读本课词汇';

  @override
  String stageTitle(int start, int end) {
    return '第 $start–$end 课阶段复习';
  }

  @override
  String get stageBlurb => '每课抽一题，25 题覆盖整个阶段。';

  @override
  String get reviewRandomNote => '题目随机抽取，分数不影响课程进度。';

  @override
  String get lesson20Title => '第 20 课：和朋友说话';

  @override
  String get lesson20Aim => '能在日常情景中和朋友说话。';

  @override
  String get lesson21Title => '第 21 课：转述一条消息';

  @override
  String get lesson21Aim => '能在日常情景中转述一条消息。';

  @override
  String get lesson22Title => '第 22 课：表达自己的看法';

  @override
  String get lesson22Aim => '能在日常情景中表达自己的看法。';

  @override
  String get lesson23Title => '第 23 课：用短句描述东西';

  @override
  String get lesson23Aim => '能在日常情景中用短句描述东西。';

  @override
  String get lesson24Title => '第 24 课：说清楚什么时候做';

  @override
  String get lesson24Aim => '能在日常情景中说清楚什么时候做。';

  @override
  String get lesson25Title => '第 25 课：读懂自动提示';

  @override
  String get lesson25Aim => '能在日常情景中读懂自动提示。';

  @override
  String get lesson26Title => '第 26 课：说谁帮了谁';

  @override
  String get lesson26Aim => '能在日常情景中说谁帮了谁。';

  @override
  String get lesson27Title => '第 27 课：按天气做计划';

  @override
  String get lesson27Aim => '能在日常情景中按天气做计划。';

  @override
  String get lesson28Title => '第 28 课：说会做的事';

  @override
  String get lesson28Aim => '能在日常情景中说会做的事。';

  @override
  String get lesson29Title => '第 29 课：边做一件事边做另一件事';

  @override
  String get lesson29Aim => '能在日常情景中边做一件事边做另一件事。';

  @override
  String get lesson30Title => '第 30 课：看出事先准备好的状态';

  @override
  String get lesson30Aim => '能说出物品已经由别人准备好，并区分动作留下的状态。';

  @override
  String get lesson31Title => '第 31 课：为接下来的事提前准备';

  @override
  String get lesson31Aim => '能用「～ておく」说一件要提前做的准备。';

  @override
  String get lesson32Title => '第 32 课：提出试一试';

  @override
  String get lesson32Aim => '能说自己打算试做某事，也能自然地请别人试一试。';

  @override
  String get lesson33Title => '第 33 课：用眼前线索说「看起来」';

  @override
  String get lesson33Aim => '能根据看到的样子，描述食物或物品给人的印象。';

  @override
  String get lesson34Title => '第 34 课：给出具体的建议';

  @override
  String get lesson34Aim => '能用「最好做／最好别做」给朋友一个简短建议。';

  @override
  String get lesson35Title => '第 35 课：怎样省电';

  @override
  String get lesson35Aim => '用「～ば」说一个条件。';

  @override
  String get lesson36Title => '第 36 课：说说现在会做什么';

  @override
  String get lesson36Aim => '用「～ようになる」描述能力上的变化。';

  @override
  String get lesson37Title => '第 37 课：坚持一个小习惯';

  @override
  String get lesson37Aim => '用「～ようにしている」表示一直有意识地做某事。';

  @override
  String get lesson38Title => '第 38 课：在展览上受到表扬';

  @override
  String get lesson38Aim => '用直接被动句从接受动作的人来讲。';

  @override
  String get lesson39Title => '第 39 课：为了目标做准备';

  @override
  String get lesson39Aim => '用「～ために」表达主动要实现的目标。';

  @override
  String get lesson40Title => '第 40 课：把喜欢做的事说清楚';

  @override
  String get lesson40Aim => '能用「动词＋のが」谈喜欢或不擅长做的事。';

  @override
  String get lesson41Title => '第 41 课：趁一段时间做完一件事';

  @override
  String get lesson41Aim => '能用「～間に」表示在一段时间内发生或完成另一件事。';

  @override
  String get lesson42Title => '第 42 课：把听来的消息转告别人';

  @override
  String get lesson42Aim => '能用传闻「～そうです」转告消息，并与表示外观判断的「～そうです」区分。';

  @override
  String get lesson43Title => '第 43 课：确认一件事是不是这样';

  @override
  String get lesson43Aim => '能用「～かどうか」把一个是非问题嵌进句子。';

  @override
  String get lesson44Title => '第 44 课：在柜台礼貌地请人帮忙';

  @override
  String get lesson44Aim => '能用「～ていただけませんか」对不熟悉的人提出请求。';

  @override
  String get lesson45Title => '第 45 课：决定开始新习惯';

  @override
  String get lesson45Aim => '用「～ことにする」说自己的决定。';

  @override
  String get lesson46Title => '第 46 课：读懂馆内规定';

  @override
  String get lesson46Aim => '用「～ことになっている」说明已经订好的规矩。';

  @override
  String get lesson47Title => '第 47 课：礼貌询问客人的行动';

  @override
  String get lesson47Aim => '用「お～になる」尊敬地表述对方或第三方的动作。';

  @override
  String get lesson48Title => '第 48 课：礼貌地提供帮助';

  @override
  String get lesson48Aim => '用「お～する」和「ご～する」说自己为对方做的事。';

  @override
  String get lesson49Title => '第 49 课：让孩子自己选择';

  @override
  String get lesson49Aim => '用使役形表示允许，并根据情境区分命令与许可。';

  @override
  String get lesson50Title => '第 50 课：礼貌地请对方允许自己做事';

  @override
  String get lesson50Aim => '能用「～させていただけませんか」礼貌地请求允许，并听出谁要做这个动作。';

  @override
  String get lesson51Title => '第 51 课：根据眼前情况说「看样子不会」';

  @override
  String get lesson51Aim => '能用「～そうにない」表达根据眼前情况作出的否定预判。';

  @override
  String get lesson52Title => '第 52 课：说一件不小心做了的事';

  @override
  String get lesson52Aim => '能用「～てしまった」说明已经发生、让自己懊恼的事情。';

  @override
  String get lesson53Title => '第 53 课：趁条件还没变先行动';

  @override
  String get lesson53Aim => '能用「～うちに」说明需要把握的时机。';

  @override
  String get lesson54Title => '第 54 课：说明自己刚做过某事';

  @override
  String get lesson54Aim => '能用「～たばかり」说明自己刚开始或刚完成某事。';

  @override
  String get lesson55Title => '第 55 课：根据安排作出判断';

  @override
  String get lesson55Aim => '用「～はず」表示有根据的预期。';

  @override
  String get lesson56Title => '第 56 课：说说不太确定的可能';

  @override
  String get lesson56Aim => '用「～かもしれない」保留不确定性。';

  @override
  String get lesson57Title => '第 57 课：从线索推断发生了什么';

  @override
  String get lesson57Aim => '用「～ようだ」根据线索作推断。';

  @override
  String get lesson58Title => '第 58 课：说明并不是那么回事';

  @override
  String get lesson58Aim => '用「～わけではない」否定过度推断。';

  @override
  String get lesson59Title => '第 59 课：说说多亏有谁帮忙';

  @override
  String get lesson59Aim => '用「～おかげで」表达好结果及感谢。';

  @override
  String get lesson60Title => '第 60 课：转告别人受托要做的事';

  @override
  String get lesson60Aim => '能用「～ように頼む」说明谁被请托做什么。';

  @override
  String get lesson61Title => '第 61 课：用「早知道就……」表达后悔';

  @override
  String get lesson61Aim => '能用「～ばよかった」表达对过去没做的一件事感到后悔。';

  @override
  String get lesson62Title => '第 62 课：用「即使……也……」说明决定';

  @override
  String get lesson62Aim => '能用「～ても」表达即使出现某个条件，结果或打算仍不改变。';

  @override
  String get lesson63Title => '第 63 课：说清「越……越……」';

  @override
  String get lesson63Aim => '能用「～ば～ほど」描述一个程度增加时另一个程度也随之改变。';

  @override
  String get lesson64Title => '第 64 课：用「不仅……还……」增加信息';

  @override
  String get lesson64Aim => '能用「～だけでなく～も」把两项真实的信息连在一起。';

  @override
  String get lesson65Title => '第 65 课：只剩一张票';

  @override
  String get lesson65Aim => '用「～しか…ない」说数量有限。';

  @override
  String get lesson66Title => '第 66 课：忙得连午饭都没吃';

  @override
  String get lesson66Aim => '用「～さえ」举一个超出预期的例子。';

  @override
  String get lesson67Title => '第 67 课：不同地方有不同做法';

  @override
  String get lesson67Aim => '用「～によって違う」说明差异取决于什么。';

  @override
  String get lesson68Title => '第 68 课：和以前比一比';

  @override
  String get lesson68Aim => '用「～に比べて」说清比较的基准。';

  @override
  String get lesson69Title => '第 69 课：从当事人的角度看';

  @override
  String get lesson69Aim => '用「～にとって」表达评价立场。';

  @override
  String get lesson70Title => '第 70 课：说明谈话的主题';

  @override
  String get lesson70Aim => '能说明谈话的主题，并在日常对话中选用合适的表达。';

  @override
  String get lesson71Title => '第 71 课：说明通过什么经历有了收获';

  @override
  String get lesson71Aim => '能说明通过什么经历有了收获，并在日常对话中选用合适的表达。';

  @override
  String get lesson72Title => '第 72 课：为了达到希望的结果';

  @override
  String get lesson72Aim => '能为了达到希望的结果，并在日常对话中选用合适的表达。';

  @override
  String get lesson73Title => '第 73 课：说明每次都会发生的事';

  @override
  String get lesson73Aim => '能说明每次都会发生的事，并在日常对话中选用合适的表达。';

  @override
  String get lesson74Title => '第 74 课：借办一件事的机会顺便办另一件';

  @override
  String get lesson74Aim => '能借办一件事的机会顺便办另一件，并在日常对话中选用合适的表达。';

  @override
  String get lesson75Title => '第 75 课：正在做某事时突然被打断';

  @override
  String get lesson75Aim => '能用「～最中に」强调某事发生时，另一项活动正在进行。';

  @override
  String get lesson76Title => '第 76 课：保持原状就做了另一件事';

  @override
  String get lesson76Aim => '能用「～まま」表示在一个状态没变的情况下做另一件事。';

  @override
  String get lesson77Title => '第 77 课：没有做前一件事就做了后一件事';

  @override
  String get lesson77Aim => '能用「～ずに」表示省去了某个动作，并记住「する→せずに」。';

  @override
  String get lesson78Title => '第 78 课：说一件有时会发生的事';

  @override
  String get lesson78Aim => '能用非过去形加「ことがある」描述偶尔发生的事，并与第18课的经历表达区分。';

  @override
  String get lesson79Title => '第 79 课：说明正要做某件事';

  @override
  String get lesson79Aim => '能用「～ようとする」说明正要或试图做某件事，不误解为事情已经做完。';

  @override
  String get lessonPrevious => '上一课';

  @override
  String get lessonNext => '下一课';

  @override
  String get lesson80Title => '第 80 课：说明「差一点就……」';

  @override
  String get lesson80Aim => '能用「もう少しで～ところだった」说一件差点发生但最终没发生的事。';

  @override
  String get lesson81Title => '第 81 课：说明一个动作刚刚结束';

  @override
  String get lesson81Aim => '能用「～たところ」说出就在刚才完成的动作，并和第 54 课区分。';

  @override
  String get lesson82Title => '第 82 课：说清「全部做完」';

  @override
  String get lesson82Aim => '能用「～きる」表达做到底、全部用完或读完。';

  @override
  String get lesson83Title => '第 83 课：说明一种动作开始发生';

  @override
  String get lesson83Aim => '能用「～始める」说出动作或变化从何时开始。';

  @override
  String get lesson84Title => '第 84 课：说明一件事持续做了多久';

  @override
  String get lesson84Aim => '能用「～続ける」说明一件事持续做了一段时间。';

  @override
  String get lesson85Title => '第 85 课：说明试过后的结果';

  @override
  String get lesson85Aim => '用「～た結果」报告实际观察到的结果。';

  @override
  String get lesson86Title => '第 86 课：描述两件事一起变化';

  @override
  String get lesson86Aim => '用「～につれて」说两个相伴的渐进变化。';

  @override
  String get lesson87Title => '第 87 课：按固定间隔做记录';

  @override
  String get lesson87Aim => '用「～ごとに」表示每隔多久做一次。';

  @override
  String get lesson88Title => '第 88 课：说清截止时间';

  @override
  String get lesson88Aim => '用「～までに」说最迟何时完成。';

  @override
  String get lesson89Title => '第 89 课：来得及赶上车吗';

  @override
  String get lesson89Aim => '用「～に間に合う」说是否能赶上。';

  @override
  String get lesson90Title => '第 90 课：在原有项目上再加一项';

  @override
  String get lesson90Aim => '能在原有项目上再加一项，并在对话中听懂和使用这一表达。';

  @override
  String get lesson91Title => '第 91 课：替别人出面办事';

  @override
  String get lesson91Aim => '能替别人出面办事，并在对话中听懂和使用这一表达。';

  @override
  String get lesson92Title => '第 92 课：用另一种东西替代';

  @override
  String get lesson92Aim => '能用另一种东西替代，并在对话中听懂和使用这一表达。';

  @override
  String get lesson93Title => '第 93 课：沿着路线或按指引行动';

  @override
  String get lesson93Aim => '能沿着路线或按指引行动，并在对话中听懂和使用这一表达。';

  @override
  String get lesson94Title => '第 94 课：说明主要关注的范围';

  @override
  String get lesson94Aim => '能说明主要关注的范围，并在对话中听懂和使用这一表达。';

  @override
  String get lesson95Title => '第 95 课：说明资料涉及什么';

  @override
  String get lesson95Aim => '能在实际场景中说明资料涉及什么。';

  @override
  String get lesson96Title => '第 96 课：介绍某个名字';

  @override
  String get lesson96Aim => '能在实际场景中介绍某个名字。';

  @override
  String get lesson97Title => '第 97 课：转述信息时交代来源';

  @override
  String get lesson97Aim => '能在实际场景中转述信息时交代来源。';

  @override
  String get lesson98Title => '第 98 课：说明判断或行动的依据';

  @override
  String get lesson98Aim => '能在实际场景中说明判断或行动的依据。';

  @override
  String get lesson99Title => '第 99 课：说明从哪件事开始改变';

  @override
  String get lesson99Aim => '能在实际场景中说明从哪件事开始改变。';

  @override
  String get lesson100Title => '第 100 课：回顾进步并确定下一步';

  @override
  String get lesson100Aim => '能在实际场景中回顾进步并确定下一步。';
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');

  @override
  String get lesson2Title => '第 2 课：这是什么？';

  @override
  String get lesson2Aim => '目标：用日语询问并介绍身边的物品';

  @override
  String get lesson3Title => '第 3 课：点饮料与结账';

  @override
  String get lesson3Aim => '目标：礼貌地点饮料和请店员结账';

  @override
  String get reviewTitle => '今日复习';

  @override
  String get reviewEmpty => '暂时没有到期的题。做完练习后，答错的题现在就能重练；答对的题按计划复习。';

  @override
  String get reviewAgain => '重新练习';

  @override
  String get reviewNext => '继续复习';

  @override
  String get reviewRetryLater => '这道题会留在待复习列表。';

  @override
  String get reviewDue => '到期题目';

  @override
  String get reviewSaveError => '没有保存这次复习，请重试。';

  @override
  String get reviewAdded => '错题已加入今日复习。';

  @override
  String get studyOffline => '学习记录只保存在当前设备和浏览器。';

  @override
  String get kanaTitle => '五十音';

  @override
  String get kanaDescription => '46 个基础假名。先选平假名或片假名，再查表或答题。';

  @override
  String get kanaHiragana => '平假名';

  @override
  String get kanaKatakana => '片假名';

  @override
  String get kanaAll => '全部行';

  @override
  String get kanaGuessReading => '看假名选读音';

  @override
  String get kanaGuessCharacter => '看读音选假名';

  @override
  String get kanaWoNote => 'を／ヲ 写作 wo；现代日语用作助词时读 o。';

  @override
  String get kanaScore => '本次成绩';

  @override
  String get kanaSessionNote => '这里的分数只统计本次练习。';

  @override
  String get kanaBackToChart => '回到假名表';

  @override
  String get kanaCorrection => '正确答案：';

  @override
  String get kanaNext => '下一题';

  @override
  String get referenceTitle => '词汇与语法';

  @override
  String get referenceWords => '词汇';

  @override
  String get referenceGrammar => '语法';

  @override
  String get referencePractice => '小测';

  @override
  String get referenceSearch => '搜汉字、假名、罗马字或中文';

  @override
  String get referenceNoResults => '没找到匹配词汇。';

  @override
  String get dialogueTitle => '听力与会话';

  @override
  String get dialogueListen => '听力';

  @override
  String get dialogueShadow => '跟读';

  @override
  String get dialogueReply => '情境应答';

  @override
  String get dialogueShadowHelp => '先听一遍，再跟读。听不清就用慢速，也可以对照原句。';

  @override
  String get dialogueNormal => '正常语速';

  @override
  String get dialogueSlow => '慢速播放';

  @override
  String get dialogueStop => '停止播放';

  @override
  String get dialoguePlaying => '正在播放日语。';

  @override
  String get dialogueUnavailable => '这台设备没有可用的本地日语语音。你可以显示原句，继续做文字练习。';

  @override
  String get dialogueAudioError => '这次没能播放。请重试，或显示原句。';

  @override
  String get dialogueReveal => '显示原句';

  @override
  String get dialogueHide => '隐藏原句';

  @override
  String get dialogueNoScore => '跟读不录音，也不评发音。';

  @override
  String get dialoguePrevious => '上一句';

  @override
  String get dialogueNext => '下一句';

  @override
  String get dialogueBundledNotice => '内置合成日语，可离线播放。不录音或评分。';

  @override
  String get dialogueLocalNotice => '只使用设备上的日语语音，不联网合成。';

  @override
  String get readingTitle => '汉字与阅读';

  @override
  String get readingStudy => '分级阅读';

  @override
  String get readingTest => '入门测验';

  @override
  String get readingTestNote => '六题练习只检查这三篇内容，不代表 JLPT 等级。';

  @override
  String get readingHints => '显示假名与释义';

  @override
  String get readingReady => '这组阅读表现不错，试试不看提示复读。';

  @override
  String get readingReview => '建议先查假名和词义，再重做测验。';

  @override
  String get backupTitle => '进度备份';

  @override
  String get backupIntro => '只在本机导出课程完成和复习进度。不包括本次小测分数。恢复时只新增，不覆盖已有记录。';

  @override
  String get backupExport => '生成 JSON 备份';

  @override
  String get backupCopy => '复制 JSON';

  @override
  String get backupDownload => '下载 JSON';

  @override
  String get backupCopied => '已复制 JSON。';

  @override
  String get backupPaste => '粘贴备份文件里的 JSON';

  @override
  String get backupValidate => '检查备份';

  @override
  String get backupInvalid => '不支持此备份或内容无效，没有导入。';

  @override
  String get backupPreview => '备份包含';

  @override
  String get backupCompleted => '已完成课程';

  @override
  String get backupReviews => '复习记录';

  @override
  String get backupRestore => '确认补充恢复';

  @override
  String get backupAdded => '实际新增';

  @override
  String get backupFailed => '操作未完成，请重试。';

  @override
  String get backupOpen => '选择 JSON 备份文件';

  @override
  String get lesson4Title => '第 4 课：时间与日常';

  @override
  String get lesson4Aim => '能问别人几点起床，也能说出自己的时间。';

  @override
  String get lesson5Title => '第 5 课：出行与地点';

  @override
  String get lesson5Aim => '能问车站在哪，也能说乘什么车、在哪儿见人。';

  @override
  String get lesson6Title => '第 6 课：购物与数量';

  @override
  String get lesson6Aim => '能问单价，并在商店里说清楚要买几个。';

  @override
  String get lessonListenPractice => '练这一课的听力与跟读';

  @override
  String get wordListeningTitle => '听音选词';

  @override
  String get wordListen => '播放单词';

  @override
  String get wordListeningDirections => '先听完发音，再选你听到的词。可重播或慢放。不录音，也不评你的发音。';

  @override
  String get kanaTapHelp => '点任一假名就能听发音。';

  @override
  String get kanaPlay => '播放假名';

  @override
  String get voiceTitle => '日语音色';

  @override
  String get voiceMei => '女声 Mei';

  @override
  String get voiceNitech => '男声 NIT';

  @override
  String get voiceSaveFailed => '无法保存音色，仍使用原来的声音。';

  @override
  String get unitKanjiReading => '汉字与阅读';

  @override
  String get unitGrammarVocabulary => '语法与词汇';

  @override
  String get unitPassage => '本课短文';

  @override
  String get unitTranslation => '显示中文';

  @override
  String chapterTitle(int start, int end) {
    return '第 $start–$end 课综合复习';
  }

  @override
  String get chapterBlurb => '阅读、听力与语法词汇 · 15 题';

  @override
  String get chapterNote => '这是本单元的练习成绩，不会改动已保存的课程或错题进度。';

  @override
  String get lessonText => '课文';

  @override
  String get lessonReadAloud => '播放课文';

  @override
  String get lesson7Title => '第 7 课：兴趣爱好';

  @override
  String get lesson7Aim => '能用「が好きです」说出喜欢的事，也能问对方喜欢什么。';

  @override
  String get lesson8Title => '第 8 课：昨天做了什么';

  @override
  String get lesson8Aim => '能用「ました」和「ませんでした」说昨天做了和没做的事。';

  @override
  String get lesson9Title => '第 9 课：周末邀约';

  @override
  String get lesson9Aim => '能发出邀请，也能一起商量时间和见面地点。';

  @override
  String get lesson10Title => '第 10 课：房间里有什么';

  @override
  String get lesson10Aim => '能用「あります／います」说某处有什么或谁。';

  @override
  String get lesson11Title => '第 11 课：一周几次，一次多久';

  @override
  String get lesson11Aim => '能问一周做几次，并说出每次做多久。';

  @override
  String get lesson12Title => '第 12 课：比一比哪种交通方式更合适';

  @override
  String get lesson12Aim => '能问两种选择哪一个更快，并回答谁比谁快。';

  @override
  String get lesson13Title => '第 13 课：出门要去做什么';

  @override
  String get lesson13Aim => '能说明去哪个地方，以及去那里做什么。';

  @override
  String get lesson14Title => '第 14 课：请帮我做一件事';

  @override
  String get lesson14Aim => '能用「〜てください」礼貌请求，并认出常见て形。';

  @override
  String get lesson15Title => '第 15 课：可以吗，不可以吗';

  @override
  String get lesson15Aim => '能询问是否获准做某事，并理解禁止的规则。';

  @override
  String get lesson16Title => '第 16 课：现在正在做什么';

  @override
  String get lesson16Aim => '能用「〜ています」描述此刻正在进行的动作。';

  @override
  String get lesson17Title => '第 17 课：先做这件，再做那件';

  @override
  String get lesson17Aim => '能用「〜てから」把两件事按先后说清楚。';

  @override
  String get lesson18Title => '第 18 课：有没有过这个经历';

  @override
  String get lesson18Aim => '能问别人去过哪里，并说自己有过或没有某种经历。';

  @override
  String get lesson19Title => '第 19 课：下周打算做什么';

  @override
  String get lesson19Aim => '能说明自己的打算，也能说出决定不做的事。';

  @override
  String get reviewAudioPlay => '播放选项';

  @override
  String get reviewAudioWords => '点读本课词汇';

  @override
  String stageTitle(int start, int end) {
    return '第 $start–$end 课阶段复习';
  }

  @override
  String get stageBlurb => '每课抽一题，25 题覆盖整个阶段。';

  @override
  String get reviewRandomNote => '题目随机抽取，分数不影响课程进度。';

  @override
  String get lesson20Title => '第 20 课：和朋友说话';

  @override
  String get lesson20Aim => '能在日常情景中和朋友说话。';

  @override
  String get lesson21Title => '第 21 课：转述一条消息';

  @override
  String get lesson21Aim => '能在日常情景中转述一条消息。';

  @override
  String get lesson22Title => '第 22 课：表达自己的看法';

  @override
  String get lesson22Aim => '能在日常情景中表达自己的看法。';

  @override
  String get lesson23Title => '第 23 课：用短句描述东西';

  @override
  String get lesson23Aim => '能在日常情景中用短句描述东西。';

  @override
  String get lesson24Title => '第 24 课：说清楚什么时候做';

  @override
  String get lesson24Aim => '能在日常情景中说清楚什么时候做。';

  @override
  String get lesson25Title => '第 25 课：读懂自动提示';

  @override
  String get lesson25Aim => '能在日常情景中读懂自动提示。';

  @override
  String get lesson26Title => '第 26 课：说谁帮了谁';

  @override
  String get lesson26Aim => '能在日常情景中说谁帮了谁。';

  @override
  String get lesson27Title => '第 27 课：按天气做计划';

  @override
  String get lesson27Aim => '能在日常情景中按天气做计划。';

  @override
  String get lesson28Title => '第 28 课：说会做的事';

  @override
  String get lesson28Aim => '能在日常情景中说会做的事。';

  @override
  String get lesson29Title => '第 29 课：边做一件事边做另一件事';

  @override
  String get lesson29Aim => '能在日常情景中边做一件事边做另一件事。';

  @override
  String get lesson30Title => '第 30 课：看出事先准备好的状态';

  @override
  String get lesson30Aim => '能说出物品已经由别人准备好，并区分动作留下的状态。';

  @override
  String get lesson31Title => '第 31 课：为接下来的事提前准备';

  @override
  String get lesson31Aim => '能用「～ておく」说一件要提前做的准备。';

  @override
  String get lesson32Title => '第 32 课：提出试一试';

  @override
  String get lesson32Aim => '能说自己打算试做某事，也能自然地请别人试一试。';

  @override
  String get lesson33Title => '第 33 课：用眼前线索说「看起来」';

  @override
  String get lesson33Aim => '能根据看到的样子，描述食物或物品给人的印象。';

  @override
  String get lesson34Title => '第 34 课：给出具体的建议';

  @override
  String get lesson34Aim => '能用「最好做／最好别做」给朋友一个简短建议。';

  @override
  String get lesson35Title => '第 35 课：怎样省电';

  @override
  String get lesson35Aim => '用「～ば」说一个条件。';

  @override
  String get lesson36Title => '第 36 课：说说现在会做什么';

  @override
  String get lesson36Aim => '用「～ようになる」描述能力上的变化。';

  @override
  String get lesson37Title => '第 37 课：坚持一个小习惯';

  @override
  String get lesson37Aim => '用「～ようにしている」表示一直有意识地做某事。';

  @override
  String get lesson38Title => '第 38 课：在展览上受到表扬';

  @override
  String get lesson38Aim => '用直接被动句从接受动作的人来讲。';

  @override
  String get lesson39Title => '第 39 课：为了目标做准备';

  @override
  String get lesson39Aim => '用「～ために」表达主动要实现的目标。';

  @override
  String get lesson40Title => '第 40 课：把喜欢做的事说清楚';

  @override
  String get lesson40Aim => '能用「动词＋のが」谈喜欢或不擅长做的事。';

  @override
  String get lesson41Title => '第 41 课：趁一段时间做完一件事';

  @override
  String get lesson41Aim => '能用「～間に」表示在一段时间内发生或完成另一件事。';

  @override
  String get lesson42Title => '第 42 课：把听来的消息转告别人';

  @override
  String get lesson42Aim => '能用传闻「～そうです」转告消息，并与表示外观判断的「～そうです」区分。';

  @override
  String get lesson43Title => '第 43 课：确认一件事是不是这样';

  @override
  String get lesson43Aim => '能用「～かどうか」把一个是非问题嵌进句子。';

  @override
  String get lesson44Title => '第 44 课：在柜台礼貌地请人帮忙';

  @override
  String get lesson44Aim => '能用「～ていただけませんか」对不熟悉的人提出请求。';

  @override
  String get lesson45Title => '第 45 课：决定开始新习惯';

  @override
  String get lesson45Aim => '用「～ことにする」说自己的决定。';

  @override
  String get lesson46Title => '第 46 课：读懂馆内规定';

  @override
  String get lesson46Aim => '用「～ことになっている」说明已经订好的规矩。';

  @override
  String get lesson47Title => '第 47 课：礼貌询问客人的行动';

  @override
  String get lesson47Aim => '用「お～になる」尊敬地表述对方或第三方的动作。';

  @override
  String get lesson48Title => '第 48 课：礼貌地提供帮助';

  @override
  String get lesson48Aim => '用「お～する」和「ご～する」说自己为对方做的事。';

  @override
  String get lesson49Title => '第 49 课：让孩子自己选择';

  @override
  String get lesson49Aim => '用使役形表示允许，并根据情境区分命令与许可。';

  @override
  String get lesson50Title => '第 50 课：礼貌地请对方允许自己做事';

  @override
  String get lesson50Aim => '能用「～させていただけませんか」礼貌地请求允许，并听出谁要做这个动作。';

  @override
  String get lesson51Title => '第 51 课：根据眼前情况说「看样子不会」';

  @override
  String get lesson51Aim => '能用「～そうにない」表达根据眼前情况作出的否定预判。';

  @override
  String get lesson52Title => '第 52 课：说一件不小心做了的事';

  @override
  String get lesson52Aim => '能用「～てしまった」说明已经发生、让自己懊恼的事情。';

  @override
  String get lesson53Title => '第 53 课：趁条件还没变先行动';

  @override
  String get lesson53Aim => '能用「～うちに」说明需要把握的时机。';

  @override
  String get lesson54Title => '第 54 课：说明自己刚做过某事';

  @override
  String get lesson54Aim => '能用「～たばかり」说明自己刚开始或刚完成某事。';

  @override
  String get lesson55Title => '第 55 课：根据安排作出判断';

  @override
  String get lesson55Aim => '用「～はず」表示有根据的预期。';

  @override
  String get lesson56Title => '第 56 课：说说不太确定的可能';

  @override
  String get lesson56Aim => '用「～かもしれない」保留不确定性。';

  @override
  String get lesson57Title => '第 57 课：从线索推断发生了什么';

  @override
  String get lesson57Aim => '用「～ようだ」根据线索作推断。';

  @override
  String get lesson58Title => '第 58 课：说明并不是那么回事';

  @override
  String get lesson58Aim => '用「～わけではない」否定过度推断。';

  @override
  String get lesson59Title => '第 59 课：说说多亏有谁帮忙';

  @override
  String get lesson59Aim => '用「～おかげで」表达好结果及感谢。';

  @override
  String get lesson60Title => '第 60 课：转告别人受托要做的事';

  @override
  String get lesson60Aim => '能用「～ように頼む」说明谁被请托做什么。';

  @override
  String get lesson61Title => '第 61 课：用「早知道就……」表达后悔';

  @override
  String get lesson61Aim => '能用「～ばよかった」表达对过去没做的一件事感到后悔。';

  @override
  String get lesson62Title => '第 62 课：用「即使……也……」说明决定';

  @override
  String get lesson62Aim => '能用「～ても」表达即使出现某个条件，结果或打算仍不改变。';

  @override
  String get lesson63Title => '第 63 课：说清「越……越……」';

  @override
  String get lesson63Aim => '能用「～ば～ほど」描述一个程度增加时另一个程度也随之改变。';

  @override
  String get lesson64Title => '第 64 课：用「不仅……还……」增加信息';

  @override
  String get lesson64Aim => '能用「～だけでなく～も」把两项真实的信息连在一起。';

  @override
  String get lesson65Title => '第 65 课：只剩一张票';

  @override
  String get lesson65Aim => '用「～しか…ない」说数量有限。';

  @override
  String get lesson66Title => '第 66 课：忙得连午饭都没吃';

  @override
  String get lesson66Aim => '用「～さえ」举一个超出预期的例子。';

  @override
  String get lesson67Title => '第 67 课：不同地方有不同做法';

  @override
  String get lesson67Aim => '用「～によって違う」说明差异取决于什么。';

  @override
  String get lesson68Title => '第 68 课：和以前比一比';

  @override
  String get lesson68Aim => '用「～に比べて」说清比较的基准。';

  @override
  String get lesson69Title => '第 69 课：从当事人的角度看';

  @override
  String get lesson69Aim => '用「～にとって」表达评价立场。';

  @override
  String get lesson70Title => '第 70 课：说明谈话的主题';

  @override
  String get lesson70Aim => '能说明谈话的主题，并在日常对话中选用合适的表达。';

  @override
  String get lesson71Title => '第 71 课：说明通过什么经历有了收获';

  @override
  String get lesson71Aim => '能说明通过什么经历有了收获，并在日常对话中选用合适的表达。';

  @override
  String get lesson72Title => '第 72 课：为了达到希望的结果';

  @override
  String get lesson72Aim => '能为了达到希望的结果，并在日常对话中选用合适的表达。';

  @override
  String get lesson73Title => '第 73 课：说明每次都会发生的事';

  @override
  String get lesson73Aim => '能说明每次都会发生的事，并在日常对话中选用合适的表达。';

  @override
  String get lesson74Title => '第 74 课：借办一件事的机会顺便办另一件';

  @override
  String get lesson74Aim => '能借办一件事的机会顺便办另一件，并在日常对话中选用合适的表达。';

  @override
  String get lesson75Title => '第 75 课：正在做某事时突然被打断';

  @override
  String get lesson75Aim => '能用「～最中に」强调某事发生时，另一项活动正在进行。';

  @override
  String get lesson76Title => '第 76 课：保持原状就做了另一件事';

  @override
  String get lesson76Aim => '能用「～まま」表示在一个状态没变的情况下做另一件事。';

  @override
  String get lesson77Title => '第 77 课：没有做前一件事就做了后一件事';

  @override
  String get lesson77Aim => '能用「～ずに」表示省去了某个动作，并记住「する→せずに」。';

  @override
  String get lesson78Title => '第 78 课：说一件有时会发生的事';

  @override
  String get lesson78Aim => '能用非过去形加「ことがある」描述偶尔发生的事，并与第18课的经历表达区分。';

  @override
  String get lesson79Title => '第 79 课：说明正要做某件事';

  @override
  String get lesson79Aim => '能用「～ようとする」说明正要或试图做某件事，不误解为事情已经做完。';

  @override
  String get lessonPrevious => '上一课';

  @override
  String get lessonNext => '下一课';

  @override
  String get lesson80Title => '第 80 课：说明「差一点就……」';

  @override
  String get lesson80Aim => '能用「もう少しで～ところだった」说一件差点发生但最终没发生的事。';

  @override
  String get lesson81Title => '第 81 课：说明一个动作刚刚结束';

  @override
  String get lesson81Aim => '能用「～たところ」说出就在刚才完成的动作，并和第 54 课区分。';

  @override
  String get lesson82Title => '第 82 课：说清「全部做完」';

  @override
  String get lesson82Aim => '能用「～きる」表达做到底、全部用完或读完。';

  @override
  String get lesson83Title => '第 83 课：说明一种动作开始发生';

  @override
  String get lesson83Aim => '能用「～始める」说出动作或变化从何时开始。';

  @override
  String get lesson84Title => '第 84 课：说明一件事持续做了多久';

  @override
  String get lesson84Aim => '能用「～続ける」说明一件事持续做了一段时间。';

  @override
  String get lesson85Title => '第 85 课：说明试过后的结果';

  @override
  String get lesson85Aim => '用「～た結果」报告实际观察到的结果。';

  @override
  String get lesson86Title => '第 86 课：描述两件事一起变化';

  @override
  String get lesson86Aim => '用「～につれて」说两个相伴的渐进变化。';

  @override
  String get lesson87Title => '第 87 课：按固定间隔做记录';

  @override
  String get lesson87Aim => '用「～ごとに」表示每隔多久做一次。';

  @override
  String get lesson88Title => '第 88 课：说清截止时间';

  @override
  String get lesson88Aim => '用「～までに」说最迟何时完成。';

  @override
  String get lesson89Title => '第 89 课：来得及赶上车吗';

  @override
  String get lesson89Aim => '用「～に間に合う」说是否能赶上。';

  @override
  String get lesson90Title => '第 90 课：在原有项目上再加一项';

  @override
  String get lesson90Aim => '能在原有项目上再加一项，并在对话中听懂和使用这一表达。';

  @override
  String get lesson91Title => '第 91 课：替别人出面办事';

  @override
  String get lesson91Aim => '能替别人出面办事，并在对话中听懂和使用这一表达。';

  @override
  String get lesson92Title => '第 92 课：用另一种东西替代';

  @override
  String get lesson92Aim => '能用另一种东西替代，并在对话中听懂和使用这一表达。';

  @override
  String get lesson93Title => '第 93 课：沿着路线或按指引行动';

  @override
  String get lesson93Aim => '能沿着路线或按指引行动，并在对话中听懂和使用这一表达。';

  @override
  String get lesson94Title => '第 94 课：说明主要关注的范围';

  @override
  String get lesson94Aim => '能说明主要关注的范围，并在对话中听懂和使用这一表达。';

  @override
  String get lesson95Title => '第 95 课：说明资料涉及什么';

  @override
  String get lesson95Aim => '能在实际场景中说明资料涉及什么。';

  @override
  String get lesson96Title => '第 96 课：介绍某个名字';

  @override
  String get lesson96Aim => '能在实际场景中介绍某个名字。';

  @override
  String get lesson97Title => '第 97 课：转述信息时交代来源';

  @override
  String get lesson97Aim => '能在实际场景中转述信息时交代来源。';

  @override
  String get lesson98Title => '第 98 课：说明判断或行动的依据';

  @override
  String get lesson98Aim => '能在实际场景中说明判断或行动的依据。';

  @override
  String get lesson99Title => '第 99 课：说明从哪件事开始改变';

  @override
  String get lesson99Aim => '能在实际场景中说明从哪件事开始改变。';

  @override
  String get lesson100Title => '第 100 课：回顾进步并确定下一步';

  @override
  String get lesson100Aim => '能在实际场景中回顾进步并确定下一步。';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get homeBackupDetail => '匯出或還原本機學習進度。';

  @override
  String get homeReviewDetail => '重做已到複習時間的錯題；不是每五課或每二十五課的複習。';

  @override
  String get homeToolsHeading => '複習與進度';

  @override
  String get homeReferenceDetail => '查入門單字和句型，也能做單字聽辨。';

  @override
  String get homeReferenceTitle => '詞彙文法速查';

  @override
  String get homeReadingDetail => '讀獨立短文，查看假名和釋義，完成理解題。';

  @override
  String get homeReadingTitle => '短文閱讀練習';

  @override
  String get homeDialogueDetail => '自由選情境，練聽懂、跟讀或回應，不限目前課程。';

  @override
  String get homeDialogueTitle => '情境會話練習';

  @override
  String get homeKanaDetail => '查平假名、片假名，聽發音並做認讀測驗。';

  @override
  String get homePracticeDescription => '不用先選課。這裡是獨立練習；課內的同類入口只學習本課內容。';

  @override
  String get homePracticeHeading => '專項練習';

  @override
  String homeLessonCount(int count) {
    return '$count 課原創日語課程';
  }

  @override
  String get breadcrumbCourses => '課程目錄';

  @override
  String get breadcrumbLesson => '返回本課';

  @override
  String get appTitle => '日語學習';

  @override
  String get homeTitle => '首頁';

  @override
  String get homeHeadline => '有條理地學日語';

  @override
  String get homeIntro => '從課程目錄按課學習。每一課都圍繞自己的課文，配有漢字與閱讀、聽力與會話、文法與詞彙和練一練。';

  @override
  String get browseCourses => '瀏覽課程';

  @override
  String get coursesTitle => '課程';

  @override
  String get coursesIntro => '這是規劃中的學習路徑。課程內容尚未匯入，目前不能開始學習。';

  @override
  String get beginnerOne => '初級 I';

  @override
  String get beginnerTwo => '初級 II';

  @override
  String get intermediate => '中級';

  @override
  String get notAvailable => '內容尚未匯入';

  @override
  String get language => '介面語言';

  @override
  String get notFound => '找不到此頁面';

  @override
  String get returnHome => '返回首頁';

  @override
  String get catalogLoading => '正在讀取課程…';

  @override
  String get catalogEmpty => '尚未匯入課程。';

  @override
  String get catalogStorageUnavailable => '本機儲存空間無法使用，無法讀取課程。';

  @override
  String get catalogReadError => '無法讀取本機課程。';

  @override
  String get catalogRetry => '重試';

  @override
  String get catalogCompleted => '已完成';

  @override
  String get catalogNotCompleted => '未完成';

  @override
  String get introTitle => '第 1 課：自我介紹';

  @override
  String get introCourse => '原創日語入門';

  @override
  String get introLevel => '初學者';

  @override
  String get introAim => '用三句話介紹自己';

  @override
  String get introExercise => '練一練';

  @override
  String get introDirections => '每題選一個答案，三題答對後儲存完成紀錄。';

  @override
  String get introCorrect => '答對了。';

  @override
  String get introTryAgain => '再試一次。';

  @override
  String get introCheck => '檢查答案';

  @override
  String get introSaving => '正在儲存…';

  @override
  String get introSaved => '已完成，進度已儲存。';

  @override
  String get introSaveFailed => '進度沒有儲存，請再按一次「檢查答案」。';

  @override
  String get lesson2Title => '第 2 課：這是什麼？';

  @override
  String get lesson2Aim => '目標：用日語詢問並介紹身邊的物品';

  @override
  String get lesson3Title => '第 3 課：點飲料與結帳';

  @override
  String get lesson3Aim => '目標：禮貌地點飲料和請店員結帳';

  @override
  String get reviewTitle => '今日複習';

  @override
  String get reviewEmpty => '暫時沒有到期的題。做完練習後，答錯的題現在就能重練；答對的題按計畫複習。';

  @override
  String get reviewAgain => '重新練習';

  @override
  String get reviewNext => '繼續複習';

  @override
  String get reviewRetryLater => '這道題會留在待複習清單。';

  @override
  String get reviewDue => '到期題目';

  @override
  String get reviewSaveError => '沒有儲存這次複習，請重試。';

  @override
  String get reviewAdded => '錯題已加入今日複習。';

  @override
  String get studyOffline => '學習紀錄只儲存在目前裝置和瀏覽器。';

  @override
  String get kanaTitle => '五十音';

  @override
  String get kanaDescription => '46 個基礎假名。先選平假名或片假名，再查表或答題。';

  @override
  String get kanaHiragana => '平假名';

  @override
  String get kanaKatakana => '片假名';

  @override
  String get kanaAll => '全部行';

  @override
  String get kanaGuessReading => '看假名選讀音';

  @override
  String get kanaGuessCharacter => '看讀音選假名';

  @override
  String get kanaWoNote => 'を／ヲ 寫作 wo；現代日語用作助詞時讀 o。';

  @override
  String get kanaScore => '本次成績';

  @override
  String get kanaSessionNote => '這裡的分數只統計本次練習。';

  @override
  String get kanaBackToChart => '回到假名表';

  @override
  String get kanaCorrection => '正確答案：';

  @override
  String get kanaNext => '下一題';

  @override
  String get referenceTitle => '詞彙與文法';

  @override
  String get referenceWords => '詞彙';

  @override
  String get referenceGrammar => '文法';

  @override
  String get referencePractice => '小測';

  @override
  String get referenceSearch => '搜漢字、假名、羅馬字或中文';

  @override
  String get referenceNoResults => '沒找到符合的詞彙。';

  @override
  String get dialogueTitle => '聽力與會話';

  @override
  String get dialogueListen => '聽力';

  @override
  String get dialogueShadow => '跟讀';

  @override
  String get dialogueReply => '情境應答';

  @override
  String get dialogueShadowHelp => '先聽一遍，再跟讀。聽不清就用慢速，也可以對照原句。';

  @override
  String get dialogueNormal => '正常語速';

  @override
  String get dialogueSlow => '慢速播放';

  @override
  String get dialogueStop => '停止播放';

  @override
  String get dialoguePlaying => '正在播放日語。';

  @override
  String get dialogueUnavailable => '這台裝置沒有可用的本機日語語音。你可以顯示原句，繼續做文字練習。';

  @override
  String get dialogueAudioError => '這次沒能播放。請重試，或顯示原句。';

  @override
  String get dialogueReveal => '顯示原句';

  @override
  String get dialogueHide => '隱藏原句';

  @override
  String get dialogueNoScore => '跟讀不錄音，也不評發音。';

  @override
  String get dialoguePrevious => '上一句';

  @override
  String get dialogueNext => '下一句';

  @override
  String get dialogueBundledNotice => '內建合成日語，可離線播放。不錄音或評分。';

  @override
  String get dialogueLocalNotice => '只使用裝置上的日語語音，不連網合成。';

  @override
  String get readingTitle => '漢字與閱讀';

  @override
  String get readingStudy => '分級閱讀';

  @override
  String get readingTest => '入門測驗';

  @override
  String get readingTestNote => '六題練習只檢查這三篇內容，不代表 JLPT 等級。';

  @override
  String get readingHints => '顯示假名與釋義';

  @override
  String get readingReady => '這組閱讀表現不錯，試試不看提示重讀。';

  @override
  String get readingReview => '建議先查假名和詞義，再重做測驗。';

  @override
  String get backupTitle => '進度備份';

  @override
  String get backupIntro => '只在本機匯出課程完成和複習進度。不含本次小測分數。還原時只新增，不覆寫現有紀錄。';

  @override
  String get backupExport => '產生 JSON 備份';

  @override
  String get backupCopy => '複製 JSON';

  @override
  String get backupDownload => '下載 JSON';

  @override
  String get backupCopied => '已複製 JSON。';

  @override
  String get backupPaste => '貼上備份檔案裡的 JSON';

  @override
  String get backupValidate => '檢查備份';

  @override
  String get backupInvalid => '不支援這份備份或內容無效，未匯入。';

  @override
  String get backupPreview => '備份包含';

  @override
  String get backupCompleted => '已完成課程';

  @override
  String get backupReviews => '複習紀錄';

  @override
  String get backupRestore => '確認補充還原';

  @override
  String get backupAdded => '實際新增';

  @override
  String get backupFailed => '操作未完成，請重試。';

  @override
  String get backupOpen => '選擇 JSON 備份檔案';

  @override
  String get lesson4Title => '第 4 課：時間與日常';

  @override
  String get lesson4Aim => '能問別人幾點起床，也能說出自己的時間。';

  @override
  String get lesson5Title => '第 5 課：出行與地點';

  @override
  String get lesson5Aim => '能問車站在哪，也能說搭什麼車、在哪裡見人。';

  @override
  String get lesson6Title => '第 6 課：購物與數量';

  @override
  String get lesson6Aim => '能問單價，並在商店裡說清楚要買幾個。';

  @override
  String get lessonListenPractice => '練這一課的聽力與跟讀';

  @override
  String get wordListeningTitle => '聽音選詞';

  @override
  String get wordListen => '播放單詞';

  @override
  String get wordListeningDirections => '先聽完發音，再選你聽到的詞。可重播或慢放。不錄音，也不評你的發音。';

  @override
  String get kanaTapHelp => '點任一假名就能聽發音。';

  @override
  String get kanaPlay => '播放假名';

  @override
  String get voiceTitle => '日語音色';

  @override
  String get voiceMei => '女聲 Mei';

  @override
  String get voiceNitech => '男聲 NIT';

  @override
  String get voiceSaveFailed => '無法儲存音色，仍使用原本的聲音。';

  @override
  String get unitKanjiReading => '漢字與閱讀';

  @override
  String get unitGrammarVocabulary => '語法與詞彙';

  @override
  String get unitPassage => '本課短文';

  @override
  String get unitTranslation => '顯示中文';

  @override
  String chapterTitle(int start, int end) {
    return '第 $start–$end 課綜合複習';
  }

  @override
  String get chapterBlurb => '閱讀、聽力與語法詞彙 · 15 題';

  @override
  String get chapterNote => '這是本單元的練習成績，不會改動已保存的課程或錯題進度。';

  @override
  String get lessonText => '課文';

  @override
  String get lessonReadAloud => '播放課文';

  @override
  String get lesson7Title => '第 7 課：興趣愛好';

  @override
  String get lesson7Aim => '能用「が好きです」說出喜歡的事，也能問對方喜歡什麼。';

  @override
  String get lesson8Title => '第 8 課：昨天做了什麼';

  @override
  String get lesson8Aim => '能用「ました」和「ませんでした」說昨天做了和沒做的事。';

  @override
  String get lesson9Title => '第 9 課：週末邀約';

  @override
  String get lesson9Aim => '能發出邀請，也能一起商量時間和見面地點。';

  @override
  String get lesson10Title => '第 10 課：房間里有什么';

  @override
  String get lesson10Aim => '能用「あります／います」說某處有什么或誰。';

  @override
  String get lesson11Title => '第 11 課：一周幾次，一次多久';

  @override
  String get lesson11Aim => '能問一周做幾次，并說出每次做多久。';

  @override
  String get lesson12Title => '第 12 課：比一比哪種交通方式更合適';

  @override
  String get lesson12Aim => '能問兩種選擇哪一個更快，并回答誰比誰快。';

  @override
  String get lesson13Title => '第 13 課：出門要去做什么';

  @override
  String get lesson13Aim => '能說明去哪個地方，以及去那里做什么。';

  @override
  String get lesson14Title => '第 14 課：請幫我做一件事';

  @override
  String get lesson14Aim => '能用「〜てください」禮貌請求，并認出常見て形。';

  @override
  String get lesson15Title => '第 15 課：可以嗎，不可以嗎';

  @override
  String get lesson15Aim => '能詢問是否獲準做某事，并理解禁止的規則。';

  @override
  String get lesson16Title => '第 16 課：現在正在做什么';

  @override
  String get lesson16Aim => '能用「〜ています」描述此刻正在進行的動作。';

  @override
  String get lesson17Title => '第 17 課：先做這件，再做那件';

  @override
  String get lesson17Aim => '能用「〜てから」把兩件事按先后說清楚。';

  @override
  String get lesson18Title => '第 18 課：有沒有過這個經歷';

  @override
  String get lesson18Aim => '能問別人去過哪里，并說自己有過或沒有某種經歷。';

  @override
  String get lesson19Title => '第 19 課：下周打算做什么';

  @override
  String get lesson19Aim => '能說明自己的打算，也能說出決定不做的事。';

  @override
  String get reviewAudioPlay => '播放選項';

  @override
  String get reviewAudioWords => '點讀本課詞彙';

  @override
  String stageTitle(int start, int end) {
    return '第 $start–$end 課階段複習';
  }

  @override
  String get stageBlurb => '每課抽一題，25 題涵蓋整個階段。';

  @override
  String get reviewRandomNote => '題目隨機抽取，分數不影響課程進度。';

  @override
  String get lesson20Title => '第 20 課：和朋友說話';

  @override
  String get lesson20Aim => '能在日常情景中和朋友說話。';

  @override
  String get lesson21Title => '第 21 課：轉述一條消息';

  @override
  String get lesson21Aim => '能在日常情景中轉述一條消息。';

  @override
  String get lesson22Title => '第 22 課：表達自己的看法';

  @override
  String get lesson22Aim => '能在日常情景中表達自己的看法。';

  @override
  String get lesson23Title => '第 23 課：用短句描述東西';

  @override
  String get lesson23Aim => '能在日常情景中用短句描述東西。';

  @override
  String get lesson24Title => '第 24 課：說清楚什么時候做';

  @override
  String get lesson24Aim => '能在日常情景中說清楚什么時候做。';

  @override
  String get lesson25Title => '第 25 課：讀懂自動提示';

  @override
  String get lesson25Aim => '能在日常情景中讀懂自動提示。';

  @override
  String get lesson26Title => '第 26 課：說誰幫了誰';

  @override
  String get lesson26Aim => '能在日常情景中說誰幫了誰。';

  @override
  String get lesson27Title => '第 27 課：按天氣做計劃';

  @override
  String get lesson27Aim => '能在日常情景中按天氣做計劃。';

  @override
  String get lesson28Title => '第 28 課：說會做的事';

  @override
  String get lesson28Aim => '能在日常情景中說會做的事。';

  @override
  String get lesson29Title => '第 29 課：邊做一件事邊做另一件事';

  @override
  String get lesson29Aim => '能在日常情景中邊做一件事邊做另一件事。';

  @override
  String get lesson30Title => '第 30 課：看出事先準備好的狀態';

  @override
  String get lesson30Aim => '能說出物品已經由別人準備好，并區分動作留下的狀態。';

  @override
  String get lesson31Title => '第 31 課：為接下來的事提前準備';

  @override
  String get lesson31Aim => '能用「～ておく」說一件要提前做的準備。';

  @override
  String get lesson32Title => '第 32 課：提出試一試';

  @override
  String get lesson32Aim => '能說自己打算試做某事，也能自然地請別人試一試。';

  @override
  String get lesson33Title => '第 33 課：用眼前線索說「看起來」';

  @override
  String get lesson33Aim => '能根據看到的樣子，描述食物或物品給人的印象。';

  @override
  String get lesson34Title => '第 34 課：給出具體的建議';

  @override
  String get lesson34Aim => '能用「最好做／最好別做」給朋友一個簡短建議。';

  @override
  String get lesson35Title => '第 35 課：怎樣省電';

  @override
  String get lesson35Aim => '用「～ば」說一個條件。';

  @override
  String get lesson36Title => '第 36 課：說說現在會做什么';

  @override
  String get lesson36Aim => '用「～ようになる」描述能力上的變化。';

  @override
  String get lesson37Title => '第 37 課：堅持一個小習慣';

  @override
  String get lesson37Aim => '用「～ようにしている」表示一直有意識地做某事。';

  @override
  String get lesson38Title => '第 38 課：在展覽上受到表揚';

  @override
  String get lesson38Aim => '用直接被動句從接受動作的人來講。';

  @override
  String get lesson39Title => '第 39 課：為了目標做準備';

  @override
  String get lesson39Aim => '用「～ために」表達主動要實現的目標。';

  @override
  String get lesson40Title => '第 40 課：把喜歡做的事說清楚';

  @override
  String get lesson40Aim => '能用「動詞＋のが」談喜歡或不擅長做的事。';

  @override
  String get lesson41Title => '第 41 課：趁一段時間做完一件事';

  @override
  String get lesson41Aim => '能用「～間に」表示在一段時間內發生或完成另一件事。';

  @override
  String get lesson42Title => '第 42 課：把聽來的消息轉告別人';

  @override
  String get lesson42Aim => '能用傳聞「～そうです」轉告消息，并與表示外觀判斷的「～そうです」區分。';

  @override
  String get lesson43Title => '第 43 課：確認一件事是不是這樣';

  @override
  String get lesson43Aim => '能用「～かどうか」把一個是非問題嵌進句子。';

  @override
  String get lesson44Title => '第 44 課：在柜臺禮貌地請人幫忙';

  @override
  String get lesson44Aim => '能用「～ていただけませんか」對不熟悉的人提出請求。';

  @override
  String get lesson45Title => '第 45 課：決定開始新習慣';

  @override
  String get lesson45Aim => '用「～ことにする」說自己的決定。';

  @override
  String get lesson46Title => '第 46 課：讀懂館內規定';

  @override
  String get lesson46Aim => '用「～ことになっている」說明已經訂好的規矩。';

  @override
  String get lesson47Title => '第 47 課：禮貌詢問客人的行動';

  @override
  String get lesson47Aim => '用「お～になる」尊敬地表述對方或第三方的動作。';

  @override
  String get lesson48Title => '第 48 課：禮貌地提供幫助';

  @override
  String get lesson48Aim => '用「お～する」和「ご～する」說自己為對方做的事。';

  @override
  String get lesson49Title => '第 49 課：讓孩子自己選擇';

  @override
  String get lesson49Aim => '用使役形表示允許，并根據情境區分命令與許可。';

  @override
  String get lesson50Title => '第 50 課：禮貌地請對方允許自己做事';

  @override
  String get lesson50Aim => '能用「～させていただけませんか」禮貌地請求允許，并聽出誰要做這個動作。';

  @override
  String get lesson51Title => '第 51 課：根據眼前情況說「看樣子不會」';

  @override
  String get lesson51Aim => '能用「～そうにない」表達根據眼前情況作出的否定預判。';

  @override
  String get lesson52Title => '第 52 課：說一件不小心做了的事';

  @override
  String get lesson52Aim => '能用「～てしまった」說明已經發生、讓自己懊惱的事情。';

  @override
  String get lesson53Title => '第 53 課：趁條件還沒變先行動';

  @override
  String get lesson53Aim => '能用「～うちに」說明需要把握的時機。';

  @override
  String get lesson54Title => '第 54 課：說明自己剛做過某事';

  @override
  String get lesson54Aim => '能用「～たばかり」說明自己剛開始或剛完成某事。';

  @override
  String get lesson55Title => '第 55 課：根據安排作出判斷';

  @override
  String get lesson55Aim => '用「～はず」表示有根據的預期。';

  @override
  String get lesson56Title => '第 56 課：說說不太確定的可能';

  @override
  String get lesson56Aim => '用「～かもしれない」保留不確定性。';

  @override
  String get lesson57Title => '第 57 課：從線索推斷發生了什么';

  @override
  String get lesson57Aim => '用「～ようだ」根據線索作推斷。';

  @override
  String get lesson58Title => '第 58 課：說明并不是那么回事';

  @override
  String get lesson58Aim => '用「～わけではない」否定過度推斷。';

  @override
  String get lesson59Title => '第 59 課：說說多虧有誰幫忙';

  @override
  String get lesson59Aim => '用「～おかげで」表達好結果及感謝。';

  @override
  String get lesson60Title => '第 60 課：轉告別人受托要做的事';

  @override
  String get lesson60Aim => '能用「～ように頼む」說明誰被請托做什么。';

  @override
  String get lesson61Title => '第 61 課：用「早知道就……」表達后悔';

  @override
  String get lesson61Aim => '能用「～ばよかった」表達對過去沒做的一件事感到后悔。';

  @override
  String get lesson62Title => '第 62 課：用「即使……也……」說明決定';

  @override
  String get lesson62Aim => '能用「～ても」表達即使出現某個條件，結果或打算仍不改變。';

  @override
  String get lesson63Title => '第 63 課：說清「越……越……」';

  @override
  String get lesson63Aim => '能用「～ば～ほど」描述一個程度增加時另一個程度也隨之改變。';

  @override
  String get lesson64Title => '第 64 課：用「不僅……還……」增加信息';

  @override
  String get lesson64Aim => '能用「～だけでなく～も」把兩項真實的信息連在一起。';

  @override
  String get lesson65Title => '第 65 課：只剩一張票';

  @override
  String get lesson65Aim => '用「～しか…ない」說數量有限。';

  @override
  String get lesson66Title => '第 66 課：忙得連午飯都沒吃';

  @override
  String get lesson66Aim => '用「～さえ」舉一個超出預期的例子。';

  @override
  String get lesson67Title => '第 67 課：不同地方有不同做法';

  @override
  String get lesson67Aim => '用「～によって違う」說明差異取決于什么。';

  @override
  String get lesson68Title => '第 68 課：和以前比一比';

  @override
  String get lesson68Aim => '用「～に比べて」說清比較的基準。';

  @override
  String get lesson69Title => '第 69 課：從當事人的角度看';

  @override
  String get lesson69Aim => '用「～にとって」表達評價立場。';

  @override
  String get lesson70Title => '第 70 課：說明談話的主題';

  @override
  String get lesson70Aim => '能說明談話的主題，并在日常對話中選用合適的表達。';

  @override
  String get lesson71Title => '第 71 課：說明通過什么經歷有了收獲';

  @override
  String get lesson71Aim => '能說明通過什么經歷有了收獲，并在日常對話中選用合適的表達。';

  @override
  String get lesson72Title => '第 72 課：為了達到希望的結果';

  @override
  String get lesson72Aim => '能為了達到希望的結果，并在日常對話中選用合適的表達。';

  @override
  String get lesson73Title => '第 73 課：說明每次都會發生的事';

  @override
  String get lesson73Aim => '能說明每次都會發生的事，并在日常對話中選用合適的表達。';

  @override
  String get lesson74Title => '第 74 課：借辦一件事的機會順便辦另一件';

  @override
  String get lesson74Aim => '能借辦一件事的機會順便辦另一件，并在日常對話中選用合適的表達。';

  @override
  String get lesson75Title => '第 75 課：正在做某事時突然被打斷';

  @override
  String get lesson75Aim => '能用「～最中に」強調某事發生時，另一項活動正在進行。';

  @override
  String get lesson76Title => '第 76 課：保持原狀就做了另一件事';

  @override
  String get lesson76Aim => '能用「～まま」表示在一個狀態沒變的情況下做另一件事。';

  @override
  String get lesson77Title => '第 77 課：沒有做前一件事就做了后一件事';

  @override
  String get lesson77Aim => '能用「～ずに」表示省去了某個動作，并記住「する→せずに」。';

  @override
  String get lesson78Title => '第 78 課：說一件有時會發生的事';

  @override
  String get lesson78Aim => '能用非過去形加「ことがある」描述偶爾發生的事，并與第18課的經歷表達區分。';

  @override
  String get lesson79Title => '第 79 課：說明正要做某件事';

  @override
  String get lesson79Aim => '能用「～ようとする」說明正要或試圖做某件事，不誤解為事情已經做完。';

  @override
  String get lessonPrevious => '上一課';

  @override
  String get lessonNext => '下一課';

  @override
  String get lesson80Title => '第 80 課：說明「差一點就……」';

  @override
  String get lesson80Aim => '能用「もう少しで～ところだった」說一件差點發生但最終沒發生的事。';

  @override
  String get lesson81Title => '第 81 課：說明一個動作剛剛結束';

  @override
  String get lesson81Aim => '能用「～たところ」說出就在剛才完成的動作，并和第 54 課區分。';

  @override
  String get lesson82Title => '第 82 課：說清「全部做完」';

  @override
  String get lesson82Aim => '能用「～きる」表達做到底、全部用完或讀完。';

  @override
  String get lesson83Title => '第 83 課：說明一種動作開始發生';

  @override
  String get lesson83Aim => '能用「～始める」說出動作或變化從何時開始。';

  @override
  String get lesson84Title => '第 84 課：說明一件事持續做了多久';

  @override
  String get lesson84Aim => '能用「～続ける」說明一件事持續做了一段時間。';

  @override
  String get lesson85Title => '第 85 課：說明試過后的結果';

  @override
  String get lesson85Aim => '用「～た結果」報告實際觀察到的結果。';

  @override
  String get lesson86Title => '第 86 課：描述兩件事一起變化';

  @override
  String get lesson86Aim => '用「～につれて」說兩個相伴的漸進變化。';

  @override
  String get lesson87Title => '第 87 課：按固定間隔做記錄';

  @override
  String get lesson87Aim => '用「～ごとに」表示每隔多久做一次。';

  @override
  String get lesson88Title => '第 88 課：說清截止時間';

  @override
  String get lesson88Aim => '用「～までに」說最遲何時完成。';

  @override
  String get lesson89Title => '第 89 課：來得及趕上車嗎';

  @override
  String get lesson89Aim => '用「～に間に合う」說是否能趕上。';

  @override
  String get lesson90Title => '第 90 課：在原有項目上再加一項';

  @override
  String get lesson90Aim => '能在原有項目上再加一項，并在對話中聽懂和使用這一表達。';

  @override
  String get lesson91Title => '第 91 課：替別人出面辦事';

  @override
  String get lesson91Aim => '能替別人出面辦事，并在對話中聽懂和使用這一表達。';

  @override
  String get lesson92Title => '第 92 課：用另一種東西替代';

  @override
  String get lesson92Aim => '能用另一種東西替代，并在對話中聽懂和使用這一表達。';

  @override
  String get lesson93Title => '第 93 課：沿著路線或按指引行動';

  @override
  String get lesson93Aim => '能沿著路線或按指引行動，并在對話中聽懂和使用這一表達。';

  @override
  String get lesson94Title => '第 94 課：說明主要關注的范圍';

  @override
  String get lesson94Aim => '能說明主要關注的范圍，并在對話中聽懂和使用這一表達。';

  @override
  String get lesson95Title => '第 95 課：說明資料涉及什么';

  @override
  String get lesson95Aim => '能在實際場景中說明資料涉及什么。';

  @override
  String get lesson96Title => '第 96 課：介紹某個名字';

  @override
  String get lesson96Aim => '能在實際場景中介紹某個名字。';

  @override
  String get lesson97Title => '第 97 課：轉述信息時交代來源';

  @override
  String get lesson97Aim => '能在實際場景中轉述信息時交代來源。';

  @override
  String get lesson98Title => '第 98 課：說明判斷或行動的依據';

  @override
  String get lesson98Aim => '能在實際場景中說明判斷或行動的依據。';

  @override
  String get lesson99Title => '第 99 課：說明從哪件事開始改變';

  @override
  String get lesson99Aim => '能在實際場景中說明從哪件事開始改變。';

  @override
  String get lesson100Title => '第 100 課：回顧進步并確定下一步';

  @override
  String get lesson100Aim => '能在實際場景中回顧進步并確定下一步。';
}
