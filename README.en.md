🇰🇭 ភាសាខ្មែរ: [README.md](README.md)

---

# SmartFarm

**កម្មវិធីគ្រប់គ្រងហិរញ្ញវត្ថុកសិកម្ម សម្រាប់កសិករខ្នាតតូចកម្ពុជា**

> An offline-first financial management app for Cambodian smallholder farmers, built with SwiftUI and CoreData. Track income, expenses, and analyze farm profitability in Khmer or English. Supports both KHR (៛) and USD ($) currencies with local data storage.

---

## 📖 About

**SmartFarm** គឺជាកម្មវិធីគ្រប់គ្រងហិរញ្ញវត្ថុកសិដ្ឋាន ដែលរចនាឡើងជាពិសេសសម្រាប់កសិករខ្នាតតូច នៅកម្ពុជា។ កម្មវិធីនេះជួយអ្នកតាមដានចំណូល ចំណាយ និងវិភាគប្រាក់ចំណេញកសិដ្ឋានរបស់អ្នកបានយ៉ាងងាយស្រួល។

**ចំណុចពិសេស:**
- 🌾 **តាមដានហិរញ្ញវត្ថុ** — កត់ត្រាចំណូល និងចំណាយរបស់កសិដ្ឋានបានទាន់ពេលវេលា
- 📊 **របាយការណ៍លម្អិត** — ក្រាហ្វិក និងការវិភាគប្រាក់ចំណេញប្រចាំខែ ប្រចាំសប្តាហ៍
- 💾 **បម្រុងទុក & ស្តារទិន្នន័យ** — នាំចេញជា JSON និងស្តារទិន្នន័យពេលត្រូវការ
- 🌐 **ភាសាទ្វេ** — ខ្មែរ (លំនាំដើម) និង English
- 💰 **រូបិយប័ណ្ណពីរ** — រៀល (KHR) និង ដុល្លារ (USD)
- 📴 **ធ្វើការ Offline** — ទិន្នន័យរក្សាទុកក្នុងឧបករណ៍ មិនត្រូវការអ៊ីនធឺណិត

---

## 📱 Screenshots

