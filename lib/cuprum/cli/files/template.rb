# frozen_string_literal: true

require 'cuprum/processing'
require 'sleeping_king_studios/tools/toolbox/heritable_data'

require 'cuprum/cli/files'

module Cuprum::Cli::Files
  Template = SleepingKingStudios::Tools::Toolbox::HeritableData.define(:engine)

  # Data class representing a file generator template.
  #
  # @!attribute [r] engine
  #   @return [String] the name of the engine used to render the template.
  #
  #   @see Cuprum::Cli::Files::Engines
  class Template < Data
    include Cuprum::Processing
    include Cuprum::ResultHelpers
    include Cuprum::Steps

    # @param engine [Symbol] the engine used to generate the template contents.
    def initialize(engine: nil, **)
      super
    end

    # Renders the template.
    #
    # This method returns a Cuprum::Result, which contains either the rendered
    # template (as result.value) or the error that prevented the template from
    # being rendered (as result.error, an instance of Cuprum::Error).
    #
    # @example Successfully rendering a template.
    #   result = template.call(person: 'starfighter')
    #
    #   result.success?
    #   #=> true
    #   result.value
    #   #=> "Greetings, starfighter!"
    #
    # @example Failure to render a template.
    #   result = template.call(person: 'frenemy')
    #
    #   result.success?
    #   #=> false
    #   result.error.message
    #   #=> "unable to greet contact 'frenemy' - contact is blocked"
    #
    # @see Cuprum::Processing#call
    def call(*args, **kwargs, &)
      steps { super }
    end

    private

    def apply_engine(template, **parameters)
      return template unless engine

      engine_class = Cuprum::Cli::Files::Engines.fetch(engine) do
        return failure(unknown_engine_error)
      end

      engine_class.new(template_name:).call(template, **parameters)
    end

    def process(**parameters)
      template = step { raw_value }

      apply_engine(template, **parameters)
    end

    def raw_value
      error = Cuprum::Errors::CommandNotImplemented.new(command: self)

      failure(error)
    end

    def template_name = nil

    def unknown_engine_error
      details = "unknown template engine #{engine.inspect}"

      Cuprum::Cli::Files::Errors::TemplateError.new(
        details:,
        message: "unable to render template - #{details}"
      )
    end
  end
end
