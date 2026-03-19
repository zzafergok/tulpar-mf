import '../models/sample_item_dto.dart';

abstract interface class SampleItemsLocalDataSource {
  Future<List<SampleItemDto>> readItems();
  Future<void> writeItems(List<SampleItemDto> items);
}
