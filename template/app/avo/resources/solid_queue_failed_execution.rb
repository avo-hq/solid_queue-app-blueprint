class Avo::Resources::SolidQueueFailedExecution < Avo::BaseResource
  self.includes = [:job]
  self.model_class = "SolidQueue::FailedExecution"
  self.authorization_policy = SolidQueue::OperatorPolicy
  self.title = -> { "#{record.job.class_name}: #{record.exception_class}" }

  def fields
    field :id, as: :id
    field :job, as: :belongs_to
    field :queue, as: :text do
      record.job.queue_name
    end
    field :exception_class, as: :text
    field :message, as: :text
    field :created_at, as: :date_time, name: "Failed at", sortable: true
    field :backtrace, as: :code do
      Array(record.backtrace).join("\n")
    end
  end

  def actions
    action Avo::Actions::Retry
    action Avo::Actions::Discard
  end
end
