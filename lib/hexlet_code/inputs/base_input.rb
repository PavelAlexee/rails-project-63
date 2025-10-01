# frozen_string_literal: true

module HexletCode
  module Inputs
    class BaseInput
      DEFAULT_ROWS = 40
      DEFAULT_COLS = 20
      TAG_NAME = 'input'

      def self.build_label(name)
        HexletCode::Tag.build('label', for: name) { name.capitalize }
      end
    end
  end
end
