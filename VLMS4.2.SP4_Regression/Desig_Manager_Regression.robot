*** Settings ***
Documentation     This suite contains test cases of Design Manager regression flow
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    True    PF8
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    True    PF8
Test Tags         test:retry(1)    Regression    Design_test
Resource          ../Config/super.resource
Test Teardown     Run Keywords    Close Browser

# *** Variables ***
# ${DM_ENTITY}    Hemostat_124322
# ${VERSION}    4.02.04.01
# ${FEATURE_REQ_ID}    PRD.001.1.1

*** Test Cases ***
TC01_Verify User Is Able ToCreate Entity with Version
    [Tags]    Regression
    [Documentation]    Create The DM Entity
    ${entity_data1}    Read TestData From Excel    TC_12    Entity
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab    ${entity_data1}[Module]    ${entity_data1}[Function]    ${entity_data1}[Item]    ${entity_data1}[PageName]
    Create Entity for Design Manager    ${entity_data1}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${entity_data1}[ButtonOption]   ${entity_data1}[PopUpMessage]    ${entity_data1}[CreatedItem]    ${entity_data1}
    Logout From VLMS Application

TC02_Verify User Is Able ToCreate FeatureRequest
    [Tags]    Regression
    [Documentation]    Create Feature Request And Verify Success Message
    [Setup]    Start Recording    False    T1
    [Teardown]    Stop Recording    False    T1
    ${feature_data1}    Read TestData From Excel    TC_05    FeatureRequest    
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Feature Request Page    ${DM_ENTITY}    ${VERSION}
    ${EXPECTED_MESSAGE}    Create Feature Request   ${feature_data1}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${feature_data1}[ButtonOption]
    Logout From VLMS Application

TC03_Verify Approver Is Able To Approve Feature Request
    [Tags]    Regression
    [Documentation]    Approve Feature Request And Verify Success Message
    [Setup]    Start Recording    False    T2
    [Teardown]    Stop Recording    False    T2
    ${feature_data_approve}    Read TestData From Excel    TC_06    FeatureRequest
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${feature_data_approve}[Module]    ${feature_data_approve}[TabOption]
    Approve Feature Request    ${DM_ENTITY}    ${VERSION}    ${feature_data_approve}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}    ${FEATURE_REQ_ID}
    Verify Confirmation Popup    ${feature_data_approve}[ExpectedMessage]    ${feature_data_approve}[ButtonOption]
    Logout From VLMS Application

TC04_Verify User Is Able To Update Story Point Assessment Details
    [Tags]    Regression
    [Documentation]    Update Story Point Assessment Details and Verify Success message
    [Setup]    Start Recording    False    T3
    [Teardown]    Stop Recording    False    T3
    ${UserStory}    Read TestData From Excel    TC_07    FeatureRequest
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Story Point Assessment Screen    ${DM_ENTITY}    ${VERSION}     ${FEATURE_REQ_ID}
    Edit/Update Story Point Assessment Details    ${UserStory}
    Verify Confirmation Popup    ${UserStory}[ExpectedMessage]    ${UserStory}[ButtonOption]
    Logout From VLMS Application

TC05_Verify User Is Able To Create Release Plan
    [Tags]    Regression
    [Documentation]    Create Release Plan
    [Setup]    Start Recording    False    T3
    [Teardown]    Stop Recording    False    T3
    ${release_plan_data}    Read TestData From Excel    TC_01    ReleasePlan
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Release Plan Page
    ${EXPECTED_MESSAGE}    Create Release Plan SP4    ${release_plan_data}    ${DM_ENTITY}    ${VERSION}     ${FEATURE_REQ_ID}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${release_plan_data}[ButtonOption]
    Logout From VLMS Application

TC06_Verify Approver Is Able To Approve Release Plan
    [Tags]    Regression
    [Documentation]    TC_18 Approve Release Plan and Verify Success Message
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${approve_plan_data}    Read TestData From Excel    TC_02    ReleasePlan
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Approve Manage Release Page    ${DM_ENTITY}    ${VERSION}    ${RELEASE_PLAN_ID}
    ${EXPECTED_MESSAGE}    Approve Release Plan    ${approve_plan_data}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${approve_plan_data}[ButtonOption]
    Logout From VLMS Application

TC07_Verify User Is Able To Upadte Effort Estimation
    [Tags]    Regression
    [Documentation]    Create Task and Verify Success message
    [Setup]    Start Recording    False    T5
    [Teardown]    Stop Recording    False    T5
    ${task_data}    Read TestData From Excel    TC_02    ReleasePlan
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Task Screen    ${DM_ENTITY}    ${VERSION}     ${RELEASE_PLAN_ID}
    Create Task    ${task_data}    ${FEATURE_REQ_ID}
    Verify Confirmation Popup    ${task_data}[ExpectedMessage]    ${task_data}[ButtonOption]
    Run Keyword And Continue On Failure    Navigate Back From Manage Task Page
    Logout From VLMS Application

TC08_Verify User Is Able To Create Sprint And Start Sprint
    [Tags]    Regression
    [Documentation]    Create Sprint and Start Sprint
    [Setup]    Start Recording    False    T6
    [Teardown]    Stop Recording    False    T6
    ${sprint_data}    Read TestData From Excel    TC_01    Sprint
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Sprint Page
    ${EXPECTED_MESSAGE}    Create Sprint    ${sprint_data}    ${DM_ENTITY}    ${VERSION}     ${sprint_data}[FeatureRequest]    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${sprint_data}[ButtonOption]
    ${EXP_MESSAGE}    Start Sprint    ${SPRINT_ID}    ${sprint_data}
    Verify Confirmation Popup    ${EXP_MESSAGE}    ${sprint_data}[ButtonOption]
    Logout From VLMS Application

