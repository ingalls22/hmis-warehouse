###
# Copyright 2016 - 2025 Green River Data Analysis, LLC
#
# License detail: https://github.com/greenriver/hmis-warehouse/blob/production/LICENSE.md
###

class Hmis::Hud::HmisParticipation < Hmis::Hud::Base
  self.table_name = :HMISParticipation
  self.sequence_name = "public.\"#{table_name}_id_seq\""
  include ::HmisStructure::HmisParticipation
  include ::Hmis::Hud::Concerns::Shared
  include ::Hmis::Hud::Concerns::ProjectRelated
  include ::Hmis::Hud::Concerns::FormSubmittable

  belongs_to :project, **hmis_relation(:ProjectID, 'Project')
  belongs_to :data_source, class_name: 'GrdaWarehouse::DataSource'
  belongs_to :user, **hmis_relation(:UserID, 'User'), optional: true, inverse_of: :projects

  scope :not_participating, -> { where(hmis_participation_type: 0) } # Not Participating
  scope :hmis_participating, -> { where(hmis_participation_type: 1) } # HMIS Participating
  scope :comparable_database_participating, -> { where(hmis_participation_type: 2) } # Comparable Database Participating

  scope :active_on_date, ->(date = Date.current) do
    on_or_after_start = arel_table[:HMISParticipationStatusStartDate].lteq(date)
    on_or_before_end = arel_table[:HMISParticipationStatusEndDate].eq(nil).or(arel_table[:HMISParticipationStatusEndDate].gteq(date))

    where(on_or_after_start.and(on_or_before_end))
  end

  # for use in rails views
  def self.options_for_select
    HudUtility2024.hmis_participation_types.map do |code, label|
      [
        "#{label} (#{code})",
        code,
      ]
    end
  end
end
