buttons = DATA.read.scan(/\[((?~\]))/).flatten.map {|button|
  case
  when m = button.match(/^(\d)$/)
    ->(v) { "#{v}#{m[1]}".to_i }
  when m = button.match(/^\*(\d)$/)
    ->(v) { v * m[1].to_i }
  when m = button.match(/^\/(\d)$/)
    ->(v) { v / m[1].to_i }
  when m = button.match(/^(\d)->(\d)$/)
    ->(v) { v.to_s.gsub(m[1], m[2]).to_i }
  when button == "oct"
    ->(v) { v.to_s(8).to_i }
  when button == "bksp"
    ->(v) { v.to_s.chop.to_i }
  end
}

pp 3.times.inject(Set[0]) {|acc,i|
  acc.merge(*acc.map {|n| buttons.map {|b| b[n] }})
}.sum

queue = [0]
seen = Set.new
until queue.empty?
  current = queue.pop
  seen << current
  pressed = buttons.map {|b| b[current] }.reject { it > 9999 || seen.include?(it) }
  queue.concat(pressed)
end
pp seen.sum

__END__
