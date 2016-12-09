def decompress(input)
  output = ''
  ss = StringScanner.new(input)
  until ss.eos?
    if ss.scan(/(.*?)\((\d+)x(\d+)\)/)
      output << ss[1]

      times = ss[3].to_i
      seq = ss.scan(/.{#{ss[2].to_i}}/)

      output << (seq * times)
    else
      output << ss.scan(/.*/)
    end
  end
  output
end

if __FILE__ == $0
  puts decompress(DATA.read.chomp).length
end

require 'minitest'
# require 'minitest/autorun'

class TestDecompress < Minitest::Test
  def test_decompress
    assert_equal 'ADVENT', decompress('ADVENT')
    assert_equal 'ABBBBBC', decompress('A(1x5)BC')
    assert_equal 'XYZXYZXYZ', decompress('(3x3)XYZ')
    assert_equal 'ABCBCDEFEFG', decompress('A(2x2)BCD(2x2)EFG')
    assert_equal '(1x3)A', decompress('(6x1)(1x3)A')
    assert_equal 'X(3x3)ABC(3x3)ABCY', decompress('X(8x2)(3x3)ABCY')
  end
end

__END__
