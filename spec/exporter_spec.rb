# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SidekiqQueueMetrics::Exporter do
  describe '#call' do
    it 'renders Prometheus metrics for provided snapshot' do
      snapshot = SidekiqQueueMetrics::Snapshot.new(
        queues: { 'default' => 5, 'critical' => 2 },
        enqueued: 7,
        scheduled: 1,
        retrying: 0,
        dead: 0
      )
      sampler = instance_double(SidekiqQueueMetrics::Sampler, snapshot: snapshot)
      exporter = described_class.new(sampler: sampler, metric_prefix: 'testapp')

      status, headers, body = exporter.call({})

      expect(status).to eq(200)
      expect(headers['Content-Type']).to eq('text/plain; version=0.0.4')
      payload = body.join
      expect(payload).to include('testapp_sidekiq_enqueued_jobs 7')
      expect(payload).to include('testapp_sidekiq_queue_size{queue="default"} 5')
      expect(payload).to include('testapp_sidekiq_queue_size{queue="critical"} 2')
    end
  end
end
