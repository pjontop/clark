require "test_helper"

class SentryControllerTest < ActionDispatch::IntegrationTest
  test "GET test_message returns success" do
    get "/sentry/test_message"
    assert_response :success
    assert_equal "Sentry captured message", @response.body
  end

  test "GET test_exception returns success" do
    get "/sentry/test_exception"
    assert_response :success
    assert_equal "Sentry captured exception", @response.body
  end
end
