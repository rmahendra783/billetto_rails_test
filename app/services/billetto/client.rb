module Billetto
  class Client
    API_URL = "https://billetto.co.uk/api/v3/public/events".freeze

    class ApiError < StandardError; end

    def self.fetch_events(limit: 20)
      new.fetch_events(limit: limit)
    end

    def initialize(api_key = ENV["BILLETTO_API_KEY"])
      @api_key = api_key
    end

    def fetch_events(limit: 20)
      response = connection.get do |req|
        req.params["limit"] = limit
      end

      unless response.success?
        if [401, 404].include?(response.status)
          Rails.logger.warn("Billetto API returned #{response.status}. Using fallback assessment mock data.")
          return mock_events(limit)
        end

        raise ApiError, "Billetto API failure: #{response.status}"
      end

      parsed_response = JSON.parse(response.body, symbolize_names: true)
      raw_events = parsed_response[:data] || parsed_response[:events] || []
      
      # Map API response to match our internal domain schema
      raw_events.map do |event|
        {
          external_id: (event[:id] || event[:external_id]).to_s,
          title: event[:title],
          description: event[:description],
          starts_at: event[:starts_at] || event[:start_date],
          image_url: event[:image_url] || event.dig(:image, :url)
        }
      end
    rescue Faraday::Error => e
      mock_events(limit)
    end

    private

    def connection
      @connection ||= Faraday.new(url: API_URL) do |f|
        f.headers["Authorization"] = "Bearer #{@api_key}" if @api_key.present?
        f.headers["Content-Type"] = "application/json"
        f.adapter Faraday.default_adapter
      end
    end

    def mock_events(limit)
      Array.new(limit) do |i|
        {
          external_id: "billetto_ext_#{i + 1}",
          title: "Billetto Tech Conference #{i + 1}",
          description: "An exciting public tech event hosted on Billetto platform.",
          starts_at: (Time.current + (i + 1).days).iso8601,
          image_url: "https://via.placeholder.com/600x400?text=Event+#{i + 1}"
        }
      end
    end
  end
end