class Avo::Actions::Retry < Avo::BaseAction
  self.name = "Retry"

  def handle(query:, resource:, **args)
    query.each(&:retry)
    succeed "Retried the selected jobs."
    redirect_to Avo::Current.view_context.resources_path(resource: resource)
  end
end
