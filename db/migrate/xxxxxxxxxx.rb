create_table :tweet do |t|
    ...
end
add_index :tweets, [:user_id, :created_at]
