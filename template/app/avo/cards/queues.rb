class Avo::Cards::Queues < Avo::Cards::TableCard
  self.id = "queues"
  self.label = "Queues"
  self.rows = 3
  self.density = :tight
  self.empty_message = "No queues yet."

  def fields
    field :name, as: :text, name: "Queue"
    field :status, as: :badge, options: {success: "Active", warning: "Paused"} do
      record.paused ? "Paused" : "Active"
    end
    field :pending, as: :number
    field :oldest_wait, as: :text do
      time_ago_in_words(record.oldest) if record.oldest
    end
    field :controls, as: :text, as_html: true do
      render partial: "avo/cards/queue_controls", locals: {queue: record}
    end
  end

  def query
    result Avo::Resources::SolidQueueQueue.query_scope
  end
end
