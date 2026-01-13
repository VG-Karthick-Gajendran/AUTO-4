*** Settings ***
Documentation     This suite contains test cases of processflow 10
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    False    PF10
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    False    PF10
Resource          ../Config/super.resource
Test Tags    test:retry(1)    testcase    Sanity    Regression
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***
Validate User Able To Create Decision Tree
    [Tags]    PF10TC1
    [Documentation]    TC_01 Create Decision Tree
    # [Setup]    Start Recording    False    T1
    # [Teardown]    Stop Recording    False    T1
    ${decision_tree_data}    Read TestData From Excel    TC_01    DecisionTree
    Login To VLMS Application    ${BASE_URL}    ${TEST_USER}    ${TEST_PASSWORD}
    Navigate To Module Tab    ${decision_tree_data}[Module]    ${decision_tree_data}[TabOption]    ${decision_tree_data}[SubMenu]    ${decision_tree_data}[PageTitle]
    Enter Details In Decision Tree Page    ${decision_tree_data}
    Handle Electronic Sign    ${TEST_USER}    ${TEST_PASSWORD}    ${decision_tree_data}[Button]    ${decision_tree_data}[ReasonForEsign]
    Verify Confirmation Popup    ${DECISION_TREE_SUCCESS_MESSAGE}    ${decision_tree_data}[ButtonOption]
    Logout From VLMS Application
    Log Actual And Expected Results    Decision Tree is Created    Decision Tree should be Created

Validate User Able To Author The Excel Document
    [Tags]    PF10TC2
    [Documentation]    TC_02 Author the EXCEL document
    # [Setup]    Start Recording    False    T2
    # [Teardown]    Stop Recording    False    T2
    ${content_author_data}    Read TestData From Excel    TC_02    Author
    Login To VLMS Application    ${BASE_URL}    ${TEST_USER}    ${TEST_PASSWORD}
    Navigate To Create External Document
    Enter Details And Submit In Upload Document Authored Externally    ${content_author_data}    ${TEST_USER}    ${TEST_PASSWORD}
    Search And Select The Value From The Section    ${EXCEL_DOCUMENT_NO}
    Navigate To Document Mapping Screen
    Enter Details In Document Mapping    ${content_author_data}    ${TEST_USER}    ${TEST_PASSWORD}
    Verify Confirmation Popup    ${content_author_data}[Message]    ${content_author_data}[ButtonOption]
    Submit Upload Document Authored Externally    ${content_author_data}    ${TEST_USER}    ${TEST_PASSWORD}
    Verify Confirmation Popup    ${SUCCESS_MESSAGE}    ${content_author_data}[ButtonOption]
    Logout From VLMS Application
    Log Actual And Expected Results    The Excel Document is Authored    The Excel Document should be Authored

Validate User Able To Author The PDF Document
    [Tags]    PF10TC3
    [Documentation]    TC_03-05 Author the PDF document
    # [Setup]    Start Recording    False    T3
    # [Teardown]    Stop Recording    False    T3
    ${content_author_data}    Read TestData From Excel    TC_03    Author
    Login To VLMS Application    ${BASE_URL}    ${TEST_USER}    ${TEST_PASSWORD}
    Navigate To Create External Document
    Enter Details And Submit In Upload Document Authored Externally    ${content_author_data}    ${TEST_USER}    ${TEST_PASSWORD}
    Navigate To Author External Document
    Search And Select The Value From The Section    ${PDF_DOCUMENT_NO}
    Map And Verify Table Properties    ${content_author_data}    ${content_author_data}[NoOfRows]
    Navigate To Page Title Tab    ${content_author_data}[PageTab]
    Submit Upload Document Authored Externally    ${content_author_data}    ${TEST_USER}    ${TEST_PASSWORD}
    Verify Confirmation Popup    ${SUCCESS_MESSAGE}    ${content_author_data}[ButtonOption]
    ${PDF_DOCUMENT_NO}    Set Variable    ${ENTITY_ID}
    Set Suite Variable    ${PDF_DOCUMENT_NO}
    Log    ${PDF_DOCUMENT_NO}
    Logout From VLMS Application
    Wait Until Time    70
    Log Actual And Expected Results    The PDF Document is Authored    The PDF Document should be Authored

# Validate User Able To Initiate, Assign And Approve Excel Electronic Execution
#     [Tags]    PF10TC6
#     [Documentation]    TC_06-09 Initiate, Assign and Approve Excel Electronic Execution
#     [Setup]    Start Recording    False    T6
#     [Teardown]    Stop Recording    False    T6
#     ${execution_data}    Read TestData From Excel    TC_10_06    Execution
#     Login To VLMS Application    ${TEST_URL}    ${TEST_USER}    ${TEST_PASSWORD}
#     Navigate To Initiate Execution Page
    # Enter Initiate Execution Details    ${execution_data}    ${EXCEL_DOCUMENT_NO}
