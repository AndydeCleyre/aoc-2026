USING: assocs io.encodings.utf8 io.files math.parser
math.statistics sequences sequences.extras sorting ;
IN: aoc-2026.01

: get-ids ( -- id-#s )
  "vocab:aoc-2026/01/input.txt"
  utf8 file-lines
  [ string>number ] map-sift ;

MEMO: sorted-ids ( -- most-common-to-least )
  get-ids
  histogram inv-sort-values keys ;

: part1 ( -- product-of-3-most-common )
  sorted-ids 3 head product ;

: part2 ( -- product-of-3-least-common )
  sorted-ids 3 tail* product ;
