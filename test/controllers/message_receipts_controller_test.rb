require "test_helper"

class MessageReceiptsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @message_receipt = message_receipts(:one)
  end

  test "should get index" do
    get message_receipts_url, as: :json
    assert_response :success
  end

  test "should create message_receipt" do
    assert_difference("MessageReceipt.count") do
      post message_receipts_url, params: { message_receipt: {} }, as: :json
    end

    assert_response :created
  end

  test "should show message_receipt" do
    get message_receipt_url(@message_receipt), as: :json
    assert_response :success
  end

  test "should update message_receipt" do
    patch message_receipt_url(@message_receipt), params: { message_receipt: {} }, as: :json
    assert_response :success
  end

  test "should destroy message_receipt" do
    assert_difference("MessageReceipt.count", -1) do
      delete message_receipt_url(@message_receipt), as: :json
    end

    assert_response :no_content
  end
end
