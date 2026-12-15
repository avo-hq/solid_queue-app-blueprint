class Avo::Scopes::Blocked < Avo::Scopes::BaseScope
  self.name = "Blocked"
  self.scope = -> { query.joins(:blocked_execution) }
end
