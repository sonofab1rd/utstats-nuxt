import { query, queryOne, dbpre } from '../../utils/db'

export default defineEventHandler(async (event) => {
  const q = getQuery(event)
  const page = Math.max(1, Number(q.page) || 1)
  const perPage = Math.min(100, Math.max(1, Number(q.perPage) || 30))
  const offset = (page - 1) * perPage

  const totalRow = await queryOne<{ cnt: number }>(`SELECT COUNT(*) as cnt FROM ${dbpre}maps WHERE mp_matches > 0`)
  const total = totalRow?.cnt ?? 0
  const pages = Math.ceil(total / perPage)

  const maps = await query(`
    SELECT mp_num, mp_name, mp_desc, mp_author, mp_matches, mp_score,
           mp_kills, mp_deaths, mp_suicides, mp_time, mp_lastmatch
    FROM ${dbpre}maps
    WHERE mp_matches > 0
    ORDER BY mp_matches DESC
    LIMIT ? OFFSET ?
  `, [perPage, offset])

  return { maps, total, page, perPage, pages }
})
