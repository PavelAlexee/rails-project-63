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
      input_type = input_data[:type]
      klass_name = "HexletCode::Inputs::#{input_type.capitalize}Input"
      klass = Object.const_get(klass_name)
      klass.render(input_data[:name], input_data[:value], **input_data[:options])
    end

    def self.render_submit(submit_data)
      HexletCode::Tag.build('input', type: 'submit', value: submit_data[:value], **submit_data[:options])
    end

    private

    def const_get(klass_name)
      define_method(klass_name) do
        klass_name
      end
    end
  end
end
