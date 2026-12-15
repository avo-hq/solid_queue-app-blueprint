class Avo::Resources::SolidQueueRecurringTask < Avo::BaseResource
  self.model_class = "SolidQueue::RecurringTask"
  self.authorization_policy = SolidQueue::OperatorPolicy
  self.title = :key

  def fields
    field :id, as: :id
    field :key, as: :text, link_to_record: true
    field :schedule, as: :text
    field :class_name, as: :text
    field :queue_name, as: :text
    field :next_time, as: :date_time
    field :last_enqueued_time, as: :date_time
    field :command, as: :code
    field :arguments, as: :code, pretty_generated: true
    field :description, as: :text, only_on: :show
    field :priority, as: :number, only_on: :show
  end

  def actions
    action Avo::Actions::EnqueueNow
  end
end
