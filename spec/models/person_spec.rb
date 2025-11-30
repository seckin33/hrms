require 'rails_helper'

RSpec.describe Person, type: :model do
  describe '#strip_values' do
    it 'removes trailing slashes from linkedin url' do
      person = Person.new(linkedin: 'https://www.linkedin.com/in/test//')
      person.send(:strip_values)
      expect(person.linkedin).to eq('https://www.linkedin.com/in/test')
    end
  end
end