<table width="100%">
<tr>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/01-onboarding.png" alt="Onboarding" width="240"><br>
<b>Onboarding · Welcome</b><br>
Welcome screen: track income, manage expenses, analyze farm profit.
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/02-dashboard.png" alt="Dashboard" width="240"><br>
<b>Home · Summary</b><br>
November 2026: income 4,570,000៛, expense 2,600,000៛, profit +1,970,000៛.
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/21-dashboard-expense-by-category.png" alt="Expense by Category" width="240"><br>
<b>Home · Expense by Category</b><br>
Scroll down: pie chart and category list with percentage and amount.
</td>
</tr>
<tr>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/03-finance-list.png" alt="Finance List" width="240"><br>
<b>Finance · List</b><br>
All / Income / Expense tabs, search and summary cards. List grouped by date.
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/22-finance-income-filter.png" alt="Finance income filter" width="240"><br>
<b>Finance · Income Filter</b><br>
Income tab: only income entries, in green with a + sign.
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/23-finance-expense-filter.png" alt="Finance expense filter" width="240"><br>
<b>Finance · Expense Filter</b><br>
Expense tab: only expense entries, in red with a − sign.
</td>
</tr>
<tr>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/04-finance-month-picker.png" alt="Month Picker" width="240"><br>
<b>Finance · Month Picker</b><br>
Year 2026 with twelve months (November selected). Dots mark months with transactions.
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/05-finance-month-result.png" alt="Monthly Result" width="240"><br>
<b>Finance · Month Result</b><br>
November 2026: income 4,570,000៛, expense 2,600,000៛, profit 1,970,000៛.
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/06-add-transaction.png" alt="Add Transaction" width="240"><br>
<b>Finance · Add Transaction</b><br>
Income / Expense toggle, category, amount 700000 (៛), date, repeat, note and Save.
</td>
</tr>
<tr>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/07-reports.png" alt="Reports overview" width="240"><br>
<b>Reports · Overview</b><br>
Net profit 1,970,000៛ (43%), weekly chart with profit line, "Detailed report" button.
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/25-reports-income-expense.png" alt="Reports income and expense" width="240"><br>
<b>Reports · Income / Expense</b><br>
Income 4,570,000៛ and expense 2,600,000៛ cards with the weekly bar chart.
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/26-reports-categories.png" alt="Reports categories" width="240"><br>
<b>Reports · Categories</b><br>
Expense donut chart and category list with percentage and amount.
</td>
</tr>
<tr>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/08-detailed-report.png" alt="Detailed Report" width="240"><br>
<b>Reports · Detailed Report</b><br>
Last 30 days: income 2,600,000៛, expense 550,000៛, profit 2,050,000៛.
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/10-settings.png" alt="Settings" width="240"><br>
<b>Settings · Main</b><br>
Farm profile card and three groups: General, Data and Help.
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/11-language.png" alt="Language" width="240"><br>
<b>Settings · Language</b><br>
Khmer (ខ្មែរ) selected with a checkmark, and English.
</td>
</tr>
<tr>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/12-currency.png" alt="Currency" width="240"><br>
<b>Settings · Currency</b><br>
Riel (KHR) selected, Dollar (USD) below. Exchange rate 4100 with a Save button.
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/27-notifications.png" alt="Notifications" width="240"><br>
<b>Settings · Notifications</b><br>
Three switches, all on: daily notifications, weekly reports, transaction reminders.
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/13-backup.png" alt="Backup" width="240"><br>
<b>Settings · Backup &amp; Restore</b><br>
Backs up to a JSON file: "Back up now", "Last backup" and "Restore data".
</td>
</tr>
<tr>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/14-faq.png" alt="FAQ" width="240"><br>
<b>Settings · Help &amp; FAQ</b><br>
Five frequently asked questions. Tap one to open its answer.
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/16-faq-answer-1.png" alt="FAQ Answer 1" width="240"><br>
<b>Settings · FAQ Answer 1</b><br>
"How to add a new transaction?" Blue + icon, 4 numbered steps.
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/17-faq-answer-2.png" alt="FAQ Answer 2" width="240"><br>
<b>Settings · FAQ Answer 2</b><br>
"How to view reports?" Orange chart icon, 3 numbered steps.
</td>
</tr>
<tr>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/18-faq-answer-3.png" alt="FAQ Answer 3" width="240"><br>
<b>Settings · FAQ Answer 3</b><br>
"How to change the language?" Purple globe icon, a single sentence.
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/19-faq-answer-4.png" alt="FAQ Answer 4" width="240"><br>
<b>Settings · FAQ Answer 4</b><br>
"How to back up data?" Green document icon, a single paragraph.
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/20-faq-answer-5.png" alt="FAQ Answer 5" width="240"><br>
<b>Settings · FAQ Answer 5</b><br>
"Which expense categories exist?" Brown list icon, a single paragraph.
</td>
</tr>
<tr>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/15-about.png" alt="About" width="240"><br>
<b>Settings · About</b><br>
Leaf icon, SmartFarm version 1.0 (1) and a short description.
</td>
<td width="33%"></td>
<td width="33%"></td>
</tr>
</table>

---

## 🏗️ Architecture

SmartFarm follows **MVVM + Repository + Coordinator** pattern with strict separation of concerns:

```mermaid
graph TD
    A[View - SwiftUI] -->|observes| B[ViewModel - ObservableObject]
    B -->|uses| C[Repository Protocol]
    C -->|implements| D[CoreData Repository]
    D -->|manages| E[PersistenceController]
    E -->|owns| F[NSManagedObjectContext]

    G[FinanceCoordinator] -->|controls| A
    H[AppEnvironment] -->|provides| B
    H -->|provides| D

    style A fill:#e1f5e1
    style B fill:#ffe6cc
    style C fill:#cce6ff
    style D fill:#f0e6ff
    style E fill:#ffe6f0
```

**Key Principles:**
- **Views** never import CoreData, only render domain models (`Transaction`, `FarmActivity`, `Reminder`)
- **ViewModels** depend on repository **protocols**, enabling unit testing with mocks
- **Repositories** are the single source of truth for Entity ↔ Domain struct mapping
- **AppEnvironment** provides dependency injection for all ViewModels and Repositories
- **Coordinator** (FinanceCoordinator) manages tab navigation and detail view routing

---

## 🧭 Navigation Flow

