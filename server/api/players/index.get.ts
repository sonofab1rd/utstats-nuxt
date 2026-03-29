import { query, queryOne, dbpre } from '../../utils/db'

export default defineEventHandler(async (event) => {
  const q = getQuery(event)
  const page = Math.max(1, Number(q.page) || 1)
  const perPage = Math.min(100, Math.max(1, Number(q.perPage) || 50))
  const offset = (page - 1) * perPage
  const type = (q.type as string) || 'humans'
  const sort = (q.sort as string) || 'plr_score'
  const order = (q.order as string) === 'asc' ? 'ASC' : 'DESC'
  const search = (q.search as string) || ''
  const searchId = q.searchId ? Number(q.searchId) : null

  const allowedSorts: Record<string, string> = {
    score: 'plr_score', frags: 'plr_frags', kills: 'plr_kills',
    deaths: 'plr_deaths', efficiency: 'plr_eff', fph: 'plr_fph',
    matches: 'plr_matches', time: 'plr_time', headshots: 'plr_headshots',
    wins: 'plr_wins', plr_score: 'plr_score'
  }
  const sortCol = allowedSorts[sort as string] || 'plr_score'

  const conditions: string[] = ['plr_matches > 0']
  const params: any[] = []

  if (type === 'humans') { conditions.push('plr_bot = 0') }
  else if (type === 'bots') { conditions.push('plr_bot = 1') }

  if (searchId) {
    conditions.push('pnum = ?')
    params.push(searchId)
  } else if (search) {
    conditions.push('plr_name LIKE ?')
    params.push(`%${search}%`)
  }

  const where = conditions.length ? `WHERE ${conditions.join(' AND ')}` : ''

  const totalRow = await queryOne<{ cnt: number }>(`SELECT COUNT(*) as cnt FROM ${dbpre}players ${where}`, params)
  const total = totalRow?.cnt ?? 0
  const pages = Math.ceil(total / perPage)

  const players = await query(`
    SELECT pnum, plr_name, plr_bot, plr_score, plr_frags, plr_kills, plr_deaths,
           plr_suicides, plr_matches, plr_time, plr_fph, plr_sph, plr_eff,
           plr_wins, plr_losses, plr_headshots
    FROM ${dbpre}players
    ${where}
    ORDER BY ${sortCol} ${order}
    LIMIT ? OFFSET ?
  `, [...params, perPage, offset])

  return { players, total, page, perPage, pages }
})
