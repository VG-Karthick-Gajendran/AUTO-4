*** Settings ***
Documentation     This assessment resource file has all the assessment keywords
Resource          ../../Config/super.resource


*** Keywords ***
# robocop: disable=unnecessary-string-conversion

Navigate To Create Role Screen
    Navigate To Module Tab    Administration    Create    Role    Create Role    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Create Multiple Role Type
  [Documentation]     This keyword used to create role
  [Arguments]    ${Role_data}    ${SITE_NAME}
    Navigate To Create Role Screen
    IF    'Role Type' in ${Role_data}    Select Value From Dropdown    select2-ddlRoleType-container    ${Role_data}[Role Type]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SiteName' in ${Role_data}
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    select2-ddlSite-container    ${SHORT_WAIT}
        IF    '${status}' == 'True'
            Select Value From Dropdown    select2-ddlSite-container    ${SITE_NAME}
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.rolename.field}    ${MEDIUM_WAIT}    textbox is not visible after ${MEDIUM_WAIT} Seconds    
    IF    'Role Name' in ${Role_data}    Input Text    ${textbox.rolename.field}    ${Role_data}[Role Name]
    IF    'Description' in ${Role_data}    Input Text    ${textbox.Role.Description.field}    ${Role_data}[Description]
    IF    'Button' in ${Role_data}    Select Submit/Reset Button    ${Role_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${Role_data}[Role Name] Role has been created    btnMessageOk
    ${ROLE_NAME}    Set Variable    ${Role_data}[Role Name]
    Set Suite Variable    ${ROLE_NAME}    
    Access control settings    ${Role_data}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}    ${SITE_NAME}    ${ROLE_NAME} 
    Provide access to role profile settings    ${Role_data}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}    ${SITE_NAME}    ${ROLE_NAME}

