class Fundraiser < ApplicationRecord
  include Discard::Model
  include FundraiserConstants

  belongs_to :user

  # Validations
  validates :title,
    length: {
      maximum: FundraiserConstants::MAX_TITLE_LENGTH
    },
    format: {
      with: FundraiserConstants::VALID_FUNDRAISER_TITLE,
      message: :invalid_name_format
    },
    presence: true

  validates :raised,
    numericality: {
      greater_than_or_equal_to: FundraiserConstants::MIN_SUM
    }

  validates :total,
    numericality: {
      greater_than: FundraiserConstants::MIN_SUM
    }

  validates :image,
    length: {
      maximum: FundraiserConstants::MAX_IMAGE_LENGTH
    },
    allow_blank: true
end
