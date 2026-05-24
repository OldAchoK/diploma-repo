# frozen_string_literal: true

module Api
  module V1
    class NewsItemsController < ApiController
      include Paginatable

      before_action :set_news_item, only: [ :show, :update, :destroy ]

      # GET /api/v1/news_items
      # Supports filtering: kind (news|event)
      def index
        news_items = policy_scope(NewsItem.kept)
                       .includes(:author)
                       .then { |search| filter(search) }
                       .order(created_at: :desc)

        @news_items = paginate(news_items)

        render_success(
          NewsItemBlueprint.render(@news_items, view: :list),
          meta: pagination_meta(@news_items)
        )
      end

      # GET /api/v1/news_items/:id
      def show
        authorize @news_item
        render_success(NewsItemBlueprint.render(@news_item))
      end

      # POST /api/v1/news_items
      def create
        @news_item = NewsItem.new(news_item_params.merge(author: current_user))
        authorize @news_item
        @news_item.save!
        render_success(NewsItemBlueprint.render(@news_item), :created)
      end

      # PATCH/PUT /api/v1/news_items/:id
      def update
        authorize @news_item
        @news_item.update!(news_item_params)
        render_success(NewsItemBlueprint.render(@news_item))
      end

      # DELETE /api/v1/news_items/:id
      def destroy
        authorize @news_item
        @news_item.discard
        head :no_content
      end

      private

      def set_news_item
        @news_item = NewsItem.kept.find(params[:id])
      end

      def news_item_params
        params.require(:news_item).permit(
          :title,
          :description,
          :image,
          :kind
        )
      end

      def filter(scope)
        scope = scope.where(kind: params[:kind]) if params[:kind].present?
        scope
      end
    end
  end
end
