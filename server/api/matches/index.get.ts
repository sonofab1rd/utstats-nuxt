import { query, queryOne, dbpre } from '../../utils/db'

export default defineEventHandler(async (event) => {
  const q = getQuery(event)
  const page = Math.max(1, Number(q.page) || 1)
  const perPage = Math.min(100, Math.max(1, Number(q.perPage) || 20))
  const offset = (page - 1) * perPage

  const totalRow = await queryOne<{ cnt: number }>(`SELECT COUNT(*) as cnt FROM ${dbpre}matches`)
  const total = totalRow?.cnt ?? 0
  const pages = Math.ceil(total / perPage)

  const matches = await query(`
    SELECT m.gm_num, m.gm_start, m.gm_length, m.gm_numplayers, m.gm_kills,
           mp.mp_name, t.tp_desc, sv.sv_name, sv.sv_shortname
    FROM ${dbpre}matches m
    LEFT JOIN ${dbpre}maps mp ON mp.mp_num = m.gm_map
    LEFT JOIN ${dbpre}type t ON t.tp_num = m.gm_type
    LEFT JOIN ${dbpre}servers sv ON sv.sv_num = m.gm_server
    ORDER BY m.gm_start DESC
    LIMIT ? OFFSET ?
  `, [perPage, offset])

  return { matches, total, page, perPage, pages }
})
