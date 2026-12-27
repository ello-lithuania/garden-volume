package gardenvolume;

/** Volumes of soil, compost and mulch, in litres. Impossible sizes throw a `haxe.Exception`. **/
class GardenVolume {
	/** Litres that fill a rectangular bed. **/
	public static function bed(lengthM:Float, widthM:Float, depthCm:Float):Float {
		positive([lengthM, widthM, depthCm]);
		return lengthM * widthM * depthCm * 10;
	}

	/** Litres that fill a round bed. **/
	public static function roundBed(diameterM:Float, depthCm:Float):Float {
		positive([diameterM, depthCm]);
		return Math.PI * diameterM * diameterM / 4 * depthCm * 10;
	}

	/** Litres that fill a round pot which may be narrower at the bottom. **/
	public static function pot(topCm:Float, bottomCm:Float, heightCm:Float):Float {
		positive([topCm, bottomCm, heightCm]);
		var a = topCm / 2;
		var b = bottomCm / 2;
		return Math.PI * heightCm / 3 * (a * a + a * b + b * b) / 1000;
	}

	/** Whole bags needed for the given volume. **/
	public static function bags(litres:Float, bagLitres:Float):Int {
		positive([litres, bagLitres]);
		// Rounding first keeps 30.000000000000004 / 3 from asking for an extra bag.
		var count = Math.fceil(Math.fround(litres / bagLitres * 1e9) / 1e9);
		ensure(count <= 2147483647.0, "too many bags");
		return Std.int(count);
	}

	/** Square metres covered by the given volume spread to the given depth. **/
	public static function covers(litres:Float, depthCm:Float):Float {
		positive([litres, depthCm]);
		return litres / (depthCm * 10);
	}

	static function positive(values:Array<Float>):Void {
		for (v in values)
			ensure(Math.isFinite(v) && v > 0, "values must be greater than zero");
	}

	static function ensure(ok:Bool, message:String):Void {
		if (!ok)
			throw new haxe.Exception(message);
	}
}
