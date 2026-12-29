🇬🇧 English: [README.en.md](README.en.md)

---

# SmartFarm

**កម្មវិធីគ្រប់គ្រងហិរញ្ញវត្ថុកសិកម្ម សម្រាប់កសិករខ្នាតតូចកម្ពុជា**

> កម្មវិធីគ្រប់គ្រងហិរញ្ញវត្ថុ offline-first សម្រាប់កសិករខ្នាតតូចនៅកម្ពុជា សាងសង់ដោយ SwiftUI និង CoreData។ តាមដានចំណូល ចំណាយ និងវិភាគប្រាក់ចំណេញកសិដ្ឋានជាភាសាខ្មែរ ឬ អង់គ្លេស។ គាំទ្ររូបិយប័ណ្ណ KHR (៛) និង USD ($) ជាមួយការរក្សាទុកទិន្នន័យក្នុងឧបករណ៍។

---

## 📖 អំពី​កម្មវិធី

**SmartFarm** គឺជាកម្មវិធីគ្រប់គ្រងហិរញ្ញវត្ថុកសិដ្ឋាន ដែលរចនាឡើងជាពិសេសសម្រាប់កសិករខ្នាតតូច នៅកម្ពុជា។ កម្មវិធីនេះជួយអ្នកតាមដានចំណូល ចំណាយ និងវិភាគប្រាក់ចំណេញកសិដ្ឋានរបស់អ្នកបានយ៉ាងងាយស្រួល។

**ចំណុចពិសេស:**
- 🌾 **តាមដានហិរញ្ញវត្ថុ** — កត់ត្រាចំណូល និងចំណាយរបស់កសិដ្ឋានបានទាន់ពេលវេលា
- 📊 **របាយការណ៍លម្អិត** — ក្រាហ្វិក និងការវិភាគប្រាក់ចំណេញប្រចាំខែ ប្រចាំសប្តាហ៍
- 💾 **បម្រុងទុក & ស្តារទិន្នន័យ** — នាំចេញជា JSON និងស្តារទិន្នន័យពេលត្រូវការ
- 🌐 **ភាសាទ្វេ** — ខ្មែរ (លំនាំដើម) និង English
- 💰 **រូបិយប័ណ្ណពីរ** — រៀល (KHR) និង ដុល្លារ (USD)
- 📴 **ធ្វើការ Offline** — ទិន្នន័យរក្សាទុកក្នុងឧបករណ៍ មិនត្រូវការអ៊ីនធឺណិត

---

## 🖼️ រូបភាពអេក្រង់កម្មវិធី

