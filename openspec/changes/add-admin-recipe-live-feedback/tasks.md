## 1. Data Model and Migration

- [x] 1.1 Add `bcrypt` dependency for administrator password authentication.
- [x] 1.2 Create persisted recipe schema with fields currently displayed publicly: slug, title, description, cover image URL, category, meal type, prep/cook times, servings, difficulty, published date, publication status and featured state.
- [x] 1.3 Create related persisted structures for recipe ingredients, preparation steps, tags and tips while preserving ordering where needed.
- [x] 1.4 Add models, validations, scopes and associations for recipes and their related structures.
- [x] 1.5 Seed or migrate the existing static recipes from `CulinaryCatalog::RECIPES` into the database.
- [x] 1.6 Update recipe search and catalog helper behavior to query persisted, published recipes.

## 2. Admin Authentication

- [x] 2.1 Create an `AdminUser` model with secure password support and administrator seed account setup.
- [x] 2.2 Add admin session routes, controller actions and views for sign in and sign out.
- [x] 2.3 Add `Admin::BaseController` with authentication enforcement for all administrative routes.
- [x] 2.4 Add tests proving unauthenticated users cannot access admin routes and authenticated administrators can.

## 3. Recipe Administration

- [x] 3.1 Add admin routes, controllers and views for listing, creating, editing, updating and deleting recipes.
- [x] 3.2 Implement form controls for every public recipe field, including ingredients, steps, tags and tips.
- [x] 3.3 Implement recipe status controls for draft, published and archived states.
- [x] 3.4 Implement featured/preferred recipe controls that enforce one active featured recipe at a time.
- [x] 3.5 Update public home, listing, detail, filters and related recipes to hide drafts, archived and deleted recipes.
- [x] 3.6 Add tests for recipe CRUD, publication visibility and featured recipe behavior.

## 4. Customer Feedback

- [x] 4.1 Create a feedback/comment model associated with recipes, including customer name, comment body and moderation status.
- [x] 4.2 Add public recipe feedback form with validations and pending status on submission.
- [x] 4.3 Add admin moderation views and actions to approve, reject and remove comments.
- [x] 4.4 Display only approved comments on public recipe detail pages.
- [x] 4.5 Add tests for feedback submission, validation, moderation and public visibility rules.

## 5. Live Broadcasts and Social Distribution

- [x] 5.1 Create a live broadcast model associated optionally with a recipe, including title, scheduled time, YouTube URL/identifier, status and Facebook/Instagram distribution status.
- [x] 5.2 Add admin CRUD screens for recipe live broadcasts.
- [x] 5.3 Validate YouTube links and store the identifier needed for public embedding or linking.
- [x] 5.4 Add public display for upcoming or active recipe lives where appropriate.
- [x] 5.5 Add a background job/service boundary for Facebook and Instagram distribution with configurable Meta credentials and observable success/failure states per channel.
- [x] 5.6 Add tests for YouTube validation, broadcast status behavior and Facebook/Instagram distribution fallback when credentials are missing.

## 6. Verification and Cleanup

- [x] 6.1 Remove or retire static recipe lookup paths once persisted data covers the public catalog.
- [x] 6.2 Run model, request and integration tests for public and administrative flows.
- [ ] 6.3 Run security-oriented checks for admin access control and feedback handling.
- [ ] 6.4 Verify OpenSpec change status is apply-ready and document any integration credentials still needed for production.
