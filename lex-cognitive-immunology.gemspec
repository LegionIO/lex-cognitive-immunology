# frozen_string_literal: true

require_relative 'lib/legion/extensions/cognitive_immunology/version'

Gem::Specification.new do |spec|
  spec.name          = 'lex-cognitive-immunology'
  spec.version       = Legion::Extensions::CognitiveImmunology::VERSION
  spec.authors       = ['Esity']
  spec.email         = ['matthewdiverson@gmail.com']

  spec.summary       = 'LEX Cognitive Immunology'
  spec.description   = 'Cognitive immune system for brain-modeled agentic AI — defense against memetic threats, manipulation, and cognitive viruses'
  spec.homepage      = 'https://github.com/LegionIO/lex-cognitive-immunology'
  spec.license       = 'MIT'
  spec.required_ruby_version = '>= 3.4'

  spec.metadata['homepage_uri']        = spec.homepage
  spec.metadata['source_code_uri']     = 'https://github.com/LegionIO/lex-cognitive-immunology'
  spec.metadata['documentation_uri']   = 'https://github.com/LegionIO/lex-cognitive-immunology'
  spec.metadata['changelog_uri']       = 'https://github.com/LegionIO/lex-cognitive-immunology'
  spec.metadata['bug_tracker_uri']     = 'https://github.com/LegionIO/lex-cognitive-immunology/issues'
  spec.metadata['rubygems_mfa_required'] = 'true'

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir.glob('{lib,spec}/**/*') + %w[lex-cognitive-immunology.gemspec Gemfile]
  end
  spec.require_paths = ['lib']
  spec.add_development_dependency 'legion-gaia'
end
