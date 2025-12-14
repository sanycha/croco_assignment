import 'dart:async';

import 'package:crocobet/features/dashboard/domain/entities/bet_game.dart';
import 'package:crocobet/features/dashboard/presentation/cubit/live_updates_cubit.dart';
import 'package:crocobet/features/dashboard/presentation/cubit/live_updates_state.dart';
import 'package:crocobet/features/dashboard/presentation/widgets/odds_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Renders a single game tile with odds and handles live updates/highlighting.
class GameTile extends StatefulWidget {
  final BetGame game;
  final bool expanded;
  final VoidCallback onToggle;

  const GameTile({
    super.key,
    required this.game,
    required this.expanded,
    required this.onToggle,
  });

  @override
  State<GameTile> createState() => _GameTileState();
}

class _GameTileState extends State<GameTile> {
  late BetGame _game;
  bool _updated = false;
  bool _highlightActive = false;
  Timer? _highlightTimer;

  @override
  void initState() {
    super.initState();
    _game = widget.game;
  }

  /// Cancels any active highlight timer.
  @override
  void dispose() {
    _highlightTimer?.cancel();
    super.dispose();
  }

  /// Handles user toggling; resets visual indicators before delegating.
  void _handleToggle() {
    setState(() {
      _updated = false;
      _highlightActive = false;
    });
    widget.onToggle();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LiveUpdatesCubit, LiveUpdatesState>(
      listener: (context, state) {
        if (state.latest?.gameId == _game.gameId && state.latest != null) {
          setState(() {
            _game = state.latest!;
            if (widget.expanded) {
              _highlightActive = true;
              _updated = false;
            } else {
              _updated = true;
            }
          });
          if (widget.expanded) {
            _highlightTimer?.cancel();
            _highlightTimer = Timer(const Duration(milliseconds: 800), () {
              if (!mounted) return;
              setState(() {
                _highlightActive = false;
              });
            });
          }
        }
      },
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: _handleToggle,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${_game.homeTeam} vs ${_game.awayTeam}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (!widget.expanded && _updated)
                      Container(
                        width: 10,
                        height: 10,
                        margin: const EdgeInsets.only(right: 8),
                        decoration: const BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),
                      ),
                    if (!widget.expanded)
                      IconButton(
                        onPressed: _handleToggle,
                        icon: AnimatedRotation(
                          duration: const Duration(milliseconds: 180),
                          turns: widget.expanded ? 0.5 : 0,
                          child: const Icon(Icons.keyboard_arrow_down),
                        ),
                      ),
                  ],
                ),
                AnimatedCrossFade(
                  firstChild: const SizedBox.shrink(),
                  secondChild: Padding(
                    padding: const EdgeInsets.only(top: 8, bottom: 6),
                    child: OddsRow(
                      odds: _game.oddList,
                      highlight: widget.expanded && _highlightActive,
                    ),
                  ),
                  crossFadeState: widget.expanded
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 200),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
