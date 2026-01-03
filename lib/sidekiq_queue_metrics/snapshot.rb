# frozen_string_literal: true

module SidekiqQueueMetrics
  class Snapshot
    attr_reader :queues, :enqueued, :scheduled, :retrying, :dead

    def initialize(queues:, enqueued:, scheduled:, retrying:, dead:)
      @queues = queues
      @enqueued = enqueued
      @scheduled = scheduled
      @retrying = retrying
      @dead = dead
    end

    def to_prometheus(metric_prefix: 'app')
      lines = []
      prefix = metric_prefix
      append_metric(lines, "#{prefix}_sidekiq_enqueued_jobs", 'Total jobs enqueued across all queues', enqueued)
      append_metric(lines, "#{prefix}_sidekiq_scheduled_jobs", 'Jobs scheduled for future execution', scheduled)
      append_metric(lines, "#{prefix}_sidekiq_retry_jobs", 'Jobs currently in the retry set', retrying)
      append_metric(lines, "#{prefix}_sidekiq_dead_jobs", 'Jobs in the dead set', dead)

      queues.each do |queue, size|
        next if size.nil?

        lines << "# HELP #{prefix}_sidekiq_queue_size Number of jobs in a Sidekiq queue"
        lines << "# TYPE #{prefix}_sidekiq_queue_size gauge"
        lines << %(#{prefix}_sidekiq_queue_size{queue="#{queue}"} #{size})
      end

      lines << '' unless lines.empty?
      lines.join("\n")
    end

    private

    def append_metric(lines, name, help, value)
      return if value.nil?

      lines << "# HELP #{name} #{help}"
      lines << "# TYPE #{name} gauge"
      lines << "#{name} #{value}"
    end
  end
end
