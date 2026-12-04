class CreateSupportRecords < ActiveRecord::Migration[8.1]
  def change
    create_table :support_records do |t|
      t.references :user, null: false, foreign_key: true
      t.references :support_request, null: false, foreign_key: true
      t.text :content, null: false

      t.timestamps
    end
  end
end
