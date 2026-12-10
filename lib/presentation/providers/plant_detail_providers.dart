import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:piantala/domain/entities/plant_entity.dart';
import 'package:piantala/domain/entities/room_entity.dart';
import 'package:piantala/presentation/providers/plant_providers.dart';
import 'package:piantala/presentation/providers/room_providers.dart';

final AutoDisposeStreamProviderFamily<List<PlantEntity>, String>
plantDetailGroupProvider = StreamProvider.autoDispose
    .family<List<PlantEntity>, String>((ref, roomId) {
      final controller = StreamController<List<PlantEntity>>();
      List<PlantEntity>? plants;
      List<RoomEntity>? rooms;

      void emitGroup() {
        if (plants == null || rooms == null) return;

        final knownRoomIds = rooms!.map((room) => room.id).toSet();
        final roomExists =
            roomId.isNotEmpty &&
            roomId != 'unassigned' &&
            knownRoomIds.contains(roomId);
        final group = plants!.where((plant) {
          final hasRoom =
              plant.roomId.isNotEmpty &&
              plant.roomId != 'unassigned' &&
              knownRoomIds.contains(plant.roomId);
          return roomExists ? plant.roomId == roomId : !hasRoom;
        }).toList()..sort((a, b) => a.shelfPosition.compareTo(b.shelfPosition));
        controller.add(group);
      }

      void updatePlants(AsyncValue<List<PlantEntity>> value) {
        if (value.hasError) {
          plants = null;
          controller.addError(value.error!, value.stackTrace);
        } else if (value.hasValue) {
          plants = value.value!;
          emitGroup();
        }
      }

      void updateRooms(AsyncValue<List<RoomEntity>> value) {
        if (value.hasError) {
          rooms = null;
          controller.addError(value.error!, value.stackTrace);
        } else if (value.hasValue) {
          rooms = value.value!;
          emitGroup();
        }
      }

      ref
        ..listen(
          plantsProvider,
          (_, next) => updatePlants(next),
          fireImmediately: true,
        )
        ..listen(
          roomsProvider,
          (_, next) => updateRooms(next),
          fireImmediately: true,
        )
        ..onDispose(() => unawaited(controller.close()));

      return controller.stream;
    });
