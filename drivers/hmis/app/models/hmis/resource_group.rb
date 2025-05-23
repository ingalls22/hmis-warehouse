###
# Copyright 2016 - 2025 Green River Data Analysis, LLC
#
# License detail: https://github.com/greenriver/hmis-warehouse/blob/production/LICENSE.md
###

# frozen_string_literal: true

class Hmis::ResourceGroup < Hmis::HmisBase
  # include ::Hmis::Concerns::HmisArelHelper
  self.table_name = :hmis_resource_groups

  has_paper_trail(meta: { project_id: :project_id })

  belongs_to :project, class_name: 'Hmis::Hud::Project'
  has_many :resources, class_name: 'Hmis::Resource', foreign_key: :hmis_resource_group_id, dependent: :destroy
  # has_many :units, class_name: 'Hmis::Unit', through: :resources, source: :entity, source_type: 'Hmis::Unit'

  # workflow template to use to fill resources in this group
  belongs_to :workflow_template,
             -> { where(template_type: :ce_referral).published },
             foreign_key: 'workflow_template_identifier',
             primary_key: 'identifier',
             class_name: 'Hmis::WorkflowDefinition::Template'

  # TODO validate: workflow_template_identifier must have type ce_referral
  # TODO validate: workflow_template_identifier must belong to same data source as project
end
