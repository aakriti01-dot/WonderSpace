import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const _cream = Color(0xFFFAF7F2);
const _teal = Color(0xFF5D8A85);
const _mustard = Color(0xFFD9AE54);
const _terracotta = Color(0xFFBA6D4D);
const _sage = Color(0xFF8EA88E);
const _ink = Color(0xFF354B46);

class StoryPage {
  const StoryPage({
    required this.text,
    required this.artwork,
    required this.artworkLabel,
  });

  final String text;
  final String artwork;
  final String artworkLabel;
}

class StoryQuestion {
  const StoryQuestion({
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctAnswer;
  final String explanation;
}

class WonderStory {
  const WonderStory({
    required this.title,
    required this.subtitle,
    required this.artwork,
    required this.age,
    required this.minutes,
    required this.category,
    required this.colour,
    required this.description,
    required this.pages,
    required this.questions,
  });

  final String title;
  final String subtitle;
  final String artwork;
  final String age;
  final int minutes;
  final String category;
  final Color colour;
  final String description;
  final List<StoryPage> pages;
  final List<StoryQuestion> questions;
}

final List<WonderStory> _stories = [
  WonderStory(
    title: 'The Lion and the Mouse',
    subtitle: 'A little friend can make a big difference.',
    artwork: 'lion-and-mouse',
    age: '3–8 years',
    minutes: 8,
    category: 'Friendship',
    colour: _terracotta,
    description: 'Discover how a tiny mouse teaches a mighty lion that kindness and friendship can come from the most unexpected places.',
    pages: const [
      StoryPage(
        text: 'One sunny day, a little mouse was exploring the forest. He ran across a big, sleepy lion who was resting under a tree.',
        artwork: 'lion-and-mouse',
        artworkLabel: 'A little mouse explores the forest.',
      ),
      StoryPage(
        text: 'The lion woke up and caught the tiny mouse. The mouse trembled and asked the lion to let him go. The lion laughed, but decided to be kind.',
        artwork: 'lion-and-mouse',
        artworkLabel: 'The lion meets the little mouse.',
      ),
      StoryPage(
        text: 'A few days later, the lion got caught in a hunter’s net. He roared loudly, hoping someone would help him.',
        artwork: 'lion-and-mouse',
        artworkLabel: 'The lion needs help.',
      ),
      StoryPage(
        text: 'The little mouse heard the roar and hurried to help. He used his sharp teeth to nibble through the ropes.',
        artwork: 'lion-and-mouse',
        artworkLabel: 'The mouse helps the lion.',
      ),
      StoryPage(
        text: 'Soon the lion was free! He thanked the little mouse. They learned that even the smallest friend can do something big.',
        artwork: 'lion-and-mouse',
        artworkLabel: 'The friends celebrate together.',
      ),
    ],
    questions: const [
      StoryQuestion(
        question: 'Who helped the lion escape from the net?',
        options: ['A little mouse', 'A big elephant', 'A colourful bird'],
        correctAnswer: 0,
        explanation:
            'The little mouse chewed through the ropes to free the lion.',
      ),
      StoryQuestion(
        question: 'What did the lion learn?',
        options: [
          'Never take a nap.',
          'Even a small friend can help.',
          'Mice cannot be trusted.',
        ],
        correctAnswer: 1,
        explanation: 'The lion discovered that kindness and friendship matter.',
      ),
    ],
  ),
  WonderStory(
    title: 'The Little Seed',
    subtitle: 'A tiny seed grows into something wonderful.',
    artwork: 'little-seed',
    age: '3–7 years',
    minutes: 6,
    category: 'Nature',
    colour: _sage,
    description: 'Follow a tiny seed on its journey as it discovers sunshine, rain, patience, and the magic of growing.',
    pages: const [
      StoryPage(
        text: 'Deep under the soft, brown soil rested a tiny seed. It was quiet and cosy, dreaming of the world above.',
        artwork: 'little-seed',
        artworkLabel: 'A tiny seed rests under the soil.',
      ),
      StoryPage(
        text: 'One day, gentle rain fell from the sky. The soil became soft and the little seed began to wake up.',
        artwork: 'little-seed',
        artworkLabel: 'Rain gives the seed a drink.',
      ),
      StoryPage(
        text: 'Warm sunshine reached down into the earth. The seed stretched and pushed out a tiny root.',
        artwork: 'little-seed',
        artworkLabel: 'The seed begins to grow.',
      ),
      StoryPage(
        text: 'A little green shoot pushed through the soil. It reached up towards the bright, warm sun.',
        artwork: 'little-seed',
        artworkLabel: 'A green shoot reaches for sunlight.',
      ),
      StoryPage(
        text: 'With time, the tiny seed became a beautiful plant. It learned that growing takes patience, sunshine, and care.',
        artwork: 'little-seed',
        artworkLabel: 'The little seed becomes a plant.',
      ),
    ],
    questions: const [
      StoryQuestion(
        question: 'What helped the little seed begin to grow?',
        options: ['Rain and sunshine', 'Snow and ice', 'A loud noise'],
        correctAnswer: 0,
        explanation: 'Rain and warm sunshine helped the seed wake up and grow.',
      ),
      StoryQuestion(
        question: 'What did the seed teach us?',
        options: [
          'Growing happens instantly.',
          'Plants do not need care.',
          'Growing takes time and patience.',
        ],
        correctAnswer: 2,
        explanation: 'The little seed grew step by step with time and care.',
      ),
    ],
  ),
  WonderStory(
    title: 'The Tortoise and the Hare',
    subtitle: 'Slow and steady can win the race.',
    artwork: 'tortoise-and-hare',
    age: '4–8 years',
    minutes: 7,
    category: 'Perseverance',
    colour: _sage,
    description: 'A speedy hare learns that patience and steady effort are just as important as talent.',
    pages: const [
      StoryPage(
        text: 'A proud hare loved to boast about how fast he could run. He laughed at a tortoise who moved slowly.',
        artwork: 'tortoise-and-hare',
        artworkLabel: 'The hare teases the tortoise.',
      ),
      StoryPage(
        text: 'The tortoise calmly suggested a race. The hare laughed, but agreed to the challenge.',
        artwork: 'tortoise-and-hare',
        artworkLabel: 'The race is about to begin.',
      ),
      StoryPage(
        text: 'The hare raced far ahead. Feeling sure he would win, he stopped beneath a shady tree for a nap.',
        artwork: 'tortoise-and-hare',
        artworkLabel: 'The hare rests under a tree.',
      ),
      StoryPage(
        text: 'The tortoise kept walking, one careful step at a time. He passed the sleeping hare without stopping.',
        artwork: 'tortoise-and-hare',
        artworkLabel: 'The tortoise keeps going.',
      ),
      StoryPage(
        text: 'At last, the tortoise crossed the finish line. The hare woke up too late and learned not to underestimate others.',
        artwork: 'tortoise-and-hare',
        artworkLabel: 'The tortoise wins the race.',
      ),
    ],
    questions: const [
      StoryQuestion(
        question: 'Why did the hare stop running?',
        options: [
          'He felt sleepy and overconfident',
          'He lost his shoes',
          'He wanted some water',
        ],
        correctAnswer: 0,
        explanation:
            'The hare thought he had plenty of time, so he took a nap.',
      ),
      StoryQuestion(
        question: 'What helped the tortoise win?',
        options: [
          'Running faster',
          'Keeping a steady pace',
          'Taking a long nap',
        ],
        correctAnswer: 1,
        explanation: 'The tortoise kept going patiently and did not give up.',
      ),
    ],
  ),
  WonderStory(
    title: 'The Ugly Duckling',
    subtitle: 'Being different makes you special.',
    artwork: 'ugly-duckling',
    age: '4–8 years',
    minutes: 8,
    category: 'Kindness',
    colour: _terracotta,
    description: 'A little duckling discovers that growing into yourself takes time and that everyone deserves kindness.',
    pages: const [
      StoryPage(
        text: 'A mother duck welcomed her ducklings. One little duckling looked different from the others.',
        artwork: 'ugly-duckling',
        artworkLabel: 'The ducklings meet their family.',
      ),
      StoryPage(
        text: 'Some animals made unkind comments. The little duckling felt lonely and went off to find a place to belong.',
        artwork: 'ugly-duckling',
        artworkLabel: 'The duckling searches for a friend.',
      ),
      StoryPage(
        text: 'Winter came, and the duckling stayed brave through the cold days. Spring slowly returned.',
        artwork: 'ugly-duckling',
        artworkLabel: 'Spring arrives after winter.',
      ),
      StoryPage(
        text: 'At the pond, the duckling saw beautiful swans. Looking into the water, the duckling discovered a swan looking back.',
        artwork: 'ugly-duckling',
        artworkLabel: 'A beautiful swan looks into the pond.',
      ),
      StoryPage(
        text: 'The young swan finally felt at home. The duckling learned that everyone grows in their own time.',
        artwork: 'ugly-duckling',
        artworkLabel: 'The swan joins the others.',
      ),
    ],
    questions: const [
      StoryQuestion(
        question: 'How did the duckling feel when others were unkind?',
        options: ['Lonely', 'Proud', 'Sleepy'],
        correctAnswer: 0,
        explanation: 'Unkind words made the duckling feel lonely.',
      ),
      StoryQuestion(
        question: 'What did the duckling learn?',
        options: [
          'Everyone must look alike',
          'Everyone grows in their own time',
          'Never visit a pond',
        ],
        correctAnswer: 1,
        explanation:
            'The duckling discovered their own beautiful identity with time.',
      ),
    ],
  ),
  WonderStory(
    title: 'The Thirsty Crow',
    subtitle: 'A clever idea can solve a big problem.',
    artwork: 'thirsty-crow',
    age: '3–7 years',
    minutes: 6,
    category: 'Problem-solving',
    colour: _teal,
    description: 'A thirsty crow uses careful thinking to reach the water at the bottom of a pitcher.',
    pages: const [
      StoryPage(
        text: 'On a hot day, a crow flew over the fields looking for water. At last, he spotted a pitcher.',
        artwork: 'thirsty-crow',
        artworkLabel: 'The crow finds a pitcher.',
      ),
      StoryPage(
        text: 'There was a little water inside, but the level was too low for the crow to reach.',
        artwork: 'thirsty-crow',
        artworkLabel: 'The water is too low to drink.',
      ),
      StoryPage(
        text: 'The crow looked around and noticed small pebbles on the ground. He had an idea.',
        artwork: 'thirsty-crow',
        artworkLabel: 'The crow notices some pebbles.',
      ),
      StoryPage(
        text: 'He dropped the pebbles into the pitcher one by one. Slowly, the water rose higher.',
        artwork: 'thirsty-crow',
        artworkLabel: 'The water rises in the pitcher.',
      ),
      StoryPage(
        text: 'Soon the crow could drink the cool water. Thinking carefully had helped him.',
        artwork: 'thirsty-crow',
        artworkLabel: 'The crow enjoys a drink.',
      ),
    ],
    questions: const [
      StoryQuestion(
        question: 'What did the crow put into the pitcher?',
        options: ['Leaves', 'Pebbles', 'Flowers'],
        correctAnswer: 1,
        explanation: 'The pebbles made the water rise.',
      ),
      StoryQuestion(
        question: 'What helped the crow?',
        options: ['Giving up', 'Thinking of a clever solution', 'Flying away'],
        correctAnswer: 1,
        explanation:
            'The crow solved the problem by using what he found nearby.',
      ),
    ],
  ),
  WonderStory(
    title: 'The Fox and the Grapes',
    subtitle: 'It is okay to try again.',
    artwork: 'fox-and-grapes',
    age: '4–8 years',
    minutes: 5,
    category: 'Growth',
    colour: _mustard,
    description: 'A hungry fox learns to be honest about disappointment instead of pretending something was never worth having.',
    pages: const [
      StoryPage(
        text: 'One warm afternoon, a fox spotted a bunch of juicy grapes hanging high on a vine.',
        artwork: 'fox-and-grapes',
        artworkLabel: 'The fox spots the grapes.',
      ),
      StoryPage(
        text: 'He jumped up to reach them, but the grapes were too high. He tried again and again.',
        artwork: 'fox-and-grapes',
        artworkLabel: 'The fox tries to reach the grapes.',
      ),
      StoryPage(
        text: 'After many tries, the fox grew tired. The grapes still hung high above him.',
        artwork: 'fox-and-grapes',
        artworkLabel: 'The grapes remain out of reach.',
      ),
      StoryPage(
        text: 'The fox walked away, saying the grapes were probably sour. But deep down, he knew he was disappointed.',
        artwork: 'fox-and-grapes',
        artworkLabel: 'The fox walks away thoughtfully.',
      ),
    ],
    questions: const [
      StoryQuestion(
        question: 'What did the fox want?',
        options: ['A bunch of grapes', 'A bowl of berries', 'A new home'],
        correctAnswer: 0,
        explanation: 'The fox wanted the grapes hanging high on the vine.',
      ),
      StoryQuestion(
        question: 'What is a helpful way to handle disappointment?',
        options: [
          'Pretend you never cared',
          'Be honest and learn from it',
          'Blame a friend',
        ],
        correctAnswer: 1,
        explanation:
            'It is healthy to be honest about feelings and keep learning.',
      ),
    ],
  ),
  WonderStory(
    title: 'The Boy Who Cried Wolf',
    subtitle: 'Honesty helps others trust us.',
    artwork: 'boy-who-cried-wolf',
    age: '5–9 years',
    minutes: 7,
    category: 'Honesty',
    colour: _terracotta,
    description: 'A shepherd boy learns why telling the truth matters and why trust should never be taken for granted.',
    pages: const [
      StoryPage(
        text: 'A young shepherd watched sheep on a hill. One quiet day, he felt bored and wanted some excitement.',
        artwork: 'boy-who-cried-wolf',
        artworkLabel: 'The shepherd watches his sheep.',
      ),
      StoryPage(
        text: 'He shouted that a wolf was coming. The villagers hurried to help, but there was no wolf.',
        artwork: 'boy-who-cried-wolf',
        artworkLabel: 'The villagers come to help.',
      ),
      StoryPage(
        text: 'The boy laughed and did the same trick another day. The villagers became upset and stopped believing him.',
        artwork: 'boy-who-cried-wolf',
        artworkLabel: 'The villagers feel disappointed.',
      ),
      StoryPage(
        text: 'When danger truly came, the boy called for help. This time, no one knew whether to believe him.',
        artwork: 'boy-who-cried-wolf',
        artworkLabel: 'The boy calls for help.',
      ),
      StoryPage(
        text: 'The boy learned that trust is precious. From then on, he promised to tell the truth.',
        artwork: 'boy-who-cried-wolf',
        artworkLabel: 'The boy makes a promise.',
      ),
    ],
    questions: const [
      StoryQuestion(
        question: 'Why did the villagers stop believing the boy?',
        options: [
          'He often lied about a wolf',
          'He lost a sheep',
          'He moved away',
        ],
        correctAnswer: 0,
        explanation: 'The boy tricked them more than once.',
      ),
      StoryQuestion(
        question: 'What helps people trust us?',
        options: ['Telling the truth', 'Playing tricks', 'Shouting loudly'],
        correctAnswer: 0,
        explanation: 'Honesty helps people know they can depend on us.',
      ),
    ],
  ),
  WonderStory(
    title: 'The Ant and the Grasshopper',
    subtitle: 'A little preparation goes a long way.',
    artwork: 'ant-and-grasshopper',
    age: '4–8 years',
    minutes: 7,
    category: 'Responsibility',
    colour: _sage,
    description: 'An ant plans ahead while a grasshopper spends every sunny day playing, and both discover the value of preparation.',
    pages: const [
      StoryPage(
        text: 'All summer, an ant worked hard collecting food for the colder days ahead. A grasshopper preferred to sing and play.',
        artwork: 'ant-and-grasshopper',
        artworkLabel: 'The ant gathers food in summer.',
      ),
      StoryPage(
        text: 'The grasshopper asked why the ant worked so much. The ant explained that winter would come.',
        artwork: 'ant-and-grasshopper',
        artworkLabel: 'The ant explains the plan.',
      ),
      StoryPage(
        text: 'Soon the weather turned cold. The grasshopper could not find food and remembered the ant.',
        artwork: 'ant-and-grasshopper',
        artworkLabel: 'Winter arrives.',
      ),
      StoryPage(
        text: 'The ant shared a little food and encouraged the grasshopper to prepare next time.',
        artwork: 'ant-and-grasshopper',
        artworkLabel: 'The friends share food.',
      ),
    ],
    questions: const [
      StoryQuestion(
        question: 'What did the ant do during summer?',
        options: ['Collected food', 'Slept all day', 'Swam in a pond'],
        correctAnswer: 0,
        explanation: 'The ant saved food for the colder season.',
      ),
      StoryQuestion(
        question: 'What can we learn?',
        options: [
          'Never have fun',
          'Planning ahead is helpful',
          'Winter never comes',
        ],
        correctAnswer: 1,
        explanation: 'Preparation helps us be ready for what comes next.',
      ),
    ],
  ),
  WonderStory(
    title: 'The Three Little Pigs',
    subtitle: 'Patience and hard work build strong things.',
    artwork: 'three-little-pigs',
    age: '3–8 years',
    minutes: 8,
    category: 'Perseverance',
    colour: _terracotta,
    description: 'Three pig siblings build homes in different ways and discover why care and effort matter.',
    pages: const [
      StoryPage(
        text: 'Three little pigs decided to build their own homes. One chose straw, another chose sticks, and the third chose bricks.',
        artwork: 'three-little-pigs',
        artworkLabel: 'The pigs choose building materials.',
      ),
      StoryPage(
        text: 'The first two pigs finished quickly and went to play. The third pig worked carefully on a strong brick house.',
        artwork: 'three-little-pigs',
        artworkLabel: 'The brick house takes shape.',
      ),
      StoryPage(
        text: 'A hungry wolf came along and blew down the straw house. The first pig ran to the stick house.',
        artwork: 'three-little-pigs',
        artworkLabel: 'The straw house falls.',
      ),
      StoryPage(
        text: 'The wolf blew down the stick house too. Both pigs hurried to their sibling’s brick house.',
        artwork: 'three-little-pigs',
        artworkLabel: 'The pigs reach the brick house.',
      ),
      StoryPage(
        text: 'The brick house stayed strong. The pigs were safe together and learned that careful work matters.',
        artwork: 'three-little-pigs',
        artworkLabel: 'The pigs are safe together.',
      ),
    ],
    questions: const [
      StoryQuestion(
        question: 'Which house stayed strong?',
        options: ['The straw house', 'The stick house', 'The brick house'],
        correctAnswer: 2,
        explanation: 'The carefully built brick house stayed standing.',
      ),
      StoryQuestion(
        question: 'What did the pigs learn?',
        options: [
          'Careful work is important',
          'Houses build themselves',
          'Never help family',
        ],
        correctAnswer: 0,
        explanation:
            'Taking time and working carefully can make a big difference.',
      ),
    ],
  ),
  WonderStory(
    title: 'The Honest Woodcutter',
    subtitle: 'Honesty is worth more than gold.',
    artwork: 'honest-woodcutter',
    age: '4–9 years',
    minutes: 7,
    category: 'Honesty',
    colour: _mustard,
    description: 'A woodcutter shows honesty when he refuses to claim tools that do not belong to him.',
    pages: const [
      StoryPage(
        text: 'A woodcutter worked beside a river. One day, his old iron axe slipped from his hands and fell into the water.',
        artwork: 'honest-woodcutter',
        artworkLabel: 'The axe falls into the river.',
      ),
      StoryPage(
        text: 'He sat sadly by the riverbank. A magical helper appeared and offered to find the axe.',
        artwork: 'honest-woodcutter',
        artworkLabel: 'A helper appears by the river.',
      ),
      StoryPage(
        text: 'The helper showed him a golden axe. The woodcutter said it was not his.',
        artwork: 'honest-woodcutter',
        artworkLabel: 'The woodcutter sees a golden axe.',
      ),
      StoryPage(
        text: 'Next came a silver axe. Again, he told the truth and waited for his own old iron axe.',
        artwork: 'honest-woodcutter',
        artworkLabel: 'The woodcutter chooses honesty.',
      ),
      StoryPage(
        text: 'The helper returned his iron axe and praised his honesty. The woodcutter went home grateful.',
        artwork: 'honest-woodcutter',
        artworkLabel: 'The woodcutter gets his axe back.',
      ),
    ],
    questions: const [
      StoryQuestion(
        question: 'Which axe belonged to the woodcutter?',
        options: ['The golden axe', 'The silver axe', 'The iron axe'],
        correctAnswer: 2,
        explanation: 'His own axe was made of iron.',
      ),
      StoryQuestion(
        question: 'Why was the woodcutter rewarded?',
        options: ['He was honest', 'He was the strongest', 'He asked for gold'],
        correctAnswer: 0,
        explanation: 'He told the truth even when offered something valuable.',
      ),
    ],
  ),
];

class StoryWorldScreen extends StatelessWidget {
  const StoryWorldScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _cream,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _buildHeader(context),
                      const SizedBox(height: 16),
                      _buildHero(),
                      const SizedBox(height: 22),
                      _buildCategoryStrip(),
                      const SizedBox(height: 22),
                      Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: _mustard,
                            size: 27,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Our Stories',
                              style: GoogleFonts.fredoka(
                                color: _ink,
                                fontSize: 23,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Text(
                            '${_stories.length} Stories',
                            style: GoogleFonts.nunito(
                              color: _ink,
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // RESPONSIVE GRID: one column on phones.
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final columns = constraints.maxWidth >= 600 ? 2 : 1;

                          return GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: _stories.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: columns,
                                  crossAxisSpacing: 14,
                                  mainAxisSpacing: 14,
                                  mainAxisExtent: columns == 1 ? 160 : 175,
                                ),
                            itemBuilder: (context, index) {
                              final story = _stories[index];
                              return _StoryCard(
                                story: story,
                                onTap: () => _openStory(context, story),
                              );
                            },
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      _buildReadingTip(),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 44,
          width: 44,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(Icons.auto_stories_rounded, color: _teal),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'WONDERSPACE',
                style: GoogleFonts.nunito(
                  fontSize: 11,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w900,
                  color: _teal,
                ),
              ),
              Text(
                'Story World',
                style: GoogleFonts.fredoka(
                  fontSize: 23,
                  color: _ink,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.close_rounded, color: _ink),
        ),
      ],
    );
  }

