class Page < ApplicationRecord
    has_one :access_control, dependent: :destroy
end
