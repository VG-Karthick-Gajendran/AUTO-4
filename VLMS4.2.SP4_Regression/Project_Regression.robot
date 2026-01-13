*** Settings ***
Documentation     This suite contains test cases of Project for Regression
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    True    PRJ_Reg
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    True    PRJ_Reg
Resource          ../Config/super.resource
Test Tags         test:retry(1)    Regression    testrun    Project_test
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***
TC_Create Project and Route to Review/Approval
    [Tags]    regression
    [Documentation]    This keyword is used to Create Project and Route to Review/Approval
    ${Project_data}    Read TestData From Excel    TC_01    Project_Regression
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Define Project Screen
    Enter Details to Create Project    ${Project_data}
    Submit and Complete Review/Approval Process    ${Project_data}    ${USER}    ${USER_PASSWORD}

TC_Create Project and Complete The Process Finish-to-Finish
    [Tags]    regression
    [Documentation]    This keyword is used to Create Project and Complete The Process Finish-to-Finish
    ${entity_data}    Read TestData From Excel    TC_09    Entity
    ${Project_data}    Read TestData From Excel    TC_02    Project_Regression
    ${Content_Author_data}    Read TestData From Excel    TC_54    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Entity    Create Entity
    Create Entity for Project    ${entity_data}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${entity_data}[ButtonOption]   ${entity_data}[PopUpMessage]    ${entity_data}[CreatedItem]    ${entity_data}
    Navigate To Define Project Screen
    Enter Details to Create Project for Regression    ${Project_data}    ${ENTITY_NAME}
    Submit and Complete Review/Approval Process    ${Project_data}    ${USER}    ${USER_PASSWORD}
    Login to Application    ${USER}    ${USER_PASSWORD}
    Complete Project Deliverable for Predecessor Task External Authoring(Finish-to-Finish)    ${Project_data}    ${PROJECT_ID}    ${Content_Author_data}    ${USER}    ${USER_PASSWORD}

TC_Create Project and Complete The Process Finish-to-Start
    [Tags]    regression
    [Documentation]    This keyword is used to Create Project and Complete The Process Finish-to-Start
    ${entity_data}    Read TestData From Excel    TC_09    Entity
    ${Project_data}    Read TestData From Excel    TC_03    Project_Regression
    ${Content_Author_data}    Read TestData From Excel    TC_54    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Entity    Create Entity
    Create Entity for Project    ${entity_data}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${entity_data}[ButtonOption]   ${entity_data}[PopUpMessage]    ${entity_data}[CreatedItem]    ${entity_data}
    Navigate To Define Project Screen
    Enter Details to Create Project for Regression    ${Project_data}    ${ENTITY_NAME}
    Submit and Complete Review/Approval Process    ${Project_data}    ${USER}    ${USER_PASSWORD}
    Login to Application    ${USER}    ${USER_PASSWORD}
    Complete Project Deliverable for Predecessor Task External Authoring(Finish-to-Start)    ${Project_data}    ${PROJECT_ID}    ${Content_Author_data}    ${USER}    ${USER_PASSWORD}

TC_Create Project and Complete The Process Start-to-Finish
    [Tags]    regression
    [Documentation]    This keyword is used to Create Project and Complete The Process Start-to-Finish
    ${entity_data}    Read TestData From Excel    TC_09    Entity
    ${Project_data}    Read TestData From Excel    TC_04    Project_Regression
    ${Content_Author_data}    Read TestData From Excel    TC_54    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Entity    Create Entity
    Create Entity for Project    ${entity_data}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${entity_data}[ButtonOption]   ${entity_data}[PopUpMessage]    ${entity_data}[CreatedItem]    ${entity_data}
    Navigate To Define Project Screen
    Enter Details to Create Project for Regression    ${Project_data}    ${ENTITY_NAME}
    Submit and Complete Review/Approval Process    ${Project_data}    ${USER}    ${USER_PASSWORD}
    Login to Application    ${USER}    ${USER_PASSWORD}
    Complete Project Deliverable for Predecessor Task External Authoring(Start-to-Finish)    ${Project_data}    ${PROJECT_ID}    ${Content_Author_data}    ${USER}    ${USER_PASSWORD}

TC_Create Project and Complete The Process Start-to-Start
    [Tags]    regression
    [Documentation]    This keyword is used to Create Project and Complete The Process Start-to-Start
    ${entity_data}    Read TestData From Excel    TC_09    Entity
    ${Project_data}    Read TestData From Excel    TC_05    Project_Regression
    ${Content_Author_data}    Read TestData From Excel    TC_54    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Entity    Create Entity
    Create Entity for Project    ${entity_data}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${entity_data}[ButtonOption]   ${entity_data}[PopUpMessage]    ${entity_data}[CreatedItem]    ${entity_data}
    Navigate To Define Project Screen
    Enter Details to Create Project for Regression    ${Project_data}    ${ENTITY_NAME}
    Submit and Complete Review/Approval Process    ${Project_data}    ${USER}    ${USER_PASSWORD}
    Login to Application    ${USER}    ${USER_PASSWORD}
    Complete Project Deliverable for Predecessor Task External Authoring(Start-to-Start)    ${Project_data}    ${PROJECT_ID}    ${Content_Author_data}    ${USER}    ${USER_PASSWORD}

