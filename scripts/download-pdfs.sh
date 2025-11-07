#!/bin/bash

# Download MotherToBaby PDF fact sheets
# These can be uploaded to a knowledge base (Claude, GPT, etc.)

mkdir -p pdfs/medications
mkdir -p pdfs/conditions
mkdir -p pdfs/vaccines
mkdir -p pdfs/substances

echo "Downloading MotherToBaby PDF fact sheets..."

# Common Medications
curl -o "pdfs/medications/acetaminophen.pdf" "https://mothertobaby.org/fact-sheet-pdfs/acetaminophen-paracetamol/"
curl -o "pdfs/medications/ibuprofen.pdf" "https://mothertobaby.org/fact-sheet-pdfs/ibuprofen/"
curl -o "pdfs/medications/aspirin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/aspirin/"
curl -o "pdfs/medications/amoxicillin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/amoxicillin/"
curl -o "pdfs/medications/azithromycin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/azithromycin/"
curl -o "pdfs/medications/sertraline.pdf" "https://mothertobaby.org/fact-sheet-pdfs/sertraline-zoloft/"
curl -o "pdfs/medications/fluoxetine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/fluoxetine-prozac/"
curl -o "pdfs/medications/bupropion.pdf" "https://mothertobaby.org/fact-sheet-pdfs/bupropion/"
curl -o "pdfs/medications/metformin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/metformin/"
curl -o "pdfs/medications/levothyroxine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/levothyroxine/"
curl -o "pdfs/medications/prednisone.pdf" "https://mothertobaby.org/fact-sheet-pdfs/prednisone/"
curl -o "pdfs/medications/ondansetron.pdf" "https://mothertobaby.org/fact-sheet-pdfs/ondansetron-zofran/"
curl -o "pdfs/medications/loratadine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/loratadine-claritin/"
curl -o "pdfs/medications/cetirizine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/cetirizine/"
curl -o "pdfs/medications/omeprazole.pdf" "https://mothertobaby.org/fact-sheet-pdfs/omeprazole/"

# Conditions
curl -o "pdfs/conditions/diabetes.pdf" "https://mothertobaby.org/fact-sheet-pdfs/type-1-and-type-2-diabetes/"
curl -o "pdfs/conditions/asthma.pdf" "https://mothertobaby.org/fact-sheet-pdfs/asthma/"
curl -o "pdfs/conditions/depression.pdf" "https://mothertobaby.org/fact-sheet-pdfs/depression/"
curl -o "pdfs/conditions/anxiety.pdf" "https://mothertobaby.org/fact-sheet-pdfs/anxiety/"

# Vaccines
curl -o "pdfs/vaccines/covid19.pdf" "https://mothertobaby.org/fact-sheet-pdfs/covid-19-vaccine-mrna/"
curl -o "pdfs/vaccines/flu.pdf" "https://mothertobaby.org/fact-sheet-pdfs/seasonal-influenza-vaccine-flu-shot/"
curl -o "pdfs/vaccines/tdap.pdf" "https://mothertobaby.org/fact-sheet-pdfs/tetanus-diphtheria-and-pertussis-tdap-vaccine/"

# Substances
curl -o "pdfs/substances/alcohol.pdf" "https://mothertobaby.org/fact-sheet-pdfs/alcohol/"
curl -o "pdfs/substances/marijuana.pdf" "https://mothertobaby.org/fact-sheet-pdfs/marijuana-cannabis/"
curl -o "pdfs/substances/caffeine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/caffeine/"

echo "✅ Downloaded PDFs to ./pdfs/"
echo "You can now upload these to your knowledge base"
