module Clerk
  class Authenticator
    def self.authenticate(request)
      auth_header = request.headers["Authorization"]

      if auth_header.present? && auth_header.start_with?("Bearer ")
        token = auth_header.split(" ").last

        begin
          # Verify JWT token using Clerk SDK
          decoded_claims = ::Clerk::SDK.new.verify_token(token)
          return decoded_claims["sub"] if decoded_claims && decoded_claims["sub"].present?
        rescue StandardError => e
          Rails.logger.warn("Clerk JWT verification failed: #{e.message}")
          return nil
        end
      end

      # Development & Test environment fallback via X-User-Id
      if Rails.env.development? || Rails.env.test?
        return request.headers["X-User-Id"].presence
      end

      nil
    end
  end
end
