*** Settings ***
Documentation     This suite contains test cases of Excution Manager for Regression
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    True    EXE_Reg
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    True    EXE_Reg
Test Tags         test:retry(1)    Regression    Execution_test
Resource          ../Config/super.resource
Test Teardown     Run Keywords    Close Browser

*** Test Cases ***
Verify User Is Able To Split The Task with Decision As More Information Required
    [Documentation]    Splitting The Execution Task And Take Decision oF More Information Required
    [Tags]    Regression
    ${record}    Set Variable    False
    Start Recording    ${record}    T1
    ${exception_data}    Read TestData From Excel    TC_02    Split execution
    # Log    ${exception_data}
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Split Execution Task Submission    ${exception_data}    
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${SPLIT_USER2}    ${SPLIT_PASSWSORD_USER2}
    Verify Predecessor Alert For Split Execution Task    ${exception_data}    ${EXECUTION_ID}
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${SPLIT_USER1}    ${SPLIT_PASSWSORD_USER1}
    Execute And Verify Electronic Execution with Split user1    ${exception_data}
    Navigate To Returned Deviations Page    ${DEVIATION_NO2}
    Enter Details In Returned Deviations Page    ${exception_data}    ${DEVIATION_NO2}
    Verify And Submit Electronic Signature    ${SPLIT_USER1}    ${SPLIT_PASSWSORD_USER1}    ${exception_data}    ${exception_data}[Activity]
    Verify Confirmation Popup    ${MORE_INFORMATION_REQUIRED_MESSAGE}    btnMessageOk
    Navigate To Exception Assessment Page    ${DEVIATION_NO2}
    Submit Assess Exception With No Impact/Approval    ${exception_data}    No Impact / Approval
    Naviagte To Electronic Execution And Select Split/Execution Task    ${EXECUTION_ID} 
    Navigate To Page Title Tab    Task Details
    Click Button In VLMS    Submit
    Verify Confirmation message    ${SPLIT_USER1}    ${SPLIT_PASSWSORD_USER1}    OQ-1 execution ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been saved
    Logout From VLMS Application

 Verify User Is Able To Take Decision As Re-Execute And Approve The Exception
    [Documentation]  Able to Take Re-Execute Decision and Approve Exception
    [Tags]    Regression
    ${record}    Set Variable    False
    Start Recording    ${record}    T16
    ${exception_data}    Read TestData From Excel    TC_02    Split execution
    Login To VLMS Application    ${BASE_URL}    ${SPLIT_USER2}    ${SPLIT_PASSWSORD_USER2}
    Naviagte To Electronic Execution And Select Split/Execution Task    ${EXECUTION_ID} 
    Execute And Verify Electronic Execution    ${SPLIT_USER2}    ${SPLIT_PASSWSORD_USER2}    ${exception_data}
    Navigate To Exception Assessment Page    ${DEVIATION_NO}
    Enter Assess Exception with Approval    Re-Execute    2
    Submit Electronic Sign And Verify Notification Message    ${SPLIT_USER2}    ${SPLIT_PASSWSORD_USER2}    ${RE_EXECUTE_EXCEPTION_MESSAGE}
    Navigate To Returned Deviations Page    ${DEVIATION_NO}
    Navigate To Re-Execute Electronic Exception Page
    Enter Details For Electronic Re-Execution    ${exception_data}    
    Submit Electronic Sign And Verify Notification Message    ${SPLIT_USER2}    ${SPLIT_PASSWSORD_USER2}    ${RE_EXECUTED_SUCCESS_MESSAGE}
    Navigate To Exception Assessment Page    ${DEVIATION_NO}
    Submit Assess Exception    ${exception_data}
    Submit Electronic Sign And Verify Notification Message    ${SPLIT_USER2}    ${SPLIT_PASSWSORD_USER2}   ${RE_EXECUTE_APPROVAL_MESSAGE}
    Logout From VLMS Application
    Approve Exception As Approver   ${exception_data}
    Login To VLMS Application    ${BASE_URL}    ${SPLIT_USER2}    ${SPLIT_PASSWSORD_USER2}
    Naviagte To Electronic Execution And Select Split/Execution Task    ${EXECUTION_ID}
    Submit Execution task with split execution    ${exception_data}
    Logout From VLMS Application

Verify User Is Able To Approve The Split Execution Task
    [Documentation]    Approving The Execution Task
    [Tags]    Regression 
    ${execution_data}    Read TestData From Excel    TC_02    Split execution 
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Route The Execution To Approval    ${execution_data}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXECUTION_SUCCESS_MESSAGE}
    Logout From VLMS Application
    Close Browser
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve Execution Page    ${EXECUTION_ID}
    Approve Execution    ${execution_data}
    Submit Electronic Sign And Verify Notification Message    ${APPROVER}   ${APPROVER_PASSWORD}    ${EXECUTION_APPROVAL_MESSAGE}
    Logout From VLMS Application

