require 'debug'
require 'byebug'
require_relative '../../../AoC/modules/timer'

class AoC20261203
  include Timer

  def initialize(str = input_str)
    @str = str
    @squares = 0
    @arr = create_2d_array(@str)
    @size = @arr.size

    time_execution do
      solve1
      reset
      # solve2
    end
  end

  def reset
    @squares = 0
  end

  def input_str
    input_file = './AoC/2026/03/input.txt'
    File.read(input_file).chomp
  end

  def solve1(string = @str)
    for i in 0...@size
      for j in 0...@size
        calc_squares(i,j)
      end
    end

    puts "squares: #{@squares}"
  end

  def solve2(string = @str)
    for i in 0...@size
      for j in 0...@size
        calc_rot_squares(i,j)
      end
    end

    puts "squares: #{@squares}"
  end

  def create_2d_array(input)
    row_arr = []
    arr_2d = []
  
    input.split(/\n/).each do |line|
      line.each_char do |chr|
        chr == '.' ? row_arr << 0 : row_arr << 1
      end
      arr_2d << row_arr
      row_arr = []
    end
    arr_2d
  end

  def calc_squares(i, j)
    # check current cell
    return if @arr[i][j].zero?

    # check all square sizes
    for n in 1..@size
      # check right neighbor
      next if blank?(@arr[i][j+n])

      # check down neighbor
      row = @arr[i+n]
      next if row.nil?
      next if blank?(row[j])

      # check diagonal neighbor (bottom-right)
      row = @arr[i+n]
      next if row.nil?
      next if blank?(row[j+n])

      # all succeed, it is a square
      @squares += 1
    end
  end

  def rotate(n)
    string = create_2d_array(@str)
    byebug
  end

  def calc_rot_squares(i, j)
    rotate(1) # here

    # check current cell
    return if @arr[i][j].zero?

    # check all square sizes
    for n in 1..@size
      # check right neighbor
      next if blank?(@arr[i][j+n])

      # check down neighbor
      row = @arr[i+n]
      next if row.nil?
      next if blank?(row[j])

      # check diagonal neighbor (bottom-right)
      row = @arr[i+n]
      next if row.nil?
      next if blank?(row[j+n])

      # all succeed, it is a square
      @squares += 1
    end
  end

  def blank?(value)
    value.nil? || value.zero?
  end
end

str1 = '.#...
....#
.....
#....
...#.
'

str196squares = '#######
#######
#######
#######
#######
#######
#######'

str6squares = '..#....
....#..
.#....#
...#...
#....#.
..#....
....#..
'

AoC20261203.new