```mermaid
graph LR
    A[Onboarding] -->|Tap Get started| B[Dashboard]
    B -->|Tab Bar| C[Finance]
    B -->|Tab Bar| D[Reports]
    B -->|Tab Bar| E[Settings]

    C -->|Month Button| C1[Month Picker Sheet]
    C1 -->|Select Month| C2[Monthly Result Sheet]
    C -->|+ Button| C3[Add Transaction Sheet]
    C -->|Tap Transaction| C4[Edit Transaction Sheet]

    D -->|Detailed Report Button| D1[Detailed Report View]

    E -->|Language| E1[Language Selection]
    E -->|Currency| E2[Currency Selection]
    E -->|Backup| E3[Backup & Restore]
    E -->|FAQ| E4[Help & FAQ]
    E4 -->|Tap Question| E4A[FAQ Answer]
    E -->|About| E5[About App]

    B -.Back Button.-> C
    D -.Back Button.-> E

    style A fill:#e1f5e1
    style B fill:#ffe6cc
    style C fill:#cce6ff
    style D fill:#f0e6ff
    style E fill:#ffe6f0
```

**User Flow:**
1. **Opening the app**: The welcome page appears each time the app is opened; tapping "Get started" opens the Dashboard
2. **Main Navigation**: 4 tabs (Dashboard, Finance, Reports, Settings)
3. **Finance**: Browse transactions, pick a month for the summary cards or open the monthly result, add/edit entries
4. **Reports**: View charts, detailed analytics
5. **Settings**: Configure language, currency, backup/restore data

---

## 💾 Data Flow

```mermaid
sequenceDiagram
    participant U as User
    participant V as View
    participant VM as ViewModel
    participant R as Repository
    participant CD as CoreData

    U->>V: Add Transaction
    V->>VM: addTransaction(domain)
    VM->>R: add(transaction)
    R->>CD: Create Entity
    R->>CD: Map Domain → Entity
    R->>CD: context.save()
    CD-->>R: Success
    R-->>VM: Updated List
    VM-->>V: @Published update
    V-->>U: UI Refresh

    U->>V: View Reports
    V->>VM: reload()
    VM->>R: fetchAll()
    R->>CD: Fetch Request
    CD-->>R: [Entity]
    R->>R: Map Entity → Domain
    R-->>VM: [Transaction]
    VM->>VM: Calculate Stats
    VM-->>V: @Published data
    V-->>U: Show Charts
```

**Flow Steps:**
1. User interacts with **SwiftUI View**
2. View calls **ViewModel** methods
3. ViewModel uses **Repository Protocol**
4. Repository performs **CoreData** operations
5. Entities mapped to **Domain Models**
6. ViewModel publishes updates via **@Published**
7. View automatically re-renders

---

## 🗄️ CoreData Model

```mermaid
erDiagram
    TransactionEntity {
        UUID id PK
        String title
        Double amount
        Date date
        String type
        String category
        String currency
        String note
    }

    FarmActivityEntity {
        UUID id PK
        String title
        String note
        Date date
        Bool isCompleted
    }

    ReminderEntity {
        UUID id PK
        String title
        String note
        Date dueDate
        Bool isCompleted
        String repeatType
    }
```

**Entities:**
- **TransactionEntity**: Income/expense records with amount, category, currency
- **FarmActivityEntity**: Farm tasks with completion status
- **ReminderEntity**: Scheduled reminders with repeat intervals

**Storage:**
- Persistent store: `SmartFarm.xcdatamodeld`
- Context: Single `NSManagedObjectContext` owned by `PersistenceController`
- All saves protected by `hasChanges` guard

---

## 📅 Development Timeline

```mermaid
gitGraph
    commit id: "Initial setup + docs"
    commit id: "Dashboard module"
    branch develop
    commit id: "Finance module"
    commit id: "Reports basic"
    commit id: "Settings + Backup"
    commit id: "Onboarding screen"
    commit id: "Dashboard updates"
    commit id: "Finance redesign"
    commit id: "Month navigation"
    commit id: "Month picker + result"
    checkout main
    merge develop tag: "v1.0"
```

**Key Milestones:**
- **Initial Setup** (2024): Architecture docs, module specs, design system
- **Dashboard** (2024): Main screen with summary cards and quick actions
- **Finance** (2025): Transaction list, add/edit forms, month selector for the summary cards
- **Reports** (2025): Charts, analytics, monthly navigation
- **Settings** (2025): Preferences, backup/restore, FAQ, About
- **Onboarding** (2026): Welcome screen shown on each launch
- **Finance Enhancements** (2026): Month picker sheet, monthly result view

