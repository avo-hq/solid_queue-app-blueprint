class Avo::Cards::Queues < Avo::Cards::PartialCard
  self.id = "queues"
  self.label = "Queues"
  self.partial = "avo/cards/queues"

  def queues
    paused = SolidQueue::Pause.pluck(:queue_name).to_set
    sizes = SolidQueue::ReadyExecution.group(:queue_name).count
    oldest = SolidQueue::ReadyExecution.group(:queue_name).minimum(:created_at)

    # A paused queue must remain resumable after its last job is cleared.
    (SolidQueue::Queue.all.map(&:name) | paused.to_a).sort.map do |name|
      {name: name, paused: paused.include?(name), size: sizes.fetch(name, 0), oldest: oldest[name]}
    end
  end
end
