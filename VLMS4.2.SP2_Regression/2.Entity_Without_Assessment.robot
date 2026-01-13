*** Settings ***
Documentation    This suite contains test cases of processflow 2
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    False    PF2
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    S.No
Test Tags    test:retry(1)    testcase      3    Raj    Raj123    Officer    Inactive    80    Yes    Regression
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***
Validate Framework Creation
    [Tags]    PF2TC1
    [Documentation]    TC_01,02 Create The Framework
    # [Setup]    Start Recording    False    T1
    # [Teardown]    Stop Recording    False    T1
    Set Tags    sanity
    ${create_data}    Read TestData From Excel    TC_01    Framework
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Validation Framework
    Create Framework    ${create_data}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${create_data}[ButtonOption]   ${create_data}[PopUpMessage]    ${create_data}[CreatedItem]    ${create_data}
    Logout From VLMS Application
    Log Actual And Expected Results    Framework is Created    Framework should be Created

Validate User Is Able To Create Entity Type
    [Tags]    PF2TC3
    [Documentation]    TC_03,04,05,06,07 Create Entity Type  Framework_183307
    # [Setup]    Start Recording    False    T3
    # [Teardown]    Stop Recording    False    T3
     Set Tags    sanity
    ${system_entity_data}    Read TestData From Excel    TC_02    EntityType  
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Entity Type
    Create Entity Type    ${system_entity_data}
    Verify Entity Type    ${USER}    ${USER_PASSWORD}    ${system_entity_data}
    Logout From VLMS Application
    Log Actual And Expected Results    Entity Type is Created    Entity Type should be Created

Validate Entity Creation
    [Tags]    PF2TC8
    [Documentation]    TC_08,09 Create The Entity
    # [Setup]    Start Recording    False    T8
    # [Teardown]    Stop Recording    False    T8
     Set Tags    sanity
    ${entity_data}    Read TestData From Excel    TC_03    Entity
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    ${entity_data}[Module]    ${entity_data}[Function]    ${entity_data}[Item]    ${entity_data}[PageName]
    Create Entity    ${entity_data}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${entity_data}[ButtonOption]   ${entity_data}[PopUpMessage]    ${entity_data}[CreatedItem]    ${entity_data}
    Logout From VLMS Application
    Log Actual And Expected Results    Entity is Created    Entity should be Created

Validate User Is Able To Author External Document And View Document Details
    [Tags]    PF2TC10
    [Documentation]    TC_10,11,12,13,14,15 Author External Document and View Document details
    # [Setup]    Start Recording    False    T10
    # [Teardown]    Stop Recording    False    T10
    Set Suite Variable    ${ENTITY}    	Entity_115438 
    Set Tags    sanity
    ${content_author_data}    Read TestData From Excel    TC_10    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create External Document
    Enter Details And Submit In Upload Document Authored Externally    ${content_author_data}    ${USER}    ${USER_PASSWORD}
    Edit Word Document    ${WORD_DOCUMENT_NO}    ${content_author_data}[NoOfRows]    ${content_author_data}[NoOfCols]    ${content_author_data}
    Checkout Document
    Close Browser
    Log Actual And Expected Results    External Document is Authored and Document details are Viewed    External Document should be Authored and Document details should be Viewed

Validate User Is Able To Edit Offline Word Document
    [Tags]    PF2TC16
    [Documentation]    TC_16 Edit downloaded word document
    # [Setup]    Start Recording    False    T16
    # [Teardown]    Stop Recording    False    T16
    Set Tags    sanity
    ${content_author_data}    Read TestData From Excel    TC_16    Author
    Get Downloads Folder Path
    Wait Until Time    3
    Open Word File And Edit    ${DOWNLOADS_FOLDER}\\${WORD_DOCUMENT_NO}.docx    ${content_author_data}[Table1NewRowValues]    ${content_author_data}[TableHeaders]    ${content_author_data}[TableRowValues]    ${content_author_data}[AppendedVal]
    Open File And Take Screenshot    ${DOWNLOADS_FOLDER}\\${WORD_DOCUMENT_NO}.docx    ${EXECDIR}\\DownloadedFiles\\${content_author_data}[ImageFileName]    kill    WINWORD
    Log Actual And Expected Results    Downloaded word document is edited    Downloaded word document should be edited

Validate User Is Able To Checkin The Word Document
    [Tags]    PF2TC17
    [Documentation]    TC_17,18,19 checkin edited word document
    # [Setup]    Start Recording    False    T17
    # [Teardown]    Stop Recording    False    T17
    Set Tags    sanity
    ${content_author_data}    Read TestData From Excel    TC_17    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Author External Document
    CheckIn Document    ${WORD_DOCUMENT_NO}    ${DOWNLOADS_FOLDER}\\${WORD_DOCUMENT_NO}.docx
    Verify Word Document And Submit    ${WORD_DOCUMENT_NO}    ${content_author_data}
    Verify Entity    ${USER}    ${USER_PASSWORD}    ${content_author_data}
    Navigate To Entity And Expand Tree View    ${content_author_data}[TreeView]    ${ENTITY_NAME}
    Verify Document Details And Status    ${content_author_data}[Status]
    Log Actual And Expected Results    Word Document is Checked In    Word Document should be Checked In