<table width="100%">
<tr>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/01-onboarding.png" alt="Onboarding" width="240"><br>
<b>ស្វាគមន៍ · ទំព័រស្វាគមន៍</b><br>
អេក្រង់ស្វាគមន៍៖ តាមដានចំណូល គ្រប់គ្រងចំណាយ និងវិភាគប្រាក់ចំណេញកសិដ្ឋាន។
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/02-dashboard.png" alt="Dashboard" width="240"><br>
<b>ទំព័រដើម · សង្ខេប</b><br>
ខែវិច្ឆិកា ២០២៦៖ ចំណូល 4,570,000៛ ចំណាយ 2,600,000៛ ចំណេញ +1,970,000៛។
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/21-dashboard-expense-by-category.png" alt="Expense by Category" width="240"><br>
<b>ទំព័រដើម · ចំណាយតាមប្រភេទ</b><br>
រមូរចុះក្រោម៖ ក្រាហ្វិក pie និងបញ្ជីប្រភេទជាមួយភាគរយ និងចំនួនទឹកប្រាក់។
</td>
</tr>
<tr>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/03-finance-list.png" alt="Finance List" width="240"><br>
<b>ហិរញ្ញវត្ថុ · បញ្ជី</b><br>
ផ្ទាំង ទាំងអស់ / ចំណូល / ចំណាយ ការស្វែងរក និងកាតសង្ខេប។ បញ្ជីដាក់ជាក្រុមតាមកាលបរិច្ឆេទ។
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/22-finance-income-filter.png" alt="Finance income filter" width="240"><br>
<b>ហិរញ្ញវត្ថុ · ច្រោះចំណូល</b><br>
ផ្ទាំងចំណូល៖ បង្ហាញតែធាតុចំណូល ជាពណ៌បៃតងជាមួយសញ្ញា +។
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/23-finance-expense-filter.png" alt="Finance expense filter" width="240"><br>
<b>ហិរញ្ញវត្ថុ · ច្រោះចំណាយ</b><br>
ផ្ទាំងចំណាយ៖ បង្ហាញតែធាតុចំណាយ ជាពណ៌ក្រហមជាមួយសញ្ញា −។
</td>
</tr>
<tr>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/04-finance-month-picker.png" alt="Month Picker" width="240"><br>
<b>ហិរញ្ញវត្ថុ · ជ្រើសរើសខែ</b><br>
ឆ្នាំ 2026 ជាមួយខែទាំងដប់ពីរ (ជ្រើសខែវិច្ឆិកា)។ ចំណុចបញ្ជាក់ថាមានប្រតិបត្តិការ។
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/05-finance-month-result.png" alt="Monthly Result" width="240"><br>
<b>ហិរញ្ញវត្ថុ · លទ្ធផលប្រចាំខែ</b><br>
ខែវិច្ឆិកា ២០២៦៖ ចំណូល 4,570,000៛ ចំណាយ 2,600,000៛ ចំណេញ 1,970,000៛។
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/06-add-transaction.png" alt="Add Transaction" width="240"><br>
<b>ហិរញ្ញវត្ថុ · បញ្ចូលប្រតិបត្តិការ</b><br>
ប៊ូតុងប្តូរ ចំណូល / ចំណាយ ប្រភេទ ចំនួនទឹកប្រាក់ 700000 (៛) កាលបរិច្ឆេទ ម្តងទៀត វាលចំណាំ និងរក្សាទុក។
</td>
</tr>
<tr>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/07-reports.png" alt="Reports overview" width="240"><br>
<b>របាយការណ៍ · ទិដ្ឋភាពទូទៅ</b><br>
ចំណេញសុទ្ធ 1,970,000៛ (43%) ក្រាហ្វិកប្រចាំសប្តាហ៍ជាមួយបន្ទាត់ចំណេញ និងប៊ូតុង "របាយការណ៍លម្អិត"។
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/25-reports-income-expense.png" alt="Reports income and expense" width="240"><br>
<b>របាយការណ៍ · ចំណូល/ចំណាយ</b><br>
កាតចំណូល 4,570,000៛ និងចំណាយ 2,600,000៛ ជាមួយក្រាហ្វិកកំណាត់ប្រចាំសប្តាហ៍។
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/26-reports-categories.png" alt="Reports categories" width="240"><br>
<b>របាយការណ៍ · ជំពូក</b><br>
ក្រាហ្វិក donut ចំណាយ និងបញ្ជីប្រភេទជាមួយភាគរយ និងចំនួនទឹកប្រាក់។
</td>
</tr>
<tr>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/08-detailed-report.png" alt="Detailed Report" width="240"><br>
<b>របាយការណ៍ · របាយការណ៍លម្អិត</b><br>
30 ថ្ងៃចុងក្រោយ៖ ចំណូល 2,600,000៛ ចំណាយ 550,000៛ ចំណេញ 2,050,000៛។
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/10-settings.png" alt="Settings" width="240"><br>
<b>ការកំណត់ · ទំព័រមេ</b><br>
កាតប្រវត្តិរូបកសិដ្ឋាន និងក្រុមបី៖ ទូទៅ ទិន្នន័យ និងជំនួយ។
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/11-language.png" alt="Language" width="240"><br>
<b>ការកំណត់ · ភាសា</b><br>
ខ្មែរ (ខ្មែរ) ត្រូវបានជ្រើសដោយសញ្ញាធីក និង English។
</td>
</tr>
<tr>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/12-currency.png" alt="Currency" width="240"><br>
<b>ការកំណត់ · រូបិយប័ណ្ណ</b><br>
រៀល (KHR) ត្រូវបានជ្រើស ដុល្លារ (USD) នៅខាងក្រោម។ អត្រាប្តូរប្រាក់ 4100 ជាមួយប៊ូតុងរក្សាទុក។
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/27-notifications.png" alt="Notifications" width="240"><br>
<b>ការកំណត់ · ការជូនដំណឹង</b><br>
កុងតាក់ទាំងបីបើកទាំងអស់៖ ជូនដំណឹងប្រចាំថ្ងៃ របាយការណ៍ប្រចាំសប្តាហ៍ ការរំលឹកប្រតិបត្តិការ។
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/13-backup.png" alt="Backup" width="240"><br>
<b>ការកំណត់ · បម្រុងទុក និងស្តារ</b><br>
បម្រុងទុកទៅឯកសារ JSON៖ "បម្រុងទុកឥឡូវនេះ" "ការបម្រុងទុកចុងក្រោយ" និង "ស្តារទិន្នន័យ"។
</td>
</tr>
<tr>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/14-faq.png" alt="FAQ" width="240"><br>
<b>ការកំណត់ · ជំនួយ និងសំណួរញឹកញាប់</b><br>
សំណួរញឹកញាប់ប្រាំ។ ចុចសំណួរដើម្បីបើកអេក្រង់ចម្លើយ។
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/16-faq-answer-1.png" alt="FAQ Answer 1" width="240"><br>
<b>ការកំណត់ · ចម្លើយ FAQ ទី ១</b><br>
"របៀបបន្ថែមប្រតិបត្តិការថ្មី?" រូបតំណាង + ពណ៌ខៀវ ជំហានមានលេខ 4។
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/17-faq-answer-2.png" alt="FAQ Answer 2" width="240"><br>
<b>ការកំណត់ · ចម្លើយ FAQ ទី ២</b><br>
"របៀបមើលរបាយការណ៍?" រូបតំណាងក្រាហ្វិកពណ៌ទឹកក្រូច ជំហានមានលេខ 3។
</td>
</tr>
<tr>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/18-faq-answer-3.png" alt="FAQ Answer 3" width="240"><br>
<b>ការកំណត់ · ចម្លើយ FAQ ទី ៣</b><br>
"របៀបប្តូរភាសា?" រូបតំណាងពិភពលោកពណ៌ស្វាយ និងប្រយោគតែមួយ។
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/19-faq-answer-4.png" alt="FAQ Answer 4" width="240"><br>
<b>ការកំណត់ · ចម្លើយ FAQ ទី ៤</b><br>
"របៀបបម្រុងទុកទិន្នន័យ?" រូបតំណាងឯកសារពណ៌បៃតង និងកថាខណ្ឌតែមួយ។
</td>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/20-faq-answer-5.png" alt="FAQ Answer 5" width="240"><br>
<b>ការកំណត់ · ចម្លើយ FAQ ទី ៥</b><br>
"ប្រភេទចំណាយមានអ្វីខ្លះ?" រូបតំណាងបញ្ជីពណ៌ត្នោត និងកថាខណ្ឌតែមួយ។
</td>
</tr>
<tr>
<td width="33%" align="center" valign="top">
<img src="docs/screenshots/15-about.png" alt="About" width="240"><br>
<b>ការកំណត់ · អំពីកម្មវិធី</b><br>
រូបតំណាងស្លឹកឈើ SmartFarm កំណែ 1.0 (1) និងការពិពណ៌នាខ្លី។
</td>
<td width="33%"></td>
<td width="33%"></td>
</tr>
</table>

