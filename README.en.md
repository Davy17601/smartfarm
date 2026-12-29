🇰🇭 ភាសាខ្មែរ: [README.md](README.md)

---

# SmartFarm

**កម្មវិធីគ្រប់គ្រងហិរញ្ញវត្ថុកសិកម្ម សម្រាប់កសិករខ្នាតតូចកម្ពុជា**

> An offline-first financial management app for Cambodian smallholder farmers, built with SwiftUI and CoreData. Track income, expenses, and analyze farm profitability in Khmer or English. Supports both KHR (៛) and USD ($) currencies with local data storage.

---

## 📖 អំពី​កម្មវិធី (About)

**SmartFarm** គឺជាកម្មវិធីគ្រប់គ្រងហិរញ្ញវត្ថុកសិដ្ឋាន ដែលរចនាឡើងជាពិសេសសម្រាប់កសិករខ្នាតតូច នៅកម្ពុជា។ កម្មវិធីនេះជួយអ្នកតាមដានចំណូល ចំណាយ និងវិភាគប្រាក់ចំណេញកសិដ្ឋានរបស់អ្នកបានយ៉ាងងាយស្រួល។

**ចំណុចពិសេស:**
- 🌾 **តាមដានហិរញ្ញវត្ថុ** — កត់ត្រាចំណូល និងចំណាយរបស់កសិដ្ឋានបានទាន់ពេលវេលា
- 📊 **របាយការណ៍លម្អិត** — ក្រាហ្វិក និងការវិភាគប្រាក់ចំណេញប្រចាំខែ ប្រចាំសប្តាហ៍
- 💾 **បម្រុងទុក & ស្តារទិន្នន័យ** — នាំចេញជា JSON និងស្តារទិន្នន័យពេលត្រូវការ
- 🌐 **ភាសាទ្វេ** — ខ្មែរ (លំនាំដើម) និង English
- 💰 **រូបិយប័ណ្ណពីរ** — រៀល (KHR) និង ដុល្លារ (USD)
- 📴 **ធ្វើការ Offline** — ទិន្នន័យរក្សាទុកក្នុងឧបករណ៍ មិនត្រូវការអ៊ីនធឺណិត

---

## 🖼️ ទស្សនាកម្មវិធី (Screenshots)

<table>
<tr>
<td width="33%">

### 🌾 Onboarding
Welcome screen introducing SmartFarm's core features: track income, manage expenses, and analyze farm profitability.

<img src="docs/screenshots/01-onboarding.png" alt="Onboarding" width="100%">

</td>
</tr>
</table>

### 🏠 Dashboard

<table>
<tr>
<td width="33%">

#### 📱 Home
Home screen for November 2026 (វិច្ឆិកា ២០២៦) with a month selector. The summary cards show income 4,570,000៛ (↑ 100%), expense 2,600,000៛ (↓ 57%) and profit +1,970,000៛ (↑ 43%); each badge is that figure's share of the month's income. Below are the quick-action buttons (add income, add expense, reports, settings) and the latest transactions with a "View all" link.

<img src="docs/screenshots/02-dashboard.png" alt="Dashboard" width="100%">

</td>
<td width="33%">

#### 📊 Expense by Category
Further down the Dashboard (scroll down): a pie chart of expenses by category, followed by a list of every category with its percentage share of total expenses and its amount (for example 23% for 2,000,000៛).

<img src="docs/screenshots/21-dashboard-expense-by-category.png" alt="Expense by Category" width="100%">

</td>
</tr>
</table>

### 💰 Finance

<table>
<tr>
<td width="33%">

#### 💰 Finance List
Finance tab with the All / Income / Expense tabs, a search bar, category chips and a month selector (November 2026). The three summary cards follow the selected month: income 4,570,000៛, expense 2,600,000៛, profit 1,970,000៛ with 100% / 57% / 43% badges. The list below is grouped by date and is not limited to that month; it also shows entries from December. The calendar button next to the tabs opens the month picker.

<img src="docs/screenshots/03-finance-list.png" alt="Finance List" width="100%">

</td>
<td width="33%">

#### 🟢 Income Filter
The Income tab selected: only income entries are listed, shown in green with a + sign (for example +150,000៛, +600,000៛ and +2,000,000៛). The summary cards stay the same.

<img src="docs/screenshots/22-finance-income-filter.png" alt="Finance income filter" width="100%">

</td>
<td width="33%">

#### 🔴 Expense Filter
The Expense tab selected: only expense entries are listed, shown in red with a − sign (for example −50,000៛, −500,000៛, −70,000៛ and −700,000៛).

<img src="docs/screenshots/23-finance-expense-filter.png" alt="Finance expense filter" width="100%">

</td>
</tr>

