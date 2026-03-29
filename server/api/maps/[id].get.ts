import { query, queryOne, dbpre } from '../../utils/db'

export default defineEventHandler(async (event) => {
  const id = getRouterParam(event, 'id')

  const map = await queryOne(`SELECT * FROM ${dbpre}maps WHERE mp_num = ?`, [id])
  if (!map) throw createError({ statusCode: 404, message: 'Map not found' })

  const recentMatches = await query(`
    SELECT m.gm_num, m.gm_start, m.gm_length, m.gm_numplayers, m.gm_kills,
           t.tp_desc, sv.sv_name
    FROM ${dbpre}matches m
    LEFT JOIN ${dbpre}type t ON t.tp_num = m.gm_type
    LEFT JOIN ${dbpre}servers sv ON sv.sv_num = m.gm_server
    WHERE m.gm_map = ?
    ORDER BY m.gm_start DESC
    LIMIT 20
  `, [id])

  return { map, recentMatches }
})
