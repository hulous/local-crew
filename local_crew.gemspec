# frozen_string_literal: true

require_relative "lib/local_crew/version"

Gem::Specification.new do |spec|
  spec.name          = "local_crew"
  spec.version       = LocalCrew::VERSION
  spec.summary       = "Local AI crew validation tooling for Ollama bindings."
  spec.description   = "Validates Ollama role bindings against machine profiles, estimates persistent model RAM usage, and pulls missing models via Ollama HTTP API."
  spec.authors       = ["local-crew contributors"]
  spec.email         = ["hello@example.com"]
  spec.license       = "MIT"
  spec.homepage      = "https://github.com/your-org/local-crew"
  spec.required_ruby_version = Gem::Requirement.new(">= 2.7")

  spec.files         = Dir.glob("**/*", File::FNM_DOTMATCH).reject do |path|
    path.start_with?(".git") || path.start_with?("pkg") || path.start_with?("tmp") || File.directory?(path)
  end
  spec.bindir        = "bin"
  spec.executables   = ["validate_bindings", "pull_models"]
  spec.require_paths = ["lib"]

  spec.add_runtime_dependency "json-schema", "~> 4.3"

  spec.add_development_dependency "rspec", "~> 3.13"
  spec.add_development_dependency "webmock", "~> 3.24"
  spec.add_development_dependency "rake", "~> 13.2"
end
