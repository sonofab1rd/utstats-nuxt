import { queryOne, dbpre } from '../utils/db'

export default defineEventHandler(async () => {
  const totals = await queryOne(`SELECT * FROM ${dbpre}totals LIMIT 1`)
  return { totals }
})
