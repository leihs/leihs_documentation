module Example
  @pool.update!(enable_alternative_pickup_locations: true,
                transfer_buffer_before_pick_up: 2,
                transfer_buffer_after_drop_off: 1)
  @pickup_location = FactoryBot.create(:pickup_location, inventory_pool: @pool, name: 'Campus North')

  @r6 = FactoryBot.create(:reservation, model: @model, status: :approved, user: @user_B, inventory_pool: @pool,
                           pickup_location: @pickup_location,
                           start_date: Date.parse('2027-07-20'), end_date: Date.parse('2027-07-21'))
end
