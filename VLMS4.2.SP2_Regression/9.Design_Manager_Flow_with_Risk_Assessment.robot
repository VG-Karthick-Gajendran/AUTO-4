*** Settings ***
Documentation    This suite contains test cases of processflow 9
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    False    PF9
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    False    PF9
Resource          ../Config/super.resource
Test Tags    test:retry(1)    testcase    Sanity    Regression
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***
Validate Entity Creation
    [Tags]    PF9TC0.1
    [Documentation]    TC_08,09 Create The Entity
    ${entity_data}    Read TestData From Excel    TC_08    Entity
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab    ${entity_data}[Module]    ${entity_data}[Function]    ${entity_data}[Item]    ${entity_data}[PageName]
    Create Entity for Design Manager    ${entity_data}    ${USER}    ${USER_PASSWORD}
    Verify Created Framework Pop Up Message    ${entity_data}[ButtonOption]   ${entity_data}[PopUpMessage]    ${entity_data}[CreatedItem]    ${entity_data}
    Logout From VLMS Application

Validate User Is Able To Create Feature Request
    [Tags]    PF9TC1
    [Documentation]    TC_01 Create Feature Request And Verify Success Message
    [Setup]    Start Recording    False    T1
    [Teardown]    Stop Recording    False    T1
    ${feature_data}    Read TestData From Excel    TC_01    FeatureRequest    
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Feature Request Page    ${DM_ENTITY}    ${VERSION}
    ${EXPECTED_MESSAGE}    Create Feature Request    ${feature_data}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${feature_data}[ButtonOption]
    Logout From VLMS Application
    # Log Actual And Expected Results    ${feature_data}[ActualResult]    ${feature_data}[ExpectedResult]
    Log Actual And Expected Results    Feature Request is Created    Feature Request should be Created

Validate Approver Is Able To Approve Feature Request
    [Tags]    PF9TC2
    [Documentation]    TC_02 Approve Feature Request And Verify Success Message
    [Setup]    Start Recording    False    T2
    [Teardown]    Stop Recording    False    T2
    ${feature_data}    Read TestData From Excel    TC_02    FeatureRequest
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${feature_data}[Module]    ${feature_data}[TabOption]
    Approve Feature Request    ${DM_ENTITY}    ${VERSION}    ${feature_data}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}    ${FEATURE_REQ_ID}
    Verify Confirmation Popup    ${feature_data}[ExpectedMessage]    ${feature_data}[ButtonOption]
    Logout From VLMS Application
    # Log Actual And Expected Results    ${feature_data}[ActualResult]    ${feature_data}[ExpectedResult]
    Log Actual And Expected Results    Feature Request is Approved    Feature Request should be Approved

Validate User Is Able To Update Story Point Assessment Details
    [Tags]    PF9TC3
    [Documentation]    TC_03 Update Story Point Assessment Details and Verify Success message
    [Setup]    Start Recording    False    T3
    [Teardown]    Stop Recording    False    T3
    ${feature_data}    Read TestData From Excel    TC_03    FeatureRequest
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Story Point Assessment Screen    ${DM_ENTITY}    ${VERSION}    ${FEATURE_REQ_ID}
    Edit/Update Story Point Assessment Details    ${feature_data}
    Verify Confirmation Popup    ${feature_data}[ExpectedMessage]    ${feature_data}[ButtonOption]
    Logout From VLMS Application
    # Log Actual And Expected Results    ${feature_data}[ActualResult]    ${feature_data}[ExpectedResult]
    Log Actual And Expected Results    Story Point Assessment Details are Updated    Story Point Assessment Details should be Updated

Validate User Is Able To Create Release Plan
    [Tags]    PF9TC4
    [Documentation]    TC_04 Create Release Plan and Verify Success message
    [Setup]    Start Recording    False    T4
    [Teardown]    Stop Recording    False    T4
    ${release_plan_data}    Read TestData From Excel    TC_04    ReleasePlan
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Release Plan Page
    ${EXPECTED_MESSAGE}    Create Release Plan    ${release_plan_data}    ${DM_ENTITY}    ${VERSION}    ${FEATURE_REQ_ID}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${release_plan_data}[ButtonOption]
    Logout From VLMS Application
    # Log Actual And Expected Results    ${release_plan_data}[ActualResult]    ${release_plan_data}[ExpectedResult]
    Log Actual And Expected Results    Release Plan is Created    Release Plan should be Created

