# frozen_string_literal: true

class TicketPolicy < ApplicationPolicy
  def index?  = true
  def show?   = true

  def create? = user.present?

  def update?  = author?
  def destroy? = author?

  class Scope < ApplicationPolicy::Scope
    def resolve
      scope.kept
    end
  end

  private

  def author?
    user.present? && record.author_id == user.id
  end
end
