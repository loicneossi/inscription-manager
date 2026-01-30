require "test_helper"

class SallesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get salles_index_url
    assert_response :success
  end

  test "should get new" do
    get salles_new_url
    assert_response :success
  end

  test "should get create" do
    get salles_create_url
    assert_response :success
  end

  test "should get show" do
    get salles_show_url
    assert_response :success
  end

  test "should get edit" do
    get salles_edit_url
    assert_response :success
  end

  test "should get update" do
    get salles_update_url
    assert_response :success
  end

  test "should get destroy" do
    get salles_destroy_url
    assert_response :success
  end
end
