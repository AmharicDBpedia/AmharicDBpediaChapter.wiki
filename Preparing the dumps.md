> Last updated: 2025-09-04

Before running the DBpedia extraction, you need to prepare the Wikipedia dump file.  
It’s important to maintain a proper folder structure to keep everything organized and ensure the extraction framework works correctly.

---

### Step 1: Create the Folder Structure
You can create the dump folder anywhere, but for this project, we’ll create it in the home directory following this structure:

```
/home/your_user_name/dumps/language/languagewiki/date/
```

For example, for **Amharic Wikipedia** (language code `am`) with a dump date of `2025-08-20`:

```bash
cd ~
mkdir -p dumps/am/amwiki/20250820
```

**Note:** Using `-p` with `mkdir` ensures that all intermediate directories are created automatically if they don’t exist.

---

### Step 2: Move into the Dump Folder
```bash
cd dumps/am/amwiki/20250820
```

---

### Step 3: Download the Dump File
```bash
wget https://dumps.wikimedia.org/amwiki/20250820/amwiki-20250820-pages-articles.xml.bz2
```

---

### Step 4: Mark the Dump as Complete
Some extraction scripts require a marker file to know that the dump has been fully downloaded.  
You can create it manually:

```bash
touch amwiki-20250820-download-complete
```

**Important:** Make sure that the date in the folder name matches the date in the dump filename.  
For example, if the dump file is:

```
amwiki-20250820-pages-articles.xml.bz2
```

the folder should be:

```
20250820
```

---

### Step 5: Verify
Your folder should now contain:

- `amwiki-20250820-pages-articles.xml.bz2`
- `amwiki-20250820-download-complete`

**Note:** It’s a good idea to keep multiple dump folders organized by date.  
This helps if you need to re-run the extraction for different snapshots of Wikipedia.
