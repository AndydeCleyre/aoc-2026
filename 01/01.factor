USING: assocs io.encodings.utf8 io.files math.parser
math.statistics sequences sequences.extras ;
IN: aoc-2026.01

: get-ids ( -- id-#s )
  "vocab:aoc-2026/01/input.txt"
  utf8 file-lines
  [ dec> ] map-sift ;

MEMO: sorted-ids ( -- least-common-to-most )
  get-ids sorted-histogram keys ;

: part1 ( -- product-of-3-most-common )
  sorted-ids 3 tail* product ;

: part2 ( -- product-of-3-least-common )
  sorted-ids 3 head product ;

! Without function definitions:

! "vocab:aoc-2026/01/input.txt" utf8 file-lines [ dec> ] map-sift
! sorted-histogram keys &[ 3 tail* product | 3 head product ]
