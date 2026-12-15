class Avo::Cards::JobsCount < Avo::Cards::MetricCard
  self.id = "jobs_count"

  def query
    count = case arguments.fetch(:type).to_sym
    when :pending then SolidQueue::ReadyExecution.count
    when :in_progress then SolidQueue::ClaimedExecution.count
    when :scheduled then SolidQueue::ScheduledExecution.count
    when :blocked then SolidQueue::BlockedExecution.count
    when :failed then SolidQueue::FailedExecution.count
    when :finished then SolidQueue::Job.finished.count
    end
    result count
  end
end
