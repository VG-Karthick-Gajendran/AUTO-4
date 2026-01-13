*** Settings ***
Documentation   This suite contains test cases of System Manager for Regression
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    False    Report_Reg
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    False    Report_Reg
Resource          ../Config/super.resource
Test Tags         test:retry(1)    Regression    Report_test
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***
TC_Verify Role Permission For Report Generation
    [Tags]    Regression
    [Documentation]    This testcase used to verify role permission for report generation
    ${report_data}    Read TestData From Excel    TC_05    Report
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab for Report Manager    Report    Permissions    Role    Role Permission    True
    Role Permission For Report Generation    ${report_data}
    Logout From VLMS Application

TC_Verify User Permission For Report Generation
    [Tags]    Regression
    [Documentation]    This testcase used to verify uer permission for report generation
    ${report_data}    Read TestData From Excel    TC_05    Report
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab for Report Manager    Report    Permissions    User    User Permission    True
    User Permission For Report Generation    ${report_data}
    Logout From VLMS Application

TC_Generate And Verify Adhoc Report For Content Manager
    [Tags]    Regression
    [Documentation]    This testcase used to generate and verify Adhoc report for content manager
    ${report_data}    Read TestData From Excel    TC_06    Report
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Ad Hoc Report Page
    Enter Adhoc Reports Details    ${report_data}
    Verify Preview Of Ad Hoc Report For Content Type    ${report_data}
    Verify Selected Fields Under Preview Tab
    Download Excel Report
    Print Preview    ${report_data}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
    Download PDF Report    ${REPORT_TITLE}    ${report_data}[PDFName]
    Logout From VLMS Application

TC_Generate And Verify Adhoc Report For Execution
    [Tags]    Regression
    [Documentation]    This testcase used to generate and verify Adhoc report for content manager
    ${report_data}    Read TestData From Excel    TC_07    Report
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Ad Hoc Report Page
    Enter Adhoc Reports Details    ${report_data}
    Verify Preview Of Ad Hoc Report For Content Type    ${report_data}
    Verify Selected Fields Under Preview Tab
    Download Excel Report
    Print Preview    ${report_data}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
    Download PDF Report    ${REPORT_TITLE}    ${report_data}[PDFName]
    Logout From VLMS Application

TC_Generate And Verify Adhoc Report For Validation Lifecycle
    [Tags]    Regression
    [Documentation]    This testcase used to generate and verify Adhoc report for content manager
    ${report_data}    Read TestData From Excel    TC_08    Report
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Ad Hoc Report Page
    Enter Adhoc Reports Details    ${report_data}
    Verify Preview Of Ad Hoc Report For Validation Lifecycle    ${report_data}
    Verify Selected Fields Under Preview Tab
    Download Excel Report
    Print Preview    ${report_data}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
    Download PDF Report    ${REPORT_TITLE}    ${report_data}[PDFName]
    Logout From VLMS Application
