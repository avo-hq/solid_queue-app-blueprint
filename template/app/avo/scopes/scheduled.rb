class Avo::Scopes::Scheduled < Avo::Scopes::BaseScope
  self.name = "Scheduled"
  self.scope = -> { query.joins(:scheduled_execution) }
end
