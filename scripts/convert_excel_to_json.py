#!/usr/bin/env python3
import pandas as pd
import json

# Read Excel file with 491 medications
excel_file = "/Users/ruthellis/Downloads/MediMagic/MedsinPregnancy.xlsx"
output_file = "/Users/ruthellis/medsafe-app/src/data/medications.json"

# Read the Excel file - the first row contains the actual headers
df = pd.read_excel(excel_file, header=0)

# The actual column names are in the first row, so we need to reset
df.columns = df.iloc[0]
df = df[1:].reset_index(drop=True)

print(f"Columns: {list(df.columns)}")
print(f"Total medications: {len(df)}")

medications = []

for _, row in df.iterrows():
    # Skip empty rows
    if pd.isna(row['Generic_Name']):
        continue

    brand_names = []
    if pd.notna(row['Brand_Examples']) and str(row['Brand_Examples']).strip():
        brand_names = [b.strip() for b in str(row['Brand_Examples']).split(';')]

    medication = {
        "genericName": str(row['Generic_Name']).strip(),
        "brandNames": brand_names,
        "drugClass": str(row['Drug_Class']).strip() if pd.notna(row['Drug_Class']) else "",
        "pregnancyFlag": str(row['Pregnancy_Flag']).strip() if pd.notna(row['Pregnancy_Flag']) else "",
        "mmTier": str(row['MM_Tier']).strip() if pd.notna(row['MM_Tier']) else "MM2",
        "notes": str(row['Notes_Short']).strip() if pd.notna(row['Notes_Short']) else "",
        "sourceType": str(row['Source_Type']).strip() if pd.notna(row['Source_Type']) else "",
        "evidenceLevel": str(row['Evidence_Level']).strip() if pd.notna(row['Evidence_Level']) else "",
        # Create searchable display name
        "displayName": f"{str(row['Generic_Name']).strip()} ({str(row['Brand_Examples']).strip()})" if pd.notna(row['Brand_Examples']) and str(row['Brand_Examples']).strip() else str(row['Generic_Name']).strip(),
        # Add alternative names for search
        "searchTerms": [str(row['Generic_Name']).strip().lower()] +
                      [b.strip().lower() for b in str(row['Brand_Examples']).split(';') if pd.notna(row['Brand_Examples']) and str(row['Brand_Examples']).strip()]
    }
    medications.append(medication)

# Sort by generic name
medications.sort(key=lambda x: x['genericName'].lower())

# Write to JSON
with open(output_file, 'w', encoding='utf-8') as f:
    json.dump(medications, f, indent=2, ensure_ascii=False)

print(f"✅ Converted {len(medications)} medications to JSON")
print(f"📁 Output file: {output_file}")

# Count by tier
tiers = {'MM1': 0, 'MM2': 0, 'MM3': 0}
for med in medications:
    tier = med['mmTier']
    if tier in tiers:
        tiers[tier] += 1

print(f"\n📊 Tier distribution:")
for tier, count in sorted(tiers.items()):
    print(f"  {tier}: {count} medications")
