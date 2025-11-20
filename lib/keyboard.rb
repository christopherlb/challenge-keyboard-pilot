# frozen_string_literal: true
require 'coord'

class Keyboard
  attr_accessor :lookup
  def initialize(keyboard)
    @keyboard = keyboard
    @cur = Coord.new(0,0)
    @lookup = {}
    r = 0
    @keyboard.each do |row|
      c = 0
      row.each do |_|
        target = @keyboard[r][c].to_s
        @lookup[target] = Coord.new(r,c)
        c += 1
      end
      r += 1
    end
  end

  def press(char)
    r,c = @cur.row,@cur.col
    cur_char = @keyboard[r][c]

    return 'p' if cur_char == char

    result = ''

    target_coord = @lookup[char]
    col_delta = target_coord.col - r
    symbol = col_delta > 0 ? 'r' : 'l'
    (col_delta.abs).times { result += symbol }


    # col_delta = target_coord.col - c

    result += 'p'
    result
  end
end
