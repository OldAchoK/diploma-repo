# frozen_string_literal: true

#
class TicketSerializer < Blueprinter::Base
  identifier :id
  fields :title, :description, :location, :image, :ticket_type, :created_at, :updated_at

  association :category, blueprint: CategorySerializer
  association :author, blueprint: UserSerializer do |ticket, _opts|
    ticket.author
  end

  view :list do
    fields :title, :ticket_type, :location, :created_at
    association :category, blueprint: CategorySerializer
  end
end
