# Sidekiq Queue Metrics

Expose live Sidekiq queue lengths as Prometheus metrics so autoscalers and dashboards can react to backlog growth.

## Installation

Add the gem to your Sidekiq/Rails project:

```ruby
# Gemfile
gem 'sidekiq-queue-metrics', git: 'https://github.com/reallyenglish-global/sidekiq-queue-metrics.git'
```

Configure it (e.g., in `config/initializers/sidekiq_queue_metrics.rb`):

```ruby
SidekiqQueueMetrics.configure do |config|
  config.metric_prefix = 'myapp'
end
```

Mount the exporter as a Rack endpoint:

```ruby
match '/sidekiq-metrics', to: SidekiqQueueMetrics.rack_app, via: :get
```

By default the sampler reads `Sidekiq::Stats`, but you can provide your own stats provider:

```ruby
custom_provider = -> { { queues: { critical: 5 }, enqueued: 5, scheduled: 0, retrying: 0, dead: 0 } }
SidekiqQueueMetrics.configure do |config|
  config.sampler = SidekiqQueueMetrics::Sampler.new(stats_provider: custom_provider)
end
```

## Metrics

The exporter emits gauges such as:

- `myapp_sidekiq_enqueued_jobs`
- `myapp_sidekiq_scheduled_jobs`
- `myapp_sidekiq_retry_jobs`
- `myapp_sidekiq_dead_jobs`
- `myapp_sidekiq_queue_size{queue="default"}`

Scrape the endpoint with Prometheus (or configure the Kubernetes custom metrics adapter) and wire HPAs to scale workers whenever a queue exceeds the acceptable backlog.

## Development

1. `bundle install`
2. `bundle exec rake spec`
3. `bundle exec rubocop` (optional)
