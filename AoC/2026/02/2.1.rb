require 'debug'
require 'byebug'
require_relative '../../../AoC/modules/timer'

class AoC20261202
  include Timer

  PATTERN = 'roygbv'.split('')
  OPTIMAL = (PATTERN.reverse - ['r']).unshift('r')

  def initialize(str = input_str)
    @str = str
    @current = 'r'
    @distance = 0

    time_execution do
      solve1
      reset
      solve1(rearranged)
    end
  end

  def reset
    @current = 'r'
    @distance = 0
  end

  def input_str
    input_file = './AoC/2026/02/input.txt'
    File.read(input_file).chomp
  end

  def solve1(string = @str)
    string.each_char do |chr|
      @distance += calc_distance(@current, chr)
      @current = chr
    end
    puts "d: #{@distance}"
  end

  def rearranged
    @str.split('').sort_by {|chr| OPTIMAL.index(chr)}.join
  end

  def calc_distance(start, target)
    d = PATTERN.index(target) - PATTERN.index(start)
    if d.zero?
      PATTERN.size
    elsif d.negative?
      d += PATTERN.size
    else 
      d
    end
  end
end

AoC20261202.new