*** Settings ***
Documentation   This suite contains test cases of Risk Manager for Regression
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    True    SM_Reg
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    True    SM_Reg
Resource          ../Config/super.resource
Test Tags         test:retry(1)    Regression    Risk_test
Test Teardown     Run Keywords    Close Browser


*** Test Cases ***
TC_Initiate, Assign & Author The Document And Route For Approval For Enforcement Activity
    [Tags]    PF8TC18
    [Documentation]    TC_01 Initiate Task, Assign & Author the Document and Route for Approval
    ${initiate_data}    Read TestData From Excel    TC_01_07    Initiate
    ${assign_doc_data}    Read TestData From Excel    TC_01_07    Assign
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Initiate Authoring Task
    Initiate Authoring Task    ${initiate_data}
    Verify Success Message    ${initiate_data}[Message]    ${initiate_data}[ButtonOption]
    Assign Document Author    ${assign_doc_data}    ${USER}    ${USER_PASSWORD}
    Verify Document Is Assigned    ${assign_doc_data}[ButtonOption]    ${assign_doc_data}[PageTitle]
    ${REG_DOC_NO}    Set Variable    ${DOC_NO}
    Set Suite Variable    ${REG_DOC_NO}
    Navigate To Document From My Task List    ${REG_DOC_NO}
    Route Document For Peer Review/Approval    ${assign_doc_data}[AcceptMsg]    ${assign_doc_data}[PageTab]    ${assign_doc_data}
    Verify Document Is Routed For Peer Review/Review/Approval    ${USER}    ${USER_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
    # Log Actual And Expected Results    ${assign_doc_data}[ActualResult]    ${assign_doc_data}[ExpectedResult]
    Log Actual And Expected Results    Document is Routed for Approval    Document should be Routed for Approval

TC_Verify Approver Is Able To Approve The Document For Enforcement Activity
    [Tags]    PF8TC28
    [Documentation]    TC_02 Approve The Document from approver login.
    ${author_doc_data}    Read TestData From Excel    TC_02_07    Author
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve Document    ${REG_DOC_NO}    ${author_doc_data}[AcceptMsg]    ${author_doc_data}[PageTab]
    Approve Document    ${author_doc_data}    ${APPROVER}    ${APPROVER_PASSWORD}
    # Log Actual And Expected Results    ${author_doc_data}[ActualResult]    ${author_doc_data}[ExpectedResult]
    Log Actual And Expected Results    The Document is Approved    The Document should be Approved

TC_Initiate, Assign & Author The Document And Route For Approval
    [Tags]    PF8TC18
    [Documentation]    TC_01 Initiate Task, Assign & Author the Document and Route for Approval
    ${initiate_data}    Read TestData From Excel    TC_01_08    Initiate
    ${assign_doc_data}    Read TestData From Excel    TC_01_08    Assign
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Initiate Authoring Task
    Initiate Authoring Task    ${initiate_data}
    Verify Success Message    ${initiate_data}[Message]    ${initiate_data}[ButtonOption]
    Assign Document Author    ${assign_doc_data}    ${USER}    ${USER_PASSWORD}
    Verify Document Is Assigned    ${assign_doc_data}[ButtonOption]    ${assign_doc_data}[PageTitle]
    Navigate To Document From My Task List    ${DOC_NO}
    Route Document For Peer Review/Approval    ${assign_doc_data}[AcceptMsg]    ${assign_doc_data}[PageTab]    ${assign_doc_data}
    Verify Document Is Routed For Peer Review/Review/Approval    ${USER}    ${USER_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
    # Log Actual And Expected Results    ${assign_doc_data}[ActualResult]    ${assign_doc_data}[ExpectedResult]
    Log Actual And Expected Results    Document is Routed for Approval    Document should be Routed for Approval

TC_Verify Approver Is Able To Approve The Document
    [Tags]    PF8TC28
    [Documentation]    TC_02 Approve The Document from approver login.
    ${author_doc_data}    Read TestData From Excel    TC_02_08    Author
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve Document    ${DOC_NO}    ${author_doc_data}[AcceptMsg]    ${author_doc_data}[PageTab]
    Approve Document    ${author_doc_data}    ${APPROVER}    ${APPROVER_PASSWORD}
    # Log Actual And Expected Results    ${author_doc_data}[ActualResult]    ${author_doc_data}[ExpectedResult]
    Log Actual And Expected Results    The Document is Approved    The Document should be Approved

TC_Create Entity For Risk Assessment For System Level
    [Tags]    Regression
    [Documentation]    Create Entity for Risk Assessment for System Level
    ${entity_data}    Read TestData From Excel    TC_15    Entity
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab    ${entity_data}[Module]    ${entity_data}[Function]    ${entity_data}[Item]    ${entity_data}[PageName]
    Create Entity for Design Manager    ${entity_data}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${entity_data}[ButtonOption]   ${entity_data}[PopUpMessage]    ${entity_data}[CreatedItem]    ${entity_data}
    Logout From VLMS Application

TC_Create And Review Risk Assessment For System Level
    [Tags]    Regression
    [Documentation]    Create and review risk assessment for System Level
    ${risk_assessment_data}    Read TestData From Excel    TC_03    Risk
    ${review_risk_assessment_data}    Read TestData From Excel    TC_02    Risk
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Risk Assessment Page
    Enter Details For Risk Level Grid    ${risk_assessment_data}    ${risk_assessment_data}[RiskModel]    entity_name=${ENTITY}
    ${EXPECTED_MESSAGE}    Enter Details To Create Risk Assessment    ${risk_assessment_data}    ${RISK_ASSESSMENT_ID}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assessment_data}[ButtonOption]
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Navigate To Review Risk Assessment Page    ${RISK_ASSESSMENT_ID}
    ${EXPECTED_MESSAGE}    Accept And Review Risk Assessment    ${review_risk_assessment_data}    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${review_risk_assessment_data}[ButtonOption]
    Logout From VLMS Application

TC_Verify System Allows To Route To Approval And Back To Creator Risk Assessment
    [Tags]    Regression
    [Documentation]    route to apporval and route back to creator for system levle risk assessment
    ${risk_assessment_data}    Read TestData From Excel    TC_02    Risk
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Risk Assessment Page With Task    ${RISK_ASSESSMENT_ID}
    ${EXPECTED_MESSAGE}    Route The Reviewed Risk Assessment For Approval    ${risk_assessment_data}    ${RISK_ASSESSMENT_ID}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assessment_data}[ButtonOption]
    Navigate To Edit Risk Assessment Page    ${RISK_ASSESSMENT_ID}
    ${EXPECTED_MESSAGE}    Route The Risk Assessment Back To Creator    ${risk_assessment_data}    ${RISK_ASSESSMENT_ID}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assessment_data}[ButtonOption]
    Logout From VLMS Application

