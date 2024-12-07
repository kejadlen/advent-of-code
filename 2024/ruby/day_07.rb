input = DATA.readlines
  .map {|line|
    nums = line.scan(/\d+/).map(&:to_i)
    [nums.shift, nums]
  }

pp input.filter_map {|val, vars|
  vals = vars.inject {|n,x|
    %i[ + * ].flat_map {|op|
      Array(n).map { _1.send(op, x) }
    }
  }
  vals.include?(val) && val
}.sum

__END__
