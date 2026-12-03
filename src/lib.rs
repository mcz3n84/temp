use crabcheck_derive::LintFixture;

/// Lint fixture: Clippy should flag the needless return below.
#[derive(LintFixture)]
pub struct Fixture {
    pub value: u32,
}

impl Fixture {
    pub fn doubled(&self) -> u32 {
        return self.value * 2;
    }
}
