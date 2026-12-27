# frozen_string_literal: true

module Pages
  module Top
    class IndexPageComponent < ViewComponent::Base
      attr_reader :new_works, :new_works_published_on, :latest_news_entry, :topics, :works_count, :works_copyright_count, :works_noncopyright_count

      def initialize
        super

        scope = Work.latest_published
        scope = Work.latest_published(year: Time.zone.now.year - 1) if scope.blank?

        @new_works_published_on = scope.order(started_on: :desc).first&.started_on
        @new_works = if new_works_published_on
                       scope.where(started_on: new_works_published_on).order(id: :asc)
                     else
                       Work.none
                     end
        @latest_news_entry = NewsEntry.published.newest_first.first
        @topics = NewsEntry.topics.newest_first

        @works_count = Work.published.count
        @works_copyright_count = Rails.cache.fetch("#{Work.last.cache_key_with_version}/copyright_count", expires_in: 24.hours) do
          Work.published.count { |work| work.copyright? }
        end
        @works_noncopyright_count = Rails.cache.fetch("#{Work.last.cache_key_with_version}/noncopyright_count", expires_in: 24.hours) do
          Work.published.count { |work| work.noncopyright? }
        end
      end

      # 「歩みの記録」の記事へのリンク先。現行サイトと同じく、今年の記事は soramoyouindex.html、
      # 過去の年の記事は soramoyouYYYY.html (NewsEntry#page_filename と同じ規則)。
      def topic_path(news_entry)
        if news_entry.current_year?
          soramoyou_index_path(format: :html, anchor: news_entry.anchor)
        else
          soramoyou_year_path(year: news_entry.published_on.year, format: :html, anchor: news_entry.anchor)
        end
      end
    end
  end
end