---

## 🏗️ ស្ថាបត្យកម្ម

SmartFarm អនុវត្តតាមគំរូ **MVVM + Repository + Coordinator** ជាមួយការបំបែកភារកិច្ចយ៉ាងតឹងរឹង៖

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

**គោលការណ៍សំខាន់៖**
- **Views** មិនដែល import CoreData ទេ គ្រាន់តែបង្ហាញ domain models (`Transaction`, `FarmActivity`, `Reminder`)
- **ViewModels** ពឹងផ្អែកលើ repository **protocols** អនុញ្ញាតឱ្យធ្វើតេស្ត unit testing ជាមួយ mocks
- **Repositories** គឺជាប្រភពទិន្នន័យតែមួយគត់សម្រាប់ការផ្គូផ្គង Entity ↔ Domain struct
- **AppEnvironment** ផ្តល់ dependency injection សម្រាប់ ViewModels និង Repositories ទាំងអស់
- **Coordinator** (FinanceCoordinator) គ្រប់គ្រងការរុករកផ្ទាំង និងការបញ្ជូនទៅទិដ្ឋភាពលម្អិត

---

## 🧭 ចលនាការរុករក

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

**ចលនាអ្នកប្រើប្រាស់៖**
1. **ការចាប់ផ្តើមដំបូង**៖ អេក្រង់ស្វាគមន៍ → ទំព័រដើម
2. **ការរុករកមុខ**៖ ផ្ទាំង 4 (ទំព័រដើម ហិរញ្ញវត្ថុ របាយការណ៍ ការកំណត់)
3. **ហិរញ្ញវត្ថុ**៖ រកមើលប្រតិបត្តិការ ជ្រើសខែសម្រាប់កាតសង្ខេប ឬបើកលទ្ធផលប្រចាំខែ បន្ថែម/កែប្រែធាតុ
4. **របាយការណ៍**៖ មើលក្រាហ្វិក ការវិភាគលម្អិត
5. **ការកំណត់**៖ កំណត់រចនាសម្ព័ន្ធភាសា រូបិយប័ណ្ណ បម្រុងទុក/ស្តារទិន្នន័យ

