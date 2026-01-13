*** Settings ***
Documentation     This suite contains test cases of Processflow 1
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    False    PF1
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    False    PF1
Test Tags         test:retry(1)    testcase    Sanity    Regression
Resource          ../Config/super.resource
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***
# Validate User Is Able To Filter & Sort Column In View Details Screen
#     [Tags]    PF1TC5
#     [Documentation]    TC_05,06,07,08 Perform filter & Sort Column On View Select Details Screen
#     [Setup]    Start Recording    False    T5
#     [Teardown]    Stop Recording    False    T5
#     ${initiate_data}    Read TestData From Excel    TC_05    Initiate
#     Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
#     Navigate To Initiate Authoring Task
#     Filter Data    ${initiate_data}[ColumnId]    ${initiate_data}[Index]    ${initiate_data}[Value]
#     Verify Filter Option In View Details Screen    ${initiate_data}[Value]
#     Select Submit/Reset Button    ${initiate_data}[ResetButton]
#     Verify Reset Clears Filter Data    ${initiate_data}[Value]
#     Sort Column In View Details Page    ${initiate_data}[ColumnName]
#     Verify Column Values Are Sorted In Entity Details Table    ${initiate_data}[Column]
#     Select Page Number    ${initiate_data}[PageNo]
#     Verify Page Capacity In View Details Screen    ${initiate_data}[PageCapacity]
#     # Log Actual And Expected Results    ${initiate_data}[ActualResult]    ${initiate_data}[ExpectedResult]
#     Log Actual And Expected Results    Column values are sorted    Column values should be sorted

# Validate User Is Unable To Enter More Than 50 Characters in Entity Name Field
#     [Tags]    PF1TC9
#     [Documentation]    TC_09,10 Check The Length Of Entity Name Field By Providing More Than 50 Alphanumeric Characters
#     [Setup]    Start Recording    False    T9
#     [Teardown]    Stop Recording    False    T9
#     ${initiate_data}    Read TestData From Excel    TC_09    Initiate
#     Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
#     Navigate To Initiate Authoring Task
#     Select Submit/Reset Button    ${initiate_data}[Button]
#     Verify Multiple Texts In A Page    ${initiate_data}[Message]
#     Initiate Authoring Task    ${initiate_data}
#     Verify Length Of Text Field    ${initiate_data}[TextField]    ${initiate_data}[EntityName]
#     # Log Actual And Expected Results    ${initiate_data}[ActualResult]    ${initiate_data}[ExpectedResult]
#     Log Actual And Expected Results    More Than 50 Characters in Entity Name Field is not Allowed    More Than 50 Characters in Entity Name Field should not be Allowed

# Validate User Is Able Initiate Task For New Entity
#     [Tags]    PF1TC11
#     [Documentation]    TC_11 Initiate Task For New Entity On The Initiate Task Page.
#     [Setup]    Start Recording    False    T11
#     [Teardown]    Stop Recording    False    T11
#     ${initiate_data}    Read TestData From Excel    TC_11    Initiate
#     Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
#     Navigate To Initiate Authoring Task
#     Initiate Authoring Task    ${initiate_data}
#     Verify Success Message    ${initiate_data}[Message]    ${initiate_data}[ButtonOption]
#     # Log Actual And Expected Results    ${initiate_data}[ActualResult]    ${initiate_data}[ExpectedResult]
#     Log Actual And Expected Results    Task is Initiated For New Entity   Task should be Initiated For New Entity

# Validate User Is Able To Remove Selected Task
#     [Tags]    PF1TC14
#     [Documentation]    TC_14 Select initiated task and delete it.
#     [Setup]    Start Recording    False    T14
#     [Teardown]    Stop Recording    False    T14
#     ${assign_doc_data}    Read TestData From Excel    TC_14    Initiate
#     Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
#     Navigate To Module Tab    ${assign_doc_data}[Module]    ${assign_doc_data}[TabOption]    ${assign_doc_data}[SubMenu]    ${assign_doc_data}[PageTitle]
#     Delete Selected Task
#     Verify Notification Popup    ${assign_doc_data}[Message]    ${assign_doc_data}[ButtonOption]
#     # Log Actual And Expected Results    ${assign_doc_data}[ActualResult]    ${assign_doc_data}[ExpectedResult]
#     Log Actual And Expected Results    Selected Task is Removed    Selected Task should be Removed

