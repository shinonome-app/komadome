# frozen_string_literal: true

FactoryBot.define do
  factory :news_entry do
    sequence(:title) { |n| "ニュース#{n}" }
    body { 'ニュース本文' }
    published_on { Time.zone.today }
    flag { true }
  end
end
