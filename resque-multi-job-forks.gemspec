# frozen_string_literal: true

$:.push File.expand_path('lib', __dir__)

Gem::Specification.new do |s|
  s.name        = 'resque-multi-job-forks'
  s.version     = '0.6.0'
  s.authors     = ['Mick Staugaard', 'Luke Antins', 'Sergio Tulentsev']
  s.email       = ['mick@zendesk.com', 'luke@lividpenguin.com', 'sergei.tulentsev@gmail.com']
  s.homepage    = 'https://github.com/stulentsev/resque-multi-job-forks'
  s.summary     = 'Have your resque workers process more that one job'
  s.description = 'When your resque jobs are frequent and fast, ' \
                  'the overhead of forking and running your after_fork might get too big.'
  s.required_ruby_version = '>= 4.0'

  s.add_dependency('json')
  # Patches Resque::Worker internals: check them on each resque minor version.
  s.add_dependency('resque', '>= 2.6', '< 4')

  s.files         = Dir['lib/**/*']
  s.require_paths = ['lib']
end
