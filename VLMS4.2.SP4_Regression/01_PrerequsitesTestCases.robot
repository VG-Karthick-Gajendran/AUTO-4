*** Settings ***
Documentation    This suite contains test cases of Prerequsites
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    False    PREREQ
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording       PREREQ
Test Tags         test:retry(1)    Prerequisites
Resource          ../Config/super.resource
Resource    ../Keywords/Web/prerequsiteKeywords.resource
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***
# TC_Create Site
#     [Tags]    Prerequisites
#     [Documentation]    Creating Site
#     ${site_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    Site
#     Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
#     Navigate To Module Tab    Config    Create    Site    Create Site    True
#     Create Site    ${site_data}

TC_Create Role and Provide Access Control
    [Tags]    Prerequisites
    [Documentation]    Creating Role
    ${Role_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    Role
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    Navigate To Module Tab    Administration    Create    Role    Create Role    True
    Create Role    ${Role_data}
    Close Browser

TC_Create Department
    [Tags]    Prerequisites
    [Documentation]    Create A Department And Verify Success Message
    ${department_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    Department
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    Navigate To Module Tab    Administration    Create    Department    Create Department    True
    Create Department    ${department_data}
    Close Browser

TC_Create Job Title
    [Tags]    Prerequisites
    [Documentation]    Create A Job Title
    ${title_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    Title
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    Navigate To Module Tab    Administration    Create    Job Title    Create Job Title    True
    Create Job Title    ${title_data}
    Close Browser

TC_Create User in VLMS
    [Tags]    Prerequisites    User
    [Documentation]    Create User
    ${User_Data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    UserData
    ${CrossSiteProfile_Data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    CrossSiteProfile
    ${Group_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    Group
    ${workflow_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    WorkFlow
    Run Keyword If    '${PREREQUISITES_REQUIRED}' == 'Yes'    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    Run Keyword If    '${PREREQUISITES_REQUIRED}' == 'Yes'    Create User or Provide Cross Site Access    ${User_Data}    ${CrossSiteProfile_Data}    ${Group_data}    ${workflow_data}
    Run Keyword If    '${PREREQUISITES_REQUIRED}' == 'Yes'    Close Browser

TC_Create Reason
    [Tags]    Prerequisites
    [Documentation]    create a reason
    ${reason_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    Reason
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Reason    Create Reason    True
    Create Reason     ${reason_data}
    Close Browser

TC_Create Category
    [Tags]    Prerequisites
    [Documentation]    Category Creation
    ${category_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    CatSub
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Category     Create Category    True
    Create Category    ${category_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create SubCategory
    [Tags]    Prerequisites
    [Documentation]    Sub-Category  Creation
    ${Subcategory_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    CatSub
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System     Create     Sub Category     Create Sub Category   True
    Create SubCategory    ${Subcategory_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Functional Role
    [Tags]    Prerequisites
    [Documentation]    TC to create a reason's for the input
    ${fnRole_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    FunctionalRole
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Functional Role    Create Functional Role    True
    Create the Functional roles    ${fnRole_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Groups
    [Tags]    Prerequisites
    [Documentation]    This keyword is used to Create a Group of available Users which can be applied for multiple objects
    ${Group_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    Group
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Group    Create Group    True
    Create Group    ${Group_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create WorkFlow
    [Tags]    Prerequisites
    [Documentation]    This keyword is used to Create WorkFlow
    ${workflow_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    WorkFlow
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Workflow    Create Workflow    True
    Create Workflow    ${workflow_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Form
    [Tags]    Prerequisites
    [Documentation]    TC_01,02,03,04 Create Form
    ${form_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    Form
    Log    ${form_data}
    Login To VLMS Application    ${BASE_URL}     ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Form    Select Form List    True
    Create Form prerequsite  ${form_data}   ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Content Type
    [Tags]    Prerequisites
    [Documentation]    TC_01 Create Content And Verify The Content Type
    ${content_type_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    ContentType
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Content Type    Create Content Type    True
    Enter The Details To Create A New Content_Prereuisite    ${content_type_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Validation Standard
    [Tags]    Prerequisites
    [Documentation]    TC_01 Create A Department And Verify Success Message
    ${validation_standard_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    ValidationStandard
    Login To VLMS Application     ${BASE_URL}   ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Assessment    Create    Validation Standard    Create Validation Standard    True
    Create Validation Standard    ${validation_standard_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Entitystatus
    [Tags]    Prerequisites
    [Documentation]    Create The EntityStatus
    ${entitystatus_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    EntityStatus
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Assessment    Create    Entity Status    Create Entity Status    True
    Create Entity Status    ${entitystatus_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Framework
    [Tags]    Prerequisites
    [Documentation]    Create The Framework
    ${create_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    Framework
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Validation Framework_Prerequisite
    Create Framework_Prerequisite    ${create_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Entity Version ID Configuration
    [Tags]    Prerequisites
    [Documentation]    This keyword is used to create Entity Version ID Configuration
    ${evIDconfig_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    EntityVersionConfig
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab   System    Create    Unique IDs    Unique ID Configuration    True
    Navigate To Enity Version Format In Unique ID    Entity Version Format
    Create Entity Version ID Configuration    ${evIDconfig_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Entity Type
    [Tags]    Prerequisites
    [Documentation]    Create Entity Type And Verify It.
    ${Group_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    EntityType
    Login To VLMS Application    ${BASE_URL}     ${USER}    ${USER_PASSWORD}
    Navigate To Create Entity Type_Prerequisite
    Create EntityType_Prerequisite    ${Group_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Entity
    [Tags]    Prerequisites
    [Documentation]    Create The Entity
    ${entity_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    Entity
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Entity    Create Entity    True
    Create Entity prerequiste    ${entity_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Keyword Mapping
    [Tags]    Prerequisites
    [Documentation]    Create keyword mapping
    ${Keyword_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    KeywordMapping
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Mapping Keyword    Create Mapping Keyword    True
    Create Keyword Mapping    ${Keyword_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Table With Multiple Rows
    [Tags]    Prerequisites
    [Documentation]    TC_01 Create Content And Verify The Table
    ${table_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    Table
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Table    Create Table    True
    Enter The Details To Create A New Table    ${table_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Author External Document
    [Tags]    Prerequisites
    [Documentation]    Author External Document 
    ${content_author_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    ExternalDocument
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Author Documnet Externally    ${content_author_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Content Library Group
    [Tags]    Prerequisites
    [Documentation]    TC_13,14,15 Create Content Library Group
    ${contentgroup_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    CLGroup
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Content    Create    Content Library Group    Create Content Library Group    True
    Craete Content Libraray Group    ${contentgroup_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Trace Model
    [Tags]    Prerequisites
    [Documentation]    Create Trace Model
    ${trace_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    TraceModel
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Create Trace Model and Bind Task    ${trace_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Template Group
    [Tags]    Prerequisites
    [Documentation]    TC to create Template Group
    ${tg_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    Template Group
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Content    Create    Template Group    Create Template Group    True
    Create Template Group    ${tg_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Content Template
    [Tags]    Prerequisites
    [Documentation]    Create The Template
    ${create_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    Template
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Template
    Create Template    ${create_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Content Library
    [Tags]    Prerequisites
    [Documentation]    TC_13,14,15 Create Content Library and Approve Content Library
    ${content_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    ContentLibrary
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Create Content Library_Prerequisite    ${content_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Trace Matrix
    [Tags]    Prerequisites
    [Documentation]    Creating Trace Matrix
    ${record}    Set Variable    False
    ${tracematrix_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    TraceMatrix
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Create Trace Matrix_Prereuisite    ${tracematrix_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Risk Process
    [Tags]    Prerequisites
    [Documentation]    TC to create Risk Process
    ${riskprocess_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    RiskProcess
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Risk    Create    Risk Process    Create Risk Process    True
    Create Risk Process_Prerequisite    ${riskprocess_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Risk Model
    [Tags]    Prerequisites
    [Documentation]    Create Risk Model
    ${riskmodel_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    RiskModel
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Risk    Create    Risk Model    Create Risk Model Levels    True
    Create Custom Risk Model_Prerequisite    ${riskmodel_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Risk Framework
    [Tags]    Prerequisites
    [Documentation]    Create Risk Assessment
    ${risk_framework_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    RiskFramework
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Risk    Create    Risk Framework    Risk Framework    True   
    Create Risk Framework_Prerequisite    ${risk_framework_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Decision Tree
    [Tags]    Prerequisites
    [Documentation]    Create Decision Tree
    ${decision_tree_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    DecisionTree
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Decision Tree Page    System    Create    Decision Tree    Create Decision Tree    True
    Create Decision Tree_Prerequisite    ${decision_tree_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Bind Decision Tree
    [Tags]    Prerequisites
    [Documentation]    user able to bind decision tree
    ${Bind_decision}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    BindDecisionTree
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Content    Bind    Bind Decision Tree    Bind Decision Tree    True
    Bind_Decision_Tree   ${Bind_decision}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Section
    [Tags]    Prerequisites
    [Documentation]    TC to create a reason's for the input
    ${section_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    Section
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Assessment    Create    Section    Create Section    True
    Create the Section_Prerequisite    ${section_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create DM Content ID Configuration
    [Tags]    Prerequisites
    [Documentation]    This keyword is used to create DM Content ID Configuration
    ${DMIDConfig_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    DMIDConfig
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Unique IDs    Unique ID Configuration    True
    Create DM ID Configuration    ${DMIDConfig_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Spread Template
    [Tags]    Prerequisites
    [Documentation]    This keyword is used to create Spread Template
    ${SpreadTemplate_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    SpreadTemplate
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Spread Template    Select Spread Template    True
    Create Spread Template    ${SpreadTemplate_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create Calendar
    [Tags]    Prerequisites
    [Documentation]    Create calender.
    ${calender_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    Calender
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Calendar    Select Calendar    True
    Create Calender    ${calender_data}    ${USER}    ${USER_PASSWORD}
    Close Browser

TC_Create User Point Estimation
    [Tags]    Prerequisites
    [Documentation]    TC_01 Create A User Point Estimation And Verify Success Message
    ${userstoryestimation_data}    Read Multiple TestData From Excel    ${PREREQUISITESDATA_FOLDER}    UserStoryEstimation
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab   System    Create    User Story Point Estimation    User Story Point Estimation    True
    Create User Story Estimation    ${userstoryestimation_data}    ${USER}    ${USER_PASSWORD}
