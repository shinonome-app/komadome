# frozen_string_literal: true

module Pages
  module NewsEntries
    class IndexYearPageComponent < ViewComponent::Base
      # 年へのリンクを出す最初の年
      BEGIN_YEAR = 1997

      # 年ごとのページを作る最初の年。DB のお知らせは 2001 年の途中からしかなく、1997〜2001 年のページは、
      # 現行サイトが手で書いたまま置いている静的ファイル。作ると、中身のないページでそれを上書きしてしまう。
      # komadome-rs の SORAMOYOU_FIRST_GENERATED_YEAR (generator/site_paths.rs) と同じ。
      FIRST_GENERATED_YEAR = 2002

      attr_reader :news_entries, :year

      def initialize(year:)
        super

        @year = year
        @news_entries = NewsEntry.published.where('extract(year from published_on) = ?',
                                                  @year).newest_first
      end
    end
  end
end
