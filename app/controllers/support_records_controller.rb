class SupportRecordsController < ApplicationController
  before_action :require_staff
  before_action :set_support_request

  def index
    @support_records = @support_request.support_records.includes(:user).order(created_at: :desc)
  end

  def new
    @support_record = @support_request.support_records.new
  end

  def create
    @support_record = @support_request.support_records.build(support_record_params)
    @support_record.user = current_user

    if @support_record.save
      redirect_to support_request_support_records_path(@support_request), notice: "支援記録を登録しました。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def require_staff
    unless logged_in? && current_user.role == "staff"
      redirect_to login_path, alert: "職員のみ利用できます。"
    end
  end

  def set_support_request
    @support_request = SupportRequest.find(params[:support_request_id])
  end

  def support_record_params
    params.require(:support_record).permit(:content)
  end
end