**Recent Commits:**
```
ba25d40 Finance: add calendar button with month picker sheet
fa825b4 Settings redesign with sub-screens, FAQ, backup/restore
f7f4b4c Redesign Finance screen: green scrolling banner, search
b330fc2 Add month navigation to Reports screen
a20e31d Improve DetailedReportView: thinner bar chart
```

---

## ✨ Features

### 🌾 Onboarding
- A full-screen welcome page with a farm background image, a 🌾 emoji and the title "Welcome to Your Farm", with the word "Farm" highlighted in green.
- Under the title it shows the tagline "Track | Manage | Analyze profit" and the line "Helps you manage your farm finances with ease".
- Tapping the "Get started" button closes the welcome page and opens the main app.
- The welcome page appears every time the app is launched.

### 🏠 Home (Dashboard)
- A greeting banner "🌾 Hello! Your Farm" shows today's date, and a month bar with ‹ › arrows picks the month shown on Home; the same month is also used on the Finance tab.
- Three summary cards (Total Income, Total Expense, Profit) show the selected month in the display currency, and each card has a percentage badge showing its share of that month's income.
- "Quick actions" has four buttons: "Add income" and "Add expense" open the transaction form with that type already selected, while "Reports" and "Settings" jump to those tabs.
- "Recent transactions" lists up to 5 transactions of the selected month; "View all" jumps to Finance, the ⋯ button opens that transaction in Finance, and "Undo last" deletes the most recent transaction after a confirmation.
- "Transaction History" lists every transaction from all months; the pencil opens it in Finance, the trash icon deletes it after a confirmation, and "Clear old" deletes everything older than 30 days after a confirmation.
- "Expenses by Category" is a pie chart with a legend showing each category's color, name, percentage of total expenses and amount; it is hidden when there are no expenses.

### 💰 Finance
- The header shows the title, the subtitle "Manage your income and expenses" and a "+" button for a new transaction, and a search bar finds transactions by title or note.
- A month bar and three summary cards (Total Income, Total Expense, Profit) show the selected month, with the same percentage badges as Home.
- The All / Income / Expense tabs and the category chips filter the list; the list itself is not limited to the selected month and is grouped by day, newest first.
- Each row shows the category icon, title, type, time and amount, with income in green with a "+" and expense in red with a "−".
- The calendar button opens the "Choose month" picker with year arrows and a 12-month grid; after "OK", a full-screen month result shows that month's transactions grouped by day, with All / Income / Expense filters and the month's totals and transaction count. In the picker, a small green dot under a month name means that month has at least one transaction; the dot turns white on the selected month, and months without transactions have no dot.
- The transaction form has an Income/Expense switch, a free-text category, an amount (must be greater than 0), a currency (KHR or USD), a date picked from a calendar, and an optional note; "Save" stays disabled until the form is valid.
- Tapping a row opens a details screen with the amount, type, category, currency, date and note, and its "Edit" button opens the same form to change the transaction.

### 📊 Reports
- A month bar with ‹ › arrows picks the month, and three tabs switch between Overview, Income/Expense and Categories.
- The Overview tab starts with a "Net profit" card with a percentage badge, followed by the "Profit analysis" chart: weekly bars for income (green) and expense (red) in the selected month with an orange profit line.
- The "Expense ratio" donut chart lists up to 6 categories with their color, percentage and amount, and groups the remaining ones as "Other".
- The Income/Expense tab shows an income card and an expense card, a weekly income and expense bar chart without the profit line, and the expense donut chart.
- The Categories tab shows the expense donut chart with its category legend.
- The "Detailed report" button opens a sheet with 7 days, 30 days, 3 months and 1 year periods, and shows the date range, income, expense and profit cards, a "Summary by category" donut, an income/expense/profit chart you can switch between, a "Daily report" list and "Profit analysis by category".

### ⚙️ Settings
- A farm profile card shows the farm name, village and province, and "Edit profile" lets you change them.
- "Language" switches between Khmer and English and the whole app updates immediately.
- "Display currency" switches between Riel (KHR) and Dollar (USD), and an exchange rate field (default 4100 riel per 1 USD) converts all amounts for display only; the stored transactions keep their original currency.
- "Backup data" has a "Backup now" button that saves all transactions to a JSON file through the share sheet and a "Last backup" card, and "Restore data" reads a JSON file, asks for confirmation and adds only the transactions that are not already stored.
- "Reports & Charts" is a shortcut that opens the Reports tab.
- "Help & FAQ" lists 5 questions (add a transaction, view reports, change language, back up data, expense categories), each opening its own answer screen.
- "About" shows the app name, the version and build number, and a short description of SmartFarm.

