# Чеклист MVVM & SOLID — Instagram

Отмечай выполненное: `[ ]` → `[x]`

**Легенда приоритетов:** 🔴 высокий · 🟡 средний · 🟢 низкий / можно отложить

---

## ✅ Уже сделано

- [x] `AppCoordinator` — навигация Auth ↔ Main вынесена из ViewController
- [x] `SceneDelegate` — только окно, логика в координаторе
- [x] `AuthService` — Firebase Auth изолирован от ViewModel
- [x] `UserService` — регистрация профиля + `fetchStats`
- [x] `FollowService` — подписки вынесены из `UserProfileViewModel`
- [x] `LoginViewModel` / `RegisterViewModel` — без прямого Firebase
- [x] `ProfileViewModel` — `UserService` + `AuthService` для stats и signOut
- [x] `UserProfileViewModel` — `UserService` + `FollowService`, без `import FirebaseFirestore`
- [x] `CreatePostViewController` — логика в `CreatePostViewModel` + колбэки
- [x] `HomeScreenViewModel` — единые колбэки `onPostsUpdated` / `onNewPostAdded`
- [x] `CommentViewModel` — валидация текста (`textChanged`, `onSendEnabledChanged`)
- [x] `Factory/` — разбит на отдельные фабрики (`ButtonFactory`, `NavigationTabFactory` и т.д.)
- [x] **`ProfileViewController`** — `username` через `ProfileViewModel.loadProfileName()`, `UserSession` убран из View
- [x] `SearchService` — поиск вынесен из `SearchViewModel`
- [x] `PostService` — `fetchFeed`, `toggleLike`, `fetchCommentsCounts` вынесены из `HomeScreenViewModel`
- [x] **`HomeScreenViewModel`** — без `import FirebaseFirestore`, работает через `PostService`
- [x] `CommentService` — `fetchComments` / `addComment` вынесены из `CommentViewModel`
- [x] **`CommentViewModel`** — без Firebase, оптимистичный UI + `CommentService`
- [x] `ImageUploadService` — Cloudinary вынесен из `CreatePostViewModel`
- [x] `PostService.savePost` — сохранение поста вынесено из `CreatePostViewModel`
- [x] **`CreatePostViewModel`** — координация + сжатие; upload и Firestore через сервисы

---

### 🟡 DIP — нет протоколов, только `.shared`

- [ ] Сервисы без протоколов (`AuthServiceProtocol`, `UserServiceProtocol` и т.д.)  
  _Файлы:_ `Services/*.swift`  
  _Исправление:_ протокол + `init(service:)` во ViewModel (для тестов и подмены)

- [ ] ViewModel создаются внутри ViewController (`private let viewModel = ...`)  
  _Исправление (позже):_ DI через `init(viewModel:)` из фабрики/координатора

---

## Рекомендуемый порядок исправлений

```
1. [x] ProfileViewController → username из ProfileViewModel          (MVVM, быстро)
2. [x] SearchService → SearchViewModel                               (паттерн сервиса)
3. [ ] UserSession без Firebase                                      (выравнивание архитектуры)
4. [x] PostService — fetchFeed + toggleLike + commentsCount           (HomeScreenViewModel)
5. [x] PostService — savePost                                        (CreatePostViewModel)
6. [x] CommentService → CommentViewModel
7. [x] ImageUploadService → CreatePostViewModel
8. [ ] UserSession без Firebase
9. [ ] Протоколы для сервисов (DIP)
10. [ ] Likes / Messenger / Profile tabs — по мере необходимости
```

---

## Быстрая карта: где ещё живёт Firebase

| Слой | Файл | Статус |
|------|------|--------|
| Service | `AuthService.swift` | ✅ ок |
| Service | `UserService.swift` | ✅ ок |
| Service | `FollowService.swift` | ✅ ок |
| Service | `SearchService.swift` | ✅ ок |
| Service | `PostService.swift` | ✅ ок |
| Service | `CommentService.swift` | ✅ ок |
| Service | `ImageUploadService.swift` | ✅ ок |
| Session | `UserSession.swift` | ❌ обходит сервисы |
| ViewModel | `SearchViewModel.swift` | ✅ через сервис |
| ViewModel | `HomeScreenViewModel.swift` | ✅ через сервис |
| ViewModel | `CommentViewModel.swift` | ✅ через сервис |
| ViewModel | `CreatePostViewModel.swift` | ✅ через сервисы |
| ViewModel | `Login/Register/Profile/UserProfile` | ✅ через сервисы |

---

_Последнее обновление: `CommentService`, `ImageUploadService`, `PostService.savePost`, рефакторинг `CreatePostViewModel`._
