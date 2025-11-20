require 'rspec'
require 'foo'

RSpec.describe 'sanity' do
  it 'can pass' do
    expect(true).to eq true
  end
  xit 'can fail' do
    expect(true).to eq false
  end

  it 'foo' do
    expect(Foo.new.hello).to eq 'hi'
  end
end