Create Super Admin Role Type
  [Documentation]     This keyword used to create role
  [Arguments]    ${Role_data}
    Navigate To Create Role Screen
    IF    'Role Type' in ${Role_data}    Select Value From Dropdown    select2-ddlRoleType-container    ${Role_data}[Role Type]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SiteName' in ${Role_data}
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    select2-ddlSite-container    ${SHORT_WAIT}
        IF    '${status}' == 'True'
            Select Value From Dropdown    select2-ddlSite-container    ${SITE_NAME}
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.rolename.field}    ${MEDIUM_WAIT}    textbox is not visible after ${MEDIUM_WAIT} Seconds    
    IF    'Role Name' in ${Role_data}    Input Text    ${textbox.rolename.field}    ${Role_data}[Role Name]
    IF    'Description' in ${Role_data}    Input Text    ${textbox.Role.Description.field}    ${Role_data}[Description]
    IF    'Button' in ${Role_data}    Select Submit/Reset Button    ${Role_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${Role_data}[Role Name] Role has been created    btnMessageOk     

Create Read-Only Role
    [Documentation]    This Keyword is used to create a role and give access control to across all the module
    [Arguments]    ${Role_data}    ${sitename}
    Navigate To Create Role Screen
    Create Multiple Role Type    ${Role_data}    ${sitename}
    ${Readonly_RoleName}    Set Variable    ${Role_data}[Role Name]
    Set Suite Variable    ${Readonly_RoleName}

Create Site Admin Role
    [Documentation]    This Keyword is used to create a role and give access control to across all the module
    [Arguments]    ${Role_data}
    Navigate To Create Role Screen
    Create Multiple Role Type    ${Role_data}    ${SITE_NAME}
    ${SITEADMIN_ROLENAME}    Set Variable    ${Role_data}[Role Name]
    Set Suite Variable    ${SITEADMIN_ROLENAME}

Create Super Admin Role
    [Documentation]    This Keyword is used to create a role and give access control to across all the module
    [Arguments]    ${Role_data}
    Navigate To Create Role Screen
    Create Super Admin Role Type    ${Role_data}
    ${SUPERADMIN_ROLENAME}    Set Variable    ${Role_data}[Role Name]
    Set Suite Variable    ${SUPERADMIN_ROLENAME}            

User Creation 
    [Documentation]    This keyword is used to create a user
    [Arguments]    ${User_Data}
    Navigate To Module Tab    Administration    Create    User    Create User
    Creation_User    ${User_Data}
    SignUp_User    ${User_Data}
    ActivateUser    ${User_Data}    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    FirstLogin    ${User_Data}

Creation_User1
    [Documentation]    This keyword is used to specify the user information
    [Arguments]    ${dict_data}    ${RoleName}    ${SITENAME}    ${department}    ${job_tittle}
    Navigate To Module Tab    Administration    Create    User    Create User
    ${TemporaryPassword}    Set Variable    ${dict_data}[TemporaryPassword]
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Create User
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Create User is not visible ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ddlSite    ${SHORT_WAIT}
    IF    '${status}' == 'True'
        Select Value From Dropdown    ddlSite    ${SITENAME}
    END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlRole    ${RoleName}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlDepartment    ${department}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    drTitle    ${job_tittle}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FirstName' in ${dict_data}    Enter Text In Mandatory Fields    FirstName    ${dict_data}[FirstName]
    IF    'LastName' in ${dict_data}    Enter Text In Mandatory Fields    LastName    ${dict_data}[LastName]
    IF    'UserID' in ${dict_data}    Enter Text In Mandatory Fields    UserName    ${dict_data}[UserID]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EMailID' in ${dict_data}    Enter Text In Mandatory Fields    Email    ${dict_data}[EMailID]
            Enter Text In Mandatory Fields    REEmail    ${dict_data}[EMailID]
    IF    'TemporaryPassword' in ${dict_data}    Enter Text In Mandatory Fields    Pwd    ${TemporaryPassword}
            Enter Text In Mandatory Fields    RPwd    ${TemporaryPassword}
    Select Submit/Reset Button    Update
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup     ${dict_data}[FirstName] ${dict_data}[LastName] User Account has been created    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application
    ${UserID}    Set Variable    ${dict_data}[UserID]
    Set Suite Variable    ${UserID}

Creation_SuperAdmin_User
    [Documentation]    This keyword is used to specify the user information
    [Arguments]    ${dict_data}    ${RoleName}
    Navigate To Module Tab    Administration    Create    User    Create User
    ${TemporaryPassword}    Set Variable    ${dict_data}[TemporaryPassword]
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Create User
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Create User is not visible ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ddlSite    ${SHORT_WAIT}
    IF    '${status}' == 'True'
        Select Value From Dropdown    ddlSite    ${SITE_NAME}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Create_user_for_Super_Admin_role' in ${dict_data}    Select Value For Radio Button    rbtnYes    ${dict_data}[Create_user_for_Super_Admin_role]   
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlRole    ${RoleName}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FirstName' in ${dict_data}    Enter Text In Mandatory Fields    FirstName    ${dict_data}[FirstName]
    IF    'LastName' in ${dict_data}    Enter Text In Mandatory Fields    LastName    ${dict_data}[LastName]
    IF    'UserID' in ${dict_data}    Enter Text In Mandatory Fields    UserName    ${dict_data}[UserID]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EMailID' in ${dict_data}    Enter Text In Mandatory Fields    Email    ${dict_data}[EMailID]
            Enter Text In Mandatory Fields    REEmail    ${dict_data}[EMailID]
    IF    'TemporaryPassword' in ${dict_data}    Enter Text In Mandatory Fields    Pwd    ${TemporaryPassword}
            Enter Text In Mandatory Fields    RPwd    ${TemporaryPassword}
    Select Submit/Reset Button    Update
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup     ${dict_data}[FirstName] ${dict_data}[LastName] User Account has been created    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application
    ${UserID}    Set Variable    ${dict_data}[UserID]
    Set Suite Variable    ${UserID}     

SignUp_User
    [Arguments]    ${User_Data}
    ${split_users}    Split String    ${GROUP_USERS}    ,
    ${split_users_password}    Split String    ${GROUP_USERS_PASSWORD}    ,
    ${count}    Get Length    ${User_Data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${dict_data}    Set Variable    ${User_Data}[${key}]
        ${Password}    Set Variable    ${split_users_password}[${key}]
        ${UserID}    Set Variable    ${split_users}[${key}]
        ${TemporaryPassword}    Set Variable    ${dict_data}[TemporaryPassword]
        ${FirstName}    Set Variable    ${split_users}[${key}]
        ${LastName}    Set Variable    ${dict_data}[LastName]
        Wait Until Element Is Visible    ${label.admin.signup.user}
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${label.admin.signup.user}
        IF    '${status}' == 'False'    Javascript Click    ${label.admin.signup.user}
        Wait Until Element Clickable    //input[@id="txtUserName"]
        Input Text    //input[@id="txtUserName"]    ${UserID}
        Wait Until Element Clickable    //*[@id='txtPassword']
        Input Text    //*[@id='txtPassword']    ${TemporaryPassword}
        Press Keys    None    TAB
        Wait Until Element Clickable    //input[@value="Submit"]
        ${status}    Run Keyword And Return Status    Click Element In VLMS    //input[@value="Submit"]
        IF    '${status}' == 'False'    Javascript Click    //input[@value="Submit"]
        Enter Text In Mandatory Fields    Password    ${Password}
        Enter Text In Mandatory Fields    REPassword    ${Password}
        Enter Text In Mandatory Fields    Offlinepwd    ${Password}
        Enter Text In Mandatory Fields    ROfflinepwd    ${Password}
        Wait Until Element Clickable    //input[@value="Submit"]
        ${status}    Run Keyword And Return Status    Click Element In VLMS    //input[@value="Submit"]
        IF    '${status}' == 'False'    Javascript Click    //input[@value="Submit"]
        Verify Confirmation Popup    ${FirstName} ${LastName} User Account has been enrolled    val1_btnMessageOk
        Wait Until Time    3
    END

SignUp Single User
    [Arguments]    ${dict_data}     ${UserID}
    Wait Until Element Is Visible    ${label.admin.signup.user}
    Click Element In VLMS    ${label.admin.signup.user}
    Wait Until Element Clickable    //input[@id="txtUserName"]
    Input Text    //input[@id="txtUserName"]    ${UserID}
    Wait Until Element Clickable    //*[@id='txtPassword']
    Input Text    //*[@id='txtPassword']    ${dict_data}[TemporaryPassword]
    Press Keys    None    TAB
    Wait Until Time    2
    Wait Until Element Clickable    //input[@value="Submit"]
    Click Element In VLMS    //input[@value="Submit"]
    Enter Text In Mandatory Fields    Password    ${dict_data}[Password]
    Enter Text In Mandatory Fields    REPassword    ${dict_data}[Password]
    Enter Text In Mandatory Fields    Offlinepwd    ${dict_data}[Password]
    Enter Text In Mandatory Fields    ROfflinepwd    ${dict_data}[Password]
    Wait Until Element Clickable    //input[@value="Submit"]
    Click Element In VLMS    //input[@value="Submit"]
    Verify Confirmation Popup    ${UserID}User Account has been enrolled    val1_btnMessageOk   

Activate Single User
    [Arguments]    ${User_Data}    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD} 
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Module Tab    Administration    Create    User    Create User
    Click Element In VLMS    ${label.admin.activateuser}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${Search_Task}    Enter Text In Mandatory Fields    AdsUser    ${UserID}
    Click Element In VLMS    ${button.admin.search.activateuser}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    //input[@id="grvADS_ctl02_chkselect"]
    Wait Until Time    3
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    AdsSubmit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    User Account has been activated    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

First Login For Created User
    [Arguments]    ${User_Data}
    Enter Text In Mandatory Fields    UserName    ${UserID}
    Enter Text In Mandatory Fields    Password    ${User_Data}[Password]
    Wait Until Time    5
    Click Element In VLMS    ${dropdown.timezone}
    ${dropdown.timezone.newvalue}    Update Dynamic Value    ${dropdown.timezone.value}    (UTC+05:30) Chennai, Kolkata, Mumbai, New Delhi
    Click Element In VLMS    ${dropdown.timezone.newvalue}
    Wait Until Element Clickable    //input[@value="Login"]
    Click Element In VLMS    //input[@value="Login"]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${alert_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.Reporting.manager.alert}    ${SHORT_WAIT}    Expire password alert is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${alert_status}'=='True'    
        Click Button In VLMS    Ok
        Select Frame    ${iframe.framecontent}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Clickable    ${checkbox.reporting.manager.click}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Javascript Click    ${checkbox.reporting.manager.click}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Scroll To Element    ${button.roleprofile.submit}
        Wait Until Element Clickable    ${button.roleprofile.submit}
        Click Button    ${button.roleprofile.submit}
        Handle Electronic Sign    ${UserID}    ${User_Data}[Password]    Submit
        Wait Until Element Is Visible    //input[@id="btnMessageOk"]    ${MEDIUM_WAIT}    Alert button is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    //input[@id="btnMessageOk"]
    END

User Creation With First Login
    [Arguments]    ${user_data}    ${Rolename}    ${OLD_SITE}    ${department}    ${job_tittle}
    Creation_User1    ${user_data}    ${Rolename}    ${OLD_SITE}    ${department}    ${job_tittle}
    SignUp Single User   ${user_data}    ${UserID}    
    Activate Single User    ${User_Data}    ${BASE_URL}     ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    First Login For Created User     ${user_data}

Super Admin User Creation With First Login
    [Arguments]    ${user_data}    ${Rolename}
    Creation_SuperAdmin_User    ${user_data}    ${Rolename}
    SignUp Single User   ${user_data}    ${UserID}    
    Activate User for Super Admin    ${User_Data}    ${BASE_URL}     ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    First Login For Created User     ${user_data}
    ${SUPERADMIN_USER}    Set Variable    ${user_data}[UserID]
    Set Suite Variable    ${SUPERADMIN_USER}    

User creation, enrollment and activation for Read only user
    [Arguments]    ${user_data}    ${oldsite}    ${department}    ${job_tittle}   
    [Documentation]    This keyword is used to create a user creation with read-only role
    Login To VLMS Application   ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    Create Read-Only Role    ${user_data}     ${oldsite}
    User Creation With First Login    ${user_data}    ${Readonly_RoleName}    ${oldsite}    ${department}    ${job_tittle}
    ${READONLY_USER}    Set Variable    ${user_data}[UserID]
    Set Suite Variable    ${READONLY_USER}
    ${OLD_ROLENAME}    Set Variable    ${Readonly_RoleName} 
    Set Suite Variable    ${OLD_ROLENAME}

User creation, enrollment and activation for Site Admin user
    [Arguments]    ${user_data}     ${SITENAME}    ${department}    ${job_tittle}   
    [Documentation]    This keyword is used to create a user creation with site admin role
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    Create Site Admin Role    ${user_data}
    User Creation With First Login    ${user_data}    ${SITEADMIN_ROLENAME}     ${SITENAME}    ${department}    ${job_tittle}

User creation, enrollment and activation for Super Admin user
    [Arguments]    ${user_data}   
    [Documentation]    This keyword is used to create a user creation with super admin role
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    Create Super Admin Role    ${user_data}
    Super Admin User Creation With First Login    ${user_data}    ${SUPERADMIN_ROLENAME}

Activate User for Super Admin
    [Arguments]    ${User_Data}    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD} 
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Module Tab    Administration    Create    User    Create User
    Click Element In VLMS    ${label.admin.activateuser}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Activate_Super_Admin_Request' in ${User_Data}    Select Value For Radio Button    rbtnYes    ${User_Data}[Activate_Super_Admin_Request]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${Search_Task}    Enter Text In Mandatory Fields    AdsUser    ${UserID}
    Click Element In VLMS    ${button.admin.search.activateuser}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    //input[@id="grvADS_ctl02_chkselect"]
    Wait Until Time    3
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    AdsSubmit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    User Account has been activated    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

