*** Settings ***
Documentation     This suite contains test cases of Project for Regression
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    True    SM_Reg
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    True    SM_Reg
Resource          ../Config/super.resource
Test Tags         test:retry(1)    Regression    Assessment_Test
Test Teardown     Run Keywords    Close Browser

# *** Variables ***
# # ${ENTITY_ID}    Entity_Assess_015223549

*** Test Cases ***
Verify User Able To Initiate, Assign And Electronic Execution Through Triggered project Grid
    [Tags]    regression
    [Documentation]     Initiate, Assign and Electronic Execution
    # [Setup]    Start Recording    False    T1
    # [Teardown]    Stop Recording    False    T1
    ${exception_data}    Read TestData From Excel    TC_05    Execution
    Log    ${exception_data} 
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Select Execution Task To Assign
    Enter Assign Execution Task Details Through Project Grid    ${exception_data}    ${USER}
    Submit Electronic Sign And Verify Notification Message    ${USER}    ${USER_PASSWORD}    ${ASSIGN_EXECUTION_SUCCESS_MSG}
    Navigate To Module Tab    Execution    Execute    Electronic    Select Document to Execute
    Enter Task Details And Navigate To Electronic Execution    ${exception_data}
    Execute And Verify Electronic Execution With Review/Approval    ${USER}    ${USER_PASSWORD}    ${exception_data}
    Submit Electronic Sign And Verify Notification Message    ${USER}    ${USER_PASSWORD}   ${Approval_Success_message}
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve Execution Page    ${EXECUTION_ID}
    Approve Execution.exe    ${exception_data}    ${exception_data}[ExpectedMessage]    ${exception_data}[PageTitle]
    Submit Electronic Sign And Verify Notification Message    ${APPROVER}    ${APPROVER_PASSWORD}    ${EXECUTION_APPROVAL_MESSAGE} 
    Logout From VLMS Application