# Validate User Is Able Initiate Task For Existing Entity
#     [Tags]    PF1TC1
#     [Documentation]    TC_01,02,03,12,13 Check Entity Selection, Content Function Is Pre-Populated And Perform Reset Data
#     [Setup]    Start Recording    False    T1
#     [Teardown]    Stop Recording    False    T1
#     ${initiate_data}    Read TestData From Excel    TC_01    Initiate
#     ${initiate_data1}    Read TestData From Excel    TC_04    Initiate
#     Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
#     Navigate To Initiate Authoring Task
#     Initiate Authoring Task    ${initiate_data}
#     Verify Entity Is Selected    ${initiate_data}[Entity]
#     Verify Content Function Is Pre-populated
#     Click Button In VLMS    ${initiate_data}[ResetButton]
#     Verify Data Is Cleared
#     Create Multiple Tasks And Verify Success Message    ${initiate_data1}[TaskCount]    ${initiate_data1}
#     # Log Actual And Expected Results    ${initiate_data1}[ActualResult]    ${initiate_data1}[ExpectedResult]
#     Log Actual And Expected Results    Task is Initiated For Existing Entity    Task should be Initiated For Existing Entity

######################################################################
Validate User Is Able To Initiate Task And Assign Authoring Task
    [Documentation]    TC_04,15,16,17 Initiate Task In Initiate Task Page And Assign Authoring Task
    [Tags]    PF1D1    PF1TC4
    [Setup]    Start Recording    False    T4
    [Teardown]    Stop Recording    False    T4
    ${initiate_data}    Read TestData From Excel    TC_04    Initiate
    ${assign_doc_data}    Read TestData From Excel    TC_15    Assign
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Initiate Authoring Task
    Initiate Authoring Task    ${initiate_data}
    Verify Success Message    ${initiate_data}[Message]    ${initiate_data}[ButtonOption]
    Create Audit Trail Details    ${initiate_data}
    Append User Activities For Audit Trail    ${initiate_data}[ActivityIndex]
    Navigate To Assign Document Authoring
    Assign Document Author    ${assign_doc_data}    ${USER}    ${USER_PASSWORD}
    Verify Author Is Assigned For Document Authoring    ${assign_doc_data}    ${assign_doc_data}[Button]
    Append User Activities For Audit Trail    ${assign_doc_data}[ActivityIndex1]
    Append User Activities For Audit Trail    ${assign_doc_data}[ActivityIndex2]
    # Log Actual And Expected Results    ${assign_doc_data}[ActualResult]    ${assign_doc_data}[ExpectedResult]
    Log Actual And Expected Results    Task is Initiated and Assigned    Task should be Initiated and Assigned
    Logout From VLMS Application
    Close All Browsers

