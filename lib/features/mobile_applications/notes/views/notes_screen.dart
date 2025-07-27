import 'package:flutter/material.dart';
import 'package:jay_jawalkar/constants/base_app.dart';

class NotesScreen extends StatefulWidget {
  final double frameHeight;
  final double frameAspectRatio;
  final double frameWidth;
  final VoidCallback onBack;
  const NotesScreen({
    super.key,
    required this.frameHeight,
    required this.frameAspectRatio,
    required this.frameWidth,
    required this.onBack,
  });

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  int _currentView = 0; // 0: Folders, 1: Notes List, 2: Note Detail
  int _selectedFolderIndex = 0;
  Note? _selectedNote;
  bool _isSearching = false;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  final FocusNode _noteFocusNode = FocusNode();

  List<Folder> folders = [
    Folder(
      name: 'All iCloud',
      count: 8,
      icon: Icons.cloud,
      color: Colors.blue,
      notes: [
        Note(
          title: 'Welcome to Notes!',
          content:
              'Welcome to Notes!\n\nThis is your first note. You can create new notes by tapping the compose button.',
          lastModified: DateTime.now().subtract(const Duration(days: 2)),
        ),
        Note(
          title: 'Shopping List',
          content:
              'Shopping List\n\n• Apples\n• Bread\n• Milk\n• Eggs\n• Chicken\n• Rice',
          lastModified: DateTime.now().subtract(const Duration(days: 1)),
        ),
        Note(
          title: 'Meeting Notes',
          content:
              'Meeting Notes - Project Review\n\n• Discussed project timeline\n• Reviewed budget allocations\n• Next meeting scheduled for Friday',
          lastModified: DateTime.now().subtract(const Duration(hours: 3)),
        ),
        Note(
          title: 'Travel Plans',
          content:
              'Travel Plans - Summer Vacation\n\nDestination: Hawaii\nDates: July 15-22\nFlight: UA 123\nHotel: Grand Resort',
          lastModified: DateTime.now().subtract(const Duration(days: 5)),
        ),
      ],
    ),
    Folder(
      name: 'Notes',
      count: 4,
      icon: Icons.note,
      color: Colors.orange,
      notes: [],
    ),
    Folder(
      name: 'Recently Deleted',
      count: 2,
      icon: Icons.delete_outline,
      color: Colors.red,
      notes: [
        Note(
          title: 'Old Note',
          content: 'This note was deleted.',
          lastModified: DateTime.now().subtract(const Duration(days: 7)),
        ),
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    // Copy notes to the Notes folder
    folders[1].notes = List.from(folders[0].notes);
  }

  @override
  Widget build(BuildContext context) {
    return BaseAppScreen(
      frameHeight: widget.frameHeight,
      frameWidth: widget.frameWidth,
      frameAspectRatio: widget.frameAspectRatio,
      title: '',
      onBack: widget.onBack,
      child: _buildCurrentView(),
    );
  }

  Widget _buildCurrentView() {
    switch (_currentView) {
      case 0:
        return _buildFoldersView();
      case 1:
        return _buildNotesListView();
      case 2:
        return _buildNoteDetailView();
      default:
        return _buildFoldersView();
    }
  }

  Widget _buildFoldersView() {
    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Folders',
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.blue),
                onPressed: () {},
              ),
            ],
          ),
        ),
        // Search Bar
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(10),
          ),
          child: TextField(
            controller: _searchController,
            decoration: const InputDecoration(
              icon: Icon(Icons.search, color: Colors.grey),
              hintText: 'Search',
              border: InputBorder.none,
            ),
            onChanged: (query) {
              setState(() {
                _searchQuery = query;
                _isSearching = query.isNotEmpty;
              });
            },
          ),
        ),
        const SizedBox(height: 20),
        // Folders List
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: folders.length,
            itemBuilder: (context, index) {
              final folder = folders[index];
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedFolderIndex = index;
                    _currentView = 1;
                  });
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: folder.color,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(folder.icon, color: Colors.white, size: 18),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          folder.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Text(
                        '${folder.notes.length}',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                      const Icon(Icons.chevron_right, color: Colors.grey),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildNotesListView() {
    final currentFolder = folders[_selectedFolderIndex];
    final filteredNotes =
        _isSearching
            ? currentFolder.notes
                .where(
                  (note) =>
                      note.title.toLowerCase().contains(
                        _searchQuery.toLowerCase(),
                      ) ||
                      note.content.toLowerCase().contains(
                        _searchQuery.toLowerCase(),
                      ),
                )
                .toList()
            : currentFolder.notes;

    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    _currentView = 0;
                    _isSearching = false;
                    _searchQuery = '';
                    _searchController.clear();
                  });
                },
                child: const Icon(Icons.arrow_back_ios, color: Colors.blue),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  currentFolder.name,
                  style: const TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.more_horiz, color: Colors.blue),
                onPressed: () {},
              ),
            ],
          ),
        ),
        // Search Bar
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(10),
          ),
          child: TextField(
            controller: _searchController,
            decoration: const InputDecoration(
              icon: Icon(Icons.search, color: Colors.grey),
              hintText: 'Search',
              border: InputBorder.none,
            ),
            onChanged: (query) {
              setState(() {
                _searchQuery = query;
                _isSearching = query.isNotEmpty;
              });
            },
          ),
        ),
        const SizedBox(height: 20),
        // Notes List
        Expanded(
          child:
              filteredNotes.isEmpty
                  ? const Center(
                    child: Text(
                      'No Notes',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  )
                  : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filteredNotes.length,
                    itemBuilder: (context, index) {
                      final note = filteredNotes[index];
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedNote = note;
                            _noteController.text = note.content;
                            _currentView = 2;
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      note.title,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Text(
                                    _formatDate(note.lastModified),
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                note.content.replaceAll('\n', ' '),
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
        ),
        // Compose Button
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${filteredNotes.length} Notes',
                style: const TextStyle(color: Colors.grey),
              ),
              FloatingActionButton(
                onPressed: _createNewNote,
                backgroundColor: Colors.orange,
                child: const Icon(Icons.edit, color: Colors.white),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNoteDetailView() {
    if (_selectedNote == null) return Container();

    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  _saveNote();
                  setState(() {
                    _currentView = 1;
                  });
                },
                child: const Icon(Icons.arrow_back_ios, color: Colors.blue),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.share, color: Colors.blue),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.blue),
                onPressed: _deleteNote,
              ),
            ],
          ),
        ),
        // Note Editor
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: _noteController,
              focusNode: _noteFocusNode,
              maxLines: null,
              expands: true,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'Start writing...',
                hintStyle: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              style: const TextStyle(fontSize: 18, height: 1.4),
              textAlignVertical: TextAlignVertical.top,
            ),
          ),
        ),
      ],
    );
  }

  void _createNewNote() {
    final newNote = Note(
      title: 'New Note',
      content: '',
      lastModified: DateTime.now(),
    );

    setState(() {
      folders[_selectedFolderIndex].notes.insert(0, newNote);
      _selectedNote = newNote;
      _noteController.text = '';
      _currentView = 2;
    });

    // Auto-focus on the text field
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _noteFocusNode.requestFocus();
    });
  }

  void _saveNote() {
    if (_selectedNote != null && _noteController.text.isNotEmpty) {
      final lines = _noteController.text.split('\n');
      final title = lines.first.isEmpty ? 'New Note' : lines.first;

      setState(() {
        _selectedNote!.title =
            title.length > 50 ? '${title.substring(0, 50)}...' : title;
        _selectedNote!.content = _noteController.text;
        _selectedNote!.lastModified = DateTime.now();
      });
    }
  }

  void _deleteNote() {
    if (_selectedNote != null) {
      setState(() {
        folders[_selectedFolderIndex].notes.remove(_selectedNote);
        _currentView = 1;
        _selectedNote = null;
      });
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      final hour = date.hour;
      final minute = date.minute;
      final ampm = hour >= 12 ? 'PM' : 'AM';
      final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
      return '$displayHour:${minute.toString().padLeft(2, '0')} $ampm';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      return weekdays[date.weekday - 1];
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}

class Folder {
  String name;
  int count;
  IconData icon;
  Color color;
  List<Note> notes;

  Folder({
    required this.name,
    required this.count,
    required this.icon,
    required this.color,
    required this.notes,
  });
}

class Note {
  String title;
  String content;
  DateTime lastModified;

  Note({
    required this.title,
    required this.content,
    required this.lastModified,
  });
}
