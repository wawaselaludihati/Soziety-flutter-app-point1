# Verification Checklist

Follow these steps to verify the full-stack implementation (Laravel API + Flutter app):

## Backend (Laravel: Project-UTS)

1. Install dependencies and Sanctum:

   composer install
   composer require laravel/sanctum
   php artisan vendor:publish --provider="Laravel\Sanctum\SanctumServiceProvider"

2. (Optional) Use SQLite locally:

   touch database/database.sqlite
   In `.env` set `DB_CONNECTION=sqlite` and remove `DB_DATABASE`/`DB_HOST` entries.

3. Run migrations:

   php artisan migrate

4. Start server:

   php artisan serve --host=127.0.0.1 --port=8000

5. Test endpoints with Postman or curl:

   - POST /api/register
   - POST /api/login
   - GET /api/products
   - POST /api/products (requires Bearer token)

## Frontend (Flutter: Responsi-Semester-5-main54)

1. Install packages:

   flutter pub get

2. Ensure `lib/services/api_service.dart` points to the running Laravel server. For Android emulator use:

   http://10.0.2.2:8000/api

3. Run the app and verify flows:

   - Register -> token is saved
   - Login -> token is saved
   - Open Drawer -> Products -> Create/List/Edit/Delete (create/edit/delete require login)

If you encounter 401 responses for protected endpoints, verify tokens by inspecting responses from `/api/login` and ensuring the token is stored in SharedPreferences.
