import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/catalog/catalog_database.dart';
import '../../../data/catalog/open_catalog_native.dart'
    if (dart.library.js_interop) '../../../data/catalog/open_catalog_web.dart';

const introLessonId = 'original-intro-01';
const introCourseId = 'original-japanese-basics';
const introLevelId = 'original-beginner';

const bundledLessons = [
  (
    id: introLessonId,
    asset: 'self-introduction.v1.json',
    name: 'Introducing yourself',
  ),
  (
    id: 'original-objects-02',
    asset: 'objects.v1.json',
    name: 'Pointing to objects',
  ),
  (id: 'original-order-03', asset: 'ordering.v1.json', name: 'Ordering drinks'),
  (
    id: 'original-time-04',
    asset: 'time.v1.json',
    name: 'Time and daily routines',
  ),
  (id: 'original-transit-05', asset: 'transit.v1.json', name: 'Getting around'),
  (
    id: 'original-shopping-06',
    asset: 'shopping.v1.json',
    name: 'Shopping and quantities',
  ),
  (
    id: 'original-hobbies-07',
    asset: 'hobbies.v1.json',
    name: 'Talking about hobbies',
  ),
  (
    id: 'original-yesterday-08',
    asset: 'yesterday.v1.json',
    name: 'What did you do yesterday?',
  ),
  (
    id: 'original-weekend-09',
    asset: 'weekend.v1.json',
    name: 'Making a weekend invitation',
  ),
  (id: 'original-room-10', asset: 'room.v1.json', name: 'Describing a room'),
  (
    id: 'original-frequency-11',
    asset: 'frequency.v1.json',
    name: 'Frequency and duration',
  ),
  (
    id: 'original-comparison-12',
    asset: 'comparison.v1.json',
    name: 'Comparing travel options',
  ),
  (
    id: 'original-purpose-13',
    asset: 'purpose.v1.json',
    name: 'Going somewhere for a purpose',
  ),
  (
    id: 'original-request-14',
    asset: 'request.v1.json',
    name: 'Making a polite request',
  ),
  (
    id: 'original-permission-15',
    asset: 'permission.v1.json',
    name: 'Asking permission and reading rules',
  ),
  (
    id: 'original-ongoing-16',
    asset: 'ongoing.v1.json',
    name: 'Talking about what is happening',
  ),
  (
    id: 'original-sequence-17',
    asset: 'sequence.v1.json',
    name: 'Putting actions in order',
  ),
  (
    id: 'original-experience-18',
    asset: 'experience.v1.json',
    name: 'Talking about past experiences',
  ),
  (
    id: 'original-intention-19',
    asset: 'intention.v1.json',
    name: 'Talking about future intentions',
  ),
  (id: 'original-plain-20', asset: 'plain.v1.json', name: 'Plain speech'),
  (
    id: 'original-quote-21',
    asset: 'quote.v1.json',
    name: 'Reporting a message',
  ),
  (
    id: 'original-thought-22',
    asset: 'thought.v1.json',
    name: 'Giving an opinion',
  ),
  (
    id: 'original-clause-23',
    asset: 'clause.v1.json',
    name: 'Describing objects',
  ),
  (
    id: 'original-timing-24',
    asset: 'timing.v1.json',
    name: 'Talking about when things happen',
  ),
  (
    id: 'original-trigger-25',
    asset: 'trigger.v1.json',
    name: 'Reading automatic instructions',
  ),
  (
    id: 'original-benefit-26',
    asset: 'benefit.v1.json',
    name: 'Giving and receiving help',
  ),
  (
    id: 'original-conditional-27',
    asset: 'conditional.v1.json',
    name: 'Planning for the weather',
  ),
  (
    id: 'original-possibility-28',
    asset: 'possibility.v1.json',
    name: 'Talking about abilities',
  ),
  (
    id: 'original-while-29',
    asset: 'while.v1.json',
    name: 'Talking about simultaneous actions',
  ),
  (
    id: 'original-prepared-result-30',
    asset: 'prepared-result.v1.json',
    name: 'Noticing prepared results',
  ),
  (
    id: 'original-prepare-ahead-31',
    asset: 'prepare-ahead.v1.json',
    name: 'Getting something ready ahead of time',
  ),
  (
    id: 'original-try-doing-32',
    asset: 'try-doing.v1.json',
    name: 'Trying something for the first time',
  ),
  (
    id: 'original-looks-like-33',
    asset: 'looks-like.v1.json',
    name: 'Describing how something looks',
  ),
  (
    id: 'original-give-advice-34',
    asset: 'give-advice.v1.json',
    name: 'Making a concrete suggestion',
  ),
  (
    id: 'original-saving-35',
    asset: 'saving.v1.json',
    name: 'Saving electricity',
  ),
  (
    id: 'original-acquisition-36',
    asset: 'acquisition.v1.json',
    name: 'Acquiring a skill',
  ),
  (
    id: 'original-habit-37',
    asset: 'habit.v1.json',
    name: 'Maintaining a deliberate habit',
  ),
  (
    id: 'original-passive-38',
    asset: 'passive.v1.json',
    name: 'Talking about being praised',
  ),
  (
    id: 'original-goal-39',
    asset: 'goal.v1.json',
    name: 'Making efforts for a goal',
  ),
  (
    id: 'original-nominalizer-40',
    asset: 'nominalizer.v1.json',
    name: 'Turning an action into a topic',
  ),
  (
    id: 'original-during-interval-41',
    asset: 'during-interval.v1.json',
    name: 'Doing something within an interval',
  ),
  (
    id: 'original-hearsay-42',
    asset: 'hearsay.v1.json',
    name: 'Reporting what you heard',
  ),
  (
    id: 'original-whether-or-not-43',
    asset: 'whether-or-not.v1.json',
    name: 'Asking whether something is true',
  ),
  (
    id: 'original-courteous-request-44',
    asset: 'courteous-request.v1.json',
    name: 'Making a courteous request',
  ),
  (
    id: 'original-decide-45',
    asset: 'decide.v1.json',
    name: 'Making a personal decision',
  ),
  (
    id: 'original-rule-46',
    asset: 'rule.v1.json',
    name: 'Understanding an organization rule',
  ),
  (
    id: 'original-honorific-47',
    asset: 'honorific.v1.json',
    name: 'Respectful ways to describe others',
  ),
  (
    id: 'original-humble-48',
    asset: 'humble.v1.json',
    name: 'Offering help politely',
  ),
  (
    id: 'original-causative-49',
    asset: 'causative.v1.json',
    name: 'Letting someone choose',
  ),
  (
    id: 'original-ask-permission-polite-50',
    asset: 'ask-permission-polite.v1.json',
    name: 'Politely asking to do something oneself',
  ),
  (
    id: 'original-unlikely-appearance-51',
    asset: 'unlikely-appearance.v1.json',
    name: 'Predicting something is unlikely',
  ),
  (
    id: 'original-unintended-result-52',
    asset: 'unintended-result.v1.json',
    name: 'Talking about an unintended result',
  ),
  (
    id: 'original-before-condition-changes-53',
    asset: 'before-condition-changes.v1.json',
    name: 'Acting before a condition changes',
  ),
  (
    id: 'original-recent-change-54',
    asset: 'recent-change.v1.json',
    name: 'Expressing that something feels recent',
  ),
  (
    id: 'original-expect-55',
    asset: 'expect.v1.json',
    name: 'Expecting a package',
  ),
  (
    id: 'original-maybe-56',
    asset: 'maybe.v1.json',
    name: 'Expressing a possibility',
  ),
  (
    id: 'original-inference-57',
    asset: 'inference.v1.json',
    name: 'Inferring from clues',
  ),
  (
    id: 'original-partial-58',
    asset: 'partial.v1.json',
    name: 'Clarifying a partial denial',
  ),
  (
    id: 'original-thanks-59',
    asset: 'thanks.v1.json',
    name: 'Expressing a positive cause',
  ),
  (
    id: 'original-relay-request-60',
    asset: 'relay-request.v1.json',
    name: 'Relaying a request to someone else',
  ),
  (
    id: 'original-regret-condition-61',
    asset: 'regret-condition.v1.json',
    name: 'Looking back at a missed choice',
  ),
  (
    id: 'original-even-if-62',
    asset: 'even-if.v1.json',
    name: 'Keeping a plan even if conditions change',
  ),
  (
    id: 'original-the-more-63',
    asset: 'the-more.v1.json',
    name: 'Describing a change that grows in proportion',
  ),
  (
    id: 'original-not-only-but-also-64',
    asset: 'not-only-but-also.v1.json',
    name: 'Adding a second feature beyond the first',
  ),
  (
    id: 'original-limit-65',
    asset: 'limit.v1.json',
    name: 'Only one ticket left',
  ),
  (
    id: 'original-even-66',
    asset: 'even.v1.json',
    name: 'Too busy even for lunch',
  ),
  (
    id: 'original-variation-67',
    asset: 'variation.v1.json',
    name: 'Noting regional differences',
  ),
  (
    id: 'original-compare-68',
    asset: 'compare.v1.json',
    name: 'Comparing with a previous visit',
  ),
  (
    id: 'original-standpoint-69',
    asset: 'standpoint.v1.json',
    name: 'Talking from a personal standpoint',
  ),
  (
    id: 'original-topic-70',
    asset: 'topic.v1.json',
    name: 'Talking about a topic',
  ),
  (
    id: 'original-through-experience-71',
    asset: 'through-experience.v1.json',
    name: 'Learning through experience',
  ),
  (
    id: 'original-desired-result-72',
    asset: 'desired-result.v1.json',
    name: 'Acting toward a desired result',
  ),
  (
    id: 'original-each-time-73',
    asset: 'each-time.v1.json',
    name: 'Describing what happens each time',
  ),
  (
    id: 'original-while-running-errands-74',
    asset: 'while-running-errands.v1.json',
    name: 'Combining an errand with another',
  ),
  (
    id: 'original-interruption-midst-75',
    asset: 'interruption-midst.v1.json',
    name: 'Interruptions in the middle of an activity',
  ),
  (
    id: 'original-unchanged-state-76',
    asset: 'unchanged-state.v1.json',
    name: 'Leaving a state unchanged',
  ),
  (
    id: 'original-without-doing-77',
    asset: 'without-doing.v1.json',
    name: 'Doing one thing without doing another',
  ),
  (
    id: 'original-occasional-event-78',
    asset: 'occasional-event.v1.json',
    name: 'Describing occasional events',
  ),
  (
    id: 'original-on-verge-of-action-79',
    asset: 'on-verge-of-action.v1.json',
    name: 'Being just about to act',
  ),
  (
    id: 'original-near-miss-80',
    asset: 'near-miss.v1.json',
    name: 'Talking about a near miss',
  ),
  (
    id: 'original-just-now-81',
    asset: 'just-now.v1.json',
    name: 'Saying what has just finished',
  ),
  (
    id: 'original-finish-completely-82',
    asset: 'finish-completely.v1.json',
    name: 'Finishing an action all the way',
  ),
  (
    id: 'original-begin-action-83',
    asset: 'begin-action.v1.json',
    name: 'Describing when an activity starts',
  ),
  (
    id: 'original-keep-action-84',
    asset: 'keep-action.v1.json',
    name: 'Keeping an activity going over time',
  ),
  (
    id: 'original-result-85',
    asset: 'result.v1.json',
    name: 'Checking a result',
  ),
  (
    id: 'original-gradual-86',
    asset: 'gradual.v1.json',
    name: 'Describing gradual changes',
  ),
  (
    id: 'original-interval-87',
    asset: 'interval.v1.json',
    name: 'Tracking recurring intervals',
  ),
  (
    id: 'original-deadline-88',
    asset: 'deadline.v1.json',
    name: 'Meeting a submission deadline',
  ),
  (
    id: 'original-ontime-89',
    asset: 'ontime.v1.json',
    name: 'Making a departure in time',
  ),
  (
    id: 'original-in-addition-90',
    asset: 'in-addition.v1.json',
    name: 'Adding one thing to another',
  ),
  (
    id: 'original-on-behalf-91',
    asset: 'on-behalf.v1.json',
    name: 'Acting on someone’s behalf',
  ),
  (
    id: 'original-instead-of-92',
    asset: 'instead-of.v1.json',
    name: 'Choosing a substitute',
  ),
  (
    id: 'original-along-a-guide-93',
    asset: 'along-a-guide.v1.json',
    name: 'Following a route or guide',
  ),
  (
    id: 'original-main-focus-94',
    asset: 'main-focus.v1.json',
    name: 'Focusing on a main subject',
  ),
  (
    id: 'original-related-topic-95',
    asset: 'related-topic.v1.json',
    name: 'Talking about a related topic',
  ),
  (
    id: 'original-named-thing-96',
    asset: 'named-thing.v1.json',
    name: 'Naming something',
  ),
  (
    id: 'original-cite-source-97',
    asset: 'cite-source.v1.json',
    name: 'Citing an information source',
  ),
  (
    id: 'original-based-on-98',
    asset: 'based-on.v1.json',
    name: 'Acting on a basis',
  ),
  (
    id: 'original-starting-trigger-99',
    asset: 'starting-trigger.v1.json',
    name: 'Describing a trigger for change',
  ),
  (
    id: 'original-review-learning-100',
    asset: 'review-learning.v1.json',
    name: 'Reflecting on learning progress',
  ),
];