Validate User Is Able To Suspend And Re-Initiate The Exception
    [Documentation]     Validate user able take execption without failures completed
    [Tags]    Regression
    ${exception_data}    Read TestData From Excel    TC_03    Execution Reg
    Log    ${exception_data}
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Initiate And Assign Execution    ${exception_data}
    Navigate To Exception Screen And Taking Decision As Susupended    ${exception_data}
    Navigate To Suspended Exception Assessment Page    ${EXECUTION_ID}
    Enter Details In Re-Initiate Task    ${exception_data}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${RE-INITIATE SUCESS MESSAGE}
    Navigate To Exception Assessment Page    ${DEVIATION_NO}
    Exception Decision Verifications    ${exception_data}
    Enter Assess Exception With Decisions    ${exception_data}    ${exception_data}[Decision1]
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${NO_IMPACT_EXCEPTION_MESSAGE}
    Logout From VLMS Application
 
Validate User Is Able To Take Change Control Execption Decision With Valid Data
    [Documentation]  User able to take Change control decision and verification
    [Tags]    Regression
    ${exception_data}    Read TestData From Excel    TC_03    Execution Reg
    Log    ${exception_data}
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Initiate And Assign Execution    ${exception_data}
    Navigate To Electronic Execution screen
    Enter Task Details And Navigate To Electronic Execution    ${exception_data}
    Execute And Verify Electronic Execution    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${exception_data}
    Navigate To Exception Assessment Page    ${DEVIATION_NO}
    Enter Assess Exception With Decisions More Info And Re-Execute   More Information Required
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${ASSESS_EXCEPTION_MESSAGE}
    Navigate To Returned Deviations Page    ${DEVIATION_NO}
    Enter Details In Returned Deviations Page    ${exception_data}    ${DEVIATION_NO}   
    Verify And Submit Electronic Signature    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${exception_data}    ${exception_data}[Activity]
    Verify Confirmation Popup    ${MORE_INFORMATION_REQUIRED_MESSAGE}    btnMessageOk
    Navigate To Exception Assessment Page    ${DEVIATION_NO}
    To verify Change Control Exception And Taking Decisions    ${exception_data}    ${exception_data}[Change Control]
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${CHANGE_CONTROL_EXCEPTION_MESSAGE}
    Navigate To Exception Assessment Page    ${DEVIATION_NO}
    Enter Assess Exception With Decisions    ${exception_data}    ${exception_data}[Defer Exception]
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${DEFER_EXCEPTION_MESSAGE}
    Logout From VLMS Application

Validate User Is Able To Take Tranfer Deviation Execption And Verifcation
    [Documentation]    Validate user able take Tranfer deviation execption and verifcation
    [Tags]    Regression    
    ${exception_data}    Read TestData From Excel    TC_03    Execution Reg
    Log    ${exception_data}
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Initiate And Assign Execution    ${exception_data}
    Navigate To Module Tab    Execution    Execute    Electronic    Select Document to Execute
    Enter Task Details And Navigate To Exception screen    ${exception_data}
    Navigate To Initiate Exception Screen With Deliverable   ${exception_data}    ${USER}    ${USER_PASSWORD}
    Navigate To Exception Assessment Page    ${DEVIATION_NO}
    To verify Transfer Exception And Taking Decisions    ${exception_data}    ${exception_data}[Transfer Exception]
    Submit Electronic Sign And Verify Notification Message    ${USER}    ${USER_PASSWORD}    ${TRANFER_EXCEPTION_MESSAGE}
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}   ${TRANSFER_USER}    ${TRANSFER_USER_PASSWORD}
    Search Task Under My Task List    ${DEVIATION_NO}
    Click Document Id From My Task    ${DEVIATION_NO}
    Navigate To Accepct Transfer Exception And Edit,Terminate The Active Tranfer Exeception    ${exception_data}
    Logout From VLMS Application

Validate User Is Able To Assign And Edit Dry Run Execution Task
    [Documentation]    Assign dry run execution task and verifcation
    [Tags]    Regression
    ${exception_data}    Read TestData From Excel    TC_03    Execution Reg
    Log    ${exception_data}
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Assign Dry Run Execution Task    ${exception_data}
    Verify Confirmation Popup    ${DRY_RUN_SUCCESS_MESSAGE}    ${exception_data}[ButtonOption]
    Navigate to Dry Run Execution And Verify Summary Report    ${exception_data}
    Navigate To Module Tab    Execution    Edit    Dry Run    Select Dry Run Task To Edit
    Editing Dry Run Execution Task    ${exception_data}
    Submit Dry Run Execution Task    ${exception_data}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${DRY_RUN_SUCCESS_MESSAGE}
    Dry Run Report Verification In Report Manager    ${exception_data}
    Logout From VLMS Application

