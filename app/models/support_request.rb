class SupportRequest < ApplicationRecord
  belongs_to :user
  has_many :support_records, dependent: :destroy

  CATEGORIES = %w[
    食料
    水
    生活用品
    医薬品・健康
    その他
  ].freeze

  STATUSES = %w[未対応 対応中 対応済み].freeze

  validates :title, presence: true
  validates :category, presence: true,
                       inclusion: { in: CATEGORIES }
  validates :description, presence: true
  validates :address, presence: true
  validates :status, presence: true,
                     inclusion: { in: STATUSES }
end