---

## 💾 ចលនាទិន្នន័យ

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

**ជំហានចលនា៖**
1. អ្នកប្រើប្រាស់ធ្វើអន្តរកម្មជាមួយ **SwiftUI View**
2. View ហៅវិធីសាស្ត្រ **ViewModel**
3. ViewModel ប្រើ **Repository Protocol**
4. Repository អនុវត្តប្រតិបត្តិការ **CoreData**
5. Entities ត្រូវបានផ្គូផ្គងទៅ **Domain Models**
6. ViewModel បោះពុម្ពផ្សាយការធ្វើបច្ចុប្បន្នភាពតាមរយៈ **@Published**
7. View បង្ហាញឡើងវិញដោយស្វ័យប្រវត្តិ

---

## 🗄️ គំរូ CoreData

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
- **TransactionEntity**៖ កំណត់ត្រាចំណូល/ចំណាយជាមួយចំនួនទឹកប្រាក់ ប្រភេទ រូបិយប័ណ្ណ
- **FarmActivityEntity**៖ ភារកិច្ចកសិដ្ឋានជាមួយស្ថានភាពបញ្ចប់
- **ReminderEntity**៖ ការរំឭកដែលបានកំណត់ពេលជាមួយចន្លោះពេលម្តងទៀត

**ការរក្សាទុក៖**
- ហាងជាអចិន្ត្រៃយ៍៖ `SmartFarm.xcdatamodeld`
- Context៖ `NSManagedObjectContext` តែមួយគត់គ្រប់គ្រងដោយ `PersistenceController`
- ការរក្សាទុកទាំងអស់ត្រូវបានការពារដោយ `hasChanges` guard

---

## 📅 ពេលវេលាអភិវឌ្ឍន៍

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

**ចំណុចសំខាន់៖**
- **ការរៀបចំដំបូង** (2024)៖ ឯកសារស្ថាបត្យកម្ម លក្ខណៈបច្ចេកទេសម៉ូឌុល ប្រព័ន្ធរចនា
- **ទំព័រដើម** (2024)៖ អេក្រង់មុខជាមួយកាតសង្ខេប និងសកម្មភាពរហ័ស
- **ហិរញ្ញវត្ថុ** (2025)៖ បញ្ជីប្រតិបត្តិការ ទម្រង់បន្ថែម/កែប្រែ ការជ្រើសរើសខែសម្រាប់កាតសង្ខេប
- **របាយការណ៍** (2025)៖ ក្រាហ្វិក ការវិភាគ ការរុករកតាមខែ
- **ការកំណត់** (2025)៖ ចំណូលចិត្ត បម្រុងទុក/ស្តារ សំណួរញឹកញាប់ អំពី
- **ទំព័រស្វាគមន៍** (2026)៖ អេក្រង់ស្វាគមន៍សម្រាប់អ្នកប្រើប្រាស់ថ្មី
- **ការកែលម្អហិរញ្ញវត្ថុ** (2026)៖ ផ្ទាំងជ្រើសរើសខែ ទិដ្ឋភាពលទ្ធផលប្រចាំខែ

