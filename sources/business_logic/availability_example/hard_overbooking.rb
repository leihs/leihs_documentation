module Example
  @model.items.take(2).each do |i|
    i.update! \
      retired: Date.today,
      retired_reason: Faker::Lorem.sentence
  end
end
