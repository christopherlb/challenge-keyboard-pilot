# frozen_string_literal: true

class Typer
  def initialize(keyboard)
    @keyboard = keyboard
  end

  def type(word)
    moves = ''
    word.each_char do |char|
      moves += @keyboard.press(char)
    end

    moves
  end
end