**Commits ថ្មីៗ៖**
```
ba25d40 Finance: add calendar button with month picker sheet
fa825b4 Settings redesign with sub-screens, FAQ, backup/restore
f7f4b4c Redesign Finance screen: green scrolling banner, search
b330fc2 Add month navigation to Reports screen
a20e31d Improve DetailedReportView: thinner bar chart
```

---

## ✨ មុខងារ

### 📊 ការគ្រប់គ្រងហិរញ្ញវត្ថុ
- ✅ **តាមដានប្រតិបត្តិការ**៖ កត់ត្រាចំណូល និងចំណាយជាមួយប្រភេទ
- ✅ **រូបិយប័ណ្ណច្រើន**៖ គាំទ្រ KHR (៛) និង USD ($)
- ✅ **ការជ្រើសរើសខែ**៖ ជ្រើសខែដើម្បីធ្វើបច្ចុប្បន្នភាពកាតសង្ខេបនៅទំព័រដើម និងហិរញ្ញវត្ថុ (បញ្ជីហិរញ្ញវត្ថុផ្ទាល់បង្ហាញគ្រប់កាលបរិច្ឆេទ)
- ✅ **ស្វែងរក និងច្រោះ**៖ ស្វែងរកប្រតិបត្តិការតាមពាក្យគន្លឹះ ប្រភេទ ឬចំណាត់ថ្នាក់
- ✅ **សកម្មភាពរហ័ស**៖ ការចូលប្រើរហ័សដើម្បីបន្ថែមចំណូល/ចំណាយពីទំព័រដើម

### 📈 របាយការណ៍ និងការវិភាគ
- ✅ **ការវិភាគចំណេញ**៖ និន្នាការចំណេញប្រចាំខែ/សប្តាហ៍ជាមួយភាគរយផ្លាស់ប្តូរ
- ✅ **ការបែងចែកចំណាយ**៖ ការចំណាយតាមប្រភេទជាមួយក្រាហ្វិក pie
- ✅ **ក្រាហ្វិកប្រាំង**៖ ការបង្ហាញចំណូលទល់នឹងចំណាយតាមសប្តាហ៍
- ✅ **ការជ្រើសរើសពេលវេលា**៖ ទិដ្ឋភាព 7 ថ្ងៃ 30 ថ្ងៃ 3 ខែ 1 ឆ្នាំ
- ✅ **ការវិភាគលម្អិត**៖ ក្រាហ្វិក donut បន្ទាត់និន្នាការ កាតសង្ខេប

### ⚙️ ការកំណត់ និងចំណូលចិត្ត
- ✅ **ការគាំទ្រភាសាទ្វេ**៖ ខ្មែរ (លំនាំដើម) និង អង់គ្លេស
- ✅ **ការជ្រើសរើសរូបិយប័ណ្ណ**៖ ចំណូលចិត្តបង្ហាញ KHR ឬ USD
- ✅ **ការបម្រុងទុកទិន្នន័យ**៖ នាំចេញប្រតិបត្តិការទាំងអស់ទៅ JSON
- ✅ **ការស្តារទិន្នន័យ**៖ នាំចូលប្រតិបត្តិការពីឯកសារបម្រុងទុក
- ✅ **ជំនួយ និងសំណួរញឹកញាប់**៖ សំណួរទូទៅ 5 ចំណុច ចុចដើម្បីបើកអេក្រង់ចម្លើយ