Validate User Is Able To Add Content Library Manually & Append Content Library
    [Documentation]    TC_18,19,20,21,22,23 Manually generate Content library And Append Content Library.
    [Tags]    PF1D1    PF1TC18
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${author_data}    Read TestData From Excel    TC_018    Author
    ${content_data}    Read TestData From Excel    TC_19    Author
    Login To VLMS Application    ${BASE_URL}    autouser2    ${AUTHOR_PASSWORD}
    Navigate To Author Document    OQ-PT_131907-0011.01        
    # Route Document For Peer Review/Approval    ${author_data}[AcceptMsg]    ${author_data}[PageTab]    ${author_data}
    # Verify Notification Popup    ${author_data}[Message]    ${author_data}[ButtonOption]
    # Append User Activities For Audit Trail    ${author_data}[ActivityIndex]
    # Navigate To Content Generation And Click Select
    # Add Manual Content Library    ${content_data}[PageTitle]    ${content_data}[Entity]    ${content_data}[Column]    ${content_data}[Index]    ${content_data}[ContentLibraryNo]
    # Verify Content Library Has Been Saved    ${content_data}[Message]    ${content_data}[ButtonOption]
    # Generate Content Library
    # Append Content Library To The Document    ${DOC_NO}    ${content_data}[Tab]
    # Verify Success Message In Document Tab    ${content_data}[Message2]    ${content_data}[ButtonOption1]
    # Navigate To Page Title Tab    ${content_data}[PageTab]
    # Verify Content Library Is Highlighted In Green Colour    ${content_data}[ContentLibraryRow]
    # # Log Actual And Expected Results    ${content_data}[ActualResult]    ${content_data}[ExpectedResult]
    # Log Actual And Expected Results    Content Library is Manually Added and Appended    Content Library should be Manually Added and Appended
    # Logout From VLMS Application
    # Close All Browsers

Validate User Is Able To Add Content Library Using Decision Tree
    [Documentation]    TC_24,25,26 Add Content Library Using Decision Tree,Verify Delivery Type In Content Library Tab
    [Tags]    PF1D1    PF1TC24
    [Setup]    Start Recording    False    T24
    [Teardown]    Stop Recording    False    T24
    ${content_data}    Read TestData From Excel    TC_24    Author
    ${author_data}    Read TestData From Excel    TC_26    Author
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Author Document    ${DOC_NO}
    Verify Document Screen Is Opened    ${DOC_NO}
    Add Content Library Using Decision Tree    ${content_data}[AcceptMsg]    ${content_data}[Answers]    ${content_data}[Button]
    Verify Notification Popup    ${content_data}[Message]    ${content_data}[ButtonOption]
    Verify Delivery Type In Content Library Tab    ${content_data}[ContentLibraryRow]    ${content_data}[DeliveryType]
    Route Document For Peer Review/Approval    ${author_data}[AcceptMsg]    ${author_data}[PageTab]    ${author_data}
    Verify Notification Popup    ${author_data}[Message]    ${author_data}[ButtonOption]
    # Log Actual And Expected Results    ${author_data}[ActualResult]    ${author_data}[ExpectedResult]
    Log Actual And Expected Results    Content Library is Added Using Decision Tree    Content Library should be Added Using Decision Tree
    Logout From VLMS Application
    Close All Browsers

Validate User Is Able To Append Content Library And Verify View Decision Tree Screen
    [Documentation]    TC_27,28 Append Decision Tree Content Library And Verify View Decision Tree Screen
    [Tags]    PF1D1    PF1TC27
    [Setup]    Start Recording    False    T27
    [Teardown]    Stop Recording    False    T27
    ${author_data}    Read TestData From Excel    TC_27    Author
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Author Document    ${DOC_NO}
    Append Content Library To The Document    ${DOC_NO}    ${author_data}[Tab]
    Verify Success Message In Document Tab    ${author_data}[Message]    ${author_data}[ButtonOption]
    Get Decision Tree Content Deliverables
    Verify View Decision Tree Screen    ${author_data}
    Logout From VLMS Application
    # Log Actual And Expected Results    ${author_data}[ActualResult]    ${author_data}[ExpectedResult]
    Log Actual And Expected Results    Content Library is Appended and Decision Tree Screen is Verified    Content Library should be Appended and Decision Tree Screen should be Verified
    Close All Browsers

