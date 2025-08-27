import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/sprite.dart';
import 'package:flame_tiled/flame_tiled.dart';
import 'package:flutter/material.dart';
import 'dart:ui' as ui;

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GameWidget(game: FlameGame(world: MyWorld()));
  }
}

class MyWorld extends World {
  @override
  Future<void> onLoad() async {
    final tiledMap = await TiledComponent.load('Base_boy.tmx', Vector2.all(0));

    add(tiledMap);

    Sprite sprite = await Sprite.load('Sword_attack_with_shadow.png');
    ui.Image? image = sprite.image;

    var sheel = SpriteSheet.fromColumnsAndRows(
      image: image,
      columns: 8,
      rows: 4,
    );
    final runAnimation = sheel.createAnimation(
      row: 2,
      stepTime: 0.1,
      loop: true,
    );

    final player = SpriteAnimationComponent(
      animation: runAnimation,
      size: Vector2(32, 32),
    );

    add(player);
  }
}
