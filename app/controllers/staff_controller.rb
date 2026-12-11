class StaffController < ApplicationController
  before_action :require_staff

  def dashboard
    # 全支援要請の件数
    @support_request_count = SupportRequest.count

    # ステータスごとの件数
    @pending_count = SupportRequest.where(status: "未対応").count
    @in_progress_count = SupportRequest.where(status: "対応中").count
    @completed_count = SupportRequest.where(status: "対応済み").count
  end

  private

  def require_staff
    unless logged_in? && current_user.role == "staff"
      redirect_to login_path, alert: "Staff account required."
    end
  end
end