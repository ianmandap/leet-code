require 'debug'
require 'byebug'
require_relative '../../../AoC/modules/timer'

class AoC20261201
  include Timer

  def initialize
    @hash = {}

    time_execution do
      solve
      print_answer
    end
  end

  def solve
    input_file = './AoC/2026/01/input.txt'
    file = File.open(File.expand_path(input_file))
    file.each do |line|
      id = line.chomp.to_i

      if @hash[id].nil?
        @hash[id] = 1
      else
        @hash[id] += 1
      end
    end
  end

  def print_answer
    top_3 = @hash.sort_by { |k, v| -v }.first(3).map(&:first).reduce(:*)
    puts top_3

    bot_3 = @hash.sort_by { |k, v| v }.first(3).map(&:first).reduce(:*)
    puts bot_3
  end
end

AoC20261201.new
