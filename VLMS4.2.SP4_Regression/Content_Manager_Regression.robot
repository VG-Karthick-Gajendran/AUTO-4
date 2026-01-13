*** Settings ***
Documentation     This suite contains test cases of Content Manager for Regression
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    True    CM_Reg
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    True    CM_Reg
Test Tags         test:retry(1)    Regression    testrun    Content_test
Resource          ../Config/super.resource
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***
TC_Create,Edit,Deactivate,Activate and Terminate Template Group
    [Tags]    regression
    [Documentation]    TC to create Template Group
    ${tg_data}    Read TestData From Excel    TC_01   TemplateGroup
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Content    Create    Template Group    Create Template Group    True
    Template Group Creation    ${tg_data}    ${USER}    ${USER_PASSWORD}
    Edit Template Group    ${tg_data}    ${USER}    ${USER_PASSWORD}
    Deactivate Template Group    ${tg_data}    ${USER}    ${USER_PASSWORD}
    Activate Template Group    ${tg_data}    ${USER}    ${USER_PASSWORD}
    Terminate Template Group    ${tg_data}    ${USER}    ${USER_PASSWORD}

TC_Create,Edit,Deactivate,Activate and Terminate Template
    [Tags]    regression
    [Documentation]    TC to create Template with workflow progress
    ${template_data}    Read Multiple TestData From Excel    ${EXECDIR}\\Testdata\\Testdata.xlsx   Template
    ${revisTemplate_data}    Read TestData From Excel    TC_07   Template
    ${editTemplate_data}    Read TestData From Excel    TC_08   Template
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Template Creation and Route For Review/Approval    ${template_data}    ${USER}    ${USER_PASSWORD}    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${APPROVER}    ${APPROVER_PASSWORD}
    Deactivate Template    ${revisTemplate_data}    ${TEMPLATE_ID}    ${USER}    ${USER_PASSWORD}
    Activate Template    ${revisTemplate_data}    ${TEMPLATE_ID}    ${USER}    ${USER_PASSWORD}
    Template Edit and Terminate    ${editTemplate_data}    ${USER}    ${USER_PASSWORD}

TC_Create,Edit,Deactivate and Activate Content Library Group
    [Tags]    regression
    [Documentation]    to Create,Edit,Deactivate and Activate Content Library Group
    ${ContentLibraryGroup_data}    Read TestData From Excel    TC_01   ContentLibraryGroup
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Content    Create    Content Library Group    Create Content Library Group    True
    Create Content Libraray Group    ${ContentLibraryGroup_data}    ${USER}    ${USER_PASSWORD}
    Edit Content Library Group    ${ContentLibraryGroup_data}    ${USER}    ${USER_PASSWORD}
    Deactivate Content Library Group    ${ContentLibraryGroup_data}    ${USER}    ${USER_PASSWORD}
    Activate Content Library Group    ${ContentLibraryGroup_data}    ${USER}    ${USER_PASSWORD}
    Terminate Content Library Group    ${ContentLibraryGroup_data}    ${USER}    ${USER_PASSWORD}

