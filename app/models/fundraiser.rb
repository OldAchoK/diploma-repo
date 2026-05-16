class Fundraiser < ApplicationRecord
  include Discard::Model
  include FundraisersConstants

  belongs_to :user

  # Validations
  validates :title,
    length: {
      maximum: FundraisersConstants::MAX_TITLE_LENGTH
    },
    format: {
      with: FundraisersConstants::VALID_FUNDRAISER_TITLE,
      message: :invalid_name_format
    },
    presence: true

  validates :raised,
    numericality: {
      greater_than_or_equal_to: FundraisersConstants::MIN_SUM
    }

  validates :total,
    numericality: {
      greater_than: FundraisersConstants::MIN_SUM
    }

  validates :image,
    length: {
      maximum: FundraisersConstants::MAX_IMAGE_LENGTH
    },
    allow_blank: true
end
