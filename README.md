# revoshop-db-assignment

## Local database setup (macOS)

1. Install and start PostgreSQL:
   ```bash
   brew install postgresql@18
   brew services start postgresql@18
   ```
2. Clone this repo:
   ```bash
   git clone https://github.com/kumayas/revoshop-db-assignment.git
   cd revoshop-db-assignment
   ```
3. Create the database:
   ```bash
   createdb revoshop_db
   ```
4. Run the SQL files in this order:
   ```bash
   psql -d revoshop_db -f schema.sql
   psql -d revoshop_db -f seed.sql
   psql -d revoshop_db -f queries.sql
   ```

## Files

- `schema.sql`: creates the tables
- `seed.sql`: inserts sample data
- `queries.sql`: example query (WHERE + ORDER BY + LIMIT)
