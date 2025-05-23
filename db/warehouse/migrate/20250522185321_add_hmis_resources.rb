###
# Copyright 2016 - 2025 Green River Data Analysis, LLC
#
# License detail: https://github.com/greenriver/hmis-warehouse/blob/production/LICENSE.md
###

# frozen_string_literal: true

class AddHmisResources < ActiveRecord::Migration[7.1]
  def change
    create_table :hmis_resource_groups do |t|
      t.string :name, null: false
      t.references :project, null: false, foreign_key: { to_table: :Project }
      t.string :workflow_template_identifier, null: true # which workflow template to use to fill resources in this group. use identifier instead of db id to avoid tying to a particular version of the template. nullable for non-CE usage
      t.timestamps
      t.timestamp :deleted_at
    end

    create_table :hmis_resources do |t|
      t.references :project, null: false, foreign_key: { to_table: :Project }
      t.references :hmis_resource_group, foreign_key: true, null: true
      t.string :resource_type, null: false # e.g. unit, voucher, service capacity, etc.
      t.references :entity, polymorphic: true, null: true # underlying unit, if any. We don't expect to use this for other resource types
      t.string :name, null: true
      t.timestamps
      t.timestamp :deleted_at
    end
  end
end

# rails db:migrate:down:warehouse VERSION=20250522185321 RAILS_ENV=development
# rails db:migrate:up:warehouse VERSION=20250522185321 RAILS_ENV=development
