# frozen_string_literal: true

module HexletCode
  autoload :Tag, 'hexlet_code/tag'
  autoload :VERSION, 'hexlet_code/version'
  autoload :FormBuilder, 'hexlet_code/form_builder'
  autoload :FormRenderer, 'hexlet_code/form_renderer'
  autoload(:Inputs, 'hexlet_code/input')

  class Error < StandardError; end

  def self.form_for(entity, attributes = {})
    builded_form = FormBuilder.new(entity, attributes)

    yield(builded_form) if block_given?
    FormRenderer.render_html(builded_form.form_body)
  end
end
