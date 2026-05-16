# frozen_string_literal: true

class User < ApplicationRecord
  include Discard::Model
  include UserConstants

  has_many :news_items
  has_many :tickets
  has_many :fundraisers

  devise :database_authenticatable, :recoverable, :rememberable, :validatable

  enum :role, {
    individual: 'individual',
    organization: 'organization'
  }, prefix: true

  # Validations
  validates :first_name,
    length: {
      maximum: UserConstants::MAX_FIRST_NAME_LENGTH
    },
    format: {
      with: UserConstants::VALID_FORMAT_NAME,
      message: :invalid_name_format
    },
    allow_blank: true

  validates :last_name,
    length: {
      maximum: UserConstants::MAX_LAST_NAME_LENGTH
    },
    format: {
      with: UserConstants::VALID_FORMAT_NAME,
      message: :invalid_name_format
    },
    allow_blank: true

  validates :organization_name,
    length: {
      maximum: UserConstants::MAX_ORGANIZATION_NAME_LENGTH
    },
    format: {
      with: UserConstants::VALID_FORMAT_ORGANIZATION_NAME,
      message: :invalid_name_format
    },
    allow_blank: true

  validates :biography,
    length: { maximum: UserConstants::MAX_BIOGRAPHY_LENGTH },
    allow_blank: true

  # Roles block:
  validates :first_name, :last_name,
    presence: true,
    if: :individual?

  validates :organization_name,
    presence: true,
    if: :organization?

  validates :organization_name,
    absence: true,
    if: :individual?

  validates :first_name, :last_name,
    absence: true,
    if: :organization?
end
