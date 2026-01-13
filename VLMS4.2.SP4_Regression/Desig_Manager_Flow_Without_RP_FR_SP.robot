*** Settings ***
Documentation     This suite contains test cases of Design Manager regression flow
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    True    PF8
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    True    PF8
Test Tags         test:retry(0)    Regression    Design_test
Resource          ../Config/super.resource
Test Teardown     Run Keywords    Close Browser


*** Variables ***
${DM_ENTITY}  Speculum_033212964
${VERSION}  4.03.0.0
${FEATURE_REQ_ID}      PRD.001.1.1
${TEST_CASE_NAME}      Operational Qualification
${RELEASE_PLAN_ID}    T03-RP-0249.01

*** Test Cases ***
TC01_Create Entity with Version For Third Scenario
    [Documentation]    Create The DM Entity
    ${entity_data1}    Read TestData From Excel    TC_14    Entity
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab    ${entity_data1}[Module]    ${entity_data1}[Function]    ${entity_data1}[Item]    ${entity_data1}[PageName]
    Create Entity for Design Manager    ${entity_data1}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${entity_data1}[ButtonOption]   ${entity_data1}[PopUpMessage]    ${entity_data1}[CreatedItem]    ${entity_data1}
    Logout From VLMS Application

TC02_Verify User Is Able To Initiate Requirement Category And Lock FRS For Third Scenario
    [Documentation]    Create Requirement Category And Lock FRS
    [Setup]    Start Recording    False    T7
    [Teardown]    Stop Recording    False    T7
    ${initiate_req_data}    Read TestData From Excel    TC_01    Requirements 
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Initiate Requirement Category Screen    ${DM_ENTITY}    ${VERSION}
    ${EXP_MESSAGE}    Initiate Requirement Category    ${initiate_req_data}
    Verify Confirmation Popup    ${EXP_MESSAGE}    ${initiate_req_data}[ButtonOption]
    Navigate To Create Requirement Category Screen    ${DM_ENTITY}    ${VERSION}     ${initiate_req_data}
    ${EXP_MESSAGE}    Create Requirement Category    ${initiate_req_data}
    Verify Confirmation Popup    ${EXP_MESSAGE}    ${initiate_req_data}[ButtonOption]
    ${EXPECTED_MESSAGE}    Lock FRS for without FR Flow    ${initiate_req_data}
    Verify Success Message    ${EXPECTED_MESSAGE}    ${initiate_req_data}[ButtonOption1]
    Logout From VLMS Application

TC03_Verify User Is Able To Route Requirement For Approval For Third Scenario
    [Documentation]    Route URS For Approval
    [Setup]    Start Recording    False    T9
    [Teardown]    Stop Recording    False    T9
    ${require_data}    Read TestData From Excel    TC_13   Requirements
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${require_data}[Module]    ${require_data}[TabOption]
    ${EXPECTED_MESSAGE}    Route Requirement For Approval SF    ${require_data}    ${DM_ENTITY}    ${VERSION}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${require_data}[ButtonOption]
    Logout From VLMS Application

TC04_Verify Approver Is Able To Approve Requirement For Third Scenario
    [Documentation]    Approve URS
    [Setup]    Start Recording    False    T10
    [Teardown]    Stop Recording    False    T10
    ${approve_data}    Read TestData From Excel    TC_14   Requirements
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${approve_data}[Module]    ${approve_data}[TabOption]
    ${EXPECTED_MESSAGE}    Approve Requirement SF    ${approve_data}    ${DM_ENTITY}    ${VERSION}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${approve_data}[ButtonOption]
    Logout From VLMS Application

TC05_Verify User Is Able To Create Test Case And Route Test Case For Approval For Third Scenario
    [Documentation]    Create Test Case1 and Verify Success Message
    [Setup]    Start Recording    False    T11
    [Teardown]    Stop Recording    False    T11
    ${testcase_data}    Read TestData From Excel    TC_19    TestCase
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Initiate Test Case Page    ${DM_ENTITY}    ${VERSION}    ${testcase_data}
    ${EXP_MESSAGE}    Initiate Test Case    ${testcase_data}
    Navigate To Create Test Case Page    ${DM_ENTITY}    ${VERSION}    ${testcase_data}
    ${EXPECTED_MESSAGE}    Create Test Case    ${testcase_data}    ${FRS_ID}
    Verify Success Message    ${EXPECTED_MESSAGE}    ${testcase_data}[ButtonOption]
    Enter Details In Test Case Canvas Table    ${testcase_data}    ${TEST_CASE_NAME}
    ${EXPECTED_MESSAGE}    Route Test Case For Approval    ${testcase_data}    ${TEST_CASE_NAME}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${testcase_data}[ButtonOption]
    Logout From VLMS Application
    
