import { query, queryOne, dbpre } from '../../utils/db'

export default defineEventHandler(async (event) => {
  const id = getRouterParam(event, 'id')

  const server = await queryOne(`SELECT * FROM ${dbpre}servers WHERE sv_num = ?`, [id])
  if (!server) throw createError({ statusCode: 404, message: 'Server not found' })

  const recentMatches = await query(`
    SELECT m.gm_num, m.gm_start, m.gm_length, m.gm_numplayers, m.gm_kills,
           mp.mp_name, t.tp_desc
    FROM ${dbpre}matches m
    LEFT JOIN ${dbpre}maps mp ON mp.mp_num = m.gm_map
    LEFT JOIN ${dbpre}type t ON t.tp_num = m.gm_type
    WHERE m.gm_server = ?
    ORDER BY m.gm_start DESC
    LIMIT 20
  `, [id])

  return { server, recentMatches }
})
