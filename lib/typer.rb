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

    # Move back to the starting position after the word
    # Nb, I don't recall this being in the spec, but seems like a reasonable assumption
    @keyboard.reset

    moves
  end
end
