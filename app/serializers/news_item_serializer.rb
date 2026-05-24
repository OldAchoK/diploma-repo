# frozen_string_literal: true

class NewsItemBlueprint < Blueprinter::Base
  identifier :id

  fields :title, :description, :image, :kind, :created_at, :updated_at

  association :author, blueprint: UserBlueprint

  view :list do
    fields :title, :kind, :created_at
    association :author, blueprint: UserBlueprint
  end
end
