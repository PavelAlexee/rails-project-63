# frozen_string_literal: true

module HexletCode
  class FormRenderer
    def self.render_html(form_body)
      inputs_html = form_body[:inputs].map do |input_data|
        render_input(input_data)
      end.join

      submit_html = form_body[:submit] ? render_submit(form_body[:submit]) : ''

      HexletCode::Tag.build('form', **form_body[:form_options]) do
        inputs_html + submit_html
      end
    end

    def self.render_input(input_data)
      case input_data[:type]
      when :string
        Inputs::StringInput.render(input_data[:name], input_data[:value], **input_data[:options])
      when :text
        Inputs::TextInput.render(input_data[:name], input_data[:value], **input_data[:options])
      end
    end

    def self.render_submit(submit_data)
      HexletCode::Tag.build('input', type: 'submit', value: submit_data[:value], **submit_data[:options])
    end
  end
end
