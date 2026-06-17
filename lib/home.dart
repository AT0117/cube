import 'package:flutter/material.dart';
import 'package:three_js/three_js.dart' as three;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late three.ThreeJS threeJS;
  late three.Mesh cube;

  Future<void> setup3d() async {
    threeJS.scene = three.Scene();
    threeJS.camera = three.PerspectiveCamera(
      75,
      threeJS.width / threeJS.height,
      0.1,
      1000,
    );
    threeJS.camera.position.z = 5;

    threeJS.scene.add(three.AmbientLight(0xffffff, 0.5));

    var sun = three.DirectionalLight(0xffffff, 2.5);
    sun.position.setValues(5.0, 5.0, 5.0);
    threeJS.scene.add(sun);

    var geometry = three.BoxGeometry(2, 2, 2);
    var material = three.MeshStandardMaterial({
      three.MaterialProperty.color: 0x00ff00,
      three.MaterialProperty.roughness: 0.2,
      three.MaterialProperty.metalness: 0.8,
    });
    cube = three.Mesh(geometry, material);

    threeJS.scene.add(cube);

    threeJS.addAnimationEvent((dt) {
      cube.rotation.x += 0.01;
      cube.rotation.y += 0.01;
    });
  }

  @override
  void initState() {
    super.initState();
    threeJS = three.ThreeJS(
      onSetupComplete: () {
        setState(() {});
      },
      setup: setup3d,
    );
  }

  @override
  void dispose() {
    threeJS.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: SizedBox(width: 300, height: 300, child: threeJS.build()),
      ),
    );
  }
}
