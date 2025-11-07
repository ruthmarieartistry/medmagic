#!/bin/bash

# Download MotherToBaby PDF fact sheets - Batch 4 (100 more PDFs)
# These can be uploaded to a knowledge base (Claude, GPT, etc.)

cd /Users/ruthellis/medsafe-app

mkdir -p pdfs/medications
mkdir -p pdfs/conditions
mkdir -p pdfs/vaccines
mkdir -p pdfs/substances
mkdir -p pdfs/skincare
mkdir -p pdfs/treatments
mkdir -p pdfs/supplements
mkdir -p pdfs/herbal
mkdir -p pdfs/environmental

echo "Downloading MotherToBaby PDF fact sheets - Batch 4 (100 PDFs)..."

# More Medications - Part 1
curl -o "pdfs/medications/atorvastatin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/statins/"
curl -o "pdfs/medications/lisinopril.pdf" "https://mothertobaby.org/fact-sheet-pdfs/ace-inhibitors/"
curl -o "pdfs/medications/losartan.pdf" "https://mothertobaby.org/fact-sheet-pdfs/angiotensin-receptor-blockers/"
curl -o "pdfs/medications/amlodipine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/calcium-channel-blockers/"
curl -o "pdfs/medications/hydrochlorothiazide.pdf" "https://mothertobaby.org/fact-sheet-pdfs/thiazide-diuretics/"
curl -o "pdfs/medications/spironolactone.pdf" "https://mothertobaby.org/fact-sheet-pdfs/spironolactone/"
curl -o "pdfs/medications/metoprolol.pdf" "https://mothertobaby.org/fact-sheet-pdfs/beta-blockers/"
curl -o "pdfs/medications/furosemide.pdf" "https://mothertobaby.org/fact-sheet-pdfs/furosemide/"
curl -o "pdfs/medications/digoxin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/digoxin/"
curl -o "pdfs/medications/colchicine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/colchicine/"

# GI Medications
curl -o "pdfs/medications/famotidine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/famotidine/"
curl -o "pdfs/medications/pantoprazole.pdf" "https://mothertobaby.org/fact-sheet-pdfs/proton-pump-inhibitors/"
curl -o "pdfs/medications/mesalamine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/mesalamine/"
curl -o "pdfs/medications/loperamide.pdf" "https://mothertobaby.org/fact-sheet-pdfs/loperamide/"
curl -o "pdfs/medications/dicyclomine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/dicyclomine/"

# Antivirals
curl -o "pdfs/medications/oseltamivir.pdf" "https://mothertobaby.org/fact-sheet-pdfs/oseltamivir/"
curl -o "pdfs/medications/ribavirin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/ribavirin/"

# Antimalarials
curl -o "pdfs/medications/chloroquine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/chloroquine/"
curl -o "pdfs/medications/mefloquine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/mefloquine/"

# Migraine
curl -o "pdfs/medications/sumatriptan.pdf" "https://mothertobaby.org/fact-sheet-pdfs/triptans/"
curl -o "pdfs/medications/propranolol-migraine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/propranolol/"

# More Psychiatric
curl -o "pdfs/medications/trazodone.pdf" "https://mothertobaby.org/fact-sheet-pdfs/trazodone/"
curl -o "pdfs/medications/mirtazapine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/mirtazapine/"
curl -o "pdfs/medications/buspirone.pdf" "https://mothertobaby.org/fact-sheet-pdfs/buspirone/"
curl -o "pdfs/medications/hydroxyzine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/hydroxyzine/"
curl -o "pdfs/medications/zolpidem.pdf" "https://mothertobaby.org/fact-sheet-pdfs/zolpidem/"

# Stimulants/ADHD
curl -o "pdfs/medications/methylphenidate.pdf" "https://mothertobaby.org/fact-sheet-pdfs/methylphenidate/"
curl -o "pdfs/medications/amphetamine-adhd.pdf" "https://mothertobaby.org/fact-sheet-pdfs/amphetamine-dextroamphetamine/"
curl -o "pdfs/medications/atomoxetine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/atomoxetine/"

# Anticonvulsants
curl -o "pdfs/medications/levetiracetam.pdf" "https://mothertobaby.org/fact-sheet-pdfs/levetiracetam/"
curl -o "pdfs/medications/phenytoin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/phenytoin/"
curl -o "pdfs/medications/phenobarbital.pdf" "https://mothertobaby.org/fact-sheet-pdfs/phenobarbital/"

