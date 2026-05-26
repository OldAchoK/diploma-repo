# frozen_string_literal: true

class NewsItemSerializer < Blueprinter::Base
  identifier :id

  fields :title, :description, :image, :kind, :created_at, :updated_at

  association :author, blueprint: UserSerializer

  view :list do
    fields :title, :kind, :created_at
    association :author, blueprint: UserSerializer
  end
end
