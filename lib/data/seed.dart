import '../models/field_spec.dart';
import '../models/item.dart';
import '../models/schema.dart';
import '../utils/dates.dart';

const _rows = <List<Object>>[
  ['Vitamin D', 40, 1, 'morning'],
  ['Iron', 6, 2, 'noon'],
  ['Allergy tablet', 12, 1, 'night'],
  ['Omega 3', 60, 2, 'morning'],
];

List<Item> seedItems() => [
      for (var r = 0; r < _rows.length; r++)
        Item(id: 'seed-$r', values: {
          for (var i = 0; i < fields.length; i++)
            fields[i].key: fields[i].type == FieldType.date ? isoInDays(_rows[r][i] as int) : _rows[r][i],
        }),
    ];
