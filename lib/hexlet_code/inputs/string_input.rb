# frozen_string_literal: true

module HexletCode
  module Inputs
    class StringInput < BaseInput
      def self.render(name, value, **options)
        input_attrs = { name: name, type: 'text', value: value }.merge(options)
        build_label(name) + HexletCode::Tag.build(TAG_NAME, **input_attrs)
      end
    end
  end
end
