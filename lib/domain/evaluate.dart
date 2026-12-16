import '../models/item.dart';
import '../models/result.dart';

Result evaluate(Item x, List<Item> all) {
  final perDay = x.number('perDay');
  if (perDay <= 0) return Result(0, 'Paused');
  final days = (x.number('pills') / perDay).floor();
  return Result(100 - days * 7, days <= 3 ? 'Refill now' : days <= 7 ? 'Refill soon' : 'Stocked', ['About $days day(s) of supply', 'Taken in the ${x.text('time')}']);
}