User Creation with Different Role Types  
    [Documentation]    This keyword is used to create different role types with user
    [Arguments]    ${Role_data1}     ${Role_data2}    ${Role_data3} 
    ${Roles_splitted}    Split String    ${Role_data1}[RoleTypes]    ,
    ${count}    Get Length    ${Roles_splitted}
    FOR    ${key}    IN RANGE    ${count}
        ${Role}    Set Variable    ${Roles_splitted}[${key}]
        IF    '${Role}'=='Read-Only'
            User creation, enrollment and activation for Read only user    ${Role_data1}    ${SITE_NAME}    ${Role_data1}[DepartmentName]    ${Role_data1}[TitleName]    
        END
        IF    '${Role}'=='Site Admin'
            User creation, enrollment and activation for Site Admin user    ${Role_data2}    ${SITE_NAME}    ${Role_data1}[DepartmentName]    ${Role_data1}[TitleName] 
        END
        IF    '${Role}'=='Super Admin'
            User creation, enrollment and activation for Super Admin user    ${Role_data3} 
        END
        Logout From VLMS Application
    END

System Settings Verification on Super Admin User
    [Arguments]    ${system_settings}
    Navigate To Module Tab    Config    Configure   System Settings    System Settings
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${click.system.settings.value}    Update Dynamic Values    ${radiobutton.system.settings.value}    ${system_settings}[systemsettings_text]    ${system_settings}[systemsettings_value]
    Wait Until Element Is Visible     ${click.system.settings.value}    ${MEDIUM_WAIT}
    Scroll Till Element Is Visible    ${click.system.settings.value}
    Javascript Click    ${click.system.settings.value}
    Scroll To Element    ${button.universal.submit}
    Enter Text In Mandatory Fields    Comments    ${system_settings}[systemsettings_comments]
    Click Element In VLMS    ${button.universal.submit}
    Handle Electronic Sign    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}    Submit
    ${Status}    Run Keyword And Return Status    Page Should Contain Element    ${label.notification_popup.message}    ${MEDIUM_WAIT}
    IF    '${Status}'=='True'
        Verify Confirmation Popup    System configuration has been updated    btnMessageOk
    ELSE
        Verify Alert Popup    No changes done in Current System Settings    val1_btnErrorAlertPopok
    END

