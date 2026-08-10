module Billetto
  class SyncEvents
    def self.call(limit: 20)
      new.call(limit: limit)
    end

    def call(limit: 20)
      raw_events = Client.new.fetch_events(limit: limit)

      raw_events.each do |event_data|
        attributes = event_data[:attributes] || event_data
        external_id = event_data[:id].to_s

        event = Event.find_or_initialize_by(external_id: external_id)
        event.update!(
          title: attributes[:title],
          description: attributes[:description],
          starts_at: attributes[:start_date] || attributes[:starts_at],
          image_url: attributes.dig(:image, :url) || attributes[:image_url]
        )
      end
    end
  end
end
