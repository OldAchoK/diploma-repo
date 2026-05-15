# frozen_string_literal: true

class NewsItem < ApplicationRecord
  include Discard::Model
  include NewsItemsConstants

  belongs_to :user

  enum :role, {
    news: 'news',
    event: 'event'
  }, prefix: true

  # Validations
  validates :title,
    length: {
      maximum: NewsItemsConstants::MAX_TITLE_LENGTH
    },
    format: {
      with: NewsItemsConstants::VALID_NEWS_TITLE,
      message: :invalid_name_format
    },
    presence: true

   validates :description,
    length: { maximum: NewsItemsConstants::MAX_DESCRIPTION_LENGTH },
    allow_blank: true
end
