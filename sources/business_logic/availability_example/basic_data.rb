module Example
  @model = FactoryBot.create(:model, product: 'Example Model')
  @pool = FactoryBot.create(:inventory_pool)

  @inventory_manager = FactoryBot.create(:inventory_manager,
                                          inventory_pool: @pool,
                                          email: 'inventory_manager@example.com')

  4.times { FactoryBot.create(:item, model: @model, inventory_pool: @pool) }

  @group_1 = FactoryBot.create(:group, inventory_pool: @pool, name: 'Group 1')
  FactoryBot.create(:entitlement, model: @model, entitlement_group: @group_1, quantity: 2)

  @group_2 = FactoryBot.create(:group, inventory_pool: @pool, name: 'Group 2')
  FactoryBot.create(:entitlement, model: @model, entitlement_group: @group_2, quantity: 1)

  @user_A = FactoryBot.create(:customer, inventory_pool: @pool, email: 'user_a@example.com',
                               firstname: 'User', lastname: 'A')
  @group_1.users << @user_A
  @group_2.users << @user_A

  @user_B = FactoryBot.create(:customer, inventory_pool: @pool, email: 'user_b@example.com',
                               firstname: 'User', lastname: 'B')
  @group_2.users << @user_B

  @user_C = FactoryBot.create(:customer, inventory_pool: @pool, email: 'user_c@example.com',
                               firstname: 'User', lastname: 'C')

  # today: Wed, 30 Jun 2027

  @r1 = FactoryBot.create(:reservation, model: @model, status: :approved, user: @user_A, inventory_pool: @pool,
                           start_date: Date.parse('2027-06-29'), end_date: Date.parse('2027-07-08'))
  @r2 = FactoryBot.create(:reservation, model: @model, status: :approved, user: @user_B, inventory_pool: @pool,
                           start_date: Date.parse('2027-06-30'), end_date: Date.parse('2027-07-01'))
  @r3 = FactoryBot.create(:reservation, model: @model, status: :approved, user: @user_C, inventory_pool: @pool,
                           start_date: Date.parse('2027-06-30'), end_date: Date.parse('2027-07-14'))
  @r4 = FactoryBot.create(:reservation, model: @model, status: :approved, user: @user_A, inventory_pool: @pool,
                           start_date: Date.parse('2027-07-05'), end_date: Date.parse('2027-07-06'))
end
