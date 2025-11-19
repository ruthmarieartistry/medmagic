#!/usr/bin/env python3
import csv
import json

# Read CSV file - Full dataset with 384 medications
csv_file = "/Users/ruthellis/Downloads/pregnancy_med_safety_MASTER_plus_derm_neuropsych_rheum_GIhep.csv"
output_file = "/Users/ruthellis/medsafe-app/src/data/medications.json"

medications = []

with open(csv_file, 'r', encoding='utf-8') as f:
    reader = csv.DictReader(f)
    for row in reader:
        medication = {
            "genericName": row['Generic_Name'].strip(),
            "brandNames": [b.strip() for b in row['Brand_Examples'].split(';')] if row['Brand_Examples'] else [],
            "drugClass": row['Drug_Class'].strip(),
            "pregnancyFlag": row['Pregnancy_Flag'].strip(),
            "mmTier": row['MM_Tier'].strip(),
            "notes": row['Notes_Short'].strip(),
            "sourceType": row['Source_Type'].strip(),
            "evidenceLevel": row['Evidence_Level'].strip(),
            # Create searchable display name
            "displayName": f"{row['Generic_Name'].strip()} ({row['Brand_Examples'].strip()})" if row['Brand_Examples'] else row['Generic_Name'].strip(),
            # Add alternative names for search
            "searchTerms": [row['Generic_Name'].strip().lower()] +
                          [b.strip().lower() for b in row['Brand_Examples'].split(';')] if row['Brand_Examples'] else [row['Generic_Name'].strip().lower()]
        }
        medications.append(medication)

# Sort by generic name
medications.sort(key=lambda x: x['genericName'].lower())

# Write to JSON
with open(output_file, 'w', encoding='utf-8') as f:
    json.dump(medications, f, indent=2, ensure_ascii=False)

print(f"✅ Converted {len(medications)} medications to JSON")
print(f"📁 Output file: {output_file}")
