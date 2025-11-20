require 'rspec'
require 'keyboard'

RSpec.describe Keyboard do
  let(:kb_vals) { [ %i[ q w e r ], %i[ a s d]] }
  let(:prefer_horiz_first) { true }
  subject(:kb) { Keyboard.new(kb_vals, prefer_horiz_first) }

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

  describe '#press' do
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

    it 'moves down right up qaw' do
      pre_seq = %i[q a]
      pre_seq.each { |c| subject.press(c) }

      expect(subject.press('w')).to eq('rup')
    end

    describe 'when we prefer vertical first' do
      let(:prefer_horiz_first) { false }

      it 'moves down up right qaw' do
        pre_seq = %i[q a]
        pre_seq.each { |c| subject.press(c) }

        expect(subject.press('w')).to eq('urp')
      end
    end

    it 'fails gracefully with smilies' do
      expect { subject.press('☺') }.to raise_error
    end
  end

  describe '#reset' do
    it 'resets position to q' do
      subject.press('q')
      expect(subject.press('w')).to eq('rp')
      expect(subject.press('w')).not_to eq('rp')

      subject.reset
      expect(subject.press('w')).to eq('rp')

    end
  end
end