TC06_Verify Approver Is Able To Approve Test Case For Third Scenario
    [Documentation]    Approve Test Case and Verify Success Message
    [Setup]    Start Recording    False    T12
    [Teardown]    Stop Recording    False    T12
    ${approve_test_data}    Read TestData From Excel    TC_21   TestCase
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${approve_test_data}[Module]    ${approve_test_data}[TabOption]
    Select Entity In Design Manager    ${DM_ENTITY}    ${VERSION}
    ${EXPECTED_MESSAGE}    Approve Test Case    ${approve_test_data}    ${DM_ENTITY}    ${VERSION}    ${TEST_CASE_NAME}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${approve_test_data}[ButtonOption]
    Logout From VLMS Application

TC07_Validate User Is Able To Initiate Execution For Task For Third Scenario
    [Documentation]    Initiate Execution Task
    [Setup]    Start Recording    False    T13
    [Teardown]    Stop Recording    False    T13
    ${testlab_data2}    Read TestData From Excel    TC_28    TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Assign Execution Task Page    ${DM_ENTITY}    ${VERSION}
    ${EXPECTED_MESSAGE}    Initiate Execution Task for SP4    ${testlab_data2}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${testlab_data2}[ButtonOption]
    Logout From VLMS Application

TC08_Verify User Able to Route Test Execution For Approval For Third Scenario
    [Documentation]    Route Test Execution For Approval
    [Setup]    Start Recording    False    T13
    [Teardown]    Stop Recording    False    T13
    #${testlab_data}    Read TestData From Excel    TC_16    TestLab
    ${route_testlab_data2_approval}    Read TestData From Excel    TC_30    TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Testlab And Click Execution    ${DM_ENTITY}    ${VERSION}
    ${EXP_MESSAGE}    Route Test Execution For Approval    ${route_testlab_data2_approval}    ${EXECUTION_TASK_ID}    ${TEST_CASE_NAME}    ${route_testlab_data2_approval}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXP_MESSAGE}    ${route_testlab_data2_approval}[ButtonOption]
    Logout From VLMS Application

TC09_Verify Approver Is Able To Approve Test Execution For Third Scenario
    [Documentation]    TC_15 Approve Test Execution and Verify Success Message
    [Setup]    Start Recording    False    T15
    [Teardown]    Stop Recording    False    T15
    ${approve_testlab_data2}    Read TestData From Excel    TC_27    TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${approve_testlab_data2}[Module]    ${approve_testlab_data2}[TabOption]
    ${EXPECTED_MESSAGE}    Approve Test Execution    ${approve_testlab_data2}    ${DM_ENTITY}    ${VERSION}    ${EXECUTION_TASK_ID}    ${TEST_CASE_NAME}    ${TEST_CASE_NAME}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${approve_testlab_data2}[ButtonOption]
    Logout From VLMS Application

TC10_Verify User Able to Complete The Test Lab, Test Case And Requirement Deliverables
    [Documentation]    Approve Test Case and Verify Success Message
    [Setup]    Start Recording    False    T12
    [Teardown]    Stop Recording    False    T12
    ${complete_test_data}    Read TestData From Excel    TC_29   TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    ${EXPECTED_MESSAGE}    Complete The Test Lab    ${complete_test_data}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${complete_test_data}[ButtonOption]
    ${EXPECTED_MESSAGE}    Complete The Test Case    ${complete_test_data}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${complete_test_data}[ButtonOption]
    ${EXPECTED_MESSAGE}    Complete The Requirement    ${complete_test_data}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${complete_test_data}[ButtonOption]
    Logout From VLMS Application