Validate User Is Able To Create Task
    [Tags]    PF9TC5
    [Documentation]    TC_05 Create Task and Verify Success message
    [Setup]    Start Recording    False    T5
    [Teardown]    Stop Recording    False    T5
    ${task_data}    Read TestData From Excel    TC_05    ReleasePlan
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Task Screen    ${DM_ENTITY}    ${VERSION}    ${RELEASE_PLAN_ID}
    Create Task    ${task_data}    ${FEATURE_REQ_ID}
    Verify Confirmation Popup    ${task_data}[ExpectedMessage]    ${task_data}[ButtonOption]
    Run Keyword And Continue On Failure    Navigate Back From Manage Task Page
    Logout From VLMS Application
    # Log Actual And Expected Results    ${task_data}[ActualResult]    ${task_data}[ExpectedResult]
    Log Actual And Expected Results    Task is Created    Task should be Created

Validate User Is Able To Create Sprint And Start Sprint
    [Tags]    PF9TC6
    [Documentation]    TC_06 Create Sprint and Start Sprint
    [Setup]    Start Recording    False    T6
    [Teardown]    Stop Recording    False    T6
    ${sprint_data}    Read TestData From Excel    TC_06    Sprint
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Sprint Page
    ${EXPECTED_MESSAGE}    Create Sprint    ${sprint_data}    ${DM_ENTITY}    ${VERSION}    ${FEATURE_REQ_ID}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${sprint_data}[ButtonOption]
    ${EXP_MESSAGE}    Start Sprint    ${SPRINT_ID}    ${sprint_data}
    Verify Confirmation Popup    ${EXP_MESSAGE}    ${sprint_data}[ButtonOption]
    Logout From VLMS Application
    # Log Actual And Expected Results    ${require_data}[ActualResult]    ${require_data}[ExpectedResult]
    Log Actual And Expected Results    Sprint is Created and Started    Sprint should be Created and Started

Validate User Is Able To Create Requirement Category And Lock FRS
    [Tags]    PF9TC7
    [Documentation]    TC_07 Create Requirement Category And Lock FRS
    [Setup]    Start Recording    False    T7
    [Teardown]    Stop Recording    False    T7
    ${require_data}    Read TestData From Excel    TC_07    Requirements 
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Requirement Category Screen    ${DM_ENTITY}    ${VERSION}    ${require_data}
    ${EXP_MESSAGE}    Create Requirement Category    ${require_data}
    Verify Confirmation Popup    ${EXP_MESSAGE}    ${require_data}[ButtonOption]
    ${EXPECTED_MESSAGE}    Lock FRS    ${require_data}    ${FEATURE_REQ_ID}
    Verify Success Message    ${EXPECTED_MESSAGE}    ${require_data}[ButtonOption1]
    Logout From VLMS Application
    # Log Actual And Expected Results    ${require_data}[ActualResult]    ${require_data}[ExpectedResult]
    Log Actual And Expected Results    Requirement Category is Created and FRS is Locked    Requirement Category should be Created and FRS should be Locked

Validate User Is Able To Create Risk Assessment
    [Tags]    PF9TC8
    [Documentation]    TC_08 Create Risk Assessment
    [Setup]    Start Recording    False    T8
    [Teardown]    Stop Recording    False    T8
    ${risk_data}    Read TestData From Excel    TC_08    Requirements
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Conduct Risk Assessment Page    ${DM_ENTITY}    ${VERSION}    ${risk_data}
    Create Risk Assessment In Design Manager    ${risk_data}    ${FRS_ID}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${risk_data}[ExpectedMessage]    ${risk_data}[ButtonOption]
    Logout From VLMS Application
    # Log Actual And Expected Results    ${require_data}[ActualResult]    ${require_data}[ExpectedResult]
    Log Actual And Expected Results    Risk Assessment is Created    Risk Assessment should be Created

