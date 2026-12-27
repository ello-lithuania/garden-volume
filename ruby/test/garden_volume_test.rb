# frozen_string_literal: true

require "minitest/autorun"
require "garden_volume"

# Expected numbers come from the Python version in ../../src.
class GardenVolumeTest < Minitest::Test
  def test_volumes
    assert_in_delta 863.9999999999999, GardenVolume.bed(2.4, 1.2, 30), 8.639999999999999e-10
    assert_in_delta 1000, GardenVolume.bed(1, 1, 100), 1e-09
    assert_in_delta 314.1592653589793, GardenVolume.round_bed(2, 10), 3.1415926535897934e-10
    assert_in_delta 608.3399649365361, GardenVolume.round_bed(1.35, 42.5), 6.083399649365362e-10
    assert_in_delta 14.983302562520919, GardenVolume.pot(30, 22, 28), 1.4983302562520918e-11
    assert_in_delta 3.1415926535897936, GardenVolume.pot(20, 20, 10), 3.1415926535897935e-12
    assert_in_delta 6.0, GardenVolume.covers(300, 5), 6e-12
    assert_in_delta 0.014285714285714285, GardenVolume.covers(1, 7), 1e-12
  end

  def test_whole_bags
    assert_equal 2, GardenVolume.bags(100, 50)
    assert_equal 3, GardenVolume.bags(101, 50)
    assert_equal 18, GardenVolume.bags(GardenVolume.bed(2.4, 1.2, 30), 50)
    assert_equal 10, GardenVolume.bags(GardenVolume.bed(0.1, 0.3, 10) * 10, 3)
  end

  def test_refuses_impossible_sizes
    [0, -1, Float::NAN, Float::INFINITY].each do |bad|
      assert_raises(ArgumentError) { GardenVolume.bed(bad, 1, 1) }
      assert_raises(ArgumentError) { GardenVolume.round_bed(1, bad) }
      assert_raises(ArgumentError) { GardenVolume.pot(1, bad, 1) }
      assert_raises(ArgumentError) { GardenVolume.bags(1, bad) }
      assert_raises(ArgumentError) { GardenVolume.covers(bad, 1) }
    end
  end
end
