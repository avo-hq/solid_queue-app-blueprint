class Avo::Scopes::InProgress < Avo::Scopes::BaseScope
  self.name = "In progress"
  self.scope = -> { query.joins(:claimed_execution) }
end
