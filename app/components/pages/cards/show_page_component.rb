# frozen_string_literal: true

module Pages
  module Cards
    # 静的サイトの図書カード本体
    class ShowPageComponent < ViewComponent::Base
      attr_reader :work, :booklog_url, :voyger_url, :airzoshi_url, :rodoku_url

      def initialize(card_id:, person_id:)
        super

        @work = Work.joins(:work_people).where('works.id = ? AND work_people.person_id = ?', card_id, person_id).first
        @booklog_url = "http://booklog.jp/item/7/#{@work.id}"
        @voyger_url = "http://aozora.binb.jp/reader/main.html?cid=#{@work.id}"
        @airzoshi_url = "https://www.satokazzz.com/airzoshi/reader.php?action=aozora&id=#{@work.id}"
        @rodoku_url = "https://www.google.co.jp/search?hl=ja&source=hp&q=青空文庫+朗読+#{@work.title}"
      end

      # リンクを共有したときに出る内容 (Open Graph のタグ)。現行サイトと同じく、カードの URL、
      # 「作品名 (著者名)」(著者は人物 ID の順に全角空白でつなぐ)、ロゴ。komadome-rs の og_url / og_title / og_image と同じ。
      def open_graph
        main_site_url = Rails.application.config.x.main_site_url.to_s
        authors = work.work_people.where(role_id: 1).order(:person_id, :id).map { |work_person| work_person.person.name }

        {
          url: "#{main_site_url}/cards/#{work.card_person_id}/card#{work.id}.html",
          title: "#{work.title} (#{authors.join('　')})",
          image: "#{main_site_url}/images/top_logo_300x300.png"
        }
      end
    end
  end
end
