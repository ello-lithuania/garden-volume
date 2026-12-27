# frozen_string_literal: true

# Volume of soil, compost, mulch or gravel for beds and pots, in litres.
#
#   GardenVolume.bed(2.4, 1.2, 30)   # => 864.0
#   GardenVolume.bags(864, 50)       # => 18
module GardenVolume
  VERSION = "1.0.0"

  module_function

  # Litres that fill a rectangular bed.
  # @param length_m [Numeric] length in metres
  # @param width_m [Numeric] width in metres
  # @param depth_cm [Numeric] depth in centimetres
  # @return [Float] litres
  # @raise [ArgumentError] if a size is not above zero
  def bed(length_m, width_m, depth_cm)
    length_m, width_m, depth_cm = sizes(length_m, width_m, depth_cm)
    length_m * width_m * depth_cm * 10
  end

  # Litres that fill a round bed.
  # @param diameter_m [Numeric] diameter in metres
  # @param depth_cm [Numeric] depth in centimetres
  # @return [Float] litres
  # @raise [ArgumentError] if a size is not above zero
  def round_bed(diameter_m, depth_cm)
    diameter_m, depth_cm = sizes(diameter_m, depth_cm)
    Math::PI * (diameter_m / 2)**2 * depth_cm * 10
  end

  # Litres that fill a round pot which may be narrower at the bottom.
  # @param top_cm [Numeric] top diameter in centimetres
  # @param bottom_cm [Numeric] bottom diameter in centimetres
  # @param height_cm [Numeric] height in centimetres
  # @return [Float] litres
  # @raise [ArgumentError] if a size is not above zero
  def pot(top_cm, bottom_cm, height_cm)
    top_cm, bottom_cm, height_cm = sizes(top_cm, bottom_cm, height_cm)
    a = top_cm / 2
    b = bottom_cm / 2
    Math::PI * height_cm / 3 * (a * a + a * b + b * b) / 1000
  end

  # Whole bags needed for a volume.
  # @param litres [Numeric] volume to fill
  # @param bag_litres [Numeric] litres in one bag
  # @return [Integer] bags to buy
  # @raise [ArgumentError] if a size is not above zero
  def bags(litres, bag_litres)
    litres, bag_litres = sizes(litres, bag_litres)
    # Rounding first keeps 30.000000000000004 / 3 from asking for an extra bag.
    (litres / bag_litres).round(9).ceil
  end

  # Area that a volume covers at a given depth.
  # @param litres [Numeric] volume
  # @param depth_cm [Numeric] depth in centimetres
  # @return [Float] square metres
  # @raise [ArgumentError] if a size is not above zero
  def covers(litres, depth_cm)
    litres, depth_cm = sizes(litres, depth_cm)
    litres / (depth_cm * 10)
  end

  # @private
  def sizes(*values)
    values.map do |value|
      number = Float(value)
      raise ArgumentError, "sizes must be above zero" unless number.finite? && number.positive?

      number
    end
  end
  private_class_method :sizes
end
