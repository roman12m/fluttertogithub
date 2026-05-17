import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class StudyRoadmapPage extends StatefulWidget {
  const StudyRoadmapPage({super.key});

  @override
  State<StudyRoadmapPage> createState() => _StudyRoadmapPageState();
}

class _StudyRoadmapPageState extends State<StudyRoadmapPage> {
  final supabase = Supabase.instance.client;
  final _topicController = TextEditingController();
  bool _isLoading = false;
  List<Map<String, dynamic>> _roadmapList = [];

  @override
  void initState() {
    super.initState();
    _fetchRoadmap();
  }

  @override
  void dispose() {
    _topicController.dispose();
    super.dispose();
  }

  Future<void> _fetchRoadmap() async {
    setState(() => _isLoading = true);
    try {
      final userId = supabase.auth.currentUser?.id;

      final data = await supabase
          .from('studyRoadmap')
          .select()
          .eq('user_id', userId as Object)
          .order('created_at', ascending: false);

      setState(() {
        _roadmapList = List<Map<String, dynamic>>.from(data);
      });
    } catch (e) {
      _showSnackBar("Error fetching data: $e", Colors.redAccent);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _addTopic() async {
    if (_topicController.text.trim().isEmpty) return;

    try {
      final userId = supabase.auth.currentUser?.id;
      await supabase.from('studyRoadmap').insert({
        'topic_name': _topicController.text.trim(),
        'status': 'Learning',
        'user_id': userId,
      });

      _topicController.clear();
      if (!mounted) return;
      Navigator.pop(context);
      _fetchRoadmap();
      _showSnackBar("Topic added successfully!", Colors.green);
    } catch (e) {
      _showSnackBar("Error adding topic: $e", Colors.redAccent);
    }
  }

  Future<void> _updateStatus(String id, String currentStatus) async {
    final newStatus = currentStatus == 'Learning' ? 'Completed' : 'Learning';

    try {
      await supabase
          .from('studyRoadmap')
          .update({'status': newStatus}).eq('id', id);

      _fetchRoadmap();
      _showSnackBar("Status updated to $newStatus", Colors.indigo);
    } catch (e) {
      _showSnackBar("Error updating status: $e", Colors.redAccent);
    }
  }

  Future<void> _deleteTopic(String id) async {
    try {
      await supabase.from('studyRoadmap').delete().eq('id', id);
      _fetchRoadmap();
      _showSnackBar("Topic removed!", Colors.orange);
    } catch (e) {
      _showSnackBar("Error deleting topic: $e", Colors.redAccent);
    }
  }

  void _showSnackBar(String message, Color color) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
            Text(message, style: const TextStyle(fontWeight: FontWeight.w600)),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Row(
          children: [
            Icon(Icons.edit_note, color: Colors.indigo, size: 28),
            SizedBox(width: 10),
            Text("Add New Topic",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
          ],
        ),
        content: TextField(
          controller: _topicController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: "e.g., DFA, SQL, Flutter Widget",
            hintStyle: TextStyle(color: Colors.grey.shade400),
            filled: true,
            fillColor: Colors.grey.shade50,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.grey.shade200, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Colors.indigo, width: 2),
            ),
          ),
        ),
        actionsPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel",
                style: TextStyle(
                    color: Colors.grey.shade600, fontWeight: FontWeight.w600)),
          ),
          ElevatedButton(
            onPressed: _addTopic,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            child: const Text("Add Topic",
                style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          "Study Roadmap",
          style: TextStyle(
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 0.5),
        ),
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.indigo, Colors.purple],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.indigo),
              ),
            )
          : _roadmapList.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.indigo.withOpacity(0.05),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.import_contacts_rounded,
                            size: 80, color: Colors.indigo.withOpacity(0.4)),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "No topics added yet!",
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Click the '+' button below to start\nplanning your study roadmap.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade500,
                            height: 1.4),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  itemCount: _roadmapList.length,
                  itemBuilder: (context, index) {
                    final item = _roadmapList[index];
                    final bool isCompleted = item['status'] == 'Completed';

                    return Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      decoration: BoxDecoration(
                        color: Colors.indigo.withOpacity(0.03),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.indigo.withOpacity(0.1),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.01),
                            spreadRadius: 1,
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Theme(
                          data: Theme.of(context)
                              .copyWith(splashColor: Colors.transparent),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            leading: GestureDetector(
                              onTap: () => _updateStatus(
                                  item['id'].toString(), item['status']),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.bounceIn,
                                decoration: BoxDecoration(
                                  color: isCompleted
                                      ? Colors.green.withOpacity(0.1)
                                      : Colors.transparent,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  isCompleted
                                      ? Icons.check_circle_rounded
                                      : Icons.radio_button_unchecked_rounded,
                                  color: isCompleted
                                      ? Colors.green
                                      : Colors.grey.shade400,
                                  size: 30,
                                ),
                              ),
                            ),
                            title: Text(
                              item['topic_name'],
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration
                                    .none,
                                color: isCompleted
                                    ? Colors.green.shade900
                                    : Colors.blueGrey.shade900,
                              ),
                            ),
                            subtitle: Align(
                              alignment: Alignment.centerLeft,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                margin: const EdgeInsets.only(top: 8),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: isCompleted
                                      ? Colors.green.withOpacity(0.15)
                                      : Colors.orange.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  item['status'],
                                  style: TextStyle(
                                    color: isCompleted
                                        ? Colors.green.shade800
                                        : Colors.orange.shade800,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                            ),
                            trailing: IconButton(
                              icon: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.red.withOpacity(0.05),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.delete_outline_rounded,
                                    color: Colors.red, size: 22),
                              ),
                              onPressed: () =>
                                  _deleteTopic(item['id'].toString()),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [Colors.indigo, Colors.purple],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.indigo.withOpacity(0.3),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: _showAddDialog,
          backgroundColor: Colors.transparent,
          elevation: 0,
          highlightElevation: 0,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: const Icon(Icons.add_rounded, color: Colors.white, size: 30),
        ),
      ),
    );
  }
}
