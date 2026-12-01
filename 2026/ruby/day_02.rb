program = DATA.read.chomp.chars

waypoints = "roygbv".chars.each.with_index.to_h

# part two - you can just manually figure this out
order = "rvbyo".chars.each.with_index.to_h
program = program.sort_by { order.fetch(it) }

pos = 0
distance = 0
program.each do |color|
  i = waypoints.fetch(color)
  distance += (i <= pos) ? 6 - pos + i : i - pos
  pos = i
end

pp distance

__END__
