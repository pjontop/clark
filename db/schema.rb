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

ActiveRecord::Schema[8.1].define(version: 2025_12_20_120050) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "account_external_id_sequences", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "value", default: 0, null: false
  end

  create_table "accounts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "external_account_id", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["external_account_id"], name: "index_accounts_on_external_account_id", unique: true
  end

  create_table "action_text_markdowns", force: :cascade do |t|
    t.text "content", default: "", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.datetime "updated_at", null: false
    t.index ["record_type", "record_id"], name: "index_action_text_markdowns_on_record"
  end

  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.string "slug"
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
    t.index ["slug"], name: "index_active_storage_attachments_on_slug", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "course_edits", force: :cascade do |t|
    t.string "action", null: false
    t.bigint "course_leaf_id", null: false
    t.datetime "created_at", null: false
    t.bigint "leafable_id", null: false
    t.string "leafable_type", null: false
    t.datetime "updated_at", null: false
    t.index ["course_leaf_id"], name: "index_course_edits_on_course_leaf_id"
    t.index ["leafable_type", "leafable_id"], name: "index_course_edits_on_leafable"
  end

  create_table "course_leaves", force: :cascade do |t|
    t.bigint "course_id", null: false
    t.datetime "created_at", null: false
    t.bigint "leafable_id", null: false
    t.string "leafable_type", null: false
    t.float "position_score", null: false
    t.string "status", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["course_id"], name: "index_course_leaves_on_course_id"
    t.index ["leafable_type", "leafable_id"], name: "index_course_leaves_on_leafable"
  end

  create_table "course_pages", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "course_pictures", force: :cascade do |t|
    t.string "caption"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "course_sections", force: :cascade do |t|
    t.text "body"
    t.datetime "created_at", null: false
    t.string "theme"
    t.datetime "updated_at", null: false
  end

  create_table "courses", force: :cascade do |t|
    t.string "author"
    t.datetime "created_at", null: false
    t.bigint "identity_id", null: false
    t.boolean "published", default: false, null: false
    t.string "slug", null: false
    t.string "subtitle"
    t.string "theme", default: "blue", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["identity_id", "slug"], name: "index_courses_on_identity_id_and_slug", unique: true
    t.index ["identity_id"], name: "index_courses_on_identity_id"
  end

  create_table "identities", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email_address", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["email_address"], name: "index_identities_on_email_address", unique: true
  end

  create_table "identity_access_tokens", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "identity_id", null: false
    t.string "permission", default: "read", null: false
    t.string "token", null: false
    t.datetime "updated_at", null: false
    t.index ["identity_id"], name: "index_identity_access_tokens_on_identity_id"
    t.index ["token"], name: "index_identity_access_tokens_on_token", unique: true
  end

  create_table "legacy_users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["email_address"], name: "index_legacy_users_on_email_address", unique: true
  end

  create_table "magic_links", force: :cascade do |t|
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.datetime "expires_at", null: false
    t.bigint "identity_id", null: false
    t.integer "purpose", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_magic_links_on_code", unique: true
    t.index ["expires_at"], name: "index_magic_links_on_expires_at"
    t.index ["identity_id"], name: "index_magic_links_on_identity_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "identity_id", null: false
    t.string "ip_address"
    t.datetime "updated_at", null: false
    t.text "user_agent"
    t.index ["identity_id"], name: "index_sessions_on_identity_id"
  end

  create_table "users", force: :cascade do |t|
    t.bigint "account_id", null: false
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.bigint "identity_id"
    t.string "name", null: false
    t.string "role", default: "member", null: false
    t.datetime "updated_at", null: false
    t.datetime "verified_at"
    t.index ["account_id", "identity_id"], name: "index_fizzy_users_on_account_id_and_identity_id", unique: true
    t.index ["account_id", "role"], name: "index_fizzy_users_on_account_id_and_role"
    t.index ["account_id"], name: "index_users_on_account_id"
    t.index ["identity_id"], name: "index_fizzy_users_on_identity_id"
    t.index ["identity_id"], name: "index_users_on_identity_id"
  end

  create_table "writebook_accesses", force: :cascade do |t|
    t.bigint "book_id", null: false
    t.datetime "created_at", null: false
    t.string "level", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["book_id"], name: "index_writebook_accesses_on_book_id"
    t.index ["user_id", "book_id"], name: "index_writebook_accesses_on_user_id_and_book_id", unique: true
    t.index ["user_id"], name: "index_writebook_accesses_on_user_id"
  end

  create_table "writebook_accounts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "custom_styles"
    t.string "join_code", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["join_code"], name: "index_writebook_accounts_on_join_code", unique: true
  end

  create_table "writebook_books", force: :cascade do |t|
    t.string "author"
    t.datetime "created_at", null: false
    t.boolean "everyone_access", default: true, null: false
    t.bigint "identity_id", null: false
    t.boolean "published", default: false, null: false
    t.string "slug", null: false
    t.string "subtitle"
    t.string "theme", default: "blue", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["identity_id", "slug"], name: "index_writebook_books_on_identity_id_and_slug", unique: true
    t.index ["identity_id"], name: "index_writebook_books_on_identity_id"
    t.index ["published"], name: "index_writebook_books_on_published"
  end

  create_table "writebook_edits", force: :cascade do |t|
    t.string "action", null: false
    t.datetime "created_at", null: false
    t.bigint "leaf_id", null: false
    t.bigint "leafable_id", null: false
    t.string "leafable_type", null: false
    t.datetime "updated_at", null: false
    t.index ["leaf_id"], name: "index_writebook_edits_on_leaf_id"
    t.index ["leafable_type", "leafable_id"], name: "index_writebook_edits_on_leafable"
  end

  create_table "writebook_leaves", force: :cascade do |t|
    t.bigint "book_id", null: false
    t.datetime "created_at", null: false
    t.bigint "leafable_id", null: false
    t.string "leafable_type", null: false
    t.float "position_score", null: false
    t.text "search_content"
    t.text "search_title"
    t.string "status", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index "((setweight(to_tsvector('english'::regconfig, COALESCE(search_title, ''::text)), 'A'::\"char\") || setweight(to_tsvector('english'::regconfig, COALESCE(search_content, ''::text)), 'B'::\"char\")))", name: "index_writebook_leaves_on_search_document", using: :gin
    t.index ["book_id"], name: "index_writebook_leaves_on_book_id"
    t.index ["leafable_type", "leafable_id"], name: "index_writebook_leaves_on_leafable"
  end

  create_table "writebook_pages", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "writebook_pictures", force: :cascade do |t|
    t.string "caption"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "writebook_sections", force: :cascade do |t|
    t.text "body"
    t.datetime "created_at", null: false
    t.string "theme"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "course_edits", "course_leaves", column: "course_leaf_id"
  add_foreign_key "course_leaves", "courses"
  add_foreign_key "courses", "identities"
  add_foreign_key "identity_access_tokens", "identities"
  add_foreign_key "magic_links", "identities"
  add_foreign_key "sessions", "identities"
  add_foreign_key "users", "accounts"
  add_foreign_key "users", "identities"
  add_foreign_key "writebook_accesses", "identities", column: "user_id"
  add_foreign_key "writebook_accesses", "writebook_books", column: "book_id"
  add_foreign_key "writebook_books", "identities"
  add_foreign_key "writebook_edits", "writebook_leaves", column: "leaf_id"
  add_foreign_key "writebook_leaves", "writebook_books", column: "book_id"
end
