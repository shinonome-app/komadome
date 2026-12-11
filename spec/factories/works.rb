# frozen_string_literal: true

FactoryBot.define do
  factory :work do
    sequence(:title) { |n| "作品#{n}" }
    sequence(:title_kana) { |n| "さくひん#{n}" }
    sequence(:sortkey) { |n| "さくひん#{n}" }
    subtitle { nil }
    subtitle_kana { nil }
    original_title { nil }
    author_display_name { '著者名' }
    first_appearance { nil }
    description { '説明文' }
    note { 'メモ' }
    copyright_flag { false }
    started_on { Time.zone.today - 30.days }

    association :kana_type
    association :work_status
    association :user

    after(:build) do |work|
      work.work_secret ||= work.build_work_secret
    end

    trait :published do
      association :work_status, factory: :work_status, name: '公開', sort_order: 1
      started_on { Time.zone.today - 30.days }
    end

    trait :with_person do
      transient do
        person { nil }
        role { nil }
      end

      after(:create) do |work, evaluator|
        person = evaluator.person || create(:person)
        role = evaluator.role || create(:role, name: '著者')
        create(:work_person, work:, person:, role:)
      end
    end
  end
end