Validate User Is Able To Route The Document For Peer Review
    [Documentation]    TC_29 Route The Document For Peer Review
    [Tags]    PF1D1    PF1TC29
    [Setup]    Start Recording    False    T29
    [Teardown]    Stop Recording    False    T29
    ${route_data}    Read TestData From Excel    TC_29    Author
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Author Document    ${DOC_NO}
    Route Document For Peer Review/Approval    ${route_data}[AcceptMsg]    ${route_data}[PageTab]    ${route_data}
    Verify Document Is Routed For Peer Review/Review/Approval    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
    Append User Activities For Audit Trail    ${route_data}[ActivityIndex]
    # Log Actual And Expected Results    ${route_data}[ActualResult]    ${route_data}[ExpectedResult]
    Log Actual And Expected Results    The Document is Routed For Peer Review    The Document should be Routed For Peer Review
    Logout From VLMS Application
    Close All Browsers

Validate Reviewer Is Able To Peer Review The Document
    [Documentation]    TC_30 Peer Review The Document
    [Tags]    PF1D1    PF1TC30
    [Setup]    Start Recording    False    T30
    [Teardown]    Stop Recording    False    T30
    ${peer_review_data}    Read TestData From Excel    TC_30    PeerReview
    Login To VLMS Application    ${BASE_URL}    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Navigate To Review Document And Edit The Document     ${DOC_NO}
    Peer Review/Review The Document    ${peer_review_data}[PageTab]    ${peer_review_data}
    Verify Document Is Reviewed    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${EXP_SUCCESS_MSG}
    Append User Activities For Audit Trail    ${peer_review_data}[ActivityIndex1]
    # Log Actual And Expected Results    ${peer_review_data}[ActualResult]    ${peer_review_data}[ExpectedResult]
    Log Actual And Expected Results    Document is Peer Reviewed    Document should be Peer Reviewed
    Logout From VLMS Application
    Close All Browsers

Validate User Is Able To Route Document For Review
    [Documentation]    TC_31 Route The Document For Review
    [Tags]    PF1D1    PF1TC31
    [Setup]    Start Recording    False    T31
    [Teardown]    Stop Recording    False    T31
    ${author_data}    Read TestData From Excel    TC_31    Author
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Author Document    ${DOC_NO}
    Route Document For Peer Review/Approval    ${author_data}[AcceptMsg]    ${author_data}[PageTab]    ${author_data}
    Verify Document Is Routed For Peer Review/Review/Approval    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
    Append User Activities For Audit Trail    ${author_data}[ActivityIndex]
    # Log Actual And Expected Results    ${author_data}[ActualResult]    ${author_data}[ExpectedResult]
    Log Actual And Expected Results    The Document is Routed For Review    The Document should be Routed For Review
    Logout From VLMS Application
    Close All Browsers

Validate Reviewer Is Able To Route Back To Author
    [Documentation]    TC_32 Route Back The Document To The Author from wip documents by Reviewer.
    [Tags]    PF1D1    PF1TC32
    [Setup]    Start Recording    False    T32
    [Teardown]    Stop Recording    False    T32
    ${peer_review_data}    Read TestData From Excel    TC_32    PeerReview
    Login To VLMS Application    ${BASE_URL}    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Select Document From WIP Documents    ${DOC_NO}
    Route Back To Author    ${peer_review_data}
    Verify Document Is Edited    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${EXP_SUCCESS_MSG}
    Append User Activities For Audit Trail    ${peer_review_data}[ActivityIndex1]
    Append User Activities For Audit Trail    ${peer_review_data}[ActivityIndex2]
    # Log Actual And Expected Results    ${peer_review_data}[ActualResult]    ${peer_review_data}[ExpectedResult]
    Log Actual And Expected Results    Document is Routed Back To Author    Document should be Routed Back To Author
    Logout From VLMS Application
    Close All Browsers

