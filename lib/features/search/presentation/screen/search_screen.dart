import 'package:flutter/material.dart';
import 'package:karmakavya/core/theme/app_colors.dart';
import 'package:karmakavya/core/theme/app_text_style.dart';
import 'package:karmakavya/core/theme/dimension.dart';
import 'package:karmakavya/features/search/presentation/model/search_models.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  bool _showResults = false;

  List<SearchResult> get _filteredResults {
    if (_query.isEmpty) return [];
    return SearchRepository.searchResults
        .where((r) => r.title.toLowerCase().contains(_query.toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      body: SafeArea(
        child: Column(
          children: [
            _AppBar(),
            _SearchHeader(
              searchController: _searchController,
              onChanged: (v) {
                setState(() {
                  _query = v;
                  _showResults = v.isNotEmpty;
                });
              },
            ),
            Expanded(
              child: _showResults
                  ? _SearchResults(results: _filteredResults)
                  : _RecentSearches(),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        kPadding16,
        kPadding12,
        kPadding16,
        kPadding12,
      ),
      child: Row(
        children: [
          Text(
            'Search',
            style: context.textStyles.labelLarge?.copyWith(
              color: context.colors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          Icon(
            Icons.notifications_outlined,
            size: 22,
            color: context.colors.textSecondary,
          ),
          const SizedBox(width: kPadding12),
          CircleAvatar(
            radius: 16,
            backgroundColor: context.colors.divider?.withAlpha(60),
            child: Icon(
              Icons.person_outline_rounded,
              size: 18,
              color: context.colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchHeader extends StatelessWidget {
  const _SearchHeader({
    required this.searchController,
    required this.onChanged,
  });
  final TextEditingController searchController;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: kPadding16,
        vertical: kPadding12,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: context.colors.divider?.withAlpha(40),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 20,
                color: context.colors.textPrimary,
              ),
            ),
          ),
          const SizedBox(width: kPadding12),
          Expanded(
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: context.colors.divider?.withAlpha(40),
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextField(
                controller: searchController,
                onChanged: onChanged,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: 'Search karmakanda, purana, stotras ...',
                  hintStyle: context.textStyles.bodyMedium?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: kPadding12),
          Icon(Icons.mic, size: 22, color: context.colors.textSecondary),
        ],
      ),
    );
  }
}

class _RecentSearches extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: kPadding16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: kPadding12),
          Text(
            'Recent searches',
            style: context.textStyles.labelLarge?.copyWith(
              color: context.colors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: kPadding12),
          ...SearchRepository.recentSearches.map(
            (s) => _RecentSearchItem(text: s),
          ),
        ],
      ),
    );
  }
}

class _RecentSearchItem extends StatelessWidget {
  const _RecentSearchItem({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(Icons.history, size: 18, color: context.colors.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: context.textStyles.bodyMedium?.copyWith(
                color: context.colors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchResults extends StatelessWidget {
  const _SearchResults({required this.results});
  final List<SearchResult> results;

  @override
  Widget build(BuildContext context) {
    if (results.isEmpty) {
      return Center(
        child: Text(
          'No results found',
          style: context.textStyles.bodyMedium?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
      );
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: kPadding16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: kPadding12),
          Text(
            'Results showing for',
            style: context.textStyles.bodyMedium?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          const SizedBox(height: kPadding16),
          ...results.map((result) => _SearchResultItem(result: result)),
        ],
      ),
    );
  }
}

class _SearchResultItem extends StatelessWidget {
  const _SearchResultItem({required this.result});
  final SearchResult result;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.colors.divider?.withAlpha(20),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: context.colors.divider ?? Colors.grey.shade200,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: context.colors.brandColor?.withAlpha(20),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.book, size: 18, color: context.colors.brandColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  result.title,
                  style: context.textStyles.bodyMedium?.copyWith(
                    color: context.colors.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  result.category,
                  style: context.textStyles.caption?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
