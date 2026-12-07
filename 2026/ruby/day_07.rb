require "z3"

solver = Z3::Solver.new

vars = Hash.new {|h,k| h[k] = [Z3::Real("#{k}_x"), Z3::Real("#{k}_y")]}

solver = Z3::Solver.new
DATA.read.lines(chomp: true).each do |line|
  case
  when m = line.match(/([A-Z]+) is at (\d+),(\d+)/)
    loc, x, y = m.captures
    loc = vars[loc]

    solver.assert(loc[0] == x.to_i)
    solver.assert(loc[1] == y.to_i)
  when m = line.match(/([A-Z]+) is ([-+]\d+),([-+]\d+) from ([A-Z]+)/)
    loc, dx, dy, from = m.captures
    loc = vars[loc]
    from = vars[from]

    solver.assert(loc[0] - dx.to_i == from[0])
    solver.assert(loc[1] - dy.to_i == from[1])
  when m = line.match(/([A-Z]+) is between ([A-Z]+) and ([A-Z]+)/)
    loc, a, b = m.captures.map { vars[it] }

    solver.assert(loc[0] == ((a[0] + b[0]) / 2))
    solver.assert(loc[1] == ((a[1] + b[1]) / 2))
  else
    fail
  end
end

fail unless solver.satisfiable?

pp solver.model.to_h { [_1.to_s, _2] }.select { _1.start_with?("X_") }

__END__
