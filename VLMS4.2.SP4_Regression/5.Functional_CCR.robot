*** Settings ***
Documentation    This suite contains test cases of processflow 5
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    False    PF5
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    False    PF5
Resource          ../Config/super.resource
Test Tags    test:retry(1)    testcase    Sanity    Regression
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***

Verify User Able To Terminate The CCR
    [Tags]    Regression
    [Documentation]    This keyword is used to terminate the approved and pre-approved ccr
    ${ccr_data}    Read TestData From Excel    TC_01    CCR_Termination
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Terminating The CCR    ${ccr_data}
    Logout From VLMS Application

Validate User Is Able To Initiate CCR
    [Tags]    PF5TC1
    [Documentation]    TC_01,02,03,04,05,06,07,08,09 Selecting FRS Documents, Inititate CCR,Previously Selected Checkboxes Status And Mousehover Text
    [Setup]    Start Recording    False    T1
    [Teardown]    Stop Recording    False    T1
    ${ccr_data}    Read TestData From Excel    TC_01    CCR
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Initiate CCR Page
    Enter Pre-requisite Details In Initiate CCR    ${ccr_data}
    Select FRS Document From Document/Content Library    ${ccr_data}
    Select And Enter Details In Impact Analysis Requirements Page    ${ccr_data}
    Verify Impacted Deliverables Under Documents Table
    Add Documents Under Define Document Deliverables    ${ccr_data}
    Initiate CCR    ${ccr_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    ${PREVIOUS_CCR_NO}    Set Variable    ${CCR_NO}
    Set Suite Variable    ${PREVIOUS_CCR_NO}
    Navigate To Initiate CCR Page
    Enter Pre-requisite Details In Initiate CCR    ${ccr_data}
    Select FRS Document From Document/Content Library    ${ccr_data}
    Select And Enter Details In Impact Analysis Requirements Page    ${ccr_data}    ${PREVIOUS_CCR_NO}
    # Log Actual And Expected Results    ${ccr_data}[ActualResult]    ${ccr_data}[ExpectedResult]
    Log Actual And Expected Results    CCR is Initiated    CCR should be Initiated

Validate CCR Owner Is Able To Assess And Accept CCR
    [Tags]    PF5TC10
    [Documentation]    TC_10,11,12 Login as a CCR Owner, Accept and Assess the CCR
    [Setup]    Start Recording    False    T10
    [Teardown]    Stop Recording    False    T10
    ${ccr_data}    Read TestData From Excel    TC_10    CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Search Task Under My Task List    ${PREVIOUS_CCR_NO}
    Verify Task Is Displayed Under My Task List    ${PREVIOUS_CCR_NO}
    Navigate To CCR Owner Assessment Screen    ${PREVIOUS_CCR_NO}
    Accept CCR And Remove Documents From The Section    ${ccr_data}[DocContentTypes]    ${ccr_data}[DefinedContentTypes]
    Enter Details In CCR Owner Assessment    ${ccr_data}    ${USER}    ${USER_PASSWORD}    ${PREVIOUS_CCR_NO}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    # Log Actual And Expected Results    ${ccr_data}[ActualResult]    ${ccr_data}[ExpectedResult]
    Log Actual And Expected Results   CCR is Assessed and Accepted    CCR should be Assessed and Accepted

Validate User Is Able To Assess CCR As Stakeholder
    [Tags]    PF5TC13
    [Documentation]    TC_13 Stakeholder Assessment
    [Setup]    Start Recording    False    T13
    [Teardown]    Stop Recording    False    T13
    ${ccr_data}    Read TestData From Excel    TC_13    CcrStakeholder
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Select CCR For Stakeholder Assessment    ${PREVIOUS_CCR_NO}
    Submit CCR From Stakeholder Assessment    ${ccr_data}    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    # Log Actual And Expected Results    ${ccr_data}[ActualResult]    ${ccr_data}[ExpectedResult]
    Log Actual And Expected Results    CCR As Stakeholder is Assessed    CCR As Stakeholder should be Assessed

Validate User Is Able To Preview CCR
    [Tags]    PF5TC15
    [Documentation]    TC_15 Select Required Fields For Pre-Aproved CCR And View CCR's Under Preview Tab
    [Setup]    Start Recording    False    T15
    [Teardown]    Stop Recording    False    T15
    ${report_data}    Read TestData From Excel    TC_15    AdHocReport
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Ad Hoc Report Page
    Generate Pre-Approved CCR Preview    ${report_data}    ${PREVIOUS_CCR_NO}
    Verify Selected Fields Under Preview Tab
    Verify CCR Under Preview Tab    ${PREVIOUS_CCR_NO}
    # Log Actual And Expected Results    ${report_data}[ActualResult]    ${report_data}[ExpectedResult]
    Log Actual And Expected Results    CCR is Previewed    CCR should be Previewed

Validate User Is Able To Approve CCR
    [Tags]    PF5TC14
    [Documentation]    TC_14 Approve CCR as CCR Owner
    [Setup]    Start Recording    False    T14
    [Teardown]    Stop Recording    False    T14
    ${ccr_data}    Read TestData From Excel    TC_14    CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To CCR Owner Page
    Search And Select The Value From The Section    ${PREVIOUS_CCR_NO}
    Approve CCR    ${ccr_data}    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    # Log Actual And Expected Results    ${ccr_data}[ActualResult]    ${ccr_data}[ExpectedResult]
    Log Actual And Expected Results    CCR is Approved    CCR should be Approved

Validate User Is Able To Add CCSV Content And Route The Document
    # robocop: disable=too-long-test-case,too-many-calls-in-test-case
    [Tags]    PF5TC16
    [Documentation]    TC_16,17,18 Modifying The Deliverables And CCR ,Assign User And Assign CCSV Content To The Document
    [Setup]    Start Recording    False    T16
    [Teardown]    Stop Recording    False    T16
    ${ccr_data}    Read TestData From Excel    TC_16   CcrAssessment
    ${ccr_update_data}    Read TestData From Excel    TC_17_0    Deliverables
    ${ccr_add_data}    Read TestData From Excel    TC_17_1    Deliverables
    ${assign_doc_data}    Read TestData From Excel    TC_17    Assign
    ${table2_update_data}    Read TestData From Excel    TC_17_2    Deliverables
    ${ccsv_data}    Read TestData From Excel    TC_18    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Plan Implementation Page    ${PREVIOUS_CCR_NO}
    Assign Impacted Deliverables    ${ccr_data}    ${USER}    ${USER_PASSWORD}    ${ccr_data}[ContentType1]    ${PREVIOUS_CCR_NO}
    Verify Plan Implementation Items Page
    Navigate To Develop Maintain Deliverable Page
    Update Deliverable Details In Table1 And Table2    ${ccr_update_data}    ${ccr_add_data}    ${table2_update_data}
    Submit Deliverables    ${USER}    ${USER_PASSWORD}
    Verify Document Under Completed Deliverable Section
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Plan Implementation Page    ${PREVIOUS_CCR_NO}
    Assign Impacted Deliverables    ${ccr_data}    ${USER}    ${USER_PASSWORD}    ${ccr_data}[ContentType2]    ${PREVIOUS_CCR_NO}    ${assign_doc_data}
    Add CCVS Content To The Document    ${DOC_NO}
    Route Document For Peer Review/Approval    ${ccsv_data}[AcceptMsg]    ${ccsv_data}[PageTab]    ${ccsv_data}
    Verify Document Is Routed For Peer Review/Review/Approval    ${USER}    ${USER_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
    # Log Actual And Expected Results    ${ccr_data}[ActualResult]    ${ccr_data}[ExpectedResult]
    Log Actual And Expected Results    CCSV content is Added and Document is Routed    CCSV content should be Added and Document should be Routed

Validate The User Is Able To Approve CCVS Document
    [Tags]    PF5TC19
    [Documentation]    TC_19 Accept And Approve The Document
    [Setup]    Start Recording    False    T19
    [Teardown]    Stop Recording    False    T19
    ${updated_data}    Read TestData From Excel    TC_17_3    Deliverables
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    ${ccr_data}    Read TestData From Excel    TC_16   CcrAssessment
    Navigate To Document From My Task List    ${DOC_NO}
    Approve Impacted Document    ${USER}    ${USER_PASSWORD}    ${DOC_NO}    ${ccr_data}[Entity]    ${updated_data}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    # Log Actual And Expected Results    ${updated_data}[ActualResult]    ${updated_data}[ExpectedResult]
    Log Actual And Expected Results    CCSV Content is Approved    CCSV Content should be Approved

Validate The CCR Owner Is Able To Complete The Implementation Items
    [Tags]    PF5TC20
    [Documentation]    TC_20,21 Complete The Implementation Items
    [Setup]    Start Recording    False    T20
    [Teardown]    Stop Recording    False    T20
    ${ccr_data}    Read TestData From Excel    TC_20   CcrAssessment
    ${ccr_data_complete}    Read TestData From Excel    TC_21   CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Plan Implementation Page    ${PREVIOUS_CCR_NO}
    Prepare Implementation Items    ${ccr_data}    ${USER}    ${USER_PASSWORD}    ${PREVIOUS_CCR_NO}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Navigate To Plan Implementation Page    ${PREVIOUS_CCR_NO}
    Submit CCR Ready For Routing    ${ccr_data_complete}    ${USER}    ${USER_PASSWORD}    ${PREVIOUS_CCR_NO}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    # Log Actual And Expected Results    ${ccr_data_complete}[ActualResult]    ${ccr_data_complete}[ExpectedResult]
    Log Actual And Expected Results    Implementation Items are Completed    Implementation Items should be Completed
