class Avo::SolidQueueControlsController < Avo::ApplicationController
  def update
    queue = SolidQueue::Queue.find_by_name(params.expect(:name))
    raise Avo::NotAuthorizedError unless SolidQueue::OperatorPolicy.new(_current_user, queue).act_on?

    case params.expect(:operation)
    when "pause" then queue.pause
    when "resume" then queue.resume
    when "clear" then queue.clear
    else return head :bad_request
    end

    redirect_to avo_dashboards.dashboard_path(:solid_queue), status: :see_other
  end
end
