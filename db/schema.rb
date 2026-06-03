# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_06_03_000100) do
  create_table "admin_users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "name", null: false
    t.string "password_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_admin_users_on_email", unique: true
  end

  create_table "customer_feedbacks", force: :cascade do |t|
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.string "customer_name", null: false
    t.integer "recipe_id", null: false
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["recipe_id"], name: "index_customer_feedbacks_on_recipe_id"
    t.index ["status"], name: "index_customer_feedbacks_on_status"
  end

  create_table "live_broadcasts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "distribution_message"
    t.integer "facebook_distribution_status", default: 0, null: false
    t.integer "instagram_distribution_status", default: 0, null: false
    t.integer "recipe_id"
    t.datetime "scheduled_at"
    t.text "social_caption"
    t.integer "status", default: 0, null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.string "youtube_url", null: false
    t.string "youtube_video_id"
    t.index ["recipe_id"], name: "index_live_broadcasts_on_recipe_id"
    t.index ["scheduled_at"], name: "index_live_broadcasts_on_scheduled_at"
    t.index ["status"], name: "index_live_broadcasts_on_status"
  end

  create_table "recipe_ingredients", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.integer "position", default: 0, null: false
    t.integer "recipe_id", null: false
    t.datetime "updated_at", null: false
    t.index ["recipe_id", "position"], name: "index_recipe_ingredients_on_recipe_id_and_position"
    t.index ["recipe_id"], name: "index_recipe_ingredients_on_recipe_id"
  end

  create_table "recipe_steps", force: :cascade do |t|
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.integer "position", default: 0, null: false
    t.integer "recipe_id", null: false
    t.datetime "updated_at", null: false
    t.index ["recipe_id", "position"], name: "index_recipe_steps_on_recipe_id_and_position"
    t.index ["recipe_id"], name: "index_recipe_steps_on_recipe_id"
  end

  create_table "recipe_taggings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "recipe_id", null: false
    t.integer "recipe_tag_id", null: false
    t.datetime "updated_at", null: false
    t.index ["recipe_id", "recipe_tag_id"], name: "index_recipe_taggings_on_recipe_id_and_recipe_tag_id", unique: true
    t.index ["recipe_id"], name: "index_recipe_taggings_on_recipe_id"
    t.index ["recipe_tag_id"], name: "index_recipe_taggings_on_recipe_tag_id"
  end

  create_table "recipe_tags", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_recipe_tags_on_name", unique: true
  end

  create_table "recipe_tips", force: :cascade do |t|
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.integer "position", default: 0, null: false
    t.integer "recipe_id", null: false
    t.datetime "updated_at", null: false
    t.index ["recipe_id", "position"], name: "index_recipe_tips_on_recipe_id_and_position"
    t.index ["recipe_id"], name: "index_recipe_tips_on_recipe_id"
  end

  create_table "recipes", force: :cascade do |t|
    t.string "category", null: false
    t.integer "cook_time_minutes", default: 0, null: false
    t.string "cover_image_url"
    t.datetime "created_at", null: false
    t.text "description", null: false
    t.string "difficulty", null: false
    t.boolean "featured", default: false, null: false
    t.string "meal_type", null: false
    t.integer "prep_time_minutes", default: 0, null: false
    t.date "published_on"
    t.string "servings", null: false
    t.string "slug", null: false
    t.integer "status", default: 0, null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["featured"], name: "index_recipes_on_featured"
    t.index ["slug"], name: "index_recipes_on_slug", unique: true
    t.index ["status"], name: "index_recipes_on_status"
  end

  add_foreign_key "customer_feedbacks", "recipes"
  add_foreign_key "live_broadcasts", "recipes"
  add_foreign_key "recipe_ingredients", "recipes"
  add_foreign_key "recipe_steps", "recipes"
  add_foreign_key "recipe_taggings", "recipe_tags"
  add_foreign_key "recipe_taggings", "recipes"
  add_foreign_key "recipe_tips", "recipes"
end
