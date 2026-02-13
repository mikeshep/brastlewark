// Providers - Dependency Injection with Riverpod
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:brastlewark/core/providers/network_providers.dart';
import 'package:brastlewark/features/home/data/datasources/gnome_remote_data_source.dart';
import 'package:brastlewark/features/home/data/repositories/gnome_repository_impl.dart';
import 'package:brastlewark/features/home/domain/repositories/gnome_repository.dart';
import 'package:brastlewark/features/home/domain/usecases/get_gnomes_usecase.dart';

// ─────────────────────────────────────────
// DATA LAYER PROVIDERS
// ─────────────────────────────────────────

/// Remote data source provider
final gnomeRemoteDataSourceProvider =
    Provider<GnomeRemoteDataSource>((ref) {
  return GnomeRemoteDataSourceImpl(ref.watch(apiClientProvider));
});

// ─────────────────────────────────────────
// REPOSITORY PROVIDER
// ─────────────────────────────────────────

/// Repository provider - implements GnomeRepository
final gnomeRepositoryProvider = Provider<GnomeRepository>((ref) {
  return GnomeRepositoryImpl(
    ref.watch(gnomeRemoteDataSourceProvider),
  );
});

// ─────────────────────────────────────────
// USE CASE PROVIDERS
// ─────────────────────────────────────────

/// Get all gnomes use case
final getGnomesUseCaseProvider = Provider<GetGnomesUseCase>((ref) {
  return GetGnomesUseCase(ref.watch(gnomeRepositoryProvider));
});
