# hitechcloud-rdap (Ruby)

Official Ruby SDK for HiTechCloud RDAP. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-rdap", git: "https://github.com/hitechcloudvn/hitechcloud-rdap-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/rdap"

client = HiTechCloudRdap::Client.new # reads HITECHCLOUD_RDAP_URL
```

Errors inherit from `HiTechCloudRdap::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
