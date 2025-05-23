###
# Copyright 2016 - 2025 Green River Data Analysis, LLC
#
# License detail: https://github.com/greenriver/hmis-warehouse/blob/production/LICENSE.md
###

# frozen_string_literal: true

module Types
  class HmisSchema::Resource < Types::BaseObject
    available_filter_options do
      # arg :resource_type, [String]
      # arg :resource_group, [ID]
    end

    field :id, ID, null: false
    # field :name, String, null: false
    # field :resource_type, HmisSchema::Enums::ResourceType, null: false
    # field :resource_group_name, String, null: true
    # field :project, Types::HmisSchema::Project, null: true
    # field :date_updated, GraphQL::Types::ISO8601DateTime, null: false
    # field :date_created, GraphQL::Types::ISO8601DateTime, null: false
    # field :occupants, [HmisSchema::Enrollment], null: false
    # field :unit, HmisSchema::Unit, null: true

    # CE fields
    # field :accepting_ce_referrals, Boolean, null: false
    # field :latest_opportunity, HmisSchema::CeOpportunity, null: true, description: "The unit's most recent opportunity, which could be currently active or already closed"
    # field :eligibility_requirements, [HmisSchema::CeMatchRule], null: true
    # field :priority_scheme, HmisSchema::CeMatchRule, null: true
  end
end
