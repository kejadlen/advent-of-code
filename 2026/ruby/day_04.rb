COLORS = "roygbv".chars

barcodes = DATA.read.lines(chomp: true).map(&:chars)

# pp barcodes.sum {|barcode|
pp [barcodes.map(&:join).join.chars].sum {|barcode|
  (1..barcode.length-1).find {|i|
    barcode.each_slice(i).inject {|acc, slice|
      acc.map { Array(it).to_set }.zip(slice).map { _1 | Set[_2] }
    }.all? { (it - Set[??, nil] ).size <= 1 }
  } || barcode.length
}

__END__