Validate User Is Able To Route Requirement For Approval
    [Tags]    PF9TC9
    [Documentation]    TC_09 Route Requirement For Approval
    [Setup]    Start Recording    False    T9
    [Teardown]    Stop Recording    False    T9
    ${require_data}    Read TestData From Excel    TC_09    Requirements
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${require_data}[Module]    ${require_data}[TabOption]
    ${EXPECTED_MESSAGE}    Route Requirement For Approval/Approve Requirement    ${require_data}    ${DM_ENTITY}    ${VERSION}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${require_data}[ButtonOption]
    Logout From VLMS Application
    # Log Actual And Expected Results    ${require_data}[ActualResult]    ${require_data}[ExpectedResult]
    Log Actual And Expected Results    Requirement is Routed For Approval    Requirement should be Routed For Approval

Validate Approver Is Able To Approve Requirement
    [Tags]    PF9TC10
    [Documentation]    TC_10 Approve Requirement and Verify Success Message
    [Setup]    Start Recording    False    T10
    [Teardown]    Stop Recording    False    T10
    ${approve_data}    Read TestData From Excel    TC_10    Requirements
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${approve_data}[Module]    ${approve_data}[TabOption]
    ${EXPECTED_MESSAGE}    Route Requirement For Approval/Approve Requirement    ${approve_data}    ${DM_ENTITY}    ${VERSION}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${approve_data}[ButtonOption]
    # Log Actual And Expected Results    ${approve_data}[ActualResult]    ${approve_data}[ExpectedResult]
    Log Actual And Expected Results    Requirement is Approved    Requirement should be Approved

Validate User Is Able To Create Test Case And Route Test Case For Approval
    [Tags]    PF9TC11
    [Documentation]    TC_11 Create Test Case and Verify Success Message
    [Setup]    Start Recording    False    T11
    [Teardown]    Stop Recording    False    T11
    ${testcase_data}    Read TestData From Excel    TC_11    TestCase
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Create Test Case Page    ${DM_ENTITY}    ${VERSION}    ${testcase_data}
    ${EXPECTED_MESSAGE}    Create Test Case    ${testcase_data}    ${FRS_ID}
    Verify Success Message    ${EXPECTED_MESSAGE}    ${testcase_data}[ButtonOption]
    Enter Details In Test Case Canvas Table    ${testcase_data}    ${TEST_CASE_NAME}
    ${EXPECTED_MESSAGE}    Route Test Case For Approval    ${testcase_data}    ${TEST_CASE_NAME}    ${TEST_CASE_NAME}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${testcase_data}[ButtonOption]
    Logout From VLMS Application
    # Log Actual And Expected Results    ${testcase_data}[ActualResult]    ${testcase_data}[ExpectedResult]
    Log Actual And Expected Results    Test Case is Created And Test Case is Routed For Approval    Test Case should be Created And Test Case should be Routed For Approval

Validate Approver Is Able To Approve Test Case
    [Tags]    PF9TC12
    [Documentation]    TC_12 Approve Test Case and Verify Success Message
    [Setup]    Start Recording    False    T12
    [Teardown]    Stop Recording    False    T12
    ${approve_test_data}    Read TestData From Excel    TC_12    TestCase
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${approve_test_data}[Module]    ${approve_test_data}[TabOption]
    ${EXPECTED_MESSAGE}    Approve Test Case    ${approve_test_data}    ${DM_ENTITY}    ${VERSION}    ${TEST_CASE_NAME}    ${TEST_CASE_NAME}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${approve_test_data}[ButtonOption]
    Logout From VLMS Application
    # Log Actual And Expected Results    ${approve_test_data}[ActualResult]    ${approve_test_data}[ExpectedResult]
    Log Actual And Expected Results    Test Case is Approved    Test Case should be Approved