TC11_Verify User Is Able Initiate And Assign Task For Existing Entity
    [Documentation]    Initiate Task For New Entity On The Initiate Task Page.
    ${initiate_data}    Read TestData From Excel    TC_15    Initiate
    ${assign_doc_data}    Read TestData From Excel    TC_20    Assign
    ${author_data}    Read TestData From Excel    TC_002    Author
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Initiate Authoring Task
    Initiate Authoring Task DM   ${initiate_data}
    Handle Electronic Sign    ${DM_USER}    ${DM_USER_PASSWORD}    Submit
    Verify Success Message    ${initiate_data}[Message]    ${initiate_data}[ButtonOption]
    Assign Document Author DM    ${assign_doc_data}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Success Message     ${EXPECTED_MSG}    ${assign_doc_data}[ButtonOption]
    Logout From VLMS Application

TC12_Verify User Is Able Author and Approve Author Task For Existing Entity
    [Documentation]    Initiate Task For New Entity On The Initiate Task Page.
    ${initiate_data}    Read TestData From Excel    TC_15    Initiate
    ${assign_doc_data}    Read TestData From Excel    TC_20    Assign
    ${author_data}    Read TestData From Excel    TC_002    Author
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Author Define Delieverable Page DM    ${DOC_NO}
    Route Define Document For Peer Review/Approval for DM   ${DM_USER}    ${DM_USER_PASSWORD}    Author Document    ${author_data}
    Verify Success Message     ${EXPECTED_SUCCESS_MSG}    ${assign_doc_data}[ButtonOption]
    Navigate To Approve Define Delieverable Page DM   ${DOC_NO}
    Approve Define Document For DM    ${DM_USER}    ${DM_USER_PASSWORD}    ${author_data}
    Verify Success Message     ${EXPECTED_SUCCESS_MSG}    ${assign_doc_data}[ButtonOption]
    Set Suite Variable    ${DOC_NO}
    Logout From VLMS Application

TC13_Validate User Is Able To Initiate and Assign The Execution Task
    [Documentation]     Validate user able take execption without failures
    ${exception_data}    Read TestData From Excel    TC_04    Execution_DM
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Initiate Execution Page
    Enter Initiate Execution Details For DM    ${exception_data}
    Verify Confirmation Popup    ${INITIATE_EXECUTION_SUCCESS_MSG}    btnMessageOk
    Navigate To Assign Execution Page And Select Execution Document    ${DOC_NO}
    Enter Assign Execution Task Details DM    ${exception_data}
    Submit Electronic Sign And Verify Notification Message    ${DM_USER}    ${AUTHOR_PASSWORD}    ${ASSIGN_EXECUTION_SUCCESS_MSG}
    Logout From VLMS Application

TC14_Validate User Is Able To Execute and Approve The Execution Without Completing The All Execution Rows
    [Documentation]     Validate user able take execption without failures
    [Setup]    Wait Until Time    300
    ${exception_data}    Read TestData From Excel    TC_04    Execution_DM
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Electronic Execution screen
    Search And Select The Value From The Section    ${EXECUTION_ID}
    Enter Task Details And Route To Approve The Execution DM   ${exception_data}
    Submit Electronic Sign And Verify Notification Message    ${DM_USER}    ${DM_USER_PASSWORD}    ${APPROVAL_EXECUTION_MESSAGE}
    Navigate To Approve Execution Page    ${EXECUTION_ID} 
    Approve Execution DM    ${exception_data}
    Verify Confirmation Popup    ${EXECUTION_APPROVAL_MESSAGE}    ${exception_data}[ButtonOption]
    Logout From VLMS Application

TC15_Verify Whether User Able To View The Entity and Release Plan Details in Inventory For Second Flow
    [Documentation]    To View The Version Entity And Release Plan Details in Inventory
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${entity_version_data}    Read TestData From Excel    TC_12    Entity_DM
    ${Inventory_Details}    Read TestData From Excel    TC_55    Author
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Entity And Expand Tree View DM   ${Inventory_Details}[TreeView]    ${Inventory_Details}
    Navigate To Inventory Tab    ${Inventory_Details}
    Logout From VLMS Application

TC16_Verify Whether User Able To Create The Second Version
    [Documentation]    Approve Release Plan and Verify Success Message
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${entity_version_data}    Read TestData From Excel    TC_14    Entity
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab    System    Create    Entity Version    Create Entity Version
    Create Entity Verion for Design Manager    ${entity_version_data}
    Log Actual And Expected Results    Entity version has been updated    Entity version should updated
    Logout From VLMS Application

