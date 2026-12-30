// all8440: the query set (kind, query). Nikud-free, as the in-book search sends them.
const kQueries = <(String, String)>[
  // rare
  ('rare', 'זרנוקא'), ('rare', 'אנדרוגינוס'), ('rare', 'פרוזבול'), ('rare', 'קרדום'),
  ('rare', 'אתרוג'), ('rare', 'סנהדרין'), ('rare', 'ירושלמי'), ('rare', 'טבריה'),
  ('rare', 'מזוזה'), ('rare', 'שופר'),
  // normal single words
  ('word', 'תפילין'), ('word', 'שבת'), ('word', 'ברכה'), ('word', 'טומאה'),
  ('word', 'קרבן'), ('word', 'צדקה'), ('word', 'תורה'), ('word', 'משה'),
  ('word', 'ישראל'), ('word', 'הלכה'), ('word', 'מצוה'), ('word', 'אסור'),
  ('word', 'מותר'), ('word', 'גמרא'), ('word', 'פסוק'),
  // two-word phrases
  ('phrase', 'קריאת שמע'), ('phrase', 'בית המקדש'), ('phrase', 'ערב שבת'),
  ('phrase', 'שולחן ערוך'), ('phrase', 'תלמוד תורה'), ('phrase', 'יום טוב'),
  ('phrase', 'עבודה זרה'), ('phrase', 'בית דין'), ('phrase', 'כהן גדול'),
  ('phrase', 'ארץ ישראל'),
  // very common
  ('common', 'כתב'), ('common', 'ו'), ('common', 'אמר'), ('common', 'לא'),
  ('common', 'של'),
];
