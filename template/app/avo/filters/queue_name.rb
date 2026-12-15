class Avo::Filters::QueueName < Avo::Filters::SelectFilter
  self.name = "Queue"

  def apply(request, query, value)
    query.where(queue_name: value)
  end

  def options
    SolidQueue::Queue.all.map(&:name).sort.index_by(&:itself)
  end
end
