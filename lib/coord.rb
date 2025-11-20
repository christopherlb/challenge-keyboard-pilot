# frozen_string_literal: true

class Coord
  attr_reader :row, :col

  def initialize(row,col)
    @row,@col = row,col
  end
end