int lessonNumber(String id) =>
    bundledLessons.indexWhere((lesson) => lesson.id == id) + 1;

typedef LocalText = ({String hans, String hant});
typedef IntroExample = ({String ja, String reading, LocalText meaning});
typedef IntroQuestion = ({
  LocalText prompt,
  List<String> choices,
  int answer,
  LocalText explanation,
});

class IntroLesson {
  IntroLesson._(this.examples, this.questions);

  final List<IntroExample> examples;
  final List<IntroQuestion> questions;

  static IntroLesson parse(String source, {String expectedId = introLessonId}) {
    final data = jsonDecode(source);
    if (data is! Map<String, dynamic> ||
        data['id'] != expectedId ||
        data['version'] != 1) {
      throw const FormatException('Unknown bundled lesson.');
    }
    String requiredText(Object? input) {
      if (input is! String || input.trim().isEmpty) {
        throw const FormatException('Missing bundled lesson text.');
      }
      return input;
    }

    requiredText(data['provenance']);
    final examples = data['examples'];
    final questions = data['questions'];
    if (examples is! List ||
        examples.length != 3 ||
        questions is! List ||
        questions.length != 3) {
      throw const FormatException(
        'The bundled lesson requires three models and questions.',
      );
    }
    return IntroLesson._(
      List.unmodifiable(
        examples.map((item) {
          if (item is! Map<String, dynamic>) {
            throw const FormatException('Invalid example.');
          }
          return (
            ja: requiredText(item['ja']),
            reading: requiredText(item['reading']),
            meaning: (
              hans: requiredText(item['hans']),
              hant: requiredText(item['hant']),
            ),
          );
        }),
      ),
      List.unmodifiable(
        questions.map((item) {
          if (item is! Map<String, dynamic>) {
            throw const FormatException('Invalid question.');
          }
          final options = item['choices'];
          final answer = item['answer'];
          if (options is! List ||
              options.length != 3 ||
              options.toSet().length != 3 ||
              answer is! int ||
              answer < 0 ||
              answer >= options.length) {
            throw const FormatException('Invalid answer choices.');
          }
          return (
            prompt: (
              hans: requiredText(item['hans']),
              hant: requiredText(item['hant']),
            ),
            choices: List<String>.unmodifiable(options.map(requiredText)),
            answer: answer,
            explanation: (
              hans: requiredText(item['whyHans']),
              hant: requiredText(item['whyHant']),
            ),
          );
        }),
      ),
    );
  }

