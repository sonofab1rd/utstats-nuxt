import { query, dbpre } from '../utils/db'

export default defineEventHandler(async () => {
  const categories = [
    { key: 'score', label: 'Score', col: 'plr_score' },
    { key: 'frags', label: 'Frags', col: 'plr_frags' },
    { key: 'kills', label: 'Kills', col: 'plr_kills' },
    { key: 'deaths', label: 'Deaths', col: 'plr_deaths' },
    { key: 'efficiency', label: 'Efficiency', col: 'plr_eff' },
    { key: 'fph', label: 'Frags/Hour', col: 'plr_fph' },
    { key: 'matches', label: 'Matches', col: 'plr_matches' },
    { key: 'time', label: 'Time Played', col: 'plr_time' },
    { key: 'headshots', label: 'Headshots', col: 'plr_headshots' },
    { key: 'wins', label: 'Wins', col: 'plr_wins' },
  ]

  const result: Record<string, any[]> = {}
  for (const cat of categories) {
    const rows = await query(`
      SELECT pnum, plr_name, plr_bot, ${cat.col} as value
      FROM ${dbpre}players
      WHERE plr_bot = 0 AND plr_matches > 0
      ORDER BY ${cat.col} DESC
      LIMIT 10
    `)
    result[cat.key] = rows
  }

  return { categories, highs: result }
})
