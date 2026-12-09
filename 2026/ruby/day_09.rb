input = DATA.read.lines(chomp: true).each.with_index.inject({}) {|acc, (line, y)|
  acc.merge(line.chars.each.with_index.to_h {|raw, x| [[y,x], raw] })
}

Unknown = Struct.new(:open, :connected) do
  def neighbors = open + connected
end

TRACES = {
  ?| => [[-1,0], [1,0]],
  ?- => [[0,-1], [0,1]],
  ?F => [[1,0], [0,1]],
  ?7 => [[1,0], [0,-1]],
  ?L => [[-1,0], [0,1]],
  ?J => [[-1,0], [0,-1]],
}.invert.transform_keys(&:sort)

NEIGHBORS = [[-1,0], [1,0], [0,-1], [0,1]]

Mainboard = Struct.new(:tiles) do
  include Enumerable

  def deduced
    knowns = self.unknowns.select {|_,unknown| unknown.neighbors.length == 2}.to_h
    knowns.transform_values! {|unknown| TRACES.fetch(unknown.neighbors.sort) }

    Mainboard.new(tiles.merge(knowns))
  end

  def unknowns
    tiles.select {|_,v| v == ?. }.map(&:first).to_h {|y,x|
      open = NEIGHBORS.select {|dy,dx| tiles.fetch([y+dy, x+dx], ?#) != ?# }
        open, traces = open.partition {|dy,dx|
          tiles.fetch([y+dy, x+dx]) == ?.
        }
      connected = traces.select {|dy,dx|
        yy, xx = y+dy, x+dx
        case [dy, dx]
        when [-1,0]
          "|F7".include?(tiles.fetch([yy,xx]))
        when [1,0]
          "|LJ".include?(tiles.fetch([yy,xx]))
        when [0,-1]
          "-FL".include?(tiles.fetch([yy,xx]))
        when [0,1]
          "-7J".include?(tiles.fetch([yy,xx]))
        else
          fail
        end
      }
      [[y,x], Unknown.new(connected.length == 2 ? [] : open, connected)]
    }
  end

  def each
    return enum_for(__method__) unless block_given?

    mb = self
    loop do
      yield mb
      mb = mb.deduced
    end
  end

  def to_s
    yy, xx = tiles.keys.max
    (0..yy).map {|y| (0..xx).map {|x| tiles.fetch([y,x]) }.join }.join("\n")
  end
end

mainboard = Mainboard.new(input)
solved = mainboard.each.each_cons(2).find { _1.unknowns.size == _2.unknowns.size }.last

costs = {
  ?| => 2,
  ?- => 3,
  ?F => 5,
  ?7 => 7,
  ?L => 11,
  ?J => 13,
}
puts solved
pp solved.tiles.reject {|_,tile| tile == ?. || tile == ?# }
  .transform_keys {|y,x| (1 + y + 1000*x) }
  .sum {|position,tile| costs.fetch(tile) * position }

__END__
