---  
You:  
if i chcnge any model class then which i need to fix any way?? list them
Agent:
> Thought  
> **Analyzing Model Dependencies**
>
> I'm currently dissecting the implications of altering a model class within this project's architecture. My primary focus is on identifying all potentially affected components. I'm aiming to list out the classes that require modification when any model class undergoes any sort of change. I will need to provide an ordered list of what will occur, when a model class is changed.
>
>
> **Mapping Impact Domains**
>
> I've got a clearer picture of the impacted areas after making model changes in this Dart/Flutter project. Specifically, the model classes themselves (both input/output DTOs and frontend representations) are affected. This cascades to the database layer (tables, DAOs, mappers, and generated files), and then to the API service (parsing JSON), and finally to state management (Riverpod providers). I'm focusing on the mapping between these areas now.
>
>
>
Whenever you modify or update a **Model Class** (e.g., `EmployeeReturnModel`, `MedicineOutputModel`, etc.) in this codebase, you must check and update the following layers:

---

### 1. Model Class Definition (`lib/Backend/model/Output/...`)
* **`fromJson` / `toJson` / `fromJsonList`**:
    - Update factory constructors and serialization methods to parse new or renamed JSON keys.
* **`copyWith()`**:
    - Add or update the new fields in `copyWith()` so state management can perform immutable copies.
* **Frontend Aliases & Extensions (`lib/Frontend/.../model/`)**:
    - If a typedef or extension exists (e.g., `typedef EmployeeModel = EmployeeReturnModel`), update helper getters (`roleEnum`, `isActive`, etc.) or helper extension methods.

---

### 2. Local Database Layer (`lib/LocalDB/`)
* **Table Schema (`lib/LocalDB/table/...`)**:
    - If the new model field needs to be cached locally in SQLite (Drift), add/update the column in the corresponding table (e.g., `employee_table.dart`).
    - Set accurate default values (`.withDefault(...)`) or nullable flags (`.nullable()`).
* **DAOs & Sync Methods (`lib/LocalDB/DAO/...`)**:
    - Update `sync` / `insert` methods (e.g., `syncEmployees()`) to map the new model fields to `TableCompanion` values (`Value(emp.newField)`).
    - Add or update update methods (e.g., `updateActiveStatus()`).
* **Mappers (`lib/LocalDB/Maper/...`)**:
    - If you use dedicated mapper functions between Drift data classes and domain models, update the mapping functions.

---

### 3. API & Service Layer (`lib/Backend/api_service.dart`)
* **API Endpoints & Responses**:
    - Check `ApiService` methods returning or sending this model (e.g., `getAllEmployee()`, `changeActiveStatus()`).
    - Verify if request bodies (`toJson()`) or response parsers (`fromJson()`) need parameters matching the updated model.

---

### 4. Providers & State Management (`lib/Provider/`)
* **DB Loading Methods (`loadAll...`)**:
    - Update functions that convert DB table rows (`EmployeeTableData`) into model instances (`EmployeeModel`).
* **State Update Methods (`update...`, `updateStatus...`)**:
    - UpdateNotifier functions to pass new fields through `.copyWith()`.
* **Search & Filter Logic**:
    - If searching or filtering uses the updated fields, update filter methods (e.g., `_searchByQuery`, `_filteredEmployee`).

---

### 5. UI Layer (Screens & Widgets in `lib/Frontend/`)
* **Detail & Listing Screens**:
    - Update views displaying model attributes (e.g., `employee_details_screen.dart`, `employee_list_widdget.dart`).
* **Forms & Bottom Sheets (Add/Edit)**:
    - Update text controllers, dropdowns, choice chips, and form submit handlers when saving or updating the model.

---

### Quick Checklist Summary

```
Model Class (fromJson / copyWith)
 └── Frontend Alias & Extensions (typedef / helpers)
      └── Drift Table Schema (employee_table.dart)
           └── DAO Sync & Companion Mappers (employee_dao.dart)
                └── API Service Calls (api_service.dart)
                     └── Riverpod Provider (employee_provider.dart)
                          └── UI Screens & Widgets (employee_details_screen.dart)
```