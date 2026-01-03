# frozen_string_literal: true

require 'sidekiq/api'

module SidekiqQueueMetrics
  class Sampler
    def initialize(stats_provider: default_stats_provider)
      @stats_provider = stats_provider
    end

    def snapshot
      stats = @stats_provider.call
      stats ||= { queues: {}, enqueued: nil, scheduled: nil, retrying: nil, dead: nil }
      Snapshot.new(
        queues: stats[:queues] || {},
        enqueued: stats[:enqueued],
        scheduled: stats[:scheduled],
        retrying: stats[:retrying],
        dead: stats[:dead]
      )
    end

    private

    def default_stats_provider
      lambda do
        stats = Sidekiq::Stats.new
        {
          queues: stats.queues,
          enqueued: stats.enqueued,
          scheduled: stats.scheduled_size,
          retrying: stats.retry_size,
          dead: stats.dead_size
        }
      rescue StandardError
        nil
      end
    end
  end
end
