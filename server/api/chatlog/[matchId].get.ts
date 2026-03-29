import { query, queryOne, dbpre } from '../../utils/db'

export default defineEventHandler(async (event) => {
  const matchId = getRouterParam(event, 'matchId')

  const match = await queryOne(`
    SELECT m.gm_num, m.gm_start, mp.mp_name, t.tp_desc
    FROM ${dbpre}matches m
    LEFT JOIN ${dbpre}maps mp ON mp.mp_num = m.gm_map
    LEFT JOIN ${dbpre}type t ON t.tp_num = m.gm_type
    WHERE m.gm_num = ?
  `, [matchId])

  const messages = await query(`
    SELECT gc_match, gc_time, gc_team, gc_name, gc_msg
    FROM ${dbpre}gchat
    WHERE gc_match = ?
    ORDER BY gc_time ASC
  `, [matchId])

  return { match, messages }
})
