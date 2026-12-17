# CareBridge

A web-based doctor appointment and healthcare management system.
Course: 25MCC7P221 Agile Software Development Project. Dummy data only.

## Stack
HTML, CSS and JavaScript (frontend) | Node.js 20 and Express (backend) | MySQL 8 | Jest | GitHub Actions | Docker

## Run locally
```bash
cd backend
npm install
npm run dev          # http://localhost:8080
npm test
```
With Docker (app and MySQL together):
```bash
cp .env.example .env     # then edit the passwords
docker compose up --build
```
- App: http://localhost:8080
- Health check: http://localhost:8080/api/health

## Folders
- `frontend/`: pages (`index.html`), styles (`css/`), scripts (`js/`; shared `api.js`)
- `backend/src/`: `app.js` (routes), `server.js` (start), `db.js` (MySQL pool)
- `backend/tests/`: Jest and Supertest tests
- `docs/`: Phase documents

## Workflow
- Backlog: `backlog.csv` (run `setup-github.sh` to import it as issues).
- Branch per story: `feature/US5-book-appointment`. Open a pull request; the other
  member reviews. CI must pass before merging to `main`.
- Scrum in one-week sprints; roles rotate each sprint.

## Team
| Member | Roll no. | Role (Sprint 1) |
| --- | --- | --- |
| Member 1 | | Product Owner |
| Member 2 | | Scrum Master / Dev Lead |
