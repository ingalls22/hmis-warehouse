# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Hmis::Ce::Opportunity do
  describe '#candidate_pool' do
    it 'returns the candidate pool from the opportunity\'s unit\'s unit group' do
      project = create(:hmis_hud_project)
      unit_group = create(:hmis_unit_group, project: project, candidate_pool: create(:hmis_ce_match_candidate_pool))
      unit = create(:hmis_unit, project: project, unit_group: unit_group)
      opportunity = create(:hmis_ce_opportunity, unit: unit)

      expect(opportunity.candidate_pool).to eq(unit_group.candidate_pool)
    end

    it 'returns nil when unit has no unit group' do
      unit = create(:hmis_unit, unit_group: nil)
      opportunity = create(:hmis_ce_opportunity, unit: unit)

      expect(opportunity.candidate_pool).to be_nil
    end
  end
end
