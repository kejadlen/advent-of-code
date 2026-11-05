# input = DATA.read.lines.map(&:to_i).tally.sort_by(&:last)[-3..].map(&:first).inject(:*)
input = DATA.read.lines.map(&:to_i).tally.sort_by(&:last)[0..2].map(&:first).inject(:*)

pp input

__END__
