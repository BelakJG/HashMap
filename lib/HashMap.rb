class HashMap
  def initialize(load_factor = 0.75, capacity = 16)
    @load_factor = load_factor
    @capacity = capacity
    @load = 0
    @buckets = Array.new(capacity, nil)
  end
end
