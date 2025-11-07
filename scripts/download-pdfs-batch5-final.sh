#!/bin/bash

# Download MotherToBaby PDF fact sheets - Batch 5+ (All remaining PDFs)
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
mkdir -p pdfs/infectious-diseases
mkdir -p pdfs/cancer-meds
mkdir -p pdfs/reproductive

echo "Downloading MotherToBaby PDF fact sheets - Final Batch (All Remaining)..."

# More Cancer/Chemotherapy
curl -o "pdfs/cancer-meds/tamoxifen.pdf" "https://mothertobaby.org/fact-sheet-pdfs/tamoxifen/"
curl -o "pdfs/cancer-meds/letrozole.pdf" "https://mothertobaby.org/fact-sheet-pdfs/aromatase-inhibitors/"

# Infectious Diseases
curl -o "pdfs/infectious-diseases/hiv.pdf" "https://mothertobaby.org/fact-sheet-pdfs/hiv-aids/"
curl -o "pdfs/infectious-diseases/hepatitis-b.pdf" "https://mothertobaby.org/fact-sheet-pdfs/hepatitis-b/"
curl -o "pdfs/infectious-diseases/hepatitis-c.pdf" "https://mothertobaby.org/fact-sheet-pdfs/hepatitis-c/"
curl -o "pdfs/infectious-diseases/herpes.pdf" "https://mothertobaby.org/fact-sheet-pdfs/herpes-simplex/"
curl -o "pdfs/infectious-diseases/chickenpox.pdf" "https://mothertobaby.org/fact-sheet-pdfs/varicella-chickenpox/"
curl -o "pdfs/infectious-diseases/zika.pdf" "https://mothertobaby.org/fact-sheet-pdfs/zika-virus/"
curl -o "pdfs/infectious-diseases/cytomegalovirus.pdf" "https://mothertobaby.org/fact-sheet-pdfs/cytomegalovirus/"
curl -o "pdfs/infectious-diseases/toxoplasmosis.pdf" "https://mothertobaby.org/fact-sheet-pdfs/toxoplasmosis/"
curl -o "pdfs/infectious-diseases/fifth-disease.pdf" "https://mothertobaby.org/fact-sheet-pdfs/fifth-disease-parvovirus-b19/"
curl -o "pdfs/infectious-diseases/listeria.pdf" "https://mothertobaby.org/fact-sheet-pdfs/listeria/"

# Reproductive/Fertility
curl -o "pdfs/reproductive/ivf.pdf" "https://mothertobaby.org/fact-sheet-pdfs/in-vitro-fertilization/"
curl -o "pdfs/reproductive/spermicide.pdf" "https://mothertobaby.org/fact-sheet-pdfs/spermicides/"
curl -o "pdfs/reproductive/emergency-contraception.pdf" "https://mothertobaby.org/fact-sheet-pdfs/emergency-contraception/"
curl -o "pdfs/reproductive/progesterone.pdf" "https://mothertobaby.org/fact-sheet-pdfs/progesterone/"
curl -o "pdfs/reproductive/testosterone.pdf" "https://mothertobaby.org/fact-sheet-pdfs/testosterone/"

# More Medications - Diabetes
curl -o "pdfs/medications/empagliflozin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/sglt2-inhibitors/"
curl -o "pdfs/medications/liraglutide.pdf" "https://mothertobaby.org/fact-sheet-pdfs/glp-1-agonists/"

# More Psychiatric
curl -o "pdfs/medications/haloperidol.pdf" "https://mothertobaby.org/fact-sheet-pdfs/haloperidol/"
curl -o "pdfs/medications/clozapine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/clozapine/"
curl -o "pdfs/medications/ziprasidone.pdf" "https://mothertobaby.org/fact-sheet-pdfs/ziprasidone/"
curl -o "pdfs/medications/lurasidone.pdf" "https://mothertobaby.org/fact-sheet-pdfs/lurasidone/"

# Antifungals
curl -o "pdfs/medications/terbinafine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/terbinafine/"
curl -o "pdfs/medications/ketoconazole.pdf" "https://mothertobaby.org/fact-sheet-pdfs/ketoconazole/"
curl -o "pdfs/medications/miconazole.pdf" "https://mothertobaby.org/fact-sheet-pdfs/azole-antifungals/"

# Antiparasitics
curl -o "pdfs/medications/ivermectin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/ivermectin/"
curl -o "pdfs/medications/permethrin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/permethrin/"
curl -o "pdfs/medications/mebendazole.pdf" "https://mothertobaby.org/fact-sheet-pdfs/mebendazole/"

# Urological
curl -o "pdfs/medications/finasteride.pdf" "https://mothertobaby.org/fact-sheet-pdfs/finasteride/"
curl -o "pdfs/medications/dutasteride.pdf" "https://mothertobaby.org/fact-sheet-pdfs/dutasteride/"
curl -o "pdfs/medications/tamsulosin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/alpha-blockers/"

