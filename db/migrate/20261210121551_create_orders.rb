class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.references :user, null: false, foreign_key: true
      t.string :status
      t.string :delivery_method
      t.string :payment_method
      t.string :address
      t.decimal :total_price

      t.timestamps
    end
  end
end
