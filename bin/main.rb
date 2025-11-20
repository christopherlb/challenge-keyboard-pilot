#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../lib', __dir__)

require('typer')
require('keyboard')

keys = [
  %i[q w e r t y u i o p],
  %i[a s d f g h j k l],
  %i[z x c v b n m]
]
keyboard = Keyboard.new(keys)
typer = Typer.new(keyboard)

while true do
  puts "Type a word"
  word =  gets.chomp
  puts typer.type(word)
end