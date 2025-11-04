import 'package:carrito_compras/features/task/domain/taks_entity.dart';
import 'package:flutter_riverpod/legacy.dart';

class TaksNotifier extends StateNotifier<List<TaksEntity>> {
  TaksNotifier() : super([]);

  void addTaks(TaksEntity task) {
    state = [...state, task];
  }

  void updateTaksState(int idtaks, bool newestado) {
    state = state.map((e) {
      if (e.idtaks == idtaks) {
        return e.copyWith(estado: newestado);
      }
      return e;
    }).toList();
  }

  void removeTaks(int idtaks) {
    state = state.where((element) => element.idtaks != idtaks).toList();
  }
}

final providerTaks = StateNotifierProvider<TaksNotifier, List<TaksEntity>>(
  (ref) => TaksNotifier(),
);


final muestra= StateProvider<bool>((ref) => false,);
