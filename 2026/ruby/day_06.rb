edges = DATA.read.scan(/(\d+)-([\d,]+)/)
  .flat_map {|a,b| b.split(?,).map { [a.to_i, it.to_i] }}
  .each.with_object(Hash.new {|h,k| h[k] = [] }) {|(a,b),h| h[a] << b; h[b] << a }

corners = edges.select { _2.length == 2 }.keys
side_length = (edges.length ** 0.5).to_i

distances = Hash.new {|h,k| h[k] = Array.new(4, nil) }
corners.each.with_index {|corner, i|
  distances[corner][i] = 0

  queue = [corner]
  seen = Set[corner]
  until queue.empty?
    current = queue.shift
    next_distance = distances[current][i] + 1

    neighbors = edges.fetch(current).reject { seen.include?(it) }
    neighbors.each do |neighbor|
      seen << neighbor
      distances[neighbor][i] = next_distance
    end

    queue.concat(neighbors).sort_by { distances[it][i] }
  end
}

pp distances.find { _2.all? { it == side_length - 1 }}.first

REFLECTIONS = [[1,1], [-1,1], [1,-1], [-1,-1]]
def candidates(xy, distance)
  x, y = xy
  (0..distance).to_a.flat_map {|i|
    REFLECTIONS.map {|mx,my|
      [x + i*mx, y + (distance-i)*my]
    }
  }.to_set
end

knowns = {
  # 1 => [11, 20],
  # 2 => [10, 22],
  # 3 => [12, 20],
  1 => [47, 30],
  2 => [29, 59],
  3 => [56, 35],
}
pp knowns.map {|k,_| distances.fetch(k) }.transpose.map.with_index {|ds,i|
  knowns.values.zip(ds).reject {|_,d| d.nil? }.map {|xy, d| candidates(xy, d) }.inject(:&)
}

# since we know the side length above, I just used visual inspection here to snag these coords from the above
corner_coords = [[60, 66], [60, 26], [20, 66], [20, 26]]

pp corner_coords.zip(distances.fetch(2026)).map {|xy,d| candidates(xy, d) }.inject(:&)

__END__
