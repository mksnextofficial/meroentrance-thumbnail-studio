part of 'main.dart';

bool isEngineering(J course) =>
    str(obj(course['catalogue'])['category']).isNotEmpty &&
    obj(course['catalogue'])['category'] != 'school';

class EngineeringCategoryCard extends StatelessWidget {
  const EngineeringCategoryCard({super.key});
  @override
  Widget build(BuildContext context) => Column(
    children: app.catalogueCategories.map((category) {
      final id = str(category['id']);
      final count = app.courses
          .where((c) => obj(c['catalogue'])['category'] == id)
          .length;
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Card(
          clipBehavior: Clip.antiAlias,
          child: ListTile(
            contentPadding: const EdgeInsets.all(18),
            onTap: () => go(
              context,
              EngineeringPage(
                categoryId: id,
                categoryTitle: str(category['title']),
              ),
            ),
            leading: CircleAvatar(
              radius: 28,
              backgroundColor: navy,
              foregroundImage:
                  str(category['thumbnail_url']).startsWith('https://')
                  ? NetworkImage(str(category['thumbnail_url']))
                  : null,
              child: Icon(
                id == 'engineering'
                    ? Icons.engineering_rounded
                    : Icons.school_outlined,
                color: gold,
                size: 30,
              ),
            ),
            title: Text(
              str(category['title']),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            subtitle: Text('$count subjects · ${str(category['description'])}'),
            trailing: const Icon(Icons.arrow_forward_rounded),
          ),
        ),
      );
    }).toList(),
  );
}

class EngineeringPage extends StatefulWidget {
  final String categoryId, categoryTitle;
  final bool embedded;
  const EngineeringPage({
    super.key,
    this.categoryId = 'engineering',
    this.categoryTitle = 'Engineering',
    this.embedded = false,
  });
  @override
  State<EngineeringPage> createState() => _EngineeringPageState();
}

