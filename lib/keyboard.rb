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
    if @keyboard[@cur.row][@cur.col] == char
      return 'p'
    end

    target = find(char)


  end

  def find(char)

  end
end
