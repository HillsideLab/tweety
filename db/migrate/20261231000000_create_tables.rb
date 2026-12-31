class CreateTables < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :email, null: false, default: ""
      t.string :encrypted_password, null: false, default: ""
      t.string :reset_password_token
      t.datetime :reset_password_sent_at
      t.datetime :remember_created_at
      t.string :nickname
      t.timestamps
      t.index :email, unique: true
      t.index :reset_password_token, unique: true
    end

    create_table :tweets do |t|
      t.bigint :user_id
      t.text :text
      t.text :image
      t.datetime :created_at
      t.datetime :updated_at
      t.index :user_id
    end

    create_table :comments do |t|
      t.bigint :user_id
      t.bigint :tweet_id
      t.text :text
      t.timestamps
      t.index :user_id
      t.index :tweet_id
    end
  end
end
