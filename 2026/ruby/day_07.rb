require "z3"

solver = Z3::Solver.new

instructions = DATA.read.lines(chomp: true).map {|line|
  case
  when m = line.match(/([A-Z]+) is at (\d+),(\d+)/)
    [:at, *m.captures]
  when m = line.match(/([A-Z]+) is ([-+]\d+),([-+]\d+) from ([A-Z]+)/)
    [:delta, *m.captures]
  when m = line.match(/([A-Z]+) is between ([A-Z]+) and ([A-Z]+)/)
    [:between, *m.captures]
  else
    fail
  end
}

vars = instructions
  .flat_map {|i| i[1..].select { it =~ /^[A-Z]+$/ }}
  .to_h { [it, [Z3::Real("#{it}_x"), Z3::Real("#{it}_y")]] }

solver = Z3::Solver.new
instructions.each do |instruction|
  case instruction.shift
  when :at
    loc, x, y = instruction
    loc = vars.fetch(loc)

    solver.assert(loc[0] == x.to_i)
    solver.assert(loc[1] == y.to_i)
  when :delta
    loc, dx, dy, from = instruction
    loc = vars.fetch(loc)
    from = vars.fetch(from)

    solver.assert(loc[0] - dx.to_i == from[0])
    solver.assert(loc[1] - dy.to_i == from[1])
  when :between
    loc, a, b = instruction.map { vars.fetch(it) }

    solver.assert(loc[0] == ((a[0] + b[0]) / 2))
    solver.assert(loc[1] == ((a[1] + b[1]) / 2))
  else
    fail
  end
end

fail unless solver.satisfiable?

pp solver.model.to_h { [_1.to_s, _2] }.select { _1.start_with?("X_") }

__END__
