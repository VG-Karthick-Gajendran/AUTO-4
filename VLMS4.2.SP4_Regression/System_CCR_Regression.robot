*** Settings ***
Documentation   This suite contains test cases of System CCR Regression
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    True    Sys_CCR_Reg
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    True    Sys_CCR_Reg
Resource          ../Config/super.resource
Test Tags         test:retry(1)    Regression    CCR_test
Test Teardown     Run Keywords    Close Browser


# *** Variables ***
# ${PREVIOUS_CCR_NO}    AT01-CCR-2025-0014.01
# ${CCR_ENTITY}    SystemCCR_172905
# ${CCR_ENTITY_NO}    172905



*** Test Cases ***
TC_01 Verify User Is Able to Create Entity For CCR
    [Documentation]    Verify User Is Able to Create Entity With Trace Matrix For CCR
    ${entity_data}    Read TestData From Excel    TC_10    Entity
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Entity    Create Entity
    Create Entity for Design Manager    ${entity_data}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${entity_data}[ButtonOption]   ${entity_data}[PopUpMessage]    ${entity_data}[CreatedItem]    ${entity_data}
    Logout From VLMS Application
    Set Suite Variable    ${CCR_ENTITY}    ${DM_ENTITY}
    Set Suite Variable    ${CCR_ENTITY_NO}    ${ENTITY_NO}

TC_02 Verify User Is Able To Initiate System Level CCR
    [Documentation]    Selecting FRS Documents, Inititate CCR,Previously Selected Checkboxes Status And Mousehover Text
    ${ccr_data}    Read TestData From Excel    TC_07    CCR
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Initiate CCR Page
    Enter Pre-requisite Details In Initiate CCR    ${ccr_data}    ${CCR_ENTITY}
    Add Documents Under Define Document Deliverables for System CCR    ${ccr_data}    ${CCR_ENTITY}
    Initiate CCR    ${ccr_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Logout From VLMS Application
    ${PREVIOUS_CCR_NO}    Set Variable    ${CCR_NO}
    Set Suite Variable    ${PREVIOUS_CCR_NO}

TC_03 Verify CCR Owner Is Able To Assess And Accept CCR
    [Documentation]    Login as a CCR Owner, Accept and Assess the CCR
    ${ccr_data}    Read TestData From Excel    TC_101    CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To CCR Owner Assessment Screen    ${PREVIOUS_CCR_NO}
    Accept CCR And Remove Documents From The Section    ${ccr_data}[DefinedContentTypes]
    Enter Details In CCR Owner Assessment    ${ccr_data}    ${USER}    ${USER_PASSWORD}    ${PREVIOUS_CCR_NO}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Logout From VLMS Application

TC_04 Verify User Is Able To Assess CCR As Stakeholder
    [Documentation]    Stakeholder Assessment
    ${ccr_data}    Read TestData From Excel    TC_13    CcrStakeholder
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Search Task Under My Task List    ${PREVIOUS_CCR_NO}
    Verify Task Is Displayed Under My Task List    ${PREVIOUS_CCR_NO}
    Navigate To Select CCR For Stakeholder Assessment    ${PREVIOUS_CCR_NO}
    Submit CCR From Stakeholder Assessment   ${ccr_data}    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Logout From VLMS Application

TC_05 Verify User Is Able To Route To Review And Review The CCR
    [Documentation]    Route the CCR to Review and Review the CCR as Reviewer
    ${ccr_data}    Read TestData From Excel    TC_101    CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To CCR Owner Page
    Search And Select The Value From The Section    ${PREVIOUS_CCR_NO}
    Allows the CCR to Route for Review    ${ccr_data}    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    Login to Application    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Navigate To CCR Review Page
    Search And Select The Value From The Section    ${PREVIOUS_CCR_NO}
    Accept and Approve CCR From Review Page    ${ccr_data}    ${APPROVER}    ${APPROVER_PASSWORD}    Review
    Logout From VLMS Application

TC_06 Verify User Is Able To Route the CCR to Approve And Route Back To Creator
    [Documentation]    Route the CCR to Approve and route back to creator
    ${ccr_data}    Read TestData From Excel    TC_102    CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To CCR Owner Page
    Search And Select The Value From The Section    ${PREVIOUS_CCR_NO}
    Allows the CCR to Route for Approve    ${ccr_data}    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    Login to Application    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Navigate To Edit CCR Page
    Search And Select The Value From The Section by Index    ${PREVIOUS_CCR_NO}    2
    Allows the CCR to Route Back to CCR Owner    ${ccr_data}    ${PREVIOUS_CCR_NO}    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Logout From VLMS Application

TC_07 Verify User Is Able To Route the CCR to Approve And Approve CCR
    [Documentation]    Route the CCR to Approve and route back to creator
    ${ccr_data}    Read TestData From Excel    TC_103    CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To CCR Owner Page
    Search And Select The Value From The Section    ${PREVIOUS_CCR_NO}
    Allows the Route Back to Creator CCR to Route for Approve    ${ccr_data}    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    Login to Application    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve CCR Page
    Search And Select The Value From The Section    ${PREVIOUS_CCR_NO}
    Accept and Approve CCR From Approve Page    ${ccr_data}    ${APPROVER}    ${APPROVER_PASSWORD}
    Logout From VLMS Application

TC_08 Verify User Is Able To Assign Define Deliverables And Route The Document
    # robocop: disable=too-long-test-case,too-many-calls-in-test-case
    [Documentation]    Verify User Is Able To Assign Define Deliverables And Route The Document
    ${ccr_data}    Read TestData From Excel    TC_16_1   CcrAssessment
    ${attach_ccr_data}    Read TestData From Excel    TC_07    CCR
    ${executable_assign_doc_data}    Read TestData From Excel    TC_17_0   Assign
    ${requirement_assign_doc_data}    Read TestData From Excel    TC_17_1   Assign
    ${author_doc_data}    Read TestData From Excel    TC_17_2    Author
    ${revise_doc_data}    Read TestData From Excel    TC_17_3    Assign
    ${addendum_doc_data}    Read TestData From Excel    TC_17_4    Assign
    ${author_data}    Read TestData From Excel    TC_18    Author
    ${execution_data}    Read TestData From Excel    TC_01_1    Execution
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Plan Implementation Page    ${PREVIOUS_CCR_NO}
    Assign Define Deliverables SystemCCR    ${ccr_data}    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}    ${executable_assign_doc_data}    ${requirement_assign_doc_data}    ${author_doc_data}    ${revise_doc_data}    ${addendum_doc_data}
    Author Define Deliverables SystemCCR    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}    ${author_data}
    Assign And Approve Execution Deliverables For SystemCCR    ${execution_data}    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Prepare Implementation Items    ${ccr_data}    ${USER}    ${USER_PASSWORD}    ${PREVIOUS_CCR_NO}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Logout From VLMS Application

