# frozen_string_literal: true

module Api
  module V1
    class TicketsController < ApiController
      include Paginatable

      before_action :set_ticket, only: [ :show, :update, :destroy ]

      # GET /api/v1/tickets
      # Supports filtering via params: type, category_id, location
      def index
        tickets = policy_scope(Ticket.kept)
                    .includes(:category, :author)
                    .then { |search| filter(search) }
                    .order(created_at: :desc)

        @tickets = paginate(tickets)

        render_success(
          TicketBlueprint.render(@tickets, view: :list),
          meta: pagination_meta(@tickets)
        )
      end

      # GET /api/v1/tickets/:id
      def show
        authorize @ticket
        render_success(TicketBlueprint.render(@ticket))
      end

      # POST /api/v1/tickets
      def create
        @ticket = Ticket.new(ticket_params.merge(author: current_user))
        authorize @ticket
        @ticket.save!
        render_success(TicketBlueprint.render(@ticket), :created)
      end

      # PATCH/PUT /api/v1/tickets/:id
      def update
        authorize @ticket
        @ticket.update!(ticket_params)
        render_success(TicketBlueprint.render(@ticket))
      end

      # DELETE /api/v1/tickets/:id
      def destroy
        authorize @ticket
        @ticket.discard
        head :no_content
      end

      private

      def set_ticket
        @ticket = Ticket.kept.find(params[:id])
      end

      def ticket_params
        params.require(:ticket).permit(
          :title,
          :description,
          :location,
          :image,
          :type,
          :category_id
        )
      end

      def filter(scope)
        scope = scope.where(type: params[:type])              if params[:type].present?
        scope = scope.where(category_id: params[:category_id]) if params[:category_id].present?
        scope = scope.where("location ILIKE ?", "%#{params[:location]}%") if params[:location].present?
        scope
      end
    end
  end
end
