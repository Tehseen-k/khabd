import 'package:flutter/material.dart';

class PolicyEditableScreen extends StatefulWidget {
  final String title;
  final String initialText;
  final void Function(String)? onSave;
  const PolicyEditableScreen({Key? key, required this.title, required this.initialText, this.onSave}) : super(key: key);

  @override
  State<PolicyEditableScreen> createState() => _PolicyEditableScreenState();
}

class _PolicyEditableScreenState extends State<PolicyEditableScreen> {
  bool isEditing = false;
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialText);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF323b40),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              height: 2,
              color: Colors.white.withOpacity(0.4),
            ),
            const SizedBox(height: 32),
            Expanded(
              child: isEditing
                  ? TextField(
                      controller: _controller,
                      maxLines: null,
                      expands: true,
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFF323b40),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Color(0xFFc89849)),
                        ),
                        contentPadding: const EdgeInsets.all(18),
                      ),
                    )
                  : SingleChildScrollView(
                      child: Text(
                        _controller.text,
                        style: const TextStyle(color: Colors.white, fontSize: 18, height: 1.6),
                      ),
                    ),
            ),
            const SizedBox(height: 24),
            Align(
              alignment: Alignment.center,
              child: ElevatedButton(
                onPressed: () {
                  if (isEditing) {
                    setState(() => isEditing = false);
                    if (widget.onSave != null) widget.onSave!(_controller.text);
                  } else {
                    setState(() => isEditing = true);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFc89849),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                ),
                child: Text(
                  isEditing ? 'Save' : 'Edit',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
} 