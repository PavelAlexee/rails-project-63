module HexletCode
  module Inputs
    class StringInput < BaseInput
      TAG_NAME = 'input'.freeze

      def initialize(attributes = {})
        @attrs = attributes
      end

      def render
        build_lable(name) + HexletCode::Tag.build(TAG_NAME, **final_attrs)
      end
    end
  end
end

# def build_input(name, **attrs)
#   type = attrs.delete(:type) || 'text'
#   value = attrs.delete(:value)

#   final_attrs = { name: name, type: type, value: value }
#   final_attrs.merge!(attrs)

#   build_lable(name) + HexletCode::Tag.build('input', **final_attrs)
# end

# def build_lable(name)
#   final_attrs = { for: name }

#   HexletCode::Tag.build('label', **final_attrs) { name.capitalize.to_s }
# end
