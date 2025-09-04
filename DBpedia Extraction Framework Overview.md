> Last updated: 2025-09-04

The **DBpedia Extraction Framework** is the software used to extract structured data (RDF triples) from Wikipedia. It processes infobox templates, categories, and links, and transforms them into machine-readable datasets aligned with the DBpedia ontology.

### How It Works

Mappings created in the **DBpedia Mapping Wiki** (see Section 3) are **central** to this process. They guide the framework in:

- Interpreting template properties
- Converting them into ontology classes and properties

❗ Without these mappings, the extraction either **fails** or produces **incomplete results**.

---

### Key Features

The framework is written in **Scala** and requires supporting tools such as:

- Java
- Maven
- Git

It allows you to:

- Download and parse **Wikipedia dumps**
- Apply mappings to **extract RDF triples**
- Generate datasets like **redirects, labels, categories**, and **infobox properties**
- Run **local extractions** to test new mappings before contributing to **DBpedia Live**

