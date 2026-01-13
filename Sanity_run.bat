#robot --timestamp -d Results -i Sanity  VLMS4.2_Regression

#robot -d Results -i Prerequisites VLMS4.2.SP4_Regression
#robotmetrics -O Results\\output.xml -M metrics.html
#robot --timestamp -d Results -i mail GenerateExecutionReport

robot --timestamp -d Results -i  VLMS4.2.SP4_Regression -i Regression

# robot --timestamp -d Results -e sample VLMS4.2_Regression

# robot --timestamp -d Results -b VLMS4.2_Regression

# Usage:
# -b is for debugging the specified file, -X is for exit the complete execution on test case failure, -d is for storing the reports in a designated dictionary,
# -i is for include/run specified tags, -e is for exclude specified tags, --timestamp is for storing all report files.
