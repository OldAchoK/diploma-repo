# frozen_string_literal: true

class TicketBlueprint < Blueprinter::Base
  identifier :id

  fields :title, :description, :location, :image, :created_at, :updated_at

  field :type

  association :category, blueprint: CategoryBlueprint
  association :author, blueprint: UserBlueprint, name: :author do |ticket, _opts|
    ticket.author
  end

  view :list do
    fields :title, :type, :location, :created_at
    association :category, blueprint: CategoryBlueprint
  end
end
