import '../../model/item.dart';

class ItemRepository {
  List<Item> getItems() {
    return [
      Item(
        id: '1',
        title: 'Mobile App Design',
        description: 'A comprehensive guide to modern mobile app design principles and best practices.',
        category: 'Design',
        date: '2024-01-15',
      ),
      Item(
        id: '2',
        title: 'Flutter Development',
        description: 'Learn how to build beautiful cross-platform applications using Flutter framework.',
        category: 'Development',
        date: '2024-01-20',
      ),
      Item(
        id: '3',
        title: 'UI/UX Best Practices',
        description: 'Essential tips and techniques for creating intuitive and engaging user interfaces.',
        category: 'Design',
        date: '2024-01-25',
      ),
      Item(
        id: '4',
        title: 'Responsive Layouts',
        description: 'Master the art of creating layouts that work seamlessly across all device sizes.',
        category: 'Development',
        date: '2024-02-01',
      ),
      Item(
        id: '5',
        title: 'Color Theory',
        description: 'Understanding how colors work together to create visually appealing designs.',
        category: 'Design',
        date: '2024-02-05',
      ),
      Item(
        id: '6',
        title: 'Navigation Patterns',
        description: 'Explore different navigation patterns and when to use each one in your apps.',
        category: 'Development',
        date: '2024-02-10',
      ),
    ];
  }

  Item? getItemById(String id) {
    try {
      return getItems().firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }
}







