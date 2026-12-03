# Decision register

Confirmed user requirements are binding; proposed defaults are editable and must not be mistaken for explicit user approval. User authorized engineering changes, not arbitrary policy invention.

| ID | Status | Decision |
|---|---|---|
| D01 | Confirmed | Single-device local app; independent gym per installation; Android/Windows initial targets. |
| D02 | Confirmed | Multiple courts, variable capacity, 90-minute slots, no overnight; prices by court/day/slot. |
| D03 | Confirmed | No transfer of reserved time to another date; optional deposit and allowed debt. |
| D04 | Confirmed | Date-based or session-count recurring contracts, multi-month allowed; customer no-show consumes session. |
| D05 | Confirmed | One-time no-show fee depends on circumstances; recurring discounts; expenses; Admin and operators. |
| D06 | Confirmed | English/Dari/Pashto, Gregorian/Solar Hijri; commercial independent deployments; print later. |
| D07 | Engineering default | SQLite/Drift, Riverpod, GoRouter, feature-first services; reuse Kite UI, no cloud. |
| D08 | Proposed | Pricing priority exact day+slot > day > slot > general > court fallback; tariff snapshots, AFN minor units. |
| D09 | Proposed | Contract conflict blocks whole activation; renewal is new linked contract; no indefinite contracts. |
| D10 | Proposed | Debt warning only, no automatic block; optional phone; oldest invoice allocation by default with explicit preview. |
| D11 | Proposed | No-show/cancellation adjustment by authorized actor with reason, full/partial/zero allowed. |
| D12 | Open | Customer cancellation deadlines, forfeiture and refund terms; default requires explicit decision per event, no automatic fee. |
| D13 | Open | Early recurring termination formula and gym-caused closure compensation. Default: do not consume gym-cancelled session; require explicit settlement, no auto transfer. |
| D14 | Open | Owner password recovery and backup encryption/retention policy before release. |
| D15 | Open | Maximum contract horizon/session count, default operating hours/weekday exceptions, treatment of same-day changes; set safe limits before implementation. |
| D16 | Proposed | Conservative operator permissions from SECURITY; Admin can configure. |
| D17 | Deferred | License model, signing, receipt printing and export formats. |

When implementing open policy, keep decision explicit/configurable where meaningful; do not silently invent fees, refunds, or contract extensions. Amend this register and owning business spec with the chosen policy and tests.
