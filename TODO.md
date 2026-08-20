# TODO - Gestion Chapitres (CRUD + Drag&Drop + Navigation)

- [x] Créer `lib/presentation/pages/chapter_detail_page.dart` (page dédiée chapitre)
- [x] Ajouter route `/chapter-detail` dans `lib/presentation/providers/router_provider.dart`
- [x] Créer `lib/presentation/pages/edit_chapter_page.dart` (édition d’un chapitre)
- [x] Ajouter route(s) nécessaires pour l’édition (probablement `/edit-chapter`)

- [ ] Mettre à jour `lib/presentation/pages/subject_detail_page.dart` :
  - [x] Rendre les cartes cliquables → navigation vers `/chapter-detail`
  - [x] Ajouter boutons Modifier / Supprimer
  - [x] Passer la liste à `ReorderableListView` (Drag & Drop)
  - [x] Persist `order` via `updateChapter`
- [ ] Vérifier le tri initial selon `chapter.order`
- [ ] Lancer `flutter analyze` et `flutter test`

