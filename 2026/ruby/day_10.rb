Region = Struct.new(:tiles)

regions = DATA.read.split("\n\n")
  .map {|input|
    input.lines(chomp: true).each.with_index.inject({}) {|acc,(line,y)|
      acc.merge(line.chars.each.with_index.to_h {|tile,x| [[y,x], tile] })
    }
  }
  .map { Region.new(it) }

NEIGHBORS = [[-1,0], [1,0], [0,-1], [0,1]]

def solve(region, robot)
  seen = { robot => 0}
  queue = Set[robot]

  loop do
    current = queue.sort_by { seen.fetch(it) }.shift
    queue.delete(current)
    y, x = current

    neighbors = NEIGHBORS.map {|dy,dx| [y+dy, x+dx] }
      .reject { region.tiles.fetch(it) == ?# }
      .reject { seen.has_key?(it) }

    if neighbors.find { region.tiles.fetch(it) == ?S }
      return seen.fetch(current) + 1
    end

    seen.merge!(neighbors.to_h { [it, seen.fetch(current) + 1] })
    queue.merge(neighbors)
  end
end

pp regions.map {|region|
  robots = region.tiles.select {|_,tile| tile == ?@ }.map(&:first)
  robots.sum { solve(region, it) }
}.inject(:*)

__END__
