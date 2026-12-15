class Avo::Actions::DispatchScheduled < Avo::BaseAction
  self.name = "Dispatch scheduled jobs now"

  def handle(query:, **args)
    # Let the dispatcher enforce concurrency limits when it picks up the jobs.
    count = SolidQueue::ScheduledExecution.where(job_id: query.map(&:id)).update_all(scheduled_at: Time.current)
    succeed "Made #{count} scheduled jobs due for dispatch."
  end
end
