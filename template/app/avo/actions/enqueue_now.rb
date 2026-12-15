class Avo::Actions::EnqueueNow < Avo::BaseAction
  self.name = "Enqueue now"

  def handle(query:, **args)
    count = query.count { |task| task.valid? && task.enqueue(at: Time.current) }
    if count == query.size
      succeed "Enqueued the selected tasks."
    else
      warn "Enqueued #{count} of #{query.size} tasks. Check the task definitions and logs."
    end
  end
end
