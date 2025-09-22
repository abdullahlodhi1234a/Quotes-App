import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const QuotesApp());
}

class QuotesApp extends StatelessWidget {
  const QuotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Quotes App",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: "Roboto"),
      home: const QuotesHomePage(),
    );
  }
}

class QuotesHomePage extends StatefulWidget {
  const QuotesHomePage({super.key});

  @override
  State<QuotesHomePage> createState() => _QuotesHomePageState();
}

class _QuotesHomePageState extends State<QuotesHomePage> {
  int _selectedIndex = 0;
  final Random _random = Random();

  // favorites: list of maps { "text": ..., "author": ... }
  final List<Map<String, String>> _favorites = [];

  // categories (20+ quotes each)
  final Map<String, List<Map<String, String>>> _categories = {
    "Romantic": [
      {"text": "Love is not about how many days you’ve been together, it’s about how much you love each other every day.", "author": "Unknown"},
      {"text": "You are the source of my joy, the center of my world, and the whole of my heart.", "author": "Unknown"},
      {"text": "In your smile, I see something more beautiful than stars.", "author": "Beth Revis"},
      {"text": "Every love story is beautiful, but ours is my favorite.", "author": "Unknown"},
      {"text": "I love you not because of who you are, but because of who I am when I am with you.", "author": "Roy Croft"},
      {"text": "You stole my heart, but I’ll let you keep it.", "author": "Unknown"},
      {"text": "I wish I could turn back the clock. I’d find you sooner and love you longer.", "author": "Unknown"},
      {"text": "I am who I am because of you.", "author": "Nicholas Sparks"},
      {"text": "Love is composed of a single soul inhabiting two bodies.", "author": "Aristotle"},
      {"text": "You are my today and all of my tomorrows.", "author": "Leo Christopher"},
      {"text": "Your voice is my favorite sound.", "author": "Unknown"},
      {"text": "If I know what love is, it is because of you.", "author": "Hermann Hesse"},
      {"text": "I love you more than yesterday, less than tomorrow.", "author": "Rosemonde Gerard"},
      {"text": "Home is wherever I’m with you.", "author": "Edward Sharpe"},
      {"text": "My love for you is past the mind, beyond my heart, and into my soul.", "author": "Boris Kodjoe"},
      {"text": "You make me want to be a better man.", "author": "Melvin Udall"},
      {"text": "You are my sun, my moon, and all my stars.", "author": "E.E. Cummings"},
      {"text": "I have found the one whom my soul loves.", "author": "Song of Solomon"},
      {"text": "I need you like a heart needs a beat.", "author": "Unknown"},
      {"text": "To the world, you may be one person, but to one person you are the world.", "author": "Dr. Seuss"},
    ],
    "Sad": [
      {"text": "Tears are words the heart can’t express.", "author": "Unknown"},
      {"text": "It’s hard to forget someone who gave you so much to remember.", "author": "Unknown"},
      {"text": "The worst kind of pain is when you’re smiling just to stop the tears from falling.", "author": "Unknown"},
      {"text": "Behind my smile is a hurting heart.", "author": "Unknown"},
      {"text": "Sadness flies away on the wings of time.", "author": "Jean de La Fontaine"},
      {"text": "Every human walks around with a certain kind of sadness.", "author": "Unknown"},
      {"text": "When it rains, it pours. But soon, the sun shines again.", "author": "Unknown"},
      {"text": "The pain never really goes away; you just elevate and get used to it.", "author": "Unknown"},
      {"text": "Don’t cry because it’s over, smile because it happened.", "author": "Dr. Seuss"},
      {"text": "Heavy hearts, like heavy clouds in the sky, are best relieved by the letting of water.", "author": "Christopher Morley"},
      {"text": "Sometimes you have to know when to stop hoping.", "author": "Unknown"},
      {"text": "Sadness is but a wall between two gardens.", "author": "Khalil Gibran"},
      {"text": "The word 'happy' would lose its meaning if it were not balanced by sadness.", "author": "Carl Jung"},
      {"text": "Even the darkest night will end and the sun will rise.", "author": "Victor Hugo"},
      {"text": "Grief changes shape, but it never ends.", "author": "Keanu Reeves"},
      {"text": "Sadness is an ocean, sometimes we drown, other times we surf.", "author": "R.M. Drake"},
      {"text": "You can’t stop the waves, but you can learn to surf.", "author": "Jon Kabat-Zinn"},
      {"text": "Every man has his secret sorrows which the world knows not.", "author": "Henry Wadsworth Longfellow"},
      {"text": "Sadness gives depth. Happiness gives height.", "author": "Osho"},
      {"text": "Crying is cleansing. There’s a reason for tears, happiness or sadness.", "author": "Dionne Warwick"},
    ],
    "Study Motivation": [
      {"text": "Push yourself, because no one else is going to do it for you.", "author": "Unknown"},
      {"text": "Success doesn’t come from what you do occasionally, it comes from what you do consistently.", "author": "Marie Forleo"},
      {"text": "Study hard, for the well is deep, and our brains are shallow.", "author": "Richard Baxter"},
      {"text": "The expert in anything was once a beginner.", "author": "Helen Hayes"},
      {"text": "Don’t stop until you’re proud.", "author": "Unknown"},
      {"text": "Great things never come from comfort zones.", "author": "Unknown"},
      {"text": "Your future is created by what you do today, not tomorrow.", "author": "Unknown"},
      {"text": "Dream big and dare to fail.", "author": "Norman Vaughan"},
      {"text": "The secret of getting ahead is getting started.", "author": "Mark Twain"},
      {"text": "Small progress is still progress.", "author": "Unknown"},
      {"text": "Education is the most powerful weapon which you can use to change the world.", "author": "Nelson Mandela"},
      {"text": "There is no substitute for hard work.", "author": "Thomas Edison"},
      {"text": "Work hard in silence, let success make the noise.", "author": "Frank Ocean"},
      {"text": "Doubt kills more dreams than failure ever will.", "author": "Suzy Kassem"},
      {"text": "Wake up with determination. Go to bed with satisfaction.", "author": "Unknown"},
      {"text": "A little progress each day adds up to big results.", "author": "Satya Nani"},
      {"text": "The future depends on what you do today.", "author": "Mahatma Gandhi"},
      {"text": "Don’t let what you cannot do interfere with what you can do.", "author": "John Wooden"},
      {"text": "Strive for progress, not perfection.", "author": "David Perlmutter"},
      {"text": "Difficult roads lead to beautiful destinations.", "author": "Unknown"},
    ],
    "Male Motivation": [
      {"text": "A real man never stops working on his dreams.", "author": "Unknown"},
      {"text": "Don’t chase women, chase goals. Women will chase you.", "author": "Unknown"},
      {"text": "Be strong enough to stand alone, but smart enough to know when you need help.", "author": "Unknown"},
      {"text": "Courage is resistance to fear, mastery of fear, not absence of fear.", "author": "Mark Twain"},
      {"text": "The man who has confidence in himself gains the confidence of others.", "author": "Unknown"},
      {"text": "Champions keep playing until they get it right.", "author": "Billie Jean King"},
      {"text": "The true measure of a man is how he treats someone who can do him absolutely no good.", "author": "Samuel Johnson"},
      {"text": "A man’s worth is no greater than his ambitions.", "author": "Marcus Aurelius"},
      {"text": "Don’t limit your challenges, challenge your limits.", "author": "Jerry Dunn"},
      {"text": "Real men stay faithful. They don’t have time to look for another woman because they’re too busy looking for new ways to love their own.", "author": "Unknown"},
      {"text": "The harder you work for something, the greater you’ll feel when you achieve it.", "author": "Unknown"},
      {"text": "Act like a man of thought, think like a man of action.", "author": "Henri Bergson"},
      {"text": "Man is nothing else but what he makes of himself.", "author": "Jean-Paul Sartre"},
      {"text": "Strong men don’t put others down, they lift them up.", "author": "Unknown"},
      {"text": "Be the kind of man that makes other men want to up their game.", "author": "Unknown"},
      {"text": "Success is not owned, it’s leased. And rent is due every day.", "author": "J.J. Watt"},
      {"text": "A great man is hard on himself; a small man is hard on others.", "author": "Confucius"},
      {"text": "Big jobs usually go to the men who prove their ability to outgrow small ones.", "author": "Theodore Roosevelt"},
      {"text": "You don’t have to be perfect to be a real man, just authentic.", "author": "Unknown"},
      {"text": "Do not pray for an easy life, pray for the strength to endure a difficult one.", "author": "Bruce Lee"},
    ],
  };

