# frozen_string_literal: true

require_relative 'lib/sidekiq_queue_metrics/version'

Gem::Specification.new do |spec|
  spec.name          = 'sidekiq-queue-metrics'
  spec.version       = SidekiqQueueMetrics::VERSION
  spec.authors       = ['Joey Wang']
  spec.email         = ['engineering@reallyenglish.com']

  spec.summary       = 'Expose Sidekiq queue lengths as Prometheus metrics'
  spec.description   = 'Rack-friendly exporter that reads queue depth from Sidekiq::Stats or a custom source so autoscalers can react to backlog.'
  spec.homepage      = 'https://github.com/reallyenglish-global/sidekiq-queue-metrics'
  spec.license       = 'MIT'

  spec.files         = Dir['lib/**/*.rb', 'README.md', 'LICENSE']
  spec.require_paths = ['lib']

  spec.metadata['homepage_uri'] = spec.homepage
  spec.metadata['source_code_uri'] = spec.homepage

  spec.add_dependency 'rack', '>= 2.0'
  spec.add_dependency 'sidekiq', '>= 6.0'

  spec.add_development_dependency 'rake', '>= 13.0'
  spec.add_development_dependency 'rspec', '>= 3.12'
end
