import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

import 'package:syzygy/sword_component.dart';

/// Entry point: Flutter runs this and shows the game in a [GameWidget].
void main() {
  runApp(GameWidget(game: MyGame()));
}

/// The game: background color + one camera + one [World] where gameplay lives.
///
/// We use a **fixed resolution** (800×600) so “where is the middle of the screen?”
/// stays simple while you learn. The camera is set up so **world point (0, 0) is the
/// center of the screen** — that is Flame’s default for [CameraComponent].
class MyGame extends FlameGame {
  MyGame()
      : super(
          world: MyWorld(),
          camera: CameraComponent.withFixedResolution(
            width: 800,
            height: 600,
          ),
        );

  @override
  Color backgroundColor() => Colors.green;
}

/// Everything you “place in the level” should be added here (or under a child of [World]).
class MyWorld extends World {
  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // How far apart the two swords sit (world units ≈ pixels at zoom 1).
    const gap = 140.0;

    // With the default camera, the middle of the screen is world position (0, 0).
    // Anchor.center means the sprite’s middle sits exactly on that position.
    await add(
      SwordSprite()
        ..anchor = Anchor.center
        ..position = Vector2(-gap / 2, 0),
    );
    await add(
      OutlinedSword(anchor: Anchor.center)
        ..position = Vector2(gap / 2, 0),
    );
  }
}
