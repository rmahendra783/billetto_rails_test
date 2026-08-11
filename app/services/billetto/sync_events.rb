module Billetto
  class SyncEvents
    def self.call
      events_data = Billetto::Client.fetch_events
      return unless events_data.is_a?(Array)

      events_data.each do |event_attr|
        next unless event_attr.is_a?(Hash) && event_attr[:external_id].present?

        begin
          Event.find_or_initialize_by(external_id: event_attr[:external_id]).tap do |e|
            e.title = event_attr[:title] if event_attr[:title].present?
            e.description = event_attr[:description]
            e.starts_at = parse_time(event_attr[:starts_at])
            e.image_url = event_attr[:image_url]
            e.save!
          end
        rescue StandardError => e
          Rails.logger.error("Failed to sync Billetto event #{event_attr[:external_id]}: #{e.message}")
          next
        end
      end
    end

    def self.parse_time(time_value)
      return nil if time_value.blank?

      Time.zone.parse(time_value.to_s)
    rescue StandardError
      nil
    end
  end
end
