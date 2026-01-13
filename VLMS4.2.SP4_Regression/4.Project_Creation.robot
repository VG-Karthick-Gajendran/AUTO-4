*** Settings ***
Documentation     This suite contains test cases of processflow 4
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    False    PF4
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    False    PF4
Resource          ../Config/super.resource
Test Tags         test:retry(1)    testcase    Sanity    Regression
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***
Validate User Able To Create Project
    [Documentation]    TC_01-08 Create New Project
    ${project_data}    Read TestData From Excel    TC_01    Project
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Define Project Screen
    Enter Details In Define Project Screen    ${project_data}
    Verify Selected Entities    ${project_data}[Entities]
    Verify Project ID
    Navigate To Project Deliverables Screen
    Enter Details In Project Deliverables Screen    ${project_data}
    Navigate To Project Phase Screen
    Enter Details In Project Phase Screen    ${project_data}
    Navigate To Project Schedule Screen
    Verify Duplicated Entity In Project Schedule Screen    ${project_data}[AddedEntity]    ${project_data}[AddedTaskType]
    Verify Removed Entity In Project Schedule Screen    ${project_data}[RemovedEntity]    ${project_data}[RemovedTaskType]
    Enter Details And Submit Project Schedule    ${project_data}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
    Logout From VLMS Application
    Log Actual And Expected Results    Project is Created    Project should be Created 

# Validate User Able To Create Project2
#     [Documentation]    TC_01-08 Create New Project
#     [Setup]    Start Recording    False    T2
#     [Teardown]    Stop Recording    False    T2
#     ${project_data}    Read TestData From Excel    TC_02    Project
#     Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
#     Navigate To Define Project Screen
#     Enter Details In Define Project Screen    ${project_data}
#     Verify Selected Entities    ${project_data}[Entities]
#     Verify Project ID
#     Navigate To Project Deliverables Screen
#     Enter Details In Project Deliverables Screen    ${project_data}
#     Navigate To Project Phase Screen
#     Enter Details In Project Phase Screen    ${project_data}
#     Navigate To Project Schedule Screen
#     Verify Duplicated Entity In Project Schedule Screen    ${project_data}[AddedEntity]    ${project_data}[AddedTaskType]
#     Verify Removed Entity In Project Schedule Screen    ${project_data}[RemovedEntity]    ${project_data}[RemovedTaskType]
#     Enter Details And Submit Project Schedule    ${project_data}
#     Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
#     # Log Actual And Expected Results    ${project_data}[ActualResult]    ${project_data}[ExpectedResult]
#     Log Actual And Expected Results    Project is Created    Project should be Created

# Validate User Able To Create Project3
#     [Documentation]    TC_01-08 Create New Project
#     [Setup]    Start Recording    False    T3
#     [Teardown]    Stop Recording    False    T3
#     ${project_data}    Read TestData From Excel    TC_03    Project
#     Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
#     Navigate To Define Project Screen
#     Enter Details In Define Project Screen    ${project_data}
#     Verify Selected Entities    ${project_data}[Entities]
#     Verify Project ID
#     Navigate To Project Deliverables Screen
#     Enter Details In Project Deliverables Screen    ${project_data}
#     Navigate To Project Phase Screen
#     Enter Details In Project Phase Screen    ${project_data}
#     Navigate To Project Schedule Screen
#     Verify Duplicated Entity In Project Schedule Screen    ${project_data}[AddedEntity]    ${project_data}[AddedTaskType]
#     Verify Removed Entity In Project Schedule Screen    ${project_data}[RemovedEntity]    ${project_data}[RemovedTaskType]
#     Enter Details And Submit Project Schedule    ${project_data}
#     Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
#     # Log Actual And Expected Results    ${project_data}[ActualResult]    ${project_data}[ExpectedResult]
#     Log Actual And Expected Results    Project is Created    Project should be Created

# Validate User Able To Create Project4
#     [Documentation]    TC_01-08 Create New Project
#     [Setup]    Start Recording    False    T4
#     [Teardown]    Stop Recording    False    T4
#     ${project_data}    Read TestData From Excel    TC_04    Project
#     Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
#     Navigate To Define Project Screen
#     Enter Details In Define Project Screen    ${project_data}
#     Verify Selected Entities    ${project_data}[Entities]
#     Verify Project ID
#     Navigate To Project Deliverables Screen
#     Enter Details In Project Deliverables Screen    ${project_data}
#     Navigate To Project Phase Screen
#     Enter Details In Project Phase Screen    ${project_data}
#     Navigate To Project Schedule Screen
#     Verify Duplicated Entity In Project Schedule Screen    ${project_data}[AddedEntity]    ${project_data}[AddedTaskType]
#     Verify Removed Entity In Project Schedule Screen    ${project_data}[RemovedEntity]    ${project_data}[RemovedTaskType]
#     Enter Details And Submit Project Schedule    ${project_data}
#     Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
#     # Log Actual And Expected Results    ${project_data}[ActualResult]    ${project_data}[ExpectedResult]
#     Log Actual And Expected Results    Project is Created    Project should be Created

Validate User Able To Create Report
    [Tags]    PF4TC9
    [Documentation]    TC_09-10 Generate The Adhoc report, download Excel and PDF file
    # [Setup]    Start Recording    False    T09
    # [Teardown]    Stop Recording    False    T09   
    ${report_data}    Read TestData From Excel    TC_02    Report
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Permission for ADHOC Audit Trail Report    ${report_data}    Manager
    Navigate To Ad Hoc Report Page
    Enter Adhoc Reports Details    ${report_data}
    Verify Preview Of Ad Hoc Report    ${report_data}
    Download Excel Report
    Print Preview    ${report_data}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
    Download PDF Report    ${REPORT_TITLE}    ${report_data}[PDFName]
    Logout From VLMS Application
    # Log Actual And Expected Results    ${report_data}[ActualResult]    ${report_data}[ExpectedResult]
    Log Actual And Expected Results    Report is Created    Report should be Created

Validate User Able To Verify Report
    [Tags]    PF4TC11
    [Documentation]    TC_11 Verify the Excel, PDF file and Audit Trail Report status
    # [Setup]    Start Recording    False    T11
    # [Teardown]    Stop Recording    False    T11
    ${report_data}    Read TestData From Excel    TC_03    Report   
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Verify Excel Report
    Verify PDF Report    ${report_data}    ${SUMMARY_VIEW_DETAILS}    ${PROJECT_IDS}
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Audit Trail Report Page
    Expand Treeview In Audit Trail Report    ${report_data}[TreeMenu]    ${report_data}[TreeSubMenu]
    Verify Project ID Status    ${report_data}    ${PROJECT_ID}
    Log Actual And Expected Results    Report is Verified    Report should be Verified
    Logout From VLMS Application
                    