class _EngineeringPageState extends State<EngineeringPage> {
  final search = TextEditingController();
  String group = 'All subjects';
  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: app,
    builder: (context, _) {
      if (!app.categoryVisible(widget.categoryId)) {
        return Scaffold(
          appBar: widget.embedded
              ? null
              : AppBar(title: const Text('My learning')),
          body: PageList(
            refresh: () => app.refreshCategoryNavigation(force: true),
            children: const [
              Text(
                'Your available learning options have changed. Choose a learning path from Home.',
              ),
            ],
          ),
        );
      }
      final all = app.courses
          .where((c) => obj(c['catalogue'])['category'] == widget.categoryId)
          .toList();
      final groups = [
        'All subjects',
        ...all
            .map((c) => str(obj(c['catalogue'])['group']))
            .where((name) => name.trim().isNotEmpty)
            .toSet()
            .toList()
          ..sort(),
      ];
      // Admin regrouping must not strand the learner on a removed filter.
      if (!groups.contains(group)) group = 'All subjects';
      final filtered =
          all
              .where(
                (c) =>
                    (group == 'All subjects' ||
                        obj(c['catalogue'])['group'] == group) &&
                    str(c['subject'])
                        .toLowerCase()
                        .contains(search.text.trim().toLowerCase()),
              )
              .toList()
            ..sort((a, b) => str(a['subject']).compareTo(str(b['subject'])));
      return Scaffold(
        appBar: widget.embedded
            ? null
            : AppBar(title: Text(widget.categoryTitle)),
        body: PageList(
          refresh: app.refreshCatalogue,
          children: [
            if (widget.embedded && pathSelectorTrial)
              const LearningPathControl(),
            heading(
              context,
              'Build your next possibility.',
              '${all.length} subjects. Explore ${widget.categoryTitle.toLowerCase()} at your pace.',
            ),
            TextField(
              controller: search,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText:
                    'Search ${widget.categoryTitle.toLowerCase()} subjects',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: search.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear search',
                        onPressed: () => setState(search.clear),
                        icon: const Icon(Icons.close),
                      ),
              ),
            ),
            gap(16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: groups
                    .map(
                      (g) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(g),
                          selected: group == g,
                          onSelected: (_) => setState(() => group = g),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            gap(16),
            Text(
              '${filtered.length} subjects · Browse by topic',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const Text(
              'Choose a subject to see its chapters. Ask your admin to enroll you for video access.',
            ),
            gap(16),
            if (app.loading && all.isEmpty)
              const Center(child: CircularProgressIndicator()),
            if (app.catalogueError.isNotEmpty) Text(app.catalogueError),
            if (filtered.isEmpty && !app.loading)
              EmptyCard(
                'No subjects found',
                'Try a different name or topic group.',
                action: 'Reset filters',
                onAction: () => setState(() {
                  search.clear();
                  group = 'All subjects';
                }),
              ),
            LayoutBuilder(
              builder: (c, box) => Wrap(
                spacing: 16,
                runSpacing: 16,
                children: filtered.map((course) {
                  final columns = box.maxWidth >= 850
                      ? 3
                      : box.maxWidth >= 560
                      ? 2
                      : 1;
                  return SizedBox(
                    width: (box.maxWidth - 16 * (columns - 1)) / columns,
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => go(c, CoursePage(course: course)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            EngineeringCover(course: course),
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    str(course['subject']),
                                    style: Theme.of(c).textTheme.titleMedium,
                                  ),
                                  gap(6),
                                  Text(
                                    '${rows(obj(course['catalogue'])['chapters']).length} chapters · ${lessons(course).length} lessons',
                                  ),
                                  gap(8),
                                  const Row(
                                    children: [
                                      Icon(Icons.lock_outline, size: 16),
                                      SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          'Enrollment required',
                                          style: TextStyle(fontSize: 12),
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
                }).toList(),
              ),
            ),
          ],
        ),
      );
    },
  );
}

class EngineeringCover extends StatelessWidget {
  final J course;
  const EngineeringCover({super.key, required this.course});
  @override
  Widget build(BuildContext context) {
    final file = str(obj(course['catalogue'])['thumbnail']);
    final remote = str(obj(course['catalogue'])['thumbnail_url']);
    Widget fallback() => Image.asset(
      'assets/art/$file',
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => const ColoredBox(
        color: navy,
        child: Icon(Icons.school, color: gold, size: 70),
      ),
    );
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (remote.startsWith('https://'))
            Image.network(
              remote,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => fallback(),
            )
          else
            fallback(),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xA600245C), Color(0x0000245C)],
                stops: [0, 0.75],
              ),
            ),
          ),
          Positioned.fill(
            left: 16,
            top: 48,
            bottom: 54,
            right: 16,
            child: Align(
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: 0.57,
                heightFactor: 1,
                child: LayoutBuilder(
                  builder: (context, bounds) => FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      width: bounds.maxWidth,
                      child: Text(
                        str(course['subject']),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          height: 1.12,
                          fontWeight: FontWeight.w800,
                          shadows: [
                            Shadow(color: Color(0x66002050), blurRadius: 5),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const Positioned(
            top: 16,
            left: 16,
            child: Text(
              'MeroEntrance',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
          ),
          Positioned(
            left: 16,
            bottom: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: gold,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                str(obj(course['catalogue'])['category']).toUpperCase(),
                style: TextStyle(
                  color: navy,
                  fontWeight: FontWeight.w800,
                  fontSize: 11,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class EngineeringAccessCard extends StatefulWidget {
  final String courseId;
  const EngineeringAccessCard({super.key, required this.courseId});
  @override
  State<EngineeringAccessCard> createState() => _EngineeringAccessCardState();
}

class _EngineeringAccessCardState extends State<EngineeringAccessCard> {
  late Future<dynamic> access;
  @override
  void initState() {
    super.initState();
    refresh();
  }

  void refresh() {
    access = app.rpc('engineering_course_access', {
      'p_course': widget.courseId,
    }, false);
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<dynamic>(
    future: access,
    builder: (c, result) {
      final allowed = obj(result.data)['allowed'] == true;
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    allowed ? Icons.verified_outlined : Icons.lock_outline,
                    color: allowed ? teal : muted,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      allowed
                          ? 'You are enrolled'
                          : 'Admin enrollment required',
                      style: Theme.of(c).textTheme.titleMedium,
                    ),
                  ),
                ],
              ),
              gap(8),
              Text(
                result.hasError
                    ? 'Access could not be checked. Retry when connected.'
                    : allowed
                    ? 'Your active enrollment lets you watch this subject online.'
                    : 'Your admin must enroll your account in this subject or the category bundle before videos can play.',
              ),
              TextButton.icon(
                onPressed: () => setState(refresh),
                icon: const Icon(Icons.refresh),
                label: const Text('Refresh access'),
              ),
            ],
          ),
        ),
      );
    },
  );
}
