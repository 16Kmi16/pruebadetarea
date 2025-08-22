class CreateEvents < ActiveRecord::Migration[7.1]
  def change
    create_table :events do |t|
      t.string :title
      t.string :description
      t.datetime :date
      t.references :calendar, null: false, foreign_key: true

      t.timestamps
    end
  end
end
