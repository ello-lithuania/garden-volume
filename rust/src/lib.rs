#![doc = include_str!("../README.md")]
#![forbid(unsafe_code)]
#![warn(missing_docs)]

use std::f64::consts::PI;

/// Why an input was refused.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Error(String);

impl std::fmt::Display for Error {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_'>) -> std::fmt::Result {
        f.write_str(&self.0)
    }
}

impl std::error::Error for Error {}

fn ensure(ok: bool, message: &str) -> Result<(), Error> {
    if ok {
        Ok(())
    } else {
        Err(Error(message.to_string()))
    }
}

fn positive(values: &[f64]) -> Result<(), Error> {
    ensure(
        values.iter().all(|v| v.is_finite() && *v > 0.0),
        "values must be greater than zero",
    )
}

/// Litres that fill a rectangular bed.
pub fn bed(length_m: f64, width_m: f64, depth_cm: f64) -> Result<f64, Error> {
    positive(&[length_m, width_m, depth_cm])?;
    Ok(length_m * width_m * depth_cm * 10.0)
}

/// Litres that fill a round bed.
pub fn round_bed(diameter_m: f64, depth_cm: f64) -> Result<f64, Error> {
    positive(&[diameter_m, depth_cm])?;
    Ok(PI * (diameter_m / 2.0).powi(2) * depth_cm * 10.0)
}

/// Litres that fill a round pot which may be narrower at the bottom.
pub fn pot(top_cm: f64, bottom_cm: f64, height_cm: f64) -> Result<f64, Error> {
    positive(&[top_cm, bottom_cm, height_cm])?;
    let (a, b) = (top_cm / 2.0, bottom_cm / 2.0);
    Ok(PI * height_cm / 3.0 * (a * a + a * b + b * b) / 1000.0)
}

/// Whole bags needed for the given volume.
pub fn bags(litres: f64, bag_litres: f64) -> Result<u64, Error> {
    positive(&[litres, bag_litres])?;
    // Rounding first keeps 30.000000000000004 / 3 from asking for an extra bag.
    Ok(((litres / bag_litres * 1e9).round() / 1e9).ceil() as u64)
}

/// Square metres covered by the given volume spread to the given depth.
pub fn covers(litres: f64, depth_cm: f64) -> Result<f64, Error> {
    positive(&[litres, depth_cm])?;
    Ok(litres / (depth_cm * 10.0))
}

#[cfg(test)]
mod tests {
    use super::*;

    fn near(a: f64, b: f64) -> bool {
        (a - b).abs() <= 1e-9 * b.abs().max(1.0)
    }

    #[test]
    fn volumes() {
        assert!(near(bed(1.0, 1.0, 100.0).unwrap(), 1000.0));
        assert!(near(bed(2.4, 1.2, 30.0).unwrap(), 864.0));
        assert!(near(round_bed(2.0, 10.0).unwrap(), 100.0 * PI));
        assert!(near(pot(20.0, 20.0, 10.0).unwrap(), PI));
        assert!(pot(30.0, 22.0, 28.0).unwrap() < pot(30.0, 30.0, 28.0).unwrap());
        assert!(near(covers(bed(3.0, 2.0, 5.0).unwrap(), 5.0).unwrap(), 6.0));
    }

    #[test]
    fn whole_bags() {
        assert_eq!(bags(100.0, 50.0), Ok(2));
        assert_eq!(bags(101.0, 50.0), Ok(3));
        assert_eq!(bags(bed(0.1, 0.3, 10.0).unwrap() * 10.0, 3.0), Ok(10));
    }

    #[test]
    fn refuses_impossible_sizes() {
        for bad in [0.0, -1.0, f64::NAN, f64::INFINITY] {
            assert!(bed(bad, 1.0, 1.0).is_err());
            assert!(round_bed(1.0, bad).is_err());
            assert!(pot(1.0, bad, 1.0).is_err());
            assert!(bags(1.0, bad).is_err());
            assert!(covers(bad, 1.0).is_err());
        }
    }
}