TC17_Create FeatureRequest for Entity Version
    [Documentation]    Create Feature Request And Verify Success Message
    [Setup]    Start Recording    False    T1
    [Teardown]    Stop Recording    False    T1
    ${feature_data1}    Read TestData From Excel    TC_05    FeatureRequest    
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Feature Request Page    ${DM_ENTITY}    ${VERSION}
    ${EXPECTED_MESSAGE}    Create Feature Request   ${feature_data1}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${feature_data1}[ButtonOption]
    Logout From VLMS Application
    
TC18_Verify Approver Is Able To Approve Feature Request for Entity Version
    [Documentation]    Approve Feature Request And Verify Success Message
    [Setup]    Start Recording    False    T2
    [Teardown]    Stop Recording    False    T2
    ${feature_data_approve}    Read TestData From Excel    TC_06    FeatureRequest
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${feature_data_approve}[Module]    ${feature_data_approve}[TabOption]
    Approve Feature Request    ${DM_ENTITY}    ${VERSION}    ${feature_data_approve}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}    ${FEATURE_REQ_ID}
    Verify Confirmation Popup    ${feature_data_approve}[ExpectedMessage]    ${feature_data_approve}[ButtonOption]
    Logout From VLMS Application
   
TC19_Verify User Is Able To Update Story Point Assessment Details for Entity Version
    [Documentation]    Update Story Point Assessment Details and Verify Success message
    [Setup]    Start Recording    False    T3
    [Teardown]    Stop Recording    False    T3
    ${UserStory}    Read TestData From Excel    TC_07    FeatureRequest
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Story Point Assessment Screen    ${DM_ENTITY}    ${VERSION}     ${FEATURE_REQ_ID}
    Edit/Update Story Point Assessment Details    ${UserStory}
    Verify Confirmation Popup    ${UserStory}[ExpectedMessage]    ${UserStory}[ButtonOption]
    Logout From VLMS Application
    
TC20_Create Release Plan SP4 for Entity Version
    [Documentation]    Create Release Plan without adding additional deliverable
    ${release_plan_data}    Read TestData From Excel    TC_09    ReleasePlanSP4
    Log    ${release_plan_data}
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Release Plan Page
    ${EXPECTED_MESSAGE}    Create Release Plan SP4    ${release_plan_data}    ${DM_ENTITY}    ${VERSION}     ${FEATURE_REQ_ID}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${release_plan_data}[ButtonOption]
    Logout From VLMS Application

TC21_Verify User Is Able To Upadte Effort Estimation for Entity Version
    [Documentation]    Create Task and Verify Success message
    [Setup]    Start Recording    False    T5
    [Teardown]    Stop Recording    False    T5
    ${task_data}    Read TestData From Excel    TC_10    ReleasePlanSP4
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Task Screen    ${DM_ENTITY}    ${VERSION}     ${RELEASE_PLAN_ID}
    Create Task    ${task_data}    ${FEATURE_REQ_ID}
    Verify Confirmation Popup    ${task_data}[ExpectedMessage]    ${task_data}[ButtonOption]
    #Run Keyword And Continue On Failure    Navigate Back From Manage Task Page
    Logout From VLMS Application
    Log Actual And Expected Results    Task is Created    Task should be Created

TC22_Verify User Is Able To Create Sprint And Start Sprint for Entity Version
    [Documentation]    Create Sprint and Start Sprint
    [Setup]    Start Recording    False    T6
    [Teardown]    Stop Recording    False    T6
    ${sprint_data}    Read TestData From Excel    TC_01    Sprint
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Sprint Page
    ${EXPECTED_MESSAGE}    Create Sprint    ${sprint_data}    ${DM_ENTITY}    ${VERSION}     ${FEATURE_REQ_ID}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${sprint_data}[ButtonOption]
    ${EXP_MESSAGE}    Start Sprint    ${SPRINT_ID}    ${sprint_data}
    Verify Confirmation Popup    ${EXP_MESSAGE}    ${sprint_data}[ButtonOption]
    Logout From VLMS Application
    