### 🎨 បទពិសោធន៍អ្នកប្រើប្រាស់
- ✅ **ទំព័រស្វាគមន៍**៖ អេក្រង់ស្វាគមន៍សម្រាប់អ្នកប្រើប្រាស់ថ្មី
- ✅ **Offline-First**៖ ទិន្នន័យទាំងអស់រក្សាទុកក្នុងឧបករណ៍ មិនត្រូវការអ៊ីនធឺណិត
- ✅ **កាលបរិច្ឆេទមូលដ្ឋាន**៖ លេខខ្មែរ និងទម្រង់ទ្រង់ទ្រាយកាលបរិច្ឆេទ
- ✅ **សមាសធាតុផ្ទាល់ខ្លួន**៖ ប្រព័ន្ធរចនាដែលអាចប្រើឡើងវិញបាន (FarmCard, SummaryCardView ។ល។)

---

## 🛠️ បណ្តុំបច្ចេកវិទ្យា

### បច្ចេកវិទ្យាសំខាន់
- **SwiftUI**៖ ក្របខ័ណ្ឌ UI declarative (iOS 14+)
- **CoreData**៖ ស្រទាប់ persistence មូលដ្ឋាន
- **Combine**៖ ការសរសេរកម្មវិធី reactive (@Published, ObservableObject)
- **Swift 5.0**៖ ភាសាសរសេរកម្មវិធីសំខាន់
- **Xcode 13.x**៖ បរិស្ថានអភិវឌ្ឍន៍ (objectVersion 55)

### គំរូស្ថាបត្យកម្ម
- **MVVM**៖ ការបំបែក Model-View-ViewModel
- **Repository Pattern**៖ ស្រទាប់ចូលប្រើទិន្នន័យផ្អែកលើ protocol
- **Coordinator Pattern**៖ ការរុករក និងការបញ្ជូន (FinanceCoordinator)
- **Dependency Injection**៖ AppEnvironment ផ្តល់ ViewModels និង Repositories
- **Domain-Driven Design**៖ ការផ្គូផ្គង Entity ↔ Domain Model

### ប្រព័ន្ធរចនា
- **Theme**៖ ពណ៌ពុម្ពអក្សរ គម្លាតកណ្តាល (`Core/DesignSystem/Theme.swift`)
- **Components**៖ ធាតុ UI ដែលអាចប្រើឡើងវិញបាន (FarmCard, PrimaryButton, SectionHeader)
- **Localization**៖ LocalizationManager ជាមួយ helper `L("key")`
- **Utilities**៖ CurrencyFormatter, LocalizedDate, NotificationService

### ឧបករណ៍អភិវឌ្ឍន៍
- **xcodeproj gem**៖ ការរៀបចំគម្រោង Xcode តាមកម្មវិធី
- **Bundler**៖ ការគ្រប់គ្រង dependency Ruby
- **Git**៖ ការគ្រប់គ្រងកំណែជាមួយសាខាមុខងារ

---

## 📁 រចនាសម្ព័ន្ធគម្រោង

```
SmartFarm/
├── App/
│   ├── SmartFarmApp.swift          # ចំណុចចូលកម្មវិធី
│   ├── AppEnvironment.swift        # ធុងផ្ទុក DI
│   └── AppSettings.swift           # ចំណូលចិត្តអ្នកប្រើប្រាស់
│
├── Core/
│   ├── Repositories/               # ស្រទាប់ចូលប្រើទិន្នន័យ
│   │   ├── TransactionRepository.swift
│   │   ├── FarmActivityRepository.swift
│   │   └── ReminderRepository.swift
│   ├── DesignSystem/
│   │   ├── Theme.swift            # ពណ៌ ពុម្ពអក្សរ គម្លាត
│   │   └── Components/            # សមាសធាតុ UI ដែលអាចប្រើឡើងវិញបាន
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
│   └── OnboardingView.swift       # អេក្រង់ស្វាគមន៍
│
├── Dashboard/
│   ├── Models/
│   ├── ViewModels/
│   │   └── DashboardViewModel.swift
│   └── Views/
│       ├── MainTabView.swift      # ការរុករកផ្ទាំង 4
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
│   └── Localizable.strings        # ការបកប្រែអង់គ្លេស
├── km.lproj/
│   └── Localizable.strings        # ការបកប្រែខ្មែរ
│
├── Persistence.swift              # PersistenceController
├── SmartFarm.xcdatamodeld/        # គំរូ CoreData
│
└── docs/
    ├── screenshots/               # រូបភាពអេក្រង់កម្មវិធី (PNG)
    ├── 00-architecture.md         # លក្ខណៈបច្ចេកទេសស្ថាបត្យកម្ម
    ├── 01-finance.md              # លក្ខណៈបច្ចេកទេសម៉ូឌុលហិរញ្ញវត្ថុ
    ├── 02-splash.md               # លក្ខណៈបច្ចេកទេស Splash
    ├── 07-reports.md              # លក្ខណៈបច្ចេកទេសរបាយការណ៍
    ├── 08-settings.md             # លក្ខណៈបច្ចេកទេសការកំណត់
    ├── 09-localization.md         # លក្ខណៈបច្ចេកទេស i18n
    ├── index.html                 # មើលរចនាជាមុន
    └── question.html              # ការស្ទង់មតិអ្នកប្រើប្រាស់
```

