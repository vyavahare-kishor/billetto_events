class BillettoApiService
    BASE_URL = "https://billetto.dk"

    def initialize(api_key: ENV["BILLETTO_API_KEY"])
      @api_key = api_key
    end

    def call
      response = connection.get("/api/v3/public/events")
      data = JSON.parse(response.body)
      events = data.is_a?(Array) ? data : data.fetch("data", [])

      imported = 0
      events.each do |attrs|
        next if attrs["id"].blank? || attrs["title"].blank? || attrs["startdate"].blank?

        event = Event.find_or_initialize_by(billetto_id: attrs["id"].to_s)
        event.title          = attrs["title"]
        event.description    = attrs["description"]
        event.url            = attrs["url"]
        event.image_link     = attrs["image_link"]
        event.startdate      = attrs["startdate"]
        event.enddate        = attrs["enddate"]
        event.state          = attrs["state"]
        event.availability   = attrs["availability"]
        event.organiser_name = attrs.dig("organiser", "name")
        event.city           = attrs.dig("location", "city")
        event.country        = attrs.dig("location", "country")
        event.price_in_cents = attrs.dig("minimum_price", "amount_in_cents")
        event.currency       = attrs.dig("minimum_price", "currency")
        event.category       = attrs.dig("categorization", "category")

        imported += 1 if event.save
      end

      imported
    rescue => e
      Rails.logger.error("Billetto import failed: #{e.message}")
      0
    end

    private

    def connection
      Faraday.new(url: BASE_URL) do |f|
        f.headers["Api-Keypair"] = @api_key
        f.headers["Accept"] = "application/json"
        f.adapter Faraday.default_adapter
      end
    end
end
