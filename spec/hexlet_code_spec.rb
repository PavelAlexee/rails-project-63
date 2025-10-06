# frozen_string_literal: true

require 'hexlet_code'
require 'spec_helper'

User = Struct.new(:name, :job, :gender, keyword_init: true)

# rubocop:disable Metrics/BlockLength
RSpec.describe HexletCode do
  let(:user) { User.new name: 'rob', job: 'hexlet', gender: 'm' }

  describe 'basic form generation' do
    it 'empty form' do
      expected = read_fixture('empty_form.html')
      expect(HexletCode.form_for(user)).to eq expected
    end

    it 'form with class' do
      result = HexletCode.form_for user, class: 'hexlet-form'
      expected = read_fixture('form_with_class.html')
      expect(result).to eq expected
    end

    it 'form with url and class' do
      result = HexletCode.form_for user, url: '/profile', class: 'hexlet-form'
      expected = read_fixture('form_with_url_and_class.html')
      expect(result).to eq expected
    end
  end

  describe 'input fields' do
    it 'name and job inputs' do
      result = HexletCode.form_for user do |f|
        f.input :name
        f.input :job, as: :text
      end
      expected = read_fixture('name_and_job_inputs.html')
      expect(result).to eq expected
    end

    it 'input with custom attributes' do
      result = HexletCode.form_for user, url: '#' do |f|
        f.input :name, class: 'user-input'
      end
      expected = read_fixture('input_with_custom_attributes.html')
      expect(result).to eq expected
    end
  end

  describe 'textarea fields' do
    it 'textarea with custom size' do
      result = HexletCode.form_for user do |f|
        f.input :job, as: :text, rows: 50, cols: 50
      end
      expected = read_fixture('textarea_with_custom_size.html')
      expect(result).to eq expected
    end
  end

  describe 'error handling' do
    it 'raises error for undefined field' do
      expect do
        HexletCode.form_for user do |f|
          f.input :age
        end
      end.to raise_error(NoMethodError)
    end
  end

  describe 'submit button' do
    it 'default submit' do
      result = HexletCode.form_for user, &:submit
      expected = read_fixture('default_submit.html')
      expect(result).to eq expected
    end

    it 'submit with custom text' do
      result = HexletCode.form_for user do |f|
        f.submit 'Wow'
      end
      expected = read_fixture('submit_with_custom_text.html')
      expect(result).to eq expected
    end
  end

  describe 'labels' do
    it 'label with input' do
      result = HexletCode.form_for user do |f|
        f.input :job
      end
      expected = read_fixture('label_with_input.html')
      expect(result).to eq expected
    end
  end

  def read_fixture(name)
    File.read(File.join(__dir__, 'fixtures', name)).strip
  end
end
# rubocop:enable Metrics/BlockLength