Validate User Is Able To View Audit Trails, WFD & Add Attachments And Route Document For Review
    [Documentation]    TC_33 View Audit Trails, Work Flow Diagram & Add Attachments and Route Document For Review
    [Tags]    PF1D1    PF1TC33
    [Setup]    Start Recording    False    T33
    [Teardown]    Stop Recording    False    T33
    # Set Test Variable    ${DOC_NO}    OQ-PT_172156-0013.01
    # Set Suite Variable     ${DOC_NO}
    ${author_data}    Read TestData From Excel    TC_33    Author
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Author Document    ${DOC_NO}
    Navigate To Page Tab And Click Additional Information    ${author_data}[AcceptMsg]    ${author_data}[PageTab]    ${author_data}[Tab]
    Run Keyword And Continue On Failure    Verify Audit Trail And Activities    ${author_data}[Value]    ${author_data}
    Navigate To Page Title Tab    ${author_data}[PageTitle]
    Run Keyword And Continue On Failure    Verify Workflow Diagram Is Displayed    ${author_data}
    Run Keyword And Continue On Failure    Add Attachments
    Run Keyword And Continue On Failure    Verify Success Message For Attachments
    Route Document For Peer Review/Approval    ${author_data}[AcceptMsg]    ${author_data}[PageTab]    ${author_data}
    Verify Document Is Routed For Peer Review/Review/Approval    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
    Append User Activities For Audit Trail    ${author_data}[ActivityIndex]
    # Log Actual And Expected Results    ${author_data}[ActualResult]    ${author_data}[ExpectedResult]
    Log Actual And Expected Results    Audit Trails and WFD are Viewed, Attachments are Added And Document is Routed For Review    Audit Trails and WFD should be Viewed, Attachments should be Added And Document should be Routed For Review
    Logout From VLMS Application
    Close All Browsers

Validate Reviewer Is Able To Parallel Review The Document
    [Documentation]    TC_34,35 perform Parallel Review By The Reviewers
    [Tags]    PF1D1    PF1TC34
    [Setup]    Start Recording    False    T34
    [Teardown]    Stop Recording    False    T34
    ${peer_review_data}    Read TestData From Excel    TC_34    PeerReview
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Document From My Task List    ${DOC_NO}
    Review And Edit Document    ${peer_review_data}[AcceptMsg]    ${peer_review_data}[DocumentComment]    ${peer_review_data}[DocumentChat]
    Append User Activities For Audit Trail    ${peer_review_data}[ActivityIndex1]
    Peer Review/Review The Document    ${peer_review_data}[PageTab]    ${peer_review_data}
    Verify Document Is Reviewed    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXP_SUCCESS_MSG}
    Append User Activities For Audit Trail    ${peer_review_data}[ActivityIndex2]
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Document From My Task List    ${DOC_NO}
    Reply To The Reviewer Comments    ${peer_review_data}[DocumentComment]    ${peer_review_data}[ReplyMessage]
    Peer Review/Review The Document    ${peer_review_data}[PageTab]    ${peer_review_data}
    Verify Document Is Reviewed    ${USER}    ${USER_PASSWORD}    ${EXP_SUCCESS_MSG}
    Append User Activities For Audit Trail    ${peer_review_data}[ActivityIndex3]
    # Log Actual And Expected Results    ${peer_review_data}[ActualResult]    ${peer_review_data}[ExpectedResult]
    Log Actual And Expected Results    Document is Reviewed Parallelly    Document should be Reviewed Parallelly
    Logout From VLMS Application
    Close All Browsers

Validate Reviewer Is Able To Serial Review The Document
    [Documentation]    TC_36 Serial Review The Document
    [Tags]    PF1D1    PF1TC36
    [Setup]    Start Recording    False    T36
    [Teardown]    Stop Recording    False    T36
    ${peer_review_data}    Read TestData From Excel    TC_36    PeerReview
    Login To VLMS Application    ${BASE_URL}    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Navigate To Document From My Task List    ${DOC_NO}
    Accept Document And Accept The Popup    ${peer_review_data}[AcceptMsg]
    Append User Activities For Audit Trail    ${peer_review_data}[ActivityIndex1]
    Peer Review/Review The Document    ${peer_review_data}[PageTab]    ${peer_review_data}
    Verify Document Is Reviewed    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${EXP_SUCCESS_MSG}
    Append User Activities For Audit Trail    ${peer_review_data}[ActivityIndex2]
    # Log Actual And Expected Results    ${peer_review_data}[ActualResult]    ${peer_review_data}[ExpectedResult]
    Log Actual And Expected Results    Document is Reviewed Serially    Document should be Reviewed Serially
    Logout From VLMS Application
    Close All Browsers

