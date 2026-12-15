class Avo::Filters::JobClass < Avo::Filters::SelectFilter
  self.name = "Job class"

  def apply(request, query, value)
    query.where(class_name: value)
  end

  def options
    SolidQueue::Job.distinct.pluck(:class_name).sort.index_by(&:itself)
  end
end