TC09_Verify User Is Able To Create Requirement Category And Lock FRS
    [Tags]    Regression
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
    Verify Confirmation Popup    FRS is Locked    btnPopOk
    Logout From VLMS Application
    
TC10_Verify User To Perform The In Risk Assessment
    [Tags]    Regression
    [Documentation]    Perform the Risk Assessment
    [Setup]    Start Recording    False    T8
    [Teardown]    Stop Recording    False    T8
    ${RiskA_data}    Read TestData From Excel    TC_02    DM_Riskassessment
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${RiskA_data}[Module]    ${RiskA_data}[TabOption]
    Navigate To Critically Assessment In Risk Assessment Tab Design Manager And Select Task  ${RiskA_data}    ${DM_ENTITY}    ${VERSION}
    Perform riskmodelin CriticalityAssessment    ${RiskA_data}    ${FRS_ID}
    Navigate To Faiure Mode In Risk Assessment Tab Design Manager And Select Task    ${RiskA_data}    ${DM_ENTITY}    ${VERSION}
    Perform reqidin Failuremode    ${RiskA_data}
    Navigate To Risk Assessment In Risk Assessment Tab Design Manager And Select Task   ${RiskA_data}    ${DM_ENTITY}    ${VERSION}
    Perform riskmodelin Riskassessment    ${RiskA_data}
    Navigate To Action Plan In Risk Assessment Tab Design Manager And Select Task   ${RiskA_data}    ${DM_ENTITY}    ${VERSION}
    Perform Actionplan   ${RiskA_data}
    Navigate To Action Plan Item In Risk Assessment Tab Design Manager And Select Task    ${RiskA_data}    ${DM_ENTITY}    ${VERSION}
    Perform ActionPlanItems    ${RiskA_data} 
    Navigate To Module Tab In Design Manager    ${RiskA_data}[Module]    ${RiskA_data}[TabOption]    
    Navigate To Risk Control In Risk Assessment Tab Design Manager And Select Task    ${RiskA_data}    ${DM_ENTITY}    ${VERSION}
    Perform RiskControl DM    ${RiskA_data} 
    Logout From VLMS Application

TC11_Verify User Is Able To Route Requirement For Review
    [Tags]    Regression
    [Documentation]    Route URS For Review
    [Setup]    Start Recording    False    T9
    [Teardown]    Stop Recording    False    T9
    ${Review_data}    Read TestData From Excel    TC_11   Requirements
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${Review_data}[Module]    ${Review_data}[TabOption]
    ${EXPECTED_MESSAGE}    Route Requirement For Review SF    ${Review_data}    ${DM_ENTITY}    ${VERSION}     ${DM_USER}    ${DM_USER_PASSWORD}
    Logout From VLMS Application

TC12_Verify Approver Is Able To Review Requirement
    [Tags]    Regression
    [Documentation]    Approve Review
    [Setup]    Start Recording    False    T10
    [Teardown]    Stop Recording    False    T10
    ${Review_data}    Read TestData From Excel    TC_12    Requirements
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${Review_data}[Module]    ${Review_data}[TabOption]
    ${EXPECTED_MESSAGE}    Review Requirement SF    ${Review_data}    ${DM_ENTITY}    ${VERSION}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${Review_data}[ButtonOption]
    Logout From VLMS Application

TC13_Verify User Is Able To Route Requirement For Approval
    [Tags]    Regression
    [Documentation]    Route URS For Approval
    [Setup]    Start Recording    False    T9
    [Teardown]    Stop Recording    False    T9
    ${require_data}    Read TestData From Excel    TC_13   Requirements
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${require_data}[Module]    ${require_data}[TabOption]
    ${EXPECTED_MESSAGE}    Route Requirement For Approval SF    ${require_data}    ${DM_ENTITY}    ${VERSION}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${require_data}[ButtonOption]
    Logout From VLMS Application

TC14_Verify Approver Is Able To Approve Requirement
    [Tags]    Regression
    [Documentation]    Approve URS
    [Setup]    Start Recording    False    T10
    [Teardown]    Stop Recording    False    T10
    ${approve_data}    Read TestData From Excel    TC_14   Requirements
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${approve_data}[Module]    ${approve_data}[TabOption]
    ${EXPECTED_MESSAGE}    Approve Requirement SF    ${approve_data}    ${DM_ENTITY}    ${VERSION}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${approve_data}[ButtonOption]
    Logout From VLMS Application

TC15_Verify User Is Able To Create Test Case And Route Test Case For Approval
    [Tags]    Regression
    [Documentation]    Create Test Case1 and Verify Success Message
    [Setup]    Start Recording    False    T11
    [Teardown]    Stop Recording    False    T11
    ${testcase_data}    Read TestData From Excel    TC_13    TestCase
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Test Case Page    ${DM_ENTITY}    ${VERSION}    ${testcase_data}
    ${EXPECTED_MESSAGE}    Create Test Case    ${testcase_data}    ${FRS_ID}
    Verify Success Message    ${EXPECTED_MESSAGE}    ${testcase_data}[ButtonOption]
    Enter Details In Test Case Canvas Table    ${testcase_data}    ${testcase_data}[TestCaseName]
    ${EXPECTED_MESSAGE}    Route Test Case For Approval    ${testcase_data}    ${TEST_CASE_NAME}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${testcase_data}[ButtonOption]
    Set Suite Variable    ${TEST_CASE_NAME1}    ${TEST_CASE_NAME}
    Logout From VLMS Application
    