  final Map<String, List<Color>> _categoryGradients = {
    "Romantic": [Colors.pinkAccent, Colors.pink.shade100],
    "Sad": [Colors.teal, Colors.cyanAccent.shade100],
    "Study Motivation": [Colors.white, Colors.purpleAccent],
    "Male Motivation": [Colors.blue, Colors.lightBlueAccent],
  };

  final Map<String, IconData> _categoryIcons = {
    "Romantic": Icons.favorite,
    "Sad": Icons.mood_bad,
    "Study Motivation": Icons.book,
    "Male Motivation": Icons.male,
  };

  late Map<String, String> _currentQuote;

  String get _currentCategory => _categories.keys.toList()[_selectedIndex];

  @override
  void initState() {
    super.initState();
    _setRandomQuoteForCategory(_currentCategory);
  }

  void _setRandomQuoteForCategory(String category) {
    final list = _categories[category]!;
    if (list.isEmpty) return;
    if (!mounted) return;

    if (list.length == 1) {
      _currentQuote = list[0];
      return;
    }

    Map<String, String> candidate = list[_random.nextInt(list.length)];
    int attempts = 0;
    while ((candidate["text"] == _currentQuoteOrNullText()) && attempts < 10) {
      candidate = list[_random.nextInt(list.length)];
      attempts++;
    }
    _currentQuote = candidate;
  }

