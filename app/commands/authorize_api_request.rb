class AuthorizeApiRequest

  prepend SimpleCommand

  def initialize(headers = {})
    @headers = headers
  end

  def call
    user
  end

  private

    attr_reader :headers

    def user
      token = @headers['Authorization']&.split(' ')&.last
      return nil unless token

      begin
        decoded_token = JWT.decode(token, nil, false).first
        clerk_user_id = decoded_token['sub']
        return nil unless clerk_user_id

        user = User.find_by(clerk_id: clerk_user_id)
        user
      rescue JWT::DecodeError => e
        Rails.logger.error("Error al decodificar el token: #{e.message}")
        nil
      end
    end

end
