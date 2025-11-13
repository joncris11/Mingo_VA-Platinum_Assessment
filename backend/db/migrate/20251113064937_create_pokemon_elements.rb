class CreatePokemonElements < ActiveRecord::Migration[7.1]
  def change
    create_table :pokemon_elements do |t|
      t.references :pokemon, null: false, foreign_key: true
      t.references :element, null: false, foreign_key: true

      t.timestamps
    end
  end
end
