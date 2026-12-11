class MakeSupportRequestAddressOptional < ActiveRecord::Migration[8.1]
  def change
    change_column_null :support_requests, :address, true
  end
end