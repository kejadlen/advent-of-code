banks = DATA.read.lines(chomp: true)
  .map { it.chars.map(&:to_i) }

pp banks.map {|bank|
  a = bank[0..-2].max
  i = bank.index(a)
  [a, bank[i+1..].max].join.to_i
}.sum

__END__