### 🌐 Localization
- Khmer is the default language and every screen text comes from Khmer and English string files.
- Switching the language in Settings re-renders the current screens immediately and the choice is remembered.
- In Khmer, dates use Khmer numerals and Khmer month names.
- Amounts always use Latin digits with the ៛ or $ symbol, in both languages.

### 🧱 Technical
- Built with SwiftUI for iOS 14.0 and later (Xcode 13), with no third-party dependencies.
- Uses MVVM with a Repository layer, so views never touch CoreData and only render domain models.
- All data is stored locally with CoreData, so the app works fully offline with no account or server.
- Charts (bars, profit line, pie and donut) are drawn with `GeometryReader`, `Path` and shapes, without Swift Charts.
- The custom bottom tab bar (Home, Finance, Reports, Settings) and shared components such as `FarmCard` and `SummaryCardView` keep the screens consistent.

---

## 🛠️ Tech Stack

### Core Technologies
- **SwiftUI**: Declarative UI framework (iOS 14.0+)
- **CoreData**: Local persistence layer
- **Combine**: Reactive programming (@Published, ObservableObject)
- **Swift 5.0**: Primary programming language
- **Xcode 13.x**: Development environment (objectVersion 55)

### Architecture Patterns
- **MVVM**: Model-View-ViewModel separation
- **Repository Pattern**: Protocol-based data access layer
- **Coordinator Pattern**: Navigation and routing (FinanceCoordinator)
- **Dependency Injection**: AppEnvironment provides ViewModels & Repositories
- **Domain-Driven Design**: Entity ↔ Domain Model mapping

### Design System
- **Theme**: Centralized colors, fonts, spacing (`Core/DesignSystem/Theme.swift`)
- **Components**: Reusable UI elements (FarmCard, PrimaryButton, SectionHeader)
- **Localization**: LocalizationManager with `L("key")` helper
- **Utilities**: CurrencyFormatter, LocalizedDate, NotificationService

### Development Tools
- **xcodeproj gem**: Programmatic Xcode project manipulation
- **Bundler**: Ruby dependency management
- **Git**: Version control with feature branches

---

## 📁 Project Structure

```
SmartFarm/
├── App/
│   ├── SmartFarmApp.swift          # App entry point
│   ├── AppEnvironment.swift        # DI container
│   └── AppSettings.swift           # User preferences
│
├── Core/
│   ├── Repositories/               # Data access layer
│   │   ├── TransactionRepository.swift
│   │   ├── FarmActivityRepository.swift
│   │   └── ReminderRepository.swift
│   ├── DesignSystem/
│   │   ├── Theme.swift            # Colors, fonts, spacing
│   │   └── Components/            # Reusable UI components
│   ├── Localization/
│   │   └── LocalizationManager.swift
│   └── Utilities/
│       ├── CurrencyFormatter.swift
│       ├── LocalizedDate.swift
│       ├── NotificationService.swift
│       ├── DocumentPicker.swift
│       └── ActivityShareSheet.swift
│
├── Onboarding/
│   └── OnboardingView.swift       # Welcome screen
│
├── Dashboard/
│   ├── Models/
│   ├── ViewModels/
│   │   └── DashboardViewModel.swift
│   └── Views/
│       ├── MainTabView.swift      # 4-tab navigation
│       └── DashboardView.swift
│
├── Finance/
│   ├── Models/
│   │   ├── Transaction.swift
│   │   ├── TransactionEntity+CoreDataClass.swift
│   │   └── TransactionEntity+CoreDataProperties.swift
│   ├── ViewModels/
│   │   ├── FinanceViewModel.swift
│   │   └── FinanceCoordinator.swift
│   └── Views/
│       ├── FinanceTabView.swift
│       ├── AddEditTransactionView.swift
│       ├── MonthPickerSheet.swift
│       └── MonthlyResultSheet.swift
│
├── Reports/
│   ├── ViewModels/
│   │   └── ReportsViewModel.swift
│   └── Views/
│       ├── ReportsView.swift
│       ├── DetailedReportView.swift
│       └── MonthlyBarChartView.swift
│
├── Settings/
│   ├── SettingsView.swift
│   ├── LanguageSelectionView.swift
│   ├── CurrencySelectionView.swift
│   ├── FarmProfileEditView.swift
│   ├── HelpFAQView.swift
│   └── AboutAppView.swift
│
├── Backup/
│   ├── BackupView.swift
│   └── BackupService.swift
│
├── en.lproj/
│   └── Localizable.strings        # English translations
├── km.lproj/
│   └── Localizable.strings        # Khmer translations
│
├── Persistence.swift              # PersistenceController
├── SmartFarm.xcdatamodeld/        # CoreData model
│
└── docs/
    ├── screenshots/               # App screenshots (PNG)
    ├── 00-architecture.md         # Architecture spec
    ├── 01-finance.md              # Finance module spec
    ├── 02-splash.md               # Splash spec
    ├── 07-reports.md              # Reports spec
    ├── 08-settings.md             # Settings spec
    ├── 09-localization.md         # i18n spec
    ├── index.html                 # Design preview
    └── question.html              # User survey
```

