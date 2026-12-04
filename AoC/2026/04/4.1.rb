require 'debug'
require 'byebug'
require_relative '../../../AoC/modules/timer'

class AoC20261204
  include Timer

  PATTERN = 'roygbv'.split('')

  def initialize
    @total = 0

    time_execution do
      solve1
      reset
      # solve2
    end
  end

  def reset
    @total = 0
  end

  def solve1
    input_file = './AoC/2026/04/input.txt'
    file = File.open(File.expand_path(input_file))
    file.each do |line|
      # remove ? prefix and suffixes
      result = line.chomp.gsub(/^\?+|\?+$/, '')
      if result.empty?
        @total += 1
        next
      end

      @total += brute_force(result)
    end
    puts "Total: #{@total}"
  end

  def solve2
    input_file = './AoC/2026/04/input.txt'
    file = File.open(File.expand_path(input_file))
    one_line = file.read.gsub(/\R/, '')
    result = one_line.chomp.gsub(/^\?+|\?+$/, '')
    @total += brute_force(result)

    puts "Total: #{@total}"
  end

  def brute_force(str)
    letters = str.gsub('?', '').split('').uniq
    for i in letters.size..str.size
      letters.repeated_permutation(i).each do |arr|
        return arr.size if check(str, arr.join(''))
      end
    end

    return 0
  end

  def check(str, substr)
    count = str.size.ceildiv(substr.size)
    compare = substr * count
    (0...str.size).each do |num|
      next if str[num] == '?'
      return false if str[num] != compare[num]
    end

    return true
  end
end

AoC20261204.new