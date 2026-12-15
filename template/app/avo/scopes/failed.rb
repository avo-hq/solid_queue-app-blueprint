class Avo::Scopes::Failed < Avo::Scopes::BaseScope
  self.name = "Failed"
  self.scope = -> { query.joins(:failed_execution) }
end
