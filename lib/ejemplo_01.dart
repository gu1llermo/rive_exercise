import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

class Ejemplo01 extends StatefulWidget {
  const Ejemplo01({super.key});

  @override
  State<Ejemplo01> createState() => _Ejemplo01State();
}

class _Ejemplo01State extends State<Ejemplo01> {
  late StateMachineController? stateMachineController;
  SMIBool? isChecking;
  SMIBool? isHandsUp;
  SMITrigger? trigSuccess;
  SMITrigger? trigFail;
  SMINumber? numLock;

  void isCheckField() {
    isHandsUp?.change(false);
    isChecking?.change(true);
    numLock?.change(0);
  }

  void outTap() {
    isHandsUp?.change(false);
    isChecking?.change(false);
    numLock?.change(0);
  }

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
                // 'assets/animations/glowing_subscribe_button.riv',
                // stateMachines: ['State Machine 1'],
                'assets/animations/animated_login_character.riv',
                stateMachines: ['Login Machine'],
                onInit: (artboard) {
                  stateMachineController = StateMachineController.fromArtboard(
                    artboard,
                    'Login Machine', // éste tiene que ser el mismo de rive
                  );
                  if (stateMachineController == null) return;
                  artboard.addController(stateMachineController!);
                  isChecking = stateMachineController?.getBoolInput(
                    'isChecking',
                  );
                  isHandsUp = stateMachineController?.getBoolInput('isHandsUp');
                  trigSuccess = stateMachineController?.getTriggerInput(
                    'trigSuccess',
                  );
                  trigFail = stateMachineController?.getTriggerInput(
                    'trigFail',
                  );
                  numLock = stateMachineController?.getNumberInput('numLock');
                },
                
              ),
            ),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: TextField(
                onTap: isCheckField,
                onTapOutside: (event) {
                  outTap();
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      isHandsUp?.change(true);
                    },
                    child: Text('No veo'),
                  ),
                  const SizedBox(width: 15),
                  ElevatedButton(
                    onPressed: () {
                      isHandsUp?.change(false);
                    },
                    child: Text('Sí veo'),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      trigSuccess?.change(true);
                      trigFail?.change(false);
                    },
                    child: Text('Exito!'),
                  ),
                  const SizedBox(width: 15),
                  ElevatedButton(
                    onPressed: () {
                      trigSuccess?.change(false);
                      trigFail?.change(true);
                    },
                    child: Text('Falló'),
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
