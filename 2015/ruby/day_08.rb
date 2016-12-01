require "letters"
require "pry"

class String
  def escaped
    escaped = ""

    ss = StringScanner.new(self)
    ss.scan(/"/)

    while true
      ss.scan(/[^\\]*/)
      escaped << ss.matched if ss.matched?

      break if ss.eos?

      ss.skip(/\\/)

      case ss.scan(/./)
      when ?x
        ss.skip(/../)
        escaped << ?.
      else
        escaped << ss.matched
      end
    end

    escaped.sub(/"$/, "")
  end

  def encoded
    "\"#{self.gsub(/(\\|")/, '\\\\\1')}\""
  end
end

num = DATA.read.each_line.map(&:chomp).inject(0) do |n,line|
  n + line.encoded.size - line.size
end
puts num
__END__
