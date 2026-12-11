# frozen_string_literal: true

# Komadomeにはapp/models/shinonome/配下のモデルが存在しないため、
# テスト用にスタブを定義する。
# 参照: CLAUDE.md「app/models/shinonome/配下と*_secretsテーブルはShinonome専用」

module Shinonome
  class User < ApplicationRecord
  end

  # Person の機密情報のテスト用スタブ
  class PersonSecret < ApplicationRecord
    belongs_to :person
  end

  # Work の機密情報のテスト用スタブ
  class WorkSecret < ApplicationRecord
    belongs_to :work
  end

  # Worker の機密情報のテスト用スタブ
  class WorkerSecret < ApplicationRecord
    belongs_to :worker
  end

  # Workfile の機密情報のテスト用スタブ
  class WorkfileSecret < ApplicationRecord
    belongs_to :workfile
  end

  # Site の機密情報のテスト用スタブ
  class SiteSecret < ApplicationRecord
    belongs_to :site
  end

  # OriginalBook の機密情報のテスト用スタブ
  class OriginalBookSecret < ApplicationRecord
    belongs_to :original_book
  end
end
