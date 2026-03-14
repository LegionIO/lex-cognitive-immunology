# frozen_string_literal: true

require 'legion/extensions/cognitive_immunology/version'
require 'legion/extensions/cognitive_immunology/helpers/constants'
require 'legion/extensions/cognitive_immunology/helpers/threat'
require 'legion/extensions/cognitive_immunology/helpers/antibody'
require 'legion/extensions/cognitive_immunology/helpers/immune_engine'
require 'legion/extensions/cognitive_immunology/runners/cognitive_immunology'

module Legion
  module Extensions
    module CognitiveImmunology
      extend Legion::Extensions::Core if Legion::Extensions.const_defined? :Core
    end
  end
end
