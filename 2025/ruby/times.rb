days = ARGF.read
  .lines
  .map { it.split(/\s+/)[1..] }
  .to_h { [it[0], it[1..]] }
  .transform_values {|parts|
    parts.map {|time|
      time.split(?:).map(&:to_i)
        .reverse.map.with_index { _1 * 60**_2 }
        .sum
    }
  }

pp days.values.transpose.map(&:sum)
  .map {|seconds|
    hours, seconds = seconds.divmod(60*60)
    minutes, seconds = seconds.divmod(60)
    [hours, minutes, seconds].join(?:)
  }