<tr>
<td width="33%">

#### 📅 Month Picker
Month selection sheet showing the year 2026 with back/forward arrows and twelve month buttons (November selected). A dot under a month marks months that have transactions, as explained by the note at the bottom. It also has a "This month" button, a confirm button and a Cancel link.

<img src="docs/screenshots/04-finance-month-picker.png" alt="Month Picker" width="100%">

</td>
<td width="33%">

#### 📊 Month Result
Result screen for November 2026 (ខែ វិច្ឆិកា ២០២៦) with Total / Income / Expense tabs. It shows income 4,570,000៛, expense 2,600,000៛ and profit 1,970,000៛, followed by that month's transactions grouped by date (for example 28 November: +2,000,000៛ and −500,000៛).

<img src="docs/screenshots/05-finance-month-result.png" alt="Monthly Result" width="100%">

</td>
<td width="33%">

#### ➕ Add Transaction
Entry form with the Income / Expense toggle (Income selected), a category typed in as text (លក់គោ), the amount 700000 with a currency dropdown (៛), the date 29 December 2026, a Repeat dropdown showing "Once", an optional note field and the Save button.

<img src="docs/screenshots/06-add-transaction.png" alt="Add Transaction" width="100%">

</td>
</tr>
</table>

### 📈 Reports

<table>
<tr>
<td width="33%">

#### 📈 Overview
Reports tab for November 2026 with month arrows and three sub-tabs (Overview / Income-Expense / Categories); Overview is selected. It shows the net profit card, 1,970,000៛ with a 43% badge, a bar chart of income (green) and expense (red) per week with a profit line (orange), and the "Detailed report" button. The expense proportion chart starts below.

<img src="docs/screenshots/07-reports.png" alt="Reports overview" width="100%">

</td>
<td width="33%">

#### 💱 Income / Expense Tab
The Income / Expense sub-tab for November 2026: an income card (4,570,000៛) and an expense card (2,600,000៛), then the weekly bar chart of income and expense for weeks 1–7, 8–14, 15–21, 22–28 and 29–30.

<img src="docs/screenshots/25-reports-income-expense.png" alt="Reports income and expense" width="100%">

</td>
<td width="33%">

#### 🍩 Categories Tab
The Categories sub-tab: the expense proportion donut chart and a list of categories, each with its percentage share of total expenses and its amount (26% – 700,000៛, 19% – 500,000៛, 11% – 300,000៛, 9% – 250,000៛, 7%, 7% and 17% for "Other").

<img src="docs/screenshots/26-reports-categories.png" alt="Reports categories" width="100%">

</td>
</tr>

<tr>
<td width="33%">

#### 📊 Detailed Report (last 30 days)
Detailed report with the period selector 7 days / 30 days / 3 months / 1 year; "30 days" is selected, covering 29 Nov – 29 Dec 2026 (a rolling period, not a calendar month). Cards show income 2,600,000៛ (100%), expense 550,000៛ (↓ 21%) and profit 2,050,000៛ (↑ 79%), each as a share of the period's income. Below are the summary-by-category donut chart (550,000៛ in the centre; 90% and 9% for its two categories) and the income / expense / profit chart with its tabs.

<img src="docs/screenshots/08-detailed-report.png" alt="Detailed Report" width="100%">

</td>
</tr>
</table>

### ⚙️ Settings

<table>
<tr>
<td width="33%">

#### ⚙️ Settings
Settings screen with the farm profile card and three groups: General (Language, Currency, Notifications), Data (Backup and the "Reports & Charts" menu item, which has no screenshot of its own) and Help (Help & FAQ, About SmartFarm).

<img src="docs/screenshots/10-settings.png" alt="Settings" width="100%">

</td>
<td width="33%">

#### 🌐 Language Selection
Two languages are listed: Khmer (ខ្មែរ), shown with a checkmark as the selected language, and English.

<img src="docs/screenshots/11-language.png" alt="Language" width="100%">

</td>
<td width="33%">

#### 💵 Currency Selection
Riel (KHR) is selected, with Dollar (USD) listed below. The exchange-rate card (riel per 1 dollar) shows 4100 with a Save button; the hint says it is used to convert amounts when the display currency changes.

<img src="docs/screenshots/12-currency.png" alt="Currency" width="100%">

</td>
</tr>

<tr>
<td width="33%">

#### 🔔 Notifications
Three switches, all turned on: Daily notifications, Weekly reports and Transaction reminders.

<img src="docs/screenshots/27-notifications.png" alt="Notifications" width="100%">

</td>
<td width="33%">

#### 💾 Backup & Restore
Explains that your financial data is backed up to a JSON file. It has a "Back up now" button, a "Last backup" card and a "Restore data" button, with a hint to choose a previously saved JSON file.

