*** Settings ***
Documentation     This suite contains test cases of processflow 8
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    False    PF8
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    False    PF8
Test Tags         test:retry(1)    testcase    Sanity    Regression
Resource          ../Config/super.resource
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***
Validate User Is Able Initiate Task, Assign & Author The Document And Route For Approval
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

Validate Approver Is Able To Approve The Document
    [Tags]    PF8TC28
    [Documentation]    TC_02 Approve The Document from approver login.
    ${author_doc_data}    Read TestData From Excel    TC_02_08    Author
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve Document    ${DOC_NO}    ${author_doc_data}[AcceptMsg]    ${author_doc_data}[PageTab]
    Approve Document    ${author_doc_data}    ${APPROVER}    ${APPROVER_PASSWORD}
    # Log Actual And Expected Results    ${author_doc_data}[ActualResult]    ${author_doc_data}[ExpectedResult]
    Log Actual And Expected Results    The Document is Approved    The Document should be Approved

Validate User Is Able To Create Form
    [Tags]    PF8TC1
    [Documentation]    TC_01,02,03,04 Create Form
    [Setup]    Start Recording    False    T1
    [Teardown]    Stop Recording    False    T1
    ${form_data}    Read TestData From Excel    TC_01    CrteForm
    ${field_data1}    Read TestData From Excel    TC_02    CrteForm
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Form Page
    ${EXPECTED_MESSAGE}    Create Form    ${form_data}    ${field_data1}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${form_data}[ButtonOption]
    # Log Actual And Expected Results    ${field_data1}[ActualResult]    ${field_data1}[ExpectedResult]
    Log Actual And Expected Results    Form is Created    Form should be Created

Validate User Is Able To Create Risk Model
    [Tags]    PF8TC5
    [Documentation]    TC_05,06,07,08,09,10,11,12 Create Risk Model
    [Setup]    Start Recording    False    T5
    [Teardown]    Stop Recording    False    T5
    ${riskmodel_data}    Read TestData From Excel    TC_05    RiskModel
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    ${riskmodel_data}[Module]    ${riskmodel_data}[TabOption]    ${riskmodel_data}[SubMenu]    ${riskmodel_data}[PageName]    ${riskmodel_data}[JSClick]
    Create Custom Risk Model    ${riskmodel_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${riskmodel_data}[ButtonOption]
    # Log Actual And Expected Results    ${riskmodel_data}[ActualResult]    ${riskmodel_data}[ExpectedResult]
    Log Actual And Expected Results    Risk Model is Created    Risk Model should be Created

Validate User Is Able To Create Risk Assessment
    [Tags]    PF8TC13
    [Documentation]    TC_13,14,15,16 Create Risk Assessment
    [Setup]    Start Recording    False    T13
    [Teardown]    Stop Recording    False    T13
    ${risk_assessment_data}    Read TestData From Excel    TC_13    RiskAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Wait Until Time    120
    Navigate To Risk Assessment Page
    Enter Details For Risk Level Grid    ${risk_assessment_data}    ${RISKMODEL_NAME}    ${DOC_NO}
    ${EXPECTED_MESSAGE}    Enter Details To Create Risk Assessment    ${risk_assessment_data}    ${RISK_ASSESSMENT_ID}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assessment_data}[ButtonOption]
    # Log Actual And Expected Results    ${risk_assessment_data}[ActualResult]    ${risk_assessment_data}[ExpectedResult]
    Log Actual And Expected Results    Risk Assessment is Created    Risk Assessment should be Created
