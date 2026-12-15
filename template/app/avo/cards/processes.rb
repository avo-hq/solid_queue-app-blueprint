class Avo::Cards::Processes < Avo::Cards::TableCard
  self.id = "processes"
  self.label = "Processes"
  self.rows = 3
  self.empty_message = "No processes registered."
  self.row_url = -> { avo.resources_solid_queue_process_path(record) }

  def fields
    field :kind, as: :text
    field :hostname, as: :text, name: "Host"
    field :pid, as: :text, name: "PID"
    field :queues, as: :text do
      Array(record.metadata[:queues]).join(", ")
    end
    field :last_heartbeat_at, as: :text, name: "Last heartbeat" do
      "#{time_ago_in_words(record.last_heartbeat_at)} ago"
    end
  end

  def query
    result SolidQueue::Process.order(:kind, :hostname, :pid)
  end
end