  List<bool> grade(List<int?> selections) {
    if (selections.length != questions.length ||
        selections.indexed.any(
          (entry) =>
              entry.$2 == null ||
              entry.$2! < 0 ||
              entry.$2! >= questions[entry.$1].choices.length,
        )) {
      throw ArgumentError('Select one answer for each question.');
    }
    return [
      for (final (index, question) in questions.indexed)
        selections[index] == question.answer,
    ];
  }
}

final introLessonProvider = FutureProvider<IntroLesson>((ref) async {
  return IntroLesson.parse(
    await rootBundle.loadString('assets/lessons/self-introduction.v1.json'),
  );
});

Future<void> installIntroLesson(CatalogDatabase database) {
  // Stable IDs make repeated application launches idempotent. No progress is seeded.
  return database.transaction(() async {
    await database
        .into(database.courses)
        .insertOnConflictUpdate(
          CoursesCompanion.insert(
            id: introCourseId,
            title: 'Original Japanese basics',
          ),
        );
    await database
        .into(database.courseLevels)
        .insertOnConflictUpdate(
          CourseLevelsCompanion.insert(
            id: introLevelId,
            courseId: introCourseId,
            title: 'Beginner',
            position: 1,
          ),
        );
    await database
        .into(database.lessons)
        .insertOnConflictUpdate(
          LessonsCompanion.insert(
            id: introLessonId,
            levelId: introLevelId,
            title: 'Introducing yourself',
            position: 1,
          ),
        );
  });
}

