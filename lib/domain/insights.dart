import '../models/item.dart';

List<String> insights(List<Item> all) {
  final low = all.where((x) => x.number('perDay') > 0 && x.number('pills') / x.number('perDay') <= 3).length;
  final daily = all.fold<num>(0, (t, x) => t + x.number('perDay'));
  return ['$low medicine(s) need a refill', '$daily pill(s) scheduled per day'];
}
