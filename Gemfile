# frozen_string_literal: true

source 'https://rubygems.org'

gemspec

gem 'resque', ENV['RESQUE_VERSION'] if ENV['RESQUE_VERSION']

group :development, :test do
  gem 'rake', '~> 13.0'
  gem 'rubocop', '~> 1.0'
  gem 'test-unit', '~> 3.6'
end
