source "https://rubygems.org"


gem "rails", "~> 7.1.0"
group :development, :test do
  gem "sqlite3", "~> 1.4"
end

group :production do
  gem "pg"
end
gem "puma", ">= 5.0"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "jbuilder"
gem "bcrypt", "~> 3.1.7"
gem "tzinfo-data", platforms: %i[ windows jruby ]
gem "bootsnap", require: false

group :development, :test do
  gem "debug", platforms: %i[ mri windows ]
end

group :development do
  gem "web-console"
end
