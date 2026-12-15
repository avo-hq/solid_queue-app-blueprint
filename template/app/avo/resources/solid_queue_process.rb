class Avo::Resources::SolidQueueProcess < Avo::BaseResource
  self.title = :name
  self.authorization_policy = SolidQueue::OperatorPolicy
  self.model_class = "SolidQueue::Process"

  def fields
    field :id, as: :id
    field :kind, as: :text
    field :last_heartbeat_at, as: :date_time
    field :supervisor_id, as: :number
    field :pid, as: :number
    field :hostname, as: :text
    field :name, as: :text, only_on: :show
    field :metadata, as: :code, pretty_generated: true
  end
end