TC23_Verify User Is Able To Create Requirement Category And Lock FRS for Entity Version
    [Documentation]    Create Requirement Category And Lock FRS
    [Setup]    Start Recording    False    T7
    [Teardown]    Stop Recording    False    T7
    ${require_data1}    Read TestData From Excel    TC_01    Requirements 
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Requirement Category Screen    ${DM_ENTITY}    ${VERSION}     ${require_data1} 
    ${EXP_MESSAGE}    Create Requirement Category    ${require_data1}
    Verify Confirmation Popup    ${EXP_MESSAGE}    ${require_data1}[ButtonOption]
    ${EXPECTED_MESSAGE}    Lock FRS    ${require_data1}    ${FEATURE_REQ_ID}
    Verify Success Message    ${EXPECTED_MESSAGE}    ${require_data1}[ButtonOption2]
    Logout From VLMS Application

TC24_Verify User to perform the in Risk Assessment for Entity Version
    [Documentation]    Perform the Risk Assessment
    [Teardown]    Stop Recording    False    T8
    ${RiskA_data}    Read TestData From Excel    TC_02    DM_Riskassessment
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${RiskA_data}[Module]    ${RiskA_data}[TabOption]
    Navigate To Critically Assessment In Risk Assessment Tab Design Manager And Select Task  ${RiskA_data}    ${DM_ENTITY}    ${VERSION}
    Perform riskmodelin CriticalityAssessment    ${RiskA_data}    ${FRS_ID}
    Navigate To Module Tab In Design Manager    ${RiskA_data}[Module]    ${RiskA_data}[TabOption]
    Navigate To Faiure Mode In Risk Assessment Tab Design Manager And Select Task    ${RiskA_data}    ${DM_ENTITY}    ${VERSION}
    Perform reqidin Failuremode    ${RiskA_data}
    Navigate To Module Tab In Design Manager    ${RiskA_data}[Module]    ${RiskA_data}[TabOption]
    Navigate To Risk Assessment In Risk Assessment Tab Design Manager And Select Task   ${RiskA_data}    ${DM_ENTITY}    ${VERSION}
    Perform riskmodelin Riskassessment    ${RiskA_data}
    Navigate To Module Tab In Design Manager    ${RiskA_data}[Module]    ${RiskA_data}[TabOption]
    Navigate To Action Plan In Risk Assessment Tab Design Manager And Select Task   ${RiskA_data}    ${DM_ENTITY}    ${VERSION}
    Perform Actionplan   ${RiskA_data}
    Navigate To Module Tab In Design Manager    ${RiskA_data}[Module]    ${RiskA_data}[TabOption]
    Navigate To Action Plan Item In Risk Assessment Tab Design Manager And Select Task    ${RiskA_data}    ${DM_ENTITY}    ${VERSION}
    Perform ActionPlanItems    ${RiskA_data}
    Navigate To Module Tab In Design Manager    ${RiskA_data}[Module]    ${RiskA_data}[TabOption]    
    Navigate To Risk Control In Risk Assessment Tab Design Manager And Select Task    ${RiskA_data}    ${DM_ENTITY}    ${VERSION}
    Perform RiskControl DM    ${RiskA_data} 
   Logout From VLMS Application

TC25_Verify User Is Able To Route Requirement For Approval for Entity Version
    [Documentation]    Route URS For Approval
    [Setup]    Start Recording    False    T9
    [Teardown]    Stop Recording    False    T9
    ${require_data}    Read TestData From Excel    TC_13   Requirements
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${require_data}[Module]    ${require_data}[TabOption]
    ${EXPECTED_MESSAGE}    Route Requirement For Approval SF    ${require_data}    ${DM_ENTITY}    ${VERSION}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${require_data}[ButtonOption]
    Logout From VLMS Application

TC26_Verify Approver Is Able To Approve Requirement for Entity Version
    [Documentation]    Approve Requirement
    [Setup]    Start Recording    False    T10
    [Teardown]    Stop Recording    False    T10
    ${approve_data}    Read TestData From Excel    TC_14   Requirements
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${approve_data}[Module]    ${approve_data}[TabOption]
    ${EXPECTED_MESSAGE}    Approve Requirement SF    ${approve_data}    ${DM_ENTITY}    ${VERSION}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${approve_data}[ButtonOption]
    Logout From VLMS Application
    
