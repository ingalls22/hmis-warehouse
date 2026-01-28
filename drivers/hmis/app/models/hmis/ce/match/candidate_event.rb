# frozen_string_literal: true

module Hmis::Ce::Match
  class CandidateEvent < GrdaWarehouseBase
    # Bulk-managed, does not log to paper_trail
    self.table_name = 'ce_match_candidate_events'

    belongs_to :candidate_pool, class_name: 'Hmis::Ce::Match::CandidatePool', foreign_key: :candidate_pool_id
    belongs_to :client_proxy, class_name: 'Hmis::Ce::ClientProxy', foreign_key: :client_proxy_id
    # TODO: add reference to Unit Group, or however we want to track that.
    # At the time when the the Client was added to the Candidate Pool, which Unit Group(s) were they actually eligible for?
  end
end
