# frozen_string_literal: true

class UserSerializer < Blueprinter::Base
  identifier :id

  fields :email, :role, :location, :biography, :created_at

  view :normal do
    fields :first_name, :last_name, if: ->(_, user, _) { user.individual? }
    fields :organization_name, if: ->(_, user, _) { user.organization? }
  end
end