TC27_Verify User Is Able To Create Test Case And Route Test Case For Approval for Entity Version
    [Documentation]    Create Test Case1 and Verify Success Message
    [Setup]    Start Recording    False    T11
    [Teardown]    Stop Recording    False    T11
    ${testcase_data}    Read TestData From Excel    TC_19    TestCase
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Test Case Page    ${DM_ENTITY}    ${VERSION}    ${testcase_data}
    ${EXPECTED_MESSAGE}    Create Test Case    ${testcase_data}    ${FRS_ID}
    Verify Success Message    ${EXPECTED_MESSAGE}    ${testcase_data}[ButtonOption]
    Enter Details In Test Case Canvas Table    ${testcase_data}    ${TEST_CASE_NAME}
    ${EXPECTED_MESSAGE}    Route Test Case For Approval    ${testcase_data}    ${TEST_CASE_NAME}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${testcase_data}[ButtonOption]
    Logout From VLMS Application
    
TC28_Verify Approver Is Able To Approve Test Case for Entity Version
    [Documentation]    Approve Test Case and Verify Success Message
    [Setup]    Start Recording    False    T12
    [Teardown]    Stop Recording    False    T12
    ${approve_test_data}    Read TestData From Excel    TC_20   TestCase
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${approve_test_data}[Module]    ${approve_test_data}[TabOption]
    Select Entity In Design Manager    ${DM_ENTITY}    ${VERSION}
    ${EXPECTED_MESSAGE}    Approve Test Case    ${approve_test_data}    ${DM_ENTITY}    ${VERSION}    ${TEST_CASE_NAME}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${approve_test_data}[ButtonOption]
    Logout From VLMS Application
    
TC29_Validate User Is Able To Initiate Execution for Task for Entity Version
    [Documentation]    Initiate Execution Task
    [Setup]    Start Recording    False    T13
    [Teardown]    Stop Recording    False    T13
    ${testlab_data2}    Read TestData From Excel    TC_24    TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Assign Execution Task Page    ${DM_ENTITY}    ${VERSION}
    ${EXPECTED_MESSAGE}    Initiate Execution Task for SP4    ${testlab_data2}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${testlab_data2}[ButtonOption]
    Logout From VLMS Application

TC30_Verify User Able to Route Test Execution For Approval for Entity Version
    [Documentation]    Route Test Execution For Approval
    [Setup]    Start Recording    False    T13
    [Teardown]    Stop Recording    False    T13
    #${testlab_data}    Read TestData From Excel    TC_16    TestLab
    ${route_testlab_data2_approval}    Read TestData From Excel    TC_30    TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Testlab And Click Execution    ${DM_ENTITY}    ${VERSION}
    ${EXP_MESSAGE}    Route Test Execution For Approval    ${route_testlab_data2_approval}    ${EXECUTION_TASK_ID}    ${TEST_CASE_NAME}    ${route_testlab_data2_approval}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXP_MESSAGE}    ${route_testlab_data2_approval}[ButtonOption]
    Logout From VLMS Application

TC31_Verify Approver Is Able To Approve Test Execution for Entity Version
    [Documentation]    TC_15 Approve Test Execution and Verify Success Message
    [Setup]    Start Recording    False    T15
    [Teardown]    Stop Recording    False    T15
    ${approve_testlab_data2}    Read TestData From Excel    TC_27    TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${approve_testlab_data2}[Module]    ${approve_testlab_data2}[TabOption]
    ${EXPECTED_MESSAGE}    Approve Test Execution    ${approve_testlab_data2}    ${DM_ENTITY}    ${VERSION}    ${EXECUTION_TASK_ID}    ${TEST_CASE_NAME}    ${TEST_CASE_NAME}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${approve_testlab_data2}[ButtonOption]
    Logout From VLMS Application

TC32_Verify User Is Able To Create Actual Task for Entity Version
    [Documentation]    TC_16 Create Actual Task and Verify Success Message
    [Setup]    Start Recording    False    T16
    [Teardown]    Stop Recording    False    T16
    ${actual_task_data}    Read TestData From Excel    TC_24    ReleasePlanSP4
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Task Screen    ${DM_ENTITY}    ${VERSION}    ${RELEASE_PLAN_ID}
    Create Actual Task    ${actual_task_data}    ${FEATURE_REQ_ID}
    Verify Confirmation Popup    ${actual_task_data}[ExpectedMessage]    ${actual_task_data}[ButtonOption]
    #Run Keyword And Continue On Failure    Navigate Back From Manage Task Page
    Logout From VLMS Application
    
