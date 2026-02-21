# == Schema Information
#
# Table name: build_reviews
#
#  id                      :bigint           not null, primary key
#  admin_review            :boolean
#  feedback                :text
#  frozen_duration_seconds :integer
#  frozen_entry_count      :integer
#  frozen_reviewer_note    :text
#  frozen_tier             :integer
#  hours_override          :float
#  invalidated             :boolean          default(FALSE)
#  reason                  :string
#  result                  :integer
#  ticket_multiplier       :float
#  ticket_offset           :integer
#  tier_override           :integer
#  created_at              :datetime         not null
#  updated_at              :datetime         not null
#  project_id              :bigint           not null
#  reviewer_id             :bigint           not null
#
# Indexes
#
#  index_build_reviews_on_project_id                  (project_id)
#  index_build_reviews_on_reviewer_id                 (reviewer_id)
#  index_build_reviews_on_reviewer_id_and_project_id  (reviewer_id,project_id) UNIQUE WHERE (invalidated = false)
#
# Foreign Keys
#
#  fk_rails_...  (project_id => projects.id)
#  fk_rails_...  (reviewer_id => users.id)
#

require "test_helper"

class BuildReviewTest < ActiveSupport::TestCase
  test "feedback tags are stripped before save" do
    review = BuildReview.new(
      project: projects(:one),
      reviewer: users(:one),
      result: :returned,
      feedback: "<img src=x onerror=alert(1)>text"
    )
    assert review.valid?
    review.save!
    assert_equal "text", review.feedback
  end
end
