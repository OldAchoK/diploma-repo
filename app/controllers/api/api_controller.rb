# frozen_string_literal: true

module Api
  class ApiController < ActionController::API
    include Pundit::Authorization

    rescue_from Pundit::NotAuthorizedError do
      render json: { error: 'Forbidden' }, status: :forbidden
    end

    rescue_from ActiveRecord::RecordNotFound do
      render json: { error: 'Not Found' }, status: :not_found
    end

    rescue_from ActiveRecord::RecordInvalid do
      render json: { error: 'Unprocessable entity' }, status: :unprocessable_entity
    end

    before_action :authenticate_user!

    protected

    def authenticated?
      current_user.present?
    end

    private

    def render_forbidden
      render json: {
        error: 'Forbidden',
        message: 'You do not have permission to perform this action',
        code: :access_denied
      }, status: :forbidden
    end

    def render_not_found(exception)
      render json: {
        error: "Resource not found",
        message: exception.message,
        code: :not_found
      }, status: :not_found
    end

    def render_unprocessable_entity(record)
      record = exception.record
      render json: {
        errors: record.errors.map { |error|
          {
            attribute: error.attribute,
            message: error.message,
            code: error.type
          }
        }
      }, status: :unprocessable_entity
    end

    def render_success(data, status = :ok, meta: nil)
      payload = { data: JSON.parse(data) }
      payload[:meta] = meta if meta
      render json: payload, status:
    end
  end
end
