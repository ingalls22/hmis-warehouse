###
# Copyright 2016 - 2025 Green River Data Analysis, LLC
#
# License detail: https://github.com/greenriver/hmis-warehouse/blob/production/LICENSE.md
###

class Hmis::Hud::CeParticipation < Hmis::Hud::Base
  self.table_name = :CEParticipation
  self.sequence_name = "public.\"#{table_name}_id_seq\""
  include ::HmisStructure::CeParticipation
  include ::Hmis::Hud::Concerns::Shared
  include ::Hmis::Hud::Concerns::ProjectRelated
  include ::Hmis::Hud::Concerns::FormSubmittable

  belongs_to :project, **hmis_relation(:ProjectID, 'Project')
  belongs_to :data_source, class_name: 'GrdaWarehouse::DataSource'
  belongs_to :user, **hmis_relation(:UserID, 'User'), inverse_of: :projects, optional: true

  scope :ce_access_point, -> { where(ce_participation_type: 1) } # CE Access Point
  scope :receives_referrals, -> { where(receives_referrals: 1) }
  scope :prevention_assessments, -> { where(prevention_assessment: 1) }
  scope :crisis_assessments, -> { where(crisis_assessment: 1) }
  scope :housing_assessments, -> { where(housing_assessment: 1) }
  scope :direct_services, -> { where(direct_services: 1) }

  scope :active_on_date, ->(date = Date.current) do
    on_or_after_start = arel_table[:CEParticipationStatusStartDate].lteq(date)
    on_or_before_end = arel_table[:CEParticipationStatusEndDate].eq(nil).or(arel_table[:CEParticipationStatusEndDate].gteq(date))

    where(on_or_after_start.and(on_or_before_end))
  end
end
