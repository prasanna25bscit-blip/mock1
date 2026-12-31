import 'package:material_ui/material_ui.dart';

import '../models/safety_poster.dart';
import '../providers/posterly_provider.dart';
import '../routes/app_routes.dart';
import '../widgets/poster_card.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({
    super.key,
    this.initialCategory,
  });

  final PosterCategory? initialCategory;

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final TextEditingController _searchController = TextEditingController();
  PosterCategory? _selectedCategory;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
  }

  @override
  void didUpdateWidget(covariant LibraryScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialCategory != oldWidget.initialCategory) {
      setState(() => _selectedCategory = widget.initialCategory);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = PosterlyScope.of(context);
    final queryLower = _query.trim().toLowerCase();

    final filtered = controller.posters.where((poster) {
      final matchesCategory =
          _selectedCategory == null || poster.category == _selectedCategory;
      final matchesQuery = queryLower.isEmpty ||
          poster.title.toLowerCase().contains(queryLower) ||
          poster.summary.toLowerCase().contains(queryLower) ||
          poster.category.label.toLowerCase().contains(queryLower);
      return matchesCategory && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Poster Library')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search safety posters...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear search',
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      ),
              ),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: const Text('All'),
                    selected: _selectedCategory == null,
                    onSelected: (_) => setState(() => _selectedCategory = null),
                  ),
                ),
                ...PosterCategory.values.map((category) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(category.label),
                      selected: _selectedCategory == category,
                      onSelected: (_) => setState(() {
                        _selectedCategory =
                            _selectedCategory == category ? null : category;
                      }),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('No posters match your search.'),
                        const SizedBox(height: 12),
                        OutlinedButton.icon(
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              _query = '';
                              _selectedCategory = null;
                            });
                          },
                          icon: const Icon(Icons.filter_alt_off_rounded),
                          label: const Text('Clear filters'),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final poster = filtered[index];
                      return PosterCard(
                        poster: poster,
                        isLearned: controller.isLearned(poster.id),
                        isBookmarked: controller.isBookmarked(poster.id),
                        onTap: () => AppRoutes.openPosterDetail(context, poster),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
