class Avo::Resources::SolidQueueJob < Avo::BaseResource
  self.title = :class_name
  self.model_class = "SolidQueue::Job"
  self.authorization_policy = SolidQueue::OperatorPolicy
  self.includes = %i[ready_execution claimed_execution failed_execution scheduled_execution blocked_execution]

  def fields
    field :id, as: :id
    field :class_name, as: :text, name: "Job", link_to_record: true
    field :status, as: :badge, options: {success: "Finished", info: "In progress", warning: "Blocked", danger: "Failed", violet: "Scheduled"} do
      case record.status
      when :ready then "Pending"
      when :claimed then "In progress"
      else record.status.to_s.humanize
      end
    end
    field :queue_name, as: :text, name: "Queue"
    field :priority, as: :number, sortable: true
    field :created_at, as: :date_time, name: "Enqueued at", sortable: true
    field :scheduled_at, as: :date_time, sortable: true
    field :finished_at, as: :date_time, only_on: :show
    field :active_job_id, as: :text, only_on: :show
    field :concurrency_key, as: :text, only_on: :show
    field :arguments, as: :code do
      JSON.pretty_generate(record.arguments["arguments"])
    end

    return unless view.show? && record

    field :batch, as: :belongs_to if record.batched?
    if record.claimed?
      field :worker_id, as: :number do
        record.claimed_execution.process_id
      end
      field :started_at, as: :date_time do
        record.claimed_execution.created_at
      end
    elsif record.blocked?
      field :blocked_until, as: :date_time do
        record.blocked_execution.expires_at
      end
    elsif record.failed?
      field :error, as: :text do
        failure = record.failed_execution
        "#{failure.exception_class}: #{failure.message}"
      end
      field :failed_at, as: :date_time do
        record.failed_execution.created_at
      end
    end
  end

  def scopes
    scope Avo::Scopes::Pending
    scope Avo::Scopes::InProgress
    scope Avo::Scopes::Scheduled
    scope Avo::Scopes::Blocked
    scope Avo::Scopes::Failed
    scope Avo::Scopes::Finished
  end

  def filters
    filter Avo::Filters::QueueName
    filter Avo::Filters::JobClass
  end

  def actions
    action Avo::Actions::DispatchScheduled if view.index? || record&.scheduled?
    action Avo::Actions::Discard unless view.show? && (record&.claimed? || record&.finished?)
  end
end
