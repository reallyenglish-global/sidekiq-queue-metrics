# frozen_string_literal: true

require 'sidekiq_queue_metrics'

RSpec.configure do |config|
  config.expect_with :rspec do |c|
    c.syntax = :expect
  end
end
