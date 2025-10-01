# frozen_string_literal: true

module HexletCode
  module Inputs
    class TextInput < BaseInput
      def self.render(name, value, **options)
        rows = options.delete(:rows) || DEFAULT_ROWS
        cols = options.delete(:cols) || DEFAULT_COLS

        textarea_attrs = { name: name, cols: cols, rows: rows }.merge(options)

        build_label(name) + HexletCode::Tag.build('textarea', **textarea_attrs) { value }
      end
    end
  end
end
