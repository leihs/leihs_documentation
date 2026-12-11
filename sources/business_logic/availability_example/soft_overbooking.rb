module Example
  @r5 = FactoryBot.create(:reservation, model: @model, status: :approved, user: @user_C, inventory_pool: @pool,
                           start_date: Date.parse('2027-06-30'), end_date: Date.parse('2027-07-01'))
end
