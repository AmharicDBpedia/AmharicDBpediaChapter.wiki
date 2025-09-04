> Last updated: 2025-09-04

Once the prerequisites and installation are complete, the next step is to configure the **DBpedia Extraction Framework**.  
Configuration is crucial because it tells the framework where to find the ontology, mappings, and Wikipedia dumps for the target language (e.g., Amharic).  
A correct setup ensures that the extraction process produces accurate RDF data aligned with the DBpedia ontology.

There are three main parts to the configuration:
1. Updating ontology and mappings  
2. Editing the global configuration file (`universal.properties`)  
3. Creating a language-specific extraction file (e.g., `extraction.am.properties`)  

---

### 1. DBpedia Ontology (Optional if already up-to-date)
The ontology defines the structure of DBpedia’s knowledge graph.  
If you want to use the latest ontology, download it directly into the framework:

```bash
cd ~/extraction-framework/core
../run download-ontology
```

This will update the `ontology.xml` file in the framework’s resources directory.

---

### 2. DBpedia Mappings (Optional if already up-to-date)
Mappings link Wikipedia templates and parameters to ontology classes and properties.  
To ensure your extraction uses the latest mappings (including for Amharic):

```bash
cd ~/extraction-framework/core
../run download-mappings
```

---

### 3. Universal Configuration File
Next, configure the global properties by editing `universal.properties`:

```bash
cd ~/extraction-framework/core/src/main/resources
nano universal.properties
```

Update the following key settings (adjusting paths to your environment):

```properties
# Wikipedia dump directory (should remain fixed per release cycle)
base-dir=/home/your_user_name/dumps/am  

# Log directory to store extraction logs
log-dir=/home/your_user_name/logs  

# Default Wikipedia dump file (pages and revisions)
source=pages-articles.xml.bz2  

# Ontology and mappings location
ontology=../ontology.xml  
mappings=../mappings  
```

---

### 4. Language-Specific Extraction File
Each language requires its own extraction configuration file.  
For **Amharic**, create one by copying from an existing template:

```bash
cd ~/extraction-framework/dump
cp extraction.mappings.properties extraction.am.properties
nano extraction.am.properties
```

Update the file as follows:

```properties
# List of languages separated by commas
languages=am  

# Default extractor list for all languages
extractors=.ArticleCategoriesExtractor,.ArticlePageExtractor,.ArticleTemplatesExtractor,.CategoryLabelExtractor,.ExternalLinksExtractor,.GeoExtractor,.InfoboxExtractor,.InterLanguageLinksExtractor,.LabelExtractor,.PageIdExtractor,.PageLinksExtractor,.RedirectExtractor,.RevisionIdExtractor,.ProvenanceExtractor,.SkosCategoriesExtractor,.WikiPageLengthExtractor,.WikiPageOutDegreeExtractor  

# Language-specific extractors for Amharic
extractors.am=.MappingExtractor,.DisambiguationExtractor,.HomepageExtractor,.TopicalConceptsExtractor,.ImageExtractorNew,.CommonsResourceExtractor,.RedirectExtractor,.ArticleTemplatesExtractor,.LabelExtractor,.TemplateParameterExtractor,.InfoboxExtractor
```

---

### 5. Apply Configuration Changes
After updating configuration files, recompile the framework so the changes take effect:

```bash
cd ~/extraction-framework
mvn clean install
```

This ensures all modules are rebuilt with the new settings.
