> Last updated: 2025-09-04

The **DBpedia ontology** is a structured vocabulary of:

- **Classes** (types of things)
- **Properties** (attributes of things)

### Examples:

- **Classes**: `Book`, `Person`, `Album`, `City`
- **Properties**: `title`, `author`, `birthDate`, `population`

---

### Why They Matter

- If a **template is not mapped** to a valid **ontology class**, the extraction process **cannot categorize** the entity.
- If **template parameters** are not mapped to valid **ontology properties**, the extracted values will be **ignored**.
- Any **typo or mismatch** (e.g., mapping to a property that doesn't exist in the ontology) will result in **missing data**.

---

### Recommendation

Before defining mappings, carefully review:

- [DBpedia Ontology Classes](https://mappings.dbpedia.org/index.php?title=Special:AllPages&namespace=200)
- [DBpedia Ontology Properties](https://mappings.dbpedia.org/index.php?title=Special:AllPages&namespace=200)

These pages list all valid classes and properties currently supported in the DBpedia ontology.