TC16_Verify Approver Is Able To Approve Test Case
    [Tags]    Regression
    [Documentation]    Approve Test Case and Verify Success Message
    [Setup]    Start Recording    False    T12
    [Teardown]    Stop Recording    False    T12
    ${approve_test_data}    Read TestData From Excel    TC_14   TestCase
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${approve_test_data}[Module]    ${approve_test_data}[TabOption]
    Select Entity In Design Manager    ${DM_ENTITY}    ${VERSION}
    ${EXPECTED_MESSAGE}    Approve Test Case    ${approve_test_data}    ${DM_ENTITY}    ${VERSION}    ${TEST_CASE_NAME1}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${approve_test_data}[ButtonOption]
    Logout From VLMS Application
    
TC17_Verify User Is Able To Create Test Case and Route for Review
    [Tags]    Regression
    [Documentation]    Create Test Case1 and Verify Success Message
    [Setup]    Start Recording    False    T11
    [Teardown]    Stop Recording    False    T11
    ${testcase_data2}    Read TestData From Excel    TC_15    TestCase
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Test Case Page    ${DM_ENTITY}    ${VERSION}    ${testcase_data2}
    ${EXPECTED_MESSAGE}    Create Test Case    ${testcase_data2}    ${FRS_ID}
    Verify Success Message    ${EXPECTED_MESSAGE}    ${testcase_data2}[ButtonOption]
    Enter Details In Test Case Canvas Table    ${testcase_data2}    ${TEST_CASE_NAME}
    ${EXPECTED_MESSAGE}    Route Test Case For Review    ${testcase_data2}    ${testcase_data2}[TestCaseName]    ${TEST_CASE_NAME}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${testcase_data2}[ButtonOption]
    Set Suite Variable    ${TEST_CASE_NAME2}    ${TEST_CASE_NAME}
    Logout From VLMS Application
    
TC18_Verify Reviewer Is Able To Review Test Case
    [Tags]    Regression
    [Documentation]    Approve Test Case and Verify Success Message
    [Setup]    Start Recording    False    T12
    [Teardown]    Stop Recording    False    T12
    ${approve_test_data}    Read TestData From Excel    TC_16   TestCase
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${approve_test_data}[Module]    ${approve_test_data}[TabOption]
    Select Entity In Design Manager    ${DM_ENTITY}    ${VERSION}
    Select Task Based On Value For TestCase    ${approve_test_data}[Value]    ${TEST_CASE_NAME2}
    ${EXPECTED_MESSAGE}    Review Test Case    ${approve_test_data}    ${DM_ENTITY}    ${VERSION}    ${approve_test_data}[TestCaseName]    ${TEST_CASE_NAME2}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${approve_test_data}[ButtonOption]
    Logout From VLMS Application

TC19_Verify User Is Able To Route Test Case For Approval
    [Tags]    Regression
    [Documentation]    Create Test Case1 and Verify Success Message
    [Setup]    Start Recording    False    T11
    [Teardown]    Stop Recording    False    T11
    ${testcase_data2_approval}    Read TestData From Excel    TC_17    TestCase
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    Design    Test Case
    Select Entity In Design Manager    ${DM_ENTITY}    ${VERSION}
    Select Task Based On Value For TestCase    ${testcase_data2_approval}[Value]    ${TEST_CASE_NAME2}
    ${EXPECTED_MESSAGE}    Route Test Case For Approval    ${testcase_data2_approval}    ${TEST_CASE_NAME2}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${testcase_data2_approval}[ButtonOption]
    Logout From VLMS Application

TC20_Verify Approver Is Able To Approve Test Case
    [Tags]    Regression
    [Documentation]    Approve Test Case and Verify Success Message
    [Setup]    Start Recording    False    T12
    [Teardown]    Stop Recording    False    T12
    ${approve_test_data2}    Read TestData From Excel    TC_18   TestCase
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${approve_test_data2}[Module]    ${approve_test_data2}[TabOption]
    Select Entity In Design Manager    ${DM_ENTITY}    ${VERSION}
    ${EXPECTED_MESSAGE}    Approve Test Case    ${approve_test_data2}    ${DM_ENTITY}    ${VERSION}    ${TEST_CASE_NAME2}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${approve_test_data2}[ButtonOption]
    Logout From VLMS Application

TC21_Verify User Able to View Trace in Trace Matrix Tab
    [Tags]    Regression
    [Documentation]    To view trace in trace matrix tab
    [Setup]    Start Recording    False    T12
    [Teardown]    Stop Recording    False    T12
    ${trace_matrix}    Read TestData From Excel    TC_01    DM_TraceMatrix
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${trace_matrix}[Module]    ${trace_matrix}[TabOption]
    Select Entity In Design Manager    ${DM_ENTITY}    ${VERSION}
    View Trace Coverage   ${trace_matrix}    
    Logout From VLMS Application

TC22_Verify User Is Able To Initiate Execution and Fail
    [Tags]    Regression
    [Documentation]    Initiate Execution Task and Fail One Step During Execution
    [Setup]    Start Recording    False    T13
    [Teardown]    Stop Recording    False    T13
    ${testlab_data}    Read TestData From Excel    TC_21    TestLab
    ${route_testlab_data}    Read TestData From Excel    TC_21    TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Assign Execution Task Page    ${DM_ENTITY}    ${VERSION}
    ${EXPECTED_MESSAGE}    Initiate Execution Task for SP4    ${testlab_data}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${testlab_data}[ButtonOption]
    Navigate To Testlab And Click Execution    ${DM_ENTITY}    ${VERSION}
    Fail the Test Execution    ${route_testlab_data}    ${EXECUTION_TASK_ID}    ${TEST_CASE_NAME1}    ${DM_USER}    ${DM_USER_PASSWORD}
    Logout From VLMS Application

