require "test_helper"

class EtudiantsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get etudiants_index_url
    assert_response :success
  end

  test "should get new" do
    get etudiants_new_url
    assert_response :success
  end

  test "should get create" do
    get etudiants_create_url
    assert_response :success
  end

  test "should get show" do
    get etudiants_show_url
    assert_response :success
  end

  test "should get edit" do
    get etudiants_edit_url
    assert_response :success
  end

  test "should get update" do
    get etudiants_update_url
    assert_response :success
  end

  test "should get destroy" do
    get etudiants_destroy_url
    assert_response :success
  end
end
