# frozen_string_literal: true

FactoryBot.define do
  factory :role do
    sequence(:name) { |n| "Role#{n}" }
  end

  factory :work_status do
    sequence(:name) { |n| "Status#{n}" }
    sequence(:sort_order) { |n| n }
  end

  factory :kana_type do
    id { 1 }
    sequence(:name) { |n| "KanaType#{n}" }
  end

  factory :filetype do
    sequence(:name) { |n| "Filetype#{n}" }
    extension { 'txt' }
    is_html { false }
    is_text { true }
  end

  factory :compresstype do
    sequence(:name) { |n| "Compresstype#{n}" }
    extension { 'zip' }
  end

  factory :booktype do
    sequence(:name) { |n| "Booktype#{n}" }
  end

  factory :charset do
    sequence(:name) { |n| "Charset#{n}" }
  end

  factory :file_encoding do
    sequence(:name) { |n| "Encoding#{n}" }
  end

  factory :worker_role do
    sequence(:name) { |n| "WorkerRole#{n}" }
  end

  factory :user, class: 'Shinonome::User' do
    sequence(:username) { |n| "user#{n}" }
    sequence(:email) { |n| "user#{n}@example.com" }
    encrypted_password { 'dummy' }
  end
end
