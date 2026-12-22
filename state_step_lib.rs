#[derive(Clone, Copy, Debug, PartialEq, Eq)]
/// §5.6, in rising precedence: MATCH, WAIT, HOLD, REJECT.
pub enum Decision {
    Matched,
    Wait,
    Hold,
    Reject,
}

/// Where an approval is in its life (§5.2, §5.3, §5.6). One enum, so a record
/// cannot be both held and mined, or voided and shown; every change goes
/// through [`step`].
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Status {
    /// In its timed hold: nothing has been shown to the signer.
    Held,
    /// The signing QR has been shown, so the signer's result may be broadcast.
    Released,
    /// Released, then an input was spent by a different transaction with at
    /// least [`RELEASE_CONFIRMATIONS`]: no longer counted, reservations
    /// released, never shown again.
    Voided,
    /// This transaction itself has at least [`RELEASE_CONFIRMATIONS`]: counted
    /// for the full window, never cancelled or shown again.
    Mined,
}

impl Status {
    /// Counted in the rolling caps and holding its reservations.
    pub fn counted(self) -> bool {
        self != Status::Voided
    }

    /// Settled on chain one way or the other: never confirmed, released or
    /// shown again.
    pub fn settled(self) -> bool {
        matches!(self, Status::Voided | Status::Mined)
    }
}

/// Something that happens to an approval after Confirm.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Event {
    /// The owner released a timed hold and the rules MATCHed.
    Release,
    /// The owner cancelled a timed hold.
    Cancel,
    /// An input was spent by a different transaction, deep enough.
    SpentByOther,
    /// This transaction confirmed, deep enough.
    SpentBySelf,
    /// The 30-day window has passed on the rules' clock.
    Expire,
}

/// What an [`Event`] does to an approval.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum After {
    Stay(Status),
    /// Removed; its txid may be confirmed again (nothing was shown).
    Drop,
    /// Removed; its txid is kept in [`State::spent`] so it can never be
    /// confirmed again.
    Tombstone,
}

/// The status an approval starts in at Confirm: MATCH shows the QR, WAIT
/// starts the timed hold. Nothing else can be confirmed.
pub fn initial(d: Decision) -> Option<Status> {
    match d {
        Decision::Matched => Some(Status::Released),
        Decision::Wait => Some(Status::Held),
        Decision::Hold | Decision::Reject => None,
    }
}

/// The one transition table for approvals; `None` refuses the event. Its own
/// confirmation wins over a conflicting report in either order, a held
/// payment whose input another transaction spent is gone for good, and only
/// a release turns a hold into something shown.
pub fn step(from: Status, ev: Event) -> Option<After> {
    use After::*;
    use Event::*;
    use Status::*;
    Some(match (from, ev) {
        (Held, Release) => Stay(Released),
        (Held, Cancel) => Drop,
        (_, SpentBySelf) => Stay(Mined),
        (Held, SpentByOther) => Tombstone,
        (Released | Voided, SpentByOther) => Stay(Voided),
        (Mined, SpentByOther) => Stay(Mined),
        (Voided | Mined, Expire) => Tombstone,
        (Held | Released, Expire) => Stay(from),
        (Released | Voided | Mined, Release | Cancel) => return None,
    })
}
