# frozen_string_literal: true

require 'cuprum/cli/files/template'
require 'cuprum/cli/files/templates'

module Cuprum::Cli::Files::Templates
  StringTemplate = Cuprum::Cli::Files::Template.define(:raw_template)

  # Data class representing a string literal template.
  #
  # @!attribute [r] raw_template
  #   @return [String] the base String value used when rendering the template.
  class StringTemplate < Cuprum::Cli::Files::Template
    # @param raw_template [String] the base String value used when rendering the
    #   template.
    #
    # @return [Cuprum::Cli::Files::Templates::StringTemplate] a StringTemplate
    #   instance with the specified raw template and no configured engine.
    def self.build(raw_template) = new(engine: nil, raw_template:)

    private

    def raw_value = raw_template
  end
end