User Account To Enrollment  
    [Arguments]    ${user_data}    ${department}    ${job_tittle}
    [Documentation]    This keyword is used create a user and terminate
    Create Read-Only Role    ${user_data}     ${SITE_NAME}   
    ${Rolename}    Set Variable    ${Readonly_RoleName}
    Creation_User1    ${user_data}    ${Rolename}    ${SITE_NAME}    ${department}    ${job_tittle}
    SignUp Single User   ${user_data}    ${UserID}
    ${Termination_User}    Set Variable    ${UserID}
    Set Test Variable    ${Termination_User}
   
Terminate Enrolled User
    [Arguments]    ${user_data}    ${UserID}
    [Documentation]    This keyword is used terminate the user
    Navigate To Module Tab    Administration    Create    User    Create User
    Click Element In VLMS    ${label.admin.activateuser}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    AdsUser    ${UserID}
    Click Element In VLMS    ${button.admin.search.activateuser}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${checkbox.account.reactivation.request}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${checkbox.account.reactivation.request}
    Wait Until Time    3
    Enter Text In Mandatory Fields    ActComments    User Termination
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    AdsSubmit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${UserID} manager User Account has been terminated    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Account Lockout of the user
    [Arguments]    ${user_data}    ${UserID}
    [Documentation]    This keyword is used lock the create user
    Launch Web Application    ${BROWSER_NAME}    ${BASE_URL}
    ${splitted_passwords}    Split String    ${user_data}[InvalidPasswords]    ,
    ${count}    Get Length     ${splitted_passwords}
    FOR    ${key}    IN RANGE    ${count}
        ${password}    Set Variable    ${splitted_passwords}[${key}]
        Wait Until Element Is Visible    ${textbox.login.username}    ${MEDIUM_WAIT}
        Input Text    ${textbox.login.username}    ${UserID}
        Input Text    ${textbox.login.password}    ${password}
        ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
        Javascript Click    ${button.newsubmit/reset}
        ${invaliduserid_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.invalid.userid.password.text}    ${SHORT_WAIT}    invalid userid alert is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    '${invaliduserid_status}'=='True'    Click Element In VLMS    ${button.invalid.userid.alert}
        ${Account_lockout_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.account.lockout.alert.text}    ${SHORT_WAIT}   Accout lockout alert is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    '${Account_lockout_status}'=='True'     Click Element In VLMS    ${button.invalid.userid.alert}
        ${alert_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.home.expire_password_alert}    ${SHORT_WAIT}    Expire password alert is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    '${alert_status}'=='True'    Click Button In VLMS    Ok
        Clear Text Field     ${textbox.login.username}
        IF    '${Account_lockout_status}'=='True'
            Exit For Loop
        END
    END

