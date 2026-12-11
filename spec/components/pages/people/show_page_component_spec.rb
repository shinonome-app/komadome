# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Pages::People::ShowPageComponent, type: :component do
  it '作家データのテーブルは table-fixed で列幅を固定する' do
    person = create(:person)

    render_inline(Pages::People::ShowPageComponent.new(person:))

    expect(page.native.to_html).to include('table-fixed')
  end

  it '「人物について」のセルは画像をinline表示にする（Wikipediaアイコンの折り返し防止）' do
    person = create(:person, description: '説明<img src="/images/wikipedia-logo.svg">テキスト')

    render_inline(Pages::People::ShowPageComponent.new(person:))

    # to_html は & を &amp; にシリアライズするため、エスケープ済みの形で確認する
    expect(page.native.to_html).to include('[&amp;_img]:inline')
  end
end
