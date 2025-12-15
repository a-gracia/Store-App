class Subscriber < ApplicationRecord
  belongs_to :product
  generates_token_for :unsubscribe
  after_update_commit :notify_subscribers, if: :back_in_stock?
end
