*** Settings ***
Documentation    This suite contains of admin regression testcases
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    False    PF3
Suite Teardown     Run Keywords    Close Browser    AND    Stop Recording    False    PF3
Test Tags    test:retry(1)    testcase    Regression    Admin_Test
Test Teardown     Run Keywords    Close Browser
Resource    ../Config/super.resource


*** Test Cases ***
Validate Multiple Role Types With User Creation
    [Documentation]    This Testcase is used to create a user with multiple role types
    ${Role_data1}    Read TestData From Excel    TC_01    Admin
    ${Role_data2}    Read TestData From Excel    TC_02    Admin
    ${Role_data3}    Read TestData From Excel    TC_03    Admin
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    User Creation with Different Role Types    ${Role_data1}    ${Role_data2}    ${Role_data3}

Verify super Admin User Able To Change The System Settings
    [Documentation]    This Testcase is used to create a user with multiple role types
    ${system_settings}    Read TestData From Excel    TC_03    Admin
    Login To VLMS Application    ${BASE_URL}    ${SUPERADMIN_USER}    ${SYSTEM_PASSWORD}
    System Settings Verification on Super Admin User    ${system_settings}
    Navigate To Module Tab    Administration    Administration    User    Select User to Edit
    Verify Object ID Was Present In Grid    ${SUPERADMIN_USER}    ${SUPERADMIN_USER}    Srchuser

To Verify System Able To Terminate The Enrollerd User
    [Documentation]    This Testcase is used to create a user with multiple role types
    ${Role_data1}    Read TestData From Excel    TC_01    Admin
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    User Account To Enrollment     ${Role_data1}    ${Role_data1}[DepartmentName]    ${Role_data1}[TitleName]
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    Terminate Enrolled User     ${Role_data1}    ${Termination_User}
    Logout From VLMS Application

To Verify Sytem Able to Account Lockout of the user
    [Documentation]    This Testcase is used to create a user with multiple role types
    ${Role_data1}    Read TestData From Excel    TC_01    Admin
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    User creation, enrollment and activation for Read only user    ${Role_data1}    ${SITE_NAME}    ${Role_data1}[DepartmentName]    ${Role_data1}[TitleName]
    Logout From VLMS Application
    Account Lockout of the user    ${Role_data1}    ${READONLY_USER}
    Close All Browsers
    Account Reactivation Request And Activate    ${Role_data1}    ${READONLY_USER}
    Logout From VLMS Application
    Password Request And Activate    ${Role_data1}    ${READONLY_USER}

 Create Site Regression
    [Documentation]    Creating Site
    ${site_data}    Read TestData From Excel    TC_04    Admin
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    Navigate To Module Tab    Config    Create    Site    Create Site    True
    Site Creation    ${site_data}    ${site_data}[SiteName_Reg]    ${site_data}[Siteprefix_Reg]
    ${OLD_SITE}    Set Variable    ${site_data}[SiteName_Reg]
    Set Global Variable     ${OLD_SITE}
    
Create Department Regression
    [Documentation]    Create A Department And Verify Success Message
    ${department_data}    Read TestData From Excel    TC_04    Admin
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    Navigate To Module Tab    Administration    Create    Department    Create Department    True
    Department Creation Regression    ${department_data}    ${OLD_SITE}    ${department_data}[Department_Reg]
    ${Dep_Reg}    Set Variable    ${department_data}[Department_Reg]
    Set Global Variable     ${DEP_REG}
    Close Browser

Create Job Title Regression
    [Documentation]    Create A Job Title
    ${title_data}    Read TestData From Excel    TC_04    Admin
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    Navigate To Module Tab    Administration    Create    Job Title    Create Job Title    True
    Job Title Creation    ${title_data}    ${OLD_SITE}    ${title_data}[JobTitle_Reg]
    ${Job_tittle_Reg}    Set Variable    ${title_data}[JobTitle_Reg]
    Set Global Variable     ${Job_tittle_Reg}
    Close Browser

To Verify System Able To Set Cross Site Profile And User Profile Access
    [Documentation]    This Testcase is used to set cross site profile and provide access
    ${CrossSite}    Read TestData From Excel    TC_04    Admin
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    User creation, enrollment and activation for Read only user     ${CrossSite}       ${OLD_SITE}    ${DEP_REG}    ${Job_tittle_Reg}
    Logout From VLMS Application
    ${USERID}    Set Variable    ${READONLY_USER}
    Set Suite Variable    ${USERID}
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    Navigate To Module Tab    Config    Create    Site    Create Site    True
    Site Creation    ${CrossSite}    ${CrossSite}[SiteName_Reg]    ${CrossSite}[Siteprefix_Reg] 
    ${NEW_SITE}    Set Variable    ${CrossSite}[SiteName_Reg]
    Set Suite Variable     ${NEW_SITE}
    Create Read-Only Role     ${CrossSite}    ${NEW_SITE}
    ${NEW_ROLENAME}    Set Variable    ${Readonly_RoleName}
    Set Suite Variable     ${NEW_ROLENAME} 
    Access Cross-Site Profile With Single User    ${CrossSite}    ${NEW_SITE}    ${OLD_SITE}    ${OLD_ROLENAME}    ${NEW_ROLENAME}
    Primary Site Setup For User    ${NEW_SITE}    ${USERID}    ${USER_PASSWORD}    ${NEW_SITE}
    Logout From VLMS Application
    Revoke Cross Site Functionality   ${CrossSite}    ${NEW_SITE}    ${OLD_SITE}    ${OLD_ROLENAME}    ${NEW_ROLENAME}
    Logout From VLMS Application

To Verify System Able To Deactivate And Activate The User
    [Documentation]    This Testcase is used to Able To deactivate and activate the user
    ${CrossSite}    Read TestData From Excel    TC_01    Admin
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    Activate And Deactivate User    ${CrossSite}    ${UserID}    ${USER_PASSWORD}
    Logout From VLMS Application

To verify User profile Audit Trail And Role profile Audit Trail
    [Documentation]    This Testcase is used to Able To deactivate and activate the user
    ${user_data}    Read TestData From Excel    TC_01    Admin
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    User Profile Audit Trail    ${user_data}    ${OLD_SITE}   ${OLD_ROLENAME}    ${USERID}
    Logout From VLMS Application

To Verify User To Edit Department,Role And Title
    [Documentation]    This Testcase is used to Able To deactivate and activate the user
    ${Admin_data}    Read TestData From Excel    TC_05    Admin
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    Department Creation With Edit     ${Admin_data}    ${SITE_NAME}
    Role Creation With Edit     ${Admin_data}
    Job Title Creation With Edit    ${Admin_data}
    Logout From VLMS Application

To verify data based on Access Control in Inventory And Vault
    [Documentation]    This Testcase is used to verify data based on Access Control in Inventory And Vault
    ${Admin_data}    Read TestData From Excel    TC_01    Admin
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    Access control settings    ${Admin_data}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}    ${OLD_SITE}   ${OLD_ROLENAME}
    Logout From VLMS Application 
    Admin Access Control Settings     ${Admin_data}    ${UserID}    ${USER_PASSWORD}    ${OLD_SITE}
    Logout From VLMS Application
