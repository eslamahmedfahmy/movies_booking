import 'package:material_ui/material_ui.dart';
import 'package:movies_booking/models/movie_model.dart';
import 'package:movies_booking/widgets/glass_icon_button.dart';
import 'package:movies_booking/widgets/movie_card.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            GlassIconButton(
              tooltip: 'Search movies',
              onTap: () => showSearch<void>(context: context, delegate: MovieSearchDelegate()),
              icon: const Icon(Icons.search, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

class MovieSearchDelegate extends SearchDelegate<void> {
  @override
  ThemeData appBarTheme(BuildContext context) => ThemeData.dark(useMaterial3: true);

  @override
  List<Widget> buildActions(BuildContext context) =>
      [if (query.isNotEmpty) IconButton(tooltip: 'Clear', icon: const Icon(Icons.clear), onPressed: () => query = '')];

  @override
  Widget buildLeading(BuildContext context) =>
      IconButton(tooltip: 'Back', icon: const Icon(Icons.arrow_back), onPressed: () => close(context, null));

  @override
  Widget buildResults(BuildContext context) => _list(context);

  @override
  Widget buildSuggestions(BuildContext context) => _list(context);

  Widget _list(BuildContext context) {
    final q = query.trim().toLowerCase();
    final found = movies.where((m) => m.name.toLowerCase().contains(q)).toList();
    if (found.isEmpty) return const Center(child: Text('No movies found'));
    return ListView(
      children: [
        for (final m in found)
          ListTile(
            title: Text(m.name),
            leading: SizedBox(width: 40, child: Image.network(m.image, fit: BoxFit.cover, cacheWidth: 120, errorBuilder: (_, __, ___) => const Icon(Icons.movie_outlined))),
            onTap: () => MovieCard.open(context, m),
          ),
      ],
    );
  }
}
