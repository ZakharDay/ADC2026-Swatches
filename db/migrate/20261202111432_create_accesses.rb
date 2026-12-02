class CreateAccesses < ActiveRecord::Migration[8.1]
  def change
    create_table :accesses do |t|
      t.string :accessable_type
      t.integer :accessable_id
      t.integer :accessor_id
      t.integer :accessee_id

      t.timestamps
    end
  end
end