final bundledLessonProvider = FutureProvider.family<IntroLesson, String>((
  ref,
  id,
) async {
  final entry = bundledLessons.singleWhere((lesson) => lesson.id == id);
  return IntroLesson.parse(
    await rootBundle.loadString('assets/lessons/${entry.asset}'),
    expectedId: id,
  );
});

Future<void> installBundledLessons(CatalogDatabase database) =>
    database.transaction(() async {
      await installIntroLesson(database);
      for (final (index, lesson) in bundledLessons.indexed.skip(1)) {
        await database
            .into(database.lessons)
            .insertOnConflictUpdate(
              LessonsCompanion.insert(
                id: lesson.id,
                levelId: introLevelId,
                title: lesson.name,
                position: index + 1,
              ),
            );
      }
    });

Future<T> withStudyDatabase<T>(
  Future<T> Function(CatalogDatabase) action,
) async {
  final database = await openCatalog();
  try {
    return await action(database);
  } finally {
    await database.close();
  }
}

final studyCompletionProvider = FutureProvider.autoDispose.family<bool, String>(
  (ref, id) async {
    await ref.watch(bundledLessonProvider(id).future);
    return withStudyDatabase((database) async {
      await installBundledLessons(database);
      return (await database.readCatalog()).any(
        (entry) => entry.lessonId == id && entry.completed,
      );
    });
  },
);

final dueReviewsProvider = FutureProvider.autoDispose<List<ReviewItem>>(
  (ref) => withStudyDatabase(
    (database) => database.dueReviews(DateTime.now().toUtc()),
  ),
);
