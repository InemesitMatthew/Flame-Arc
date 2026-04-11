import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/extensions.dart';
import 'package:flame/post_process.dart';
import 'package:flutter/material.dart';

/// Shader step: take the children drawn to an image, run [outline.frag], draw the result.
///
/// Uniform order must match [assets/shaders/outline.frag]: `uSize`, `uOutlineWidth`, `uOutlineColor`, then sampler.
class OutlinePostProcess extends PostProcess {
  OutlinePostProcess({
    this.outlineWidth = 7,
    this.outlineColor = Colors.purpleAccent,
    this.anchor = Anchor.center,
  });

  final double outlineWidth;
  Color outlineColor;
  final Anchor anchor;

  late final FragmentProgram _program;
  late final FragmentShader _shader = _program.fragmentShader();
  late final Paint _paint = Paint()..shader = _shader;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _program = await FragmentProgram.fromAsset('assets/shaders/outline.frag');
  }

  @override
  void postProcess(Vector2 size, Canvas canvas) {
    final snapshot = rasterizeSubtree();

    _shader.setFloatUniforms((uniforms) {
      uniforms
        ..setVector(size)
        ..setFloat(outlineWidth)
        ..setVector(
          Vector4(
            outlineColor.r,
            outlineColor.g,
            outlineColor.b,
            outlineColor.a,
          ),
        );
    });
    _shader.setImageSampler(0, snapshot);

    canvas
      ..save()
      ..translate(-size.x * anchor.x, -size.y * anchor.y)
      ..drawRect(Offset.zero & size.toSize(), _paint)
      ..restore();
  }
}
