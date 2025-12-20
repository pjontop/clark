class Account < ApplicationRecord
  include Account::MultiTenantable

  has_many :users, dependent: :destroy
  has_many :identities, through: :users

  before_create :assign_external_account_id

  validates :name, presence: true

  class << self
    def create_with_owner(account:, owner:)
      create!(**account).tap do |created_account|
        created_account.users.create!(role: :system, name: "System")
        created_account.users.create!(**owner.with_defaults(role: :owner, verified_at: Time.current))
      end
    end
  end

  def slug
    "/#{AccountSlug.encode(external_account_id)}"
  end

  private
    def assign_external_account_id
      self.external_account_id ||= Account::ExternalIdSequence.next
    end
end
