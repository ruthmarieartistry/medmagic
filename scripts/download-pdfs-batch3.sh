#!/bin/bash

# Download MotherToBaby PDF fact sheets - Batch 3 (50 more PDFs)
# These can be uploaded to a knowledge base (Claude, GPT, etc.)

cd /Users/ruthellis/medsafe-app

mkdir -p pdfs/medications
mkdir -p pdfs/conditions
mkdir -p pdfs/vaccines
mkdir -p pdfs/substances
mkdir -p pdfs/skincare
mkdir -p pdfs/treatments

echo "Downloading MotherToBaby PDF fact sheets - Batch 3 (50 PDFs)..."

# More Antibiotics and Anti-infectives
curl -o "pdfs/medications/metronidazole.pdf" "https://mothertobaby.org/fact-sheet-pdfs/metronidazole/"
curl -o "pdfs/medications/trimethoprim.pdf" "https://mothertobaby.org/fact-sheet-pdfs/trimethoprim-sulfamethoxazole/"
curl -o "pdfs/medications/erythromycin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/erythromycin/"
curl -o "pdfs/medications/acyclovir.pdf" "https://mothertobaby.org/fact-sheet-pdfs/acyclovir-valacyclovir/"
curl -o "pdfs/medications/fluconazole.pdf" "https://mothertobaby.org/fact-sheet-pdfs/fluconazole/"

# More Psychiatric/Neurological
curl -o "pdfs/medications/lithium.pdf" "https://mothertobaby.org/fact-sheet-pdfs/lithium/"
curl -o "pdfs/medications/carbamazepine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/carbamazepine/"
curl -o "pdfs/medications/topiramate.pdf" "https://mothertobaby.org/fact-sheet-pdfs/topiramate/"
curl -o "pdfs/medications/gabapentin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/gabapentin/"
curl -o "pdfs/medications/quetiapine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/quetiapine/"
curl -o "pdfs/medications/aripiprazole.pdf" "https://mothertobaby.org/fact-sheet-pdfs/aripiprazole/"
curl -o "pdfs/medications/risperidone.pdf" "https://mothertobaby.org/fact-sheet-pdfs/risperidone/"
curl -o "pdfs/medications/olanzapine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/olanzapine/"
curl -o "pdfs/medications/clonazepam.pdf" "https://mothertobaby.org/fact-sheet-pdfs/benzodiazepines/"
curl -o "pdfs/medications/alprazolam.pdf" "https://mothertobaby.org/fact-sheet-pdfs/alprazolam-xanax/"

# Asthma/Respiratory
curl -o "pdfs/medications/albuterol.pdf" "https://mothertobaby.org/fact-sheet-pdfs/albuterol/"
curl -o "pdfs/medications/budesonide.pdf" "https://mothertobaby.org/fact-sheet-pdfs/budesonide/"
curl -o "pdfs/medications/montelukast.pdf" "https://mothertobaby.org/fact-sheet-pdfs/montelukast/"
curl -o "pdfs/medications/guaifenesin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/guaifenesin/"
curl -o "pdfs/medications/dextromethorphan.pdf" "https://mothertobaby.org/fact-sheet-pdfs/dextromethorphan/"

# Anticoagulants
curl -o "pdfs/medications/warfarin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/warfarin/"
curl -o "pdfs/medications/heparin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/heparin-low-molecular-weight-heparin/"
curl -o "pdfs/medications/aspirin-lowdose.pdf" "https://mothertobaby.org/fact-sheet-pdfs/low-dose-aspirin/"

# Autoimmune/Inflammatory
curl -o "pdfs/medications/hydroxychloroquine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/hydroxychloroquine/"
curl -o "pdfs/medications/azathioprine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/azathioprine/"
curl -o "pdfs/medications/methotrexate.pdf" "https://mothertobaby.org/fact-sheet-pdfs/methotrexate/"
curl -o "pdfs/medications/sulfasalazine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/sulfasalazine/"

# Birth Control/Hormones
curl -o "pdfs/medications/oral-contraceptives.pdf" "https://mothertobaby.org/fact-sheet-pdfs/oral-contraceptives-birth-control-pills/"
curl -o "pdfs/medications/progestin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/progestins/"
curl -o "pdfs/medications/estrogen.pdf" "https://mothertobaby.org/fact-sheet-pdfs/estrogen/"
curl -o "pdfs/medications/clomiphene.pdf" "https://mothertobaby.org/fact-sheet-pdfs/clomiphene/"

# Acne/Skincare
curl -o "pdfs/skincare/isotretinoin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/isotretinoin-accutane/"
curl -o "pdfs/skincare/tretinoin.pdf" "https://mothertobaby.org/fact-sheet-pdfs/tretinoin/"
curl -o "pdfs/skincare/benzoyl-peroxide.pdf" "https://mothertobaby.org/fact-sheet-pdfs/benzoyl-peroxide/"
curl -o "pdfs/skincare/salicylic-acid.pdf" "https://mothertobaby.org/fact-sheet-pdfs/salicylic-acid/"

# More Vaccines
curl -o "pdfs/vaccines/mmr.pdf" "https://mothertobaby.org/fact-sheet-pdfs/measles-mumps-rubella-mmr-vaccine/"
curl -o "pdfs/vaccines/varicella.pdf" "https://mothertobaby.org/fact-sheet-pdfs/varicella-chickenpox-vaccine/"
curl -o "pdfs/vaccines/hepatitis-b.pdf" "https://mothertobaby.org/fact-sheet-pdfs/hepatitis-b-vaccine/"
curl -o "pdfs/vaccines/hpv.pdf" "https://mothertobaby.org/fact-sheet-pdfs/human-papillomavirus-hpv-vaccine/"

# Substances
curl -o "pdfs/substances/nicotine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/cigarette-smoking/"
curl -o "pdfs/substances/cocaine.pdf" "https://mothertobaby.org/fact-sheet-pdfs/cocaine/"
curl -o "pdfs/substances/opioids.pdf" "https://mothertobaby.org/fact-sheet-pdfs/opioids/"
curl -o "pdfs/substances/amphetamines.pdf" "https://mothertobaby.org/fact-sheet-pdfs/amphetamines/"

# Treatments/Exposures
curl -o "pdfs/treatments/chemotherapy.pdf" "https://mothertobaby.org/fact-sheet-pdfs/chemotherapy/"
curl -o "pdfs/treatments/radiation.pdf" "https://mothertobaby.org/fact-sheet-pdfs/radiation/"
curl -o "pdfs/treatments/x-rays.pdf" "https://mothertobaby.org/fact-sheet-pdfs/x-rays/"
curl -o "pdfs/treatments/ct-scan.pdf" "https://mothertobaby.org/fact-sheet-pdfs/ct-scans/"
curl -o "pdfs/treatments/mri.pdf" "https://mothertobaby.org/fact-sheet-pdfs/magnetic-resonance-imaging-mri/"
curl -o "pdfs/treatments/dental-procedures.pdf" "https://mothertobaby.org/fact-sheet-pdfs/dental-care/"

echo "✅ Downloaded 50 more PDFs to ./pdfs/"
echo "Total PDFs now: $(find pdfs -name "*.pdf" | wc -l)"
