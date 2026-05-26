module Api
  module V1
    class SessionsController < Devise::SessionsController
      respond_to :json

      skip_before_action :verify_authenticity_token

      private

      def respond_with(resource, _opts = {})
       render json: {
          data: {
            user: UserSerializer.render_as_hash(resource)
          }
        }, status: :ok
      end

      def respond_to_on_destroy
        render json: { message: "Logged out successfully." }, status: :ok
      end
    end
  end
end