  String? _currentQuoteOrNullText() {
    try {
      return _currentQuote["text"];
    } catch (_) {
      return null;
    }
  }

  void _onNewQuotePressed() {
    final sourceList = _categories[_currentCategory]!;
    if (sourceList.isEmpty) return;
    if (sourceList.length == 1) {
      setState(() {
        _currentQuote = sourceList[0];
      });
      return;
    }

    Map<String, String> candidate = sourceList[_random.nextInt(sourceList.length)];
    int attempts = 0;
    while (candidate["text"] == _currentQuote["text"] && attempts < 15) {
      candidate = sourceList[_random.nextInt(sourceList.length)];
      attempts++;
    }
    setState(() {
      _currentQuote = candidate;
    });
  }

  bool _isFavorited(Map<String, String> quote) {
    return _favorites.any((f) =>
        f["text"] == quote["text"] && f["author"] == quote["author"]);
  }

  void _toggleFavorite(Map<String, String> quote) {
    setState(() {
      final existingIndex = _favorites.indexWhere((f) =>
          f["text"] == quote["text"] && f["author"] == quote["author"]);
      if (existingIndex != -1) {
        _favorites.removeAt(existingIndex);
      } else {
        _favorites.insert(0, Map<String, String>.from(quote));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_currentQuoteOrNullText() == null ||
        !_categories[_currentCategory]!.contains(_currentQuote)) {
      _setRandomQuoteForCategory(_currentCategory);
    }

    final colors = _categoryGradients[_currentCategory]!;

    return Scaffold(
      appBar: AppBar(
        title: Text("$_currentCategory Quotes"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.star),
            tooltip: "Favorites",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FavoritesPage(favorites: _favorites),
                ),
              );
            },
          ),
        ],
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),

      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Card(
                    elevation: 12,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _categoryIcons[_currentCategory],
                            size: 40,
                            color: colors.first,
                          ),
                          const SizedBox(height: 20),
                          Text(
                            '"${_currentQuote["text"]}"',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 20,
                              fontStyle: FontStyle.italic,
                              height: 1.5,
                              color: _currentCategory == "Study Motivation"
                                  ? Colors.black
                                  : Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            "- ${_currentQuote["author"]}",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: colors.first,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ElevatedButton.icon(
                                onPressed: _onNewQuotePressed,
                                icon: const Icon(Icons.refresh),
                                label: const Text("New Quote"),
                              ),
                              IconButton(
                                icon: Icon(
                                  _isFavorited(_currentQuote)
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: Colors.red,
                                ),
                                onPressed: () =>
                                    _toggleFavorite(_currentQuote),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: colors.first,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
            _setRandomQuoteForCategory(_currentCategory);
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Romantic"),
          BottomNavigationBarItem(icon: Icon(Icons.mood_bad), label: "Sad"),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "Study"),
          BottomNavigationBarItem(icon: Icon(Icons.male), label: "Male"),
        ],
      ),
    );
  }
}

class FavoritesPage extends StatefulWidget {
  final List<Map<String, String>> favorites;
  const FavoritesPage({super.key, required this.favorites});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  Widget build(BuildContext context) {
    final favs = widget.favorites;
    return Scaffold(
      appBar: AppBar(title: const Text("Favorite Quotes")),
      body: favs.isEmpty
          ? const Center(child: Text("No favorites yet"))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favs.length,
              itemBuilder: (context, index) {
                final quote = favs[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    title: Text('"${quote["text"]}"'),
                    subtitle: Text("- ${quote["author"]}"),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          favs.removeAt(index);
                        });
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
