# UTStatsDB – Nuxt Copilot Instructions

Unreal Tournament stats viewer converted from PHP to Nuxt 4. Reads from an existing UTStatsDB MySQL database (read-only — no writes).

## Commands

```bash
npm run dev        # Start dev server (http://localhost:3000)
npm run build      # Production build
npm run preview    # Preview production build
```

No test suite. No linter config — TypeScript checking via `nuxt prepare`.

## Architecture

**Nuxt 4** project: all frontend code lives under `app/`, server code under `server/`.

```
app/
  assets/css/main.css   # Global dark-theme CSS (no Tailwind, plain CSS)
  layouts/default.vue   # Sidebar nav layout wrapping all pages
  pages/                # File-based routing
  components/           # Pagination.vue, TeamBadge.vue, StatsTable.vue
server/
  utils/db.ts           # MySQL2 pool + query/queryOne helpers
  api/                  # API routes — all read-only GET handlers
```

Every page fetches data from its corresponding `server/api/` route using `useFetch`. No store/state management — all data is fetched per-page.

## Database Layer

`server/utils/db.ts` exports:
- `query<T>(sql, params?)` — returns `T[]`, swallows errors (returns `[]`)
- `queryOne<T>(sql, params?)` — returns `T | null`
- `dbpre` — table name prefix string (from `DB_PREFIX` env var, default `ut_`)

**Always use `dbpre` in table names:** `` `${dbpre}players` ``

Server API routes import with a relative path: `import { query, queryOne, dbpre } from '../utils/db'` (not `~/server/utils/db`).

## Database Setup

Schema lives in `db/`. All table files use `%dbpre%` as the prefix placeholder.

```bash
# Fresh install (creates DB, user, imports all tables + seed data)
DB_PASS=secret ./db/setup.sh

# Or manually with a custom prefix
sed 's/%dbpre%/ut_/g' db/schema.sql | mysql -u utstats -p utstatsdb
```

If connecting to an **existing** UTStatsDB, just point `.env` at it — the Nuxt app is read-only.

`db/schema.sql` is the canonical combined file; individual `db/*.sql` files are the per-table sources.

## Environment Variables

Copy `.env.example` to `.env` before running:

```
DB_HOST=localhost
DB_PORT=3306
DB_NAME=utstatsdb
DB_USER=utstats
DB_PASS=statspass
DB_PREFIX=ut_       # Prepended to all table names
SITE_TITLE=UTStatsDB
```

## Key Conventions

**Time encoding:** The DB stores time in centiseconds (`gm_length`, `plr_time`, `gt_time`). Divide by 100 for seconds, then format as `H:MM:SS`.

**Per-match player times** (`gp_time0..3`) must also be divided by `gm_timeoffset` (a float, usually 100).

**Team indices:** 0=Red, 1=Blue, 2=Green, 3=Gold. Match columns use suffixes `0..3` (e.g. `gm_tscore0`, `gp_kills1`).

**Bot players:** `plr_bot = 1` in the `players` table. Filter with `WHERE plr_bot = 0` for human-only views.

**Efficiency formula:** `(kills / (kills + deaths + suicides)) * 100`

**FPH formula:** `frags / (time_seconds / 3600)`

**Pagination pattern** used in all list APIs:
```ts
const page = Number(getQuery(event).page) || 1
const perPage = 50
const offset = (page - 1) * perPage
// ... count query for total ...
const rows = await query(`SELECT ... LIMIT ${perPage} OFFSET ${offset}`)
return { rows, total, page, pages: Math.ceil(total / perPage) }
```

**Player search:** The PHP app stored some names with `0xa0` (non-breaking space) instead of regular spaces. Handle name searches with `LIKE` queries.

## Route Map

| Page | Route | API |
|------|-------|-----|
| Dashboard | `/` | `/api/stats` |
| Match list | `/matches` | `/api/matches` |
| Match detail | `/matches/[id]` | `/api/matches/[id]` |
| Player list | `/players` | `/api/players` |
| Player detail | `/players/[id]` | `/api/players/[id]` |
| Map list | `/maps` | `/api/maps` |
| Map detail | `/maps/[id]` | `/api/maps/[id]` |
| Server list | `/servers` | `/api/servers` |
| Server detail | `/servers/[id]` | `/api/servers/[id]` |
| Rankings | `/rankings` | `/api/rankings` |
| Global totals | `/totals` | `/api/totals` |
| Career highs | `/career-highs` | `/api/career-highs` |
| Match highs | `/match-highs` | `/api/match-highs` |
| Chat log | `/chatlog/[matchId]` | `/api/chatlog/[matchId]` |

## Key DB Tables

| Table | Description |
|-------|-------------|
| `{pre}players` | Aggregate career stats per player |
| `{pre}matches` | One row per game match |
| `{pre}gplayers` | Per-player stats within a specific match |
| `{pre}gkills` | Individual kill events (killer, victim, weapon) |
| `{pre}playersgt` | Per-player stats broken down by gametype |
| `{pre}maps` / `{pre}servers` | Map and server metadata |
| `{pre}type` | Gametype lookup (tp_num, tp_desc, tp_type, tp_team) |
| `{pre}weapons` | Weapon name lookup |
| `{pre}gchat` | In-match chat messages |
| `{pre}totals` | Single-row global aggregate stats |
| `{pre}config` | Key-value site configuration from admin panel |
