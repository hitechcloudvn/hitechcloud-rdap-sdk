# frozen_string_literal: true

require_relative "lib/hitechcloud/rdap/version"

Gem::Specification.new do |spec|
  spec.name = "hitechcloud-rdap"
  spec.version = HiTechCloudRdap::VERSION
  spec.authors = ["HiTechCloud"]
  spec.summary = "Official Ruby SDK for HiTechCloud RDAP"
  spec.description = "Ruby client for HiTechCloud RDAP with request signing, retries and typed errors."
  spec.homepage = "https://github.com/hitechcloudvn/hitechcloud-rdap-sdk"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.0"
  spec.metadata = {
    "source_code_uri" => "https://github.com/hitechcloudvn/hitechcloud-rdap-sdk",
    "documentation_uri" => "https://developers.hitechcloud.vn/sdk",
    "rubygems_mfa_required" => "true"
  }
  spec.files = Dir["lib/**/*.rb", "README.md"]
  spec.require_paths = ["lib"]
end