TC_09 Verify User Is Able To Save Approved CCR Ready for Routing And Route To Approval
    [Documentation]    To Verify the save functionality in Approved CCR Ready for Routing screen and system allows to route for approval
    ${ccr_data}    Read TestData From Excel    TC_16_1   CcrAssessment
    ${attach_ccr_data}    Read TestData From Excel    TC_07    CCR
    ${approve_ccr_data}    Read TestData From Excel    TC_16_2   CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Change    Plan    Implementation Items    Select CCR to Implement    True
    Verify The Task Triggered Under The CCR Ready for Routing Grid    ${PREVIOUS_CCR_NO}
    Verify The Save Functionality In Approved CCR Ready for Routing Screen    ${ccr_data}    ${PREVIOUS_CCR_NO}
    Route to Review CCR For Closure    ${ccr_data}    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}    ${attach_ccr_data}
    Logout From VLMS Application
    Login to Application    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Navigate To CCR Closure Review Page    ${PREVIOUS_CCR_NO}
    Review CCR For Closure    ${ccr_data}    ${PREVIOUS_CCR_NO}    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Logout From VLMS Application
    Login to Application    ${USER}    ${USER_PASSWORD}
    Navigate To Plan Implementation Page    ${PREVIOUS_CCR_NO}
    Route to Approve CCR For Closure    ${approve_ccr_data}    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    Login to Application    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To CCR Closure Approval Page    ${PREVIOUS_CCR_NO}
    Approve CCR For Closure    ${approve_ccr_data}    ${PREVIOUS_CCR_NO}    ${APPROVER}    ${APPROVER_PASSWORD}
    Logout From VLMS Application

