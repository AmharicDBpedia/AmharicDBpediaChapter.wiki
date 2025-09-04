> Last updated: 2025-09-04

Mappings in DBpedia are written in a structured wiki format that links template properties to ontology properties.

### Steps to create a mapping:

1. **Log in** to the DBpedia Mapping Wiki.

2. **Navigate to the page** of the template you want to map.  
   Example:  
   [https://mappings.dbpedia.org/index.php/Mapping_am:የዩኒቨርሲቲ_መረጃ](https://mappings.dbpedia.org/index.php/Mapping_am:%Eየዩኒቨርሲቲ_መረጃ)  
   *(This is for the Amharic University template.)*
   ![dbpedia_mapping_creation_1](https://github.com/AmharicDBpedia/AmharicDBpedia/blob/main/images/dbpedia_mapping_creation_1.png)

3. Click **Edit** and add the mapping definition using `TemplateMapping`.  
   Example:

<pre>
{{TemplateMapping
  | mapToClass = University
  | mappings =
    {{PropertyMapping | templateProperty = ስም | ontologyProperty = foaf:name }}
    {{PropertyMapping | templateProperty = የተማሪዎች_ብዛት | ontologyProperty = numberOfStudents }}
    {{PropertyMapping | templateProperty = የሠራተኞች_ብዛት | ontologyProperty = numberOfStaff }}
    {{PropertyMapping | templateProperty = የተመሠረተበት_ዓመት | ontologyProperty = established }}
    {{PropertyMapping | templateProperty = አይነት | ontologyProperty = type }}
    {{PropertyMapping | templateProperty = ከተማ | ontologyProperty = city }}
    {{PropertyMapping | templateProperty = ሀገር | ontologyProperty = country }}
    {{PropertyMapping | templateProperty = ፕሬዚዳንት | ontologyProperty = president }}
    {{PropertyMapping | templateProperty = ካምፓስ | ontologyProperty = campus }}
    {{PropertyMapping | templateProperty = ድህረ_ገፅ | ontologyProperty = foaf:homepage }}
}}
</pre>

   ![dbpedia_mapping_creation_2](https://github.com/AmharicDBpedia/AmharicDBpedia/blob/main/images/dbpedia_mapping_creation_2.png)

4. **Save your changes** with a meaningful edit summary.

5. The mapping will now be available for extraction when running the **DBpedia Extraction Framework**.
