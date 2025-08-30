class ChatParticipantsController < ApplicationController
  before_action :set_chat_participant, only: %i[ show update destroy ]

  # GET /chat_participants
  def index
    @chat_participants = ChatParticipant.all

    render json: @chat_participants
  end

  # GET /chat_participants/1
  def show
    render json: @chat_participant
  end

  # POST /chat_participants
  def create
    @chat_participant = ChatParticipant.new(chat_participant_params)

    if @chat_participant.save
      render json: @chat_participant, status: :created, location: @chat_participant
    else
      render json: @chat_participant.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /chat_participants/1
  def update
    if @chat_participant.update(chat_participant_params)
      render json: @chat_participant
    else
      render json: @chat_participant.errors, status: :unprocessable_entity
    end
  end

  # DELETE /chat_participants/1
  def destroy
    @chat_participant.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_chat_participant
      @chat_participant = ChatParticipant.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def chat_participant_params
      params.fetch(:chat_participant, {})
    end
end
