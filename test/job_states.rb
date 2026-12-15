# Run with bin/rails runner --skip-executor in a fresh development app, with workers stopped.
abort "Use an empty development queue" unless Rails.env.development? && SolidQueue::Job.none?

class BlueprintJob < ActiveJob::Base
  self.queue_adapter = :solid_queue
end

SolidQueue::Job.transaction do
  BlueprintJob.perform_later
  BlueprintJob.set(wait: 1.hour).perform_later

  session = ActionDispatch::Integration::Session.new(Rails.application)
  session.host! "localhost"
  %w[pending scheduled].each do |state|
    session.get "/avo/resources/solid_queue_jobs", params: {scope: state}
    raise "#{state} returned #{session.response.status}" unless session.response.successful?

    badges = session.response.parsed_body.css('tbody [data-field-id="status"]').map { |cell| cell.text.strip }
    raise "Expected only #{state}, got #{badges.inspect}" unless badges == [state.capitalize]
  end

  raise ActiveRecord::Rollback
end
