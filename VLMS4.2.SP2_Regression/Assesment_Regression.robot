*** Settings ***
Documentation    This suite contains test cases of Assessment for Regression
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    False    AM_Reg
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    False    AM_Reg
Test Tags         test:retry(1)    Regression
Resource          ../Config/super.resource
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***
Verify User Is Able To Create Assessment Template
    [Documentation]    TC_01,02,03 Create Assessment Template
    # [Setup]    Start Recording    False    T1
    # [Teardown]    Stop Recording    False    T1
    ${assessment_data}    Read TestData From Excel    TC_01    AssessmentTemplate
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Assessment Template Page
    Enter Details In Create Assessment Template Page    ${assessment_data}
    ${EXPECTED_MESSAGE}    Create Assessment Template    ${assessment_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${assessment_data}[ButtonOption]
    Logout From VLMS Application
    Log Actual And Expected Results    Assessment Template is Created    Assessment Template should be Created

Verify User Is Able To Create Entity Type
    [Documentation]    TC_04 Create Entity Type
    ${entity_type_data}    Read TestData From Excel    TC_04    EntityType
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Entity Type
    Create Entity Type    ${entity_type_data}    ${ASSESSMENT_TEMPLATE_NO}
    Verify Entity Type    ${USER}    ${USER_PASSWORD}    ${entity_type_data}
    Logout From VLMS Application
    Log Actual And Expected Results    Entity Type is Created    Entity Type should be Created

Verify User Is Able To Create Entity With Assessment
    [Documentation]    TC_05 Create Entity With Assessment
    # [Setup]    Start Recording    False    T5
    # [Teardown]    Stop Recording    False    T5a
    ${entity_data}    Read TestData From Excel    TC_05    Entity
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    ${entity_data}[Module]    ${entity_data}[Function]    ${entity_data}[Item]    ${entity_data}[PageName]
    Create Entity   ${entity_data}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${entity_data}[ButtonOption]   ${entity_data}[PopUpMessage]    ${entity_data}[CreatedItem]    ${entity_data}
    Logout From VLMS Application
    Log Actual And Expected Results    Entity With Assessment is Created    Entity With Assessment should be Created

Verify User Is Able To Create Assessment
    [Documentation]    TC_06 Create Assessment
    # [Setup]    Start Recording    False    T6
    # [Teardown]    Stop Recording    False    T6
    ${assessment_data}    Read TestData From Excel    TC_06    Assessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Assessment Page
    Create Assessment    ${assessment_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${assessment_data}[ExpectedMessage]    ${assessment_data}[ButtonOption]
    Logout From VLMS Application
    Log Actual And Expected Results    Assessment is Created    Assessment should be Created

Verify User Is Able To Perform The Assessment
    [Documentation]    TC_07,08,09 Perform The Assessment
    # [Setup]    Start Recording    False    T7
    # [Teardown]    Stop Recording    False    T7   Assessment_122422
    ${perform_assessment_data}    Read TestData From Excel    TC_07    PerformAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Perform Assessment Page    ${ASSESSMENT_NAME}
    ${EXPECTED_MESSAGE}    Perform The Assessment    ${perform_assessment_data}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${perform_assessment_data}[ButtonOption]
    Logout From VLMS Application
    Log Actual And Expected Results    Assessment is Performed    Assessment should be Performed

Verify User Is Able To Approve The Assessment
    [Documentation]    TC_10,11,12 Add Additional Deliverables, Actions And Approve Assessment
    # [Setup]    Start Recording    False    T10
    # [Teardown]    Stop Recording    False    T10
    ${perform_data}    Read TestData From Excel    TC_10    PerformAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Perform Assessment Page    ${ASSESSMENT_NAME}
    Add Additional Deliverables To The Assessment    ${perform_data}
    Verify Additional Deliverables Under Validation Deliverables Section    ${perform_data}
    Add Define Deliverables And Task Dependencies For The Assessment    ${perform_data}    ${ENTITY}
    Approve Assessment    ${perform_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${perform_data}[ButtonOption]
    Logout From VLMS Application
    Log Actual And Expected Results    Assessment is Approved    Assessment should be Approved

Verify User Is Able To Create Validation Plan Template
   [Documentation]     Create Validation Plan Template
   ${content_data}    Read TestData From Excel    TC_01    Assesment Reg
   Log    ${content_data}
   Login To VLMS Application    ${BASE_URL}   ${AUTHOR}    ${AUTHOR_PASSWORD}
   Template Creation For Validation Plan   ${content_data}
   Submit Electronic Sign And Confirmation Message Verification     ${AUTHOR}    ${AUTHOR_PASSWORD}    ${TEMPLATE_SUCCESS_MESSAGE}
   Logout From VLMS Application

Verify System Able To Create,Edit And Terminate Validation Standard
    [Documentation]    Create,Edit And Terminate Validation standard
    ${assessment_data}    Read TestData From Excel    TC_01    Assesment Reg
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Create Validation Standard_TC    ${assessment_data}
    Submit Electronic Sign And Confirmation Message Verification   ${USER}    ${USER_PASSWORD}    ${VALIDATION_STANDARD_SAVED_MESSAGE}
    Edit Validation Standard    ${assessment_data}
    Submit Electronic Sign And Confirmation Message Verification    ${USER}    ${USER_PASSWORD}    ${VALIDATION_STANDARD_EDITED_MESSAGE}
    Deactivate Validation Standard     ${assessment_data}
    Submit Electronic Sign And Confirmation Message Verification    ${USER}    ${USER_PASSWORD}    ${VALIDATION_STANDARD_Deactivate_MESSAGE}
    Re-activate Validation Standard   ${assessment_data}
    Submit Electronic Sign And Confirmation Message Verification    ${USER}    ${USER_PASSWORD}    ${VALIDATION_STANDARD_activate_MESSAGE}
    Terminate Validation Standard    ${assessment_data}
    Submit Electronic Sign And Confirmation Message Verification    ${USER}    ${USER_PASSWORD}    ${VALIDATION_STANDARD_Terminate_MESSAGE}

Verify User Is Able To Create Validation Plan
   [Documentation]    Validation Plan Creation With Review/Approval
   ${content_data}    Read TestData From Excel    TC_01    Assesment Reg
   Log    ${content_data}
   Login To VLMS Application    ${BASE_URL}   ${AUTHOR}    ${AUTHOR_PASSWORD}  
   Create Validation plan    ${content_data}
   Submit Electronic Sign And Confirmation Message Verification   ${AUTHOR}    ${AUTHOR_PASSWORD}    ${ROUTE_TO_REVIEW_MESSAGE}
   Routing Back To Creator/Review  ${Content_Data}
   Submit Electronic Sign And Confirmation Message Verification    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${REVIEW_COMPLETED_MESSAGE}
   Terminate The Validation Plan With Vaild Details    ${content_data}
   Submit Electronic Sign And Confirmation Message Verification   ${AUTHOR}    ${AUTHOR_PASSWORD}    ${TERMINATING_VALIDATION_PLAN_MESSAGE}
   Create Validation plan    ${content_data}
   Submit Electronic Sign And Confirmation Message Verification    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${ROUTE_TO_REVIEW_MESSAGE}
   Routing Back To Creator/Review   ${Content_Data}
   Submit Electronic Sign And Confirmation Message Verification   ${AUTHOR}    ${AUTHOR_PASSWORD}    ${REVIEW_COMPLETED_MESSAGE}
   Logout From VLMS Application
   Login To VLMS Application    ${BASE_URL}    ${REVIEWER}    ${REVIEWER_PASSWORD}
   Review/Accept Validation plan temmplate    ${content_data}
   Submit Electronic Sign And Confirmation Message Verification    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${REVIEW_COMPLETED_MESSAGE}
   Logout From VLMS Application
   Login To VLMS Application    ${BASE_URL}   ${AUTHOR}    ${AUTHOR_PASSWORD}
   Routing a Validation Plan For Approval   ${content_data}
   Submit Electronic Sign And Confirmation Message Verification    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${ROUTE_TO_APPROVAL_MESSAGE}
   Logout From VLMS Application
   Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
   Approve Validation Plan Template    ${content_data}
   Submit Electronic Sign And Confirmation Message Verification   ${APPROVER}    ${APPROVER_PASSWORD}    ${APPROVE_COMPLETED_MESSAGE}
   Logout From VLMS Application
  
Verify User Is Able To Create Validation Summary Template
   [Documentation]     Create Validation Summary Template
   ${content_data}    Read TestData From Excel    TC_01    Assesment Reg
   Log    ${content_data}
   Login To VLMS Application    ${BASE_URL}   ${AUTHOR}    ${AUTHOR_PASSWORD}
   Template Creation for Validation Summary   ${content_data}
   Submit Electronic Sign And Confirmation Message Verification     ${AUTHOR}    ${AUTHOR_PASSWORD}    ${TEMPLATE_SUCCESS_MESSAGE}
   Logout From VLMS Application

Verify User Is Able To Create,Deactivate And Terminate The Section without Decision Tree
    [Documentation]    Edit,Deactivate and Terminate The Section Without Decision Tree
    ${section_data}    Read TestData From Excel    TC_01    Assesment Reg
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Assessment    Create    Section    Create Section    True
    Create The Section without Decision Tree    ${section_data}    ${USER}    ${USER_PASSWORD}
    Deactivate Sections In Vlms   ${section_data}    Assessment    Edit    Section    Select Section to Edit     ${Regression_Section_Name}
    Submit Electronic Sign And Confirmation Message Verification    ${USER}    ${USER_PASSWORD}    ${SECTION_DEACTIVATED_MESSAGE}
    Activate Section In Vlms    ${section_data}    Assessment    Edit    Section    Select Section to Edit     ${Regression_Section_Name}
    Submit Electronic Sign And Confirmation Message Verification    ${USER}    ${USER_PASSWORD}    ${SECTION_ACTIVATED_MESSAGE}
    Terminate Section In Vlms    ${section_data}    Assessment    Edit    Section    Select Section to Edit     ${Regression_Section_Name}
    Submit Electronic Sign And Confirmation Message Verification    ${USER}    ${USER_PASSWORD}   ${SECTION_TERMINATED_MESSAGE}
    Logout From VLMS Application
   
Verify User Is Able To Create Validation Summary
   [Documentation]    Create Validation Summary With Review/Approval
   #Set Variable    ${Val_Summary_template_name}    ValidationSummaryTemplate_110659
   ${content_data}    Read TestData From Excel    TC_01    Assesment Reg
   Log    ${content_data} 
   Login To VLMS Application    ${BASE_URL}   ${AUTHOR}    ${AUTHOR_PASSWORD}  
   Create Validation Summary    ${content_data}
   Submit Electronic Sign And Confirmation Message Verification    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${ROUTE_TO_REVIEW_MESSAGE}
   Routing Back to Creator And Review Validation Summary   ${content_data}    ${Validation Summary_name}
   Submit Electronic Sign And Confirmation Message Verification    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${REVIEW_COMPLETED_MESSAGE}
   Terminate The Validation Summary with Vaild Details     ${content_data}
   Submit Electronic Sign And Confirmation Message Verification    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${TERMINATING_VALIDATION_SUMMARY_MESSAGE}
   Create Validation Summary    ${content_data}
   Submit Electronic Sign And Confirmation Message Verification   ${AUTHOR}    ${AUTHOR_PASSWORD}    ${ROUTE_TO_REVIEW_MESSAGE}
   Routing Back to Creator And Review Validation Summary    ${content_data}    ${Validation Summary_name}
   Submit Electronic Sign And Confirmation Message Verification   ${AUTHOR}    ${AUTHOR_PASSWORD}    ${REVIEW_COMPLETED_MESSAGE}
   Logout From VLMS Application
   Login To VLMS Application    ${BASE_URL}    ${REVIEWER}    ${REVIEWER_PASSWORD}
   Review Accept In Validation Summary    ${content_data}    ${Validation Summary_name}
   Submit Electronic Sign And Confirmation Message Verification    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${REVIEW_COMPLETED_MESSAGE}
   Logout From VLMS Application
   Login To VLMS Application    ${BASE_URL}   ${AUTHOR}    ${AUTHOR_PASSWORD}
   Routing a Validation Summary For Approval    ${content_data}    ${Validation Summary_name}
   Submit Electronic Sign And Confirmation Message Verification    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${ROUTE_TO_APPROVAL_MESSAGE}
   Logout From VLMS Application
   Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
   Approve Validation Summary     ${content_data}    ${Validation Summary_name}
   Submit Electronic Sign And Confirmation Message Verification    ${APPROVER}    ${APPROVER_PASSWORD}    ${APPROVE_COMPLETED_MESSAGE}
   Logout From VLMS Application
     

Verify User Is Able To Create Assessment Template without Associating Decision Tree
    [Documentation]     Create Assessment Template without Associating Decision Tree
    # [Setup]    Start Recording    False    T1
    # [Teardown]    Stop Recording    False    T1
    ${assessment_data}    Read TestData From Excel    TC_01    Assesment Reg
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Assessment Template Page
    Enter Details In Create Assessment Template Page without Decision Tree    ${assessment_data}
    ${EXPECTED_MESSAGE}    Create Assessment Template without Decision Tree   ${assessment_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${assessment_data}[ButtonOption]
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Navigate To Module Tab    Assessment    Review    Assessment Template    Select Assessment Template to Review
    Search And Select The Value From The Section     ${ASSESSMENT_TEMPLATE_NO}
    Review/Accept In Assesment Template    ${assessment_data}
    Verify Confirmation message    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${assessment_data}[AssessmentTemplateName] Assessment Template ${ASSESSMENT_TEMPLATE_NO} has been Reviewed
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Routing a Assesment Template For Approval    ${assessment_data}
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Approve/Accept in Assesment template    ${assessment_data}
    Logout From VLMS Application

Verify User Is Able To Create Entity Type without Decision tree
    [Documentation]    TC_04 Create Entity Type
    # [Setup]    Start Recording    False    T4
    # [Teardown]    Stop Recording    False    T4
    ${entity_type_data}    Read TestData From Excel    TC_04    EntityType
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Entity Type
    Create Entity Type    ${entity_type_data}    ${ASSESSMENT_TEMPLATE_NO}
    Verify Entity Type    ${USER}    ${USER_PASSWORD}    ${entity_type_data}
    Logout From VLMS Application
    Log Actual And Expected Results    Entity Type is Created    Entity Type should be Created

Verify User Is Able To Create Entity With Assessment without Decision tree
    [Documentation]    TC_05 Create Entity With Assessment
    # [Setup]    Start Recording    False    T5
    # [Teardown]    Stop Recording    False    T5
    ${entity_data}    Read TestData From Excel    TC_05    Entity
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    ${entity_data}[Module]    ${entity_data}[Function]    ${entity_data}[Item]    ${entity_data}[PageName]
    Create Entity duplicate   ${entity_data}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${entity_data}[ButtonOption]   ${entity_data}[PopUpMessage]    ${entity_data}[CreatedItem]    ${entity_data}
    Logout From VLMS Application
    Log Actual And Expected Results    Entity With Assessment is Created    Entity With Assessment should be Created

Verify User Is Able To Create Assessment without Decision tree
    [Documentation]     Create Assessment   
    # [Setup]    Start Recording    False    T6
    # [Teardown]    Stop Recording    False    T6
    ${assessment_data}    Read TestData From Excel    TC_01    Assesment Reg
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Assessment Page
    Create Assessment without Decision Tree  ${assessment_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${assessment_data}[ExpectedMessage]    ${assessment_data}[ButtonOption]
    Logout From VLMS Application
    Log Actual And Expected Results    Assessment is Created    Assessment should be Created

Verify User Is Able To Perform The Assessment without Decision tree
    [Documentation]   Perform The Assessment
    # [Setup]    Start Recording    False    T7
    # [Teardown]    Stop Recording    False    T7
    ${perform_assessment_data}    Read TestData From Excel    TC_01    Assesment Reg
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Perform Assessment Page    ${ASSESSMENT_NAME}
    ${EXPECTED_MESSAGE}    Perform The Assessment without Decision Tree    ${perform_assessment_data}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${perform_assessment_data}[ButtonOption]
    Logout From VLMS Application
    Log Actual And Expected Results    Assessment is Performed    Assessment should be Performed

Verify User Is Able To Approve The Assessment with additional deleverable
    [Documentation]    Add Additional Deliverables, Actions And Approve Assessment
    ${perform_data}    Read TestData From Excel    TC_11    PerformAssessment
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Perform Assessment Page    ${ASSESSMENT_NAME}
    Add Additional Deliverables To The Assessment    ${perform_data}
    Verify Additional Deliverables Under Validation Deliverables Section    ${perform_data}
    Verify User Can Define Deliverables, Set Task Dependencies, and Trigger Deliverable Through Project Module    ${perform_data}    ${ENTITY}
    Approve Assessment    ${perform_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${perform_data}[ButtonOption]
    Logout From VLMS Application
    Log Actual And Expected Results    Assessment is Approved    Assessment should be Approved

Verify User IS Able To Create Project And Trigger Deliverable Through Content Manager
    [Documentation]    Create Project and Trigger Deliverable Through Content Manager
    ${project_data}    Read TestData From Excel    TC_05    Project
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Module Tab    Project    Create    Project    Select Project
    Search And Select The Value From The Section    ${PERFORM_ASSESSMENT_NO}
    Enter Prerequisite Details In Define Project Screen    ${project_data}
    Verify Project ID
    Navigate To Project Deliverables Screen
    Select And Enter Phase Details In Project Deliverables    ${project_data}
    Navigate To Project Phase Screen
    Validate User Can Select Project Manager In Project Phase Screen    ${project_data} 
    Navigate To Project Schedule Screen
    Enter Details And Submit Project Schedule Was Triggered From Assesment    ${project_data}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
    Logout From VLMS Application
    
Verify User Is Able To Author External Document
    [Documentation]    Author External Document
    ${record}    Set Variable    False
    Start Recording    ${record}    T10   
    ${content_author_data}    Read TestData From Excel    TC_04    Content_Deliverables
    Login To VLMS Application    ${BASE_URL}    ${user}    ${USER_PASSWORD}
    Navigate To External Document And Task Selection In Project Grid  
    Enter Details for trigerred deliverables in Author Document    ${content_author_data}
    Submit Electronic Sign And Verify Notification Message   ${user}    ${USER_PASSWORD}    ${Document_Success_message}

Verify User Is Able To Create,Deactivate And Activate The Validation Framework
    [Documentation]    Edit,Deactivate and Re-Activate The Validation Framework
    ${Section_Data}    Read TestData From Excel    TC_01    Assesment Reg
    ${Framework_data}    Read TestData From Excel    TC_01    Framework
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Validation Framework
    Create Framework    ${Framework_data}   ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${FRAMEWORK_NAME} validation framework ${framework_doc_no} has been created    btnMessageOk
    Deactivate Sections In Vlms   ${Section_Data}    Assessment    Edit    Framework    Select Validation Framework to Edit     ${FRAMEWORK_NAME}
    Submit Electronic Sign And Confirmation Message Verification    ${USER}    ${USER_PASSWORD}    ${SECTION_DEACTIVATED_MESSAGE}
    Activate Section In Vlms    ${section_data}    Assessment    Edit    Framework    Select Validation Framework to Edit     ${FRAMEWORK_NAME}
    Submit Electronic Sign And Confirmation Message Verification    ${USER}    ${USER_PASSWORD}    ${SECTION_ACTIVATED_MESSAGE}
    Logout From VLMS Application     

Verify User Able To Initiate, Assign And Electronic Execution Through Triggered project Grid
    [Documentation]     Initiate, Assign and Electronic Execution
    # [Setup]    Start Recording    False    T1
    # [Teardown]    Stop Recording    False    T1
    ${exception_data}    Read TestData From Excel    TC_05    Execution
    Log    ${exception_data} 
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Select Execution Task To Assign
    Enter Assign Execution Task Details Through Project Grid    ${exception_data}    ${AUTHOR}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${ASSIGN_EXECUTION_SUCCESS_MSG}
    Navigate To Module Tab    Execution    Execute    Electronic    Select Document to Execute
    Enter Task Details And Navigate To Electronic Execution    ${exception_data}
    Execute And Verify Electronic Execution With Review/Approval    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${exception_data}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${Approval_Success_message}
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve Execution Page    ${EXECUTION_ID}
    Approve Execution.exe    ${exception_data}    ${exception_data}[ExpectedMessage]    ${exception_data}[PageTitle]
    Submit Electronic Sign And Verify Notification Message    ${APPROVER}    ${APPROVER_PASSWORD}    ${EXECUTION_APPROVAL_MESSAGE} 
    Logout From VLMS Application
