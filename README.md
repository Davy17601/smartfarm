# 🌾 SmartFarm — Smart Calendar for Farmers (ប្រតិទិនដាំដុះវៃឆ្លាត)

កម្មវិធី SwiftUI + CoreData សម្រាប់កសិករខ្នាតតូចនៅកម្ពុជា — កត់ត្រា និងរំលឹកសកម្មភាពកសិកម្មប្រចាំថ្ងៃ (ស្រោចទឹក, ដាក់ជី, ថែទាំ, ច្រូតកាត់, ដាំដុះ) នៅលើប្រតិទិនតែមួយ ដោយមិនចាំបាច់ភ្ជាប់អ៊ីនធឺណិត។

![Swift](https://img.shields.io/badge/Swift-5.0-F05138?logo=swift&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-iOS%2014%2B-3D8BFF?logo=swift&logoColor=white)
![Xcode](https://img.shields.io/badge/Xcode-13.x-147EFB?logo=xcode&logoColor=white)
![CoreData](https://img.shields.io/badge/Persistence-CoreData-4CAF50)
![Offline](https://img.shields.io/badge/Works-Offline-2E7D32)
![Bilingual](https://img.shields.io/badge/Language-ខ្មែរ%20%2F%20English-F5A623)

---

## 🌱 About the project

កសិករខ្នាតតូចនៅកម្ពុជាភាគច្រើនកត់ត្រាកាលវិភាគដាំដុះលើក្រដាស ឬចងចាំក្នុងក្បាល — ដែលងាយបំភ្លេច និងធ្វើឱ្យខូចទិន្នផល (ភ្លេចស្រោចទឹក, ភ្លេចដាក់ជីទាន់ពេល, ភ្លេចថ្ងៃច្រូតកាត់)។ **SmartFarm** គឺជាគម្រោងសិក្សា (thesis project) ស្ដីពី "ប្រតិទិនដាំដុះវៃឆ្លាត" ដែលដោះស្រាយបញ្ហានេះដោយ៖

- ✅ ឱ្យកសិករកត់ត្រាសកម្មភាពកសិកម្មនីមួយៗ (ប្រភេទ, កាលបរិច្ឆេទ, ម៉ោង, រូបភាព, ការពិពណ៌នា) លើប្រតិទិនមួយ
- 🔔 ផ្ញើការជូនដំណឹងដោយស្វ័យប្រវត្តិ **១ថ្ងៃមុន** និង **នៅថ្ងៃកំណត់** — ទោះបីជា app បិទក្ដី
- 📊 សង្ខេបស្ថិតិការងារដែលបានធ្វើ/ខាងមុខ ជា bar chart និង export ជា CSV/PDF
- 💾 ធានាទិន្នន័យមិនបាត់តាមរយៈ backup/restore ជា JSON
- 🌐 ប្រើភាសាខ្មែរជាលំនាំដើម (switchable ទៅ English) ដំណើរការពេញលេញ **offline**

**គោលដៅអ្នកប្រើប្រាស់**: កសិករខ្នាតតូច និងអ្នកកាន់កសិដ្ឋានគ្រួសារនៅកម្ពុជា ដែលចង់គ្រប់គ្រងកាលវិភាគដាំដុះដោយមិនចាំបាច់មានចំណេះដឹងបច្ចេកវិទ្យាខ្ពស់។

> ℹ️ កំណត់ចំណាំ៖ app នេះ build ជាមួយ **Xcode 13.x** / iOS **14.0** deployment target ដោយចេតនា (មិនប្រើ library ក្រៅ, មិនប្រើ SwiftData/Swift Charts ដែលត្រូវការ iOS ថ្មីជាង) ព្រោះគម្រោងនេះត្រូវ build នៅលើ virtual machine ចាស់។ កូដ Finance (ចំណូល/ចំណាយ) នៅតែមាននៅក្នុង codebase ប៉ុន្តែមិនបានភ្ជាប់ទៅ tab ណាមួយទេ — app បច្ចុប្បន្នផ្ដោតលើប្រតិទិន/សកម្មភាពកសិកម្មតែប៉ុណ្ណោះ។

---

## 🖼️ Screenshots

<table>
<tr>
<td valign="top" width="33%">

🌾 **ទំព័រស្វាគមន៍**

អេក្រង់ស្វាគមន៍បង្ហាញរាល់ពេលបើក app ជាមួយឈ្មោះ "SMART CALENDAR" និងប៊ូតុង "ចាប់ផ្ដើម" ដើម្បីចូលទៅកាន់ទំព័ដើម។

<img src="docs/screenshots/welcome.png" width="220">

</td>
<td valign="top" width="33%">

🏠 **ទំព័ដើម (Home)**

បង្ហាញកាលបរិច្ឆេទថ្ងៃនេះ ប៊ូតុងបន្ថែមសកម្មភាពរហ័ស ម៉ឺនុយផ្លូវកាត់ និងកាលវិភាគខាងមុខ ៧ថ្ងៃ។

<img src="docs/screenshots/home.png" width="220">

</td>
<td valign="top" width="33%">

📅 **ប្រតិទិនប្រចាំខែ**

ក្រឡាចត្រង្គនៃគ្រប់ថ្ងៃក្នុងខែ ជាមួយចំណុចពណ៌តូចៗក្រោមលេខថ្ងៃ បង្ហាញប្រភេទសកម្មភាពដែលបានកំណត់។

<img src="docs/screenshots/calendar-month-view.png" width="220">

</td>
</tr>
<tr>
<td valign="top" width="33%">

📆 **ព័ត៌មានលម្អិតប្រចាំថ្ងៃ**

ចុចថ្ងៃណាមួយលើប្រតិទិន ដើម្បីមើល/កែសម្រួលសកម្មភាព និងការរំលឹកដែលកំណត់នៅថ្ងៃនោះ — ជួរនីមួយៗមានស្លាកស្ថានភាព ("នៅថ្ងៃនេះ"/"នៅពេលក្រោយ") បង្ហាញជាមួយគ្នាមួយជួរដេកច្បាស់លាស់។

<img src="docs/screenshots/calendar-day-detail.png" width="220">

</td>
<td valign="top" width="33%">

💧 **បន្ថែមសកម្មភាព — ស្រោចទឹក**

ទម្រង់បញ្ចូលសកម្មភាពថ្មី (លំនាំដើមជាប្រភេទ "ស្រោចទឹក")៖ រូបភាព, ប្រភេទ, កាលបរិច្ឆេទ/ម៉ោង, ឈ្មោះដំណាំ និងការពិពណ៌នា។

<img src="docs/screenshots/home-add-activity.png" width="220">

</td>
<td valign="top" width="33%">

🧪 **បន្ថែមសកម្មភាព — ដាក់ជី**

ទម្រង់ដូចគ្នា ប៉ុន្តែបំពេញជាមុនជាប្រភេទ "ដាក់ជី" តាមរយៈ chip រហ័សនៅទំព័ដើម — រូបតំណាង និងពណ៌ប្ដូរតាមប្រភេទ។

<img src="docs/screenshots/home-quickchip-fertilizing.png" width="220">

</td>
</tr>
<tr>
<td valign="top" width="33%">

🔔 **ការជូនដំណឹង — ខាងមុខ**

បញ្ជីសកម្មភាព/ការរំលឹកដែលមិនទាន់ដល់កំណត់ តម្រៀបតាមកាលបរិច្ឆេទ ជិតបំផុតមុន។

<img src="docs/screenshots/notifications.png" width="220">

</td>
<td valign="top" width="33%">

⏰ **ការជូនដំណឹង — ហួសកំណត់**

ការងារដែលហួសកាលកំណត់ ជាមួយស្លាកព័ណ៌ក្រហមបង្ហាញចំនួនថ្ងៃហួស ដើម្បីជំរុញឱ្យកសិករធ្វើឱ្យបានឆាប់។

<img src="docs/screenshots/calendar-notifications-overdue.png" width="220">

</td>
<td valign="top" width="33%">

✅ **ការជូនដំណឹង — បានធ្វើរួច**

បញ្ជីការងារដែលបានសម្រេចរួច បង្ហាញជាអក្សរគូសបន្ទាត់ និងសញ្ញាឆេកពណ៌បៃតង។

<img src="docs/screenshots/calendar-notifications-done.png" width="220">

</td>
</tr>
<tr>
<td valign="top" width="33%">

⚙️ **ការកំណត់ (Settings)**

ភាសា, ថ្ងៃចាប់ផ្ដើមសប្ដាហ៍, របាយការណ៍, បម្រុងទុក/ស្ដារ និងព័ត៌មានកំណែ app។

<img src="docs/screenshots/calendar-settings.png" width="220">

</td>
<td valign="top" width="33%">

🌐 **ជ្រើសរើសភាសា**

ប្ដូររវាងភាសាខ្មែរ (លំនាំដើម) និងអង់គ្លេស — UI ទាំងមូលប្ដូរភ្លាមៗដោយមិនចាំបាច់ចាប់ផ្ដើម app ឡើងវិញ។

<img src="docs/screenshots/calendar-settings-language.png" width="220">

</td>
<td valign="top" width="33%">

🗓️ **ថ្ងៃចាប់ផ្ដើមសប្ដាហ៍**

ជ្រើសរើសថ្ងៃណាមួយក្នុង៧ថ្ងៃនៃសប្ដាហ៍ (ចន្ទ ដល់ អាទិត្យ) ជាជួរឈរដំបូងនៃក្រឡាចត្រង្គប្រតិទិន។

<img src="docs/screenshots/calendar-settings-week-start.png" width="220">

</td>
</tr>
<tr>
<td valign="top" width="33%">

📊 **របាយការណ៍ (Reports)**

ក្រាហ្វសកម្មភាព ៦ខែចុងក្រោយ ការបែងចែកតាមប្រភេទ និងសង្ខេបចំនួនការងារដែលបានធ្វើ/ខាងមុខ — export ជា CSV/PDF។

<img src="docs/screenshots/calendar-settings-reports.png" width="220">

</td>
<td valign="top" width="33%">

💾 **បម្រុងទុក & ស្ដារ (Backup)**

នាំចេញទិន្នន័យទាំងអស់ជាឯកសារ JSON មួយ ឬស្ដារពីឯកសារចាស់ ដើម្បីកុំឱ្យបាត់ទិន្នន័យពេលប្ដូរទូរស័ព្ទ។

<img src="docs/screenshots/calendar-settings-backup.png" width="220">

</td>
<td valign="top" width="33%">

</td>
</tr>
</table>

---

## ✨ Features

### 🏠 Home (ទំព័ដើម)
- ក្បាលទំព័របង្ហាញការស្វាគមន៍ និងកណ្ដឹងជូនដំណឹងជាមួយស្លាកលេខរាប់ការងារហួសកំណត់
- កាតបង្ហាញកាលបរិច្ឆេទថ្ងៃនេះ — ចុចដើម្បីទៅកាន់ tab ប្រតិទិនភ្លាមៗ
- កាតបន្ថែមសកម្មភាពរហ័ស + chip សម្រាប់ប្រភេទដែលប្រើញឹកញាប់បំផុត (ស្រោចទឹក, ដាក់ជី, ច្រូតកាត់, បាញ់ថ្នាំ)
- ម៉ឺនុយផ្លូវកាត់ 2×2៖ បញ្ចូលដំណាំ, ការជូនដំណឹង, ស្ថិតិ (Reports), ការកំណត់
- បញ្ជីកាលវិភាគខាងមុខ ៧ថ្ងៃ (សកម្មភាព + ការរំលឹករួមគ្នា) ជាមួយស្លាក "ថ្ងៃនេះ/ស្អែក/N ថ្ងៃទៀត"

### 📅 Calendar (ប្រតិទិន)
- ក្រឡាចត្រង្គប្រចាំខែផ្ទាល់ខ្លួន (មិនមែន system `DatePicker`) បង្ហាញរហូតដល់ ៣ ចំណុចពណ៌ក្នុងមួយថ្ងៃ តាមប្រភេទសកម្មភាព
- ចុចថ្ងៃណាមួយដើម្បីជ្រើសរើស — ថ្ងៃខែមុន/ខែក្រោយ ចុចបានផងដែរ ហើយលោតទៅខែនោះ
- កាតបង្ហាញសកម្មភាព/ការរំលឹកនៃថ្ងៃដែលបានជ្រើសរើស ហើយកែសម្រួលបានភ្លាមៗ
- ប៊ូតុង "+" បើក action sheet ឱ្យជ្រើសរើស "បន្ថែមសកម្មភាព" ឬ "បន្ថែមការរំលឹក"
- កាតសកម្មភាពថ្ងៃដែលបានជ្រើសរើស មានប៊ូតុង "បន្ថែមសកម្មភាព" ដាច់ដោយឡែក ដើម្បីបន្ថែមសកម្មភាពថ្មីកំណត់កាលបរិច្ឆេទជាថ្ងៃនោះភ្លាមៗ (មិនចាំបាច់កំណត់កាលបរិច្ឆេទដោយដៃ)
- បញ្ជីកាលវិភាគ ៧ថ្ងៃខាងមុខ + ប៊ូតុង "មើលកាលវិភាគពេញ" ទៅទំព័របញ្ជីពេញលេញ

### ➕ Add/Edit Activity & Reminder
- ៥ ប្រភេទសកម្មភាព៖ ស្រោចទឹក, ដាក់ជី, ថែទាំ, ច្រូតកាត់, ដាំដុះ — នីមួយៗមានរូបតំណាង/ពណ៌ផ្ទាល់ខ្លួន
- កំណត់កាលបរិច្ឆេទ + ម៉ោង, ឈ្មោះដំណាំ, ការពិពណ៌នា
- ភ្ជាប់រូបថតពីបណ្ណាល័យរូបភាព (ជាជម្រើស) ឬប្រើរូបតំណាងលំនាំដើមតាមប្រភេទ
- ប៊ូតុងកំណត់ថា "បានធ្វើរួច" (ពេលកែសម្រួល)
- ការរំលឹកអាចកំណត់ឱ្យកើតឡើងម្ដងទៀត (គ្មាន/ប្រចាំថ្ងៃ/ប្រចាំសប្ដាហ៍/ប្រចាំខែ)

### 🔔 Notifications (ការជូនដំណឹង)
- ៣ ចំណាត់ថ្នាក់៖ ខាងមុខ / ហួសកំណត់ / បានធ្វើរួច
- checkbox សម្រាប់កំណត់ថាបានធ្វើ ឬមិនទាន់ធ្វើវិញ ដោយផ្ទាល់ពីក្នុងបញ្ជី — ចុចរង្វង់លើធាតុនៅក្រុម "ខាងមុខ" ឬ "ហួសកំណត់" ឃើញសញ្ញាឆែកពណ៌បៃតងបង្ហាញភ្លាមៗ មុននឹងផ្លាស់ទៅក្រុម "បានធ្វើរួច"
- Swipe ដើម្បីលុប, ចុចដើម្បីបើកកែសម្រួល
- កំណត់ local notification ២ដង (១ថ្ងៃមុន + នៅថ្ងៃកំណត់) ដំណើរការទោះ app បិទក្ដី — ចុច notification ដើម្បីបើកសកម្មភាពនោះនៅ tab ប្រតិទិនភ្លាមៗ

### ⚙️ Settings (ការកំណត់)
- ប្ដូរភាសា (ខ្មែរ/English) — UI ទាំងមូលប្ដូរភ្លាមៗ
- ជ្រើសរើសថ្ងៃចាប់ផ្ដើមសប្ដាហ៍ណាមួយក្នុង៧ថ្ងៃ (ចន្ទ ដល់ អាទិត្យ)
- ចូលទៅកាន់ Reports និង Backup
- ទំព័រព័ត៌មាន app (About/Version)

### 📊 Reports (របាយការណ៍)
- ក្រាហ្វគ្រាប់ឈើប្រចាំខែសម្រាប់ ៦ខែចុងក្រោយ — គូរដោយ `GeometryReader` + `Rectangle` (មិនប្រើ Swift Charts ព្រោះត្រូវការ iOS 16+)
- ការបែងចែកតាមប្រភេទសកម្មភាព
- កាតសង្ខេបចំនួនសកម្មភាព/ការរំលឹកដែលបានធ្វើ និងខាងមុខ
- Export ជា CSV ឬ PDF (`PDFKit`) ហើយចែករំលែកតាម `UIActivityViewController`

### 💾 Backup (បម្រុងទុក & ស្ដារ)
- នាំចេញ transactions + សកម្មភាព + ការរំលឹកទាំងអស់ជាឯកសារ JSON តែមួយ
- ចែករំលែកឯកសារតាម share sheet (iCloud Drive, Files, ល.)
- ស្ដារពីឯកសារ JSON ចាស់ (`UIDocumentPickerViewController`) ដោយ upsert តាម id

---

## 🔄 How the app works (Full Process)

1. **បើក app** → ឃើញ **ទំព័រស្វាគមន៍** → ចុច "ចាប់ផ្ដើម"
   <br><img src="docs/screenshots/welcome.png" width="160">

2. **ចូលទំព័ដើម** — ឃើញកាលបរិច្ឆេទថ្ងៃនេះ និងកាលវិភាគខាងមុខ
   <br><img src="docs/screenshots/home.png" width="160">

3. **បើក tab ប្រតិទិន** ដើម្បីមើលគ្រប់ថ្ងៃក្នុងខែ
   <br><img src="docs/screenshots/calendar-month-view.png" width="160">

4. **ជ្រើសរើសកាលបរិច្ឆេទ** មួយ ដើម្បីមើលសកម្មភាពដែលមានស្រាប់នៅថ្ងៃនោះ
   <br><img src="docs/screenshots/calendar-day-detail.png" width="160">

5. **បន្ថែមសកម្មភាពថ្មី** — ជ្រើសប្រភេទ៖ ស្រោចទឹក / ដាក់ជី / ថែទាំ / ច្រូតកាត់ / ដាំដុះ
   <br><img src="docs/screenshots/home-add-activity.png" width="160"> <img src="docs/screenshots/home-quickchip-fertilizing.png" width="160">

6. **បំពេញព័ត៌មាន** (កាលបរិច្ឆេទ, ម៉ោង, ឈ្មោះដំណាំ, ការពិពណ៌នា) → ចុច **"រក្សាទុក"**

7. **ចំណុចពណ៌លេចឡើង** លើថ្ងៃនោះក្នុងប្រតិទិន — ដើម្បីកសិករឃើញភ្លាមៗថាមានការងារអ្វីកំណត់ថ្ងៃណា

8. **App កំណត់ការជូនដំណឹងដោយស្វ័យប្រវត្តិ** — ១ថ្ងៃមុន និងនៅថ្ងៃកំណត់ (ដំណើរការសូម្បី app បិទ)

9. **ពិនិត្យ tab ការជូនដំណឹង** — ឃើញការងារនៅក្រុម "ខាងមុខ" ឬ "ហួសកំណត់" ប្រសិនបើភ្លេច
   <br><img src="docs/screenshots/notifications.png" width="160"> <img src="docs/screenshots/calendar-notifications-overdue.png" width="160">

10. **កំណត់ថាបានធ្វើរួច** ដោយចុច checkbox — ការងារផ្លាស់ទីទៅក្រុម "បានធ្វើរួច"
    <br><img src="docs/screenshots/calendar-notifications-done.png" width="160">

11. **មើល/នាំចេញរបាយការណ៍** ពី Settings → Reports (ក្រាហ្វ, ស្ថិតិ, CSV/PDF)
    <br><img src="docs/screenshots/calendar-settings-reports.png" width="160">

12. **បម្រុងទុកទិន្នន័យ** ពី Settings → Backup ដើម្បីកុំឱ្យបាត់បង់ពេលប្ដូរឧបករណ៍
    <br><img src="docs/screenshots/calendar-settings-backup.png" width="160">

---

## 📐 Diagrams

### a) System architecture — MVVM + Repository

View → ViewModel → Repository (protocol) → CoreData, ជាមួយ service ដាច់ដោយឡែកសម្រាប់ notification និង backup។

```mermaid
flowchart TD
    subgraph Views["SwiftUI Views"]
        V1["DashboardView<br/>(ទំព័ដើម)"]
        V2["CalendarTabView<br/>(ប្រតិទិន)"]
        V3["NotificationsView"]
        V4["SettingsView"]
        V5["ReportsView"]
        V6["BackupView"]
    end

    subgraph VMs["ViewModels (ObservableObject)"]
        VM1["DashboardViewModel"]
        VM2["CalendarViewModel"]
        VM3["ReportsViewModel"]
    end

    subgraph Repos["Repositories (protocols)"]
        R1["FarmActivityRepository"]
        R2["ReminderRepository"]
        R3["TransactionRepository<br/>(មិនប្រើហើយ — Finance ត្រូវបានលាក់)"]
    end

    DB[("PersistenceController<br/>CoreData")]

    subgraph Services["Cross-cutting services"]
        S1["NotificationService<br/>UNUserNotificationCenter"]
        S2["BackupService<br/>JSON export/import"]
    end

    V1 --> VM1
    V2 --> VM2
    V3 --> VM2
    V5 --> VM3

    VM1 --> R1
    VM1 --> R2
    VM2 --> R1
    VM2 --> R2
    VM2 -->|schedule / cancel| S1
    VM3 --> R1
    VM3 --> R2

    R1 --> DB
    R2 --> DB
    R3 --> DB

    V6 --> S2
    S2 --> R1
    S2 --> R2
    S2 --> R3

    V4 -->|opens| V5
    V4 -->|opens| V6
```

### b) Screen navigation flow (tabs)

```mermaid
flowchart LR
    Start(["App Launch"]) --> Welcome["AppWelcomeView<br/>ស្វាគមន៍"]
    Welcome -->|ចាប់ផ្ដើម Start| Tabs

    subgraph Tabs["MainTabView — custom bottom tab bar"]
        direction LR
        Home["🏠 Home<br/>ទំព័ដើម"]
        Calendar["📅 Calendar<br/>ប្រតិទិន"]
        Notif["🔔 Notifications<br/>ការជូនដំណឹង"]
        Settings["⚙️ Settings<br/>ការកំណត់"]
    end

    Home --- Calendar
    Calendar --- Notif
    Notif --- Settings

    Home --> Reports["📊 Reports<br/>របាយការណ៍"]
    Settings --> Reports
    Settings --> Backup["💾 Backup & Restore<br/>បម្រុងទុក និងស្ដារ"]
    Settings --> About["ℹ️ About"]
```

### c) User flow — add an activity and get a reminder

```mermaid
flowchart TD
    A["បើក Calendar tab<br/>ប្រតិទិន"] --> B["ចុចជ្រើសរើសថ្ងៃ<br/>លើប្រតិទិន"]
    B --> C["ចុច + → បន្ថែមសកម្មភាព"]
    C --> D["ជ្រើសប្រភេទ៖ ស្រោចទឹក / ដាក់ជី /<br/>ថែទាំ / ច្រូតកាត់ / ដាំដុះ"]
    D --> E["កំណត់ កាលបរិច្ឆេទ + ម៉ោង,<br/>ឈ្មោះដំណាំ, ការពិពណ៌នា"]
    E --> F["ចុច រក្សាទុក (Save)"]
    F --> G["រក្សាទុកក្នុង CoreData<br/>FarmActivityEntity"]
    G --> H["ចំណុចពណ៌លេចឡើង<br/>លើថ្ងៃនោះក្នុងប្រតិទិន"]
    G --> I["NotificationService កំណត់<br/>ការជូនដំណឹងមូលដ្ឋាន ២"]
    I --> J["១ថ្ងៃមុន (ម៉ោង 7:00)"]
    I --> K["នៅថ្ងៃ/ម៉ោងកំណត់"]
    J --> L["អ្នកប្រើចុចលើ notification"]
    K --> L
    L --> M["App បើក Calendar tab<br/>នៅថ្ងៃនោះភ្លាមៗ"]
```

### d) ER diagram — CoreData entities (`SmartFarm.xcdatamodeld`)

```mermaid
erDiagram
    FarmActivityEntity {
        UUID id PK
        string title
        date date
        string note
        boolean isCompleted
        string category "Watering/Fertilizing/Care/Harvest/Planting"
        binary photoData "optional"
        date completedAt "optional"
    }
    ReminderEntity {
        UUID id PK
        string title
        date dueDate
        string note
        boolean isCompleted
        string repeatType "none/daily/weekly/monthly"
        date completedAt "optional"
    }
    TransactionEntity {
        UUID id PK
        string title
        double amount
        string type "Income/Expense"
        string category
        string currency "KHR/USD"
        date date
        string note "optional, Finance module — not linked to any tab"
    }
```

### e) Sequence diagram — save activity → persist → refresh calendar → schedule notification

```mermaid
sequenceDiagram
    actor User as កសិករ
    participant View as AddEditActivityView
    participant VM as CalendarViewModel
    participant Repo as FarmActivityRepository
    participant CD as PersistenceController (CoreData)
    participant Notif as NotificationService

    User->>View: បំពេញទម្រង់ → ចុច "រក្សាទុក"
    View->>VM: addActivity(activity)
    VM->>Repo: add(activity)
    Repo->>CD: context.save()
    CD-->>Repo: រក្សាទុកជោគជ័យ
    VM->>Notif: schedule(id, title, body, date)
    Notif-->>VM: កំណត់ notification ២ (មុន១ថ្ងៃ + ថ្ងៃកំណត់)
    VM->>VM: reload()
    VM-->>View: @Published activities ធ្វើបច្ចុប្បន្នភាព
    View-->>User: Sheet បិទដោយស្វ័យប្រវត្តិ
    Note over VM: MonthCalendarGridView បង្ហាញ<br/>ចំណុចពណ៌ថ្មីលើថ្ងៃនោះភ្លាមៗ
```

---

## 🛠️ Tech stack

| Layer | Technology |
|---|---|
| UI framework | SwiftUI (iOS 14-safe APIs only — `NavigationView`, `TabView`, `@StateObject`, …) |
| Language | Swift 5.0 |
| Persistence | CoreData (`SmartFarm.xcdatamodeld`) |
| Local notifications | `UNUserNotificationCenter` |
| File share / import | `UIActivityViewController`, `UIDocumentPickerViewController` (wrapped in `UIViewControllerRepresentable`) |
| PDF generation | `PDFKit` |
| Charts | Custom bars with `GeometryReader` + `Rectangle` (no Swift Charts — iOS 16+ only) |
| Localization | Custom `LocalizationManager` + `Localizable.strings` (km/en) |
| Dependencies | None — no SPM packages, no CocoaPods |
| Toolchain | Xcode 13.x, `objectVersion 55`, `IPHONEOS_DEPLOYMENT_TARGET = 14.0` |

---

## 📁 Project structure

```
SmartFarm/
├── App/                     # SmartFarmApp, RootView, AppEnvironment (DI container), AppSettings
├── Core/
│   ├── Repositories/        # FarmActivity / Reminder / Transaction repositories (protocol + CoreData impl)
│   ├── DesignSystem/        # Theme, reusable components (FarmCard, PrimaryButton, BackButton, …)
│   ├── Localization/        # LocalizationManager, L("key")
│   └── Utilities/           # CurrencyFormatter, LocalizedDate, NotificationService, DocumentPicker, PhotoPicker, ActivityShareSheet
├── Dashboard/                # Home tab: DashboardView/ViewModel, MainTabView, AppWelcomeView (onboarding)
├── CalendarReminders/        # Calendar tab, Notifications tab, Add/Edit Activity & Reminder forms
├── Settings/                 # SettingsView, AboutView
├── Reports/                  # ReportsView, monthly bar chart, CSV/PDF export
├── Backup/                   # BackupView, BackupService (JSON export/import)
├── Finance/                  # Legacy income/expense tracker — still in the codebase, not linked to any tab
├── en.lproj / km.lproj       # Localizable.strings (English / Khmer)
├── Persistence.swift          # NSPersistentContainer wrapper + first-launch seed data
└── SmartFarm.xcdatamodeld     # CoreData schema (FarmActivityEntity, ReminderEntity, TransactionEntity)
```

---

## 🧭 Development process

```mermaid
flowchart LR
    A["🧑‍🌾 ស្ទង់មតិកសិករ<br/>survey farmers' daily activities"] --> B["🎨 រចនា UI<br/>docs/*.html mockups"]
    B --> C["🛠️ សាងសង់ជាមួយ SwiftUI<br/>+ CoreData, MVVM"]
    C --> D["📱 សាកល្បងលើ<br/>iOS Simulator"]
    D --> E["🔄 កែលម្អតាមមតិត្រឡប់"]
    E --> D
```

`docs/00-architecture.md` ដល់ `docs/09-localization.md` គឺជា design source of truth របស់គម្រោង — `docs/index.html` ជា visual preview, `docs/question.html` ជា user survey ។

---

## 🚀 Getting started

**ទាមទារ**: macOS ដំណើរការ **Xcode 13.x**, គ្មាន third-party dependency ត្រូវដំឡើង។

```bash
git clone https://github.com/Davy17601/smartfarm.git
cd smartfarm
open SmartFarm.xcodeproj
```

ហើយបន្ទាប់មកជ្រើសរើស simulator ណាមួយដែលដំណើរការ **iOS 14+** រួច build & run (`⌘R`)៖

```bash
xcodebuild -project SmartFarm.xcodeproj -scheme SmartFarm \
  -destination 'platform=iOS Simulator,name=iPhone 13,OS=15.5' build
```

(ប្ដូរឈ្មោះ/កំណែ simulator តាមអ្វីដែលមាននៅលើម៉ាស៊ីនរបស់អ្នក — `xcrun simctl list devices`)

---

## 🗺️ Roadmap

ផ្អែកលើឯកសារក្នុង `docs/`៖

- [ ] 🌅 សាងសង់ Splash screen ដែលបានរៀបរាប់ក្នុង `docs/02-splash.md` (specced ប៉ុន្តែមិនទាន់ built)
- [ ] 🧪 បន្ថែម test target ជាមួយ mock repositories តាមយុទ្ធសាស្ត្រក្នុង `docs/00-architecture.md §9` (មិនទាន់ implement)
- [ ] 🧾 ពិចារណាថាតើត្រូវបង្ហាញ Finance module (ចំណូល/ចំណាយ) ឡើងវិញដែរឬទេ ឬលុបចោលទាំងស្រុង

---

## 👤 Author

| តួនាទី | សមាជិក | ការទទួលខុសត្រូវ |
|--------|--------|----------------|
| **Project Supervisor** | Leader | Project Setup, Architecture |
| **Member** | Davy | Finance Tracker Module, CoreData, Navigation, Dashboard |
| **Member** | Monineath | Calendar & Reminders Module, CoreData, UI, Export, Backup |
