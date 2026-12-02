trees = DATA.read.lines(chomp: true).each.with_index.inject([]) {|a, (row, y)|
  a.concat(row.chars.each.with_index.select {|c,_| c == ?# }.map { [y, _2] })
}

squares = 0
until trees.empty?
  y, x = trees.pop

#   part one
#   row = trees.select {|yy,_| yy == y}.map(&:last)
#   row.each do |xx|
#     delta = (xx - x).abs
#     yy, yyy = [delta, -delta].map { it + y }
#     squares += 1 if trees.include?([yy, x]) && trees.include?([yy, xx])
#     squares += 1 if trees.include?([yyy, x]) && trees.include?([yyy, xx])
#   end

  candidates = trees.dup
  until candidates.empty?
    yy, xx = candidates.pop
    dy = yy - y
    dx = xx - x

    if trees.include?([yy + dx, xx - dy]) &&
        trees.include?([yy + dx - dy, xx - dy - dx])
      squares += 1
    end

  end

end

pp squares

__END__
