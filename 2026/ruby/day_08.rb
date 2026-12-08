seed, *rest = DATA.read.scan(/(?:: )(.*)/).map(&:first)
start, length = rest.map(&:to_i)

# password = seed.dup
# (1..11).each do |step|
#   password << password[step-1, step].reverse
# end
# pp password[start-1, length]

password = Hash.new {|h,letter|
  if letter <= 0
    fail
  elsif letter <= seed.length
    seed[letter-1]
  else
    step = (-0.5 + (0.5**2 - 4*0.5*(seed.length - letter))**0.5).ceil
    l = seed.length + step * (step+1) / 2

    h[step + l - letter]
  end
}
pp length.times.map { password[start + it] }.join
pp length.times.map { password[100000000000000 + start + it] }.join

__END__
