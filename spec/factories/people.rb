# frozen_string_literal: true

FactoryBot.define do
  factory :person do
    sequence(:last_name) { |n| "姓#{n}" }
    sequence(:last_name_kana) { |n| "せい#{n}" }
    sequence(:sortkey) { |n| "せい#{n}" }
    first_name { '名' }
    first_name_kana { 'めい' }
    born_on { '1900-01-01' }
    died_on { '1970-01-01' }
    copyright_flag { false }
    description { '人物の説明' }

    after(:build) do |person|
      person.person_secret ||= person.build_person_secret
    end
  end

  factory :work_person do
    association :work
    association :person
    association :role
  end
end
