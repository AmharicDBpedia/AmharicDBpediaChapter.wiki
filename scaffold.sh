#!/usr/bin/env bash
set -e

today="$(date +%Y-%m-%d)"

pages=(
"Home"
"Purpose of the Document"
"Overview of the Amharic DBpedia Initiative"

"Wikipedia Template and Pages"
"Creating a Wikipedia account"
"Creating Templates in Wikipedia"
"Creating Wikipedia pages with templates"
"Best practice for templates and pages"
"Summary of created templates and pages"

"DBpedia Mapping"
"Creating DBpedia account"
"Creating a mapping"
"Ontology classes and properties"
"Best practices for mapping"
"Summary of created mapping"

"DBpedia Extraction Framework"
"Prerequisites (Extraction Framework)"
"Installation (Extraction Framework)"
"Preparing the dumps"
"Configuration (Extraction Framework)"
"Running the extractions"
"Key notes on mapping usage"

"Mapping Statistics Generation"
"Prerequisites (Statistics)"
"Project setup (Statistics)"
"Running statistics generation"

"Querying the Data"
"Why Apache Jena Fuseki"
"Installation and setup (Fuseki)"
"Loading RDF data into Fuseki"
"Example queries"
"Notes and recommendations"
)

for title in "${pages[@]}"; do
  file="${title}.md"
  if [[ ! -f "$file" ]]; then
    cat > "$file" <<EOF
# ${title}

> Last updated: ${today}

## Overview
Briefly explain the purpose of **${title}** and how it fits the Amharic DBpedia initiative.

## Steps / Details
- [ ] Add your content here.

## See also
- [[Home]]
EOF
    echo "Created: $file"
  else
    echo "Exists:  $file (skipped)"
  fi
done

# Create a simple Home page if empty
if grep -q "^\s*$" Home.md 2>/dev/null; then
  cat > Home.md <<'EOF'
# Home

Welcome to the **Amharic DBpedia** wiki. Use the sidebar to navigate.

## Quick links
- [[Purpose of the Document]]
- [[Overview of the Amharic DBpedia Initiative]]

## Main areas
- [[Wikipedia Template and Pages]]
- [[DBpedia Mapping]]
- [[DBpedia Extraction Framework]]
- [[Mapping Statistics Generation]]
- [[Querying the Data]]
EOF
fi

echo "Scaffold complete."