Validate User Is Able To Edit Document Mapping
    [Documentation]    TC_37,38 select verify mapping and fix document auto mapping
    [Tags]    PF1D1    PF1TC37
    [Setup]    Start Recording    False    T37
    [Teardown]    Stop Recording    False    T37
    ${assign_doc_data}    Read TestData From Excel    TC_37    Assign
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Document From My Task List    ${DOC_NO}
    Navigate To Document And Click Verify Mapping    ${assign_doc_data}[AcceptMsg]    ${assign_doc_data}[PageTab]    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Update Table Mapping    ${assign_doc_data}[TableContent]    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${assign_doc_data}[FixColTypes]
    Verify Confirmation Popup    ${EXPECTED_MSG}    ${assign_doc_data}[ButtonOption]
    Append User Activities For Audit Trail    ${assign_doc_data}[ActivityIndex1]
    # Log Actual And Expected Results    ${assign_doc_data}[ActualResult]    ${assign_doc_data}[ExpectedResult]
    Log Actual And Expected Results    Document Mapping is Edited    Document Mapping should be Edited
    Close All Browsers

Validate User Is Able To View Audit Trail Activities And Work Flow Diagram
    [Documentation]    TC_40,41 View Audit Trail Activities And Work Flow Diagram
    [Tags]    PF1D1    PF1TC40
    [Setup]    Start Recording    False    T40
    [Teardown]    Stop Recording    False    T40
    ${author_data}    Read TestData From Excel    TC_40    Author
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Author Document    ${DOC_NO}
    Navigate To Page Tab And Click Additional Information    ${author_data}[AcceptMsg]    ${author_data}[PageTab]    ${author_data}[Tab]
    Run Keyword And Continue On Failure    Verify Audit Trail And Activities    ${author_data}[Value]    ${author_data}
    Navigate To Page Title Tab    ${author_data}[PageTitle]
    Run Keyword And Continue On Failure    Verify Workflow Diagram Is Displayed    ${author_data}
    # Log Actual And Expected Results    ${author_data}[ActualResult]    ${author_data}[ExpectedResult]
    Log Actual And Expected Results    Audit Trail Activities And Work Flow Diagram are Viewed    Audit Trail Activities And Work Flow Diagram should be Viewed
    Logout From VLMS Application
    Close All Browsers

Validate User Is Able To Verify Trace Matrix And Accept Review Changes
    [Documentation]    TC_42,43,44 Verify Trace Matrix And Accept Review Changes
    [Tags]    PF1D1    PF1TC42
    [Setup]    Start Recording    False    T42
    [Teardown]    Stop Recording    False    T42
    ${author_data}    Read TestData From Excel    TC_42    Author
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Author Document    ${DOC_NO}
    Navigate To Trace Matrix In Document    ${author_data}[PageTab]
    Verify Spread View Tab Is Displayed In Trace Matrix
    Run Keyword And Continue On Failure    Verify Trace Between Authoring Document And Selected Document    ${author_data}[Y-AxisDocument]    ${DOC_NO}    ${author_data}
    Navigate To Testing Coverage
    Enter Details In Uncovered Test Cases    ${author_data}
    Verify Uncovered Test Cases From Trace Matrix    ${author_data}[Y-AxisDocument]    ${author_data}[UncoveredTestcases]
    Route Document For Peer Review/Approval    ${author_data}[AcceptMsg]    ${author_data}[PageTab]    ${author_data}
    Accept Review Changes And Delete Comments    ${DOC_NO}
    Log Actual And Expected Results    Trace Matrix is Verified and Review Changes are Accepted    Trace Matrix should be Verified and Review Changes should be Accepted
    Logout From VLMS Application
    Close All Browsers

