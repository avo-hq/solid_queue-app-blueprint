class SolidQueue::OperatorPolicy < ApplicationPolicy
  # The host app must restrict Avo to trusted operators.
  def index? = true
  def show? = true
  def act_on? = true
  def create? = false
  def update? = false
  def destroy? = false

  class Scope < ApplicationPolicy::Scope
    def resolve = scope.all
  end
end
