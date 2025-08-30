class MessageReceiptsController < ApplicationController
  before_action :set_message_receipt, only: %i[ show update destroy ]

  # GET /message_receipts
  def index
    @message_receipts = MessageReceipt.all

    render json: @message_receipts
  end

  # GET /message_receipts/1
  def show
    render json: @message_receipt
  end

  # POST /message_receipts
  def create
    @message_receipt = MessageReceipt.new(message_receipt_params)

    if @message_receipt.save
      render json: @message_receipt, status: :created, location: @message_receipt
    else
      render json: @message_receipt.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /message_receipts/1
  def update
    if @message_receipt.update(message_receipt_params)
      render json: @message_receipt
    else
      render json: @message_receipt.errors, status: :unprocessable_entity
    end
  end

  # DELETE /message_receipts/1
  def destroy
    @message_receipt.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_message_receipt
      @message_receipt = MessageReceipt.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def message_receipt_params
      params.fetch(:message_receipt, {})
    end
end