TC23_Verify User Is Able to Perform Defect
    [Tags]    Regression
    [Documentation]    Close Defect
    [Setup]    Start Recording    False    T13
    [Teardown]    Stop Recording    False    T13
    ${defect_data}    Read TestData From Excel    TC_02    Defect
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Defect Tab DM    ${DM_ENTITY}    ${VERSION}
    Perform Defect SP4   ${defect_data}    ${defect_data}[Value]    ${defect_data}[Severity]    ${DM_USER}    ${defect_data}[DescMsg]
    Logout From VLMS Application
    
TC24_Verify User Is Able to Close Defect
    [Tags]    Regression
    [Documentation]    Close Defect
    [Setup]    Start Recording    False    T13
    [Teardown]    Stop Recording    False    T13
    ${defect_data}    Read TestData From Excel    TC_02    Defect
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Defect Tab DM    ${DM_ENTITY}    ${VERSION}
    Assign Defect SP4    ${defect_data}    ${defect_data}[DefectTab]    ${defect_data}[Value2]    ${defect_data}[Status]
    Navigate To Defect Tab DM    ${DM_ENTITY}    ${VERSION}
    Defect Closure SP4    ${defect_data}    ${defect_data}[DefectTab]      ${defect_data}[Value2]    ${defect_data}[Statusn]
    Logout From VLMS Application
    
TC25_Verify User Is Able To Route Test Execution1 For Approval
    [Tags]    Regression
    [Documentation]    Route Test Execution For Approval
    ${testlab_data}    Read TestData From Excel    TC_22    TestLab
    ${route_testlab_data}    Read TestData From Excel    TC_22    TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Testlab And Click Execution    ${DM_ENTITY}    ${VERSION}
    ${EXP_MESSAGE}    Route the defect closed Test Execution For Approval    ${route_testlab_data}    ${TEST_CASE_NAME1}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXP_MESSAGE}    ${route_testlab_data}[ButtonOption]
    Logout From VLMS Application

TC26_Verify User Is Able To Approve Test Execution1 SF
    [Tags]    Regression
    [Documentation]     Approve Test Execution
    [Setup]    Start Recording    False    T13
    [Teardown]    Stop Recording    False    T13
    ${testlab_data}    Read TestData From Excel    TC_23    TestLab
    ${approve_testlab_data}    Read TestData From Excel    TC_23    TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Testlab And Click Execution    ${DM_ENTITY}    ${VERSION}
    ${EXP_MESSAGE}    Approve Test Execution SF    ${approve_testlab_data}    ${TEST_CASE_NAME1}     ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Confirmation Popup    ${EXP_MESSAGE}    ${approve_testlab_data}[ButtonOption]
    Logout From VLMS Application

TC27_Validate User Is Able To Initiate Execution For Task
    [Tags]    Regression
    [Documentation]    TC_13,14 Initiate Execution Task and Route Test Execution For Approval
    [Setup]    Start Recording    False    T13
    [Teardown]    Stop Recording    False    T13
    ${testlab_data2}    Read TestData From Excel    TC_24    TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Assign Execution Task Page    ${DM_ENTITY}    ${VERSION}
    ${EXPECTED_MESSAGE}    Initiate Execution Task for SP4    ${testlab_data2}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${testlab_data2}[ButtonOption]
    Logout From VLMS Application
    
TC28_Verify User Able to Route Test Execution For Review
    [Tags]    Regression
    [Documentation]    TC_13,14 Initiate Execution Task and Route Test Execution For Approval
    [Setup]    Start Recording    False    T13
    [Teardown]    Stop Recording    False    T13
    ${testlab_data}    Read TestData From Excel    TC_24    TestLab
    ${route_testlab_data_Review}    Read TestData From Excel    TC_24   TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    Design    Test lab
    Select Entity In Design Manager    ${DM_ENTITY}    ${VERSION}
    ${EXPECTED_MESSAGE}    Route Test Execution For Review    ${route_testlab_data_Review}    ${TEST_CASE_NAME2}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${testlab_data}[Button2]
    Logout From VLMS Application

TC29_Verify Reviewer Able To Review Test Execution
    [Tags]    Regression
    [Documentation]    TC_13,14 Initiate Execution Task and Route Test Execution For Approval
    [Setup]    Start Recording    False    T13
    [Teardown]    Stop Recording    False    T13
    ${testlab_data_Review}    Read TestData From Excel    TC_25    TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    Design    Test lab
    Select Entity In Design Manager    ${DM_ENTITY}    ${VERSION}
    ${EXPECTED_MESSAGE}    Review Test Execution SF   ${testlab_data_Review}     ${TEST_CASE_NAME2}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${testlab_data_Review}[ButtonOption]
    Logout From VLMS Application

TC30_Verify User Able To Route Test Execution For Approval
    [Tags]    Regression
    [Documentation]    Route Test Execution For Approval
    [Setup]    Start Recording    False    T13
    [Teardown]    Stop Recording    False    T13
    ${testlab_data}    Read TestData From Excel    TC_16    TestLab
    ${route_testlab_data2_approval}    Read TestData From Excel    TC_26    TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Testlab And Click Execution    ${DM_ENTITY}    ${VERSION}
    ${EXP_MESSAGE}    Route the defect closed Test Execution For Approval    ${route_testlab_data2_approval}    ${TEST_CASE_NAME2}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXP_MESSAGE}    ${route_testlab_data2_approval}[ButtonOption]
    Logout From VLMS Application