#     Verify Confirmation Popup    ${INITIATE_EXECUTION_SUCCESS_MSG}    ${execution_data}[ButtonOption]
#     Enter Assign Execution Task Details    ${execution_data}    ${TEST_USER}
#     Submit Electronic Sign And Verify Notification Message    ${TEST_USER}    ${TEST_PASSWORD}    ${ASSIGN_EXECUTION_SUCCESS_MSG}    ${execution_data}[ReasonForEsign]
#     Navigate To Module Tab    ${execution_data}[Module]    ${execution_data}[TabOption]    ${execution_data}[SubMenu]    ${execution_data}[PageTitle]
#     Enter Task Details And Navigate To Electronic Execution    ${execution_data}
#     Execute Excel Document In Electronic Execution    ${TEST_USER}    ${TEST_PASSWORD}    ${execution_data}[NoOfRows]    ${execution_data}[ActualResults]
#     Route The Execution To Approval/Review    ${execution_data}
#     Submit Electronic Sign And Verify Notification Message    ${TEST_USER}    ${TEST_PASSWORD}    ${EXECUTION_SUCCESS_MESSAGE}    ${execution_data}[ReasonForEsign1]
#     Navigate To Approve Execution Page    ${EXECUTION_ID}
#     Approve Execution    ${execution_data}    ${execution_data}[ExpectedMessage]    ${execution_data}[PageTitleTab]
#     Submit Electronic Sign And Verify Notification Message    ${TEST_USER}    ${TEST_PASSWORD}    ${EXECUTION_APPROVAL_MESSAGE}    ${execution_data}[ReasonForEsign2]
#     Log Actual And Expected Results    Excel Electronic Execution is Initiated, Assigned and Approved    Excel Electronic Execution should be Initiated, Assigned and Approved

Validate User Able To Initiate, Assign And Review PDF Electronic Execution
    # robocop: disable=too-long-test-case
    [Tags]    PF10TC10
    [Documentation]    TC_10-14 Initiate, Assign and Review PDF Electronic Execution
    # [Setup]    Start Recording    False    T10
    # [Teardown]    Stop Recording    False    T10
    ${content_author_data}    Read TestData From Excel    TC_03    Author
    ${peer_review_data}    Read TestData From Excel    TC_10    PeerReview
    ${execution_data}    Read TestData From Excel    TC_10_10    Execution
    Login To VLMS Application    ${BASE_URL}    ${TEST_USER}    ${TEST_PASSWORD}
    Navigate To Initiate Execution Page
    Enter Initiate Execution Details with Document No    ${execution_data}    ${PDF_DOCUMENT_NO}
    Verify Confirmation Popup    ${INITIATE_EXECUTION_SUCCESS_MSG}    ${execution_data}[ButtonOption]
    Enter Assign Execution Task Details    ${execution_data}    ${TEST_USER}
    Submit Electronic Sign And Verify Notification Message    ${TEST_USER}    ${TEST_PASSWORD}    ${ASSIGN_EXECUTION_SUCCESS_MSG}    ${execution_data}[ReasonForEsign]
    Navigate To Module Tab    ${execution_data}[Module]    ${execution_data}[TabOption]    ${execution_data}[SubMenu]    ${execution_data}[PageTitle]
    Enter Task Details And Navigate To Electronic Execution    ${execution_data}
    Verify PDF Table Cell Dropdown Values    ${content_author_data}    ${content_author_data}[ColumnTypes]
    Verify PDF Table Cell Textbox Values    ${content_author_data}
    Enter PDF Execution Details    ${TEST_USER}    ${TEST_PASSWORD}    ${execution_data}    ${content_author_data}[ColumnTypes]    ${execution_data}[AttachmentName]
    Route The Execution To Approval/Review with PDF    ${content_author_data}
    Handle Electronic Sign    ${TEST_USER}    ${TEST_PASSWORD}    ${execution_data}[Button]
    Verify Confirmation Popup    ${EXECUTION_SUCCESS_MESSAGE}    ${execution_data}[ButtonOption]
    Navigate To Review Execution Page    ${EXECUTION_ID}
    Click Accept Button And Accept The Popup    ${peer_review_data}[AcceptMsg]
    Peer Review/Review The Document    ${peer_review_data}[PageTab]    ${peer_review_data}    ${peer_review_data}[DocumentFormat]
    Handle Electronic Sign    ${TEST_USER}    ${TEST_PASSWORD}    ${peer_review_data}[Button]    ${peer_review_data}[ReasonForEsign]
    Verify Confirmation Popup    ${EXP_SUCCESS_MSG}    ${peer_review_data}[ButtonOption]
    Logout From VLMS Application
    Log Actual And Expected Results    PDF Electronic Execution is Initiated, Assigned and Reviewd    PDF Electronic Execution should be Initiated, Assigned and Reviewd

Validate User Able To Approve PDF Electronic Execution
    [Tags]    PF10TC15
    [Documentation]    TC_15-16 Approve Execution
    # [Setup]    Start Recording    False    T15
    # [Teardown]    Stop Recording    False    T15
    ${execution_data}    Read TestData From Excel    TC_10_11    Execution
    Login To VLMS Application   ${BASE_URL}    ${TEST_USER}    ${TEST_PASSWORD}
    Navigate To Document From My Task List    ${EXECUTION_ID}
    Route The Execution To Approval/Review with PDF    ${execution_data}
    Verify Document Is Routed For Peer Review/Review/Approval    ${TEST_USER}    ${TEST_PASSWORD}    ${EXECUTION_SUCCESS_MESSAGE}    ${execution_data}[ReasonForEsign]
    Navigate To Approve Execution Page    ${EXECUTION_ID}
    Approve Execution    ${execution_data}
    Submit Electronic Sign And Verify Notification Message    ${TEST_USER}    ${TEST_PASSWORD}    ${EXECUTION_APPROVAL_MESSAGE}    ${execution_data}[ReasonForEsign1]
    Log Actual And Expected Results    PDF Electronic Execution is Approved    PDF Electronic Execution should be Approved
