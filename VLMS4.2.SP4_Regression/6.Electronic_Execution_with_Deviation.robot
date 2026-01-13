*** Settings ***
Documentation     This suite contains test cases of processflow 6
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    False    PF6
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    False    PF6
Resource          ../Config/super.resource
Test Tags    test:retry(1)    testcase    Sanity    Regression
Test Teardown     Run Keywords    Close Browser


*** Test Cases ***
Validate User Able To Initiate, Assign And Electronic Execution
    [Tags]    PF6TC1
    [Documentation]    TC_01-15 Initiate, Assign and Electronic Execution
    # [Setup]    Start Recording    False    T1
    # [Teardown]    Stop Recording    False    T1
    ${exception_data}    Read TestData From Excel    TC_01    Execution   
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Initiate Execution Page
    Enter Initiate Execution Details with first Document Number    ${exception_data}
    Verify Confirmation Popup    ${INITIATE_EXECUTION_SUCCESS_MSG}    ${exception_data}[ButtonOption]
    Enter Assign Execution Task Details    ${exception_data}    ${AUTHOR}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${ASSIGN_EXECUTION_SUCCESS_MSG}
    Navigate To Module Tab    ${exception_data}[Module]    ${exception_data}[TabOption]    ${exception_data}[SubMenu]    ${exception_data}[PageTitle]
    Enter Task Details And Navigate To Electronic Execution    ${exception_data}
    Execute And Verify Electronic Execution    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${exception_data}
    # Navigate To Exception Assessment Page    ${DEVIATION_NO}
    # Enter Assess Exception    ${exception_data}    ${exception_data}[Decision] 
    # Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${ASSESS_EXCEPTION_MESSAGE}
    # Navigate To Returned Deviations Page    ${DEVIATION_NO}
    # Enter Details In Returned Deviations Page    ${exception_data}    ${DEVIATION_NO}
    # Verify And Submit Electronic Signature    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${exception_data}    ${exception_data}[Activity]
    # Verify Confirmation Popup    ${MORE_INFORMATION_REQUIRED_MESSAGE}    ${exception_data}[ButtonOption]
    # Logout From VLMS Application
    # Log Actual And Expected Results    Electronic Execution is Initiated and Assigned    Electronic Execution should be Initiated and Assigned

Validate User Able To Re-Execute Exception
    [Tags]    PF6TC16
    [Documentation]    TC_16-30 Re-Execute Exception
    # [Setup]    Start Recording    False    T16
    # [Teardown]    Stop Recording    False    T16
    ${exception_data}    Read TestData From Excel    TC_02    Execution
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Exception Assessment Page    ${DEVIATION_NO}
    Enter Assess Exception    ${exception_data}   ${exception_data}[Decision]    ${exception_data}[ReExecutionRow]     
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${RE_EXECUTE_EXCEPTION_MESSAGE}
    Navigate To Returned Deviations Page    ${DEVIATION_NO}
    Navigate To Re-Execute Electronic Exception Page
    Enter Details For Electronic Re-Execution    ${exception_data}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${RE_EXECUTED_SUCCESS_MESSAGE}
    Navigate To Exception Assessment Page    ${DEVIATION_NO}
    Submit Assess Exception    ${exception_data}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}     ${RE_EXECUTE_APPROVAL_MESSAGE}
    Logout From VLMS Application
    Log Actual And Expected Results    Exception is Re-Executed    Exception should be Re-Executed

Validate User Able To Approve Exception And Route The Execution To Approve
    [Tags]    PF6TC30
    [Documentation]    TC_30-33 Approve Exception and Route the execution to approve
    # [Setup]    Start Recording    False    T30
    # [Teardown]    Stop Recording    False    T30
    ${execution_data}    Read TestData From Excel    TC_03    Execution
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve Exception Page    ${EXECUTION_ID}
    Approve Exception    ${execution_data}
    Submit Electronic Sign And Verify Notification Message    ${APPROVER}    ${APPROVER_PASSWORD}    ${EXCEPTION_APPROVAL_MESSAGE}
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Execute Document Page  	 ${EXECUTION_ID}
    Enter Summary Details    ${execution_data}
    Verify Summary Report Details And Submit    ${execution_data}[NoOfTests]    ${execution_data}[TestsExecuted]
    Route The Execution To Approval/Review    ${execution_data}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXECUTION_SUCCESS_MESSAGE}
    Logout From VLMS Application
    Log Actual And Expected Results    Exception is Approved and Execution is Routed For Approval     Exception should be Approved and Execution should be Routed For Approval

Validate User Able To Approve Execution
    [Tags]    PF6TC34
    [Documentation]    TC_34-36 Approve Execution
    # [Setup]    Start Recording    False    T34
    # [Teardown]    Stop Recording    False    T34
    ${execution_data}    Read TestData From Excel    TC_04    Execution
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Dashboard Selection in Home Page
    Generate Chart    ${execution_data}[Layout]    ${execution_data}[Charts]
    Navigate To Execution Approval Document    ${EXECUTION_ID}
    Verify Execution Approval Document Results    ${EXECUTION_ID}    ${execution_data}[ExpectedResults]
    Navigate To Approve Execution Page    ${EXECUTION_ID}
    Approve Execution.exe    ${execution_data}    ${execution_data}[ExpectedMessage]    ${execution_data}[PageTitle]
    Submit Electronic Sign And Verify Notification Message    ${APPROVER}    ${APPROVER_PASSWORD}    ${EXECUTION_APPROVAL_MESSAGE}
    Logout From VLMS Application
    Log Actual And Expected Results    Execution is Approved    Execution should be Approved
