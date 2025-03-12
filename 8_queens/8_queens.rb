require 'byebug'

class QueensBoard
  attr_accessor :solutions, :size, :board

  def initialize(size = 8)
    @size = size
    @board = create_board(size)
    @solutions = []

    solve(@board, 0)
  end

  def create_board(n = 8)
    Array.new(n) { Array.new(n, '.') }
  end

  # Since we're looking for all solutions and
  # placing Queens left-to-right, there won't be
  # pieces to the right/down as we progress
  # Check for constraints if Queen is placeable
  def safe?(board, r, c)
    # Row Constraint
    # Check left and right of cell
    return false if board[r].include?('Q')

    # Col Constraint
    # Check up and down of cell
    # Note: not really needed
    # (0...r).each do |row|
    #   return false if board[row][c] == 'Q'
    # end

    # upper-left Diagonal Constraint
    i = r
    j = c
    while i >= 0 && j >= 0
      return false if board[i][j] == 'Q'

      i -= 1
      j -= 1
    end

    # lower-left diagonal Constraint
    i = r
    j = c
    while i < size && j >= 0
      return false if board[i][j] == 'Q'

      i += 1
      j -= 1
    end

    # safe to place
    true
  end

  def solve(board, col)
    # base case: return if all queens placed
    if col >= size
      # ruby arrays are references only/ are shallow copies
      # so purposefully deep copy array and its contents
      # so it won't be affected by any future backtracking
      @solutions << board.map(&:clone)
      return
    end

    # start in leftmost col
    # and try all rows in current col,
    (0...size).each do |row|
      next unless safe?(board, row, col)

      # if can place in row, mark cell and solve recursively for other columns
      board[row][col] = 'Q'
      solve(board, col + 1)

      # if placing doesn't lead to complete solution
      # backtrack and remove Queen from current position
      board[row][col] = '.'
    end
  end
end

main = QueensBoard.new(8)
pp main.solutions.count
pp "Example: Solution #{main.solutions.count}"
pp main.solutions.last
