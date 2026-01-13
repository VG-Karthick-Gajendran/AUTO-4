*** Settings ***
Documentation    This suite contains test cases of processflow 3
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    False    PF3
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    False    PF3
Resource          ../Config/super.resource
Test Tags    test:retry(1)    testcase    Sanity    Regression
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***
# Validate User To Verify System Allows To Create Multiple Trace Matrix For An Entity
#     [Documentation]    This testcase is used to create multiple trace matrix for an entity
#     ${tracemodel_data}    Read TestData From Excel    TC_02    TraceModel
#     ${tracebind_data}    Read TestData From Excel    TC_04    BindTask
#     ${traceapprove_data}    Read TestData From Excel    TC_08    BindTask
#     ${savetracematrix_data}    Read TestData From Excel    TC_20    TraceMatrix
#     ${createtracematrix_data}    Read TestData From Excel    TC_19    TraceMatrix
#     Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
#     FOR    ${key}    IN RANGE    2
#         Trace Model Creation    ${tracemodel_data}
#         Trace Model Bind And Approve    ${tracebind_data}    ${traceapprove_data}
#         Save And Create Trace Matrix    ${savetracematrix_data}    ${createtracematrix_data}
#         ${tracemodel_data}    Read TestData From Excel    TC_02    TraceModel 
#     END
#     Logout From VLMS Application

