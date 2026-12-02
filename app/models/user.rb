class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, # :registerable,
         :recoverable, :rememberable, :validatable

  has_many :fills, dependent: :destroy
  has_many :colors, dependent: :destroy
  has_many :projects, dependent: :destroy
  has_many :swatches, dependent: :destroy

  # has_many :accesses, as: :accessable
  # has_many :accessable_projects, through: :accesses
  # has_many :accessable_swatches, through: :accesses

  has_one :profile
  has_one :invite, class_name: 'Invite', foreign_key: 'invitee_id'
  has_many :invites, class_name: 'Invite', foreign_key: 'inviter_id'

  after_create :create_profile
  after_create :create_invites

  def create_invites
    3.times do
      Invite.create(inviter_id: id)
    end
  end
end
