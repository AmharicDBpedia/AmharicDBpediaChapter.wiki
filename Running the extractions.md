> Last updated: 2025-09-04

Run extraction with the provided scripts:

```bash
../run extraction  extraction.am.properties
```
The output will include RDF datasets under the target directory, organized by language.

**Key Notes on Mapping Usage**
- Extraction depends on mappings defined in the Mapping Wiki.
- If a template property is not mapped to an ontology property, its values will not appear in the extracted data.
- Ensure mappings are valid and test locally before submitting updates.
- For missing ontology terms, either extend the ontology (with community discussion) or reuse existing properties.