Validate User Is Able To Route Document For Approval
    [Documentation]    TC_45 Route The Document For Approval
    [Tags]    PF1D1    PF1TC45
    [Setup]    Start Recording    False    T45
    [Teardown]    Stop Recording    False    T45
    ${author_doc_data}    Read TestData From Excel    TC_45    Author
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Document Page Title    ${DOC_NO}    ${author_doc_data}[AcceptMsg]    ${author_doc_data}[PageTab]
    Route Document For Peer Review/Approval    ${author_doc_data}[AcceptMsg]    ${author_doc_data}[PageTab]    ${author_doc_data}
    Verify Document Is Routed For Peer Review/Review/Approval    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXPECTED_SUCCESS_MSG}    ${author_doc_data}[ReasonForEsign]    ${author_doc_data}[RouteFor]
    # Log Actual And Expected Results    ${author_doc_data}[ActualResult]    ${author_doc_data}[ExpectedResult]
    Log Actual And Expected Results    The Document is Routed For Approval    The Document should be Routed For Approval
    Logout From VLMS Application
    Close All Browsers

Validate Approver Is Able To Approve The Document
    [Documentation]    TC_46,47 Approve The Document from approver login
    [Tags]    PF1D1    PF1TC46
    [Setup]    Start Recording    False    T46
    [Teardown]    Stop Recording    False    T46
    ${author_doc_data}    Read TestData From Excel    TC_46    Author
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve Document    ${DOC_NO}    ${author_doc_data}[AcceptMsg]    ${author_doc_data}[PageTab]
    Approve Document    ${author_doc_data}    ${APPROVER}    ${APPROVER_PASSWORD}    ${author_doc_data}[ApprovedData]
    Verify Document Is Assigned    ${author_doc_data}[ButtonOption]    ${author_doc_data}[Message]
    # Log Actual And Expected Results    ${author_doc_data}[ActualResult]    ${author_doc_data}[ExpectedResult]
    Log Actual And Expected Results    The Document is Approved    The Document should be Approved
    Logout From VLMS Application
    Close All Browsers

Validate Approver Is Able To Verify Document Approved Status
    [Documentation]    TC_48 Verify Document Approved Status
    [Tags]    PF1D1    PF1TC48
    [Setup]    Start Recording    False    T48
    [Teardown]    Stop Recording    False    T48
    ${author_doc_data}    Read TestData From Excel    TC_48    Author
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Entity And Expand Tree View    ${author_doc_data}[TreeView]    ${author_doc_data}[Entity]
    Verify Document Approved Status    ${DOC_NO}    ${author_doc_data}[Status]
    # Log Actual And Expected Results    ${author_doc_data}[ActualResult]    ${author_doc_data}[ExpectedResult]
    Log Actual And Expected Results    The Document Approved Status is Verified    The Document Approved Status should be Verified
    Logout From VLMS Application
    Close All Browsers

Validate Approver Is Able To Verify Approved Document Details
    [Documentation]    TC_49 Validate Approved Document Details
    [Tags]    PF1D1    PF1TC49
    [Setup]    Start Recording    False    T49
    [Teardown]    Stop Recording    False    T49
    ${author_doc_data}    Read TestData From Excel    TC_49    Author
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Vault Documents Page And Search Document    ${author_doc_data}    ${DOC_NO}
    Run Keyword And Continue On Failure    Select View And Verify Approved Document Details    ${author_doc_data}    ${DOC_NO}
    Download And Verify Approved PDF Document    ${APPROVER}    ${APPROVER_PASSWORD}    ${author_doc_data}    ${DOC_NO}
    # Log Actual And Expected Results    ${author_doc_data}[ActualResult]    ${author_doc_data}[ExpectedResult]
    Log Actual And Expected Results    Approved Document Details are Verified    Approved Document Details should be Verified
    Logout From VLMS Application
    Close All Browsers
