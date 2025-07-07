class CreateAgents < ActiveRecord::Migration[8.0]
  def change
    create_table :agents do |t|
      t.string :name
      t.text :persona_prompt
      t.text :style_notes
      t.integer :version_id

      t.timestamps
    end
  end
end
