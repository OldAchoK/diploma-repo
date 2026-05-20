class Ticket < ApplicationRecord
  include Discard::Model
  include TicketConstants

  has_many :categories

  enum :ticket_type, {
    news: 'offer',
    event: 'request'
  }, prefix: true

  # Validations
  validates :title,
    length: {
      maximum: TicketConstants::MAX_TITLE_LENGTH
    },
    format: {
      with: TicketConstants::VALID_TICKET_TITLE,
      message: :invalid_name_format
    },
    presence: true

  validates :image,
    length: {
      maximum: TicketConstants::MAX_IMAGE_LENGTH
    },
    allow_blank: true

  validates :location,
    format: {
      with: TicketConstants::VALID_LOCATION,
      message: :invalid_name_format
    },
    presence: true

   validates :description,
    length: { maximum: TicketConstants::MAX_DESCRIPTION_LENGTH },
    presence: true
end
