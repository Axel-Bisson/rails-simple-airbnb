class RenameNulberOfGuestsToNumberOfGuestsInFlats < ActiveRecord::Migration[8.1]
  def change
    rename_column :flats, :nulber_of_guests, :number_of_guests
  end
end
