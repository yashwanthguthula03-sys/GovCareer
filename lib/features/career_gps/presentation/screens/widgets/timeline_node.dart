import 'package:flutter/material.dart';

class TimelineNode extends StatelessWidget {
  final String title;
  final bool isCompleted;
  final bool isCurrent;
  final bool isLast;

  const TimelineNode({
    super.key,
    required this.title,
    this.isCompleted = false,
    this.isCurrent = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    // Determine colors
    final Color nodeColor;
    final Color lineColor;
    if (isCompleted) {
      nodeColor = theme.primaryColor;
      lineColor = theme.primaryColor;
    } else if (isCurrent) {
      nodeColor = theme.primaryColor;
      lineColor = theme.colorScheme.outline.withOpacity(0.5);
    } else {
      nodeColor = theme.colorScheme.outline.withOpacity(0.5);
      lineColor = theme.colorScheme.outline.withOpacity(0.5);
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Left Column: Node & Line
          SizedBox(
            width: 48,
            child: Column(
              children: [
                // Node Circle
                Container(
                  width: 20,
                  height: 20,
                  margin: const EdgeInsets.only(top: 24),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isCompleted ? nodeColor : theme.colorScheme.surface,
                    border: Border.all(
                      color: nodeColor,
                      width: 3,
                    ),
                  ),
                  child: isCompleted
                      ? const Icon(Icons.check, size: 12, color: Colors.white)
                      : null,
                ),
                // Connecting Line
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: lineColor,
                      margin: const EdgeInsets.only(top: 8),
                    ),
                  ),
                if (isLast)
                  const SizedBox(height: 24), // padding for the last item
              ],
            ),
          ),
          
          // Right Column: Content Card
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 12, right: 16),
              child: Card(
                elevation: isCurrent ? 4 : 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: isCurrent ? theme.primaryColor : theme.colorScheme.outline.withOpacity(0.2),
                    width: isCurrent ? 2 : 1,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (isCurrent) ...[
                        Text(
                          'IN PROGRESS',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                            color: theme.primaryColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                      ],
                      Text(
                        title,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: isCurrent || isCompleted ? FontWeight.bold : FontWeight.w500,
                          color: isCompleted || isCurrent ? theme.colorScheme.onSurface : theme.textTheme.labelLarge?.color,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
