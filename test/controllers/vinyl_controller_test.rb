require "test_helper"

class VinylControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get vinyl_index_url
    assert_response :success
  end

  test "should get show" do
    get vinyl_show_url
    assert_response :success
  end
end
