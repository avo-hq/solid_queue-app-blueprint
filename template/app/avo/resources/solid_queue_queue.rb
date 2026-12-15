class Avo::Resources::SolidQueueQueue < Avo::Resources::ArrayResource
  self.visible_on_sidebar = false
  self.authorization_policy = SolidQueue::OperatorPolicy
  self.title = :name

  def records
    paused = SolidQueue::Pause.pluck(:queue_name).to_set
    sizes = SolidQueue::ReadyExecution.group(:queue_name).count
    oldest = SolidQueue::ReadyExecution.group(:queue_name).minimum(:created_at)

    # A paused queue must remain resumable after its last job is cleared.
    names = SolidQueue::Queue.all.map(&:name) | paused.to_a
    names.sort.map do |name|
      {id: name, name: name, paused: paused.include?(name), pending: sizes.fetch(name, 0), oldest: oldest[name]}
    end
  end
end
