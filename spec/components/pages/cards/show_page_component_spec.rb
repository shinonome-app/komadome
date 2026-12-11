# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Pages::Cards::ShowPageComponent, type: :component do
  it '「作品について」の改行を<br>で表示する' do
    person = create(:person)
    work = create(:work, :published, description: "一行目\r\n二行目\n三行目")
    # first_author は role_id=1(著者) を要求するため、id=1のroleで関連付ける
    author_role = Role.find_by(id: 1) || create(:role, id: 1, name: '著者')
    create(:work_person, work:, person:, role: author_role)

    render_inline(Pages::Cards::ShowPageComponent.new(card_id: work.id, person_id: person.id))

    expect(page.native.to_html).to include('一行目<br>二行目<br>三行目')
  end

  it '「人物について」の改行を<br>で表示する' do
    person = create(:person, description: "人物\r\n説明\n行")
    work = create(:work, :published)
    author_role = Role.find_by(id: 1) || create(:role, id: 1, name: '著者')
    create(:work_person, work:, person:, role: author_role)

    render_inline(Pages::Cards::ShowPageComponent.new(card_id: work.id, person_id: person.id))

    expect(page.native.to_html).to include('人物<br>説明<br>行')
  end
end