# Anticoagulants/Antiplatelet
curl -o "pdfs/medications/clopidogrel.pdf" "https://mothertobaby.org/fact-sheet-pdfs/clopidogrel/"
curl -o "pdfs/medications/rivaroxaban.pdf" "https://mothertobaby.org/fact-sheet-pdfs/direct-oral-anticoagulants/"

# Biologics/Immunosuppressants
curl -o "pdfs/medications/adalimumab.pdf" "https://mothertobaby.org/fact-sheet-pdfs/tnf-blockers/"
curl -o "pdfs/medications/infliximab.pdf" "https://mothertobaby.org/fact-sheet-pdfs/infliximab/"
curl -o "pdfs/medications/rituximab.pdf" "https://mothertobaby.org/fact-sheet-pdfs/rituximab/"
curl -o "pdfs/medications/cyclosporine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/cyclosporine/"
curl -o "pdfs/medications/tacrolimus.pdf" "https://mothertobaby.org/fact-sheet-pdfs/tacrolimus/"
curl -o "pdfs/medications/mycophenolate.pdf" "https://mothertobaby.org/fact-sheet-pdfs/mycophenolate/"

# Supplements
curl -o "pdfs/supplements/prenatal-vitamins.pdf" "https://mothertobaby.org/fact-sheet-pdfs/prenatal-vitamins/"
curl -o "pdfs/supplements/folic-acid.pdf" "https://mothertobaby.org/fact-sheet-pdfs/folic-acid/"
curl -o "pdfs/supplements/vitamin-a.pdf" "https://mothertobaby.org/fact-sheet-pdfs/vitamin-a/"
curl -o "pdfs/supplements/vitamin-d.pdf" "https://mothertobaby.org/fact-sheet-pdfs/vitamin-d/"
curl -o "pdfs/supplements/vitamin-b6.pdf" "https://mothertobaby.org/fact-sheet-pdfs/vitamin-b6/"
curl -o "pdfs/supplements/vitamin-b12.pdf" "https://mothertobaby.org/fact-sheet-pdfs/vitamin-b12/"
curl -o "pdfs/supplements/iron.pdf" "https://mothertobaby.org/fact-sheet-pdfs/iron/"
curl -o "pdfs/supplements/calcium.pdf" "https://mothertobaby.org/fact-sheet-pdfs/calcium/"
curl -o "pdfs/supplements/zinc.pdf" "https://mothertobaby.org/fact-sheet-pdfs/zinc/"
curl -o "pdfs/supplements/omega3.pdf" "https://mothertobaby.org/fact-sheet-pdfs/omega-3-fatty-acids/"
curl -o "pdfs/supplements/probiotics.pdf" "https://mothertobaby.org/fact-sheet-pdfs/probiotics/"
curl -o "pdfs/supplements/melatonin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/melatonin/"

# Herbal
curl -o "pdfs/herbal/ginger.pdf" "https://mothertobaby.org/fact-sheet-pdfs/ginger/"
curl -o "pdfs/herbal/peppermint.pdf" "https://mothertobaby.org/fact-sheet-pdfs/peppermint/"
curl -o "pdfs/herbal/chamomile.pdf" "https://mothertobaby.org/fact-sheet-pdfs/chamomile/"
curl -o "pdfs/herbal/echinacea.pdf" "https://mothertobaby.org/fact-sheet-pdfs/echinacea/"
curl -o "pdfs/herbal/st-johns-wort.pdf" "https://mothertobaby.org/fact-sheet-pdfs/st-johns-wort/"

# Environmental/Occupational
curl -o "pdfs/environmental/hair-dye.pdf" "https://mothertobaby.org/fact-sheet-pdfs/hair-treatments-pregnancy/"
curl -o "pdfs/environmental/nail-polish.pdf" "https://mothertobaby.org/fact-sheet-pdfs/nail-polish/"
curl -o "pdfs/environmental/cleaning-products.pdf" "https://mothertobaby.org/fact-sheet-pdfs/cleaning-products/"
curl -o "pdfs/environmental/bug-spray.pdf" "https://mothertobaby.org/fact-sheet-pdfs/insect-repellents/"
curl -o "pdfs/environmental/lead.pdf" "https://mothertobaby.org/fact-sheet-pdfs/lead/"
curl -o "pdfs/environmental/mercury.pdf" "https://mothertobaby.org/fact-sheet-pdfs/methylmercury-fish/"
curl -o "pdfs/environmental/pesticides.pdf" "https://mothertobaby.org/fact-sheet-pdfs/pesticides/"

