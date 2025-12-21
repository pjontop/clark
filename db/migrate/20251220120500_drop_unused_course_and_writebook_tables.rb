class DropUnusedCourseAndWritebookTables < ActiveRecord::Migration[8.1]
  def up
    # Remove course-related foreign keys and tables
    if foreign_key_exists?(:course_edits, :course_leaves)
      remove_foreign_key :course_edits, :course_leaves
    end

    if foreign_key_exists?(:course_leaves, :courses)
      remove_foreign_key :course_leaves, :courses
    end

    if foreign_key_exists?(:courses, :identities)
      remove_foreign_key :courses, :identities
    end

    drop_table :course_edits, if_exists: true
    drop_table :course_leaves, if_exists: true
    drop_table :course_pages, if_exists: true
    drop_table :course_pictures, if_exists: true
    drop_table :course_sections, if_exists: true
    drop_table :courses, if_exists: true

    # Remove writebook-related foreign keys and tables
    if foreign_key_exists?(:writebook_accesses, :writebook_books)
      remove_foreign_key :writebook_accesses, :writebook_books
    end

    # user_id references identities
    if foreign_key_exists?(:writebook_accesses, column: :user_id)
      remove_foreign_key :writebook_accesses, column: :user_id
    end

    if foreign_key_exists?(:writebook_edits, :writebook_leaves)
      remove_foreign_key :writebook_edits, :writebook_leaves
    end

    if foreign_key_exists?(:writebook_leaves, :writebook_books)
      remove_foreign_key :writebook_leaves, :writebook_books
    end

    if foreign_key_exists?(:writebook_books, :identities)
      remove_foreign_key :writebook_books, :identities
    end

    drop_table :writebook_accesses, if_exists: true
    drop_table :writebook_edits, if_exists: true
    drop_table :writebook_leaves, if_exists: true
    drop_table :writebook_books, if_exists: true
    drop_table :writebook_accounts, if_exists: true
    drop_table :writebook_pages, if_exists: true
    drop_table :writebook_pictures, if_exists: true
    drop_table :writebook_sections, if_exists: true

    # Remove legacy users table if present
    drop_table :legacy_users, if_exists: true
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
