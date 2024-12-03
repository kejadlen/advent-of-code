input = DATA.read
  .gsub(/don't\(\)(?~do\(\))do\(\)/, "")  # part two
  .scan(/mul\((\d+),(\d+)\)/)
  .map { _1.map(&:to_i) }

pp input.sum { _1 * _2 }

__END__
