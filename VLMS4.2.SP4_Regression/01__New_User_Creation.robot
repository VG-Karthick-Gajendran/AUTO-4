*** Settings ***
Documentation     This suite contains test cases of Processflow 1
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    False    PF1
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    False    PF1
Test Tags         test:retry(1)    testcase1    Sanity    Regression
Resource          ../Config/super.resource
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***
TC_New User Creation
    [Documentation]    This testcase used to create new users or edit group users for regression
    ${User_Data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    UserData
    ${CrossSiteProfile_Data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    CrossSiteProfile
    ${Group_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    Group
    ${workflow_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    WorkFlow
    Run Keyword If    '${PREREQUISITES_REQUIRED}' == 'No'    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    Run Keyword If    '${PREREQUISITES_REQUIRED}' == 'No'    Create User or Provide Cross Site Access    ${User_Data}    ${CrossSiteProfile_Data}    ${Group_data}    ${workflow_data}
