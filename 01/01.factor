USING: assocs io.encodings.utf8 io.files math.parser
math.statistics sequences ;
IN: aoc-2026.01

MEMO: get-ids ( -- least-common-to-most )
  "vocab:aoc-2026/01/input.txt" utf8 file-lines harvest
  sorted-histogram keys [ dec> ] map ;

: part1 ( -- product-of-3-most-common )
  get-ids 3 tail* product ;

: part2 ( -- product-of-3-least-common )
  get-ids 3 head product ;

! Without function definitions:

! "vocab:aoc-2026/01/input.txt" utf8 file-lines harvest
! sorted-histogram keys [ dec> ] map
! &[ 3 tail* product | 3 head product ]