Account Reactivation Request And Activate
    [Arguments]    ${user_data}    ${UserID}
    [Documentation]    This keyword is used to reactivate the lockout user
    Launch Web Application    ${BROWSER_NAME}    ${BASE_URL}
    Wait Until Element Is Visible    ${label.login.contact.admin}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.login.contact.admin}
    Wait Until Element Is Visible    ${textbox.login.username}    ${MEDIUM_WAIT}
    Input Text    ${textbox.login.username}    ${UserID}
    ${New.label.message.to.admin.subject}    Update Dynamic Values    ${label.message.to.admin.subject}    drSubject    ${user_data}[Account_re-activation_request]
    Wait Until Time    1
    Click Element In VLMS     ${New.label.message.to.admin.subject} 
    Enter Text In Mandatory Fields    Message    ${user_data}[Account_re-activation_request] 
    Wait Until Element Is Visible    ${textbox.login.username}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.universal.submit}
    Verify Confirmation Popup    Message to administrator has been sent    val1_btnMessageOk
    Click Button In VLMS    Back 
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD} 
    Navigate To Module Tab    Administration    Administration    Request From User    Request From User
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${label.admin.request.user.selection}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${button.universal.activate}
    Verify Confirmation Popup    ${UserID} User Account has been activated    btnMessageOk

Password Request And Activate
    [Arguments]    ${user_data}    ${UserID}
    [Documentation]    This keyword is used to reactivate the lockout user
    Launch Web Application    ${BROWSER_NAME}    ${BASE_URL}
    Wait Until Element Is Visible    ${label.login.contact.admin}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.login.contact.admin}
    Wait Until Element Is Visible    ${textbox.login.username}    ${MEDIUM_WAIT}
    Input Text    ${textbox.login.username}    ${UserID}
    ${New.label.message.to.admin.subject}    Update Dynamic Values    ${label.message.to.admin.subject}    drSubject    ${user_data}[Login_password_reset_request]
    Click Element In VLMS    //select[@id="drSubject"]
    Wait Until Time    2
    Click Element In VLMS     ${New.label.message.to.admin.subject}  
    Enter Text In Mandatory Fields    Message    ${user_data}[Login_password_reset_request] 
    Wait Until Element Is Visible    ${textbox.login.username}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.universal.submit}
    Verify Confirmation Popup    Message to administrator has been sent    val1_btnMessageOk
    Click Button In VLMS    Back 
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD} 
    Navigate To Module Tab    Administration    Administration    Request From User    Request From User
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${New.label.requested.user.meassge}    Update Dynamic Value    ${label.requested.user.meassge}    ${UserID}
    Wait Until Element Is Visible    ${New.label.requested.user.meassge}    ${MEDIUM_WAIT}
    Click Element In VLMS     ${New.label.requested.user.meassge}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Pwd    ${user_data}[Temporary_Password]
    Enter Text In Mandatory Fields    RPwd    ${user_data}[Temporary_Password]
    Click Button In VLMS    Submit
    Verify Confirmation Popup    Password for ${UserID} User Account has been reset    btnMessageOk
    Logout From VLMS Application
    Login To VLMS Application With Reset Password    ${BASE_URL}    ${UserID}    ${user_data}[Temporary_Password]    ${user_data}    ${UserID}
    Logout From VLMS Application
    Verify System Should Not Login With Old Password    ${user_data}    ${UserID}    ${user_data}[Temporary_Password]
    ${USER}    Set Variable     ${UserID}
    Set Suite Variable    ${USER}

Verify System Should Not Login With Old Password
    [Arguments]    ${user_data}    ${UserID}    ${password}
    [Documentation]    This keyword is used to reactivate the lockout user
    Launch Web Application    ${BROWSER_NAME}    ${BASE_URL}
    Input Text    ${textbox.login.username}    ${UserID}
    Input Text    ${textbox.login.password}   ${password}
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    Javascript Click    ${button.newsubmit/reset}
     ${invaliduserid_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.invalid.userid.password.text}    ${SHORT_WAIT}    invalid userid alert is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${invaliduserid_status}'=='True' 
        Element Should Be Visible    ${button.invalid.userid.alert}   
        Click Element In VLMS    ${button.invalid.userid.alert}
    END

Site Creation
    [Arguments]    ${trace_data}    ${site_name}    ${site_prefix}
    [Documentation]    This Keyword is used to creat Site on System Manager
    Wait Until Element Is Visible    ${textbox.config.create.sitename}    ${MEDIUM_WAIT}
    Input Text    ${textbox.config.create.sitename}    ${site_name}
    Input Text    ${textbox.config.create.siteprefix}     ${site_prefix}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${site_name} Site has been created.    btnMessageOk   

