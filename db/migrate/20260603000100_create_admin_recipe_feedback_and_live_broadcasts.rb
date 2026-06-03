# frozen_string_literal: true

class CreateAdminRecipeFeedbackAndLiveBroadcasts < ActiveRecord::Migration[8.1]
  def change
    create_table :admin_users do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.string :password_digest, null: false

      t.timestamps
    end

    add_index :admin_users, :email, unique: true

    create_table :recipes do |t|
      t.string :slug, null: false
      t.string :title, null: false
      t.text :description, null: false
      t.string :cover_image_url
      t.string :category, null: false
      t.string :meal_type, null: false
      t.integer :prep_time_minutes, null: false, default: 0
      t.integer :cook_time_minutes, null: false, default: 0
      t.string :servings, null: false
      t.string :difficulty, null: false
      t.date :published_on
      t.integer :status, null: false, default: 0
      t.boolean :featured, null: false, default: false

      t.timestamps
    end

    add_index :recipes, :slug, unique: true
    add_index :recipes, :status
    add_index :recipes, :featured

    create_table :recipe_ingredients do |t|
      t.references :recipe, null: false, foreign_key: true
      t.string :name, null: false
      t.integer :position, null: false, default: 0

      t.timestamps
    end

    add_index :recipe_ingredients, [ :recipe_id, :position ]

    create_table :recipe_steps do |t|
      t.references :recipe, null: false, foreign_key: true
      t.text :body, null: false
      t.integer :position, null: false, default: 0

      t.timestamps
    end

    add_index :recipe_steps, [ :recipe_id, :position ]

    create_table :recipe_tags do |t|
      t.string :name, null: false

      t.timestamps
    end

    add_index :recipe_tags, :name, unique: true

    create_table :recipe_taggings do |t|
      t.references :recipe, null: false, foreign_key: true
      t.references :recipe_tag, null: false, foreign_key: true

      t.timestamps
    end

    add_index :recipe_taggings, [ :recipe_id, :recipe_tag_id ], unique: true

    create_table :recipe_tips do |t|
      t.references :recipe, null: false, foreign_key: true
      t.text :body, null: false
      t.integer :position, null: false, default: 0

      t.timestamps
    end

    add_index :recipe_tips, [ :recipe_id, :position ]

    create_table :customer_feedbacks do |t|
      t.references :recipe, null: false, foreign_key: true
      t.string :customer_name, null: false
      t.text :body, null: false
      t.integer :status, null: false, default: 0

      t.timestamps
    end

    add_index :customer_feedbacks, :status

    create_table :live_broadcasts do |t|
      t.references :recipe, null: true, foreign_key: true
      t.string :title, null: false
      t.datetime :scheduled_at
      t.string :youtube_url, null: false
      t.string :youtube_video_id
      t.integer :status, null: false, default: 0
      t.text :social_caption
      t.integer :facebook_distribution_status, null: false, default: 0
      t.integer :instagram_distribution_status, null: false, default: 0
      t.text :distribution_message

      t.timestamps
    end

    add_index :live_broadcasts, :status
    add_index :live_broadcasts, :scheduled_at
  end
end
