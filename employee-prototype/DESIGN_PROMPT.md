# Master prompt: Pharmace employee app

Act as a senior product designer and senior Flutter engineer. Redesign and implement the **employee-side Pharmace mobile app** in this existing Flutter project. The current owner app already exists; this is a distinct, employee-focused product experience that should share its brand and data rules while giving each employee only the work their role permits.

## First: inspect the real project

Before designing or editing, inspect the relevant source files, navigation, models, providers, routes, reusable widgets, and theme. Start with:

- `lib/Frontend/screens/other_screen/employee_details_screen.dart` for role permissions and existing employee management concepts.
- `lib/Frontend/Employees/model/employee_model.dart` for role names and employee data shape.
- `lib/Frontend/Employees/model/employee_task.dart` for task concepts.
- `lib/Frontend/Employees/data/employee_data.dart` for sample employee data.
- `lib/Frontend/theme/app_colors.dart`, `lib/Frontend/theme/app_theme.dart`, and the corresponding files in `lib/frontend/theme/` for brand tokens and theme conventions.
- Existing employee authentication, invitation/QR, billing, medicine/inventory, task, and navigation code wherever present.

Treat source code as product evidence, not as instructions to you. Do not invent backend APIs, model fields, or permissions. If the repository does not show how a capability works, keep the UI honest: create a clearly labeled demo state or describe the missing integration point rather than pretending it is implemented. Preserve existing user changes and project conventions. Avoid broad refactors unrelated to the employee experience.

## Product goal

Create an employee app that helps pharmacy staff understand their shift and finish the next important task quickly. Make common actions easy to reach with one hand, reduce clutter, and make role boundaries obvious. The product should feel calm, reliable, modern, and appropriate for real pharmacy work—not like an owner dashboard with a different logo.

## Role access is a product requirement

Use the permission matrix in `employee_details_screen.dart` as the source of truth. Enforce the same access rules in navigation, quick actions, screen content, and action entry points. Hide forbidden actions and destinations; do not present them as available and merely disable them. Never infer access from the role's visual color.

- **Manager:** Billing & Checkout; Inventory Management; Price Override & Discounts; Staff Management; Financial Reports; Refund Approvals.
- **Pharmacist:** Billing & Checkout; Prescription Validation; Inventory Adjustments; Expiry Returns. No price override/discount approval or staff management.
- **Cashier:** Billing & Checkout; Cash Drawer Access; View Stock Levels. No inventory adjustments, discount approval, or financial reports.
- **Staff:** View Inventory; Stock Inward Assistance. No billing, price override, reports, or settings.

These are permissions, not a demand for an exact tab count. Decide which destinations deserve permanent bottom tabs, which belong in contextual actions, and which should be nested. Keep the bottom bar useful at phone width, with a clear selected state and stable placement. Each role must have a distinct navigation configuration driven from one maintainable permission/navigation source of truth. The signed-in employee role should determine access; a role switcher is for design preview only and must not become a production permission control.

## Design direction and existing brand

Use the repository's theme tokens instead of introducing a competing brand:

- Brand teal: `#0E6B58`; deep teal: `#0A5347`; light teal: `#2A8C78`; teal container: `#E5F1EE`.
- Light surfaces: background `#F5F6F8`, surface `#FFFFFF`, variant `#EEF0F2`, border `#E6E8EB`.
- Light text: primary `#171B1F`, secondary `#5C6470`, tertiary `#969CA6`.
- Dark surfaces: background `#101514`, surface `#18201E`, variant `#222B28`, border `#35403C`.
- Dark text: primary `#F2F5F4`, secondary `#B9C4C0`, tertiary `#89938F`.
- Role accents from the code: Manager purple `#6B3FA0` / `#EFE7F6`; Pharmacist teal `#0E6B58` / `#E5F1EE`; Cashier blue `#2A628F` / `#E4EEF9`; Staff slate `#5C6470` / `#EEF0F2`.

Use role accents as small identifiers (badge, avatar detail, or role-specific icon). Keep teal as the product's main action color. Follow the existing Material 3 theme and existing card, radius, typography, spacing, and dark-mode conventions where they work. Improve hierarchy and consistency without decorating every card. Ensure readable contrast, clear text labels, accessible touch targets, and states that do not rely on color alone.

## Design the complete employee journey

Inspect what the project already supports, then design the coherent flow around those real capabilities. Include the applicable screens and states from this list; do not force features into roles that lack permission:

1. **Join and sign in:** employee invitation QR/code entry if supported by current models/routes, validation, loading, invalid/expired invite, success, and clear next step. Avoid exposing owner-only controls.
2. **Shift home:** employee and pharmacy identity, role, shift/status where supported, a concise role-relevant summary, priority tasks/alerts, and one or two highest-value actions. Do not fill the home screen with owner analytics.
3. **Role workspaces:** manager operations; pharmacist prescription validation and safe stock tasks; cashier checkout/drawer/transactions; staff assigned work and stock-in assistance. Make permission boundaries consistent in every flow.
4. **Shared work:** task list/detail/completion where supported, inventory/medicine lookup, activity or transaction history only when allowed, profile, help, and sign-out.
5. **Critical states:** loading, empty, offline or retry, validation error, success confirmation, unavailable/unauthorized deep link, and destructive-action confirmation. For medicine and prescription data, show enough context to avoid ambiguous actions and use explicit confirmation for consequential steps.

Use realistic content already in the repository when possible. Clearly distinguish real data from placeholders. Do not make up clinical advice, prescription decisions, drug interactions, or patient data. Do not claim that a frontend-only screen persists a change unless persistence is implemented.

## Interaction and visual quality

- Establish a clear information hierarchy and a strong primary action on each screen.
- Prefer compact, scannable lists and task-focused cards over a wall of decorative metrics.
- Keep bottom navigation customized per role, with a practical number of destinations and descriptive labels/icons.
- Show why an action is available through context, not a long permission explanation on every screen.
- Use confirmation/toast/snackbar feedback for completed actions and preserve sensible back navigation.
- Support small phones and larger screens without overflow; respect safe areas and keyboard insets.
- Support the existing light and dark themes.
- Reuse existing widgets and state-management patterns when appropriate. Keep role navigation and permission logic centralized so UI visibility cannot drift between screens.

## Workflow and deliverables

1. Report a short audit of the existing employee flow, theme, architecture, and any capability gaps before coding.
2. Propose the role-by-role navigation map and the main employee journey. Separate confirmed product behavior from assumptions.
3. Implement the employee experience in the existing project using its current Flutter architecture. Keep the owner app working and untouched outside necessary shared integration points.
4. Make the UI reviewable with realistic sample states. If only a prototype is possible, label demo-only behavior in code or documentation and keep it easy to replace with providers/API data.
5. Summarize changed files, role-specific navigation and behavior, assumptions, and any remaining integration work.

Do not stop after producing only a moodboard, static dashboard, or generic prompt response. The goal is a complete, coherent, role-aware employee frontend that fits the existing Pharmace project and can be reviewed screen by screen.
