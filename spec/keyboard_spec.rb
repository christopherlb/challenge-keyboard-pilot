require 'rspec'
require 'keyboard'

RSpec.describe Keyboard do
  describe 'keyboard mapping' do
    it 'maps correctly' do
      vals = [ %i[ q w e r ], %i[ a s d]]
      kb = Keyboard.new(vals)
      puts kb.lookup
      q = kb.lookup['q']
      expect(q.col).to eq(0)
      expect(q.row).to eq(0)

      d = kb.lookup['d']
      expect(d.col).to eq(2)
      expect(d.row).to eq(1)
    end
  end
end