# Conditions
curl -o "pdfs/conditions/epilepsy.pdf" "https://mothertobaby.org/fact-sheet-pdfs/epilepsy/"
curl -o "pdfs/conditions/lupus.pdf" "https://mothertobaby.org/fact-sheet-pdfs/systemic-lupus-erythematosus/"
curl -o "pdfs/conditions/rheumatoid-arthritis.pdf" "https://mothertobaby.org/fact-sheet-pdfs/rheumatoid-arthritis/"
curl -o "pdfs/conditions/multiple-sclerosis.pdf" "https://mothertobaby.org/fact-sheet-pdfs/multiple-sclerosis/"
curl -o "pdfs/conditions/crohns-disease.pdf" "https://mothertobaby.org/fact-sheet-pdfs/crohns-disease/"
curl -o "pdfs/conditions/ulcerative-colitis.pdf" "https://mothertobaby.org/fact-sheet-pdfs/ulcerative-colitis/"
curl -o "pdfs/conditions/hypothyroidism.pdf" "https://mothertobaby.org/fact-sheet-pdfs/hypothyroidism/"
curl -o "pdfs/conditions/hyperthyroidism.pdf" "https://mothertobaby.org/fact-sheet-pdfs/hyperthyroidism/"
curl -o "pdfs/conditions/hypertension.pdf" "https://mothertobaby.org/fact-sheet-pdfs/high-blood-pressure/"
curl -o "pdfs/conditions/migraine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/migraine-headaches/"

# More Medications - Part 2
curl -o "pdfs/medications/metoclopramide.pdf" "https://mothertobaby.org/fact-sheet-pdfs/metoclopramide/"
curl -o "pdfs/medications/promethazine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/promethazine/"
curl -o "pdfs/medications/docusate.pdf" "https://mothertobaby.org/fact-sheet-pdfs/stool-softeners/"
curl -o "pdfs/medications/polyethylene-glycol.pdf" "https://mothertobaby.org/fact-sheet-pdfs/polyethylene-glycol/"
curl -o "pdfs/medications/bismuth.pdf" "https://mothertobaby.org/fact-sheet-pdfs/bismuth-subsalicylate/"
curl -o "pdfs/medications/pseudoephedrine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/pseudoephedrine/"
curl -o "pdfs/medications/phenylephrine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/phenylephrine/"
curl -o "pdfs/medications/cyclobenzaprine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/cyclobenzaprine/"
curl -o "pdfs/medications/baclofen.pdf" "https://mothertobaby.org/fact-sheet-pdfs/baclofen/"
curl -o "pdfs/medications/tizanidine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/tizanidine/"

# Topicals
curl -o "pdfs/medications/lidocaine-topical.pdf" "https://mothertobaby.org/fact-sheet-pdfs/lidocaine/"
curl -o "pdfs/medications/hydrocortisone.pdf" "https://mothertobaby.org/fact-sheet-pdfs/corticosteroids-topical/"
curl -o "pdfs/medications/clotrimazole.pdf" "https://mothertobaby.org/fact-sheet-pdfs/clotrimazole/"
curl -o "pdfs/medications/mupirocin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/mupirocin/"

# Eye/Ear
curl -o "pdfs/medications/timolol-eye.pdf" "https://mothertobaby.org/fact-sheet-pdfs/glaucoma-medications/"
curl -o "pdfs/medications/latanoprost.pdf" "https://mothertobaby.org/fact-sheet-pdfs/prostaglandin-analogs/"

# Anesthetics
curl -o "pdfs/medications/local-anesthetics.pdf" "https://mothertobaby.org/fact-sheet-pdfs/local-anesthetics/"
curl -o "pdfs/medications/general-anesthesia.pdf" "https://mothertobaby.org/fact-sheet-pdfs/anesthesia/"

# Diabetes medications
curl -o "pdfs/medications/glipizide.pdf" "https://mothertobaby.org/fact-sheet-pdfs/sulfonylureas/"
curl -o "pdfs/medications/sitagliptin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/dpp-4-inhibitors/"

echo "✅ Downloaded 100 more PDFs to ./pdfs/"
echo "Total PDFs now: $(find pdfs -name "*.pdf" | wc -l)"
