require "uri"

# An Active Model form object, deliberately not an Active Record table.
# No submitted information is stored by the demonstration.
class Enquiry
  include ActiveModel::Model
  include ActiveModel::Attributes

  INTERESTS = [
    "General enquiry", "Life insurance", "Health insurance", "General insurance",
    "Corporate & employee benefits", "Claims help", "Career application",
    "POSP / advisor onboarding", "Grievance"
  ].freeze

  attribute :name, :string
  attribute :phone, :string
  attribute :email, :string
  attribute :interest, :string
  attribute :message, :string

  validates :name, presence: true, length: { maximum: 100 }
  validates :phone, presence: true, length: { in: 7..20 },
            format: { with: /\A\+?[0-9][0-9 ]*\z/ }
  validates :email, length: { maximum: 150 },
            format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
  validates :interest, inclusion: { in: INTERESTS }
  validates :message, length: { maximum: 1000 }, allow_blank: true
  validate :phone_digit_count

  private

  def phone_digit_count
    return if phone.blank?
    errors.add(:phone, "must contain at least seven digits") if phone.count("0-9") < 7
  end
end
