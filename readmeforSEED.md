## Sample Data (Task 4)

The `database/seed.sql` file populates the Knowledge Base database with realistic sample data.

The seed file includes:

- 5 sample users.
- 5 document categories.
- 10 tags.
- 20 knowledge-base documents.
- Document-tag associations through the `document_tags` junction table.

### Running the Seed File

First, ensure that the database schema has been created.

Then execute:

```bash
psql -U postgres -d knowledge_base -f seed.sql
```

### Verify Inserted Records

```sql
SELECT COUNT(*) FROM users;
SELECT COUNT(*) FROM categories;
SELECT COUNT(*) FROM tags;
SELECT COUNT(*) FROM documents;
SELECT COUNT(*) FROM document_tags;
```

The results can be used to verify that the sample records were successfully inserted.
