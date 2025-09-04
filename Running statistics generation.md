> Last updated: 2025-09-04

### Generate Statistics

From inside the server directory:

```bash
../run stats

```

This will:
- Parse the dump files
- Analyze templates and properties
- Generate stats in: extraction-framework/server/src/main/statistics/mappingstats_am.txt 

### Run the Server

Optionally, you can view results via the web interface:

```bash
../run server

```
Then open: http://localhost:9999/server 