Validate User Is Able To Initiate Execution Task And Route Test Execution For Approval
    [Tags]    PF9TC13
    [Documentation]    TC_13,14 Initiate Execution Task and Route Test Execution For Approval
    [Setup]    Start Recording    False    T13
    [Teardown]    Stop Recording    False    T13
    ${testlab_data}    Read TestData From Excel    TC_13    TestLab
    ${route_testlab_data}    Read TestData From Excel    TC_14    TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Assign Execution Task Page    ${DM_ENTITY}    ${VERSION}
    ${EXPECTED_MESSAGE}    Initiate Execution Task    ${testlab_data}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${testlab_data}[ButtonOption]
    ${EXP_MESSAGE}    Route Test Execution For Approval    ${route_testlab_data}    ${EXECUTION_TASK_ID}    ${TEST_CASE_NAME}    ${TEST_CASE_NAME}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXP_MESSAGE}    ${route_testlab_data}[ButtonOption]
    Logout From VLMS Application
    # Log Actual And Expected Results    ${route_testlab_data}[ActualResult]    ${route_testlab_data}[ExpectedResult]
    Log Actual And Expected Results    Test Execution is Initiated And Test Execution is Routed For Approval    Test Execution should be Initiated And Test Execution should be Routed For Approval

Validate Approver Is Able To Approve Test Execution
    [Tags]    PF9TC15
    [Documentation]    TC_15 Approve Test Execution and Verify Success Message
    [Setup]    Start Recording    False    T15
    [Teardown]    Stop Recording    False    T15
    ${approve_testlab_data}    Read TestData From Excel    TC_15    TestLab
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Module Tab In Design Manager    ${approve_testlab_data}[Module]    ${approve_testlab_data}[TabOption]
    ${EXPECTED_MESSAGE}    Approve Test Execution    ${approve_testlab_data}    ${DM_ENTITY}    ${VERSION}    ${EXECUTION_TASK_ID}    ${TEST_CASE_NAME}    ${TEST_CASE_NAME}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${approve_testlab_data}[ButtonOption]
    Logout From VLMS Application
    # Log Actual And Expected Results    ${approve_testlab_data}[ActualResult]    ${approve_testlab_data}[ExpectedResult]
    Log Actual And Expected Results    Test Execution is Approved    Test Execution should be Approved

Validate User Is Able To Create Actual Task
    [Tags]    PF9TC16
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
    # Log Actual And Expected Results    ${actual_task_data}[ActualResult]    ${actual_task_data}[ExpectedResult]
    Log Actual And Expected Results    Actual Task is Created    Actual Task should be Created

Validate User Is Able To Route Release Plan For Approval
    [Tags]    PF9TC17
    [Documentation]    TC_17 Route Release Plan For Approval and Verify Success Message
    [Setup]    Start Recording    False    T17
    [Teardown]    Stop Recording    False    T17
    ${release_plan_data}    Read TestData From Excel    TC_17    ReleasePlan
    Login To VLMS Application    ${BASE_URL}    ${DM_USER}    ${DM_USER_PASSWORD}
    Navigate To Manage Release Page    ${DM_ENTITY}    ${VERSION}    ${RELEASE_PLAN_ID}
    ${EXPECTED_MESSAGE}    Route Release Plan For Approval    ${release_plan_data}    ${RELEASE_PLAN_ID}    ${DM_USER}    ${DM_USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${release_plan_data}[ButtonOption]
    Logout From VLMS Application
    # Log Actual And Expected Results    ${release_plan_data}[ActualResult]    ${release_plan_data}[ExpectedResult]
    Log Actual And Expected Results    Release Plan is routed for Approval    Release Plan should be routed for Approval

Validate Approver Is Able To Approve Release Plan
    [Tags]    PF9TC18
    [Documentation]    TC_18 Approve Release Plan and Verify Success Message
    [Setup]    Start Recording    False    T18
    [Teardown]    Stop Recording    False    T18
    ${approve_plan_data}    Read TestData From Excel    TC_18    ReleasePlan
    Login To VLMS Application    ${BASE_URL}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Navigate To Approve Manage Release Page    ${DM_ENTITY}    ${VERSION}    ${RELEASE_PLAN_ID}
    ${EXPECTED_MESSAGE}    Approve Release Plan    ${approve_plan_data}    ${DM_APPROVER}    ${DM_APPROVER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${approve_plan_data}[ButtonOption]
    Logout From VLMS Application
    # Log Actual And Expected Results    ${approve_plan_data}[ActualResult]    ${approve_plan_data}[ExpectedResult]
    Log Actual And Expected Results    Release Plan is Approved    Release Plan should be Approved
