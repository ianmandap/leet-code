# 8 Queens Problem
## Problem Statement
> How many ways can you put 8 queens on a 8x8 chessboard without 2 queens attacking each other. This means no two queens are on the same row, column, or diagonal

## Pseudocode
1. Start at the leftmost corner
2. Base Case: save board and terminate if all queens have been placed
3. For every row in the column, check if you can place a Queen
     - if you can place, mark the cell and recursively solve for the next column
     - if placing doesn't lead to a complete solution, backtrack and remove Queen from current position

Constraints for checking if a Queen is placeable:
- since we are placing Queens and checking all possible cells left-to-right, top-to-bottom, we can limit our checks to the left of a cell
- Row Constraint: check to the left of a cell since no two Queens are on the same row
- Left-Up Diagonal: check diagonals
- Left-Down Diagonal: check diagonals

## Learnings
#### Concept of Backtracking
- A recursive approach for solving problems where we search for all possible solutions and stops all further moves if the solution is declined at any step, goes back to the previous step (backtrack), and explores other options

#### Ruby makes shallow copies of objects by default
- when saving the 2D board states to a list, we have to deep copy the array and its elements since just pushing the variable containing the board state is a shallow copy/reference and so future mutations will affect the referenced object.
- deep copy can be done with `Marshal.load(Marshal.dump(obj))` <sup>1</sup> which is a way of "serializing" an object by dumping the object into a binary character stream to be written to a file. The trick is to "unserialize" it immediately to get the same object
-  or deep copy by [calling clone on the array elements](https://stackoverflow.com/a/46839590)<sup>2</sup> <sup>3</sup> with `arr.map(&:clone)`   

### References
[1] https://www.thoughtco.com/making-deep-copies-in-ruby-2907749

[2] https://stackoverflow.com/a/46839590

[3] https://www.rubyguides.com/2018/11/dup-vs-clone/