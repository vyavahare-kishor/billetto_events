FactoryBot.define do
  factory :event do
    billetto_id { "MyString" }
    title { "MyString" }
    description { "MyText" }
    url { "MyString" }
    image_link { "MyString" }
    startdate { "2026-04-20 12:48:16" }
    enddate { "2026-04-20 12:48:16" }
    state { "MyString" }
    kind { "MyString" }
    availability { false }
    organiser_name { "MyString" }
    city { "MyString" }
    country { "MyString" }
    country_code { "MyString" }
    price_in_cents { 1 }
    currency { "MyString" }
    category { "MyString" }
  end
end
