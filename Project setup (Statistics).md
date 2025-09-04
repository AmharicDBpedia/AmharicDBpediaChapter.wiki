> Last updated: 2025-09-04

Navigate to the server module: 
```bash
cd ~/extraction-framework/server
```

**Configure Properties**

Edit server.default.properties with the following key settings:

```bash
base-dir=.
statisticsDir=src/main/statistics
languages=am,ro
mappings=../mappings
ontology=../ontology.xml2

```

Edit pom.xml with the following key settings:
```bash
    <launcher>
        <id>stats</id>      
        ... 
        <args>
        <arg>/home/user_name/dumps/am</arg><!-- Language: am -->
        <arg>extraction-framework/server/src/main/statistics</arg> 
        <arg>.bz2</arg>
        <arg>true</arg>
        <arg>am,ro</arg>                               
    </args>
    </launcher>
```
Ensure your dump directory contains:
- amwiki-*-redirects.ttl.bz2
- amwiki-*-article-templates.ttl.bz2
- amwiki-*-template-parameters.ttl.bz2
- amwiki-*-infobox-test.ttl.bz2 (later, we use amwiki-*-infobox-properties.ttl.bz2) 