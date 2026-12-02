class Access < ApplicationRecord
  belongs_to :accessable, polymorphic: true
  belongs_to :accessor, class_name: 'User'
  belongs_to :accessee, class_name: 'User'
end