TC_Create,Edit,Deactivate,Activate and Revise Generic content library with review and approval
    [Tags]    regression
    [Documentation]    This keyword is used to Create generic content library with review and approval
    ${contentLibrary_data}    Read TestData From Excel    TC_11    ContentLibrary
    ${revisecontentLibrary_data}    Read TestData From Excel    TC_12    ContentLibrary
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Initiate Content Library Page
    Initiate Content Library    ${contentLibrary_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${contentLibrary_data}[ExpectedMessage]    ${contentLibrary_data}[ButtonOption]
    Navigate To Author Content Library Page    ${contentLibrary_data}
    Author Content Library with Workflow    ${contentLibrary_data}    ${USER}    ${USER_PASSWORD}
    Login To VLMS    ${USER}    ${USER_PASSWORD}
    Deactivate Content Library    ${contentLibrary_data}    ${USER}    ${USER_PASSWORD}
    Activate Content Library    ${contentLibrary_data}    ${USER}    ${USER_PASSWORD}
    Navigate To Initiate Content Library Page
    Initiate Content Library    ${revisecontentLibrary_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${revisecontentLibrary_data}[ExpectedMessage]    ${contentLibrary_data}[ButtonOption]
    Navigate To Author Content Library Page    ${revisecontentLibrary_data}
    Revise Content Library    ${revisecontentLibrary_data}    ${USER}    ${USER_PASSWORD}
    Edit Content Library    ${revisecontentLibrary_data}    ${USER}    ${USER_PASSWORD}
    Terminate Content Library    ${revisecontentLibrary_data}    ${USER}    ${USER_PASSWORD}
    Navigate To Audit Trail Report Page For Content Library
    Verify Audit Trail Status    ${revisecontentLibrary_data}    ${revisecontentLibrary_data}[EditContentLibraryName]

TC_Author External Document with Workflow and Checkin/CheckOut Process
    [Tags]    regression
    [Documentation]    This keyword is used to Author External Document with review and approval
    ${content_author_data}    Read TestData From Excel    TC_50    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create External Document
    Enter Details And Submit In Upload Document Authored Externally    ${content_author_data}    ${USER}    ${USER_PASSWORD}
    Search And Select The Value From The Section    ${WORD_DOCUMENT_NO}
    Navigate To Page Title Tab    Upload Document Authored Externally
    Checkout Document
    Navigate To Author External Document
    CheckIn Document    ${WORD_DOCUMENT_NO}    ${DOWNLOADS_FOLDER}\\${WORD_DOCUMENT_NO}.docx
    Route External Document for PeerReview/Review/Approval    ${WORD_DOCUMENT_NO}    ${content_author_data}    ${USER}    ${USER_PASSWORD}
    Login To VLMS    ${USER}    ${USER_PASSWORD}
    Navigate To Entity And Expand Tree View    ${content_author_data}[TreeView]    ${ENTITY_NAME}
    Verify Document Approved Status    ${WORD_DOCUMENT_NO}    ${content_author_data}[Status]

TC_Author Mass Upload external Documents
    [Tags]    regression
    [Documentation]    This keyword is used to Author multiple External Documents at once
    ${massuploadexternal_data}    Read TestData From Excel    TC_01    MassUploadExternal
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Mass Upload External Document
    Enter Details In Mass Upload Document Authored Externally    ${massuploadexternal_data}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Verify Confirmation Popup    ${EXPECTED_SUCCESS_MSG}    ${massuploadexternal_data}[ButtonOption]

TC_Author External Excel Document
    [Tags]    regression
    [Documentation]    This keyword is used to Author External Excel Document
    ${content_author_data}    Read TestData From Excel    TC_51    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create External Document
    Enter Details And Submit In Upload Document Authored Externally    ${content_author_data}    ${USER}    ${USER_PASSWORD}
    Search And Select The Value From The Section    ${EXCEL_DOCUMENT_NO}
    Wait Until Element Is Visible     ${label.content.manger.Upload.Document.Authored.Externally.Tab}    ${LONG_WAIT}
    Navigate To Page Title Tab    Upload Document Authored Externally
    Checkout Document
    Navigate To Author External Document
    CheckIn Document    ${EXCEL_DOCUMENT_NO}    ${DOWNLOADS_FOLDER}\\${EXCEL_DOCUMENT_NO}.xlsx
    Route External Document for PeerReview/Review/Approval    ${EXCEL_DOCUMENT_NO}    ${content_author_data}    ${USER}    ${USER_PASSWORD}
    Login To VLMS    ${USER}    ${USER_PASSWORD}
    Navigate To Entity And Expand Tree View    ${content_author_data}[TreeView]    ${ENTITY_NAME}
    Verify Document Approved Status    ${EXCEL_DOCUMENT_NO}    ${content_author_data}[Status]
    Verify Attachment in Inventory    ${EXCEL_DOCUMENT_NO}    Attach File

TC_Revision for Executable document
    [Tags]    regression
    [Documentation]    This keyword is used to Revision External Excel Document
    ${revise_document_data}    Read TestData From Excel    TC_52    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create External Document
    Enter Details to Revise External Author Document    ${revise_document_data}    ${EXCEL_DOCUMENT_NO}    ${USER}    ${USER_PASSWORD}
    Route External Document for PeerReview/Review/Approval    ${ENTITY_ID}    ${revise_document_data}    ${USER}    ${USER_PASSWORD}
    Login To VLMS    ${USER}    ${USER_PASSWORD}
    Navigate To Entity And Expand Tree View    ${revise_document_data}[TreeView]    ${ENTITY_NAME}
    Verify Document Approved Status    ${ENTITY_ID}    ${revise_document_data}[Status]
    Verify Audit Trail in Inventory    ${ENTITY_ID}    Approval

TC_Addendum for Non-Executable document
    [Tags]    regression
    [Documentation]    This keyword is used to Addendum for Non-Executable document
    ${Addendum_author_data}    Read TestData From Excel    TC_53    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create External Document
    Enter Details to Addendum External Author Document    ${Addendum_author_data}    ${USER}    ${USER_PASSWORD}
    Route External Document for PeerReview/Review/Approval    ${ENTITY_ID}    ${Addendum_author_data}    ${USER}    ${USER_PASSWORD}
    ${TreeView}    Catenate    ${Addendum_author_data}[TreeView],${document_no}
    Set Suite Variable    ${TreeView}
    Login To VLMS    ${USER}    ${USER_PASSWORD}
    Navigate To Entity And Expand Tree View    ${TreeView}    ${ENTITY_NAME}
    Verify Document Approved Status    ${ENTITY_ID}    ${Addendum_author_data}[Status]

TC_Bind Document
    [Tags]    regression
    [Documentation]    This keyword is used to bind document
    ${bind_document_data}    Read TestData From Excel    TC_10    BindTask
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Bind Task Page
    ${EXPECTED_MESSAGE}    Bind Task For Document    ${bind_document_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${bind_document_data}[ButtonOption]
    Logout From VLMS Application
    Login To VLMS    ${APPROVER}    ${APPROVER_PASSWORD}
    Select And Accept The Bind Task To Approve    ${BIND_TASK_NO}    ${bind_document_data}[Message]
    Verify Approve Bind Task Screen Is Displayed
    ${EXPECTED_MESSAGE}    Approve Bind Task    ${bind_document_data}    ${BIND_TASK_NO}    ${APPROVER}    ${APPROVER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${bind_document_data}[ButtonOption]

TC_Create Historical Document
    [Tags]    regression
    [Documentation]    This keyword is used to bind document
    ${historical_document_data}    Read TestData From Excel    TC_01    HistoricalDocument
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Historical Document
    Enter Details For Author Historical Document    ${historical_document_data}    ${USER}    ${USER_PASSWORD}
    Navigate To Entity And Expand Tree View    ${historical_document_data}[TreeView]    ${historical_document_data}[Entity]
    Verify Historical Document Approved Status    ${historical_document_data}[RecNo]    ${DocNO}
    Navigate To Edit Historical Document    ${historical_document_data}[RecNo]
    Enter Details For Edit Historical Document    ${historical_document_data}    ${USER}    ${USER_PASSWORD}
    Navigate To Edit Historical Document    ${historical_document_data}[EditRecNo]
    Enter Details For Terminate Historical Document    ${historical_document_data}    ${USER}    ${USER_PASSWORD}

TC_Create Document Metadata
    [Tags]    regression
    [Documentation]    This keyword is used to bind document
    ${metadata_data}    Read TestData From Excel    TC_01    Metadata 
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Document Metadata
    Enter Details For Create Document Metadata    ${metadata_data}    ${USER}    ${USER_PASSWORD}
    Navigate To Entity And Expand Tree View    ${metadata_data}[TreeView]    ${metadata_data}[Entity]
    Verify Document MetaData Status     ${Meta_Doc_No}    ${metadata_data}[MetadataForm]

TC_Create Qualification Service Report
    [Documentation]    This keyword is used to Create a Qualification Service Report
    ${QSR_data}    Read TestData From Excel    TC_01    QSR
    Set Tags    Qsr Regression
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Qualification Service Request
    Enter Details in Qualification Service Request     ${QSR_data}
    Qualification Service Request Deliverable with Review,Route Back To Creator and Approval    ${QSR_data}    ${USER}    ${USER_PASSWORD}
    Qualification Service Request with Review,Tranfer,Reject Route Back To Creator and Approval    ${QSR_data}   ${QSR_ID}    ${USER}    ${USER_PASSWORD}
    Generating A Print Labels For Completed Qualification Service Request   ${QSR_data}
    Logout From VLMS Application

TC_Qualification Service Request Create,Edit Deactivate Re-Initiate And Terminate 
    ${QSR_data}    Read TestData From Excel    TC_01    QSR
    Set Tags    Qsr Regression
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD} 
    Qualification Service Request Create,Edit,Deactivate And Terminate    ${QSR_data}    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application 