---

## 🚀 របៀបដំណើរការ

### តម្រូវការជាមុន
- **macOS**៖ Big Sur 11.0 ឬថ្មីជាងនេះ
- **Xcode**៖ 13.x (មកជាមួយ iOS 15 SDK)
- **iOS Deployment Target**៖ 14.0 (កំណែ iOS ទាបបំផុតដែលគាំទ្រ)
- **iOS Simulator**៖ iOS 15.2+ ណែនាំ ឬឧបករណ៍ពិតប្រាកដដែលដំណើរការ iOS 14.0+

### ជំហាន

1. **Clone repository:**
   ```bash
   git clone https://github.com/Davy17601/smartfarm.git
   cd smartfarm
   ```

2. **បើកក្នុង Xcode:**
   ```bash
   open SmartFarm.xcodeproj
   ```

3. **ជ្រើសរើសគោលដៅ:**
   - ជ្រើសរើស scheme `SmartFarm`
   - ជ្រើសរើស simulator iOS 15.2+ ឬឧបករណ៍ដែលបានភ្ជាប់

4. **Build និងដំណើរការ:**
   - ចុច `⌘R` ឬចុចប៊ូតុង Play
   - កម្មវិធីនឹងចាប់ផ្តើមជាមួយអេក្រង់ស្វាគមន៍ (លើកដំបូងតែប៉ុណ្ណោះ)

### ការបន្ថែមឯកសារ Swift ថ្មី

ឯកសារ `.swift` ថ្មីត្រូវតែត្រូវបានចុះឈ្មោះក្នុងគម្រោង Xcode៖

```bash
# ដំឡើង xcodeproj gem (មួយដង)
bundle install

# បន្ថែមឯកសារថ្មីទៅគម្រោង
bundle exec ruby -e "require 'xcodeproj'; \
  proj = Xcodeproj::Project.open('SmartFarm.xcodeproj'); \
  ref = proj.main_group.find_subpath('SmartFarm/Finance/Views', true).new_file('NewView.swift'); \
  proj.targets.first.add_file_references([ref]); proj.save"
```

### Build តាមបន្ទាត់ពាក្យបញ្ជា

```bash
xcodebuild -project SmartFarm.xcodeproj \
  -scheme SmartFarm \
  -destination 'platform=iOS Simulator,name=iPhone 12 Pro Max,OS=15.2' \
  build
```

---

## ⚠️ កំណត់