TC_10 Verify User Is Able To Terminate Saved CCR And Initiate System CCR
    [Documentation]    Terminate Saved CCR And Initiate System CCR
    ${save_ccr_data}    Read TestData From Excel    TC_03    CCR
    ${ccr_data}    Read TestData From Excel    TC_04    CCR
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Initiate CCR Page
    Verify Mandatory Field Alert    ${save_ccr_data}[Message]    val1_btnErrorAlertPopok
    Verify Terminate CCR from the saved CCR grid    ${save_ccr_data}    ${CCR_ENTITY}
    Navigate To Initiate CCR Page
    Enter Pre-requisite Details In Initiate CCR    ${ccr_data}    ${CCR_ENTITY}
    Add Documents Under Define Document Deliverables for System CCR    ${ccr_data}    ${CCR_ENTITY}
    Initiate CCR    ${ccr_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    ${PREVIOUS_CCR_NO}    Set Variable    ${CCR_NO}
    Set Suite Variable    ${PREVIOUS_CCR_NO}
    Logout From VLMS Application

TC_11 Verify CCR Owner Is Able To Assess And Decision Taking As Need More Info
    [Documentation]    Login as a CCR Owner, Accept and Assess And Decision Taking As Need More Info
    ${ccr_data}    Read TestData From Excel    TC_22_1    CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Search Task Under My Task List    ${PREVIOUS_CCR_NO}
    Verify Task Is Displayed Under My Task List    ${PREVIOUS_CCR_NO}
    Navigate To CCR Owner Assessment Screen    ${PREVIOUS_CCR_NO}
    Accept CCR And Remove Documents From The Defined Delivery Schedule Section    ${ccr_data}[DocContentTypes]    ${ccr_data}[DefinedContentTypes]
    Enter Decision Details In CCR Owner Assessment    ${ccr_data}    ${USER}    ${USER_PASSWORD}    ${PREVIOUS_CCR_NO}
    Logout From VLMS Application

TC_12 Verify User Is Able To Initiate System Level CCR With More Information
    [Documentation]    Selecting FRS Documents, Inititate CCR,Previously Selected Checkboxes Status And Mousehover Text
    ${ccr_data}    Read TestData From Excel    TC_05    CCR
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To CCR Initiate Screen    ${PREVIOUS_CCR_NO}
    Verify User Can Add And Remove Deliverable For Initiate Page    ${ccr_data}    ${CCR_ENTITY}
    Notification Alert Without Entering Comments In CCR Inititae Page
    Enter 500 Characters And Submit The More Information To CCR Owner    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application

TC_13 Verify CCR Owner Is Able To Take Decision As Reject And Re-Initiate Rejected CCR
    [Documentation]    ccr owner able to take decision as reject and re-initiate the ccr and approve the ccr
    ${ccr_data_reject}    Read TestData From Excel    TC_23    CcrAssessment
    ${ccr_data_Accept}    Read TestData From Excel    TC_101_1    CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To CCR Owner Assessment Screen    ${PREVIOUS_CCR_NO}
    Enter Decision Details In CCR Owner Assessment    ${ccr_data_reject}    ${USER}    ${USER_PASSWORD}    ${PREVIOUS_CCR_NO}
    Re-Initiate CCR Rejected by CCR Owner And Route to Approval   ${ccr_data_Accept}    ${PREVIOUS_CCR_NO}
    Logout From VLMS Application

TC_14 Verify Recall CCR In WIP CCR Routed To Stakeholders And Route Back To Stakeholders
    [Documentation]    allow user to recall ccr and route back to stakeholders after verifing without selecting route back to stakeholders checkbox
    ${ccr_data_Accept}    Read TestData From Excel    TC_101_1    CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To CCR Owner Assessment Screen    ${PREVIOUS_CCR_NO}
    Recall CCR In WIP CCR Routed to Stakeholders    ${ccr_data_Accept}    ${USER}    ${USER_PASSWORD}    ${PREVIOUS_CCR_NO}
    Navigate To CCR Owner Assessment Screen    ${PREVIOUS_CCR_NO}
    Verify Route Back To Stakeholders Without Selecting The Route CCR Back To Checkbox    ${USER}    ${USER_PASSWORD}
    Allow User To Route Back To Stakeholders    ${USER}    ${USER_PASSWORD}    ${PREVIOUS_CCR_NO}
    Logout From VLMS Application

TC_15 Verify The Transfer Task In Stakeholder Assessment And Assess CCR
    [Documentation]    verify the Transfer Task in Stakeholder assessment and assess CCR by transferred user
    ${ccr_data}    Read TestData From Excel    TC_14    CcrStakeholder
    ${transferred_ccr_data}    Read TestData From Excel    TC_13    CcrStakeholder
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Select CCR For Stakeholder Assessment    ${PREVIOUS_CCR_NO}
    Submit CCR From Stakeholder Assessment   ${ccr_data}    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Logout From VLMS Application
    Login to Application    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Search Task Under My Task List    ${PREVIOUS_CCR_NO}
    Verify Task Is Displayed Under My Task List    ${PREVIOUS_CCR_NO}
    Navigate To Select CCR For Stakeholder Assessment    ${PREVIOUS_CCR_NO}
    Submit CCR From Stakeholder Assessment   ${transferred_ccr_data}    ${PREVIOUS_CCR_NO}    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${transferred_ccr_data}[SucessMessageOption]
    Logout From VLMS Application

TC_16 Verify User Is Able To Route the CCR to Approve And Reject Approval Task
    [Documentation]    Route the CCR to Approve and reject the approval task
    ${ccr_data}    Read TestData From Excel    TC_104    CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To CCR Owner Page
    Search And Select The Value From The Section    ${PREVIOUS_CCR_NO}
    Allows the CCR to Route for Approve    ${ccr_data}    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    Login to Application    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve CCR Page
    Search And Select The Value From The Section    ${PREVIOUS_CCR_NO}
    Accept and Approve CCR From Approve Page    ${ccr_data}    ${APPROVER}    ${APPROVER_PASSWORD}
    Logout From VLMS Application

TC_17 Verify User Is Able To Reinitiate Rejected CCR to Approve And Approve CCR
    [Documentation]    Route the CCR to Approve and approve the CCR
    ${ccr_data}    Read TestData From Excel    TC_103    CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To CCR Owner Page
    Search And Select The Value From The Section    ${PREVIOUS_CCR_NO}
    Allows the Route Back to Creator CCR to Route for Approve    ${ccr_data}    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    Login to Application    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve CCR Page
    Search And Select The Value From The Section    ${PREVIOUS_CCR_NO}
    Accept and Approve CCR From Approve Page    ${ccr_data}    ${APPROVER}    ${APPROVER_PASSWORD}
    Logout From VLMS Application

TC_18 Complete Defined Deiverable Task In Plan Implementation
    ${ccr_data}    Read TestData From Excel    TC_16_1   CcrAssessment
    ${attach_ccr_data}    Read TestData From Excel    TC_04    CCR
    ${executable_assign_doc_data}    Read TestData From Excel    TC_17_0   Assign
    ${requirement_assign_doc_data}    Read TestData From Excel    TC_17_1   Assign
    ${author_doc_data}    Read TestData From Excel    TC_17_2    Author
    ${revise_doc_data}    Read TestData From Excel    TC_17_3    Assign
    ${addendum_doc_data}    Read TestData From Excel    TC_17_4    Assign
    ${author_data}    Read TestData From Excel    TC_18    Author
    ${execution_data}    Read TestData From Excel    TC_01    Execution
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Plan Implementation Page    ${PREVIOUS_CCR_NO}
    Assign Define Deliverables SystemCCR    ${ccr_data}    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}    ${executable_assign_doc_data}    ${requirement_assign_doc_data}    ${author_doc_data}    ${revise_doc_data}    ${addendum_doc_data}
    Author Define Deliverables SystemCCR    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}    ${author_data}
    Assign And Approve Execution Deliverables For SystemCCR    ${execution_data}    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application

