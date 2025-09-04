> Last updated: 2025-09-04

Mapping statistics are essential for evaluating the quality and completeness of DBpedia mappings. They provide insights into how many templates and properties are mapped, how frequently they appear in Wikipedia pages, and where inconsistencies or gaps exist. By generating these statistics locally, we can continuously monitor progress, identify problematic mappings, and validate the effectiveness of recent updates to the Amharic DBpedia project.

The process requires preparing dump files, configuring the DBpedia Extraction Framework’s server module, and running the statistics generation tool. The resulting reports not only quantify coverage but also highlight mismatches, missing ontology links, and unused templates or properties.

### Prerequisites

Before starting, ensure you have the following:
- Java Development Kit (JDK 8+)
- Apache Maven
- DBpedia Extraction Framework cloned locally

```bash
cd ~
git clone https://github.com/dbpedia/extraction-framework.git 
cd extraction-framework
```

- Extracted files:
    - article-templates.ttl.bz2
    - redirects.ttl.bz2
    - template-parameters.ttl.bz
    - infobox-test.ttl.bz2 (later, we use infobox-properties.ttl.bz2)
- Mapping file (e.g., mapping_am.xml) placed under ../mappings.