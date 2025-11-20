require 'rspec'
require 'keyboard'

RSpec.describe Keyboard do
  let(:kb_vals) { [ %i[ q w e r ], %i[ a s d]] }
  subject(:kb) { Keyboard.new(kb_vals) }

  describe 'keyboard mapping' do
    it 'maps correctly' do
      kb = Keyboard.new(kb_vals)
      puts kb.lookup
      q = kb.lookup['q']
      expect(q.col).to eq(0)
      expect(q.row).to eq(0)

      d = kb.lookup['d']
      expect(d.col).to eq(2)
      expect(d.row).to eq(1)
    end
  end

  describe 'press' do
    it 'presses in place for q' do
      expect(subject.press('q')).to eq('p')
    end

    it 'presses in place for qq' do
      expect(subject.press('q')).to eq('p')
      expect(subject.press('q')).to eq('p')
    end

    it 'moves right qw' do
      expect(subject.press('q')).to eq('p')
      expect(subject.press('w')).to eq('rp')
    end

    it 'moves down qa' do
      expect(subject.press('q')).to eq('p')
      expect(subject.press('a')).to eq('dp')
    end

    it 'moves down up right qaw' do
      pre_seq = %i[q a]
      pre_seq.each { |c| subject.press(c) }

      expect(subject.press('w')).to eq('rup')
    end
  end
end