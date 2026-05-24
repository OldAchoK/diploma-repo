# frozen_string_literal: true

class FundraiserPolicy < ApplicationPolicy
  def index? = true
  def show?  = true

  # Only organization accounts can create fundraisers
  def create? = organization?

  # Organization author can manage their own fundraisers
  def update?  = organization? && author?
  def destroy? = organization? && author?

  class Scope < ApplicationPolicy::Scope
    def resolve
      scope.kept
    end
  end

  private

  def organization?
    user.present? && user.organization?
  end

  def author?
    record.author_id == user.id
  end
end