TC_Verify System Allows To Reinitiate The Route To Approval And Reject Approval Risk Assessment
    [Tags]    Regression
    [Documentation]    reinitiate the route to approval an reject the approval for system levle risk assessment
    ${risk_assessment_data}    Read TestData From Excel    TC_02    Risk
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Risk Assessment Page With Task    ${RISK_ASSESSMENT_ID}
    ${EXPECTED_MESSAGE}    Reinitiate And Route The Risk Assessment For Approval    ${risk_assessment_data}    ${RISK_ASSESSMENT_ID}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assessment_data}[ButtonOption]
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve Risk Assessment Page    ${RISK_ASSESSMENT_ID}
    ${EXPECTED_MESSAGE}    Accept And Reject The Route To Approval Risk Assessment    ${risk_assessment_data}    ${RISK_ASSESSMENT_ID}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assessment_data}[ButtonOption]
    Logout From VLMS Application

TC_Verify System Allows To Reinitiate The Rejected Task And Approve Risk Assessment
    [Tags]    Regression
    [Documentation]    reinitiate the rejected task and approve system level risk assessment
    ${risk_assessment_data}    Read TestData From Excel    TC_02    Risk
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Risk Assessment Page With Task    ${RISK_ASSESSMENT_ID}
    ${EXPECTED_MESSAGE}    Reinitiate And Route The Risk Assessment For Approval    ${risk_assessment_data}    ${RISK_ASSESSMENT_ID}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assessment_data}[ButtonOption]
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve Risk Assessment Page    ${RISK_ASSESSMENT_ID}
    ${EXPECTED_MESSAGE}    Approve Risk Assessment    ${risk_assessment_data}    ${RISK_ASSESSMENT_ID}    ${APPROVER}    ${APPROVER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assessment_data}[ButtonOption]
    Logout From VLMS Application

TC_Verify That System Allows To Deactivate Risk Process
    [Tags]    Regression
    [Documentation]    TC to deactivate Risk Process
    ${risk_process_data}    Read TestData From Excel    TC_04    Risk
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Risk    Create    Risk Process    Create Risk Process    True
    Create Risk Process    ${risk_process_data}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Risk    Edit    Risk Process    Select Risk Process to Edit    True
    Deactivate Risk Process    ${risk_process_data}    ${USER}    ${USER_PASSWORD}
    Activate Risk Process    ${risk_process_data}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application

