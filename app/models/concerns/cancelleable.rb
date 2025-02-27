module Cancellable
  extend ActiveSupport::Concern

  include do
    scope :is_cancelled, -> { where(cancelled: true) }
    scope :active, -> { where(cancelled: false) }
    scope :sort_latest, -> { order(created_at: :desc) }
  end