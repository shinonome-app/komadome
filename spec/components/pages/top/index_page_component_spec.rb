# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Pages::Top::IndexPageComponent, type: :component do
  describe '「歩みの記録」のリンク先' do
    before { create(:work) }

    it '今年の記事は soramoyouindex.html、過去の年の記事は年別のページ (現行サイトと同じ)' do
      this_year = create(:news_entry, flag: true, published_on: Time.zone.today)
      last_year = create(:news_entry, flag: true, published_on: Time.zone.today.prev_year)

      render_inline(Pages::Top::IndexPageComponent.new)

      expect(page).to have_link(this_year.title, href: "/soramoyou/soramoyouindex.html##{this_year.anchor}")
      expect(page).to have_link(last_year.title,
                                href: "/soramoyou/soramoyou#{last_year.published_on.year}.html##{last_year.anchor}")
    end
  end
end