TC33_Verify Whether User Able To Initiate Release summary For Entity Version
    [Documentation]    TC_18 Approve Release Plan and Verify Success Message
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${release_summary_data}    Read TestData From Excel    TC_01    ReleaseSummary_DM
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${release_summary_data}[Module]    ${release_summary_data}[TabOption]
    Select Entity In Design Manager    ${DM_ENTITY}     ${VERSION}
    Select Task Based On ID    ${RELEASE_PLAN_ID}
    Wait Until Element Is Visible    ${link.design.releasesummary.initiate}
    Wait Until Element Is Clickable And Click    ${link.design.releasesummary.initiate}    4
    Log Actual And Expected Results    Release Plan is Initiated    Release Plan should be Initiated
    Wait Until Element Is Visible    ${button.notification_popup.ok}
    Click Element    ${button.notification_popup.ok}
    Logout From VLMS Application

TC34_Verify Whether User Able To Generate The Release summary For Entity Version
    [Documentation]    TC_18 Approve Release Plan and Verify Success Message
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${release_summary_data}    Read TestData From Excel    TC_01    ReleaseSummary_DM
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${release_summary_data}[Module]    ${release_summary_data}[TabOption]
    Wait Until Time    2
    Select Entity In Design Manager    ${DM_ENTITY}     ${VERSION}
    Select Task Based On Value    ${release_summary_data}[Value1]    ${release_summary_data}[Index]
    Release Summary Form Update    ${release_summary_data}
    Logout From VLMS Application

TC35_Verify Whether User Able To Download Release Summary For Entity Version
    [Documentation]    TC_18 Approve Release Plan and Verify Success Message
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${download_release_summary}    Read TestData From Excel    TC_01    ReleaseSummary_DM
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${download_release_summary}[Module]    ${download_release_summary}[TabOption]
    Select Entity In Design Manager    ${DM_ENTITY}     ${VERSION}
    Select Task Based On Value    ${download_release_summary}[Value1]    ${download_release_summary}[Index]
    Download Release summary    ${download_release_summary}
    Logout From VLMS Application

TC36_Verify User Is Able To Route Release Plan For Approval For Entity Version
    [Documentation]    TC_17 Route Release Plan For Approval and Verify Success Message
    [Setup]    Start Recording    False    T17
    [Teardown]    Stop Recording    False    T17
    ${route_release_plan_post_approval}    Read TestData From Excel    TC_19    ReleasePlanSP4
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Manage Release Page    ${DM_ENTITY}    ${VERSION}    ${RELEASE_PLAN_ID}
    ${EXPECTED_MESSAGE}    Route Release Plan For Approval    ${route_release_plan_post_approval}    ${RELEASE_PLAN_ID}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${route_release_plan_post_approval}[ButtonOption]
    Logout From VLMS Application
    
TC37_Verify Approver Is Able To Approve Release Plan For Entity Version
    [Documentation]    TC_18 Approve Release Plan and Verify Success Message
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${review_release_plan_post}    Read TestData From Excel    TC_19    ReleasePlanSP4
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Approve Manage Release Page    ${DM_ENTITY}    ${VERSION}    ${RELEASE_PLAN_ID}
    ${EXPECTED_MESSAGE}    Approve Release Plan    ${review_release_plan_post}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${review_release_plan_post}[ButtonOption]
    Logout From VLMS Application
    
TC38_Verify Whether User Able To View The Version Entity and Release Plan Details in Inventory For Entity Version
    [Documentation]    To View The Version Entity And Release Plan Details in Inventory
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${entity_version_data}    Read TestData From Excel    TC_12    Entity_DM
    ${Inventory_Details}    Read TestData From Excel    TC_55    Author
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Entity And Expand Tree View DM   ${Inventory_Details}[TreeView]    ${Inventory_Details}
    Navigate To Inventory Tab    ${Inventory_Details}
    Logout From VLMS Application
