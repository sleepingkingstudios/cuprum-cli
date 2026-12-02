# frozen_string_literal: true

require 'cuprum/cli'
require 'sleeping_king_studios/docs/jekyll'

Cuprum::Cli.initializer.call

require 'cuprum/cli/integrations/async'
require 'cuprum/cli/integrations/thor/registry'

registry = Cuprum::Cli::Integrations::Thor::Registry.new

################################################################################
# CI Commands
################################################################################

registry.register Cuprum::Cli::Commands::Ci.commands,
  options: {
    gemfile: 'gemfiles/default.gemfile'
  }
registry.register Cuprum::Cli::Commands::Ci::RSpecCommand,
  description: 'Runs the RSpec tests including specs for Async commands.',
  full_name:   'ci:rspec:async',
  options:     {
    env:     { integration: 'async' },
    gemfile: 'gemfiles/integrations_async.gemfile'
  }
registry.register Cuprum::Cli::Commands::Ci::RSpecCommand,
  description: 'Runs the RSpec tests including specs for the Thor integration.',
  full_name:   'ci:rspec:thor',
  options:     {
    env:     { integration: 'thor' },
    gemfile: 'gemfiles/integrations_thor.gemfile'
  }

################################################################################
# File Commands
################################################################################

registry.register Cuprum::Cli::Commands::File.commands

################################################################################
# Docs Commands
################################################################################
registry.register SleepingKingStudios::Docs::Jekyll.commands
