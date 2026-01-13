*** Settings ***
Documentation    This suite contains test cases of processflow 5
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    True    PF5
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    True    PF5
Resource          ../Config/super.resource
Test Tags    test:retry(1)    Regression    testrun    CCR_test
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***
TC01_Verify User Able To Terminate The CCR
    [Documentation]    This keyword is used to terminate the approved and pre-approved ccr
    ${ccr_data}    Read TestData From Excel    TC_01    CCR_Termination
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Terminating The CCR    ${ccr_data}
    Logout From VLMS Application

TC02_Verify User Is Able To Initiate Functional CCR
    [Documentation]    Selecting FRS Documents, Inititate CCR,Previously Selected Checkboxes Status And Mousehover Text
    ${ccr_data}    Read TestData From Excel    TC_03    CCR
    Log    ${ccr_data}
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Initiate CCR Page
    Enter Pre-requisite Details In Initiate CCR    ${ccr_data}
    Select FRS Document From Document/Content Library    ${ccr_data}    ${SITE_PREFIX}
    Select And Enter Details In Impact Analysis Requirements Page    ${ccr_data}
    Verify Impacted Deliverables Under Documents Table
    Add Documents Under Define Document Deliverables    ${ccr_data}
    Initiate CCR    ${ccr_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    ${PREVIOUS_CCR_NO}    Set Variable    ${CCR_NO}
    Set Suite Variable    ${PREVIOUS_CCR_NO}
    Log Actual And Expected Results    CCR is Initiated    CCR should be Initiated
    Logout From VLMS Application

TC03_Validate CCR Owner Is Able To Assess And Decision Taking As Need More Info
    [Documentation]    TC_10,11,12 Login as a CCR Owner, Accept and Assess the CCR
    ${ccr_data}    Read TestData From Excel    TC_22    CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Search Task Under My Task List    ${PREVIOUS_CCR_NO}
    Verify Task Is Displayed Under My Task List    ${PREVIOUS_CCR_NO}
    Navigate To CCR Owner Assessment Screen    ${PREVIOUS_CCR_NO}
    Accept CCR And Remove Documents From The Defined Delivery Schedule Section    ${ccr_data}[DocContentTypes]    None
    Enter Decision Details In CCR Owner Assessment     ${ccr_data}    ${USER}    ${USER_PASSWORD}    ${PREVIOUS_CCR_NO}
    Providing More Information TO CCR Owner    ${ccr_data}    ${PREVIOUS_CCR_NO}
    Log Actual And Expected Results   CCR is Assessed and Accepted    CCR should be Assessed and Accepted
    Logout From VLMS Application

TC04_Verify CCR Owner Is Able To Take Decision As Reject And Approve The CCR
    [Documentation]    ccr owner able to take decision as reject and re-initiate the ccr and approve the ccr
    ${ccr_data}    Read TestData From Excel    TC_23    CcrAssessment
    ${ccr_data_Accept}    Read TestData From Excel    TC_24    CcrAssessment  
    Log     ${ccr_data_Accept}
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To CCR Owner Assessment Screen    ${PREVIOUS_CCR_NO}
    Enter Decision Details In CCR Owner Assessment    ${ccr_data}    ${USER}    ${USER_PASSWORD}    ${PREVIOUS_CCR_NO}
    Re-Initiate CCR Rejected by CCR Owner And Route to Approval   ${ccr_data_Accept}    ${PREVIOUS_CCR_NO}
    Verification of Stakeholder Assessment And Route Back to Stakeholders     ${ccr_data}    ${USER}    ${USER_PASSWORD}    ${PREVIOUS_CCR_NO}
    CCR Ready for Routing Approval/Reject And Approve    ${ccr_data}    ${USER}    ${USER_PASSWORD}    ${PREVIOUS_CCR_NO}
    Logout From VLMS Application

TC05_Verify User Is Able To Add Content Library And CCSV Content And Route The Document
    # robocop: disable=too-long-test-case,too-many-calls-in-test-case
    [Documentation]    TC_16,17,18 Modifying The Deliverables And CCR ,Assign User And Assign CCSV Content To The Document
    ${ccr_data}    Read TestData From Excel    TC_25   CcrAssessment
    ${ccr_update_data}    Read TestData From Excel    TC_17_0    Deliverables
    ${ccr_add_data}    Read TestData From Excel    TC_17_1    Deliverables
    ${assign_doc_data}    Read TestData From Excel    TC_19    Assign
    ${table2_update_data}    Read TestData From Excel    TC_17_2    Deliverables
    ${ccsv_data}    Read TestData From Excel    TC_18    Author
    ${FRS_Trace}    Read TestData From Excel    TC_60    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Plan Implementation Page    ${PREVIOUS_CCR_NO}
    Assign Impacted And Content Deliverables   ${ccr_data}    ${FRS_Trace}    ${USER}    ${USER_PASSWORD}     ${PREVIOUS_CCR_NO}     ${assign_doc_data}
    Assign FRS Trace Deliverable ,Review,Edit,Termiante     ${FRS_Trace}    ${USER}    ${USER_PASSWORD}     ${PREVIOUS_CCR_NO}
    Assign FRS Trace Deliverable    ${FRS_Trace}    ${USER}    ${USER_PASSWORD}    ${PREVIOUS_CCR_NO}
    Author External Document Trigerred Through Fuctional CCR Additional Deliverable Route To Review    ${FRS_Trace}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    
TC06_Validate User Is Able To Route Assign FRS Trace Document For Approval
    [Documentation]    TC_45 Route The Document For Approval
    ${author_doc_data}    Read TestData From Excel    TC_45    Author
    ${Review_data}    Read TestData From Excel    TC_12    PeerReview
    Login To VLMS Application    ${BASE_URL}    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Review The Routed Document    ${Review_data}
    Logout From VLMS Application
    Close All Browsers

TC07_Validate User Is Able To Route FRS Trace Document To Approval
    [Documentation]    TC_45 Route The Document For Approval
    ${author_doc_data}    Read TestData From Excel    TC_45    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Route Document To Approval    ${author_doc_data}[AcceptMsg]    ${author_doc_data}[Upload Document Authored Externally]    ${author_doc_data}
    Handle Electronic Sign    ${REVIEWER}    ${REVIEWER_PASSWORD}    Submit
    Verify Confirmation Popup    ${EXPECTED_SUCCESS_MSG}    btnMessageOk
    Log Actual And Expected Results    The Document is Routed For Approval    The Document should be Routed For Approval
    Logout From VLMS Application   

TC08_Validate Approver Is Able To Approve The FRS Trace Document
    [Documentation]    TC_46,47 Approve The Document from approver login
    ${author_doc_data}    Read TestData From Excel    TC_46    Author
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve Document    ${ADD_DELIVERABLE_FRS_DOC_NO}    ${author_doc_data}[AcceptMsg]    ${author_doc_data}[PageTab]
    Approve Document In Trace Deliverable   ${author_doc_data}    ${APPROVER}    ${APPROVER_PASSWORD}    ${author_doc_data}[ApprovedData]
    Verify Document Is Assigned    ${author_doc_data}[ButtonOption]    ${author_doc_data}[Message]
    Log Actual And Expected Results    The Document is Approved    The Document should be Approved
    Logout From VLMS Application   

TC09_Validate User Is Able To Author The FRS Trace And Impacted Deliverables
    [Documentation]     This keyword is used to author the deliverables
    ${ccr_data}    Read TestData From Excel    TC_25   CcrAssessment
    ${ccr_update_data}    Read TestData From Excel    TC_17_0    Deliverables
    ${ccr_add_data}    Read TestData From Excel    TC_17_1    Deliverables
    ${table2_update_data}    Read TestData From Excel    TC_17_2    Deliverables
    Login To VLMS Application    ${BASE_URL}   ${USER}    ${USER_PASSWORD}
    Author Content And Impacted Deliverables    ${ccr_data}    ${ccr_update_data}    ${ccr_add_data}    ${table2_update_data}    ${PREVIOUS_CCR_NO}    ${CCR_OQ_Doc_NUMBER}
    Logout From VLMS Application

TC10_Verify User Is Able To Route The CCVS Document To Approval
    [Documentation]    This keyword is used route the ccvs document for approval
    [Setup]    Wait Until Time    150
    ${ccsv_data}    Read TestData From Excel    TC_18    Author
    Login To VLMS Application    ${BASE_URL}   ${USER}    ${USER_PASSWORD}
    Route Document For Peer Review/Approval In Trace Deliverable    ${ccsv_data}[AcceptMsg]    ${ccsv_data}[PageTab]    ${ccsv_data}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Verify Confirmation Popup    ${EXPECTED_SUCCESS_MSG}    btnMessageOk    
    Logout From VLMS Application   

TC11_Verify User Able To Approve The CCVS Document
    [Documentation]    Approve CCVS Document
    ${execution_data}    Read TestData From Excel    TC_04    Execution
    ${ccr_data}    Read TestData From Excel    TC_25    CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Approve CCVS Document    ${execution_data}    ${ccr_data}    ${execution_data}[ExpectedMessage]    Approve Document
    Submit Electronic Sign And Verify Notification Message    ${APPROVER}    ${APPROVER_PASSWORD}    ${EXECUTION_APPROVAL_MESSAGE}
    Logout From VLMS Application
    Log Actual And Expected Results    Execution is Approved    Execution should be Approved

TC12_Verify User Execute The CCVS Document In Electronic Execution And Route For Review
    [Documentation]     Execute The CCVS Document In Electronic Execution And Route For Review
    ${exception_data}    Read TestData From Excel    TC_20    Execution   
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Assign Execution Task    ${Document_NO}
    Enter Assign Execution Task Details    ${exception_data}    ${USER}
    Submit Electronic Sign And Verify Notification Message    ${USER}    ${USER_PASSWORD}    ${ASSIGN_EXECUTION_SUCCESS_MSG}
    Navigate To Module Tab    ${exception_data}[Module]    ${exception_data}[TabOption]    ${exception_data}[SubMenu]    Select Document to Execute
    Enter Task Details And Navigate To Electronic Execution In CCVS    ${exception_data}    ${Document_NO}
    Execute And Verify Electronic Execution without Exception  ${USER}    ${USER_PASSWORD}    ${exception_data}
    Route The CCVS Execution To Review    ${exception_data}
    Logout From VLMS Application
    Log Actual And Expected Results    Electronic Execution is Initiated and Assigned    Electronic Execution should be Initiated and Assigned

TC13_Verify User Able To Review And Approve The CCVS Execution
    [Documentation]     User Able To Review And Approve The CCVS Execution
    ${execution_data}    Read TestData From Excel    TC_20    Execution
    ${review_data}    Read TestData From Excel    TC_10    PeerReview   
    Login To VLMS Application    ${BASE_URL}    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Accept Review Execution And Route To Approval     ${review_data}
    Logout From VLMS Application
    Execution Route To Approve And Approve The Execution    ${execution_data}
    Logout From VLMS Application
    Log Actual And Expected Results    Execution is Approved    Execution should be Approved

TC14_Verify The CCR Owner Is Able To Route The Implementation Items For Approval
    [Documentation]    TC_20,21 Complete The Implementation Items
    ${ccr_data}    Read TestData From Excel    TC_26   CcrAssessment
    ${ccr_data_complete}    Read TestData From Excel    TC_21   CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Plan Implementation Page    ${PREVIOUS_CCR_NO}
    Prepare Implementation Items    ${ccr_data}    ${USER}    ${USER_PASSWORD}    ${PREVIOUS_CCR_NO}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Route CCR Implementation To Approval    ${ccr_data_complete}    ${USER}    ${USER_PASSWORD}    ${PREVIOUS_CCR_NO}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Navigate To The CCR Closure Page, Transfer The Task, And Reject It    ${ccr_data}   ${PREVIOUS_CCR_NO}
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To CCR Closure Page And Approve    ${ccr_data}   ${PREVIOUS_CCR_NO}
    Log Actual And Expected Results    Implementation Items are Completed    Implementation Items should be Completed

TC15_Verify User Able To Verify The Closed CCR In Inventory And Report Manager
    [Documentation]    This keyword is used to verify the closed ccr In inventory and report manager
    ${ccr_data}    Read TestData From Excel    TC_26   CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Inventory And Verify The Closed CCR    ${ccr_data}   ${PREVIOUS_CCR_NO}
    Closed CCR Verification In Report Mangaer     ${ccr_data}   ${PREVIOUS_CCR_NO}
    Verification of Maintain Deliverable    ${ccr_data}
    Logout From VLMS Application
