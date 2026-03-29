import { query, queryOne, dbpre } from '../../utils/db'

export default defineEventHandler(async (event) => {
  const q = getQuery(event)
  const typeId = q.type ? Number(q.type) : null
  const page = Math.max(1, Number(q.page) || 1)
  const perPage = 50
  const offset = (page - 1) * perPage

  const gametypes = await query(`SELECT tp_num, tp_desc, tp_type, tp_team FROM ${dbpre}type ORDER BY tp_desc`)

  if (!typeId) {
    return { gametypes, rankings: [], total: 0, page: 1, pages: 1, typeId: null }
  }

  const totalRow = await queryOne<{ cnt: number }>(`
    SELECT COUNT(*) as cnt FROM ${dbpre}playersgt pg
    JOIN ${dbpre}players p ON p.pnum = pg.gt_pnum
    WHERE pg.gt_tnum = ? AND p.plr_bot = 0 AND pg.gt_matches > 0
  `, [typeId])
  const total = totalRow?.cnt ?? 0
  const pages = Math.ceil(total / perPage)

  const rankings = await query(`
    SELECT pg.*, p.plr_name, p.plr_bot
    FROM ${dbpre}playersgt pg
    JOIN ${dbpre}players p ON p.pnum = pg.gt_pnum
    WHERE pg.gt_tnum = ? AND p.plr_bot = 0 AND pg.gt_matches > 0
    ORDER BY pg.gt_score DESC
    LIMIT ? OFFSET ?
  `, [typeId, perPage, offset])

  const rankingsWithRank = (rankings as any[]).map((r, i) => ({ ...r, rank: offset + i + 1 }))

  return { gametypes, rankings: rankingsWithRank, total, page, pages, typeId }
})
