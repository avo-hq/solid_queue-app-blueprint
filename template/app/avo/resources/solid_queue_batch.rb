class Avo::Resources::SolidQueueBatch < Avo::BaseResource
  self.model_class = "SolidQueue::Batch"
  self.authorization_policy = SolidQueue::OperatorPolicy
  self.title = -> { record.description.presence || "Batch ##{record.id}" }

  def fields
    field :id, as: :id
    field :description, as: :text, link_to_record: true
    field :status, as: :badge, options: {success: :completed, danger: :failed, info: :enqueued}
    field :total_jobs, as: :number
    field :completed_jobs, as: :number
    field :failed_jobs, as: :number
    field :enqueued_at, as: :date_time, sortable: true
    field :finished_at, as: :date_time, only_on: :show
    field :active_job_batch_id, as: :text, only_on: :show
    field :metadata, as: :code, pretty_generated: true
  end
end
