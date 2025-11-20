# frozen_string_literal: true
require 'coord'

class Keyboard
  attr_accessor :lookup

  def initialize(keyboard, prefer_horiz_first = true)
    @keyboard = keyboard
    @cur = Coord.new(0,0)
    @lookup = {}
    @prefer_horiz_first = prefer_horiz_first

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
    raise 'Keyboard does not support "' + char + '"' unless target_coord

    @cur = target_coord

    if @prefer_horiz_first
      result = move_cols(c, result, target_coord)
      result = move_rows(r, result, target_coord)
    else
      result = move_rows(r, result, target_coord)
      result = move_cols(c, result, target_coord)
    end

    result + 'p'
  end

  def reset
    @cur = Coord.new(0,0)
  end

  private

  def move_rows(r, result, target_coord)
    row_delta = target_coord.row - r
    symbol = row_delta > 0 ? 'd' : 'u'
    (row_delta.abs).times { result += symbol }
    result
  end

  def move_cols(c, result, target_coord)
    col_delta = target_coord.col - c
    symbol = col_delta > 0 ? 'r' : 'l'
    (col_delta.abs).times { result += symbol }
    result
  end
end
