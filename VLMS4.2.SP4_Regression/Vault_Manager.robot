*** Settings ***
Documentation   This suite contains test cases of Vault Manager for Regression
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    True    VM_Reg
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    True    VM_Reg
Resource          ../Config/super.resource
Test Tags         test:retry(1)    Regression    Vault_test
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***
TC_Verify System Allows To Create Package Group
    [Tags]    Regression
    [Documentation]    To verify that system allows user to create Package Group
    ${package_data}    Read TestData From Excel    TC_01    Package
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Vault    Create    Package Group    Create Package Group    True
    ${EXPECTED_MESSAGE}    Enter Details To Create Package Group    ${package_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${package_data}[button_option]
    Logout From VLMS Application

TC_Verify System Allows To Create Package
    [Tags]    Regression
    [Documentation]    To verify that system allows user to create Package
    ${package_data}    Read TestData From Excel    TC_01    Package
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Vault    Create    Package    Package Details    True
    Enter Details To Create Package    ${package_data}    ${USER}    ${USER_PASSWORD}    ${PACKAGE_GROUP}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${package_data}[button_option]
    Logout From VLMS Application

TC_Verify That System Allows User To Open Template
    [Tags]    Regression
    [Documentation]    To verify that system allows user to open Template
    ${vault_data}    Read TestData From Excel    TC_01    Vault
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Vault    View    Document    Vault Documents    True
    Naviagte To Vault Documents Tabs    Approved    Templates
    Verify Approved Templates/ContentLibrary In Vault Manager    ${SITE_NAME}    ${vault_data}
    Logout From VLMS Application

TC_Verify That System Allows User To View ContentLibrary Details
    [Tags]    Regression
    [Documentation]    To verify that system allows user to View ContentLibrary Details
    ${vault_data}    Read TestData From Excel    TC_02    Vault
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Vault    View    Document    Vault Documents    True
    Naviagte To Vault Documents Tabs    Approved    Content Library
    Verify Approved Templates/ContentLibrary In Vault Manager    ${SITE_NAME}    ${vault_data}
    Logout From VLMS Application

TC_Verify That System Allows User To Recover WIP Document
    [Tags]    Regression
    [Documentation]    To verify that system allows user to recover wip document from vault
    ${vault_data}    Read TestData From Excel    TC_03    Vault
    ${content_author_data}    Read TestData From Excel    TC_50    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Create WIP Document For Recover File System    ${content_author_data}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Vault    Recovery    File System    Document Recovery    True
    Recover WIP Document From Vault    ${vault_data}    ${WORD_DOCUMENT_NO}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${vault_data}[button_option]
    Logout From VLMS Application

TC_Verify That System Allows User To Recover Template Document
    [Tags]    Regression
    [Documentation]    To verify that system allows user to recover template document
    ${vault_data}    Read TestData From Excel    TC_04    Vault
    ${temp_data}    Read TestData From Excel    TC_08    Template
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Create WIP Template For Recover File System    ${temp_data}    ${USER}    ${USER_PASSWORD}    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Navigate To Module Tab    Vault    Recovery    File System    Document Recovery    True
    Recover Template Document From Vault    ${vault_data}    ${TEMPLATE_ID}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${vault_data}[button_option]
    Logout From VLMS Application

TC_Verify That System Allows User To Recover WIP Content Library Document
    [Tags]    Regression
    [Documentation]    To verify that system allows user to recover wip content library document
    ${vault_data}    Read TestData From Excel    TC_05    Vault
    ${contentLibrary_data}    Read TestData From Excel    TC_11    ContentLibrary
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Create WIP Content Library For Recover File System    ${contentLibrary_data}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Vault    Recovery    File System    Document Recovery    True
    Recover WIP Content Libraray Document From Vault    ${vault_data}    ${CONTENT_LIBRARY_NO}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${vault_data}[button_option]
    Logout From VLMS Application
