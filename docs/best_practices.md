# PostgreSQL Advanced & Triggers: Best Practices

## Advanced SQL Queries
- **CTEs:** Use for readability and breaking down complex logic. Prefer them over nested subqueries.
- **Window Functions:** Use for analytical tasks (ranking, running totals) without reducing rows.
- **Performance:** Always check `EXPLAIN ANALYZE` for complex queries.

## Indexing Strategies
- **Selective Indexing:** Only index columns used in `WHERE`, `JOIN`, or `ORDER BY`.
- **Composite Indexes:** Order matters. Put the most selective column first.
- **Maintenance:** Avoid over-indexing as it slows down `INSERT`/`UPDATE`/`DELETE` operations.

## Transactions and Isolation
- **Keep it Short:** Long-running transactions hold locks and can block other processes.
- **Error Handling:** Always use `EXCEPTION` blocks in PL/pgSQL to handle failures gracefully.
- **Isolation Levels:** Stick to `READ COMMITTED` (default) unless you have specific concurrency requirements.

## Stored Procedures and Functions
- **Consistency:** Use `OR REPLACE` for easier deployment.
- **Security:** Use `SECURITY DEFINER` only when absolutely necessary and with caution.
- **Modularity:** Keep functions small and focused on a single task.

## Trigger Design
- **Minimize Logic:** Triggers run for every row; keep the logic minimal to avoid performance bottlenecks.
- **Avoid Recursion:** Be careful with triggers that update other tables which might fire more triggers.
- **Documentation:** Triggers are "invisible" logic. Always document them well in the schema.
- **Use Cases:**
    - `BEFORE`: Data validation and sanitization.
    - `AFTER`: Auditing and synchronization.
    - `INSTEAD OF`: Handling complex logic on views.
