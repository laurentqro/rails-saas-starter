class User < ApplicationRecord
  belongs_to :account
  has_many :magic_links, dependent: :destroy

  enum :role, { member: 0, admin: 1, owner: 2 }

  validates :email, presence: true, uniqueness: true,
    format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :account, presence: true

  # Override enum's admin? to include owner
  def admin?
    role_before_type_cast >= self.class.roles[:admin]
  end
end
