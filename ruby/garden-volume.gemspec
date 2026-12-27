# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name = "garden-volume"
  spec.version = "1.0.0"
  spec.summary = "Soil, compost and mulch volumes for raised beds and pots"
  spec.authors = ["Justas Arbatauskis"]
  spec.homepage = "https://sodybai.lt/"
  spec.license = "MIT"
  spec.metadata = { "source_code_uri" => "https://github.com/ello-lithuania/garden-volume" }
  spec.required_ruby_version = ">= 2.7"
  spec.files = Dir.chdir(__dir__) { Dir["lib/**/*.rb", "README.md", "LICENSE"] }
end
