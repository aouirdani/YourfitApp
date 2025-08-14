import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../bootstrap.dart';
import '../domain/models/hydration_intake.dart';

class HydrationState {
	final bool loading;
	final int totalMl;
	final List<HydrationIntake> items;
	final String? error;
	const HydrationState({this.loading = false, this.totalMl = 0, this.items = const [], this.error});

	HydrationState copyWith({bool? loading, int? totalMl, List<HydrationIntake>? items, String? error}) {
		return HydrationState(
			loading: loading ?? this.loading,
			totalMl: totalMl ?? this.totalMl,
			items: items ?? this.items,
			error: error,
		);
	}
}

class HydrationController extends StateNotifier<HydrationState> {
	HydrationController(this._ref) : super(const HydrationState());
	final Ref _ref;

	Future<void> fetchToday() async {
		state = state.copyWith(loading: true, error: null);
		try {
			final repos = _ref.read(repositoriesProvider);
			final (total, items) = await repos.hydration.getToday();
			state = state.copyWith(loading: false, totalMl: total, items: items);
		} catch (e) {
			state = state.copyWith(loading: false, error: e.toString());
		}
	}

	Future<void> quickAdd(int ml) async {
		try {
			final repos = _ref.read(repositoriesProvider);
			final item = await repos.hydration.addIntake(amountMl: ml);
			state = state.copyWith(totalMl: state.totalMl + ml, items: [item, ...state.items]);
		} catch (e) {
			state = state.copyWith(error: e.toString());
		}
	}

	Future<void> delete(int id, int ml) async {
		try {
			final repos = _ref.read(repositoriesProvider);
			await repos.hydration.deleteIntake(id);
			state = state.copyWith(totalMl: state.totalMl - ml, items: state.items.where((e) => e.id != id).toList());
		} catch (e) {
			state = state.copyWith(error: e.toString());
		}
	}
}

final hydrationControllerProvider = StateNotifierProvider<HydrationController, HydrationState>((ref) => HydrationController(ref));