require "test_helper"

class ChatParticipantsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @chat_participant = chat_participants(:one)
  end

  test "should get index" do
    get chat_participants_url, as: :json
    assert_response :success
  end

  test "should create chat_participant" do
    assert_difference("ChatParticipant.count") do
      post chat_participants_url, params: { chat_participant: {} }, as: :json
    end

    assert_response :created
  end

  test "should show chat_participant" do
    get chat_participant_url(@chat_participant), as: :json
    assert_response :success
  end

  test "should update chat_participant" do
    patch chat_participant_url(@chat_participant), params: { chat_participant: {} }, as: :json
    assert_response :success
  end

  test "should destroy chat_participant" do
    assert_difference("ChatParticipant.count", -1) do
      delete chat_participant_url(@chat_participant), as: :json
    end

    assert_response :no_content
  end
end
