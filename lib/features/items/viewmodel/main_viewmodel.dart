import '../model/item.dart';
import '../data/repository/item_repository.dart';

class MainViewModel {
  final ItemRepository _repository = ItemRepository();

  List<Item> getItems() {
    return _repository.getItems();
  }
}

