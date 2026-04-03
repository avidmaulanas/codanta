class CreateSnippetLibrary < ActiveRecord::Migration[8.1]
  def change
    create_table :categories do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false
      t.string :slug, null: false

      t.timestamps
    end

    create_table :snippets do |t|
      t.references :user, null: false, foreign_key: true
      t.references :category, foreign_key: true
      t.string :title, null: false
      t.text :description
      t.text :content, null: false
      t.string :language, null: false, default: "text"
      t.string :filename
      t.boolean :favorite, null: false, default: false

      t.timestamps
    end

    create_table :tags do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false

      t.timestamps
    end

    create_table :taggings do |t|
      t.references :snippet, null: false, foreign_key: true
      t.references :tag, null: false, foreign_key: true

      t.timestamps
    end

    add_index :categories, [ :user_id, :slug ], unique: true
    add_index :categories, [ :user_id, :name ], unique: true
    add_index :snippets, :favorite
    add_index :tags, [ :user_id, :name ], unique: true
    add_index :taggings, [ :snippet_id, :tag_id ], unique: true
  end
end
