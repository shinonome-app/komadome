# frozen_string_literal: true

FactoryBot.define do
  factory :workfile do
    association :work
    association :filetype
    association :compresstype
    association :charset
    association :file_encoding
    sequence(:filename) { |n| "file#{n}.txt" }
    filesize { 1024 }
    last_updated_on { Time.zone.today }
    url { nil }

    after(:build) do |workfile|
      workfile.workfile_secret ||= workfile.build_workfile_secret
    end
  end

  factory :original_book do
    association :work
    association :booktype
    sequence(:title) { |n| "底本#{n}" }
    publisher { '出版社' }
    first_pubdate { '1900年1月' }
    input_edition { '第1刷' }
    proof_edition { '第2刷' }
  end

  factory :work_worker do
    association :work
    association :worker
    association :worker_role
  end

  factory :worker do
    sequence(:name) { |n| "入力者#{n}" }
    sequence(:name_kana) { |n| "にゅうりょくしゃ#{n}" }
    sequence(:sortkey) { |n| "にゅうりょくしゃ#{n}" }

    after(:build) do |worker|
      worker.worker_secret ||= worker.build_worker_secret(email: "worker#{worker.object_id}@example.com")
    end
  end

  factory :bibclass do
    association :work
    sequence(:name) { |n| "NDC#{n}" }
    num { '913.6' }
    note { nil }
  end

  factory :site do
    sequence(:name) { |n| "サイト#{n}" }
    sequence(:url) { |n| "https://example#{n}.com" }
    association :updated_user, factory: :user
  end

  factory :work_site do
    association :work
    association :site
  end

  factory :person_site do
    association :person
    association :site
  end
end
