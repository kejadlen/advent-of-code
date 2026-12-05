const INPUT: &str = "987654321111111
811111111111119
234234234234278
818181911112111";

struct Bank<'a> {
    batteries: &'a str,
}

impl<'a> Bank<'a> {
    fn joltage(&self, n: u8) -> usize {
        let haystack = &self.batteries[0..(self.batteries.len() - n as usize)];
        let max = haystack.iter().max().unwrap();
        let i = haystack.iter().position(|x| x == max).unwrap();
        let battery = (max - b'0') as usize;

        if n == 1 {
            battery
        } else {
            let sub_bank = Bank {
                batteries: &self.batteries[(i + 1)..],
            };
            battery * 10_usize.pow((n - 1) as u32) + sub_bank.joltage(n - 1)
        }
    }
}

fn main() {
    let banks = INPUT.lines().map(Bank::from);
    let joltages = banks.map(|bank: Bank| bank.joltage(12));
    // dbg!(&joltages.collect::<Vec<_>>());
    println!("{}", &joltages.sum::<usize>());

    let bank = Bank::from("818181911112111");
    println!("{}", bank.joltage(3));
}
