//! Command line version of the `garden-volume` library.

use garden_volume::{bags, bed, covers, pot, round_bed};

const NAME: &str = "garden-volume";
const HELP: &str = r#"Work out how much soil, compost, mulch or gravel a bed or pot takes.

usage: garden-volume bed LENGTH_M WIDTH_M DEPTH_CM [options]
       garden-volume round DIAMETER_M DEPTH_CM [options]
       garden-volume pot TOP_CM BOTTOM_CM HEIGHT_CM [options]
       garden-volume covers LITRES DEPTH_CM

  --quantity N   how many beds or pots (default 1)
  --extra N      percent to add for settling
  --bag N        bag size in litres

example: garden-volume bed 2.4 1.2 30 --bag 50
"#;

/// Command line split into plain values and `--name value` options.
struct Args {
    plain: Vec<String>,
    named: Vec<(String, String)>,
    flags: Vec<String>,
}

fn fail(message: &str) -> ! {
    eprintln!("{NAME}: error: {message}\nRun {NAME} --help for the options.");
    std::process::exit(2)
}

fn number(text: &str) -> f64 {
    match text.replace(',', ".").parse::<f64>() {
        Ok(v) if v.is_finite() => v,
        _ => fail(&format!("not a number: {text}")),
    }
}

impl Args {
    fn read(with_value: &[&str], switches: &[&str]) -> Self {
        let mut out = Args { plain: vec![], named: vec![], flags: vec![] };
        let mut items = std::env::args().skip(1);
        while let Some(item) = items.next() {
            let (key, inline) = match item.split_once('=') {
                Some((k, v)) if k.starts_with("--") => (k.to_string(), Some(v.to_string())),
                _ => (item.clone(), None),
            };
            match key.as_str() {
                "--help" | "-h" => {
                    print!("{HELP}");
                    std::process::exit(0)
                }
                "--version" => {
                    println!("{}", env!("CARGO_PKG_VERSION"));
                    std::process::exit(0)
                }
                k if with_value.contains(&k) => match inline.or_else(|| items.next()) {
                    Some(v) => out.named.push((key, v)),
                    None => fail(&format!("{k} needs a value")),
                },
                k if switches.contains(&k) && inline.is_none() => out.flags.push(key),
                k if k.starts_with("--") => fail(&format!("unknown option: {k}")),
                _ => out.plain.push(item),
            }
        }
        out
    }

    fn text(&self, name: &str) -> Option<&str> {
        self.named.iter().rev().find(|(k, _)| k == name).map(|(_, v)| v.as_str())
    }

    fn num(&self, name: &str, default: f64) -> f64 {
        self.text(name).map_or(default, number)
    }
}

fn main() {
    if let Err(e) = run() {
        fail(&e.to_string())
    }
}

fn run() -> Result<(), Box<dyn std::error::Error>> {
    let a = Args::read(&["--quantity", "--extra", "--bag"], &[]);
    let Some((command, sizes)) = a.plain.split_first() else { fail("give a command: bed, round, pot or covers") };
    let sizes: Vec<f64> = sizes.iter().map(|s| number(s)).collect();
    let one = match (command.as_str(), sizes.as_slice()) {
        ("bed", &[length, width, depth]) => bed(length, width, depth)?,
        ("round", &[diameter, depth]) => round_bed(diameter, depth)?,
        ("pot", &[top, bottom, height]) => pot(top, bottom, height)?,
        ("covers", &[litres, depth]) if a.named.is_empty() => {
            println!("{:.2} m2", covers(litres, depth)?);
            return Ok(());
        }
        ("bed" | "round" | "pot" | "covers", _) => fail(&format!("wrong values for {command}")),
        _ => fail(&format!("unknown command: {command}")),
    };
    let (quantity, extra) = (a.num("--quantity", 1.0), a.num("--extra", 0.0));
    if quantity < 1.0 || quantity.fract() != 0.0 || extra < 0.0 {
        fail("quantity must be a whole number from 1 and extra cannot be negative");
    }
    let litres = one * quantity * (1.0 + extra / 100.0);
    let bag = a.text("--bag").map(number);
    let count = bag.map(|size| bags(litres, size)).transpose()?;
    if litres >= 10.0 {
        println!("{litres:.0} litres ({:.2} m3)", litres / 1000.0);
    } else {
        println!("{litres:.1} litres");
    }
    if let (Some(size), Some(count)) = (bag, count) {
        println!("{count} bags of {size} litres");
    }
    Ok(())
}
