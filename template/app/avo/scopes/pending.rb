class Avo::Scopes::Pending < Avo::Scopes::BaseScope
  self.name = "Pending"
  self.scope = -> { query.joins(:ready_execution) }
end
