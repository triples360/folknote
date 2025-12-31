class AccessControl < ApplicationRecord
  belongs_to :page
  belongs_to :user
end
