require "json"

class String
  def sum
    0
  end
end

class Integer
  def sum
    self
  end
end

class Array
  def sum
    self.map(&:sum).inject(&:+)
  end
end

class Hash
  def sum
    if self.values.include?("red")
      0
    else
      self.values.map(&:sum).inject(&:+)
    end
  end
end

puts JSON.load(DATA.read).sum

__END__
