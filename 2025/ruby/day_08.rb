boxes = DATA.read.lines.map { it.split(?,).map(&:to_i) }

circuits = boxes.to_h { [it, Set[it]] }

distances = boxes.combination(2).sort_by {|a, b|
  a.zip(b).sum { (_1 - _2) ** 2 } ** 0.5
}

# N = 10
# N.times do
loop do
  a, b = distances.shift

  c_a = circuits[a]
  c_b = circuits[b]

  connected = c_a | c_b

  if connected.size == boxes.size
    pp a[0] * b[0]
    exit
  end

  connected.each do |box|
    circuits[box] = connected
  end
end

pp circuits.values.uniq
  .map(&:size).sort[-3..]
  .inject(:*)
puts

__END__