TC_Create,Edit,Deactivate and Activate Project
    [Tags]    regression
    [Documentation]    This keyword is used to Create Project and Route to Review/Approval
    ${record}    Set Variable    False
    Start Recording    ${record}    T1
    ${Project_data}    Read TestData From Excel    TC_06    Project_Regression
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Define Project Screen
    Enter Details to Create Project    ${Project_data}
    Submit and Complete Review/Approval Process    ${Project_data}    ${USER}    ${USER_PASSWORD}
    Login To VLMS    ${USER}    ${USER_PASSWORD}
    Navigate To Edit Project Screen    ${PROJECT_ID}
    Enter And Submit Details to Edit Project    ${Project_data}    ${USER}    ${USER_PASSWORD}
    Navigate To Edit Project Screen    ${EDIT_PROJECT_ID}
    Enter And Submit Details to Deactivate Project    ${Project_data}    ${USER}    ${USER_PASSWORD}
    Navigate To Edit Project Screen    ${EDIT_PROJECT_ID}
    Enter And Submit Details to Activate Project    ${Project_data}    ${USER}    ${USER_PASSWORD}

TC_Terminate Project
    [Tags]    regression
    [Documentation]    This keyword is used to Create Project and Route to Review/Approval
    ${record}    Set Variable    False
    Start Recording    ${record}    T1
    ${Project_data}    Read TestData From Excel    TC_07    Project_Regression
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Define Project Screen
    Enter And Submit Details to Terminate Project    ${Project_data}    ${USER}    ${USER_PASSWORD}

TC_Create Project Summary and Complete with Review/Approval
    [Tags]    regression
    [Documentation]    This keyword is used to Assign Project Summary
    ${entity_data}    Read TestData From Excel    TC_09    Entity
    ${ProjectSummary_data}    Read TestData From Excel    TC_01    ProjectSummary
    ${Project_data}    Read TestData From Excel    TC_04    Project_Regression
    ${Content_Author_data}    Read TestData From Excel    TC_54    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Entity    Create Entity
    Create Entity for Project    ${entity_data}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${entity_data}[ButtonOption]   ${entity_data}[PopUpMessage]    ${entity_data}[CreatedItem]    ${entity_data}
    Navigate To Define Project Screen
    Enter Details to Create Project for Regression    ${Project_data}    ${ENTITY_NAME}
    Submit and Complete Review/Approval Process    ${Project_data}    ${USER}    ${USER_PASSWORD}
    Login to Application    ${USER}    ${USER_PASSWORD}
    Complete Project Deliverable for Predecessor Task External Authoring(Start-to-Finish)    ${Project_data}    ${PROJECT_ID}    ${Content_Author_data}    ${USER}    ${USER_PASSWORD}
    Navigate to Assign Project Summary    ${PROJECT_ID}
    Assign_Project_Summary    ${ProjectSummary_data}    ${USER}    ${USER_PASSWORD}
    Navigate to Author Project Summary    ${PROJECT_ID}
    Author_Project_Summary    ${ProjectSummary_data}    ${USER}    ${USER_PASSWORD}
    Login To VLMS    ${USER}    ${USER_PASSWORD}
    Navigate To Entity And Expand Tree View    ${ProjectSummary_data}[TreeView]    ${ENTITY_NAME}
    Verify Project Status    ${ENTITY_NAME}    ${PROJECT_ID}    ${ProjectSummary_data}[Status]
    Verify Project Summary Details    ${ProjectSummary_data}    ${PROJECT_ID}
    Logout From VLMS Application

TC_Create,Edit,Deactivate,Activate and Terminate Project Summary
    [Tags]    regression
    [Documentation]    This keyword is used to Create,Edit,Deactivate and Activate Project Summary
    ${record}    Set Variable    False
    Start Recording    ${record}    T1
    ${entity_data}    Read TestData From Excel    TC_09    Entity
    ${ProjectSummary_data}    Read TestData From Excel    TC_02    ProjectSummary
    ${Project_data}    Read TestData From Excel    TC_04    Project_Regression
    ${Content_Author_data}    Read TestData From Excel    TC_54    Author
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Entity    Create Entity
    Create Entity for Project    ${entity_data}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${entity_data}[ButtonOption]   ${entity_data}[PopUpMessage]    ${entity_data}[CreatedItem]    ${entity_data}
    Navigate To Define Project Screen
    Enter Details to Create Project for Regression    ${Project_data}    ${ENTITY_NAME}
    Submit and Complete Review/Approval Process    ${Project_data}    ${USER}    ${USER_PASSWORD}
    Login to Application    ${USER}    ${USER_PASSWORD}
    Complete Project Deliverable for Predecessor Task External Authoring(Start-to-Finish)    ${Project_data}    ${PROJECT_ID}    ${Content_Author_data}    ${USER}    ${USER_PASSWORD}
    Navigate to Assign Project Summary    ${PROJECT_ID}
    Assign_Project_Summary    ${ProjectSummary_data}    ${USER}    ${USER_PASSWORD}
    Navigate to Author Project Summary    ${PROJECT_ID}
    Author_Project_Summary    ${ProjectSummary_data}    ${USER}    ${USER_PASSWORD}
    Login To VLMS    ${USER}    ${USER_PASSWORD}
    Navigate To Edit Project Summary Screen    ${PROJECT_ID}
    Enter And Submit Details to Edit Project Summary    ${ProjectSummary_data}    ${USER}    ${USER_PASSWORD}
    Navigate To Edit Project Summary Screen    ${PROJECT_ID}
    Enter And Submit Details to Deactivate Project Summary    ${ProjectSummary_data}    ${USER}    ${USER_PASSWORD}
    Navigate To Edit Project Summary Screen    ${PROJECT_ID}
    Enter And Submit Details to Activate Project Summary    ${ProjectSummary_data}    ${USER}    ${USER_PASSWORD}
    Navigate To Edit Project Summary Screen    ${PROJECT_ID}
    Enter And Submit Details to Terminate Project Summary    ${ProjectSummary_data}    ${USER}    ${USER_PASSWORD}
