import 'package:carrito_compras/features/task/application/taks_notifier.dart';
import 'package:carrito_compras/features/task/domain/taks_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TaksScreen extends ConsumerStatefulWidget {
  const TaksScreen({super.key});

  @override
  ConsumerState<TaksScreen> createState() => _TaksScreenState();
}

class _TaksScreenState extends ConsumerState<TaksScreen> {
  final texto = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final mostrar = ref.watch(muestra);
    final providertaks = ref.read(providerTaks.notifier);
    final taks = ref.watch(providerTaks);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MensajeView(),
            SizedBox(height: 10),
            Text(
              'Mi Lista de Tareas',
              style: TextStyle(fontSize: 25, color: Colors.blue),
            ),
            CustomWidgetNewTaks(
              onPressed: () {
                ref.read(muestra.notifier).state = true;
              },
            ),
            if (mostrar) ...[
              CardNewTask(
                texto: texto,
                onPressedClosed: () {
                  texto.clear();
                  ref.read(muestra.notifier).state = false;
                },
                onPressedLike: () {
                  if (texto.text.isNotEmpty) {
                    final newtaks = TaksEntity(
                      idtaks: DateTime.now().microsecondsSinceEpoch,
                      description: texto.text,
                      estado: false,
                    );
                    providertaks.addTaks(newtaks);
                    texto.clear();
                  }
                  ref.read(muestra.notifier).state = false;
                },
              ),
            ],
            if (taks.isNotEmpty) ...[
              Expanded(
                child: ListView.builder(
                  itemCount: taks.length,
                  itemBuilder: (context, index) {
                    final tarea = taks[index];
                    return Card(
                      child: ListTile(
                        leading: Checkbox(
                          value: tarea.estado,
                          onChanged: (value) => providertaks.updateTaksState(
                            tarea.idtaks,
                            value!,
                          ),
                        ),
                        title: Row(
                          children: [
                            Expanded(
                              child: Text(
                                tarea.description,
                                style: TextStyle(
                                  decoration: tarea.estado
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                providertaks.removeTaks(tarea.idtaks);
                              },
                              icon: Icon(Icons.delete_forever),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.mode_edit_outline_outlined),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class CardNewTask extends StatelessWidget {
  final TextEditingController texto;
  final VoidCallback onPressedLike, onPressedClosed;
  const CardNewTask({
    super.key,
    required this.onPressedLike,
    required this.onPressedClosed,
    required this.texto,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: texto,
                decoration: InputDecoration(
                  hintText: 'Escriba  el nombre de la tarea',
                ),
              ),
            ),
            IconButton(onPressed: onPressedClosed, icon: Icon(Icons.close)),
            Container(
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(5),
              ),
              child: IconButton(
                onPressed: onPressedLike,
                icon: Icon(Icons.check),
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomWidgetNewTaks extends StatelessWidget {
  final VoidCallback onPressed;
  const CustomWidgetNewTaks({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        ),
        onPressed: onPressed,
        icon: Icon(Icons.add, color: Colors.white),
        label: Text(
          'Agregar tarea nueva',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

class MensajeView extends StatelessWidget {
  const MensajeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 50),
        Text(
          'Bienvenido a tu lista de tareas!',
          style: TextStyle(fontSize: 30, color: Colors.blue),
        ),
        SizedBox(height: 10),
        Text(
          'Crear, completa, edita y elimina tus tareas del dia a dia',
          style: TextStyle(fontSize: 20, color: Colors.grey),
        ),
      ],
    );
  }
}