  Widget _buildHero() {
    return Container(
      height: 238,
      decoration: BoxDecoration(
        color: const Color(0xFFE5EEE7),
        borderRadius: BorderRadius.circular(28),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/activity_cards/story-world-hero.png',
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const ColoredBox(
              color: Color(0xFFE5EEE7),
              child: Icon(Icons.auto_stories_rounded, size: 90, color: _sage),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  _cream.withAlpha(245),
                  _cream.withAlpha(210),
                  _cream.withAlpha(0),
                ],
                stops: const [0, 0.46, 1],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 145, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'WONDERSPACE',
                  style: GoogleFonts.nunito(
                    color: _teal,
                    fontSize: 10,
                    letterSpacing: 2,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  'Story World',
                  style: GoogleFonts.fredoka(
                    color: _ink,
                    fontSize: 30,
                    height: 1,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Little stories...\nBig lessons!',
                  style: GoogleFonts.fredoka(
                    color: _ink.withAlpha(220),
                    fontSize: 18,
                    height: 1.12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: _mustard,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Let's Explore!",
                        style: GoogleFonts.nunito(
                          color: _ink,
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(width: 7),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        color: _ink,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryStrip() {
    const categories = [
      ('All', Icons.auto_awesome_rounded),
      ('Friendship', Icons.favorite_rounded),
      ('Nature', Icons.eco_rounded),
      ('Fables', Icons.menu_book_rounded),
      ('Adventure', Icons.explore_rounded),
      ('Moral Stories', Icons.wb_sunny_rounded),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.auto_stories_rounded, color: _teal, size: 20),
            const SizedBox(width: 8),
            Text(
              'Story Categories',
              style: GoogleFonts.fredoka(
                color: _ink,
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 11),
        SizedBox(
          height: 42,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final category = categories[index];
              final selected = index == 0;

              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: selected ? _teal : Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: selected ? _teal : const Color(0xFFE9DED0),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      category.$2,
                      size: 16,
                      color: selected ? Colors.white : _terracotta,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      category.$1,
                      style: GoogleFonts.nunito(
                        color: selected ? Colors.white : _ink,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildReadingTip() {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0D6),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.lightbulb_rounded, color: _terracotta, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Grown-ups can read along, ask questions and make story time special.',
              style: GoogleFonts.nunito(
                color: _ink,
                fontSize: 12,
                height: 1.4,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openStory(BuildContext context, WonderStory story) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => StoryDetailsScreen(story: story)),
    );
  }
}

class _StoryCard extends StatelessWidget {
  const _StoryCard({required this.story, required this.onTap});

  final WonderStory story;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(21),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(21),
            border: Border.all(color: const Color(0xFFE9DED0)),
          ),
          padding: const EdgeInsets.all(9),
          child: Row(
            children: [
              Expanded(
                flex: 4,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: SizedBox.expand(
                    child: Image.asset(
                      'assets/activity_cards/${story.artwork}.png',
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => _artworkFallback(story),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 6,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _tag(story.category, story.colour),
                    const SizedBox(height: 6),
                    Text(
                      story.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.fredoka(
                        color: _ink,
                        fontSize: 16,
                        height: 1.08,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      story.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.nunito(
                        color: _ink.withAlpha(190),
                        fontSize: 11,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.schedule_rounded,
                          size: 13,
                          color: _ink,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${story.minutes} min',
                          style: GoogleFonts.nunito(
                            color: _ink,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          width: 27,
                          height: 27,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFFE3D2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.arrow_forward_rounded,
                            color: _terracotta,
                            size: 16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StoryDetailsScreen extends StatelessWidget {
  const StoryDetailsScreen({super.key, required this.story});

  final WonderStory story;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _cream,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 650),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              children: [
                _backHeader(context, 'Story details'),
                const SizedBox(height: 18),
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: SizedBox(
                    height: 235,
                    child: Image.asset(
                      'assets/activity_cards/${story.artwork}.png',
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => _artworkFallback(story),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                _tag(story.category, story.colour),
                const SizedBox(height: 9),
                Text(
                  story.title,
                  style: GoogleFonts.fredoka(
                    fontSize: 30,
                    color: _ink,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  story.subtitle,
                  style: GoogleFonts.nunito(
                    fontSize: 14,
                    color: _ink.withAlpha(190),
                  ),
                ),
                const SizedBox(height: 18),
                _storyMeta(story),
                const SizedBox(height: 22),
                _infoPanel(
                  title: 'About this story',
                  child: Text(
                    story.description,
                    style: GoogleFonts.nunito(
                      color: _ink,
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                _infoPanel(
                  title: 'What children can learn',
                  child: Text(
                    story.category == 'Friendship'
                        ? 'Kindness, helping others, friendship and empathy.'
                        : 'Patience, nature, growth and caring for living things.',
                    style: GoogleFonts.nunito(
                      color: _ink,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                _primaryButton(
                  label: 'Start reading',
                  icon: Icons.menu_book_rounded,
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => StoryReaderScreen(story: story),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class StoryReaderScreen extends StatefulWidget {
  const StoryReaderScreen({super.key, required this.story});

  final WonderStory story;

  @override
  State<StoryReaderScreen> createState() => _StoryReaderScreenState();
}

class _StoryReaderScreenState extends State<StoryReaderScreen> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    final story = widget.story;
    final page = story.pages[_page];
    final progress = (_page + 1) / story.pages.length;

    return Scaffold(
      backgroundColor: _cream,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 650),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close_rounded, color: _ink),
                      ),
                      Expanded(
                        child: Text(
                          story.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.fredoka(fontSize: 18, color: _ink),
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 8,
                            backgroundColor: Colors.white,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              _teal,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${_page + 1}/${story.pages.length}',
                        style: GoogleFonts.nunito(
                          color: _ink,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(18),
                              child: SizedBox(
                                width: double.infinity,
                                child: Image.asset(
                                  'assets/activity_cards/${page.artwork}.png',
                                  fit: BoxFit.contain,
                                  errorBuilder: (_, _, _) =>
                                      _artworkFallback(story),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),
                          Text(
                            page.artworkLabel,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.nunito(
                              color: _teal,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            page.text,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.nunito(
                              color: _ink,
                              fontSize: 16,
                              height: 1.65,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _page == 0
                              ? null
                              : () => setState(() => _page--),
                          icon: const Icon(Icons.arrow_back_rounded),
                          label: const Text('Previous'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: _teal,
                            side: const BorderSide(color: _teal),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            if (_page < story.pages.length - 1) {
                              setState(() => _page++);
                            } else {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute<void>(
                                  builder: (_) => StoryQuizScreen(story: story),
                                ),
                              );
                            }
                          },
                          icon: Icon(
                            _page == story.pages.length - 1
                                ? Icons.quiz_rounded
                                : Icons.arrow_forward_rounded,
                          ),
                          label: Text(
                            _page == story.pages.length - 1
                                ? 'Take the quiz'
                                : 'Next page',
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _teal,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class StoryQuizScreen extends StatefulWidget {
  const StoryQuizScreen({super.key, required this.story});

  final WonderStory story;

  @override
  State<StoryQuizScreen> createState() => _StoryQuizScreenState();
}

class _StoryQuizScreenState extends State<StoryQuizScreen> {
  int _questionIndex = 0;
  int? _selectedAnswer;
  int _score = 0;
  bool _answered = false;

  @override
  Widget build(BuildContext context) {
    final story = widget.story;
    final question = story.questions[_questionIndex];

    return Scaffold(
      backgroundColor: _cream,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _backHeader(context, 'Story quiz'),
                  const SizedBox(height: 25),
                  const Icon(
                    Icons.emoji_objects_rounded,
                    color: _mustard,
                    size: 54,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Let’s see what you remember!',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.fredoka(color: _ink, fontSize: 25),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Question ${_questionIndex + 1} of ${story.questions.length}',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.nunito(
                      color: _teal,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 25),
                  Text(
                    question.question,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.fredoka(color: _ink, fontSize: 22),
                  ),
                  const SizedBox(height: 20),
                  ...List.generate(question.options.length, (index) {
                    final isSelected = _selectedAnswer == index;
                    final isCorrect = question.correctAnswer == index;

                    Color background = Colors.white;
                    Color border = Colors.transparent;

                    if (_answered && isCorrect) {
                      background = const Color(0xFFE4F0E3);
                      border = _sage;
                    } else if (_answered && isSelected && !isCorrect) {
                      background = const Color(0xFFFBE8E1);
                      border = _terracotta;
                    } else if (isSelected) {
                      background = const Color(0xFFE6F0EE);
                      border = _teal;
                    }

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 11),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: _answered
                            ? null
                            : () => setState(() => _selectedAnswer = index),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: background,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: border, width: 1.5),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  question.options[index],
                                  style: GoogleFonts.nunito(
                                    color: _ink,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              if (_answered && isCorrect)
                                const Icon(Icons.check_circle, color: _sage),
                              if (_answered && isSelected && !isCorrect)
                                const Icon(Icons.cancel, color: _terracotta),
                              if (!_answered && isSelected)
                                const Icon(
                                  Icons.radio_button_checked,
                                  color: _teal,
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                  if (_answered) ...[
                    const SizedBox(height: 8),
                    Text(
                      question.explanation,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.nunito(
                        color: _ink,
                        fontSize: 13,
                        height: 1.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                  const Spacer(),
                  ElevatedButton(
                    onPressed: _selectedAnswer == null
                        ? null
                        : () {
                            if (!_answered) {
                              setState(() {
                                _answered = true;
                                if (_selectedAnswer == question.correctAnswer) {
                                  _score++;
                                }
                              });
                            } else if (_questionIndex <
                                story.questions.length - 1) {
                              setState(() {
                                _questionIndex++;
                                _selectedAnswer = null;
                                _answered = false;
                              });
                            } else {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute<void>(
                                  builder: (_) => StoryCompleteScreen(
                                    story: story,
                                    score: _score,
                                  ),
                                ),
                              );
                            }
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _teal,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: _teal.withAlpha(90),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      !_answered
                          ? 'Check my answer'
                          : _questionIndex == story.questions.length - 1
                          ? 'Finish story'
                          : 'Next question',
                      style: GoogleFonts.nunito(fontWeight: FontWeight.w900),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class StoryCompleteScreen extends StatelessWidget {
  const StoryCompleteScreen({
    super.key,
    required this.story,
    required this.score,
  });

  final WonderStory story;
  final int score;

  @override
  Widget build(BuildContext context) {
    final total = story.questions.length;

    return Scaffold(
      backgroundColor: _cream,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                children: [
                  const Icon(
                    Icons.celebration_rounded,
                    color: _mustard,
                    size: 86,
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Hooray, story explorer!',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.fredoka(color: _ink, fontSize: 30),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'You finished ${story.title}!',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.nunito(
                      color: _ink.withAlpha(190),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 25),
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.workspace_premium_rounded,
                          color: _mustard,
                          size: 55,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '$score / $total',
                          style: GoogleFonts.fredoka(
                            color: _teal,
                            fontSize: 38,
                          ),
                        ),
                        Text(
                          'Correct answers',
                          style: GoogleFonts.nunito(
                            color: _ink,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    score == total
                        ? 'Amazing work! You remembered every detail.'
                        : 'Wonderful effort! Every story helps us learn something new.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.nunito(
                      color: _ink,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () =>
                          Navigator.of(context)
                              .popUntil((route) => route.isFirst),
                      icon: const Icon(Icons.auto_stories_rounded),
                      label: const Text('Explore more stories'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _teal,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget _backHeader(BuildContext context, String title) {
  return Row(
    children: [
      IconButton(
        onPressed: () => Navigator.of(context).pop(),
        icon: const Icon(Icons.arrow_back_rounded, color: _ink),
      ),
      Expanded(
        child: Text(
          title,
          style: GoogleFonts.fredoka(color: _ink, fontSize: 21),
        ),
      ),
    ],
  );
}

Widget _tag(String label, Color colour) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: colour.withAlpha(28),
      borderRadius: BorderRadius.circular(30),
    ),
    child: Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: GoogleFonts.nunito(
        color: colour,
        fontSize: 10,
        fontWeight: FontWeight.w900,
      ),
    ),
  );
}

Widget _storyMeta(WonderStory story) {
  return Wrap(
    spacing: 13,
    runSpacing: 6,
    children: [
      _metaItem(Icons.child_care_rounded, story.age),
      _metaItem(Icons.schedule_rounded, '${story.minutes} min'),
      _metaItem(Icons.menu_book_rounded, '${story.pages.length} pages'),
    ],
  );
}

Widget _metaItem(IconData icon, String label) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 14, color: _teal),
      const SizedBox(width: 4),
      Text(
        label,
        style: GoogleFonts.nunito(
          color: _ink.withAlpha(190),
          fontSize: 10,
          fontWeight: FontWeight.w800,
        ),
      ),
    ],
  );
}

Widget _primaryButton({
  required String label,
  required IconData icon,
  required VoidCallback onPressed,
}) {
  return SizedBox(
    width: double.infinity,
    child: ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: _teal,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 15),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        textStyle: GoogleFonts.nunito(
          fontWeight: FontWeight.w900,
          fontSize: 13,
        ),
      ),
    ),
  );
}

Widget _infoPanel({required String title, required Widget child}) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: GoogleFonts.fredoka(color: _ink, fontSize: 18)),
        const SizedBox(height: 8),
        child,
      ],
    ),
  );
}

Widget _artworkFallback(WonderStory story) {
  final icon = switch (story.category) {
    'Friendship' || 'Kindness' => Icons.favorite_rounded,
    'Nature' => Icons.local_florist_rounded,
    'Perseverance' || 'Responsibility' => Icons.flag_rounded,
    'Honesty' => Icons.volunteer_activism_rounded,
    'Problem-solving' => Icons.lightbulb_rounded,
    _ => Icons.auto_stories_rounded,
  };

  return Container(
    color: story.colour.withAlpha(35),
    alignment: Alignment.center,
    child: Icon(icon, size: 58, color: story.colour),
  );
}