### កំហិតបច្ចុប្បន្ន
- **iOS 14.0 ទាបបំផុត**៖ ត្រូវគាំទ្រ Xcode 13 ជាមួយ iOS 14 deployment target
- **គ្មាន Swift Charts**៖ ក្របខ័ណ្ឌ iOS 16+ មិនមាន ប្រើក្រាហ្វិក GeometryReader ផ្ទាល់ខ្លួន
- **គ្មាន `.searchable()`**៖ modifier iOS 15+ មិនមាន ប្រើការស្វែងរក TextField ផ្ទាល់ខ្លួន
- **ទិន្នន័យមូលដ្ឋានតែប៉ុណ្ណោះ**៖ ទិន្នន័យទាំងអស់រក្សាទុកក្នុង CoreData គ្មានការធ្វើសមកាលកម្ម cloud ឬការបម្រុងទុកពីចម្ងាយ
- **សំណួរញឹកញាប់ថេរ**៖ សំណួរ 5 ត្រូវបាន hardcoded ក្នុង localization strings មិនមែន UI ដែលអាចពង្រីកបាន
- **អ្នកប្រើប្រាស់តែមួយ**៖ គ្មានការគាំទ្រអ្នកប្រើប្រាស់ច្រើន ឬគណនីអ្នកប្រើប្រាស់
- **គ្មានការនាំចេញទៅ CSV/PDF**៖ មុខងារបម្រុងទុកនាំចេញ JSON តែប៉ុណ្ណោះ
- **អត្រាប្តូរប្រាក់ដោយដៃ**៖ ចំនួនទឹកប្រាក់ត្រូវបានបម្លែងរវាង KHR និង USD តាមអត្រាដែលអ្នកបញ្ចូលខ្លួនឯងក្នុងការកំណត់ (លំនាំដើម 4100៛ ក្នុង $1) គ្មានអត្រាផ្ទាល់ពីអ៊ីនធឺណិតទេ

### ការសម្រេចចិត្តរចនា
- **Offline-First**៖ ការរចនាចេតនាសម្រាប់កសិករដែលមានអ៊ីនធឺណិតមានកំណត់
- **ប្រភេទវាយជាអក្សរ**៖ ប្រភេទត្រូវបានវាយជាអក្សរដោយសេរីពេលបន្ថែមប្រតិបត្តិការ គ្មានបញ្ជី ឬកម្មវិធីកែសម្រួលប្រភេទទេ
- **ទិដ្ឋភាពប្រចាំខែ**៖ បានធ្វើឱ្យប្រសើរសម្រាប់វដ្តកសិដ្ឋានប្រចាំខែជាជាងការតាមដានប្រចាំថ្ងៃ
- **ភាសាទ្វេតែប៉ុណ្ណោះ**៖ ខ្មែរ និងអង់គ្លេសគាំទ្រ ភាសាផ្សេងទៀតត្រូវការការបន្ថែមឯកសារ localization

### បញ្ហាដែលដឹង
- **Xcode 13 ត្រូវការ**៖ អ្នករួមចំណែកត្រូវប្រើ Xcode 13.x សម្រាប់ភាពត្រូវគ្នាដែលធានា
- **គ្មានតេស្ត**៖ test suite unit មិនទាន់ត្រូវបានអនុវត្ត (ស្ថាបត្យកម្មគាំទ្រ mock repositories)
- **ទិន្នន័យ Preview**៖ previews មួយចំនួនប្រើទិន្នន័យ placeholder ជំនួស CoreData ផ្ទាល់

---

## 👨‍💻 អ្នកនិពន្ធ

**SmartFarm v1.0**

សាងសង់ដោយ ❤️ សម្រាប់កសិករខ្នាតតូចកម្ពុជា។

**អភិវឌ្ឍដោយ:**
- **Davy** - [@Davy17601](https://github.com/Davy17601)

---

## 📄 អាជ្ញាប័ណ្ណ

គម្រោងនេះត្រូវបានផ្តល់អាជ្ញាប័ណ្ណក្រោម MIT License - សូមមើលឯកសារ [LICENSE](LICENSE) សម្រាប់ព័ត៌មានលម្អិត។

---

## 🙏 ការទទួលស្គាល់

- **កសិករកម្ពុជា**៖ សម្រាប់ការបំផុសគំនិតគម្រោងនេះ និងការផ្តល់មតិកែលម្អពិតប្រាកដ
- **សហគមន៍ SwiftUI**៖ សម្រាប់សមាសធាតុ open-source និងការអនុវត្តល្អបំផុត
- **ធនធានរចនា**៖ រូបតំណាង ពុម្ពអក្សរ និងធនធានរូបភាពពី Apple SF Symbols

---

**SmartFarm** · Small Farm, Big Future 🌾
