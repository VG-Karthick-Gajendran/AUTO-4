import os
import sys
import xml.etree.ElementTree as ET
import pandas as pd
from datetime import datetime
from sqlalchemy import create_engine, text

# ---------------------------------
# Accept parameters from .bat file
# ---------------------------------
if len(sys.argv) >= 4:
    REPORT_PATH = sys.argv[1]          # e.g., D:\VG-Automation\reports\AutomationResults-Demo
    OUTPUT_EXCEL = sys.argv[2]         # e.g., AutomationResults-Demo.xlsx
    TABLE_NAME = sys.argv[3]           # e.g., VLMS_4.0.1_Trial1-Demo
else:
    print("Usage: python VLMS_4.2.py <report_folder_path> <output_excel> <table_name>")
    sys.exit(1)

OUTPUT_XML = os.path.join(REPORT_PATH, "output.xml")
OUTPUT_EXCEL = os.path.join(REPORT_PATH, OUTPUT_EXCEL)

# Check if output.xml exists
if not os.path.isfile(OUTPUT_XML):
    print(f"Error: XML file not found at {OUTPUT_XML}")
    sys.exit(1)

# ---------------------------------
# Database connection details
# ---------------------------------
DB_URL = "postgresql://postgres:Valgen%40123@172.16.3.202:5432/VLMS_RFW"

# ---------------------------------
# Suite → Module mapping
# ---------------------------------
SUITE_TO_MODULE = {
    "Admin Regression": "Admin",
    "Assesment Regression": "Assessment",
    "S Assesment Regression part-2": "Assessment",
    "Content Manager Regression": "Content",
    "Desig Manager Flow Without RP FR SP": "Design",
    "Desig Manager Regression": "Design",
    "Execution Regression": "Execution",
    "Functional CCR Regresion": "CCR",
    "5.Functional CCR": "CCR",
    "System CCR Regression": "CCR",
    "Project Regression": "Project",
    "Report Manager": "Report",
    "Risk Manager": "Risk",
    "System Manager": "System",
    "Vault Manager": "Vault",
}

# ---------------------------------
# Helper: Parse Robot time format
# ---------------------------------
def parse_time(timestr):
    if not timestr:
        return None
    for fmt in ("%Y%m%d %H:%M:%S.%f", "%Y%m%d %H:%M:%S"):
        try:
            return datetime.strptime(timestr, fmt)
        except:
            continue
    return None

# ---------------------------------
# Parse XML and collect test results
# ---------------------------------
tree = ET.parse(OUTPUT_XML)
root = tree.getroot()
rows = []

for suite in root.findall(".//suite"):
    suite_name = suite.get("name", "").strip()
    module = next((v for k, v in SUITE_TO_MODULE.items() if suite_name.lower() == k.lower()), None)
    if not module:
        continue

    for test in suite.findall(".//test"):
        test_name = test.get("name", "")
        status_elem = test.find("status")
        status = status_elem.get("status") if status_elem is not None else ""
        starttime = status_elem.get("starttime") if status_elem is not None else ""
        endtime = status_elem.get("endtime") if status_elem is not None else ""

        duration_secs = None
        if starttime and endtime:
            st = parse_time(starttime)
            et = parse_time(endtime)
            if st and et:
                duration_secs = int((et - st).total_seconds())

        doc_elem = test.find("doc")
        documentation = doc_elem.text if doc_elem is not None else ""

        tags = [t.text for t in test.findall("tag") if t.text]
        tags_str = ", ".join(tags)

        # --- Updated Error Message Logic ---
        error_msg = ""
        status_lower = status.lower()
        if "fail" in status_lower or "skip" in status_lower:
            msgs = test.findall(".//msg")
            if msgs:
                error_msg = msgs[-1].text.strip() if msgs[-1].text else ""
        else:
            error_msg = ""  # Ensure empty for passed or other statuses

        exec_date = ""
        if starttime:
            dt = parse_time(starttime)
            if dt:
                exec_date = dt.strftime("%Y-%m-%d")

        rows.append({
            "Module": module,
            "Test_case": test_name,
            "Test_case_status": status,
            "Tags": tags_str,
            "Documentation": documentation,
            "Error_Message": error_msg,
            "Execution_Date": exec_date,
            "Test_Case_Duration": duration_secs
        })

# ---------------------------------
# Save to Excel
# ---------------------------------
df = pd.DataFrame(rows)
df.to_excel(OUTPUT_EXCEL, index=False)
print(f"Excel file created: {OUTPUT_EXCEL}")

# ---------------------------------
# Push to PostgreSQL
# ---------------------------------
def create_table_if_not_exists(engine, table_name):
    create_sql = f"""
    CREATE TABLE IF NOT EXISTS "{table_name}" (
        "Module" TEXT,
        "Test_case" TEXT,
        "Test_case_status" TEXT,
        "Tags" TEXT,
        "Documentation" TEXT,
        "Error_Message" TEXT,
        "Execution_Date" TEXT,
        "Test_Case_Duration" BIGINT
    );
    """
    with engine.begin() as conn:
        conn.execute(text(create_sql))
    print(f"Ensured table '{table_name}' exists with correct schema")

def write_to_db(data):
    df = pd.DataFrame(data)
    df = df.replace({"": None})
    engine = create_engine(DB_URL)
    create_table_if_not_exists(engine, TABLE_NAME)
    df.to_sql(TABLE_NAME, con=engine, index=False, if_exists="append")
    print(f"Data inserted into DB table '{TABLE_NAME}'")

write_to_db(rows)
print("Report processing completed successfully.")
