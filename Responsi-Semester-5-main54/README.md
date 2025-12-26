# responsi

A new Flutter project.

---

## API Integration Notes

This Flutter app has been extended to work with the Laravel API included in the sibling `Project-UTS` folder.

Quick setup:

1. Update API base URL in `lib/services/api_service.dart` if needed. For Android emulator use `http://10.0.2.2:8000/api` (default). For iOS simulator use `http://localhost:8000/api`.
2. Get dependencies:

   flutter pub get

3. Run the app on an emulator or device:

   flutter run

How to test flows:

- Register a new user (Create Account page) -> token saved automatically
- Login (Sign In page) -> token saved automatically
- Open Drawer -> Products -> create/list/edit/delete products

Notes:

- Product create/update/delete calls require authentication (token in header `Authorization: Bearer <token>`). If you see 401, ensure you're logged in and the token is stored.
- If you changed the Laravel base URL or port, update `ApiService.baseUrl`.
