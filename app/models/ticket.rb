class Ticket < ApplicationRecord
  include Discard::Model
  include TicketsConstants

  has_many :categories

  enum :ticket_type, {
    news: 'offer',
    event: 'request'
  }, prefix: true

  # Validations
  validates :title,
    length: {
      maximum: TicketsConstants::MAX_TITLE_LENGTH
    },
    format: {
      with: TicketsConstants::VALID_TICKET_TITLE,
      message: :invalid_name_format
    },
    presence: true

  validates :image,
    length: {
      maximum: TicketsConstants::MAX_IMAGE_LENGTH
    },
    allow_blank: true

  validates :location,
    format: {
      with: TicketsConstants::VALID_LOCATION,
      message: :invalid_name_format
    },
    presence: true

   validates :description,
    length: { maximum: TicketsConstants::MAX_DESCRIPTION_LENGTH },
    presence: true
end