<img src="docs/screenshots/13-backup.png" alt="Backup" width="100%">

</td>
<td width="33%">

#### ❓ Help & FAQ
Five frequently asked questions: how to add a new transaction, how to view reports, how to change the language, how to back up data, and which expense categories exist. Tap a question to open its answer screen.

<img src="docs/screenshots/14-faq.png" alt="FAQ" width="100%">

</td>
</tr>

<tr>
<td width="33%">

#### ❓ FAQ Answer 1
"How to add a new transaction?" with a blue + icon and 4 numbered steps: tap + on the Dashboard or Finance tab, choose Income or Expense, enter the amount, category and date, then tap Save.

<img src="docs/screenshots/16-faq-answer-1.png" alt="FAQ Answer 1" width="100%">

</td>
<td width="33%">

#### ❓ FAQ Answer 2
"How to view reports?" with an orange chart icon and 3 numbered steps: tap Reports in the bottom bar, use the < > arrows to change the month, and tap "Detailed report" for the charts and the daily list.

<img src="docs/screenshots/17-faq-answer-2.png" alt="FAQ Answer 2" width="100%">

</td>
<td width="33%">

#### ❓ FAQ Answer 3
"How to change the language?" with a purple globe icon and a single sentence: Settings → Language → choose Khmer or English.

<img src="docs/screenshots/18-faq-answer-3.png" alt="FAQ Answer 3" width="100%">

</td>
</tr>

<tr>
<td width="33%">

#### ❓ FAQ Answer 4
"How to back up data?" with a green document icon and a single paragraph: Settings → Backup data → tap "Back up now" and save the file in Files; to restore, tap "Restore data" and choose the JSON file.

<img src="docs/screenshots/19-faq-answer-4.png" alt="FAQ Answer 4" width="100%">

</td>
<td width="33%">

#### ❓ FAQ Answer 5
"Which expense categories exist?" with a brown list icon and a single paragraph listing seeds, fertilizer, labor, tools, sales and other.

<img src="docs/screenshots/20-faq-answer-5.png" alt="FAQ Answer 5" width="100%">

</td>
<td width="33%">

#### ℹ️ About
About SmartFarm screen with a leaf icon, the name SmartFarm, version 1.0 (1) and a short description of the app.

<img src="docs/screenshots/15-about.png" alt="About" width="100%">

</td>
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
    A[Onboarding] -->|First Launch| B[Dashboard]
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
1. **First Launch**: Onboarding screen → Dashboard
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
        String repeatInterval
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
- **Onboarding** (2026): Welcome screen for first-time users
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

### 📊 Financial Management
- ✅ **Transaction Tracking**: Record income and expenses with categories
- ✅ **Multi-Currency**: Support for KHR (៛) and USD ($)
- ✅ **Month Selector**: Pick a month to update the summary cards on Dashboard and Finance (the Finance list itself shows all dates)
- ✅ **Search & Filter**: Find transactions by keyword, type, or category
- ✅ **Quick Actions**: Fast access to add income/expense from Dashboard

### 📈 Reports & Analytics
- ✅ **Profit Analysis**: Monthly/weekly profit trends with percentage changes
- ✅ **Expense Breakdown**: Category-wise spending with pie charts
- ✅ **Bar Charts**: Weekly income vs expense visualization
- ✅ **Time Period Selection**: 7 days, 30 days, 3 months, 1 year views
- ✅ **Detailed Analytics**: Donut charts, trend lines, summary cards

### ⚙️ Settings & Preferences
- ✅ **Bilingual Support**: Khmer (default) and English
- ✅ **Currency Selection**: KHR or USD display preference
- ✅ **Data Backup**: Export all transactions to JSON
- ✅ **Data Restore**: Import transactions from backup file
- ✅ **Help & FAQ**: 5 common questions, tap to open answer screen

### 🎨 User Experience
- ✅ **Onboarding**: Welcome screen for new users
- ✅ **Offline-First**: All data stored locally, no internet required
- ✅ **Localized Dates**: Khmer numerals and date formatting
- ✅ **Custom Components**: Reusable design system (FarmCard, SummaryCardView, etc.)

---

## 🛠️ Tech Stack

### Core Technologies
- **SwiftUI**: Declarative UI framework (iOS 14+)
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
- **iOS Simulator**: iOS 15.2+ recommended, or physical device running iOS 14.0+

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
   - Select an iOS 15.2+ simulator or connected device

4. **Build and run:**
   - Press `⌘R` or click the Play button
   - App will launch with onboarding screen (first time only)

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
- **iOS 14.0 Minimum**: Must support Xcode 13 with iOS 14 deployment target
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
