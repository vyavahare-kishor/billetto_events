# spec/services/billetto_api_service_spec.rb
require "rails_helper"

RSpec.describe BillettoApiService do
  let(:service) { described_class.new(api_key: "test-key") }

  let(:response_body) do
    {
      "data" => [
        {
            "id" => "1906598",
            "object" => "public_event",
            "kind" => "regular",
            "state" => "published",
            "title" => "Buddhist self-care: From burnout to inner light",
            "description" => "Oplev indre styrke og forvandl udbrændthed til glæde med Kadam Morten: Tilmeld dig nu",
            "url": "https://billetto.dk/e/buddhist-self-care-from-burnout-to-inner-light-billetter-1906598?utm_campaign=websites&utm_content=DK+7114027&utm_medium=publishers&utm_source=billetto+advertising",
            "branded_url" => "https://billetto.dk/e/buddhist-self-care-from-burnout-to-inner-light-billetter-1906598?utm_campaign=websites&utm_content=DK+7114027&utm_medium=publishers&utm_source=billetto+advertising",
            "image_link" => "https://billetto.imgix.net/aeh5qhnqn68lw2pt3ca2ypngufjd?w=1200&h=675&fit=crop&auto=compress%2Cformat&rect=0%2C0%2C1920%2C1080&s=cf9f69b203357c145792861c4c031b97",
            "availability" => true,
            "startdate"    => "2026-05-21T17:30:00Z",
            "enddate"      => "2026-05-21T19:30:00Z",
            "organiser": {
                "id": 7041624,
                "name": "Kadampa Meditationscenter"
            },
            "location": {
                "location_name": "SALIG",
                "address_line": "Masnedøgade 20",
                "address_line_2": "",
                "city": "København",
                "postal_code": "2100",
                "country": "Danmark",
                "country_code": "DK",
                "macroregion": "Danmark",
                "region": "Hovedstaden",
                "subregion": "Byen København",
                "coordinates": {
                    "latitude": 55.7105,
                    "longitude": 12.573
                }
            },
            "minimum_price": {
                "amount_in_cents": 290,
                "currency": "DKK"
            },
            "categorization": {
                "category": "religion",
                "category_localized": "Religion & Spiritualitet\n",
                "subcategory": "buddhism",
                "subcategory_localized": "Buddhisme"
            }
        }
      ]
    }.to_json
  end

  before do
    stub_request(:get, "https://billetto.dk/api/v3/public/events")
      .to_return(status: 200, body: response_body, headers: { "Content-Type" => "application/json" })
  end

  it "imports events into the database" do
    expect { service.call }.to change(Event, :count).by(1)
  end

  it "returns the count of imported events" do
    expect(service.call).to eq(1)
  end

  it "saves the correct title" do
    service.call
    expect(Event.last.title).to eq("Buddhist self-care: From burnout to inner light")
  end

  it "saves the organiser name from nested data" do
    service.call
    expect(Event.last.organiser_name).to eq("Kadampa Meditationscenter")
  end

  it "saves the city from nested location" do
    service.call
    expect(Event.last.city).to eq("København")
  end

  it "saves price in cents" do
    service.call
    expect(Event.last.price_in_cents).to eq(290)
  end

  it "does not duplicate events when run twice" do
    service.call
    expect { service.call }.not_to change(Event, :count)
  end

  context "when the API fails" do
    before do
      stub_request(:get, "https://billetto.dk/api/v3/public/events")
        .to_raise(Faraday::ConnectionFailed.new("connection refused"))
    end

    it "returns 0 without crashing" do
      expect { service.call }.not_to raise_error
      expect(service.call).to eq(0)
    end
  end
end
