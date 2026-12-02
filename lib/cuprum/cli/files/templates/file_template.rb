# frozen_string_literal: true

require 'cuprum/cli/files/template'
require 'cuprum/cli/files/templates'

module Cuprum::Cli::Files::Templates
  FileTemplate = Cuprum::Cli::Files::Template.define(:file_path, :file_system)

  # Data class representing a template defined on a file.
  #
  # @!attribute [r] file_path
  #   @return [String] the path to the file containing the raw template String
  #     used to render the template.
  class FileTemplate < Cuprum::Cli::Files::Template
    # @param file_path [String] the path to the file containing the raw
    #   template String.
    def self.build(file_path)
      engine =
        case File.extname(file_path)
        when '.erb' then Cuprum::Cli::Files::Engines::ERB
        end

      new(engine:, file_path:)
    end

    # @overload initialize(file_path:, engine: nil)
    #   @param engine [Symbol] the engine used to generate the template
    #     contents.
    #   @param file_path [String] the path to the template file.
    def initialize(file_path:, engine: nil, file_system: nil, **)
      file_system ||= Cuprum::Cli::Dependencies.provider.get('file_system')

      super(engine:, file_path:, file_system:, **)
    end

    private

    def raw_value
      success(file_system.read_file(file_path))
    rescue Cuprum::Cli::Dependencies::FileSystem::FileNotFoundError
      error = Cuprum::Cli::Files::Errors::MissingTemplate.new(
        message:       'unable to generate file',
        template_path: file_path
      )
      failure(error)
    end

    def template_name = file_path
  end
end
