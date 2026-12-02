require "test_helper"

class InvitesControllerTest < ActionDispatch::IntegrationTest
  test "should get update" do
    get invites_update_url
    assert_response :success
  end
end
