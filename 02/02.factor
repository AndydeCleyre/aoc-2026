USING: io.encodings.utf8 io.files kernel math sequences sorting
unicode ;
IN: aoc-2026.02

MEMO: get-program ( -- str )
  "vocab:aoc-2026/02/input.txt" utf8 file-contents [ blank? ] trim ;

: step ( from-idx to-char -- new-idx )
  "roygbv" index
  [ 2dup >= ] [ 6 + ] while
  nip ;

: travel ( program-str -- distance )
  0 swap [ step ] each ;

: part1 ( -- distance )
  get-program travel ;

: part2 ( -- distance )
  get-program [ "rvbgyo" index ] sort-by travel ;
