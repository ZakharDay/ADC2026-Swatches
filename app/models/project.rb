class Project < ApplicationRecord
  belongs_to :user
  has_many :swatches, dependent: :destroy
  has_many :accesses, as: :accessable
  has_many :accessees, as: :accessable, class_name: 'Access', foreign_key: 'accessee_id'
end
