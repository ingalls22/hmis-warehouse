###
# Copyright 2016 - 2025 Green River Data Analysis, LLC
#
# License detail: https://github.com/greenriver/hmis-warehouse/blob/production/LICENSE.md
###

# frozen_string_literal: true

module Types
  class HmisSchema::ResourceGroup < Types::BaseObject
    # available_filter_options do
    # arg :resource_type, [String]
    # arg :resource_group, [ID]
    # end

    field :id, ID, null: false
    # field :name, String, null: false
    # field :resource_type, HmisSchema::Enums::ResourceType, null: false
    # field :resources, Types::HmisSchema::Resource.page_type, null: false

    # CE fields
    # field :workflow_template_name, String, null: true
    # field :default_contacts # default contacts for swimlanes in this template (Types::HmisSchema::CeReferralSwimlane?)
    # field :eligibility_requirements, [HmisSchema::CeMatchRule], null: true
    # field :priority_scheme, HmisSchema::CeMatchRule, null: true
  end
end