Validate User Is Able To Create Trace Model
    [Tags]    PF3TC1
    [Documentation]    TC_01,02,03 View Trace Model Image and Create Trace Model
    [Setup]    Start Recording    False    T1
    [Teardown]    Stop Recording    False    T1
    ${trace_data}    Read TestData From Excel    TC_02    TraceModel
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Trace Model Page
    ${EXPECTED_MESSAGE}    Enter Trace Model Title And Select Content Types    ${trace_data}
    Create Trace Model    ${trace_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${trace_data}[ButtonOption]
    Verify Select Trace Model To Develop Screen Is Displayed
    # Log Actual And Expected Results    ${trace_data}[ActualResult]    ${trace_data}[ExpectedResult]
    Log Actual And Expected Results    Trace Model is Created    Trace Model should be Created
    #Generate Test Execution Report_1
    Logout From VLMS Application

Validate User Is Able To Create Bind Task
    [Tags]    PF3TC4
    [Documentation]    TC_04,05,06,07 Select Trace model & Entity to bind and create Bind Task
    [Setup]    Start Recording    False    T4
    [Teardown]    Stop Recording    False    T4
    ${trace_data}    Read TestData From Excel    TC_04    BindTask
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Bind Task Page
    ${EXPECTED_MESSAGE}    Create Bind Task    ${trace_data}    ${TRACE_MODEL_NO}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${trace_data}[ButtonOption]
    Verify Select Bind Task Screen Is Displayed
    Logout From VLMS Application
    # Log Actual And Expected Results    ${trace_data}[ActualResult]    ${trace_data}[ExpectedResult]
    Log Actual And Expected Results    Bind Task is Created    Bind Task should be Created

Validate Approver Is Able To Approve Bind Task
    [Tags]    PF3TC8
    [Documentation]    TC_08,09,10,11 Login as an approver and approve bind task
    [Setup]    Start Recording    False    T8
    [Teardown]    Stop Recording    False    T8
    ${trace_data}    Read TestData From Excel    TC_08    BindTask
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Select And Accept The Bind Task To Approve    ${BIND_TASK_NO}    ${trace_data}[Message]
    Verify Approve Bind Task Screen Is Displayed
    ${EXPECTED_MESSAGE}    Approve Bind Task    ${trace_data}    ${BIND_TASK_NO}    ${APPROVER}    ${APPROVER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${trace_data}[ButtonOption]
    Verify Select Bind Task To Approve Screen Is Displayed
    # Log Actual And Expected Results    ${trace_data}[ActualResult]    ${trace_data}[ExpectedResult]
    Log Actual And Expected Results    Bind Task is Approved    Bind Task should be Approved
    Logout From VLMS Application

Validate User Is Able To Create Content Library
    [Tags]    PF3TC13
    [Documentation]    TC_13,14,15 Create Content Library and Approve Content Library
    [Setup]    Start Recording    False    T13
    [Teardown]    Stop Recording    False    T13
    ${content_data}    Read TestData From Excel    TC_13    ContentLibrary
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Initiate Content Library Page
    Initiate Content Library    ${content_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${content_data}[ExpectedMessage]    ${content_data}[ButtonOption]
    Navigate To Author Content Library Page    ${content_data}    ${content_data}[Value]
    Author Content Library    ${content_data}
    Run Keyword And Continue On Failure    Verify Entered Details In The Content Library Grid    ${content_data}[RowNo1]    ${content_data}[RowDetails1]
    Edit Content In The Content Library Table    ${content_data}
    ${EXPECTED_MESSAGE}    Approve Content Library    ${content_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${content_data}[ButtonOption1]
    # Log Actual And Expected Results    ${content_data}[ActualResult]    ${content_data}[ExpectedResult]
    Log Actual And Expected Results    Content Library is Created    Content Library should be Created

# Validate User Is Able To Save Trace Matrix
#     [Tags]    PF3TC16
#     [Documentation]    TC_16,17,18 Save Trace Matrix And Verify The Success Message
#     [Setup]    Start Recording    False    T16
#     [Teardown]    Stop Recording    False    T16
#     ${tracematrix_data}    Read TestData From Excel    TC_20    TraceMatrix
#     Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
#     Navigate To Create Trace Matrix Page
#     Save Trace Matrix    ${tracematrix_data}    ${TRACE_MODEL_NO}
#     Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${tracematrix_data}[ButtonOption]
#     Verify Trace Matrix Screen Is Displayed
#     # Log Actual And Expected Results    ${tracematrix_data}[ActualResult]    ${tracematrix_data}[ExpectedResult]
#     Log Actual And Expected Results    Trace Matrix is Saved    Trace Matrix should be Saved
#     Logout From VLMS Application

# Validate User Is Able To Create Trace Matrix
#     [Tags]    PF3TC19
#     [Documentation]    TC_19,20,21,22,23,24 Create Trace Matrix And Verify The Success Message
#     [Setup]    Start Recording    False    T19
#     [Teardown]    Stop Recording    False    T19
#     ${tracematrix_data}    Read TestData From Excel    TC_19    TraceMatrix
#     Log    ${tracematrix_data}     
#     Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
#     Navigate To Trace Matrix Page    ${TRACEMATRIX_NO}
#     Select Trace Matrix And Verify Spread View Tab    ${tracematrix_data}
#     ${EXPECTED_SUCCESSMESSAGE}    Create Trace Matrix    ${tracematrix_data}    ${USER}    ${USER_PASSWORD}
#     Verify Confirmation Popup    ${EXPECTED_SUCCESSMESSAGE}    ${tracematrix_data}[ButtonOption]
#     Logout From VLMS Application
#     Review And Approve Trace Matrix    ${tracematrix_data}   ${USER}    ${USER_PASSWORD}
#     Verification of Maintain Trace screen     ${tracematrix_data}    treMenu    ${TRACEMATRIX_NO}
#     #Verify Select Trace Matrix To Develop Screen Is Displayed
#     Log Actual And Expected Results    Trace Matrix is Created    Trace Matrix should be Created
#     Logout From VLMS Application

# Validate User Is Able To Take Revision of Trace Matrix Deliverable
#     [Tags]    Trace Matrix Revision
#     [Documentation]    TC_19,20,21,22,23,24 Create Trace Matrix And Verify The Success Message
#     [Setup]    Start Recording    False    T19
#     [Teardown]    Stop Recording    False    T19
#     ${tracematrix_data}    Read TestData From Excel    TC_01    RTM_Revision
#     ${tracematrix_revision_data}    Read TestData From Excel    TC_21    TraceMatrix
#     Log    ${tracematrix_data}
#     Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
#     Navigate To Create External Document
#     Enter Details And Submit In Upload Document Authored Externally    ${tracematrix_data}    ${USER}    ${USER_PASSWORD}
#     Logout From VLMS Application
   
# To Validate That A User Can Route A Trace Model To Peer Review, Terminate A Saved Trace Model, And Terminate A WIP Trace Model
#     [Documentation]     Route A Trace Model To Peer Review,Terminate the saved trace model And Terminate A WIP Trace Model
#     ${tracemodelsave_data}    Read TestData From Excel    TC_03    TraceModel
#     ${tracemodelsubmit_data}    Read TestData From Excel    TC_04    TraceModel
#     Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
#     Trace Model Creation    ${tracemodelsave_data}
#     Terminate The Save Trace Model
#     Trace Model Creation    ${tracemodelsubmit_data}
#     Terminate The WIP Trace Model    ${tracemodelsubmit_data}
#     Logout From VLMS Application

# To verify Auto Revision functionality of RTM And RTM Revision
#     [Documentation]    verify Auto Revision functionality of RTM
#     ${tracematrix_data}    Read TestData From Excel    TC_01    RTM_Revision
#     ${tracematrix_revision_data}    Read TestData From Excel    TC_21    TraceMatrix
#     Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
#     Verify Trace Matrix Details And Status    ${tracematrix_data}
#     Navigate To Create Trace Matrix Page
#     Trace Matrix Revision   ${tracematrix_revision_data}    ${TRACEMATRIX_NO}
#     Logout From VLMS Application

# Validate User Is Able To Edit And Terminate Trace Matrix
#     [Tags]    Trace Matrix Revision
#     [Documentation]    Edit and Terminate the trace matrix
#     ${tracematrix_revision_data}    Read TestData From Excel    TC_21    TraceMatrix
#     Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
#     Navigate To Edit Trace Matrix Page    ${TRACEMATRIX_REVISION_NO}
