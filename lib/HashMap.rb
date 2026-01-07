class HashMap
  attr_reader :load, :capacity, :load_factor, :buckets

  def initialize(load_factor = 0.75, capacity = 16)
    @load_factor = load_factor
    @capacity = capacity
    @load = 0
    @buckets = Array.new(capacity) { {} }
  end

  def hash(key)
    hash_code = 0
    prime_number = 31

    key.each_char { |char| hash_code = prime_number * hash_code + char.ord }

    hash_code % capacity
  end

  def set(key, value)
    index = hash(key)
    raise IndexError if index.negative? || index >= @buckets.length

    bucket = buckets[index]
    @load += 1 unless bucket.key?(key)
    if @load > (capacity * load_factor)
      rebuild_map
      set(key, value)
    else
      bucket[key] = value
    end
  end

  def rebuild_map
    map_entries = entries
    @capacity *= 2
    @load = 0
    @buckets = Array.new(capacity) { {} }

    map_entries.each do |entry|
      set(entry[0], entry[1])
    end
  end

  def get(key)
    index = hash(key)
    buckets[index].fetch(key, nil)
  end

  def has?(key)
    buckets[hash(key)].key?(key)
  end

  def remove(key)
    index = hash(key)
    value = buckets[index].delete(key)
    @load -= 1 if value.nil?
    value
  end

  def length
    @load
  end

  def clear
    buckets.each do |bucket|
      bucket.clear unless bucket.empty?
    end
  end

  def keys
    key_arr = []
    buckets.each do |bucket|
      key_arr.concat(bucket.keys)
    end
    key_arr
  end

  def values
    value_arr = []
    buckets.each do |bucket|
      value_arr.concat(bucket.values)
    end
    value_arr
  end

  def entries
    entry_arr = []
    buckets.each do |bucket|
      entry_arr.concat(bucket.to_a) unless bucket.empty?
    end
    entry_arr
  end
end
