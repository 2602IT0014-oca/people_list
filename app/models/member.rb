class Member < ApplicationRecord
  # 通常のバリデーション
  validates :name, presence: true,
                   length: { in: 1..20 },
                   uniqueness: true

  # カスタムバリデーション（空欄または1未満のときにカスタムメッセージを表示）
  validate :validate_height_and_weight

  private

  def validate_height_and_weight
    if height.blank? || height < 1
      errors.add(:height, "Must be 1 height can't be blank")
    end

    if weight.blank? || weight < 1
      errors.add(:weight, "Must be 1 weight can't be blank")
    end
  end
end