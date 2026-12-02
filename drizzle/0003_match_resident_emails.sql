UPDATE `members`
SET `email` = 'yiddypollak31@gmail.com'
WHERE lower(`display_name`) = 'yiddi pollak'
  AND (`email` IS NULL OR trim(`email`) = '');

UPDATE `members`
SET `email` = 'yankyjosefovitz@gmail.com'
WHERE lower(`display_name`) IN ('yanky josefowitz', 'yanky josefovitz')
  AND (`email` IS NULL OR trim(`email`) = '');

UPDATE `members`
SET `email` = 'pinny152558@gmail.com'
WHERE lower(`display_name`) IN ('pinny', 'pinny focus')
  AND (`email` IS NULL OR trim(`email`) = '');
