#!/bin/bash

# Download MotherToBaby PDF fact sheets - Batch 2
# These can be uploaded to a knowledge base (Claude, GPT, etc.)

cd /Users/ruthellis/medsafe-app

mkdir -p pdfs/medications
mkdir -p pdfs/conditions
mkdir -p pdfs/vaccines
mkdir -p pdfs/substances
mkdir -p pdfs/hormones

echo "Downloading MotherToBaby PDF fact sheets - Batch 2..."

# More Common Medications
curl -o "pdfs/medications/naproxen.pdf" "https://mothertobaby.org/fact-sheet-pdfs/naproxen/"
curl -o "pdfs/medications/hydrocodone.pdf" "https://mothertobaby.org/fact-sheet-pdfs/hydrocodone/"
curl -o "pdfs/medications/codeine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/codeine/"
curl -o "pdfs/medications/morphine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/morphine/"
curl -o "pdfs/medications/diphenhydramine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/diphenhydramine-benadryl/"
curl -o "pdfs/medications/ranitidine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/ranitidine/"
curl -o "pdfs/medications/penicillin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/penicillin/"
curl -o "pdfs/medications/cephalexin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/cephalosporins/"
curl -o "pdfs/medications/doxycycline.pdf" "https://mothertobaby.org/fact-sheet-pdfs/tetracyclines/"
curl -o "pdfs/medications/ciprofloxacin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/fluoroquinolones/"
curl -o "pdfs/medications/clindamycin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/clindamycin/"
curl -o "pdfs/medications/nitrofurantoin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/nitrofurantoin/"

# Psychiatric Medications
curl -o "pdfs/medications/escitalopram.pdf" "https://mothertobaby.org/fact-sheet-pdfs/escitalopram-lexapro/"
curl -o "pdfs/medications/citalopram.pdf" "https://mothertobaby.org/fact-sheet-pdfs/citalopram-celexa/"
curl -o "pdfs/medications/paroxetine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/paroxetine-paxil/"
curl -o "pdfs/medications/venlafaxine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/venlafaxine/"
curl -o "pdfs/medications/duloxetine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/duloxetine/"
curl -o "pdfs/medications/lamotrigine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/lamotrigine/"
curl -o "pdfs/medications/valproic-acid.pdf" "https://mothertobaby.org/fact-sheet-pdfs/valproic-acid/"

# Diabetes/Insulin
curl -o "pdfs/medications/insulin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/insulin/"
curl -o "pdfs/medications/glyburide.pdf" "https://mothertobaby.org/fact-sheet-pdfs/glyburide/"

# Blood Pressure
curl -o "pdfs/medications/labetalol.pdf" "https://mothertobaby.org/fact-sheet-pdfs/labetalol/"
curl -o "pdfs/medications/nifedipine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/nifedipine/"

# Thyroid
curl -o "pdfs/medications/methimazole.pdf" "https://mothertobaby.org/fact-sheet-pdfs/methimazole/"
curl -o "pdfs/medications/propylthiouracil.pdf" "https://mothertobaby.org/fact-sheet-pdfs/propylthiouracil/"

echo "✅ Downloaded 25 more PDFs to ./pdfs/"
echo "Total PDFs now: $(find pdfs -name "*.pdf" | wc -l)"
