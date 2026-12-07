locations = DATA.read.lines(chomp: true).each.with_object({}) {|line, h|
  case
  when m = line.match(/([A-Z]+) is at (\d+),(\d+)/)
    loc, x, y = m.captures
    h[loc] = ->(*) {
      [x, y].map(&:to_i)
    }
  when m = line.match(/([A-Z]+) is ([-+]\d+),([-+]\d+) from ([A-Z]+)/)
    loc, dx, dy, from = m.captures
    h[loc] = ->(l) {
      l.fetch(from)[l].zip([dx, dy].map(&:to_i)).map { _1 + _2 }
    }
  when m = line.match(/([A-Z]+) is between ([A-Z]+) and ([A-Z]+)/)
    loc, a, b = m.captures
    h[loc] = ->(l) {
      ax, ay = l.fetch(a)[l]
      bx, by = l.fetch(b)[l]
      [(ax + bx) / 2, (ay + by) / 2]
    }
  else
    fail
  end
}

pp locations.fetch("SHOVEL")[locations]

__END__