---

## 🚀 How to Run

### Prerequisites
- **macOS**: Big Sur 11.0 or later
- **Xcode**: 13.x (ships with iOS 15 SDK)
- **iOS Deployment Target**: 14.0 (minimum supported iOS version)
- **iOS Simulator**: Tested on the iPhone 12 Pro Max Simulator with iOS 15.2, or a physical device running iOS 14.0 or later

### Steps

1. **Clone the repository:**
   ```bash
   git clone https://github.com/Davy17601/smartfarm.git
   cd smartfarm
   ```

2. **Open in Xcode:**
   ```bash
   open SmartFarm.xcodeproj
   ```

3. **Select target:**
   - Choose `SmartFarm` scheme
   - Select the iPhone 12 Pro Max simulator (iOS 15.2) or a connected device running iOS 14.0 or later

4. **Build and run:**
   - Press `⌘R` or click the Play button
   - The app opens on the welcome page; tap "Get started" to enter the Dashboard (the welcome page appears on every launch)

### Adding New Swift Files

New `.swift` files must be registered in the Xcode project:

```bash
# Install xcodeproj gem (one time)
bundle install

# Add a new file to the project
bundle exec ruby -e "require 'xcodeproj'; \
  proj = Xcodeproj::Project.open('SmartFarm.xcodeproj'); \
  ref = proj.main_group.find_subpath('SmartFarm/Finance/Views', true).new_file('NewView.swift'); \
  proj.targets.first.add_file_references([ref]); proj.save"
```

### Command-Line Build

```bash
xcodebuild -project SmartFarm.xcodeproj \
  -scheme SmartFarm \
  -destination 'platform=iOS Simulator,name=iPhone 12 Pro Max,OS=15.2' \
  build
```

---

## ⚠️ Limitations

### Current Constraints
- **iOS 14.0 Minimum**: Must support Xcode 13 with iOS 14.0 deployment target
- **No Swift Charts**: iOS 16+ framework not available, using custom GeometryReader charts
- **No `.searchable()`**: iOS 15+ modifier unavailable, using custom TextField search
- **Local Data Only**: All data stored in CoreData, no cloud sync or remote backup
- **Fixed FAQ**: 5 questions hardcoded in localization strings, not expandable UI
- **Single User**: No multi-user support or user accounts
- **No Export to CSV/PDF**: Backup feature exports JSON only
- **Manual Exchange Rate**: Amounts are converted between KHR and USD using a rate you enter yourself in Settings (default 4100 ៛ per $1); there is no live exchange-rate feed

### Design Decisions
- **Offline-First**: Intentional design for farmers with limited internet access
- **Free-Text Categories**: Category is typed in as free text when adding a transaction; there is no managed category list or editor
- **Monthly View**: Optimized for monthly farm cycles rather than daily tracking
- **Bilingual Only**: Khmer and English supported; other languages require localization file additions

### Known Issues
- **Xcode 13 Required**: Contributors must use Xcode 13.x for guaranteed compatibility
- **No Tests**: Unit test suite not yet implemented (architecture supports mock repositories)
- **Preview Data**: Some previews use placeholder data instead of live CoreData

---

## 👨‍💻 Author

**SmartFarm v1.0**

Built with ❤️ for Cambodian smallholder farmers.

**Developed by:**
- **Davy** - [@Davy17601](https://github.com/Davy17601)

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- **Cambodian Farmers**: For inspiring this project and providing real-world feedback
- **SwiftUI Community**: For open-source components and best practices
- **Design Resources**: Icons, fonts, and visual assets from Apple SF Symbols

---

**SmartFarm** · Small Farm, Big Future 🌾
