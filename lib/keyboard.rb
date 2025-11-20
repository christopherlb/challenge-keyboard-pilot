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

  def press(key)
    char = key.to_s

    r,c = @cur.row,@cur.col
    cur_char = @keyboard[r][c]

    return 'p' if cur_char == char

    result = ''

    target_coord = @lookup[char]
    @cur = target_coord

    col_delta = target_coord.col - c
    symbol = col_delta > 0 ? 'r' : 'l'
    (col_delta.abs).times { result += symbol }

    row_delta = target_coord.row - r
    symbol = row_delta > 0 ? 'd' : 'u'
    (row_delta.abs).times { result += symbol }

    result + 'p'
  end
end
