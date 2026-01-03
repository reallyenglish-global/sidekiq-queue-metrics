# frozen_string_literal: true

require_relative 'sidekiq_queue_metrics/version'
require_relative 'sidekiq_queue_metrics/configuration'
require_relative 'sidekiq_queue_metrics/snapshot'
require_relative 'sidekiq_queue_metrics/sampler'
require_relative 'sidekiq_queue_metrics/exporter'

module SidekiqQueueMetrics
  class << self
    def configure
      yield configuration
    end

    def configuration
      @configuration ||= Configuration.new
    end

    def rack_app
      configuration.exporter ||= Exporter.new(
        sampler: configuration.sampler,
        metric_prefix: configuration.metric_prefix
      )
    end

    def reset!
      @configuration = nil
    end
  end
end