Access Cross-Site Profile With Single User
    [Arguments]    ${CrossSite}    ${NewSite}    ${OLDSITE_NAME}    ${OLD_ROLENAME}    ${NEW_ROLENAME}    
    Navigate To Module Tab    Administration    Create    Cross-Site Profile    Cross-Site Profile
    Select Value From Dropdown    select2-ddlFromSite-container    ${OLDSITE_NAME}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    select2-ddlFromRole-container    ${OLD_ROLENAME}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${checkbox.newselectallusers.crosssiteprofile}    Update Dynamic Value    ${checkbox.selectallusers.crosssiteprofile}    ${USERID}
    Wait Until Element Is Visible     ${checkbox.newselectallusers.crosssiteprofile}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${checkbox.newselectallusers.crosssiteprofile}
    wait until time    1
    Select Submit/Reset Button    Update
    Wait Until Element Is Visible    ${table.crosssiteprofile.selectedusers}
    Select Value From Dropdown    select2-ddlToSite-container    ${NewSite}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    select2-ddlRoleG-container    ${NEW_ROLENAME}  
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    Cross site access
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Cross-Site Profile has been set    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Primary Site Setup For User
    [Arguments]    ${primarySite}    ${User}    ${User_password}    ${site}
    ${count}    Get Length    ${primarySite}
    Login To VLMS Application    ${BASE_URL}    ${User}    ${User_password}
    Click Element In VLMS    ${label.home.profile}
    Wait Until Progressbar    ${MEDIUM_WAIT}
    Wait Until Element Is Visible    ${dropdown.profile.viewprofile}    ${SHORT_WAIT}
    Click Element In VLMS    ${dropdown.profile.viewprofile}
    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.framecontent}
    ${label.module.tab.content.newpage}    Update Dynamic Value    ${label.module.tab.content.page}    Change Profile
    Wait Until Element Is Visible    ${label.module.tab.content.newpage}    ${MEDIUM_WAIT}
    Select Value From Dropdown    select2-ddlSite-container    ${site}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll Till Element Is Visible    ${button.roleprofile.submit}
    Wait Until Element Is Clickable And Click    ${button.roleprofile.submit}    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${User}    ${User_password}    Submit
    Verify Confirmation Popup    Profile has been Changed    btnMessageOk

Access control settings
    [Documentation]    This keyword provide Access to the created Role
    [Arguments]    ${Role_data}    ${userid}    ${USER_PASSWORD}    ${sitename}    ${rolename}
    Navigate To Module Tab    Administration    Administration    Access Control    Access Control Settings
    Select Value From Dropdown    select2-ddlRoleSite-container    ${sitename}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    select2-ddlRoleName-container    ${rolename}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${checkbox.site.selection.Access.control}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Checkbox Should Not Be Selected    ${checkbox.site.selection.Access.control}
    IF    '${status}'=='False'
        Click Element In VLMS    ${checkbox.site.selection.Access.control}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Input Text   ${textbox.admin.access control.comments}     Access has been set
    Wait Until Element Clickable    ${button.univeral.submit.button.VLMS}
    Click Button    ${button.univeral.submit.button.VLMS}
    Handle Electronic Sign_Prerequisite    ${userid}    ${USER_PASSWORD}    Submit
    Verify Confirmation Popup    Access Control for ${rolename} Role has been set    btnMessageOk

Provide access to role profile settings
    [Documentation]    This keyword will provide access to Role Profile
    [Arguments]    ${Role_data}    ${user}    ${userpassword}    ${SITE_NAME}    ${ROLE_NAME}
    Navigate To access RoleProfile
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Role Profile
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Role Profile access page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF     'SiteName' in ${Role_data}    
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    select2-ddlSite-container    ${SHORT_WAIT}
        IF    '${status}' == 'True'
            Select Value From Dropdown    select2-ddlSite-container    ${SITE_NAME}
        END
    END
    Wait Until Element Is Visible    //span[@id="select2-ddlRName-container"]    ${MEDIUM_WAIT}     Role Profile access page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'Role Name' in ${Role_data}    Select Value From Dropdown    select2-ddlRName-container    ${ROLE_NAME}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'No Access' in ${Role_data}    Check Checkboxes of No Access in role profile    ${Role_data}[No Access]
    IF    'View Access' in ${Role_data}    Check Checkboxes of View Access in role profile    ${Role_data}[View Access]
    IF    'Full Access' in ${Role_data}    Check Checkboxes of Full Access in role profile    ${Role_data}[Full Access]
    IF    'Override User Profile?' in ${Role_data}    Select Value For Radio Button    Override    ${Role_data}[Override User Profile?]
    IF    'Comments' in ${Role_data}    Enter Text In Mandatory Fields    Comments    ${Role_data}[Comments]
    Click Button    ${button.roleprofile.submit}
    Handle Electronic Sign_Prerequisite    ${user}    ${userpassword}    Submit
    IF    'Override User Profile?' in ${Role_data} == 'rbtnOverrideUserYes'    Verify Confirmation Popup    Are you sure want to override all User Profile    btnOverrideAlertOk
    Verify Confirmation Popup    Role Profile has been Updated    btnMessageOk

