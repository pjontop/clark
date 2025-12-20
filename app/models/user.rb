class User < ApplicationRecord
  include User::Role

  belongs_to :account
  belongs_to :identity, optional: true

  scope :active, -> { where(active: true) }

  def deactivate
    update!(active: false)
  end
end
