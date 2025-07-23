import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:shubham_app/utils/utils.dart';

class ExpandableWidget extends StatefulWidget {
  final String? content;
  final int maxLines;

  const ExpandableWidget({
    super.key,
    required this.content,
    this.maxLines = 1,
  });

  @override
  State<ExpandableWidget> createState() => _ExpandableWidgetState();
}

class _ExpandableWidgetState extends State<ExpandableWidget> {
  bool _expanded = false;
  bool _showSeeMore = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkTextOverflow());
  }

  void _checkTextOverflow() {
    final span = TextSpan(
      text: widget.content ?? '',
      style: const TextStyle(
        fontSize: 14.0,
        fontFamily: medium,
        color: Colors.black,
      ),
    );
    final tp = TextPainter(
      text: span,
      maxLines: widget.maxLines,
      textDirection: TextDirection.ltr,
    );
    tp.layout(maxWidth: MediaQuery.of(context).size.width);

    if (tp.didExceedMaxLines) {
      setState(() {
        _showSeeMore = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    const defaultStyle = TextStyle(
      fontSize: 11.0,
      fontFamily: regular,
      color: Colors.black
    );

    const linkStyle = TextStyle(
      fontSize: 13.0,
      fontFamily: medium,
      color: Palette.appButtonColor,
    );

    return RichText(
      text: TextSpan(
        style: defaultStyle,
        children: [
          TextSpan(
            text: _expanded || !_showSeeMore
                ? widget.content
                : _trimToMaxLines(context, widget.content ?? '', widget.maxLines),
          ),
          if (_showSeeMore)
            TextSpan(
              text: _expanded ? '  See Less' : '... See More',
              style: linkStyle,
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  setState(() {
                    _expanded = !_expanded;
                  });
                },
            ),
          // if (_showSeeMore)
          //   WidgetSpan(
          //     alignment: PlaceholderAlignment.middle,
          //     child: Icon(
          //       _expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
          //       size: 16,
          //       color: Colors.blue,
          //     ),
          //   ),
        ],
      ),
    );
  }

  String _trimToMaxLines(BuildContext context, String text, int maxLines) {
    // Rough approximation: trim the text by characters
    final span = TextSpan(text: text, style: const TextStyle(fontSize: 11));
    final tp = TextPainter(
      text: span,
      maxLines: maxLines,
      textDirection: TextDirection.ltr,
    );

    int end = text.length;
    while (end > 0) {
      final testSpan = TextSpan(text: text.substring(0, end) + '...', style: const TextStyle(fontSize: 11));
      final testTp = TextPainter(
        text: testSpan,
        maxLines: maxLines,
        textDirection: TextDirection.ltr,
      );
      testTp.layout(maxWidth: MediaQuery.of(context).size.width);

      if (!testTp.didExceedMaxLines) {
        return text.substring(0, end);
      }
      end--;
    }

    return text;
  }
}
