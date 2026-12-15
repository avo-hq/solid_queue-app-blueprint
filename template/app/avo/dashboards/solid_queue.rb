class Avo::Dashboards::SolidQueue < Avo::Dashboards::BaseDashboard
  self.id = "solid_queue"
  self.name = "Solid Queue"
  self.refresh_button = true

  def cards
    %i[pending in_progress scheduled blocked failed finished].each do |type|
      card Avo::Cards::JobsCount, label: type.to_s.humanize, arguments: {type: type}
    end
    card Avo::Cards::Queues, cols: 3
    card Avo::Cards::Processes, cols: 3
  end
end
