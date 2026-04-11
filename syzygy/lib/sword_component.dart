import 'package:flame/components.dart';
import 'package:flame/post_process.dart';

import 'package:syzygy/outline_postprocess.dart';

/// One sword image from [assets/images/sword.png], scaled so it is not huge on screen.
///
/// High‑resolution PNGs are many pixels tall; we pick a **target height** and keep aspect ratio.
class SwordSprite extends SpriteComponent {
  static const double targetHeightOnScreen = 96;

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load('sword.png');
    final original = sprite!.srcSize;
    final scale = targetHeightOnScreen / original.y;
    size = Vector2(original.x * scale, original.y * scale);
  }
}

/// Wraps a [SwordSprite] and draws the outline shader on top of what was rendered.
///
/// [PostProcessComponent] first draws its children to a texture, then runs [OutlinePostProcess].
class OutlinedSword extends PostProcessComponent<OutlinePostProcess> {
  OutlinedSword({super.position, super.anchor})
      : super(
          children: [
            SwordSprite()..anchor = Anchor.center,
          ],
          postProcess: OutlinePostProcess(
            anchor: anchor ?? Anchor.center,
          ),
        );
}
