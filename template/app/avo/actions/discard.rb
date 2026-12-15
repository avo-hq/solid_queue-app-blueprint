class Avo::Actions::Discard < Avo::BaseAction
  self.name = "Discard jobs"
  self.message = "Discard the selected jobs? In-progress and finished jobs will be skipped."

  def handle(query:, resource:, **args)
    total = query.size
    count = query.count do |record|
      next if record.is_a?(SolidQueue::Job) && (record.claimed? || record.finished?)

      record.discard
    rescue ActiveRecord::RecordNotFound, SolidQueue::Execution::UndiscardableError
      # Another worker claimed or completed the job after selection.
      false
    end
    succeed "Discarded #{count} of #{total} selected jobs."
    redirect_to Avo::Current.view_context.resources_path(resource: resource)
  end
end
