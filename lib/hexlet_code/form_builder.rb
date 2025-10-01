# frozen_string_literal: true

module HexletCode
  class FormBuilder
    attr_reader :form_body

    def initialize(entity, attributes = {})
      @entity = entity
      @form_body = {
        inputs: [],
        submit: nil,
        form_options: form_attrs(attributes)
      }
    end

    def input(name, **options)
      raise NoMethodError, "undefined method `#{name}' for #{@entity.inspect}" unless @entity.respond_to?(name)

      value = @entity.public_send(name)
      input_type = options.delete(:as) || :string

      @form_body[:inputs] << {
        type: input_type,
        name: name,
        value: value,
        options: options
      }
    end

    def submit(button_value = 'Save', **options)
      @form_body[:submit] = {
        value: button_value,
        options: options
      }
    end

    private

    def form_attrs(attributes)
      action = attributes.fetch(:url, '#')
      method = attributes.fetch(:method, 'post')
      { action: action, method: method }.merge(attributes.except(:url, :method))
    end
  end
end
