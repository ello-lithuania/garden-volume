import gardenvolume.GardenVolume;

class Test {
	static var failures = 0;

	static function ok(condition:Bool, what:String):Void {
		if (!condition) {
			failures++;
			Sys.println("FAIL " + what);
		}
	}

	static function near(a:Null<Float>, b:Float, what:String):Void {
		ok(a != null && Math.abs(a - b) <= 1e-8 * Math.max(Math.abs(b), 1), what + ": got " + a);
	}

	static function refused(f:() -> Void, what:String):Void {
		var thrown = false;
		try
			f()
		catch (e:haxe.Exception)
			thrown = true;
		ok(thrown, "accepted " + what);
	}

	static function main() {
		near(GardenVolume.bed(1, 1, 100), 1000, "cubic metre");
		near(GardenVolume.bed(2.4, 1.2, 30), 864, "bed");
		near(GardenVolume.roundBed(2, 10), 100 * Math.PI, "round bed");
		near(GardenVolume.pot(20, 20, 10), Math.PI, "straight pot");
		ok(GardenVolume.pot(30, 22, 28) < GardenVolume.pot(30, 30, 28), "narrow pot");
		near(GardenVolume.covers(GardenVolume.bed(3, 2, 5), 5), 6, "covers");
		ok(GardenVolume.bags(864, 50) == 18, "18 bags");
		ok(GardenVolume.bags(100, 50) == 2, "2 bags");
		ok(GardenVolume.bags(101, 50) == 3, "3 bags");
		ok(GardenVolume.bags(GardenVolume.bed(0.1, 0.3, 10) * 10, 3) == 10, "no extra bag");
		// Named, because PHP 8.5 warns when NaN is turned into text.
		for (name => bad in ["zero" => 0.0, "negative" => -1.0, "NaN" => Math.NaN, "infinity" => Math.POSITIVE_INFINITY]) {
			refused(() -> GardenVolume.bed(bad, 1, 1), "bed " + name);
			refused(() -> GardenVolume.roundBed(1, bad), "round bed " + name);
			refused(() -> GardenVolume.pot(1, bad, 1), "pot " + name);
			refused(() -> GardenVolume.bags(1, bad), "bags " + name);
			refused(() -> GardenVolume.covers(bad, 1), "covers " + name);
		}
		refused(() -> GardenVolume.bags(1e12, 1), "too many bags");
		Sys.println(failures == 0 ? "ok" : failures + " failed");
		Sys.exit(failures == 0 ? 0 : 1);
	}
}
