import { query, queryOne, dbpre } from '../utils/db'

export default defineEventHandler(async () => {
  const totals = await queryOne(`SELECT * FROM ${dbpre}totals LIMIT 1`)
  const serverCountRow = await queryOne<{ cnt: number }>(`SELECT COUNT(*) as cnt FROM ${dbpre}servers`)
  const lastMatch = await queryOne(`
    SELECT m.gm_num, m.gm_start, m.gm_server, mp.mp_name, t.tp_desc,
           sv.sv_name
    FROM ${dbpre}matches m
    LEFT JOIN ${dbpre}maps mp ON mp.mp_num = m.gm_map
    LEFT JOIN ${dbpre}type t ON t.tp_num = m.gm_type
    LEFT JOIN ${dbpre}servers sv ON sv.sv_num = m.gm_server
    ORDER BY m.gm_start DESC LIMIT 1
  `)
  const hourRows = await query<{ hour: number; pcount: number }>(`
    SELECT HOUR(gm_start) AS hour, COUNT(*) AS pcount
    FROM ${dbpre}matches
    GROUP BY hour
    ORDER BY hour
  `)
  const hourlyActivity = Array(24).fill(0)
  for (const row of hourRows) {
    hourlyActivity[Number(row.hour)] = Number(row.pcount)
  }
  return { totals, servers: serverCountRow?.cnt ?? 0, lastMatch, hourlyActivity }
})