# Osteoporosis
curl -o "pdfs/medications/alendronate.pdf" "https://mothertobaby.org/fact-sheet-pdfs/bisphosphonates/"
curl -o "pdfs/medications/denosumab.pdf" "https://mothertobaby.org/fact-sheet-pdfs/denosumab/"

# Ophthalmic
curl -o "pdfs/medications/brimonidine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/brimonidine/"

# Narcolepsy/Sleep
curl -o "pdfs/medications/modafinil.pdf" "https://mothertobaby.org/fact-sheet-pdfs/modafinil/"
curl -o "pdfs/medications/sodium-oxybate.pdf" "https://mothertobaby.org/fact-sheet-pdfs/sodium-oxybate/"

# Weight Loss
curl -o "pdfs/medications/orlistat.pdf" "https://mothertobaby.org/fact-sheet-pdfs/orlistat/"
curl -o "pdfs/medications/phentermine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/phentermine/"

# Gout
curl -o "pdfs/medications/allopurinol.pdf" "https://mothertobaby.org/fact-sheet-pdfs/allopurinol/"
curl -o "pdfs/medications/febuxostat.pdf" "https://mothertobaby.org/fact-sheet-pdfs/febuxostat/"

# Parkinson's
curl -o "pdfs/medications/levodopa.pdf" "https://mothertobaby.org/fact-sheet-pdfs/levodopa-carbidopa/"
curl -o "pdfs/medications/pramipexole.pdf" "https://mothertobaby.org/fact-sheet-pdfs/dopamine-agonists/"

# Alzheimer's/Dementia
curl -o "pdfs/medications/donepezil.pdf" "https://mothertobaby.org/fact-sheet-pdfs/cholinesterase-inhibitors/"
curl -o "pdfs/medications/memantine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/memantine/"

# Smoking Cessation
curl -o "pdfs/medications/varenicline.pdf" "https://mothertobaby.org/fact-sheet-pdfs/varenicline/"
curl -o "pdfs/medications/nicotine-replacement.pdf" "https://mothertobaby.org/fact-sheet-pdfs/nicotine-replacement-therapy/"

# More Biologics
curl -o "pdfs/medications/etanercept.pdf" "https://mothertobaby.org/fact-sheet-pdfs/etanercept/"
curl -o "pdfs/medications/ustekinumab.pdf" "https://mothertobaby.org/fact-sheet-pdfs/ustekinumab/"
curl -o "pdfs/medications/secukinumab.pdf" "https://mothertobaby.org/fact-sheet-pdfs/il-17-inhibitors/"
curl -o "pdfs/medications/tocilizumab.pdf" "https://mothertobaby.org/fact-sheet-pdfs/tocilizumab/"

# Antihistamines
curl -o "pdfs/medications/fexofenadine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/fexofenadine/"
curl -o "pdfs/medications/desloratadine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/desloratadine/"
curl -o "pdfs/medications/levocetirizine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/levocetirizine/"

# Cystic Fibrosis
curl -o "pdfs/medications/ivacaftor.pdf" "https://mothertobaby.org/fact-sheet-pdfs/cftr-modulators/"

# Anti-nausea
curl -o "pdfs/medications/doxylamine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/doxylamine-pyridoxine/"
curl -o "pdfs/medications/scopolamine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/scopolamine/"

# Muscle Relaxants
curl -o "pdfs/medications/carisoprodol.pdf" "https://mothertobaby.org/fact-sheet-pdfs/carisoprodol/"
curl -o "pdfs/medications/methocarbamol.pdf" "https://mothertobaby.org/fact-sheet-pdfs/methocarbamol/"

# Overactive Bladder
curl -o "pdfs/medications/oxybutynin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/antimuscarinics/"
curl -o "pdfs/medications/mirabegron.pdf" "https://mothertobaby.org/fact-sheet-pdfs/mirabegron/"

# Acne (Oral)
curl -o "pdfs/medications/doxycycline-acne.pdf" "https://mothertobaby.org/fact-sheet-pdfs/doxycycline/"
curl -o "pdfs/medications/spironolactone-acne.pdf" "https://mothertobaby.org/fact-sheet-pdfs/spironolactone-for-acne/"

# Rosacea
curl -o "pdfs/skincare/metronidazole-topical.pdf" "https://mothertobaby.org/fact-sheet-pdfs/metronidazole-topical/"
curl -o "pdfs/skincare/azelaic-acid.pdf" "https://mothertobaby.org/fact-sheet-pdfs/azelaic-acid/"

# Eczema/Dermatitis
curl -o "pdfs/skincare/tacrolimus-topical.pdf" "https://mothertobaby.org/fact-sheet-pdfs/tacrolimus-topical/"
curl -o "pdfs/skincare/pimecrolimus.pdf" "https://mothertobaby.org/fact-sheet-pdfs/pimecrolimus/"

