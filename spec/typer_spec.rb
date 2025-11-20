require 'rspec'
require 'typer'
require 'keyboard'

RSpec.describe Typer do
  let(:mock_kb) { double(Keyboard) }
  subject(:typer) { Typer.new(mock_kb) }

  before do
    allow(mock_kb).to receive(:press).with('a').and_return 'dp'
    allow(mock_kb).to receive(:press).with('w').and_return 'rup'
    allow(mock_kb).to receive(:reset)
  end

  describe '#type' do
    it 'calls the keyboard' do
      expect(mock_kb).to receive(:press).with('a').ordered
      expect(mock_kb).to receive(:press).with('w').ordered
      subject.type('aw')
    end

    it 'returns the concatenated moves' do
      expect(subject.type('aw')).to eq('dprup')
    end

    it 'resets the keyboard at the end' do
      expect(mock_kb).to receive(:reset)
      subject.type('aw')
    end
  end
end