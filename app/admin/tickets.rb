# frozen_string_literal: true

ActiveAdmin.register Ticket do
  permit_params :title,
                :description,
                :location,
                :image,
                :type,
                :category_id,
                :author_id

  menu priority: 2, label: "Tickets"

  scope :all, default: true
  scope("Active")    { |t| t.kept }
  scope("Discarded") { |t| t.with_discarded.where.not(discarded_at: nil) }
  scope("Offers")    { |t| t.kept.where(type: :offer) }
  scope("Requests")  { |t| t.kept.where(type: :request) }

  filter :title
  filter :type, as: :select, collection: Ticket.types
  filter :category, as: :select, collection: -> { Category.all.map { |c| [ c.title, c.id ] } }
  filter :location
  filter :author, as: :select,
         collection: -> { User.kept.map { |u| [ u.email, u.id ] } }
  filter :created_at

  index do
    selectable_column
    id_column
    column :title
    column :type
    column :category
    column :location
    column(:author) { |t| t.author.email }
    column :created_at
    actions
  end

  show do
    attributes_table do
      row :id
      row :title
      row :type
      row :category
      row(:author) { |t| link_to t.author.email, admin_user_path(t.author) }
      row :location
      row :description
      row :image
      row :discarded_at
      row :created_at
      row :updated_at
    end
  end

  form do |f|
    f.inputs "Ticket Details" do
      f.input :title
      f.input :type, as: :select, collection: Ticket.types.keys
      f.input :category, as: :select,
              collection: Category.all.map { |c| [ c.title, c.id ] }
      f.input :author, as: :select,
              collection: User.kept.map { |u| [ u.email, u.id ] }
      f.input :location
      f.input :description
      f.input :image
    end

    f.actions
  end

  member_action :discard, method: :patch do
    resource.discard
    redirect_to admin_tickets_path, notice: "Ticket soft-deleted."
  end

  member_action :undiscard, method: :patch do
    resource.undiscard
    redirect_to admin_tickets_path, notice: "Ticket restored."
  end

  action_item :discard, only: :show, if: -> { !resource.discarded? } do
    link_to "Discard", discard_admin_ticket_path(resource), method: :patch,
            data: { confirm: "Soft-delete this ticket?" }
  end

  action_item :undiscard, only: :show, if: -> { resource.discarded? } do
    link_to "Restore", undiscard_admin_ticket_path(resource), method: :patch
  end
end
