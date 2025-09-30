# frozen_string_literal: true

module HexletCode
  autoload :Tag, 'hexlet_code/tag'
  autoload :VERSION, 'hexlet_code/version'
  autoload :FormBuilder, 'hexlet_code/form_builder'
  autoload(:Inputs, 'hexlet_code/inputs')

  class Error < StandardError; end

  # def self.form_for(entity, **attributes, &)
  #   form_attrs = { action: '#', method: 'post' }
  #   form_attrs[:action] = attributes.delete(:url) if attributes.key?(:url)
  #   form_attrs.merge!(attributes)

  #   form_builder = FormBuilder.new(entity)
  #   yield form_builder if block_given?
  #   Tag.build('form', **form_attrs) { form_builder.to_s }
  # end

  def self.form_for(entity, attributes = {})
    builded_form = FormBuilder.new(entity, attributes)

    yield(builded_form) if block_given
    FormRenderer.render_html(builded_form.form_body)
  end
end
