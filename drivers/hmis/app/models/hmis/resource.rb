###
# Copyright 2016 - 2025 Green River Data Analysis, LLC
#
# License detail: https://github.com/greenriver/hmis-warehouse/blob/production/LICENSE.md
###

# frozen_string_literal: true

# A Resource represents a unit of capacity in a Project.
#
# It may represent a physical or virtual resource, such as a unit of housing or a voucher.
# Resources are associated with a specific project and can be used to track availability.
#
# The "type" field has a fixed set of supported types:
# - unit: Represents a physical unit, such as an apartment
# - voucher: Represents a housing voucher
# - service_capacity: Represents a slot of availability for service provision
# - other: Represents any other type of resource
#
# Unlike Opportunities, which are single-use, Resources are long-lived. Since a Resource may represent
# a physical unit with associated real-world attributes, the same Resource may be filled, released, and
# re-filled over time.
#
# If the type is `unit`, it may be related to an underlying `Hmis::Unit` record.
class Hmis::Resource < Hmis::HmisBase
  # include ::Hmis::Concerns::HmisArelHelper
  self.table_name = :hmis_resources

  has_paper_trail(meta: { project_id: :project_id })

  enum type: {
    unit: 'unit',
    voucher: 'voucher',
    service_capacity: 'service_capacity',
    # other: 'other',
    # bed: 'bed',
  }

  validates :type, presence: true, inclusion: { in: types.keys }

  belongs_to :project, class_name: 'Hmis::Hud::Project'

  # Underlying unit. We don't expect to use this for other resource types
  belongs_to :entity, polymorphic: true, optional: true

  belongs_to :unit, -> { where(Resource.arel_table[:entity_type].eq('Hmis::Unit')) }, foreign_key: 'entity_id', class_name: 'Hmis::Unit', optional: true

  # TODO: eligibility criteria

  # A resource may have many historical opportunities (which represent past times when this resource was available and then filled)...
  has_many :opportunities, as: :owner, class_name: 'Hmis::Ce::Opportunity', inverse_of: :owner, dependent: :destroy
  # ...but it only has one "latest" opportunity, which could be either:
  # - active and accepting referrals (open),
  # - active with a referral in-progress (locked), or
  # - closed with an accepted referral. This would be prioritized last, after any active opportunity.
  has_one :latest_opportunity, -> { actives_first }, as: :owner, class_name: 'Hmis::Ce::Opportunity', inverse_of: :owner

  # Similarly, a unit may have many historical referrals,
  has_many :referrals, through: :opportunities, class_name: 'Hmis::Ce::Referral'
  # ... but only ONE active referral, which is enforced by the combination of
  # - Hmis::Ce::Opportunity's `unique_opportunity_per_unit` validator, and
  # - Hmis::Ce::Referral's `unique_referral_per_opportunity` validator.
  has_one :active_referral, through: :latest_opportunity, class_name: 'Hmis::Ce::Referral', source: :active_referral

  scope :with_unit, -> { where(entity_type: 'Hmis::Unit') }

  scope :units, -> { where(resource_type: 'unit') }
  scope :vouchers, -> { where(resource_type: 'voucher') }
  scope :service_capacities, -> { where(resource_type: 'service_capacity') }

  # def unit
  #   entity if entity_type == 'Hmis::Unit'
  # end

  # Class method so can use with data loader
  def self.display_name(id:, name: nil)
    return name if name.present?

    # name based on the resource type

    "Resource #{id}"
  end

  def display_name
    if unit
      unit.display_name
    else
      self.class.display_name(id: id, name: name)
    end
  end

  def to_pick_list_option
    { code: id, label: display_name }
  end
end
