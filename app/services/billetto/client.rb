module Billetto
  class Client
    API_URL = "https://api.billetto.com/v3/public/events".freeze

    class ApiError < StandardError; end

    def initialize(api_key = ENV["BILLETTO_API_KEY"])
      @api_key = api_key
    end

    def fetch_events(limit: 20)
      response = connection.get do |req|
        req.params["limit"] = limit
      end

      unless response.success?
        raise ApiError, "Billetto API failure: #{response.status} - #{response.body}"
      end

      parsed_response = JSON.parse(response.body, symbolize_names: true)
      parsed_response[:data] || []
    rescue Faraday::Error => e
      raise ApiError, "Network error while connecting to Billetto API: #{e.message}"
    end

    private

    def connection
      @connection ||= Faraday.new(url: API_URL) do |f|
        f.headers["Authorization"] = "Bearer #{@api_key}" if @api_key.present?
        f.headers["Content-Type"] = "application/json"
        f.adapter Faraday.default_adapter
      end
    end
  end
end