# UI and UX guidelines

Use existing Kite shell/theme/widgets and local design package; retain responsive navigation and accessibility, remove sample business routes from the production shell. Desktop primary calendar view: rows for chronological 90-minute times, columns by court (if schedules differ, display actual intervals, not misleading aligned rows). Mobile: date selector, court filter, compact slot cards. Today, previous/next day, date picker, optional weekly view. Available, reserved one-time, recurring, completed, no-show, cancelled/history and blocked states must have text/icons, not color alone. Available slots show resolved price, booked slots show customer/contract and historical charge only to permitted users.

## Screens
- First-run gym setup and admin creation; local sign in and password change.
- Calendar as operational home; click available slot to book, occupied slot to view outcome/payment actions. Warn if selected slot changed before save.
- Courts/capacity and effective schedule editor; generate 90-minute slots and preview conflicts.
- Pricing grid: select court, days, times, validity, bulk edit; preview priority and historical immutability.
- Customer list/profile, phone search, contracts, authorized statement.
- Booking form: date/court/slot, customer, calculated price, discount reason, optional deposit, validation and confirmation.
- Contract wizard: type, date or count, weekly rules, exact occurrence/conflict preview, price/discount/deposit; do not submit partially.
- Finance: invoice detail, payment form with allocation preview, outstanding/credit, authorized adjustments and refunds. Expenses list and categories.
- Reports: date ranges, cash flow, receivables, court utilization and unresolved sessions. Never label billed totals as cash or profit.
- User/role management, audit history, backup and restore, gym settings.

## Localization
English LTR; Dari (fa_AF) and Pashto (ps_AF) RTL. Use ARB strings and generated localization; verify Flutter Material/Cupertino locale delegates and fallback behavior for Afghan locales (implement custom delegates where unsupported). No hardcoded UI copy in production. Ensure localized validation/errors, pluralization, accessibility labels, direction-sensitive icons and layouts. Calendar selection independent of UI locale; Afghan Solar Hijri month names, correct conversion, Saturday-first default proposed. Gregorian storage; no locale-dependent date parsing in domain. Show midnight as 24:00 on ending slot. Use AFN, readable numbers, local phone input, consistent decimal rounding.

## Usability
Keyboard navigation, visible focus, high contrast, readable RTL fonts bundled locally, large text and tap targets. Confirm destructive/financial corrections with amount and reason. Loading/empty/error/success states; disable double submit; restore selected date/filter safely. Do not load remote fonts/images or leak customer data. No fake financial KPIs in production. Receipt printing later.