TC31_Verify Approver Is Able To Approve Test Execution
    [Tags]    Regression
    [Documentation]    TC_15 Approve Test Execution and Verify Success Message
    [Setup]    Start Recording    False    T15
    [Teardown]    Stop Recording    False    T15
    ${approve_testlab_data2}    Read TestData From Excel    TC_27    TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${approve_testlab_data2}[Module]    ${approve_testlab_data2}[TabOption]
    ${EXPECTED_MESSAGE}    Approve Test Execution    ${approve_testlab_data2}    ${DM_ENTITY}    ${VERSION}    ${EXECUTION_TASK_ID}    ${TEST_CASE_NAME2}    ${approve_testlab_data2}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${approve_testlab_data2}[ButtonOption]
    Logout From VLMS Application
    
TC32_Verify User Is Able To Create Actual Task
    [Tags]    PF9TC16Create Actual Task
    [Documentation]    TC_16 Create Actual Task and Verify Success Message
    [Setup]    Start Recording    False    T16
    [Teardown]    Stop Recording    False    T16
    ${actual_task_data}    Read TestData From Excel    TC_16    ReleasePlan
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Task Screen    ${DM_ENTITY}    ${VERSION}    ${RELEASE_PLAN_ID}
    Create Actual Task    ${actual_task_data}    ${FEATURE_REQ_ID}
    Verify Confirmation Popup    ${actual_task_data}[ExpectedMessage]    ${actual_task_data}[ButtonOption]
    Run Keyword And Continue On Failure    Navigate Back From Manage Task Page
    Logout From VLMS Application

TC33_Verify User Able To View The Task Details in Analytics Tab
    [Tags]    Regression
    [Documentation]    TC_18 Approve Release Plan and Verify Success Message
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${approve_plan_data}    Read TestData From Excel    TC_18    ReleasePlan
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    Design    Analytics
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${DM_ENTITY}     ${VERSION}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Analytics Page    ${approve_plan_data}
    Logout From VLMS Application

TC34_Verify Whether User Able To Initiate The Release summary
    [Tags]    Regression
    [Documentation]    TC_18 Approve Release Plan and Verify Success Message
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${release_summary_data}    Read TestData From Excel    TC_01    ReleaseSummary_DM
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${release_summary_data}[Module]    ${release_summary_data}[TabOption]
    Select Entity In Design Manager    ${DM_ENTITY}     ${VERSION}
    Select Task Based On ID    ${RELEASE_PLAN_ID}
    Wait Until Element Is Clickable And Click    ${link.design.releasesummary.initiate}    10
    Verify Confirmation Popup    Release Summary has been initiated    btnMessageOk
    Logout From VLMS Application

TC35_Verify Whether User Able To Generate The Release summary
    [Tags]    Regression
    [Documentation]    TC_18 Approve Release Plan and Verify Success Message
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${release_summary_data}    Read TestData From Excel    TC_01    ReleaseSummary_DM
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${release_summary_data}[Module]    ${release_summary_data}[TabOption]
    Select Entity In Design Manager    ${DM_ENTITY}     ${VERSION}
    Select Task Based On Value    ${release_summary_data}[Value1]    ${release_summary_data}[Index]
    ${EXPECTED_MESSAGE}    Release Summary Form Update    ${release_summary_data}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${release_summary_data}[ButtonOption]
    Logout From VLMS Application

TC36_Verify Whether User Able to Download Release Summary
    [Tags]    Regression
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

TC37_Verify User Is Able To Route Manage Release Plan For Review
    [Tags]    Regression
    [Documentation]    TC_17 Route Release Plan For Approval and Verify Success Message
    [Setup]    Start Recording    False    T17
    [Teardown]    Stop Recording    False    T17
    ${route_release_plan_post_review}    Read TestData From Excel    TC_03    ReleasePlan
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Manage Release Page    ${DM_ENTITY}    ${VERSION}    ${RELEASE_PLAN_ID}
    ${EXPECTED_MESSAGE}    Route Release Plan For Approval    ${route_release_plan_post_review}    ${RELEASE_PLAN_ID}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${route_release_plan_post_review}[ButtonOption]
    Logout From VLMS Application

TC38_Verify Reviewer Is Able To Review Manage Release Plan
    [Tags]    Regression
    [Documentation]    TC_18 Approve Release Plan and Verify Success Message
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${review_release_plan_post}    Read TestData From Excel    TC_06    ReleasePlan
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Review Manage Release Page    ${DM_ENTITY}    ${VERSION}    ${RELEASE_PLAN_ID}
    ${EXPECTED_MESSAGE}    Review Release Plan    ${review_release_plan_post}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${review_release_plan_post}[ButtonOption]
    Logout From VLMS Application

TC39_Verify User Is Able To Route Manage Release Plan For Approval
    [Tags]    Regression
    [Documentation]    TC_17 Route Release Plan For Approval and Verify Success Message
    [Setup]    Start Recording    False    T17
    [Teardown]    Stop Recording    False    T17
    ${route_release_plan_post_approval}    Read TestData From Excel    TC_07    ReleasePlan
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Manage Release Page    ${DM_ENTITY}    ${VERSION}    ${RELEASE_PLAN_ID}
    ${EXPECTED_MESSAGE}    Route Release Plan For Approval    ${route_release_plan_post_approval}    ${RELEASE_PLAN_ID}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${route_release_plan_post_approval}[ButtonOption]
    Logout From VLMS Application

