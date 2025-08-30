class ApplicationController < ActionController::API

  before_action :authenticate_request

  private

    def authenticate_request
      api_request = AuthorizeApiRequest.new(request.headers)
      @current_user = api_request.call.result
      render json: { error: 'Not Authorized' }, status: 401 unless @current_user
    end

end
