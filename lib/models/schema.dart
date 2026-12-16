import 'field_spec.dart';

const fields = <FieldSpec>[
  FieldSpec('name', 'Medicine', FieldType.text),
  FieldSpec('pills', 'Pills left', FieldType.number),
  FieldSpec('perDay', 'Pills per day', FieldType.number),
  FieldSpec('time', 'Time', FieldType.choice, ['morning', 'noon', 'night']),
];