TC_Create FMEA Risk Model For System Level
    [Tags]    Regression
    [Documentation]    TC to create FMEA risk moel
    ${risk_model_data}    Read TestData From Excel    TC_06    RiskModel
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Risk    Create    Risk Model    Create Risk Model Levels    True
    Enter Details TO Create FMEA Risk Model    ${risk_model_data}
    Submit Details To Create FMEA Risk Model    ${risk_model_data}    ${USER}    ${USER_PASSWORD}

TC_Verify System Allows To Remove Multiple Saved Risk Models Under Saved Risk Models
    [Tags]    Regression
    [Documentation]    TC to create FMEA risk moel
    ${risk_model_data}    Read TestData From Excel    TC_06    RiskModel
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Risk    Create    Risk Model    Create Risk Model Levels    True
    Save Multiple Saved Risk Models    ${risk_model_data}
    ${EXPECTED_MESSAGE}    Remove Saved Risk Model Under Saved Risk Models    ${risk_model_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_model_data}[ButtonOption]

TC_Create FMEA Risk Model For Functional Level
    [Tags]    Regression
    [Documentation]    TC to create FMEA risk moel
    ${risk_model_data}    Read TestData From Excel    TC_07    RiskModel
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Risk    Create    Risk Model    Create Risk Model Levels    True
    Enter Details TO Create FMEA Risk Model    ${risk_model_data}
    Submit Details To Create FMEA Risk Model    ${risk_model_data}    ${USER}    ${USER_PASSWORD}

TC_Create Risk Assessment For Requirement Level
    [Tags]    Regression
    [Documentation]    Create Risk Assessment
    ${risk_assessment_data}    Read TestData From Excel    TC_14    RiskAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Risk Assessment Page
    Enter Details For Risk Level Grid    ${risk_assessment_data}    ${RISK_MODEL_NAME}    ${REG_DOC_NO}
    ${EXPECTED_MESSAGE}    Enter Details To Create Risk Assessment    ${risk_assessment_data}    ${RISK_ASSESSMENT_ID}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assessment_data}[ButtonOption]
    Logout From VLMS Application

TC_Verify System Allows Enforcement Activity To Execute For Snapshot And Attachment
    [Documentation]     Validate user able take execption without failures completed
    [Tags]    Regression
    ${exception_data}    Read TestData From Excel    TC_07    Execution Reg
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Initiate Execution Page
    Enter Initiate Execution Details with first Document Number    ${exception_data}
    Verify Confirmation Popup    ${INITIATE_EXECUTION_SUCCESS_MSG}    btnMessageOk
    Enter Assign Execution Task Details    ${exception_data}    ${AUTHOR}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${ASSIGN_EXECUTION_SUCCESS_MSG}
    Navigate To Module Tab    Execution    Execute    Electronic    Select Document to Execute
    Enter Task Details And Navigate To Electronic Execution    ${exception_data}
    Enforcement Activity To Execute And Verify Electronic Execution For Snapshot And Attachment    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${exception_data}
    Navigate To Exception Assessment Page    ${DEVIATION_NO}
    Enter Assess Exception With Decisions    ${exception_data}    ${exception_data}[Decision]
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${SUSPENDED_EXCEPTION_MESSAGE}
    Navigate To Suspended Exception Assessment Page    ${EXECUTION_ID}
    Enter Details In Re-Initiate Task    ${exception_data}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${RE-INITIATE SUCESS MESSAGE}
    Navigate To Exception Assessment Page    ${DEVIATION_NO}
    Exception Decision Verifications    ${exception_data}
    Enter Assess Exception With Decisions    ${exception_data}    ${exception_data}[Decision1]
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${NO_IMPACT_EXCEPTION_MESSAGE}
    ReExecute Failed Step For Enforcement Activity    ${exception_data}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Route The Execution To Approval/Review    ${exception_data}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXECUTION_SUCCESS_MESSAGE}
    Logout From VLMS Application
    Login To VLMS    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve Execution Page    ${EXECUTION_ID}
    Approve Execution.exe    ${exception_data}    ${exception_data}[ExpectedMessage]    Approve Execution Task Details
    Submit Electronic Sign And Verify Notification Message    ${APPROVER}    ${APPROVER_PASSWORD}    ${EXECUTION_APPROVAL_MESSAGE}
    Logout From VLMS Application