TC40_Verify Approver Is Able To Approve Manage Release Plan
    [Tags]    Regression
    [Documentation]    TC_18 Approve Release Plan and Verify Success Message
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${approval_release_plan_post}    Read TestData From Excel    TC_08    ReleasePlan
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Approve Manage Release Page    ${DM_ENTITY}    ${VERSION}    ${RELEASE_PLAN_ID}
    ${EXPECTED_MESSAGE}    Approve Release Plan    ${approval_release_plan_post}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${approval_release_plan_post}[ButtonOption]
    Logout From VLMS Application

TC41_Verify Whether User Able To View The Version Entity And Release Plan Details in Inventory
    [Tags]    Regression
    [Documentation]    Approve Release Plan and Verify Success Message
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${Inventory_Details}    Read TestData From Excel    TC_01    ReleaseSummary_DM
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Entity And Expand Tree View DM   ${Inventory_Details}[TreeView]    ${Inventory_Details}
    Navigate To Inventory Tab    ${Inventory_Details}
    Logout From VLMS Application

TC42_Verify Whether User Able To Create The Second Version
    [Tags]    Regression
    [Documentation]    Approve Release Plan and Verify Success Message
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${entity_version_data}    Read TestData From Excel    TC_12    Entity
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab    System    Create    Entity Version    Create Entity Version
    Create Entity Verion for Design Manager    ${entity_version_data}
    Log Actual And Expected Results    Entity Second Version has been updated    Entity Second Version should updated
    Logout From VLMS Application

TC43_Create FeatureRequest for Entity Second Version
    [Tags]    Regression
    [Documentation]    Create Feature Request And Verify Success Message
    [Setup]    Start Recording    False    T1
    [Teardown]    Stop Recording    False    T1
    ${feature_data1}    Read TestData From Excel    TC_05    FeatureRequest    
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Feature Request Page    ${DM_ENTITY}    ${VERSION}
    ${EXPECTED_MESSAGE}    Create Feature Request   ${feature_data1}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${feature_data1}[ButtonOption]
    Logout From VLMS Application

TC44_Verify Approver Is Able To Approve Feature Request for Entity Second Version
    [Tags]    Regression
    [Documentation]    Approve Feature Request And Verify Success Message
    [Setup]    Start Recording    False    T2
    [Teardown]    Stop Recording    False    T2
    ${feature_data_approve}    Read TestData From Excel    TC_06    FeatureRequest
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${feature_data_approve}[Module]    ${feature_data_approve}[TabOption]
    Approve Feature Request    ${DM_ENTITY}    ${VERSION}    ${feature_data_approve}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}    ${FEATURE_REQ_ID}
    Verify Confirmation Popup    ${feature_data_approve}[ExpectedMessage]    ${feature_data_approve}[ButtonOption]
    Logout From VLMS Application

TC45_Verify User Is Able To Update Story Point Assessment Details for Entity Second Version
    [Tags]    Regression
    [Documentation]    Update Story Point Assessment Details and Verify Success message
    [Setup]    Start Recording    False    T3
    [Teardown]    Stop Recording    False    T3
    ${UserStory}    Read TestData From Excel    TC_07    FeatureRequest
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Story Point Assessment Screen    ${DM_ENTITY}    ${VERSION}     ${FEATURE_REQ_ID}
    Edit/Update Story Point Assessment Details    ${UserStory}
    Verify Confirmation Popup    ${UserStory}[ExpectedMessage]    ${UserStory}[ButtonOption]
    Logout From VLMS Application

TC46_Create Release Plan for Entity Second Version
    [Tags]    Regression
    [Documentation]    Create Release Plan without adding additional deliverable
    ${release_plan_data}    Read TestData From Excel    TC_09    ReleasePlan
    Log    ${release_plan_data}
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Release Plan Page
    ${EXPECTED_MESSAGE}    Create Release Plan SP4    ${release_plan_data}    ${DM_ENTITY}    ${VERSION}     ${FEATURE_REQ_ID}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${release_plan_data}[ButtonOption]
    Logout From VLMS Application

