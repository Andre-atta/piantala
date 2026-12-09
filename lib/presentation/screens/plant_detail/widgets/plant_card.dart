import 'package:material_ui/material_ui.dart';
import 'package:piantala/domain/entities/plant_entity.dart';
import 'package:piantala/presentation/screens/plant_detail/widgets/plant_card_front.dart';

class PlantCard extends StatelessWidget {
  const PlantCard({required this.plant, super.key});

  final PlantEntity plant;

  @override
  Widget build(BuildContext context) {
    return PlantCardFront(plant: plant);
  }
}
