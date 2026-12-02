class Swatch < ApplicationRecord
  belongs_to :user
  belongs_to :project, optional: true
  has_many :fills, dependent: :destroy
  has_many :accesses, as: :accessable
  has_many :accessees, as: :accessable, class_name: 'Access', foreign_key: 'accessee_id'
end