TC47_Verify User Is Able To Upadte Effort Estimation for Entity Second Version
    [Tags]    Regression
    [Documentation]    Create Task and Verify Success message
    [Setup]    Start Recording    False    T5
    [Teardown]    Stop Recording    False    T5
    ${task_data}    Read TestData From Excel    TC_10    ReleasePlan
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Task Screen    ${DM_ENTITY}    ${VERSION}     ${RELEASE_PLAN_ID}
    Create Task    ${task_data}    ${FEATURE_REQ_ID}
    Verify Confirmation Popup    ${task_data}[ExpectedMessage]    ${task_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Navigate Back From Manage Task Page
    Logout From VLMS Application
    Log Actual And Expected Results    Task is Created    Task should be Created

TC48_Verify User Is Able To Create Sprint And Start Sprint for Entity Second Version
    [Tags]    Regression
    [Documentation]    Create Sprint and Start Sprint
    [Setup]    Start Recording    False    T6
    [Teardown]    Stop Recording    False    T6
    ${sprint_data}    Read TestData From Excel    TC_01    Sprint
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Sprint Page
    ${EXPECTED_MESSAGE}    Create Sprint    ${sprint_data}    ${DM_ENTITY}    ${VERSION}     ${FEATURE_REQ_ID}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${sprint_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXP_MESSAGE}    Start Sprint    ${SPRINT_ID}    ${sprint_data}
    Verify Confirmation Popup    ${EXP_MESSAGE}    ${sprint_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application
    
TC49_Verify User Is Able To Create Requirement Category And Lock FRS for Entity Second Version
    [Tags]    Regression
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
    Verify Confirmation Popup    FRS is Locked    btnPopOk
    Logout From VLMS Application

TC50_Verify User to perform the in Risk Assessment for Entity Second Version
    [Tags]    Regression
    [Documentation]    Perform the Risk Assessment
    [Setup]    Start Recording    False    T8
    [Teardown]    Stop Recording    False    T8
    ${RiskA_data}    Read TestData From Excel    TC_02    DM_Riskassessment
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${RiskA_data}[Module]    ${RiskA_data}[TabOption]
    Navigate To Critically Assessment In Risk Assessment Tab Design Manager And Select Task  ${RiskA_data}    ${DM_ENTITY}    ${VERSION}
    Perform riskmodelin CriticalityAssessment    ${RiskA_data}    ${FRS_ID}
    Navigate To Faiure Mode In Risk Assessment Tab Design Manager And Select Task    ${RiskA_data}    ${DM_ENTITY}    ${VERSION}
    Perform reqidin Failuremode    ${RiskA_data}
    Navigate To Risk Assessment In Risk Assessment Tab Design Manager And Select Task   ${RiskA_data}    ${DM_ENTITY}    ${VERSION}
    Perform riskmodelin Riskassessment    ${RiskA_data}
    Navigate To Action Plan In Risk Assessment Tab Design Manager And Select Task   ${RiskA_data}    ${DM_ENTITY}    ${VERSION}
    Perform Actionplan   ${RiskA_data}
    Navigate To Action Plan Item In Risk Assessment Tab Design Manager And Select Task    ${RiskA_data}    ${DM_ENTITY}    ${VERSION}
    Perform ActionPlanItems    ${RiskA_data} 
    Navigate To Module Tab In Design Manager    ${RiskA_data}[Module]    ${RiskA_data}[TabOption]    
    Navigate To Risk Control In Risk Assessment Tab Design Manager And Select Task    ${RiskA_data}    ${DM_ENTITY}    ${VERSION}
    Perform RiskControl DM    ${RiskA_data} 
    Logout From VLMS Application

TC51_Verify User Is Able To Route Requirement For Approval for Entity Second Version
    [Tags]    Regression
    [Documentation]    Route URS For Approval
    [Setup]    Start Recording    False    T9
    [Teardown]    Stop Recording    False    T9
    ${require_data}    Read TestData From Excel    TC_13   Requirements
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${require_data}[Module]    ${require_data}[TabOption]
    ${EXPECTED_MESSAGE}    Route Requirement For Approval SF    ${require_data}    ${DM_ENTITY}    ${VERSION}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${require_data}[ButtonOption]
    Logout From VLMS Application

TC52_Verify Approver Is Able To Approve Requirement for Entity Second Version
    [Tags]    Regression
    [Documentation]    Approve Requirement
    [Setup]    Start Recording    False    T10
    [Teardown]    Stop Recording    False    T10
    ${approve_data}    Read TestData From Excel    TC_14   Requirements
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${approve_data}[Module]    ${approve_data}[TabOption]
    ${EXPECTED_MESSAGE}    Approve Requirement SF    ${approve_data}    ${DM_ENTITY}    ${VERSION}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${approve_data}[ButtonOption]
    Logout From VLMS Application
    
TC53_Verify User Is Able To Create Test Case And Route Test Case For Approval for Entity Second Version
    [Tags]    Regression
    [Documentation]    Create Test Case1 and Verify Success Message
    [Setup]    Start Recording    False    T11
    [Teardown]    Stop Recording    False    T11
    ${testcase_data}    Read TestData From Excel    TC_19    TestCase
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Test Case Page    ${DM_ENTITY}    ${VERSION}    ${testcase_data}
    ${EXPECTED_MESSAGE}    Create Test Case    ${testcase_data}    ${FRS_ID}
    Verify Success Message    ${EXPECTED_MESSAGE}    ${testcase_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Details In Test Case Canvas Table    ${testcase_data}    ${TEST_CASE_NAME}
    ${EXPECTED_MESSAGE}    Route Test Case For Approval    ${testcase_data}    ${TEST_CASE_NAME}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${testcase_data}[ButtonOption]
    Logout From VLMS Application
    
TC54_Verify Approver Is Able To Approve Test Case for Entity Second Version
    [Tags]    Regression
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
    
TC55_Verify User Able To View Trace In Trace Matrix Tab for Entity Second Version
    [Tags]    Regression
    [Documentation]    To view trace in trace matrix tab
    [Setup]    Start Recording    False    T12
    [Teardown]    Stop Recording    False    T12
    ${trace_matrix}    Read TestData From Excel    TC_01    DM_TraceMatrix
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${trace_matrix}[Module]    ${trace_matrix}[TabOption]
    Select Entity In Design Manager    ${DM_ENTITY}    ${VERSION}
    View Trace Coverage    ${trace_matrix}    
    Logout From VLMS Application

TC56_Validate User Is Able To Initiate Execution for Task for Entity Second Version
    [Tags]    Regression
    [Documentation]    TC_13,14 Initiate Execution Task and Route Test Execution For Approval
    [Setup]    Start Recording    False    T13
    [Teardown]    Stop Recording    False    T13
    ${testlab_data2}    Read TestData From Excel    TC_24    TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Assign Execution Task Page    ${DM_ENTITY}    ${VERSION}
    ${EXPECTED_MESSAGE}    Initiate Execution Task for SP4    ${testlab_data2}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${testlab_data2}[ButtonOption]
    Logout From VLMS Application

TC57_Verify User Able to Route Test Execution For Approval for Entity Second Version
    [Tags]    Regression
    [Documentation]    Route Test Execution For Approval
    [Setup]    Start Recording    False    T13
    [Teardown]    Stop Recording    False    T13
    ${testlab_data}    Read TestData From Excel    TC_16    TestLab
    ${route_testlab_data2_approval}    Read TestData From Excel    TC_26    TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Testlab And Click Execution    ${DM_ENTITY}    ${VERSION}
    ${EXP_MESSAGE}    Route Test Execution For Approval    ${route_testlab_data2_approval}    ${EXECUTION_TASK_ID}    ${TEST_CASE_NAME}    ${route_testlab_data2_approval}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXP_MESSAGE}    ${route_testlab_data2_approval}[ButtonOption]
    Logout From VLMS Application

TC58_Verify Approver Is Able To Approve Test Execution for Entity Second Version
    [Tags]    Regression
    [Documentation]    TC_15 Approve Test Execution and Verify Success Message
    [Setup]    Start Recording    False    T15
    [Teardown]    Stop Recording    False    T15
    ${approve_testlab_data2}    Read TestData From Excel    TC_27    TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${approve_testlab_data2}[Module]    ${approve_testlab_data2}[TabOption]
    ${EXPECTED_MESSAGE}    Approve Test Execution    ${approve_testlab_data2}    ${DM_ENTITY}    ${VERSION}    ${EXECUTION_TASK_ID}    ${TEST_CASE_NAME}    ${TEST_CASE_NAME}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${approve_testlab_data2}[ButtonOption]
    Logout From VLMS Application

TC59_Verify User Is Able To Create Actual Task for Entity Second Version
    [Tags]    PF9TC16Create Actual Task
    [Documentation]    TC_16 Create Actual Task and Verify Success Message
    [Setup]    Start Recording    False    T16
    [Teardown]    Stop Recording    False    T16
    ${actual_task_data}    Read TestData From Excel    TC_16    ReleasePlan
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Task Screen    ${DM_ENTITY}    ${VERSION}    ${RELEASE_PLAN_ID}
    Create Actual Task    ${actual_task_data}    ${FEATURE_REQ_ID}
    Verify Confirmation Popup    ${actual_task_data}[ExpectedMessage]    ${actual_task_data}[ButtonOption]
    Run Keyword And Continue On Failure    Navigate Back From Manage Task Page
    Logout From VLMS Application
    
TC60_Verify Whether User Able To Initiate And Generate The Release summary For Entity Second Version
    [Tags]    Regression
    [Documentation]    TC_18 Approve Release Plan and Verify Success Message
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${release_summary_data}    Read TestData From Excel    TC_01    ReleaseSummary_DM
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${release_summary_data}[Module]    ${release_summary_data}[TabOption]
    Select Entity In Design Manager    ${DM_ENTITY}     ${VERSION}
    Select Task Based On ID    ${RELEASE_PLAN_ID}
    Wait Until Element Is Visible    ${link.design.releasesummary.initiate}
    Wait Until Element Is Clickable And Click    ${link.design.releasesummary.initiate}    3
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.notification_popup.ok}
    Click Element    ${button.notification_popup.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab In Design Manager    ${release_summary_data}[Module]    ${release_summary_data}[TabOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Select Entity In Design Manager    ${DM_ENTITY}     ${VERSION}
    Select Task Based On Value    ${release_summary_data}[Value1]    ${release_summary_data}[Index]
    Release Summary Form Update    ${release_summary_data}
    Logout From VLMS Application

TC61_Verify User Is Able To Route Release Plan For Approval For Entity Second Version
    [Tags]    Regression
    [Documentation]    TC_17 Route Release Plan For Approval and Verify Success Message
    [Setup]    Start Recording    False    T17
    [Teardown]    Stop Recording    False    T17
    ${route_release_plan_post_approval}    Read TestData From Excel    TC_11    ReleasePlan
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Manage Release Page    ${DM_ENTITY}    ${VERSION}    ${RELEASE_PLAN_ID}
    ${EXPECTED_MESSAGE}    Route Release Plan For Approval    ${route_release_plan_post_approval}    ${RELEASE_PLAN_ID}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${route_release_plan_post_approval}[ButtonOption]
    Logout From VLMS Application

TC62_Verify Approver Is Able To Approve Release Plan For Entity Second Version
    [Tags]    Regression
    [Documentation]    TC_18 Approve Release Plan and Verify Success Message
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${review_release_plan_post}    Read TestData From Excel    TC_11    ReleasePlan
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Approve Manage Release Page    ${DM_ENTITY}    ${VERSION}    ${RELEASE_PLAN_ID}
    ${EXPECTED_MESSAGE}    Approve Release Plan    ${review_release_plan_post}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${review_release_plan_post}[ButtonOption]
    Logout From VLMS Application
    
TC63_Verify Whether User Able To View The Version Entity and Release Plan Details in Inventory For Entity Second Version
    [Tags]    Regression
    [Documentation]    Approve Release Plan and Verify Success Message
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${Inventory_Details}    Read TestData From Excel    TC_01    ReleaseSummary_DM
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Entity And Expand Tree View DM   ${Inventory_Details}[TreeView]    ${Inventory_Details}
    Navigate To Inventory Tab    ${Inventory_Details}
    Logout From VLMS Application
