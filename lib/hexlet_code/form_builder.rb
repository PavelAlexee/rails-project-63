# frozen_string_literal: true

module HexletCode
  class FormBuilder
    def initialize(entity, attributes = {})
      @entity = entity
      @form_attrs = form_attrs(attributes)
      @form_body = initialize_form_body(attributes)
    end

    private

    def form_attrs(attributes)
      action = attributes.fetch(:url, '#')
      method = attributes.fetch(:method, 'post')

      { action: action, method: method }
    end

    def initialize_form_body(attributes)
      @form_body = { inputs: [], submit: { options: nil },
                     form_options: @form_attrs.merge(attributes.except(:url, :method)) }
    end

    #  @form_body = { inputs: [], submit: { options: nil }, form_options: { action:, method: }.merge(attributes.except(:url, :method)) }

    # builded_form = FormBuilder.new(entity, attributes)

    # yield(builded_form) if block_given
    # FormRenderer.render_html(builded_form.form_body)
    #
    # def self.form_for(entity, **attributes, &)
    #   form_attrs = { action: '#', method: 'post' }
    #   form_attrs[:action] = attributes.delete(:url) if attributes.key?(:url)
    #   form_attrs.merge!(attributes)

    #   form_builder = FormBuilder.new(entity)
    #   yield form_builder if block_given?
    #   Tag.build('form', **form_attrs) { form_builder.to_s }
    # end

    def input(name, **attrs)
      raise NoMethodError, "undefined method `#{name}' for #{@entity.inspect}" unless @entity.respond_to?(name)

      value = @entity.public_send(name)
      attrs[:value] = value

      @fields << if attrs[:as] == :text
                   build_textarea(name, **attrs)
                 else
                   build_input(name, **attrs)
                 end
    end

    def submit(button_value = 'Save', **attrs)
      final_attrs = { type: 'submit', value: button_value }
      final_attrs.merge!(attrs)

      @fields << HexletCode::Tag.build('input', **final_attrs)
    end

    def to_s
      @fields.join
    end

    private

    def build_input(name, **attrs)
      type = attrs.delete(:type) || 'text'
      value = attrs.delete(:value)

      final_attrs = { name: name, type: type, value: value }
      final_attrs.merge!(attrs)

      build_lable(name) + HexletCode::Tag.build('input', **final_attrs)
    end

    def build_lable(name)
      final_attrs = { for: name }

      HexletCode::Tag.build('label', **final_attrs) { name.capitalize.to_s }
    end

    def build_textarea(name, **attrs)
      attrs.delete(:as)
      rows = attrs.delete(:rows) || 40
      cols = attrs.delete(:cols) || 20
      value = attrs.delete(:value)

      attrs = { name: name, cols: cols, rows: rows }.merge(attrs)
      build_lable(name) + HexletCode::Tag.build('textarea', **attrs) { value }
    end
  end
end
