import 'package:flutter/material.dart';
import 'package:mangapp/commons/constants.dart';
import 'package:mangapp/commons/image_widget.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({Key? key}) : super(key: key);

  static const String _name = 'Maguire';
  static const String _handle = '@maguire.reads';
  static const String _avatar =
      'https://i.pravatar.cc/300?img=12';
  static const String _bio =
      'Avid manga reader and casual collector. I love action and '
      'supernatural stories, and I am always on the hunt for the next '
      'great series to binge.';

  static const List<String> _favouriteGenres = [
    'Action',
    'Supernatural',
    'Fantasy',
    'Shounen',
    'Psychological',
  ];

  static const List<List<String>> _stats = [
    ['128', 'Reading'],
    ['57', 'Favourites'],
    ['340', 'Completed'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        title: Text(
          'About Me',
          style: Theme.of(context)
              .textTheme
              .headline6
              ?.copyWith(color: Colors.black87),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfile(context),
            const SizedBox(height: defaultPadding),
            _buildStats(context),
            const SizedBox(height: defaultPadding),
            _buildSection(
              context,
              title: 'Bio',
              child: Text(
                _bio,
                style: Theme.of(context).textTheme.bodyText2?.copyWith(
                      color: Colors.blueGrey,
                      height: 1.5,
                    ),
              ),
            ),
            const SizedBox(height: defaultPadding),
            _buildSection(
              context,
              title: 'Favourite Genres',
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _favouriteGenres
                    .map((genre) => _buildTag(context, genre))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfile(BuildContext context) {
    return Center(
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: const SizedBox(
              width: 120,
              height: 120,
              child: ImageWidget(
                _avatar,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _name,
            style: Theme.of(context).textTheme.headline6,
          ),
          const SizedBox(height: 4),
          Text(
            _handle,
            style: Theme.of(context).textTheme.subtitle2?.copyWith(
                  color: Colors.blueGrey,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildStats(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(defaultCorner),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: _stats
              .map(
                (stat) => Column(
                  children: [
                    Text(
                      stat[0],
                      style: Theme.of(context).textTheme.headline6?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      stat[1],
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.blueGrey,
                          ),
                    ),
                  ],
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.subtitle1?.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        child,
      ],
    );
  }

  Widget _buildTag(BuildContext context, String title) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(100),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        title,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.blueGrey,
            ),
      ),
    );
  }
}
