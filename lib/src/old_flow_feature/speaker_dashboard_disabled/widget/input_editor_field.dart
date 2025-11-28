import 'dart:async';

import 'package:components/common_widget/app_container.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' hide Text;

class TalkDescriptionEditor extends StatefulWidget {
  final QuillController controller;
  final int wordLimit;
  final int height;

  const TalkDescriptionEditor(
      {super.key,
      required this.controller,
      required this.wordLimit,
      required this.height});

  @override
  _TalkDescriptionEditorState createState() => _TalkDescriptionEditorState();
}

class _TalkDescriptionEditorState extends State<TalkDescriptionEditor> {
  late final StreamSubscription _sub;

  int _currentWordCount() {
    final plain = widget.controller.document.toPlainText().trim();
    if (plain.isEmpty) return 0;
    return plain.split(RegExp(r'\s+')).length;
  }

  @override
  void initState() {
    super.initState();
    // Listen to any document change and rebuild
    // _sub = _controller.changes.listen((_) => setState(() {}));

    // Listen for any local change to the document.
    /*_sub = widget.controller.document.changes.listen((event) {
      final changeSource = event.source;
      if (changeSource == ChangeSource.local) {
        final count = _currentWordCount();

        // If we've gone over the limit, undo that last change immediately.
        if (count > widget.wordLimit) {
          //   widget.controller.undo();

          // Optional: give user feedback
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Maximum ${widget.wordLimit} words allowed.',
              ),
              duration: Duration(seconds: 1),
            ),
          );
        }
      }

      // Update word-count display on every change
      setState(() {});
    });*/
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppContainer(
          padding: EdgeInsets.zero,
          showShadow: false,
          borderColor: Colors.grey.shade400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // The editor box
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                ),
                height: widget.height - 65,
                child: QuillEditor.basic(
                  controller: widget.controller,
                  scrollController: ScrollController(),
                  config: const QuillEditorConfig(
                    scrollable: true,
                    expands: false,
                    autoFocus: false,

                  ),
                ),
              ),
              // Toolbar
              QuillSimpleToolbar(
                controller: widget.controller,
                config: QuillSimpleToolbarConfig(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.red,
                  ),
                  showAlignmentButtons: true,
                  showColorButton: true,
                  showLink: true,
                  multiRowsDisplay: true,
                  showBoldButton: true,
                  showSubscript: false,
                  showSuperscript: false,
                  showBackgroundColorButton: false,
                  showSearchButton: false,
                  showHeaderStyle: false,
                  showFontFamily: false,
                  showFontSize: false,
                  showUndo: false,
                  showRedo: false,
                  showCodeBlock: false,
                  showInlineCode: false,
                  showQuote: false,
                  showListCheck: false,
                  showClearFormat: false,
                  toolbarSize: 14,
                ),
              ),
            ],
          ),
        ),
        gapH4,
        // Word count / limit
        StreamBuilder<DocChange>(
          stream: widget.controller.document.changes,
          builder: (context, snap) {
            final count = _currentWordCount();
            return Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Limit: $count / ${widget.wordLimit} words',
                style: TextStyle(
                  color: count > (widget.wordLimit)
                      ? Colors.red
                      : Colors.grey.shade600,
                  fontSize: 12,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