# Psoriasis
curl -o "pdfs/skincare/coal-tar.pdf" "https://mothertobaby.org/fact-sheet-pdfs/coal-tar/"
curl -o "pdfs/skincare/calcipotriene.pdf" "https://mothertobaby.org/fact-sheet-pdfs/calcipotriene/"

# More Environmental
curl -o "pdfs/environmental/formaldehyde.pdf" "https://mothertobaby.org/fact-sheet-pdfs/formaldehyde/"
curl -o "pdfs/environmental/bpa.pdf" "https://mothertobaby.org/fact-sheet-pdfs/bisphenol-a/"
curl -o "pdfs/environmental/phthalates.pdf" "https://mothertobaby.org/fact-sheet-pdfs/phthalates/"
curl -o "pdfs/environmental/sunscreen.pdf" "https://mothertobaby.org/fact-sheet-pdfs/sunscreens/"
curl -o "pdfs/environmental/hot-tubs.pdf" "https://mothertobaby.org/fact-sheet-pdfs/hot-tubs-saunas/"
curl -o "pdfs/environmental/cats.pdf" "https://mothertobaby.org/fact-sheet-pdfs/cats/"

# More Herbal
curl -o "pdfs/herbal/cbd.pdf" "https://mothertobaby.org/fact-sheet-pdfs/cannabidiol-cbd/"
curl -o "pdfs/herbal/kratom.pdf" "https://mothertobaby.org/fact-sheet-pdfs/kratom/"
curl -o "pdfs/herbal/kava.pdf" "https://mothertobaby.org/fact-sheet-pdfs/kava/"
curl -o "pdfs/herbal/black-cohosh.pdf" "https://mothertobaby.org/fact-sheet-pdfs/black-cohosh/"
curl -o "pdfs/herbal/evening-primrose.pdf" "https://mothertobaby.org/fact-sheet-pdfs/evening-primrose-oil/"

# More Conditions
curl -o "pdfs/conditions/bipolar-disorder.pdf" "https://mothertobaby.org/fact-sheet-pdfs/bipolar-disorder/"
curl -o "pdfs/conditions/schizophrenia.pdf" "https://mothertobaby.org/fact-sheet-pdfs/schizophrenia/"
curl -o "pdfs/conditions/celiac-disease.pdf" "https://mothertobaby.org/fact-sheet-pdfs/celiac-disease/"
curl -o "pdfs/conditions/psoriasis-condition.pdf" "https://mothertobaby.org/fact-sheet-pdfs/psoriasis/"
curl -o "pdfs/conditions/obesity.pdf" "https://mothertobaby.org/fact-sheet-pdfs/obesity/"

# Antidiarrheals
curl -o "pdfs/medications/rifaximin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/rifaximin/"

# Antiemetics
curl -o "pdfs/medications/aprepitant.pdf" "https://mothertobaby.org/fact-sheet-pdfs/nk1-antagonists/"

# HPV Treatment
curl -o "pdfs/medications/imiquimod.pdf" "https://mothertobaby.org/fact-sheet-pdfs/imiquimod/"

# Botox
curl -o "pdfs/treatments/botox.pdf" "https://mothertobaby.org/fact-sheet-pdfs/botulinum-toxin/"

# Tattoos/Piercings
curl -o "pdfs/treatments/tattoos.pdf" "https://mothertobaby.org/fact-sheet-pdfs/tattoos/"
curl -o "pdfs/treatments/piercings.pdf" "https://mothertobaby.org/fact-sheet-pdfs/body-piercing/"

# More Vaccines
curl -o "pdfs/vaccines/rsv.pdf" "https://mothertobaby.org/fact-sheet-pdfs/rsv-vaccine/"
curl -o "pdfs/vaccines/pneumococcal.pdf" "https://mothertobaby.org/fact-sheet-pdfs/pneumococcal-vaccines/"
curl -o "pdfs/vaccines/meningococcal.pdf" "https://mothertobaby.org/fact-sheet-pdfs/meningococcal-vaccines/"
curl -o "pdfs/vaccines/shingles.pdf" "https://mothertobaby.org/fact-sheet-pdfs/shingles-vaccine/"

# General Topics
curl -o "pdfs/treatments/paternal-exposures.pdf" "https://mothertobaby.org/fact-sheet-pdfs/paternal-exposures/"
curl -o "pdfs/treatments/breastfeeding-medications.pdf" "https://mothertobaby.org/fact-sheet-pdfs/medications-and-breastfeeding/"
curl -o "pdfs/treatments/fever.pdf" "https://mothertobaby.org/fact-sheet-pdfs/fevers/"

echo "✅ Downloaded all remaining PDFs!"
echo "Total PDFs now: $(find pdfs -name "*.pdf" | wc -l)"