Validate User Is Able To Approve The Execution Task Without Completing The All Execution Rows
    [Documentation]     Validate user able take execption without failures
    [Tags]    Regression
    ${exception_data}    Read TestData From Excel    TC_04    Execution Reg
    Log    ${exception_data}
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Initiate And Assign Execution    ${exception_data}
    Navigate To Electronic Execution screen
    Enter Task Details And Route To Approve The Execution    ${exception_data}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${APPROVAL_EXECUTION_MESSAGE}
    Navigate To Approve Execution Page    ${EXECUTION_ID} 
    Approve Execution    ${exception_data}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXECUTION_APPROVAL_MESSAGE}
    Naviagate To Vault Manager And Document Selection    ${exception_data}    
    Logout From VLMS Application

Validate User Can Assign Execution Task to Another User
    [Documentation]     Validate user able take execption without failures
    [Tags]    Regression
    ${exception_data}    Read TestData From Excel    TC_04    Execution Reg
    Log    ${exception_data}
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Initiate And Assign Execution    ${exception_data}
    Navigate To Module Tab    Execution    Execute    Electronic    Select Document to Execute
    Enter Task Details And Navigate To Exception screen    ${exception_data}
    Navigate To Initiate Exception Screen   ${exception_data}
    Enter Details In Initiate Deviations with User/Group    ${exception_data}
    Logout From VLMS Application 

Validate User Can Upload Attachment to Audit Trail
    [Documentation]    Upload Attachments to Audit Trail in Execution Task
    [Tags]    Regression
    ${exception_data}    Read TestData From Excel    TC_01    Execution Reg 
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Initiate And Assign Execution    ${exception_data}
    Navigate To Electronic Execution screen
    Enter Task Details And Navigate To Electronic Execution    ${exception_data}
    Navigate To Page Title Tab    Task Details
    Upload Attachments in Audit Trail    ${exception_data}
    Click Top Menu Icons    Home
    Logout From VLMS Application

Validate User Can Reject The Execution Task As Approver
    [Documentation]    Upload Attachments to Audit Trail in Execution Task
    [Tags]    Regression
    ${exception_data}    Read TestData From Excel    TC_01    Execution Reg
    ${execution_data}    Read TestData From Excel    TC_21    Execution  
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Initiate And Assign Execution    ${exception_data}
    Navigate To Electronic Execution screen
    Enter Task Details And Navigate To Electronic Execution    ${exception_data}
    Execute And Verify Electronic Execution without Exception    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${execution_data}
    Route The Execution To Review/Approve    ${execution_data}
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}   ${APPROVER_PASSWORD}
    Navigate To Approve Execution Page    ${EXECUTION_ID}
    Approve Execution With Approval/Reject    ${execution_data}    ${execution_data}[ExpectedMessage]    ${execution_data}[PageTitle]
    Verify Confirmation Popup    ${EXECUTION_APPROVAL_MESSAGE}    btnMessageOk
    Logout From VLMS Application

Validate User Able To edit,deactivate,reactivate and terminate the Execution Task
    [Documentation]    Upload Attachments to Audit Trail in Execution Task
    [Tags]    Regression 
    ${execution_data}    Read TestData From Excel    TC_21    Execution
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Initiate Execution Page         
    Edit Reviewer User In Workflow    ${execution_data}  ${EXECUTION_ID}
    User Can Deactivate, Activate, and Terminate Execution Task    ${execution_data}  ${EXECUTION_ID}
    Navigate To Entity And Expand Tree View    ${execution_data}[TreeView]    ${execution_data}[Entity]
    Verify Document Status In Inventory    ${EXECUTION_ID}    ${execution_data}[Terminated_Status]
    Audit Trail Report Verification In Report Manager     ${execution_data}  ${EXECUTION_ID}
    Logout From VLMS Application

Validate User Is Able TO Take Manual Execution
    [Documentation]  User able to take Change control decision and verification
    [Tags]    Regression
    ${exception_data}    Read TestData From Excel    TC_06    Execution Reg
    Log    ${exception_data}
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Initiate Execution Page
    Enter Initiate Execution Details with first Document Number    ${exception_data}
    Verify Confirmation Popup    ${INITIATE_EXECUTION_SUCCESS_MSG}    btnMessageOk
    Enter Assign Execution Task Details    ${exception_data}    ${AUTHOR}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${ASSIGN_EXECUTION_SUCCESS_MSG}
    Navigate To Module Tab    Execution    Execute    Manual    Select Document to Execute
    Verify Object ID Was Present In Grid    ${EXECUTION_ID}    ${EXECUTION_ID}    Search
    Logout From VLMS Application