TC_Create Risk Assessment And Route To Review For Requirement Level
    [Tags]    Regression
    [Documentation]    Create Risk Assessment and route to review
    ${risk_assessment_data}    Read TestData From Excel    TC_01    Risk
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Risk Assessment Page
    Enter Details For Risk Level Grid    ${risk_assessment_data}    ${risk_assessment_data}[RiskModel]    ${DOC_NO}
    ${EXPECTED_MESSAGE}    Enter Details To Create Risk Assessment    ${risk_assessment_data}    ${RISK_ASSESSMENT_ID}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assessment_data}[ButtonOption]
    Logout From VLMS Application
 
TC_Verify System Allows To Complete The Review For Risk Assessment
    [Tags]    Regression
    [Documentation]    Create Risk Assessment and route to review
    ${risk_assessment_data}    Read TestData From Excel    TC_02    Risk
    Login To VLMS Application    ${BASE_URL}    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Navigate To Review Risk Assessment Page    ${RISK_ASSESSMENT_ID}
    ${EXPECTED_MESSAGE}    Accept And Review Risk Assessment    ${risk_assessment_data}    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assessment_data}[ButtonOption]
    Logout From VLMS Application

TC_Verify System Allows To Route The Risk Assessment For Approval
    [Tags]    Regression
    [Documentation]    Create Risk Assessment and route to review
    ${risk_assessment_data}    Read TestData From Excel    TC_02    Risk
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Risk Assessment Page With Task    ${RISK_ASSESSMENT_ID}
    ${EXPECTED_MESSAGE}    Route The Reviewed Risk Assessment For Approval    ${risk_assessment_data}    ${RISK_ASSESSMENT_ID}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assessment_data}[ButtonOption]
    Logout From VLMS Application

TC_Verify System Allows To Route The Risk Assessment Back To Creator
    [Tags]    Regression
    [Documentation]    Create Risk Assessment and route back creator
    ${risk_assessment_data}    Read TestData From Excel    TC_02    Risk
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Edit Risk Assessment Page    ${RISK_ASSESSMENT_ID}
    ${EXPECTED_MESSAGE}    Route The Risk Assessment Back To Creator    ${risk_assessment_data}    ${RISK_ASSESSMENT_ID}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assessment_data}[ButtonOption]
    Logout From VLMS Application

TC_Verify System Allows To Reinitiate The Risk Assessment For Approval
    [Tags]    Regression
    [Documentation]    Create Risk Assessment and route to approve
    ${risk_assessment_data}    Read TestData From Excel    TC_02    Risk
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Risk Assessment Page With Task    ${RISK_ASSESSMENT_ID}
    ${EXPECTED_MESSAGE}    Reinitiate And Route The Risk Assessment For Approval    ${risk_assessment_data}    ${RISK_ASSESSMENT_ID}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assessment_data}[ButtonOption]
    Logout From VLMS Application

TC_Verify System Allows To Reject The Approval Of Risk Assessment
    [Tags]    Regression
    [Documentation]    Create Risk Assessment and route to approve
    ${risk_assessment_data}    Read TestData From Excel    TC_02    Risk
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve Risk Assessment Page    ${RISK_ASSESSMENT_ID}
    ${EXPECTED_MESSAGE}    Accept And Reject The Route To Approval Risk Assessment    ${risk_assessment_data}    ${RISK_ASSESSMENT_ID}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assessment_data}[ButtonOption]
    Logout From VLMS Application

TC_Verify System Allows To Reinitiate The Rejected Risk Assessment For Approval
    [Tags]    Regression
    [Documentation]    Create Risk Assessment and route to approve
    ${risk_assessment_data}    Read TestData From Excel    TC_02    Risk
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Risk Assessment Page With Task    ${RISK_ASSESSMENT_ID}
    ${EXPECTED_MESSAGE}    Reinitiate And Route The Risk Assessment For Approval    ${risk_assessment_data}    ${RISK_ASSESSMENT_ID}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assessment_data}[ButtonOption]
    Logout From VLMS Application

TC_Verify System Allows To Approve Risk Assessment
    [Tags]    Regression
    [Documentation]    Create Risk Assessment and route to approve
    ${risk_assessment_data}    Read TestData From Excel    TC_02    Risk
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve Risk Assessment Page    ${RISK_ASSESSMENT_ID}
    ${EXPECTED_MESSAGE}    Approve Risk Assessment    ${risk_assessment_data}    ${RISK_ASSESSMENT_ID}    ${APPROVER}    ${APPROVER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assessment_data}[ButtonOption]
    Logout From VLMS Application
