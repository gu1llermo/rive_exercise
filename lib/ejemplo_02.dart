import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

class Ejemplo02 extends StatefulWidget {
  const Ejemplo02({super.key});

  @override
  State<Ejemplo02> createState() => _Ejemplo02State();
}

class _Ejemplo02State extends State<Ejemplo02> {
  late StateMachineController? stateMachineController;

  SMIBool? triger1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 300,
              child: RiveAnimation.asset(
                'assets/animations/glowing_subscribe_button.riv',
                stateMachines: ['State Machine 1'],
                animations: const ['line'],

                // onInit: (artboard) {
                //   stateMachineController = StateMachineController.fromArtboard(
                //     artboard,
                //     'State Machine 1', // éste tiene que ser el mismo de rive
                //   );
                //   if (stateMachineController == null) return;
                //   artboard.addController(stateMachineController!);

                //   triger1 = stateMachineController?.getBoolInput('gatillo');
                // },
              ),
            ),
            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      triger1?.change(true);
                    },
                    child: Text('Activa'),
                  ),
                  const SizedBox(width: 15),
                  ElevatedButton(
                    onPressed: () {
                      triger1?.change(false);
                    },
                    child: Text('Desactiva'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