Department Creation Regression
    [Arguments]    ${content_type_data}    ${SiteName}    ${department}
    [Documentation]    This is to enter the details to create the department
        Wait Until Element Is Visible    //span[@id="lblCreateDepartment"]    ${SHORT_WAIT}
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    select2-ddlSite-container    ${SHORT_WAIT}
        IF    '${status}' == 'True'
            Select Value From Dropdown    select2-ddlSite-container    ${SiteName}
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Text In Mandatory Fields    boxDepartmentName     ${department}
        Javascript Click   ${button.department.create.submit}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        Verify Confirmation Popup    ${department} Department has been created    btnMessageOk

Department Creation Keyword1
    [Arguments]    ${department_data}    ${SiteName}
    [Documentation]    This is to enter the details to create the department
    Wait Until Element Is Visible    //span[@id="lblCreateDepartment"]    ${SHORT_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    select2-ddlSite-container    ${SHORT_WAIT}
    IF    '${status}' == 'True'
        Select Value From Dropdown    select2-ddlSite-container    ${SiteName}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    boxDepartmentName     ${department_data}[Department_Reg]
    Javascript Click   ${button.department.create.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Verify Confirmation Popup    ${department_data}[Department_Reg] Department has been created    btnMessageOk
    ${departmentname}    Set Variable    ${department_data}[Department_Reg]
    Set Suite Variable    ${departmentname}    

Job Title Creation
    [Arguments]    ${title_data}    ${SiteName}    ${tittle_name}
    [Documentation]    This is to enter the details to create the Job Title
    Wait Until Element Is Visible    //span[@id="lblCreateTitle"]    ${SHORT_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    select2-ddlSite-container    ${SHORT_WAIT}
    IF    '${status}' == 'True'
        Select Value From Dropdown    select2-ddlSite-container    ${SiteName}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    boxTitleName     ${tittle_name}
    Javascript Click   ${button.department.create.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Verify Confirmation Popup    ${tittle_name} Job Title has been created    btnMessageOk  
    ${TitleName}    Set Variable    ${tittle_name}
    Set Suite Variable     ${TitleName}  

Revoke Cross Site Functionality
    [Documentation]    This keyword is used to revoke the cross site functionality
    [Arguments]    ${crosssite_data}    ${NEW_SITE}    ${OLD_SITE}    ${OLD_ROLENAME}    ${NEW_ROLENAME}
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    Access Cross-Site Profile With Single User    ${crosssite_data}    ${OLD_SITE}    ${NEW_SITE}     ${NEW_ROLENAME}    ${OLD_ROLENAME}
    Primary Site Setup For User    ${NEW_SITE}    ${UserID}    ${USER_PASSWORD}    ${OLD_SITE}

Search And Select The Value From The Section In Sysman
    [Arguments]    ${value}    ${search_id}
    [Documentation]    It is used to Search for given Value and select it from the section
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    ${search_id}    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${icon.content.section.search_icon}
    ${label.content.section.search.value}    Update Dynamic Value    ${label.content.section.search.doc_no}    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.section.search.value}    ${MEDIUM_WAIT}    ${value} is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Element In VLMS    ${label.content.section.search.value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Activate And Deactivate User
    [Arguments]    ${CrossSite}    ${userid}    ${user_password}
    [Documentation]    It is used to deactivate and activate user
    Navigate To Module Tab    Administration    Administration    User   Select User to Edit    True 
    Search And Select The Value From The Section In Sysman    ${UserID}   Srchuser 
    Select Value For Radio Button    rbtnDeactivate    ${CrossSite}[User_Deactivate]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    Deactivating User
    Click Button In VLMS    Submit
    Verify Confirmation Popup    ${UserID} manager User Account has been deactivated    btnMessageOk
    Logout From VLMS Application
    Launch Web Application    ${BROWSER_NAME}    ${BASE_URL}
    Wait Until Element Is Visible    ${textbox.login.username}    ${LONG_WAIT}    Login page is not visible after waiting for ${LONG_WAIT} seconds
    Input Text    ${textbox.login.username}    ${userid}
    Input Text    ${textbox.login.password}    ${user_password}
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    Javascript Click    ${button.newsubmit/reset}
    ${alert_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.home.expire_password_alert}    ${SHORT_WAIT}    Expire password alert is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${alert_status}'=='True'    Click Button In VLMS    Ok
    ${invaliduserid_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.invalid.userid.password.alert}    ${SHORT_WAIT}    invalid userid alert is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${alert_status}'=='True'    Click Button In VLMS    Ok
    Login To VLMS Application    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    Navigate To Module Tab    Administration    Administration    User   Select User to Edit    True 
    Search And Select The Value From The Section In Sysman    ${UserID}   Srchuser 
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    Terminating User
    Click Button In VLMS    Activate
    Verify Confirmation Popup    ${UserID} manager User Account has been activated    btnMessageOk

User Profile Audit Trail    
    [Documentation]    This keyword is used to configure a user profile audit trail
    [Arguments]    ${user_data}    ${sitename}    ${rolename}    ${username}
    Navigate To Module Tab    Administration    Administration    User Profile   User Profile    True
    Select Value From Dropdown    ddlSite    ${sitename} 
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlRName    ${rolename}
    Wait Until Progressbar With IFrame    ${LONG_WAIT} 
    Select Value From Dropdown    drUserName    ${username} 
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'UserProfile_Access' in ${user_data}    Check Checkboxes of No Access in role profile    ${user_data}[UserProfile_Access]
    Enter Text In Mandatory Fields    Comments    Editing User Profile Audit Trail 
    Click Button In VLMS    Submit
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Verify Confirmation Popup    User Profile has been Updated    btnMessageOk
    Navigate To Module Tab    Administration    Audit Trails    User Profile   User Profile Audit trail    True
    Search And Select The Value From The Section In Sysman    ${username}   Search
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${checkbox.user.profile.audit.trail}    ${MEDIUM_WAIT}
    ${checkbox_count}    Get Element Count    ${checkbox.user.profile.audit.trail}
    Click Element In VLMS    (${checkbox.user.profile.audit.trail})[${checkbox_count}]
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    Show Details  
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${splitted_moduleName}    Split String     ${user_data}[UserProfile_Access]    ,
    ${splitted_Modobjects}    Split String     ${user_data}[Module_Objects]    ,
    ${count}    Get Length    ${splitted_moduleName}
    FOR    ${key}    IN RANGE    ${count}
        ${module}    Set Variable    ${splitted_moduleName}[${key}]
        ${objects}    Set Variable    ${splitted_Modobjects}[${key}]         
        ${new.label.user.profile.audit.trail.verification}    Update Dynamic Values    ${label.user.profile.audit.trail.verification}    ${module}    ${objects}
        Wait Until Element Is Visible    ${new.label.user.profile.audit.trail.verification}    ${MEDIUM_WAIT}
        Scroll To Element    ${new.label.user.profile.audit.trail.verification}
        Wait Until Time    1
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END


Department Creation With Edit
    [Documentation]    This keyword is used to create and edit department
    [Arguments]       ${department_data}    ${SITE_NAME}
    Navigate To Module Tab    Administration    Create    Department    Create Department    True
    Department Creation Keyword1    ${department_data}    ${SITE_NAME}  
    Navigate To Module Tab    Administration    Edit    Department    Select Department to Edit    True
    Search And Select The Value From The Section    ${departmentname}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EditDep_Name' in ${department_data}    Enter Text In Mandatory Fields   boxDepartmentName    ${department_data}[EditDep_Name]
    Enter Text In Mandatory Fields    Comments    Editing Department
    Click Button In VLMS    Submit
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Verify Confirmation Popup    ${department_data}[EditDep_Name] Department has been Edited    btnMessageOk

Role Creation With Edit
    [Documentation]    This keyword is used to create and edit department
    [Arguments]    ${Admin_data}    
    Create Read-Only Role    ${Admin_data}     ${SITENAME}
    ${OLD_ROLENAME_edit}    Set Variable    ${Readonly_RoleName} 
    Set Suite Variable    ${OLD_ROLENAME_edit}
    Navigate To Module Tab    Administration    Edit    Role    Select Role to Edit    True
    Search And Select The Value From The Section    ${OLD_ROLENAME_edit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EditRole_Name' in ${Admin_data}    Enter Text In Mandatory Fields   boxRoleName    ${Admin_data}[EditRole_Name]
    Enter Text In Mandatory Fields    Comments    Editing Role
    Click Button In VLMS    Submit
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Verify Confirmation Popup    ${Admin_data}[EditRole_Name] Department has been Edited    btnMessageOk 

Job Title Creation With Edit
    [Documentation]    This keyword is used to create and edit job title
    [Arguments]    ${Admin_data}
    Navigate To Module Tab    Administration    Create    Job Title    Create Job Title    True
    Job Title Creation    ${Admin_data}    ${SITENAME}    ${Admin_data}[JobTitle_Reg]
    Navigate To Module Tab    Administration    Edit    Job Title    Select Job Title to Edit    True
    Search And Select The Value From The Section    ${TitleName}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EditTitle_Name' in ${Admin_data}    Enter Text In Mandatory Fields   boxTitleName    ${Admin_data}[EditTitle_Name]
    Enter Text In Mandatory Fields    Comments    Editing Role
    Click Button In VLMS    Submit
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Verify Confirmation Popup    ${Admin_data}[EditTitle_Name] Department has been Edited    btnMessageOk 

Admin Access Control Settings
    [Documentation]    This keyword is used to edit access control setting
    [Arguments]    ${Admin_data}    ${username}    ${password}    ${site}
    Login To VLMS Application    ${BASE_URL}    ${username}    ${password}
    Click Top Menu Icons    Inventory
    ${icon.inventory.tree_view.newplus.site}    Update Dynamic Value    ${icon.inventory.tree_view.plus.site}     ${site}
    Wait Until Time    4
    Element Should Not Be Visible    ${icon.inventory.tree_view.newplus.site}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Navigate To Module Tab    Vault    View    Document    Vault Documents
    ${icon.inventory.tree_view.newplus}    Update Dynamic Value    ${icon.Vault.tree.view.plus}    ${site}
    Wait Until Time    4
    Element Should Not Be Visible    ${icon.inventory.tree_view.newplus}    ${MEDIUM_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Navigate To Configure Security Profile
    [Documentation]    This keyword is used to configure security profile 
    Navigate To Module Tab    Config    Configure    Security Profile    Security Profile       
                

                            
    
    
    


   
 