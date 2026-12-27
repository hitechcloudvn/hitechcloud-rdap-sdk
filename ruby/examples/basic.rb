# frozen_string_literal: true

# Credentials come from HITECHCLOUD_RDAP_KEY.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/rdap"

client = HiTechCloudRdap::Client.new
begin
  puts client.system.health.inspect
rescue HiTechCloudRdap::Error => e
  warn "#{e.class}: #{e.message}"
end