TC_19 Prepare Plan Implementation And Route to CCR Closure Approval
    [Documentation]    complete the Plan Implementation And Route to CCR Closure Approval
    ${ccr_data}    Read TestData From Excel    TC_16_1   CcrAssessment
    ${attach_ccr_data}    Read TestData From Excel    TC_04    CCR
    ${approve_ccr_data}    Read TestData From Excel    TC_16_3   CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Plan Implementation Page    ${PREVIOUS_CCR_NO}
    Prepare Implementation Items    ${ccr_data}    ${USER}    ${USER_PASSWORD}    ${PREVIOUS_CCR_NO}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Plan Implementation Page    ${PREVIOUS_CCR_NO}
    Enter Attachment Details in Plan Implementation Page    ${attach_ccr_data}
    Route to Approve CCR For Closure    ${approve_ccr_data}    ${PREVIOUS_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    Login to Application    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To CCR Closure Approval Page    ${PREVIOUS_CCR_NO}
    Approve CCR For Closure    ${approve_ccr_data}    ${PREVIOUS_CCR_NO}    ${APPROVER}    ${APPROVER_PASSWORD}
    Logout From VLMS Application

TC_20 Reject CCR Closure Transferred Task And Approve CCR Closure
    [Documentation]    Stakeholder Assessment
    ${ccr_data}    Read TestData From Excel    TC_04    CCR
    ${approve_ccr_data}    Read TestData From Excel    TC_16_2   CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${TRANSFER_USER}    ${TRANSFER_USER_PASSWORD}
    Search Task Under My Task List    ${PREVIOUS_CCR_NO}
    Verify Task Is Displayed Under My Task List    ${PREVIOUS_CCR_NO}
    Navigate To CCR Closure Approval Page    ${PREVIOUS_CCR_NO}
    Reject Transfer Task For CCR Closure Approval    ${TRANSFER_USER}    ${TRANSFER_USER_PASSWORD}    ${PREVIOUS_CCR_NO}
    Logout From VLMS Application
    Login to Application    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To CCR Closure Approval Page    ${PREVIOUS_CCR_NO}
    Approve CCR For Closure    ${approve_ccr_data}    ${PREVIOUS_CCR_NO}    ${APPROVER}    ${APPROVER_PASSWORD}
    Verify CCR status in Inventory screen    ${PREVIOUS_CCR_NO}
    Navigate To Entity And Expand Tree View    ${ccr_data}[TreeView]    ${CCR_ENTITY}
    Verify Document Approved Status    ${CCR_DOC_NO}    APPROVED
    Logout From VLMS Application

TC_21 Verify User Is Able to Create Entity For Child CCR
    [Documentation]    Verify User Is Able to Create Entity With Trace Matrix For Child CCR
    ${entity_data}    Read TestData From Excel    TC_10    Entity
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Entity    Create Entity
    Create Entity for Design Manager    ${entity_data}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${entity_data}[ButtonOption]   ${entity_data}[PopUpMessage]    ${entity_data}[CreatedItem]    ${entity_data}
    Logout From VLMS Application
    Set Suite Variable    ${CCR_ENTITY}    ${DM_ENTITY}
    Set Suite Variable    ${CCR_ENTITY_NO}    ${ENTITY_NO}

TC_22 Verify User Is Able To Initiate System Level Child CCR
    [Documentation]    Selecting FRS Documents, Inititate Child CCR,Previously Selected Checkboxes Status And Mousehover Text
    ${ccr_data}    Read TestData From Excel    TC_06    CCR
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Initiate CCR Page
    Enter Pre-requisite Details In Initiate CCR    ${ccr_data}    ${CCR_ENTITY}
    Add Documents Under Define Document Deliverables for System CCR    ${ccr_data}    ${CCR_ENTITY}
    Initiate CCR    ${ccr_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Logout From VLMS Application
    ${CHILD_CCR_NO}    Set Variable    ${CCR_NO}
    Set Suite Variable    ${CHILD_CCR_NO}

TC_23 Verify CCR Owner Is Able To Assess And Accept Child CCR
    [Documentation]    Login as a CCR Owner, Accept and Assess the Child CCR
    ${ccr_data}    Read TestData From Excel    TC_101_1    CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To CCR Owner Assessment Screen    ${CHILD_CCR_NO}
    Enter Decision Details In CCR Owner Assessment    ${ccr_data}    ${USER}    ${USER_PASSWORD}    ${CHILD_CCR_NO}
    Logout From VLMS Application

TC_24 Verify User Is Able To Assess Child CCR As Stakeholder
    [Documentation]    Stakeholder Assessment
    ${ccr_data}    Read TestData From Excel    TC_13    CcrStakeholder
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Select CCR For Stakeholder Assessment    ${CHILD_CCR_NO}
    Submit CCR From Stakeholder Assessment   ${ccr_data}    ${CHILD_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Logout From VLMS Application

TC_25 Verify User Is Able To Route To Review And Review The Child CCR
    [Documentation]    Route the CCR to Review and Review the Child CCR as Reviewer
    ${ccr_data}    Read TestData From Excel    TC_101    CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To CCR Owner Page
    Search And Select The Value From The Section    ${CHILD_CCR_NO}
    Allows the CCR to Route for Review    ${ccr_data}    ${CHILD_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    Login to Application    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Navigate To CCR Review Page
    Search And Select The Value From The Section    ${CHILD_CCR_NO}
    Accept and Approve CCR From Review Page    ${ccr_data}    ${APPROVER}    ${APPROVER_PASSWORD}    Review
    Logout From VLMS Application

TC_26 Verify User Is Able To Route the Child CCR to Approve And Route Back To Creator
    [Documentation]    Route the Child CCR to Approve and route back to creator
    ${ccr_data}    Read TestData From Excel    TC_102    CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To CCR Owner Page
    Search And Select The Value From The Section    ${CHILD_CCR_NO}
    Allows the CCR to Route for Approve    ${ccr_data}    ${CHILD_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    Login to Application    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Navigate To Edit CCR Page
    Search And Select The Value From The Section by Index    ${CHILD_CCR_NO}    2
    Allows the CCR to Route Back to CCR Owner    ${ccr_data}    ${CHILD_CCR_NO}    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Logout From VLMS Application

TC_27 Verify User Is Able To Route the Child CCR to Approve And Approve Child CCR
    [Documentation]    Route the Child CCR to Approve and route back to creator
    ${ccr_data}    Read TestData From Excel    TC_103    CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To CCR Owner Page
    Search And Select The Value From The Section    ${CHILD_CCR_NO}
    Allows the Route Back to Creator CCR to Route for Approve    ${ccr_data}    ${CHILD_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    Login to Application    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve CCR Page
    Search And Select The Value From The Section    ${CHILD_CCR_NO}
    Accept and Approve CCR From Approve Page    ${ccr_data}    ${APPROVER}    ${APPROVER_PASSWORD}
    Logout From VLMS Application

TC_28 Prepare Plan Implementation Through Project As Yes
    [Documentation]    define the deliverable through project as Yes
    ${ccr_data}    Read TestData From Excel    TC_16_4   CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Plan Implementation Page    ${CHILD_CCR_NO}
    Prepare Plan Implementation With Deliverables Through Project    ${ccr_data}    ${CHILD_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application

TC_29 Create CCR Project And Complete Deliverables Through Content Manager
    [Documentation]    create a project which is triggered from CCR and Complete the deliverables from Content Manger
    ${Project_data}    Read TestData From Excel    TC_08    Project_Regression
    ${Content_Author_data}    Read TestData From Excel    TC_54    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Define CCR Project Screen    ${CHILD_CCR_NO}
    Enter Details to Create CCR Project    ${Project_data}    ${USER}    ${USER_PASSWORD}    ${CCR_ENTITY}
    Authoring External Document Coming Through Project    ${PROJECT_ID}    ${content_author_data}    ${project_data}    ${USER}    ${USER_PASSWORD}    ${project_data}[Predecessor]
    Logout From VLMS Application

TC_30 Prepare Plan Implementation And Route to Child CCR Closure Approval
    [Documentation]    complete the Plan Implementation And Route to CCR Closure Approval
    ${ccr_data}    Read TestData From Excel    TC_06    CCR
    ${approve_ccr_data}    Read TestData From Excel    TC_16_3   CcrAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Plan Implementation Page    ${CHILD_CCR_NO}
    Route to Approve CCR For Closure    ${approve_ccr_data}    ${CHILD_CCR_NO}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application
    Login to Application    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To CCR Closure Approval Page    ${CHILD_CCR_NO}
    Approve CCR For Closure    ${approve_ccr_data}    ${CHILD_CCR_NO}    ${APPROVER}    ${APPROVER_PASSWORD}
    Verify CCR status in Inventory screen    ${CHILD_CCR_NO}
    Navigate To Entity And Expand Tree View    ${ccr_data}[TreeView]    ${CCR_ENTITY}
    Verify Document Approved Status    ${CCR_DOC_NO}    APPROVED
    Logout From VLMS Application

TC_31 Create CCR AdHoc Report
    [Documentation]    Generate The CCR Adhoc report, download Excel and PDF file
    ${report_data}    Read TestData From Excel    TC_04    Report
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Permission for ADHOC Audit Trail Report    ${report_data}    Manager
    Navigate To Ad Hoc Report Page
    Enter Adhoc Reports Details    ${report_data}
    Verify Preview Of Ad Hoc Report    ${report_data}
    Download Excel Report
    Print Preview    ${report_data}
    Submit Electronic Sign And Verify Notification Message    ${USER}    ${USER_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
    Download PDF Report    ${REPORT_TITLE}    ${report_data}[PDFName]
    Logout From VLMS Application
