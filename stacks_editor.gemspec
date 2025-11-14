# frozen_string_literal: true

require_relative "lib/stacks_editor/version"

Gem::Specification.new do |spec|
  spec.name          = "stacks-editor-rails"
  spec.version       = StacksEditor::VERSION
  spec.authors       = ["Daniel Rice"]
  spec.email         = ["daniel@example.com"]

  spec.summary       = "Replace Trix with Stack Overflow's Stacks Editor in Rails ActionText"
  spec.description   = "A Rails engine that integrates Stack Overflow's Stacks Editor as a replacement for Trix in ActionText"
  spec.homepage      = "https://github.com/yourusername/stacks-editor-rails"
  spec.license       = "MIT"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.md"

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir["{app,config,lib}/**/*", "MIT-LICENSE", "Rakefile", "README.md"]
  end

  spec.add_dependency "rails", ">= 6.0"
  spec.add_dependency "actiontext", ">= 6.0"
end

