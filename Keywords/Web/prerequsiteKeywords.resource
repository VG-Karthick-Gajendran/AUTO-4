*** Settings ***
Documentation     This prerequsite Resource file has all the prerequsite keywords
Resource          ../../Config/super.resource
Library    ../../Library/CustomLibrary.py
Library    XML

*** Keywords ***
Login To VLMS
    [Arguments]    ${username}    ${password}
    [Documentation]    Login To VLMS Application
    Wait Until Element Is Visible    ${textbox.login.username}    ${LONG_WAIT}    Login page is not visible after waiting for ${LONG_WAIT} seconds
    Input Text    ${textbox.login.username}    ${username}
    Input Text    ${textbox.login.password}    ${password}
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    Javascript Click    ${button.newsubmit/reset}
    ${alert_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.home.expire_password_alert}    ${SHORT_WAIT}    Expire password alert is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${alert_status}'=='True'    Click Button In VLMS    Ok
    Wait Until Element Is Visible    ${icon.home}    ${LONG_WAIT}    Home page is not visible after waiting for ${LONG_WAIT} seconds

Read Multiple TestData From Excel
    [Arguments]           ${TESTDATA_FOLDER}    ${sheet_name}    
    [Documentation]    Read Multiple TestData from excel file for required data.
    ...    Example:
    ...    Read TestData From Excel TC_01 SheetName
    ${expected_data}    Get Data Values For Multipledata    ${TESTDATA_FOLDER}    ${sheet_name}
    RETURN    ${expected_data}

Navigate To Create Entity Type_Prerequisite
    [Documentation]    This keyword is used to navigate to the create entity type page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    System    Create    Entity Type    Select Entity Type
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Create Role
  [Documentation]     This keyword used to create role
  [Arguments]    ${trace_data}
  ${count}    Get Length    ${trace_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${Role_data}    Set Variable    ${trace_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Role Type' in ${Role_data}    Select Value From Dropdown    select2-ddlRoleType-container    ${Role_data}[Role Type]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'SiteName' in ${Role_data}
            ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    select2-ddlSite-container    ${SHORT_WAIT}
            IF    '${status}' == 'True'
                Select Value From Dropdown    select2-ddlSite-container    ${SITE_NAME}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.rolename.field}    ${MEDIUM_WAIT}    textbox is not visible after ${MEDIUM_WAIT} Seconds    
        IF    'Role Name' in ${Role_data}    Input Text    ${textbox.rolename.field}    ${Role_data}[Role Name]
        IF    'Description' in ${Role_data}    Input Text    ${textbox.Role.Description.field}    ${Role_data}[Description]
        IF    'Button' in ${Role_data}    Select Submit/Reset Button    ${Role_data}[Button]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${Role_data}[Role Name] Role has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Access control setting in VLMS    ${Role_data}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
        Provide access to role profile    ${Role_data}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
    END

Navigate To access RoleProfile
    [Documentation]    This keyword will navigate to role profile page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    Administration    Administration    Role Profile    Role Profile
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Provide access to role profile
    [Documentation]    This keyword will provide access to Role Profile
    [Arguments]    ${Role_data}    ${user}    ${userpassword}
    Navigate To access RoleProfile
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Role Profile
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Role Profile access page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF     'SiteName' in ${Role_data}    
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    select2-ddlSite-container    ${SHORT_WAIT}
        IF    '${status}' == 'True'
            Select Value From Dropdown    select2-ddlSite-container    ${SITE_NAME}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    Wait Until Element Is Visible    //span[@id="select2-ddlRName-container"]    ${MEDIUM_WAIT}     Role Profile access page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'Role Name' in ${Role_data}    Select Value From Dropdown    select2-ddlRName-container    ${Role_data}[Role Name]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'No Access' in ${Role_data}    Check Checkboxes of No Access in role profile    ${Role_data}[No Access]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'View Access' in ${Role_data}    Check Checkboxes of View Access in role profile    ${Role_data}[View Access]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Full Access' in ${Role_data}    Check Checkboxes of Full Access in role profile    ${Role_data}[Full Access]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Override User Profile?' in ${Role_data}    Select Value For Radio Button    Override    ${Role_data}[Override User Profile?]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${Role_data}    Enter Text In Mandatory Fields    Comments    ${Role_data}[Comments]
    Click Button    ${button.roleprofile.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Override User Profile?' in ${Role_data} == 'rbtnOverrideUserYes'    Run Keyword And Continue On Failure    Verify Confirmation Popup    Are you sure want to override all User Profile    btnOverrideAlertOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Verify Confirmation Popup    Role Profile has been Updated    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Check Checkboxes of No Access in role profile
    [Documentation]    This keyword will check checkboxes of no access in role profile
    [Arguments]    ${groups_values}
    ${groups_list_items}    Split String    ${groups_values}    ,
    ${count}    Get Length    ${groups_list_items}
    FOR    ${key}    IN RANGE   0    ${count}
        ${updated.checkbox.roleprofile.noaccess}    Update Dynamic Value    ${checkbox.roleprofile.noaccess}    ${groups_list_items}[${key}]
        ${source_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${updated.checkbox.roleprofile.noaccess}    ${MEDIUM_WAIT}    ${groups_list_items}[${key}] is not visible after waiting ${MEDIUM_WAIT} seconds
        IF    '${source_status}'=='True'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Element In VLMS    ${updated.checkbox.roleprofile.noaccess}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END

Check Checkboxes of View Access in role profile
    [Documentation]    This keyword will check checkboxes of no access in role profile
    [Arguments]    ${groups_values}
    ${groups_list_items}    Split String    ${groups_values}    ,
    ${count}    Get Length    ${groups_list_items}
    FOR    ${key}    IN RANGE   0    ${count}
        ${updated.checkbox.roleprofile.viewaccess}    Update Dynamic Value    ${checkbox.roleprofile.viewaccess}    ${groups_list_items}[${key}]
        ${source_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${updated.checkbox.roleprofile.viewaccess}    ${MEDIUM_WAIT}    ${groups_list_items}[${key}] is not visible after waiting ${MEDIUM_WAIT} seconds
        IF    '${source_status}'=='True'
            Click Element In VLMS    ${updated.checkbox.roleprofile.viewaccess}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END

Check Checkboxes of Full Access in role profile
    [Documentation]    This keyword will check checkboxes of no access in role profile
    [Arguments]    ${groups_values}
    ${groups_list_items}    Split String    ${groups_values}    ,
    ${count}    Get Length    ${groups_list_items}
    FOR    ${key}    IN RANGE   0    ${count}
        ${updated.checkbox.roleprofile.fullaccess}    Update Dynamic Value    ${checkbox.roleprofile.fullaccess}    ${groups_list_items}[${key}]
        ${source_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${updated.checkbox.roleprofile.fullaccess}    ${MEDIUM_WAIT}    ${groups_list_items}[${key}] is not visible after waiting ${MEDIUM_WAIT} seconds
        IF    '${source_status}'=='True'
            Click Element In VLMS    ${updated.checkbox.roleprofile.fullaccess}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END

Create User or Provide Cross Site Access
    [Arguments]    ${User_Data}    ${CrossSite}    ${Group_data}    ${workflow_data}
    IF    '${NEWUSER_REQUIRED}' == 'Yes' and '${NEWSITE_REQUIRED}' == 'Yes'
        Navigate To Module Tab    Administration    Create    User    Create User
        Creation_User    ${User_Data}
        SignUp_User    ${User_Data}
        ActivateUser    ${User_Data}    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
        FirstLogin    ${User_Data}
    ELSE IF    '${NEWUSER_REQUIRED}' == 'Yes' and '${NEWSITE_REQUIRED}' != 'Yes'
        Navigate To Module Tab    Administration    Create    User    Create User
        Creation_User    ${User_Data}
        SignUp_User    ${User_Data}
        ActivateUser    ${User_Data}    ${BASE_URL}    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
        FirstLogin    ${User_Data}
        IF    '${CROSS_SITE_REQUIRED}' == 'Yes'
            Login To VLMS    ${SYSTEMUSER}    ${SYSTEM_PASSWORD}
            Access Cross-Site Profile    ${CrossSite}
            Logout From VLMS Application
            Primary Site Setup    ${CrossSite}    ${User}    ${User_password}
        END
        Edit Groups    ${Group_data}
        Edit Workflow    ${workflow_data}
    ELSE IF    '${NEWUSER_REQUIRED}' != 'Yes' and '${NEWSITE_REQUIRED}' == 'Yes'
        IF    '${CROSS_SITE_REQUIRED}' == 'Yes'
            Access Cross-Site Profile    ${CrossSite}
            Logout From VLMS Application
            Primary Site Setup    ${CrossSite}    ${User}    ${User_password}
        END
    ELSE IF    '${NEWUSER_REQUIRED}' != 'Yes' and '${NEWSITE_REQUIRED}' != 'Yes'
        IF    '${CROSS_SITE_REQUIRED}' == 'Yes'
            Access Cross-Site Profile    ${CrossSite}
            Logout From VLMS Application
            Primary Site Setup    ${CrossSite}    ${User}    ${User_password}
            Edit Groups    ${Group_data}
            Edit Workflow    ${workflow_data}
        END
    END

Creation_User
    [Arguments]    ${User_Data}
    ${split_users}    Split String    ${GROUP_USERS}    ,
    ${count}    Get Length    ${User_Data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${dict_data}    Set Variable    ${User_Data}[${key}]
        ${FirstName}    Set Variable    ${split_users}[${key}]
        ${LastName}    Set Variable    ${dict_data}[LastName]
        ${UserID}    Set Variable    ${split_users}[${key}]
        ${EMailID}    Set Variable    ${split_users}[${key}]@valgen.com
        ${TemporaryPassword}    Set Variable    ${dict_data}[TemporaryPassword]
        ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Create User
        Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Create User is not visible ${MEDIUM_WAIT} seconds
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ddlSite    ${SHORT_WAIT}
        IF    '${status}' == 'True'
            Select Value From Dropdown    ddlSite    ${SITE_NAME}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
         Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown    ddlRole    ${dict_data}[Role Name]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown    ddlDepartment    ${dict_data}[DepartmentName]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown    drTitle    ${dict_data}[TitleName]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'FirstName' in ${dict_data}    Enter Text In Mandatory Fields    FirstName    ${FirstName}
        IF    'LastName' in ${dict_data}    Enter Text In Mandatory Fields    LastName    ${LastName}
        IF    'UserID' in ${dict_data}    Enter Text In Mandatory Fields    UserName    ${UserID}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'EMailID' in ${dict_data}    Enter Text In Mandatory Fields    Email    ${EMailID}
                Enter Text In Mandatory Fields    REEmail    ${EMailID}
        IF    'TemporaryPassword' in ${dict_data}    Enter Text In Mandatory Fields    Pwd    ${TemporaryPassword}
                Enter Text In Mandatory Fields    RPwd    ${TemporaryPassword}
        Select Submit/Reset Button    Update
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${FirstName} ${LastName} User Account has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Logout From VLMS Application

ActivateUser
    [Arguments]    ${User_Data}    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Module Tab    Administration    Create    User    Create User
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${split_users}    Split String    ${GROUP_USERS}    ,
    ${count}    Get Length    ${User_Data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${dict_data}    Set Variable    ${User_Data}[${key}]
        ${UserID}    Set Variable    ${split_users}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${label.admin.activateuser}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${Search_Task}    Enter Text In Mandatory Fields    AdsUser    ${UserID}
        Click Element In VLMS    ${button.admin.search.activateuser}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${checkbox.Activate.newUser}    Update Dynamic Value    ${checkbox.admin.Activate.User}    ${UserID}
        Click Element In VLMS    ${checkbox.Activate.newUser}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Submit/Reset Button    AdsSubmit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    User Account has been activated    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Logout From VLMS Application

FirstLogin
    [Arguments]    ${User_Data}
    ${split_users}    Split String    ${GROUP_USERS}    ,
    ${split_users_password}    Split String    ${GROUP_USERS_PASSWORD}    ,
    ${count}    Get Length    ${User_Data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${dict_data}    Set Variable    ${User_Data}[${key}]
        ${Password}    Set Variable    ${split_users_password}[${key}]
        ${UserID}    Set Variable    ${split_users}[${key}]
        Enter Text In Mandatory Fields    UserName    ${UserID}
        Enter Text In Mandatory Fields    Password    ${Password}
        Wait Until Time    5
        # Wait Until Progressbar    ${LONG_WAIT}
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
            Handle Electronic Sign    ${UserID}    ${Password}    Submit
            Wait Until Element Is Visible    //input[@id="btnMessageOk"]    ${MEDIUM_WAIT}    Alert button is not visible after waiting for ${MEDIUM_WAIT} seconds
            Click Element In VLMS    //input[@id="btnMessageOk"]
        END
        Logout From VLMS Application
    END

Create Category
    [Arguments]     ${reason_data}    ${USER}    ${USER_PASSWORD}
    [Documentation]     Used to create a category
    ${count}    Get Length    ${reason_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${category_data}    Set Variable    ${reason_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'CategoryName' in ${category_data}    Input Text    ${textbox.category.name.field}    ${category_data}[CategoryName]
        IF    'CategoryPrefix' in ${category_data}    Input Text    ${textbox.category.prefix.field}    ${category_data}[CategoryPrefix]
        IF    'CategoryDescription' in ${category_data}    Input Text    ${textbox.category.description.field}    ${category_data}[CategoryDescription]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Button' in ${category_data}    Select Submit/Reset Button    ${category_data}[Button]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${category_data}[CategoryName] category has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Create SubCategory
    [Arguments]    ${reason_data}    ${userid}     ${USER_PASSWORD}
    [Documentation]    Used to create a Subcategory
    ${count}    Get Length    ${reason_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${Subcategory_data}    Set Variable    ${reason_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown    select2-ddlCatName-container    ${Subcategory_data}[CategoryName]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.category.name.field}    ${MEDIUM_WAIT}    Subcategory Field is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    'SubCategoryName' in ${Subcategory_data}    Input Text    ${textbox.category.name.field}    ${Subcategory_data}[SubCategoryName]
        IF    'SubCategoryPrefix' in ${Subcategory_data}    Input Text    ${textbox.category.prefix.field}    ${Subcategory_data}[SubCategoryPrefix]
        IF    'SubCategoryDescription' in ${Subcategory_data}    Input Text    ${textbox.category.description.field}    ${Subcategory_data}[SubCategoryDescription]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Button' in ${Subcategory_data}    Select Submit/Reset Button    ${Subcategory_data}[Button]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${userid}     ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${Subcategory_data}[SubCategoryName] Sub Category has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Create Entity Status
    [Arguments]    ${reason_data}    ${USER}    ${USER_PASSWORD}
    ${count}    Get Length    ${reason_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${entitystatus_data}    Set Variable    ${reason_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${dropdown.statustype.assessment.create.entitystatus}
        Click Element In VLMS    ${dropdown.statustype.assessment.create.entitystatus}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${dropdown.selecttype.create.system.keywwordmapping.new}    Update Dynamic Value    ${dropdown.selecttype.create.system.keywwordmapping}    ${entitystatus_data}[EntityStatus]
        Click Element In VLMS    ${dropdown.selecttype.create.system.keywwordmapping.new}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Text In Mandatory Fields    ValidationStatusName    ${entitystatus_data}[EntityStatusName]
        Click Element In VLMS    ${dropdown.Entitystatuscolor.assessment.create.entitystatus}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${dropdown.selectcolor.assessment.create.entitystatus.new}    Update Dynamic Value    ${dropdown.selectcolor.assessment.create.entitystatus}    ${entitystatus_data}[EntityStatusColor]
        Click Element In VLMS    ${dropdown.selectcolor.assessment.create.entitystatus.new}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${EXPECTED_SUCCESS_MSG}    Set Variable    ${entitystatus_data} entity status has been created
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${entitystatus_data}[EntityStatusName] entity status has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Navigate To Create Validation Framework_Prerequisite
    [Documentation]    This keyword will navigate to create validation framework page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    Assessment    Create    Framework    Select Validation Framework
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Create Framework_Prerequisite
    [Documentation]    This keyword will create the framework
    [Arguments]    ${reason_data}    ${user_name}    ${password}
    ${count}    Get Length    ${reason_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${create_data}    Set Variable    ${reason_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Create Validation Framework
        Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Create Validation Framework page is not visible after waiting for ${MEDIUM_WAIT} seconds
        ${framework_doc_no}    Get Text    ${label.assessment.framework.document_no}
        ${framework_doc_no}    Remove String    ${framework_doc_no}    <    >
        IF    'FrameworkType' in ${create_data}    Select Value For Radio Button    rbtNew    ${create_data}[FrameworkType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'SelectFramework' in ${create_data}    Select Value From Dropdown    select2-ddlInheritVal-container    ${create_data}[SelectFramework]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'FrameworkName' in ${create_data}    Enter Text In Mandatory Fields    VPtitle    ${create_data}[FrameworkName]
        IF    'FrameworkForm' in ${create_data}    Select Value From Dropdown    select2-ddlPlanTemplate-container    ${create_data}[FrameworkForm]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Description' in ${create_data}    Enter Description For Framework_Prerequisite    ${create_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'DeliverableName' in ${create_data}    Select Deliverable Name And Condition_Prerequisite    ${create_data}
        IF    'Approval' in ${create_data}    Select Value For Radio Button    WFRequired    ${create_data}[Approval]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Workflow' in ${create_data}    Select Value From Dropdown    select2-ddWorkFlow-container    ${create_data}[Workflow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Comments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[Comments]
        IF    'RouteFor' in ${create_data}    Select Value From Dropdown    select2-ddlWFStatus-container    ${create_data}[RouteFor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${user_name}     ${password}   Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${create_data}[FrameworkName] validation framework ${framework_doc_no} has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Button In VLMS    Create
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Select Deliverable Name And Condition_Prerequisite
    [Arguments]    ${create_data}
    [Documentation]    This keyword be used to select the Deliverable name and condition(ex:mandatory or optional)
    @{deliverable_types}    Split String    ${create_data}[DeliverableName]    ,
    @{deliverable_names}    Split String    ${create_data}[DeliverableCondition]    ,
    ${count}    Get Length    ${deliverable_types}
    FOR    ${key}    IN RANGE    0    ${count}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${button.assessment.create.framework.newdelivrable_option}    Update Dynamic Values    ${button.assessment.create.framework.delivrable_option}    ${deliverable_types}[${key}]    ${deliverable_names}[${key}]
        Wait Until Element Is Visible    ${button.assessment.create.framework.newdelivrable_option}
        Click Element In VLMS    ${button.assessment.create.framework.newdelivrable_option}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Enter Description For Framework_Prerequisite
    [Arguments]    ${create_data}
    [Documentation]    This keyword will enter the description
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${iframe.assessment.create.framework}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.assessment.create.framework}
    Wait Until Element Is Visible    ${textbox.assessment.framework.description}    ${MEDIUM_WAIT}
    Input Text    ${textbox.assessment.framework.description}    ${create_data}[Description]
    Unselect Frame
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Swipe Values Between Groups_Prerequisite
    [Arguments]    ${groups_values}    ${source_group}    ${destination_group}
    [Documentation]    This keyword is used to swipe values between source and destination groups
    ${groups_list_items}    Split String    ${groups_values}    ,
    ${count}    Get Length    ${groups_list_items}
    FOR    ${key}    IN RANGE   0    ${count}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${label.system.entity.newgroups_selection}    Update Dynamic Values    ${label.system.entity.groups_selection}    ${source_group}    ${groups_list_items}[${key}]
        ${source_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.system.entity.newgroups_selection}    ${MEDIUM_WAIT}    ${groups_list_items}[${key}] is not visible after waiting ${MEDIUM_WAIT} seconds
        IF    '${source_status}'=='True'
            Click Element In VLMS    ${label.system.entity.newgroups_selection}
            Click Element In VLMS    ${label.system.entity.newgroups_selection}
            Double Click Element    ${label.system.entity.newgroups_selection}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${label.system.entity.newgroups_selection}    Update Dynamic Values    ${label.system.entity.groups_selection}    ${destination_group}    ${groups_list_items}[${key}]
            Wait Until Element Is Visible    ${label.system.entity.newgroups_selection}    ${MEDIUM_WAIT}    ${groups_list_items}[${key}] is not visble.
        END
    END

Enter Standard Form Details In Create Entity Type_Prerequisite
    [Arguments]    ${system_entity_data}
    [Documentation]    This keyword is used to enter standard form details(Getting Framework Name variable from Create Framework keyword)
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AssessmentRequired' in ${system_entity_data}    Select Value For Radio Button    SystemAssessmentRequired    ${system_entity_data}[AssessmentRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AssessmentTemplate' in ${system_entity_data}    Select Value From Dropdown    ddlPlanAssessmentSelect    ${system_entity_data}[AssessmentTemplate]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Framework' in ${system_entity_data}
        Select Framework    ${system_entity_data}[Framework]
        Set Validation Rule For Framework_Prerequisite    ${system_entity_data}
        Validation Criteria_Prerequisite    ${system_entity_data}
    END

Set Validation Rule For Framework_Prerequisite
    [Arguments]    ${system_entity_data}
    [Documentation]    This Keyword is used to set validation rule for selected faramework
    Click Element In VLMS    ${link.system.create.entity.set_validation_rule}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Unselect Frame
    Select Frame    ${iframe.library_frame.screen}
    Wait Until Element Is Visible    ${label.system.create.entity_type.validation_criteria}    ${MEDIUM_WAIT}    Validation Criteria page is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    'CriteriaBasedOn' in ${system_entity_data}    Select Value For Radio Button    ValCrtBased    ${system_entity_data}[CriteriaBasedOn]
    Wait Until Time    2
    IF    'EntityStatusValidation' in ${system_entity_data}    Select Value From Dropdown    ${dropdown.system.create.entity.validation_criteria.status_validation}    ${system_entity_data}[EntityStatusValidation]
    Wait Until Time    2

Validation Criteria_Prerequisite
    [Arguments]    ${system_entity_data}
    [Documentation]    This keyword is used to validate criteria to set validation rule
    Wait Until Time    2
    Wait Until Element Is Visible    ${label.system.create.entity.set_validation_rule.deliverables_table}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.system.create.entity.set_validation_rule.deliverables_table}
    Wait Until Time    2
    IF    'EntityStatusValidation' in ${system_entity_data}
        ${checkbox.system.create.entity.set_validation_rule.newdeliverables}    Update Dynamic Value    ${checkbox.system.create.entity.set_validation_rule.deliverables}    ${system_entity_data}[Deliverables]
        Select Checkbox    ${checkbox.system.create.entity.set_validation_rule.newdeliverables}
        Wait Until Time    2
    END
     Wait Until Element Is Visible    ${checkbox.system.create.entity.set_validation_rule.deliverables.save}    ${MEDIUM_WAIT}
    Click Button    ${checkbox.system.create.entity.set_validation_rule.deliverables.save}
    Wait Until Time    2
    Validate Success Message    ${system_entity_data}[SuccessMessage]
    Wait Until Time    2
    Unselect Frame
    Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}    Close button is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
    Wait Until Time    2
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.system.create.entity_type}    ${MEDIUM_WAIT}    Create Entity type page is not visible after waiting ${MEDIUM_WAIT} seconds

Validate Success Message
    [Arguments]    ${alert_success_message}
    [Documentation]    It is uesd to validate the success message
    ${label.content.assign.authoring.new_success_message}    Update Dynamic Value    ${label.content.assign.authoring.success_message}    ${alert_success_message}
    Wait Until Element Is Visible    ${label.content.assign.authoring.new_success_message}    ${MEDIUM_WAIT}    ${alert_success_message} message is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Element In VLMS    ${button.success_alert.ok}
    Wait Until Time    2

Choose Assignee Type_Prerequisite
    [Arguments]    ${assignee}    ${dropdown_value}
    [Documentation]    It is used to choose the assignee from assign type radio button
    Select Value For Radio Button    AssignType    rbtn${assignee}
    Wait Until Time    2
    IF    '${assignee}'!='assignMe'
        Select Value From Dropdown    AssignToGroup-container    ${dropdown_value}
        Wait Until Time    2
    END

Access control setting in VLMS
    [Documentation]    This keyword provide Access to the created Role
    [Arguments]    ${Role_data}    ${userid}    ${USER_PASSWORD}
    Navigate To Module Tab    Administration    Administration    Access Control    Access Control Settings
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    select2-ddlRoleSite-container    ${SITE_NAME}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    select2-ddlRoleName-container    ${Role_data}[Role Name]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${checkbox.site.selection.Access.control}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Input Text   ${textbox.admin.access control.comments}     Access has been set
    Wait Until Element Clickable    ${button.univeral.submit.button.VLMS}
    Click Button    ${button.univeral.submit.button.VLMS}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${userid}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Verify Confirmation Popup    Access Control for ${Role_data}[Role Name] Role has been set    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Handle Electronic Sign_Prerequisite
    [Arguments]    ${login_user}    ${login_password}    ${option}    ${reason}=None
    [Documentation]    It is Used to handle electronic signature with Submit or Cancel button
    ${status}    Run Keyword And Return Status    Wait Until Element Is Enabled    ${label.electronic_sign.popup.pre}    ${SHORT_WAIT}
    IF    '${status}' == 'True'
        Wait Until Element Is Visible    ${textbox.electronic_sign.user}    ${MEDIUM_WAIT}
        ${loggedin_user}    Get Text    ${label.electronic_sign.popup.loggedin_user}
        Set Test Variable    ${LOGGEDIN_USER}
        IF    '${reason}'!='None'    Select Value From Dropdown    select2-val1_ddlReason-container    ${reason}
        ${status}    Run Keyword And Return Status    Wait Until Element Is Enabled    ${textbox.electronic_sign.user}    ${SHORT_WAIT}
        IF    '${status}'=='True'    Input Text    ${textbox.electronic_sign.user}    ${login_user}
        Input Text    ${textbox.electronic_sign.password}    ${login_password}
        ${button.electronic_sign.newsubmit/cancel}    Update Dynamic Value    ${button.electronic_sign.submit/cancel}    ${option}
        Click Element In VLMS    ${button.electronic_sign.newsubmit/cancel}
    END

Create Keyword Mapping
    [Arguments]    ${Keyword_data}    ${userid}    ${USER_PASSWORD}
    ${count}    Get Length    ${Keyword_data}
    ${index}    Set Variable    1
    FOR    ${key}    IN RANGE    0    ${count}
        ${content_author_data}    Set Variable    ${Keyword_data}[${key}] 
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${textbox.columnheader.system.craete.keywordmapping})[${index}]    ${MEDIUM_WAIT}
        Input Text    (${textbox.columnheader.system.craete.keywordmapping})[${index}]    ${content_author_data}[ColumnHeader]
        Click Element In VLMS    (${Dropdown.Select.columntype.system.create.keywordmapping})[${index}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${dropdown.selecttype.create.system.keywwordmapping.new}    Update Dynamic Value    ${dropdown.selecttype.create.system.keywwordmapping}    ${content_author_data}[ColumnType]
        Click Element In VLMS    ${dropdown.selecttype.create.system.keywwordmapping.new}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    ${count} > ${index}
            Wait Until Element Is Visible    ${button.add.system.create.keywordmapping}    ${MEDIUM_WAIT}
            Scroll To Element    ${button.add.system.create.keywordmapping}
            Click Element In VLMS    ${button.add.system.create.keywordmapping}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${index}    Evaluate    ${index}+1
        END
    END
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${userid}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Verify Confirmation Popup    Mapping Keyword has been created    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To External Document_Prerequisite
    [Documentation]    This keyword is used to navigate to the external document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    Content    Author    External Document     Select Document to Author
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Entity_Prerequisite
    [Arguments]    ${entity}
    [Documentation]    This keyword is used to search entity
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Table Dropdown    ${entity}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${entity}    Get Text    ${label.content.author.external_document.entity}
    ${splitted_entity}    Split String    ${entity}
    ${ENTITY_NAME}    Set Variable    ${splitted_entity}[0]
    Set Global Variable    ${ENTITY_NAME}
    ${actual_entity_number}    Get Text    ${label.content.author.external_document.entity_number}
    ${ENTITY_NUMBER}    Set Variable    ${actual_entity_number}
    Set Global Variable    ${ENTITY_NUMBER}
    ${EXPECTED_ENTITY_NAME}    Set Variable    ${ENTITY_NAME} - ${ENTITY_NUMBER}
    Set Test Variable    ${EXPECTED_ENTITY_NAME}

Get Entity ID_Prerequisite
    [Arguments]    ${entity_name}
    [Documentation]    This keyword is used to get the entity type id
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.system.create.entity.pre}    ${MEDIUM_WAIT}    Create Entity type page is not visible after waiting ${MEDIUM_WAIT} seconds
    ${actual_entity_no}    Get Text    ${label.system.create.entity.pre}
    ${updated_entity_id}    Remove String    ${actual_entity_no}    <    >
    ${ENTITY_ID}    Set Variable    ${entity_name} - ${updated_entity_id}
    Set Global Variable    ${ENTITY_ID}

Get Document ID_Prerequisite
    [Documentation]    This keyword is used to get the entity type id
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.system.create.entity}    ${MEDIUM_WAIT}    Create Entity type page is not visible after waiting ${MEDIUM_WAIT} seconds
    ${actual_Doc_id}    Get Text    ${label.system.create.entity_code}
    ${updated_entity_id}    Remove String    ${actual_Doc_id}    <    >
    ${DOC_ID}    Set Variable    ${updated_entity_id}
    Set Global Variable    ${DOC_ID}

Upload External Document And Verify Success Message_Prerequisite
    [Arguments]    ${file_name}
    [Documentation]    This keyword is used to upload external document and Verify the success message
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    #Wait Until Element Is Visible     ${textbox.attachments.browse.input}    ${MEDIUM_WAIT}
    Choose File    ${textbox.attachments.browse.input}    ${EXECDIR}\\ImportFiles\\${file_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible     ${label.document.attachments.add.upload_attachment.status}    ${MEDIUM_WAIT}
    Wait Till Loading Icon Is Invisible    ${label.document.attachments.add.upload_attachment.status}
    Verify Notification Popup    Uploaded Successfully    btnConfirmOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Original Author_Prerequisite
    [Arguments]    ${content_author_data}
    [Documentation]    This keyword is used to select original author
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'OriginalAuthor' in ${content_author_data}        Select Value For Radio Button    OAcheck    ${content_author_data}[OriginalAuthor]
     Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AssignAuthorAs' in ${content_author_data}       Select Value From Dropdown    ddAssignInternalAuthor    ${content_author_data}[AssignAuthorAs]
     Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FirstName' in ${content_author_data}        Enter Text In Mandatory Fields    OAExtFName    ${content_author_data}[FirstName]
     Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'LastName' in ${content_author_data}        Enter Text In Mandatory Fields    OAExtLName    ${content_author_data}[LastName]
    IF    'Department' in ${content_author_data}        Enter Text In Mandatory Fields    OAExtDepartment    ${content_author_data}[Department]
    IF    'Title' in ${content_author_data}        Enter Text In Mandatory Fields    OAExtTitle    ${content_author_data}[Title]

Author Documnet Externally
    [Arguments]    ${content_type_data}    ${USER}    ${USER_PASSWORD}
    [Documentation]    This keyword is used to enter details in author external document and submit
    ${count}    Get Length    ${content_type_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${content_author_data}    Set Variable    ${content_type_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To External Document_Prerequisite
        IF    'AuthoringFor' in ${content_author_data}    Select Value For Radio Button    DevFor    ${content_author_data}[AuthoringFor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'TaskType' in ${content_author_data}    Select Value For Radio Button    DocType    ${content_author_data}[TaskType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'FolderName' in ${content_author_data}    Select Value From Dropdown    ddlListSiteFolder    ${content_author_data}[FolderName]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Entity' in ${content_author_data}    Select Entity_Prerequisite    ${content_author_data}[Entity]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'ContentType' in ${content_author_data}    Select Value From Dropdown    ddlValidationType    ${content_author_data}[ContentType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Get Entity ID_Prerequisite    ${content_author_data}[Entity]
        Get Document ID_Prerequisite
        IF    'InitiateAs' in ${content_author_data}    Select Value For Radio Button    DeliverableType    ${content_author_data}[InitiateAs]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'DocumentTitle' in ${content_author_data}    Enter Text In Mandatory Fields    DocumentTitle    ${content_author_data}[DocumentTitle]
        IF    'Description' in ${content_author_data}    Enter Text In Mandatory Fields    Description    ${content_author_data}[Description]
        IF    'TargetDateType' in ${content_author_data}
            Wait Until Element Is Visible    ${icon.content.assign_doc.calendar}    ${MEDIUM_WAIT}
            Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
            Select Target Date    ${content_author_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${content_author_data}[Year]    ${content_author_data}[Month]    ${content_author_data}[Date]
        END
        IF    'CCRNo.' in ${content_author_data}    Enter Text In Mandatory Fields    ChreqNo    ${content_author_data}[CCRNo]
        IF    'DocumentMetadataForm' in ${content_author_data}    Select Value From Dropdown    ddlDocMeta    ${content_author_data}[DocumentMetadataForm]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'FileName' in ${content_author_data}    Upload External Document And Verify Success Message_Prerequisite    ${content_author_data}[FileName]
        IF    'OriginalAuthor' in ${content_author_data}    Select Original Author_Prerequisite    ${content_author_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'ConfirmRoute' in ${content_author_data}    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'ApprovalRequired' in ${content_author_data}    Select Value For Radio Button    check    ${content_author_data}[ApprovalRequired]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'WorkFlow' in ${content_author_data}    Select Value From Dropdown    select2-ddWorkFlow-container    ${content_author_data}[WorkFlow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'RouteFor' in ${content_author_data}    Select Value From Dropdown    ddlUserType    ${content_author_data}[RouteFor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Comments' in ${content_author_data}    Enter Comments/Description    txtComments    ${content_author_data}[Comments]
        IF    'Button' in ${content_author_data}    Select Submit/Reset Button    ${content_author_data}[Button]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${status}    Run Keyword And Return Status    Wait Until Page Contains    Do you want to proceed?    ${MEDIUM_WAIT}
        IF    '${status}'=='True'
            ${button_status}    Run Keyword And Return Status    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnDevelopmentAlertOk
            IF    '${button_status}'=='False'    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnAuthoringOk
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${content_author_data}[ContentType] document ${DOC_ID} for ${ENTITY_ID} has been approved    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Create Reason
    [Documentation]    This keyword is to anayze the excel data
    [Arguments]    ${reason_data}
    ${count}    Get Length    ${reason_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${dict_data}    Set Variable    ${reason_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enetr details for Reason    ${dict_data}    ${dict_data}[ReasonValues]    ${dict_data}[ReasonForEsign]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Enetr details for Reason
    [Documentation]    This keyword is to fill the reason from based on the inputs given.
    [Arguments]    ${reason_data}    ${reason_value}    ${list_of_reasonsforEsign}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReasonValues' in ${reason_data}    Select Value From Dropdown    select2-ddlReasonType-container    ${reason_value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Clickable And Click    ${button.selectall}    ${SHORT_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Element Should Be Visible    //input[@id="CheckBox1"]
    IF  '${status}'=='True'        Click Element In VLMS    //input[@id="CheckBox1"]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReasonForEsign' in ${reason_data}    Enter Text In Mandatory Fields    StandardReason    ${list_of_reasonsforEsign}
    IF    'Button' in ${reason_data}    Select Submit/Reset Button    ${reason_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReasonValues'!='Create'    Handle Electronic Sign_Prerequisite    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Verify Confirmation Popup    ${reason_value} Reason has been created    ${reason_data}[ButtonOption] 
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Create the Functional roles
    [Documentation]    This keyword is for creating the functinal role.
    [Arguments]    ${fnRole_data}    ${USER}    ${USER_PASSWORD}
    ${count}    Get Length    ${fnRole_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${dict_data}    Set Variable    ${fnRole_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Fill the Functional role form    ${dict_data}    ${dict_data}[FRName]    ${dict_data}[FRPrefix]    ${USER}    ${USER_PASSWORD}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Fill the Functional role form
    [Documentation]    This keyword is for filling the functional role.
    [Arguments]    ${fnRole_data}    ${fnroles_name}    ${fnrole_prefix}    ${USER}    ${USER_PASSWORD}
    IF    'FRName' in ${fnRole_data}    Enter Text In Mandatory Fields    FnRoleName    ${fnroles_name}
    IF    'FRPrefix' in ${fnRole_data}    Enter Text In Mandatory Fields    FnRolePrefix    ${fnrole_prefix}
    IF    'Description' in ${fnRole_data}    Enter Text In Mandatory Fields    FnRoleDesc    ${fnRole_data}[Description]
    IF    'Button' in ${fnRole_data}    Select Submit/Reset Button    ${fnRole_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Verify Confirmation Popup    Functional Role ${fnroles_name} has been created    ${fnRole_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Create Group
    [Documentation]    This keyword is used to Create a Group of available Users which can be applied for multiple objects
    [Arguments]    ${Group_data}    ${USERID}    ${USER_PASSWORD}
    ${count}    Get Length    ${Group_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${dict_data}    Set Variable    ${Group_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'GroupName' in ${dict_data}    Enter Text In Mandatory Fields    boxGroupName    ${dict_data}[GroupName]
         Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'GroupType' in ${dict_data}    Select Value From Dropdown    select2-ddlGroupType-container    ${dict_data}[GroupType]
         Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${split_data}    Split String    ${dict_data}[Users]    ,
        ${user_count}    Get Length    ${split_data}
        FOR    ${user}    IN RANGE    0    ${user_count}
            IF    '${split_data}[${user}]' != 'All users'
                Input Text    ${textbox.group}    ${split_data}[${user}]
                 Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Click Element In VLMS    ${checkbox.availableuser.groups}
                 Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ELSE
                Click Element In VLMS    ${checkbox.selectalluser.groups}
                 Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        END
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${USERID}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${dict_data}[GroupName] Group has been created.    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Create Workflow
    [Documentation]    This keyword is used to create Workflow
    [Arguments]    ${workflow_data}    ${USER}    ${USER_PASSWORD}
     Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${count}    Get Length    ${workflow_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${dict_data}    Set Variable    ${workflow_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'WorkflowName' in ${dict_data}    Enter Text In Mandatory Fields    WName    ${dict_data}[WorkflowName]
        Click Element In VLMS    ${checkbox.selectall.WF}
         Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'ReviewerGroup' in ${dict_data}   
            Swipe Values Between Groups    ${dict_data}[ReviewerGroup]    lstReviewer    lstAssreviewer    btnRAdd
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${rowNo}    Set Variable    2
            ${groups}    Split String    ${dict_data}[ReviewerGroup]    ,
            ${GroupUsers1}    Split String    ${dict_data}[ReviewGroup]    |
            ${splitorder}    Split String    ${dict_data}[Rorder]    ,
            ${splitFRole}    Split String    ${dict_data}[ReviewerFunctionalRole]    ,
            ${splitPeriod}    Split String    ${dict_data}[RWPeriodinDay]    ,
            ${splitFrequency}    Split String    ${dict_data}[RWFrequencyinDay]    ,
            ${splitSerial}    Split String    ${dict_data}[RWSerial/Parallel]    ,
            ${order_count}    Get Length    ${splitorder}
            FOR    ${counter}    IN RANGE    0    ${order_count}
                Wait Until Element Is Visible    //input[@id="grvReview_ctl0${rowNo}_txtGroupUser"]
                Click Element In VLMS    //input[@id="grvReview_ctl0${rowNo}_txtGroupUser"]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Input Text    ${button.system.edit.workflow.searchgroup}    ${groups}[${counter}]
                ${splitgroup}    Split String    ${GroupUsers1}[${counter}]    -
                IF    'Group' == '${splitorder}[${counter}]'
                    Click Element In VLMS    //span[text()="${splitgroup}[0]"]/preceding-sibling::input[contains(@id,"chkGroupSel")]
                     Wait Until Progressbar With IFrame    ${LONG_WAIT}
                    Click Element In VLMS    ${button.system.edit.workflow.submit}
                     Wait Until Progressbar With IFrame    ${LONG_WAIT}
                ELSE
                    Click Element In VLMS    //span[text()="${splitgroup}[0]"]/preceding-sibling::input[contains(@id,"btnExpand")]
                     Wait Until Progressbar With IFrame    ${LONG_WAIT}
                    # ${splitusers}    Split String    ${splitgroup}[1]    ,
                    log    ${GROUP_USERS}
                    ${GrpUsers}    Split String    ${GROUP_USERS}    ,
                    ${user_count}    Get Length    ${GrpUsers}
                    FOR    ${rusers}    IN RANGE    0    ${user_count}
                        Wait Until Element Is Visible    //span[text()="${splitgroup}[0]"]//following::a[contains(@id,"btnSearch")]
                        Click Element In VLMS    //span[text()="${splitgroup}[0]"]//following::a[contains(@id,"btnSearch")]
                        Wait Until Progressbar With IFrame    ${LONG_WAIT}
                        Click Element In VLMS    //span[text()="${splitgroup}[0]"]//following::input[contains(@id,"txtUserSearch")]
                        Wait Until Progressbar With IFrame    ${LONG_WAIT}
                        Clear Element Text    //span[text()="${splitgroup}[0]"]//following::input[contains(@id,"txtUserSearch")]
                        Input Text    //span[text()="${splitgroup}[0]"]//following::input[contains(@id,"txtUserSearch")]    ${GrpUsers}[${rusers}]
                        Wait Until Time    2
                        Click Element In VLMS    //table[contains(@id,"ddlUser")]//span[contains(text(),"${GrpUsers}[${rusers}]")]/preceding-sibling::input[contains(@id,"ddlUser")]
                        Wait Until Progressbar With IFrame    ${LONG_WAIT}
                    END
                    Click Element In VLMS    ${button.system.edit.workflow.submit}
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                END
                Select Value From Dropdown for Select    //select[@id="grvReview_ctl0${rowNo}_ddlFunctionalRole"]    ${splitFRole}[${counter}]
                 Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Input Text    //input[@id='grvReview_ctl0${rowNo}_txtTenure']    ${splitPeriod}[${counter}]
                Input Text    //input[@id='grvReview_ctl0${rowNo}_txtAlert']    ${splitFrequency}[${counter}]
                Select Value From Dropdown    grvReview_ctl0${rowNo}_ddlSerial-container    ${splitSerial}[${counter}]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                ${status}    Evaluate    ${order_count} >= ${rowNo}
                IF    '${status}' == 'True'
                    Click Using Javascript   //input[@id="btnAddRview"]
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                    ${rowNo}    Evaluate    ${rowNo}+1
                END
            END
        END
        IF    'ApproverGroup' in ${dict_data}   
            Swipe Values Between Groups    ${dict_data}[ApproverGroup]    lstApAvailbleUser    lstApAssignUser    btnAAdd
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${rowNo}    Set Variable    2
            ${Agroups}    Split String    ${dict_data}[ApproverGroup]    ,
            ${AGroupUsers}    Split String    ${dict_data}[ApproveGroup]    |
            ${splitAorder}    Split String    ${dict_data}[Aorder]    ,
            ${splitAFRole}    Split String    ${dict_data}[ApproverFunctionalRole]    ,
            ${splitAPeriod}    Split String    ${dict_data}[APRPeriodinDay]    ,
            ${splitAFrequency}    Split String    ${dict_data}[APRFrequencyinDay]    ,
            ${splitASerial}    Split String    ${dict_data}[APSerial/Parallel]    ,
            ${order_Acount}    Get Length    ${splitAorder}
            FOR    ${Acounter}    IN RANGE    0    ${order_Acount}
                Wait Until Element Is Visible    //input[@id="grvApprove_ctl0${rowNo}_txtGroupUser"]
                Click Element In VLMS    //input[@id="grvApprove_ctl0${rowNo}_txtGroupUser"]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Input Text    ${button.system.edit.workflow.searchgroup}    ${Agroups}[${Acounter}]
                ${splitAgroup}    Split String    ${AGroupUsers}[${Acounter}]    -
                IF    'Group' == '${splitAorder}[${Acounter}]'
                    Click Element In VLMS    //span[text()="${splitAgroup}[0]"]/preceding-sibling::input[contains(@id,"chkGroupSel")]
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                    Click Element In VLMS    ${button.system.edit.workflow.submit}
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                ELSE
                    Click Element In VLMS    //span[text()="${splitAgroup}[0]"]/preceding-sibling::input[contains(@id,"btnExpand")]
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                    ${splitAusers}    Split String    ${splitAgroup}[1]    ,
                    ${user_count}    Get Length    ${splitAusers}
                    FOR    ${ausers}    IN RANGE    0    ${user_count}
                        Wait Until Element Is Visible    //span[text()="${splitAgroup}[0]"]//following::a[contains(@id,"btnSearch")]
                        Click Element In VLMS    //span[text()="${splitAgroup}[0]"]//following::a[contains(@id,"btnSearch")]
                        Wait Until Progressbar With IFrame    ${LONG_WAIT}
                        Click Element In VLMS    //span[text()="${splitAgroup}[0]"]//following::input[contains(@id,"txtUserSearch")]
                        Wait Until Progressbar With IFrame    ${LONG_WAIT}
                        Clear Element Text    //span[text()="${splitAgroup}[0]"]//following::input[contains(@id,"txtUserSearch")]
                        Input Text    //span[text()="${splitAgroup}[0]"]//following::input[contains(@id,"txtUserSearch")]    ${splitAusers}[${ausers}]
                        Wait Until Progressbar With IFrame    ${LONG_WAIT}
                        Click Element In VLMS    //table[contains(@id,"ddlUser")]//span[contains(text(),"${splitAusers}[${ausers}]")]/preceding-sibling::input[contains(@id,"ddlUser")]
                        Wait Until Progressbar With IFrame    ${LONG_WAIT}
                    END
                    Click Element In VLMS    ${button.system.edit.workflow.submit}
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                END
                Select Value From Dropdown for Select    //select[@id="grvApprove_ctl0${rowNo}_ddlFunctionalRole"]    ${splitAFRole}[${Acounter}]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Input Text    //input[@id='grvApprove_ctl0${rowNo}_txtTenure']    ${splitAPeriod}[${Acounter}]
                Input Text    //input[@id='grvApprove_ctl0${rowNo}_txtAlert']    ${splitAFrequency}[${Acounter}]
                Select Value From Dropdown    grvApprove_ctl0${rowNo}_ddlSerial-container    ${splitASerial}[${Acounter}]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                ${status}    Evaluate    ${order_Acount} >= ${rowNo}
                IF    '${status}' == 'True'
                    Click Element In VLMS    //input[@id="btnAddApprove"]
                    ${rowNo}    Evaluate    ${rowNo}+1
                END
            END
        END
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${dict_data}[WorkflowName] Workflow has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Select Value From Dropdown for Select
    [Arguments]    ${dropdown_name}    ${dropdown_value}
    [Documentation]    This keyword is used to select value from a dropdown
    Wait Until Element Is Visible    ${dropdown_name}    ${MEDIUM_WAIT}    ${dropdown_name} dropdown is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Element Is Clickable And Click    ${dropdown_name}    2
    ${dropdown.common.select.newvalue}    Update Dynamic Value    (${dropdown_name}//option[contains(text(),'replaceText')])[1]    ${dropdown_value}
    Wait Until Element Is Visible    ${dropdown.common.select.newvalue}    ${MEDIUM_WAIT}    ${dropdown_value} is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${dropdown.common.select.newvalue}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Create Form prerequsite
    [Arguments]    ${dic_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Form
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${button_create}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${rows}   Get Length    ${dic_data}
    FOR    ${key}    IN RANGE    0   ${rows}
        ${dict_data}    Set Variable    ${dic_data}[${key}]
        IF    '${dict_data}[FormType]'=='Standard Form'     Standard form creation prerequisite    ${dict_data}   ${user_name}    ${password}
        IF   '${dict_data}[FormType]'=='Exception Form'     Exception form creation prerequiste    ${dict_data}   ${user_name}    ${password}
        IF    '${dict_data}[FormType]'=='Framework Form'    Framework and Project Form creation with Textbox Control     ${dict_data}   ${user_name}    ${password}
        IF    '${dict_data}[FormType]'=='Project Form'    Framework and Project Form creation with Textbox Control     ${dict_data}   ${user_name}    ${password}
        IF    '${dict_data}[FormType]'=='Internal Process Map'    IPM form cration for prerequiste    ${dict_data}   ${user_name}    ${password}
        IF    '${dict_data}[FormType]'=='Requirement Table'    Requirement Table Form creation    ${dict_data}
        IF    '${dict_data}[FormType]'=='Qualification Service Request Form'    Qualification Service Request form creation prerequisite    ${dict_data}   ${user_name}    ${password}
        IF    '${dict_data}[FormType]'=='Release Summary'    Release Summary Form Creation    ${dict_data}
        IF    'Button' in ${dict_data}    Select Submit/Reset Button    ${dict_data}[Button]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${dict_data}[FormName] Form has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Drag And Drop Field Types To Form Field Details Grid_Prerequisite
    [Arguments]    ${field_type}    ${cell_index}
    [Documentation]    This Keyword is used to Verify Field Types in Control Creation in Create Form Screen.
    ${label.system.create.form.add_controls.control_creation.newfield}    Update Dynamic Value    ${label.system.create.form.add_controls.control_creation.fields}    ${field_type}
    Wait Until Element Is Visible    ${label.system.create.form.add_controls.control_creation.newfield}    ${LONG_WAIT}    ${field_type} is not visible after waiting ${SHORT_WAIT} seconds
    ${textbox.system.create.form.add_controls.control_creation.form_field_details.newcell}    Update Dynamic Value    ${textbox.system.create.form.add_controls.control_creation.form_field_details.cell}    ${cell_index}
    Drag And Drop    ${label.system.create.form.add_controls.control_creation.newfield}    ${textbox.system.create.form.add_controls.control_creation.form_field_details.newcell}

Add Settings To Form Fields_Prerequisite
    [Arguments]    ${form_data}
    [Documentation]    This Keyword is used to Add Settings To Form Fields
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${icon.system.create.form.add_controls.control_creation.field.newsettings}    Update Dynamic Value    ${icon.system.create.form.add_controls.control_creation.field.settings}    ${form_data}[CellIndex]
    Wait Until Element Is Visible    ${icon.system.create.form.add_controls.control_creation.field.newsettings}    ${MEDIUM_WAIT}    Settings Icon is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${icon.system.create.form.add_controls.control_creation.field.newsettings}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Label' in ${form_data}    Enter Text In Mandatory Fields    LabelValue    ${form_data}[Label]
        Select Value For Radio Button    rdoRequiredNo    ${form_data}[Textbox Mandatory]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Textbox Translation' in ${form_data}    Select Value For Radio Button    tbTransNotRequired    ${form_data}[Textbox Translation]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Double Click Element       //*[@id="txtLength"]
        Input Text    //*[@id="txtLength"]    ${form_data}[Textbox Length]
    IF    'HelpText' in ${form_data}
        Select Frame    ${iframe.system.create.form.control_creation.settings.helptext}
        Input Text    ${textbox.system.create.form.control_creation.settings.helptext}    ${form_data}[HelpText]
        Switch To Parent Frame
    END
      Click Element In VLMS   //input[@id="btnSaveSettings"]
      Wait Until Progressbar With IFrame    ${LONG_WAIT}


Control Creation For Qualification Service Request
    [Arguments]    ${form_data}
    [Documentation]    This Keyword is used to Add Settings To Form Fields
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${icon.system.create.form.add_controls.control_creation.field.newsettings}    Update Dynamic Value    ${icon.system.create.form.add_controls.control_creation.field.settings}    ${form_data}[CellIndex]
    Wait Until Element Is Visible    ${icon.system.create.form.add_controls.control_creation.field.newsettings}    ${MEDIUM_WAIT}    Settings Icon is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${icon.system.create.form.add_controls.control_creation.field.newsettings}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Label' in ${form_data}    Enter Text In Mandatory Fields    LabelValue    ${form_data}[Label]
        Select Value For Radio Button    rdoRequiredNo    ${form_data}[Textbox Mandatory]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Textbox Translation' in ${form_data}    Select Value For Radio Button    tbTransNotRequired    ${form_data}[Textbox Translation]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Double Click Element       //*[@id="txtLength"]
        Input Text    //*[@id="txtLength"]    ${form_data}[Textbox Length]
    IF    'HelpText' in ${form_data}
        Select Frame    ${iframe.system.create.form.control_creation.settings.helptext}
        Input Text    ${textbox.system.create.form.control_creation.settings.helptext}    ${form_data}[HelpText]
        Switch To Parent Frame
    END
    Scroll To Element    //input[@id="btnSaveSettings"]
    wait until time    1
    IF    'TagUsage' in ${form_data}    Select Value For Radio Button    rdoTageUsageYes    ${form_data}[TagUsage]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'PrintLabel' in ${form_data}    Select Value From Dropdown    ddlPrintLabel-container    ${form_data}[PrintLabel]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS   //input[@id="btnSaveSettings"]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}      

Add Settings To Form Fields for prerequiste
    [Arguments]    ${form_data}    ${cell values}    
    [Documentation]    This Keyword is used to Add Settings To Form Fields
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${icon.system.create.form.add_controls.control_creation.field.newsettings}    Update Dynamic Value    ${icon.system.create.form.add_controls.control_creation.field.settings}    ${cell values}
    Wait Until Element Is Visible    ${icon.system.create.form.add_controls.control_creation.field.newsettings}    ${MEDIUM_WAIT}    Settings Icon is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${icon.system.create.form.add_controls.control_creation.field.newsettings}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Label' in ${form_data}    Enter Text In Mandatory Fields    LabelValue    ${form_data}[Label]
      Select Value For Radio Button    rdoRequiredNo    ${form_data}[Textbox Mandatory]
      Wait Until Progressbar With IFrame    ${LONG_WAIT}
      IF    'Textbox Translation' in ${form_data}    Select Value For Radio Button    tbTransNotRequired    ${form_data}[Textbox Translation]
      Wait Until Progressbar With IFrame    ${LONG_WAIT}
      Double Click Element       //*[@id="txtLength"]
       Input Text    //*[@id="txtLength"]    ${form_data}[Textbox Length]
    IF    'HelpText' in ${form_data}
        Select Frame    ${iframe.system.create.form.control_creation.settings.helptext}
        Input Text    ${textbox.system.create.form.control_creation.settings.helptext}    ${form_data}[HelpText]
        Switch To Parent Frame
    END
       Click Element In VLMS   //input[@id="btnSaveSettings"]
      Wait Until Progressbar With IFrame    ${LONG_WAIT}    

Enter The Details To Create A New Content_Prereuisite
    [Arguments]    ${content_type_data}    ${User}    ${USER_PASSWORD}
    [Documentation]    This Is To Enter The Details To Create The Content
    ${count}    Get Length    ${content_type_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${dict_data}    Set Variable    ${content_type_data}[${key}]
        ${content_type_list}    Set Variable    ${dict_data}[ContentTypeName]
        ${content_type_prefix}    Set Variable    ${dict_data}[PrefixName]
        ${content_type_function}    Set Variable    ${dict_data}[ContentFunction]
        ${count}    Get Length    ${content_type_list}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter The Details Content_Prerequisite    ${content_type_list}    ${content_type_prefix}    ${content_type_function}    ${dict_data}     ${User}    ${USER_PASSWORD}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Enter The Details Content_Prerequisite
    [Arguments]    ${content_type_list}    ${content_type_prefix}    ${content_type_function}    ${content_type_data}    ${User}    ${USER_PASSWORD}
    [Documentation]    This Is To Enter The Details To Create The Content
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    txtTypeName    ${SHORT_WAIT}
    Enter Text In Mandatory Fields    TypeName    ${content_type_list}      
    Wait Until Element Is Visible    txtPrefix    ${SHORT_WAIT}
    Enter Text In Mandatory Fields    Prefix    ${content_type_prefix} 
    Wait Until Element Is Visible    select2-ddlValType-container    ${SHORT_WAIT}
    Select Value From Dropdown    select2-ddlValType-container    ${content_type_function}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EffectDate' in ${content_type_data}    Select Value For Radio Button    EffDt    ${content_type_data}[EffectDate]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # Javascript Click   ${button.department.create.submit}
    Select Submit/Reset Button    ${content_type_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite   ${User}    ${User_password}    Submit    ${content_type_data}[Reason]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Verify Confirmation Popup    ${content_type_list} content type has been created    ${content_type_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Create Department
    [Arguments]    ${content_type_data}
    [Documentation]    This is to enter the details to create the department
    ${count}    Get Length    ${content_type_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${department_data}    Set Variable    ${content_type_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    //span[@id="lblCreateDepartment"]    ${SHORT_WAIT}
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    select2-ddlSite-container    ${SHORT_WAIT}
        IF    '${status}' == 'True'
            Select Value From Dropdown    select2-ddlSite-container    ${SITE_NAME}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Text In Mandatory Fields    boxDepartmentName     ${department_data}[DepartmentName]
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.department.create.submit}
        IF    '${status}' == 'False'    Javascript Click    ${button.department.create.submit}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${department_data}[DepartmentName] Department has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Create Job Title
    [Arguments]    ${content_type_data}
    [Documentation]    This is to enter the details to create the Job Title
    ${count}    Get Length    ${content_type_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${title_data}    Set Variable    ${content_type_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    //span[@id="lblCreateTitle"]    ${SHORT_WAIT}
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    select2-ddlSite-container    ${SHORT_WAIT}
        IF    '${status}' == 'True'
            Select Value From Dropdown    select2-ddlSite-container    ${SITE_NAME}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Text In Mandatory Fields    boxTitleName     ${title_data}[TitleName]
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.department.create.submit}
        IF    '${status}' == 'False'    Javascript Click    ${button.department.create.submit}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${title_data}[TitleName] Job Title has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Save Questions And Answers In Section_Prerequisite
    [Arguments]    ${questions}    ${answers}
    [Documentation]    Its is used to save the questions and answers in the define question section
    ${splitted_questions}    Split String    ${questions}    ,
    ${splitted_questions_count}    Get Length    ${splitted_questions}
    FOR    ${question_key}    IN RANGE    0    ${splitted_questions_count}
        ${question_and_questionprefix}    Split String    ${splitted_questions}[${question_key}]    -
        ${question}    Set Variable    ${question_and_questionprefix}[1]
        ${questionprefix}    Set Variable    ${question_and_questionprefix}[0]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Input Text    ${textbox.system.create.decision_tree.section.question}    ${question}
        Input Text    ${textbox.system.create.decision_tree.section.question_prefix}    ${questionprefix}
        ${splitted_answers}    Split String    ${answers}    |
        Enter Multiple Answers_Prerequisite    ${splitted_answers}[${question_key}]
        Click Button In VLMS    Save
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${label.system.create.decision_tree.section.newquestion}    Update Dynamic Values    ${label.system.create.decision_tree.section.question}    ${questionprefix}    ${question}
        Wait Until Element Is Visible    ${label.system.create.decision_tree.section.newquestion}
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END

Enter Multiple Answers_Prerequisite
    [Arguments]    ${answers}
    [Documentation]    It is used to enter multiple answers to each question
    ${splitted_answers}    Split String    ${answers}    ,
    ${splitted_answers_count}    Get Length    ${splitted_answers}
    FOR    ${answer_key}    IN RANGE    0    ${splitted_answers_count}
        ${updated_answer_key}    Evaluate    ${answer_key}+2
        ${updated_answer_key}    Convert To String    ${updated_answer_key}
        ${textbox.system.create.decision_tree.newanswer}    Update Dynamic Value    ${textbox.system.create.decision_tree.answer}    ${updated_answer_key}
        Wait Until Element Is Visible    ${textbox.system.create.decision_tree.newanswer}    ${MEDIUM_WAIT}    Answer input textbox is not visible after waiting ${MEDIUM_WAIT} seconds
        Scroll Element Into View    ${textbox.system.create.decision_tree.newanswer}
        Input Text    ${textbox.system.create.decision_tree.newanswer}    ${splitted_answers}[${answer_key}]
        IF    ${answer_key}+1<${splitted_answers_count}
            Click Element In VLMS    ${link.system.create.decision_tree.section.answer.add}
        END
    END

Add Manual Content Library_Prerequisite
    [Arguments]    ${tab_name}    ${entity}    ${content_library}
    [Documentation]    It is used to add content library in define action tab
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.library_frame.screen}
    ${button.content_library.newtabs}    Update Dynamic Value    ${button.content_library.tabs}    ${tab_name}
    Wait Until Element Is Visible    ${button.content_library.newtabs}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.content_library.newtabs}
    ${label.content_library.select_doc.newvalue}    Update Dynamic Value    ${label.content_library.select_doc.value.pre}    ${entity}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${dropdown.content_library.select_doc.select}    ${MEDIUM_WAIT}
    IF    '${status}'=='True'
        Click Element In VLMS    ${dropdown.content_library.select_doc.select}
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.content_library.select_doc.newvalue}    ${MEDIUM_WAIT}
        IF    '${status}'=='False'
            Click Element In VLMS    ${dropdown.content_library.select_doc.select}
        END
    ELSE
        Click Element In VLMS    ${dropdown.content_library.generic.select}
    END
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.content_library.select_doc.newvalue}    ${MEDIUM_WAIT}
    IF    '${status}'=='True'
        Click Element In VLMS    ${label.content_library.select_doc.newvalue}
        ${checkbox.content_library.newselect}    Update Dynamic Value    ${checkbox.content_library.select.pre}    ${content_library}
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${checkbox.content_library.newselect}    ${MEDIUM_WAIT}
        IF    '${status}'=='False'
            Click Element In VLMS    ${label.content_library.select_doc.newvalue}
        END
    END
    ${checkbox.content_library.newselect}    Update Dynamic Value    ${checkbox.content_library.select.pre}    ${content_library}
    Wait Until Element Is Visible    ${checkbox.content_library.newselect}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${checkbox.content_library.newselect}
    Click Button In VLMS    Add
    Unselect Frame
    Wait Until Progressbar    ${LONG_WAIT}
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.library_frame.screen}
    Click Button In VLMS    Save

Add Generic based Content Library_Prerequisite
    [Arguments]    ${decision_tree_data}    ${tab_name}    ${content_library}
    [Documentation]    It is used to add content library in define action tab
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.library_frame.screen}
    ${button.content_library.newtabs}    Update Dynamic Value    ${button.content_library.tabs}    ${tab_name}
    Wait Until Element Is Visible    ${button.content_library.newtabs}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.content_library.newtabs}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${dropdown.content_library.select_doc.select}    ${MEDIUM_WAIT}
    IF    '${status}'=='True'
        Click Element In VLMS    ${dropdown.content_library.select_doc.select}
    ELSE
        Click Element In VLMS    ${dropdown.content_library.generic.select}
        ${Content.Libraray.Selection}    Update Dynamic Value    ${label.content.libraray.slection}    ${decision_tree_data}[ContentLibraryGroup]
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${Content.Libraray.Selection}    ${MEDIUM_WAIT}
        IF    '${status}'=='True'
            Click Element In VLMS    ${Content.Libraray.Selection}
            ${checkbox.content_library.newselect}    Update Dynamic Value    ${checkbox.content_library.select.pre}    ${content_library}
            ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${checkbox.content_library.newselect}    ${SHORT_WAIT}
            IF    '${status}'=='False'
                Click Element In VLMS    ${Content.Libraray.Selection}
                Wait Until Time    2
            END
        END
    END
    ${checkbox.content_library.newselect}    Update Dynamic Value    ${checkbox.content_library.select.pre}    ${content_library}
    Wait Until Element Is Visible    ${checkbox.content_library.newselect}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${checkbox.content_library.newselect}
    Click Button In VLMS    Add
    Wait Until Time    2
    Click Button In VLMS    Save    

Create Site
    [Arguments]    ${trace_data}
    [Documentation]    This Keyword is used to creat Site on System Manager
    ${count}    Get Length    ${trace_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${site_data}    Set Variable    ${trace_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.config.create.sitename}    ${MEDIUM_WAIT}
        Input Text    ${textbox.config.create.sitename}    ${SITE_NAME}
        Input Text    ${textbox.config.create.siteprefix}    ${SITE_PREFIX}
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${SITE_NAME} Site has been created.    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Get Entity Type ID
    [Documentation]    This keyword is used to get the entity type id
    Wait Until Element Is Visible    ${label.system.create.entity_type}    ${MEDIUM_WAIT}    Create Entity type page is not visible after waiting ${MEDIUM_WAIT} seconds
    ${actual_entity_type_id}    Get Text    ${label.system.create.entity_type_code}
    ${updated_entity_type_id}    Remove String    ${actual_entity_type_id}    <    >
    ${ENTITY_TYPE_ID}    Set Variable    ${updated_entity_type_id}
    Set Suite Variable    ${ENTITY_TYPE_ID}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Enter Pre-requisite Details In Create Entity Type_Prerequisite
    [Arguments]    ${system_entity_data}
    [Documentation]    This keyword is used to enter pre-requisite details in create entity type
    Log    ${system_entity_data}[TaskType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TaskType' in ${system_entity_data}    Select Value For Radio Button    DocType    ${system_entity_data}[TaskType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectEntityType' in ${system_entity_data}    Select Value From Dropdown    ddlRevisedEntType    ${system_entity_data}[SelectEntityType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EntityTypeName' in ${system_entity_data}    Input Text    ${textbox.system.create.entity_type}    ${system_entity_data}[EntityTypeName]
    IF    'Prefix' in ${system_entity_data}    Input Text    ${textbox.system.create.entity.prefix}    ${system_entity_data}[Prefix]
    # Select Value For Radio Button    rbtEntConfigManual    rbtEntConfigManual
    IF    'EntityNoType' in ${system_entity_data} or '${system_entity_data}[EntityNoType]'=='rbtEntConfigManual'
        Select Value For Radio Button    rbtEntConfigManual    ${system_entity_data}[EntityNoType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'DepartmentRequired' in ${system_entity_data}    Select Value For Radio Button    DepartmentReq    ${system_entity_data}[DepartmentRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'VersioningRequired' in ${system_entity_data}    Select Value For Radio Button    VerReq    ${system_entity_data}[VersioningRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'VersionFormat' in ${system_entity_data}    Select Value From Dropdown    ddlVersionFormat    ${system_entity_data}[VersionFormat]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EntityFormType' in ${system_entity_data}    Select Value From Dropdown    EntTypeSelect-container    ${system_entity_data}[EntityFormType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Create Trace Model Page_Prerequisite
    [Documentation]    This Keyword is used to Navigate To Create Trace Model Page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    Content    Create    Trace Model    Select Trace Model to Develop    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Trace Model Title And Select Content Types_Prerequisite
    [Arguments]    ${trace_data}
    [Documentation]    This Keyword is used to Enter Trace Model Title And Select Content Types
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TraceModelTitle' in ${trace_data}    Enter Text In Mandatory Fields    Title    ${trace_data}[TraceModelTitle]
    Wait Until Element Is Visible    ${label.create.trace_model.header_id}    ${MEDIUM_WAIT}    Trace model header is not visible after waiting ${MEDIUM_WAIT} seconds
    ${trace_model_id}    Get Text    ${label.create.trace_model.header_id}
    ${TRACE_MODEL_NO}    Remove String    ${trace_model_id}    <    >
    IF    'Description' in ${trace_data}    Enter Text In Mandatory Fields    Description   ${trace_data}[Description]
    IF    'TargetDateType' in ${trace_data}
        Click Calendar Icon In Vlms    ${icon.create_trace_model.calendar}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Target Date    ${trace_data}[TargetDateType]    txtTargetDt    txtTargetDt_DrpPnl_Calendar1_506    txtTargetDt_DrpPnl_Calendar1_504    ${trace_data}[Year]    ${trace_data}[Month]    ${trace_data}[Date]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'SelectContentTypes' in ${trace_data}   Swipe Values Between Groups    ${trace_data}[SelectContentTypes]    lstAvailbleValidationType    lstSelectedValidationType    btnAddValidation
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DeselectContentTypes' in ${trace_data}   Swipe Values Between Groups    ${trace_data}[DeselectContentTypes]    lstSelectedValidationType    lstAvailbleValidationType    btnRemoveValidation
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ContentLibrary' in ${trace_data}    Select Value For Radio Button    TestFnReq    ${trace_data}[ContentLibrary]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'OrderButton' in ${trace_data}    Click Button In VLMS    ${trace_data}[OrderButton]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    @{SELECTED_LIST}    Get Selected List Labels    ${label.content.create.trace_model.selected_content_types}
    Set Suite Variable    @{SELECTED_LIST}
    ${SELECTED_CT_VALUES}    Create Dictionary
    FOR    ${key}    IN   @{SELECTED_LIST}
        ${label.content.create.trace_model.screen.newselected_content_types}    Update Dynamic Value    ${label.content.create.trace_model.screen.selected_content_types}    ${key}
        ${value}    Get Value    ${label.content.create.trace_model.screen.newselected_content_types}
        Set To Dictionary    ${SELECTED_CT_VALUES}    ${key}    ${value}
    END
    Set Suite Variable    ${SELECTED_CT_VALUES}
    Set Test Variable    ${TRACE_MODEL_NO}
    ${EXPECTED_MESSAGE}    Set Variable    ${trace_data}[TraceModelTitle] Trace Model ${TRACE_MODEL_NO} has been created
    RETURN    ${EXPECTED_MESSAGE}

Create Trace Model and Bind Task
    [Arguments]    ${trace_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Trace Model
    ${count}    Get Length    ${trace_data}
    FOR    ${key}    IN RANGE    1    ${count}
        ${dict_data}    Set Variable    ${trace_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To Create Trace Model Page_Prerequisite
        ${EXPECTED_MESSAGE}    Enter Trace Model Title And Select Content Types_Prerequisite    ${dict_data}
        Wait Until Element Is Visible    ${img.content.create.trace_model}    ${LONG_WAIT}    Trace Model Image is not visible after waiting ${LONG_WAIT} seconds
        Log Actual And Expected Results    "Trace Model" image with check boxes as matrix structure is Displayed    "Trace Model" image with check boxes as matrix structure should be populated
        Verify Selected Content Types In Trace Model_Prerequisite
        IF    'CheckboxList' in ${dict_data}    Select Checkboxes In Trace Model    ${dict_data}[CheckboxList]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Approval' in ${dict_data}    Select Value For Radio Button    ApprovReq    ${dict_data}[Approval]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${dict_data}[Approval]'=='rdoAppYes'
            IF    'Workflow' in ${dict_data}    Select Value From Dropdown    ddlWorkflow    ${dict_data}[Workflow]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Comments' in ${dict_data}    Enter Text In Mandatory Fields    Comment    ${dict_data}[Comments]
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To Create Bind Task Page_Prerequisite
        ${EXPECTED_MESSAGE}    Create Bind Task_Prerequisite    ${dict_data}    ${TRACE_MODEL_NO}    ${USER}    ${USER_PASSWORD}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Navigate To Create Bind Task Page_Prerequisite
    [Documentation]    This Keyword is used to Navigate To Create Bind Task Page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    System    Bind    Bind Task    Select Bind Task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Create Bind Task_Prerequisite
    [Arguments]    ${trace_data}    ${trace_model_no}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Bind Task
    Select Trace Model And Select Entities_Prerequisite    ${trace_data}    ${trace_model_no}
    Wait Until Element Is Visible    ${label.create.bind_task.header_id}    ${MEDIUM_WAIT}    Bind task header is not visible after waiting ${MEDIUM_WAIT} seconds
    ${bind_task_id}    Get Text    ${label.create.bind_task.header_id}
    ${BIND_TASK_NO}    Remove String    ${bind_task_id}    <    >
    Set Test Variable    ${BIND_TASK_NO}
    IF    'WorkFlow' in ${trace_data}    Select Value From Dropdown    WorkFlow    ${trace_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteTaskFor' in ${trace_data}    Select Value From Dropdown    WorkflowTransfer    ${trace_data}[RouteTaskFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${trace_data}    Enter Text In Mandatory Fields    Comment    ${trace_data}[Comments]
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Bind Task - ${trace_data}[TraceModelTitle] for ${BIND_TASK_NO} has been created
    RETURN    ${EXPECTED_MESSAGE}

Select Trace Model And Select Entities_Prerequisite
    [Arguments]    ${trace_data}    ${trace_model_no}
    [Documentation]    This Keyword is used to Select Trace Model And Select Entities
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TaskType' in ${trace_data}    Select Value For Radio Button    TaskType    ${trace_data}[TaskType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Bind' in ${trace_data}    Select Value From Dropdown    AssociateType    ${trace_data}[Bind]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ActivityType' in ${trace_data}    Select Value For Radio Button    ValPlan    ${trace_data}[ActivityType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'BindTaskName' in ${trace_data}    Enter Text In Mandatory Fields    AssociateEntityName    ${trace_data}[BindTaskName]
    Select Dropdown Value With Partial Text   DefaultTracebility    ${trace_model_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${img.content.create.trace_model}    ${LONG_WAIT}    Trace Model Image is not visible after waiting ${LONG_WAIT} seconds
    IF    'AssociateWith' in ${trace_data}    Select Value For Radio Button    TraceFor    ${trace_data}[AssociateWith]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Entity/Entity_Type' in ${trace_data}    Select Value For Radio Button    ${trace_data}[Entity/Entity_Type]    ${trace_data}[Entity/Entity_Type]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Entity/EntityType' in ${trace_data}    Select Entity/Entity Type Using Filter    ${trace_data}[Entity/EntityType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Selected Content Types In Trace Model_Prerequisite
    [Documentation]    This keyword is used to Verify Selected Content Types In Trace Model
    FOR    ${key}    IN   @{SELECTED_LIST}
        ${key}    Replace String    ${key}    ${SPACE}    ^
        ${label.content.create.trace_model.image.newselected_doc_type}    Update Dynamic Value    ${label.content.create.trace_model.image.selected_doc_type}    ${key}
        Wait Until Element Is Visible    ${label.content.create.trace_model.image.newselected_doc_type}    ${MEDIUM_WAIT}    ${key} is not visible after waiting ${MEDIUM_WAIT} seconds
    END

Select Checkboxes In Trace Model
    [Arguments]    ${checkbox_list}
    [Documentation]    This Keyword is used to Select Checkboxes In Trace Model and Store the selected checkboxes list
    @{MAPPED_CONTENT_TYPES}    Create List
    @{check_list}    Split String    ${checkbox_list}    |
    FOR    ${key}    IN    @{check_list}
        @{map_docs}    Split String    ${key}    &
        ${x_axis_doc}    Set Variable    ${map_docs}[0]
        ${y_axis_doc}    Set Variable    ${map_docs}[1]
        ${x_axis_doc1}    Set Variable    ${x_axis_doc}-Content Library
        IF  '${x_axis_doc1}'=='${y_axis_doc}'
            ${x_axis_value1}    Get From Dictionary    ${SELECTED_CT_VALUES}    ${x_axis_doc}
            ${id_value}    Set Variable    ${x_axis_value1}_${x_axis_value1}T
            ${checkbox.create_tracemodel.image.newcontent_type_checkbox}    Update Dynamic Value    ${checkbox.create_tracemodel.map.content_library_type}    ${id_value}
            Select Checkbox    ${checkbox.create_tracemodel.image.newcontent_type_checkbox}
            ${value}    Get Element Attribute    ${checkbox.create_tracemodel.image.newcontent_type_checkbox}    id
            Append To List    ${MAPPED_CONTENT_TYPES}    ${value}
        ELSE
            ${x_axis_value}    Get From Dictionary    ${SELECTED_CT_VALUES}    ${x_axis_doc}
            ${y_axis_value}    Get From Dictionary    ${SELECTED_CT_VALUES}    ${y_axis_doc}
            ${id_value1}    Set Variable    ${x_axis_value}_${y_axis_value}
            ${id_value2}    Set Variable    ${y_axis_value}_${x_axis_value}
            ${checkbox.create_tracemodel.image.newmapping_checkbox}    Update Dynamic Values    ${checkbox.create_tracemodel.map.content_types}    ${id_value1}    ${id_value2}
            Select Checkbox    ${checkbox.create_tracemodel.image.newmapping_checkbox}
            ${value}    Get Element Attribute    ${checkbox.create_tracemodel.image.newmapping_checkbox}    id
            Append To List    ${MAPPED_CONTENT_TYPES}    ${value}
        END
    END
    Set Suite Variable    @{MAPPED_CONTENT_TYPES}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Navigate To Create Trace Matrix Page_Prerequisite
    [Documentation]    This Keyword is used to Navigate To Create Trace Matrix Page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    Content    Create    Trace Matrix    Select Trace Matrix to Develop
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Create Trace Matrix_Prereuisite
    [Arguments]    ${tracematrix_data}    ${USER}    ${USER_PASSWORD}
    [Documentation]    This keyword is used to enter data to create Trace Matrix
    ${count}    Get Length    ${tracematrix_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${dict_data}    Set Variable    ${tracematrix_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To Create Trace Matrix Page_Prerequisite
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Trace Matrix
        Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Trace Matrix page is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    'TraceAs' in ${dict_data}    Select Value For Radio Button    TraceAs    ${dict_data}[TraceAs]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'SelectEntity' in ${dict_data}    Select Value From Table Dropdown    ${dict_data}[SelectEntity]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${trace_matrix_id}    Get Text    ${label.create.trace_model.header_id}
        ${TRACEMATRIX_NO}    Remove String    ${trace_matrix_id}    <    >
        Set Test Variable    ${TRACEMATRIX_NO}
        IF    'TraceModel' in ${dict_data}
            Select Dropdown Value With Partial Text    select2-ddlTraceDesignList-container    ${dict_data}[TraceModel]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'TraceMatrixTitle' in ${dict_data}    Enter Text In Mandatory Fields    Title    ${dict_data}[TraceMatrixTitle]
        IF    'Description' in ${dict_data}    Enter Comments/Description    txtDescription    ${dict_data}[Description]
        IF    'TargetDate' in ${dict_data}
            Wait Until Element Is Visible    ${button.content.create.tracematrix.calendar}    ${MEDIUM_WAIT}
            Click Calendar Icon In Vlms    ${button.content.create.tracematrix.calendar}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Target Date    ${dict_data}[TargetDate]    txtTargetDt    txtTargetDt_DrpPnl_Calendar1_506    txtTargetDt_DrpPnl_Calendar1_504    ${dict_data}[Year]    ${dict_data}[Month]    ${dict_data}[Date]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF   'SelectAllCheckbox' in ${dict_data}    Select Checkbox    ${checkbox.content.create.tracematrix.documentmapping}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'SelectDocuments' in ${dict_data}    Select Documents Under Document Mapping Grid_Prerequisite    ${dict_data}[SelectDocuments]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'SaveButton' in ${dict_data}    Click Button In VLMS    ${dict_data}[SaveButton]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${label.content.create.newtracematrix}    Update Dynamic Value    ${label.content.create.tracematrix}    ${dict_data}[AlertMSgOption]
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.content.create.newtracematrix}    ${MEDIUM_WAIT}
        IF    '${status}'=='True'    Unselect Unmapped Documents_Prerequisite    ${dict_data}
        ${expected_msg}    Set Variable    Document Positioning for ${TRACEMATRIX_NO} trace matrix has been saved
        ${EXPECTED_MESSAGE}    Set Variable    ${expected_msg}
        Set Test Variable    ${EXPECTED_MESSAGE}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${dict_data}[SucessMessageOption]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.content.create.trace_matrix.save_docs.trace_matrix}    ${MEDIUM_WAIT}    Trace Matrix button is not visible after waiting ${MEDIUM_WAIT} seconds
        ${selected_docs_list}    Get List Of Selected Documents Under Requirements And Executable Tabs_Prerequisite
        Click Element In VLMS    ${button.content.create.trace_matrix.save_docs.trace_matrix}
        Click Navigation Buttons In Screen    Close
        Verify Trace Matrix Screen Is Displayed_Prerequisite
        ${EXPECTED_SUCCESSMESSAGE}    Submit Trace Matrix_Prerequisite    ${dict_data}    ${USER}    ${USER_PASSWORD}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${EXPECTED_SUCCESSMESSAGE}    ${dict_data}[SucessMessageOption]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Verify Trace Matrix Screen Is Displayed_Prerequisite
    [Documentation]    This keyword is used to Verify Trace Matrix screen is displayed.
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Trace Matrix
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Trace Matrix page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Get List Of Selected Documents Under Requirements And Executable Tabs_Prerequisite
    [Documentation]    This keyword is used to Get List Of Selected Documents Under Requirements And Executable Tabs in Trace Matrix Screen
    ${count}    Get Element Count    ${checkbox.content.create.trace_matrix.selected_documents}
    @{selected_docs_list}    Create List
    FOR    ${index}    IN RANGE    1    ${count}+1
        ${value}    Get Text    (${checkbox.content.create.trace_matrix.selected_documents})[${index}]
        Append To List    ${selected_docs_list}    ${value}
    END
    RETURN    ${selected_docs_list}

Submit Trace Matrix_Prerequisite
    [Arguments]    ${tracematrix_data}    ${user_name}    ${password}
    [Documentation]    It is used to Submit the Trace Matrix
    IF    'Approval' in ${tracematrix_data}    Select Value For Radio Button    ApprovReq    ${tracematrix_data}[Approval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${tracematrix_data}[Approval]'=='rdoAppYes'
        IF    'Workflow' in ${tracematrix_data}    Select Value From Dropdown    ddlWorkflow    ${tracematrix_data}[Workflow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Comments' in ${tracematrix_data}    Enter Comments/Description    txtComments    ${tracematrix_data}[Comments]
    IF    'Button' in ${tracematrix_data}    Select Submit/Reset Button    ${tracematrix_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'eSign' in ${tracematrix_data}    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESSMESSAGE}    Set Variable    ${tracematrix_data}[TraceMatrixTitle] Trace Matrix ${TRACEMATRIX_NO} has been created
    RETURN    ${EXPECTED_SUCCESSMESSAGE}

Select Documents Under Document Mapping Grid_Prerequisite
    [Arguments]    ${documents_list}
    [Documentation]    This key word is used to Select Documents Under Document Mapping Grid to create trace matrix
    Wait Until Element Is Visible    ${button.content.save}    ${MEDIUM_WAIT}    Save Draft button is not visible after waiting ${MEDIUM_WAIT} seconds
    Scroll Element Into View    ${button.content.save}
    @{doc_list_to_map}    Split String    ${documents_list}    ,
    FOR    ${key}    IN    @{doc_list_to_map}
        ${checkbox.content.create.tracematrix.new.document_mapping}    Update Dynamic Value    ${checkbox.content.create.tracematrix.document_unmapping}    ${key}
        Scroll Till Element Is Visible    ${checkbox.content.create.tracematrix.new.document_mapping}
        wait until time    2
        Select Checkbox    ${checkbox.content.create.tracematrix.new.document_mapping}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Unselect Unmapped Documents_Prerequisite
    [Arguments]    ${tracematrix_data}
    [Documentation]    This key word is used to unselect the unmapped documents.
    ${label.content.create.newtracematrix}    Update Dynamic Value    ${label.content.create.tracematrix}    val1_lblErrorAlert
    ${popup_msg}    Get Text    ${label.content.create.newtracematrix}
    ${button.notification.newok/cancel}    Update Dynamic Value    ${button.notification.ok/cancel}    val1_btnerrorok
    Click Element In VLMS    ${button.notification.newok/cancel}
    @{msg}    Split String    ${popup_msg}    ${SPACE}
    Remove Values From List    ${msg}    Selected    documents    is    not    yet    Mapped
    FOR    ${key}    IN    @{msg}
        ${doc}    Remove String    ${key}    ,
        ${checkbox.content.create.tracematrix.new.document_unmapping}    Update Dynamic Value    ${checkbox.content.create.tracematrix.document_unmapping}    ${doc}
        Scroll Element Into View    ${button.content.save}
        Scroll Till Element Is Visible    ${checkbox.content.create.tracematrix.new.document_unmapping}
        Unselect Checkbox    ${checkbox.content.create.tracematrix.new.document_unmapping}
    END
    Click Button In VLMS    ${tracematrix_data}[SaveButton]

Create the Section_Prerequisite
    [Documentation]    This keyword is to create different types of section.
    [Arguments]    ${section_data}    ${USER}    ${USER_PASSWORD}
    ${count}    Get Length    ${section_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${dict_data}    Set Variable    ${section_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Action' in ${dict_data}    Select Value For Radio Button    rbtNew    ${dict_data}[Action]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'SectionName' in ${dict_data}    Enter Text In Mandatory Fields    SectionName    ${dict_data}[SectionName]
        IF    'SectionType' in ${dict_data}    Select Value From Dropdown    select2-ddlSectionTypes-container    ${dict_data}[SectionType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'DecisionTreeReq' in ${dict_data}    Select Value For Radio Button    rbtnIsDeciTreeReqYes    ${dict_data}[DecisionTreeReq]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'DecisionTreefor' in ${dict_data}    Select Dropdown Value With Partial Text    select2-ddlDecisionTree-container    ${dict_data}[DecisionTreefor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        @{list_of_SelectAssessors}    Split String    ${dict_data}[SelectAssessors]    ,
        ${count}    Get Length    ${list_of_SelectAssessors}
        FOR    ${key}    IN RANGE    0    ${count}
            Swipe Values Between Groups    ${list_of_SelectAssessors}[${key}]    lstAvailbleGroup    lstAssinGroup    btnAddGroup
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${dict_data}[SectionName] section has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Create Template
    [Documentation]    Create Template
    [arguments]    ${tg_data}    ${USER}    ${USER_PASSWORD}
    ${count}    Get Length    ${tg_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${create_data}    Set Variable    ${tg_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Time    3
        IF    'TaskType' in ${create_data}    Select Value For Radio Button with label    rbtNew    ${create_data}[TaskType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Template For' in ${create_data}    Select Value From Dropdown    ddlTempType    ${create_data}[Template For]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${tempfor}    Set Variable    ${create_data}[Template For]
        IF    '${tempfor}'=='Document'    Select Value From Dropdown    ddlTemplateType    ${create_data}[Template Type]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Template Group' in ${create_data}    Select Value From Dropdown    ddlTemplateGroup    ${create_data}[Template Group]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'TemplateName' in ${create_data}    Enter Text In Mandatory Fields    BoxName    ${create_data}[TemplateName]
        ${TEMPLATE_NAME}    Set Variable    ${create_data}[TemplateName]
        Set Suite Variable    ${TEMPLATE_NAME}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'TemplatePrefix' in ${create_data}    Enter Text In Mandatory Fields    Prefix    ${create_data}[TemplatePrefix]
        ${TEMPLATE_PREFIX}    Set Variable    ${create_data}[TemplatePrefix]
        Set Suite Variable    ${TEMPLATE_PREFIX}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'TemplateDescription' in ${create_data}
            Wait Until Element Is Visible     ${iframe.content.template.description}    ${MEDIUM_WAIT}
            Select Frame    ${iframe.content.template.description}
            ${status}    Run Keyword And Return Status    Click Element In VLMS    ${body.template.description}
            IF    '${status}' == 'False'    Javascript Click    ${body.template.description}
            Press Keys    ${body.template.description}    ${create_data}[TemplateDescription]
            Switch To Parent Frame
        END    
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Upload External Document And Verify Success Message_Prerequisite    ${create_data}[File]
        Wait Until Element Is Visible    ${checkbox.content.author.doc.confirm_routing}    ${MEDIUM_WAIT}
        Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'ApprovalRequired' in ${create_data}    Select Value For Radio Button    check    ${create_data}[ApprovalRequired]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'TargetDateType' in ${create_data}
            Wait Until Element Is Visible    ${icon.content.assign_doc.calendar}    ${MEDIUM_WAIT}
            Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Target Date    ${create_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${create_data}[Year]    ${create_data}[Month]    ${create_data}[Date]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF    'WorkFlow' in ${create_data}    Select Value From Dropdown    select2-ddWorkFlow-container    ${create_data}[WorkFlow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'RouteFor' in ${create_data}    Select Value From Dropdown    ddlUserType    ${create_data}[RouteFor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Comments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[Comments]
        ${template_id}    Get Text    ${tab.template.id}
        Set Suite Variable    ${template_id}
        IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${create_data}[TemplateName]-${template_id} Template has been created    ${create_data}[ButtonOption]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To Module Tab    Content    Bind    Template    Bind Template
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Details In Bind Template Page    ${create_data}    ${template_id}
        Handle Electronic Sign_Prerequisite    ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    Template has been Bound    ${create_data}[ButtonOption]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To Create Template
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Create Template And Bind QSR
    [Documentation]    Create Template
    [arguments]    ${tg_data}    ${USER}    ${USER_PASSWORD}
    ${count}    Get Length    ${tg_data}
    FOR    ${key}    IN RANGE    4    ${count}
        ${create_data}    Set Variable    ${tg_data}[${key}]
        wait until time    4
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'TaskType' in ${create_data}    Select Value For Radio Button with label    rbtNew    ${create_data}[TaskType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Template For' in ${create_data}    Select Value From Dropdown    ddlTempType    ${create_data}[Template For]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${tempfor}    Set Variable    ${create_data}[Template For]
        IF    '${tempfor}'=='Document'    Select Value From Dropdown    ddlTemplateType    ${create_data}[Template Type]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Template Group' in ${create_data}    Select Value From Dropdown    ddlTemplateGroup    ${create_data}[Template Group]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'TemplateName' in ${create_data}    Enter Text In Mandatory Fields    BoxName    ${create_data}[TemplateName]
        ${TEMPLATE_NAME}    Set Variable    ${create_data}[TemplateName]
        Set Suite Variable    ${TEMPLATE_NAME}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'TemplatePrefix' in ${create_data}    Enter Text In Mandatory Fields    Prefix    ${create_data}[TemplatePrefix]
        ${TEMPLATE_PREFIX}    Set Variable    ${create_data}[TemplatePrefix]
        Set Suite Variable    ${TEMPLATE_PREFIX}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'TemplateDescription' in ${create_data}
            Wait Until Element Is Visible     ${iframe.content.template.description}    ${MEDIUM_WAIT}
            Select Frame    ${iframe.content.template.description}
            ${status}    Run Keyword And Return Status    Click Element In VLMS    ${body.template.description}
            IF    '${status}' == 'False'    Javascript Click    ${body.template.description}
            Press Keys    ${body.template.description}    ${create_data}[TemplateDescription]
            Switch To Parent Frame
        END    
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Upload External Document And Verify Success Message_Prerequisite    ${create_data}[File]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${checkbox.content.author.doc.confirm_routing}    ${MEDIUM_WAIT}
        Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'ApprovalRequired' in ${create_data}    Select Value For Radio Button    check    ${create_data}[ApprovalRequired]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'TargetDateType' in ${create_data}
            Wait Until Element Is Visible    ${icon.content.assign_doc.calendar}    ${MEDIUM_WAIT}
            Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Target Date    ${create_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${create_data}[Year]    ${create_data}[Month]    ${create_data}[Date]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF    'WorkFlow' in ${create_data}    Select Value From Dropdown    select2-ddWorkFlow-container    ${create_data}[WorkFlow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'RouteFor' in ${create_data}    Select Value From Dropdown    ddlUserType    ${create_data}[RouteFor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Comments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[Comments]
        ${template_id}    Get Text    ${tab.template.id}
        Set Suite Variable    ${template_id}
        IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
        Handle Electronic Sign_Prerequisite    ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${create_data}[TemplateName]-${template_id} Template has been created    ${create_data}[ButtonOption]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To Module Tab    Content    Bind    Template    Bind Template
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Details In Bind Template Page    ${create_data}    ${template_id}
        Handle Electronic Sign_Prerequisite    ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    Template has been Bound    ${create_data}[ButtonOption]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To Create Template
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Create Risk Process_Prerequisite
    [Documentation]    Fill the risk Process
    [arguments]    ${tg_data}    ${USER}    ${USER_PASSWORD}
    ${count}    Get Length    ${tg_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${create_data}    Set Variable    ${tg_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'ProcessName' in ${create_data}    Enter Text In Mandatory Fields    ProcessName    ${create_data}[ProcessName]
        ${riskprocess.processlevel}    Update Dynamic Value    ${riskprocess.common}    Requirement/Functional Level
        Click Element In VLMS    ${riskprocess.processlevel}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${list_of_processconditions}    Split String    ${create_data}[ProcessConditions]    ,
        ${count}    Get Length    ${list_of_processconditions}
        FOR    ${key}    IN RANGE    0    ${count}
            ${riskprocess.processcondition}    Update Dynamic Value    ${riskprocess.common}    ${list_of_processconditions}[${key}]
            Click Element In VLMS    ${riskprocess.processcondition}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        ${list_of_contenttype}    Split String    ${create_data}[ContentType]    ,
        ${count}    Get Length    ${list_of_contenttype}
        FOR    ${key}    IN RANGE    0    ${count}
            ${riskprocess.contenttype}    Update Dynamic Value    ${riskprocess.common}    ${list_of_contenttype}[${key}]
            Click Element In VLMS    ${riskprocess.contenttype}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    Risk Process has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Create EntityType_Prerequisite
    [Arguments]    ${entitytype_data}    ${user_name}    ${password}
    [Documentation]    This Keyword will create entity type
    ${count}    Get Length    ${entitytype_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${system_entity_data}    Set Variable     ${entitytype_data}[${key}]
        Get Entity Type ID
        Enter Pre-requisite Details In Create Entity Type_Prerequisite    ${system_entity_data}
        Enter Standard Form Details In Create Entity Type_Prerequisite    ${system_entity_data}
        IF    'ApprovalRequired' in ${system_entity_data}    Select Value For Radio Button    check    ${system_entity_data}[ApprovalRequired]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'WorkFlow' in ${system_entity_data}    Select Value From Dropdown    ddlWorkFlow    ${system_entity_data}[WorkFlow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'RouteFor' in ${system_entity_data}    Select Value From Dropdown    ddlWorkflowTransfer    ${system_entity_data}[RouteFor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Comments' in ${system_entity_data}    Enter Comments/Description    txtComments    ${system_entity_data}[Comments]
        IF    'Button' in ${system_entity_data}    Select Submit/Reset Button    ${system_entity_data}[Button]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite  ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Notification Popup_Prerequisite    Are you sure want to submit without framework    btnSubmitEntitytype
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${system_entity_data}[EntityTypeName] entity type ${ENTITY_TYPE_ID} has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Button In VLMS    Create
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END 

Verify Notification Popup_Prerequisite
    [Arguments]    ${message}    ${button_option}
    [Documentation]    It is used to Verify notification popup and click ok/cancel button
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    ${message}    ${MEDIUM_WAIT}
    IF    '${status}'=='True'
        Log Actual And Expected Results   ${message}    ${message}
        ${button.notification.newok/cancel}    Update Dynamic Value    ${button.notification.ok/cancel}    ${button_option}
        Wait Until Element Is Visible    ${button.notification.newok/cancel}    ${MEDIUM_WAIT}    ${button_option} is not visible after waiting for ${MEDIUM_WAIT} seconds
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.notification.newok/cancel}
        IF    '${status}' == 'False'    Javascript Click    ${button.notification.newok/cancel}
    END

Create Entity prerequiste
    # robocop: disable=too-many-calls-in-keyword
    [Arguments]    ${entitytype_data}    ${user_name}    ${password}
    [Documentation]    This Keyword will create entity
    ${count}    Get Length    ${entitytype_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${entity_data}    Set Variable     ${entitytype_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Create Entity
        Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Create Entity page is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    'Category' in ${entity_data}    Select Value From Dropdown    ddlCategory-container    ${entity_data}[Category]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'SubCategory' in ${entity_data}    Select Value From Dropdown    ddlSubCategory1-container    ${entity_data}[SubCategory]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'SystemAssessment' in ${entity_data}    Select Value For Radio Button   ValidationAssessmentReq    ${entity_data}[SystemAssessment]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'AssignSystem' in ${entity_data}    Select Value For Radio Button    ValAssignYes    ${entity_data}[AssignSystem]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'ScheduleAssessment' in ${entity_data}    Select Value For Radio Button   ScheduleAssessmentReq    ${entity_data}[ScheduleAssessment]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'EntityName' in ${entity_data}    Enter Text In Mandatory Fields    EntityName    ${entity_data}[EntityName]
        Select Value From Dropdown    select2-ddlEntityType-container    ${entity_data}[EntityType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'EntityNo' in ${entity_data}
            ${entityNo}    Get Unique Test Data    ${entity_data}[EntityNo]
            Enter Text In Mandatory Fields    EntityNO    ${entityNo}
        END
        IF    'AssessmentPlanTemplate' in ${entity_data}    Select Value From Dropdown    select2-ddlValidationTemplate-container    ${entity_data}[AssessmentPlanTemplate]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Description' in ${entity_data}    Enter Comments/Description    txtDescription    ${entity_data}[Description]
        IF    'SystemOwner' in ${entity_data}    Select Dropdown Value With Partial Text    select2-ddlSysOwner-container    [${user_name}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'BusinessOwner' in ${entity_data}    Enter Comments/Description    txtBusinessOwner    ${user_name}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'IntendedUse' in ${entity_data}    Select Value From Dropdown    ddlIntendedUse_I    ${entity_data}[IntendedUse]
        IF    'AssessmentName' in ${entity_data}    Enter Comments/Description    txtValAssName    ${entity_data}[AssessmentName]
        IF    'Assignment' in ${entity_data}    Choose Assignee Type_Prerequisite    ${entity_data}[Assignment]    ${entity_data}[AssignTo]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Design' in ${entity_data}    Select Value For Radio Button   DesignManager    ${entity_data}[Design]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'StatusAlertGroup' in ${entity_data}    Swipe Values Between Groups    ${entity_data}[StatusAlertGroup]    lstAvailbleGroup    lstAssinGroup    btnAddGroup
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'SelectedGroup' in ${entity_data}    Swipe Values Between Groups    ${entity_data}[SelectedGroup]    lstAssinGroup    lstAvailbleGroup    btnRemGroup
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Button' in ${entity_data}    Select Submit/Reset Button    ${entity_data}[Button]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${entity_data}[EntityName] entity ${entity_data}[EntityNo] has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Enter The Details To Create A New Table 
    [Arguments]    ${table_name_list}    ${User}    ${USER_PASSWORD}
    [Documentation]    This Is To Enter The Details To Create The Table
    ${count}    Get Length    ${table_name_list}
    FOR    ${key}    IN RANGE    0    ${count}
        ${table_data}    Set Variable     ${table_name_list}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter The Details To The Table        ${table_data}     ${User}    ${USER_PASSWORD}
        Wait Until Progressbar With IFrame    ${LONG_WAIT} 
    END

Enter Text In Mandatory Header Fields
    [Arguments]    ${text_field}    ${text}
    [Documentation]    This keyword is used to enter text in mandatory textbox field
    ${textbox.header.mandatory.newtext_field}    Update Dynamic Value    ${textbox.header.mandatory.text_field}    ${text_field}
    Wait Until Element Is Visible    ${textbox.header.mandatory.newtext_field}    ${MEDIUM_WAIT}    ${text_field} is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${textbox.header.mandatory.newtext_field}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Input Text    ${textbox.header.mandatory.newtext_field}    ${text}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter The Details To The Table
    [Arguments]    ${table_data}    ${User}    ${USER_PASSWORD}
    [Documentation]    This Is To Enter The Details To Create The Content
    ${column_header}    Split String    ${table_data}[ColumnHeader]   ,
    ${column_type}    Split String    ${table_data}[ColumnType]   ,
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    txtTableName    ${SHORT_WAIT}
    Enter Text In Mandatory Fields    TableName    ${table_data}[TableName]
    Wait Until Element Is Visible    select2-ddlTblType-container    ${SHORT_WAIT}
    Select Value From Dropdown    select2-ddlTblType-container    ${table_data}[TableType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    select2-ddlNoOfColumns-container    ${SHORT_WAIT}
    Select Value From Dropdown    select2-ddlNoOfColumns-container    ${table_data}[NumberColumns]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${num_columns}    Get Length    ${column_header}
    FOR    ${index}    IN RANGE    0    ${num_columns}
        ${selector_index}    Set Variable    ${index+2}
        ${selector_index_str}    Convert To String    ${selector_index}
        ${selector_prefix}    Set Variable If    ${selector_index} < 10    l0    l
        ${element_selector}    Set Variable        grdTableTypes1$ct${selector_prefix}${selector_index_str}$txtColHeader
        Wait Until Element Is Visible    ${element_selector}    ${SHORT_WAIT}
        Enter Text In Mandatory Header Fields    ${element_selector}    ${column_header}[${index}]
        ${dropdown_selector}    Set Variable   select2-grdTableTypes1_ct${selector_prefix}${selector_index_str}_ddlColType-container
        Wait Until Element Is Visible    ${dropdown_selector}    ${SHORT_WAIT}
        ${current_column_type}    Set Variable    ${column_type[${index}]}
        Select Value From Dropdown    ${dropdown_selector}    ${current_column_type}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${User}    ${User_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Verify Confirmation Popup    ${table_data}[TableName] content type has been created    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Standard form creation prerequisite
    [Arguments]    ${dict_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Form
    IF    '${dict_data}[FormType]'=='Standard Form'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.system.create.form.form_type}    ${MEDIUM_WAIT}    Form type is not visible after waiting ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${textbox.system.create.form.form_type}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Input Text    ${textbox.system.create.form.form_type}    ${dict_data}[FormType]
        ${label.system.create.form.newform_type}    Update Dynamic Value    ${label.system.create.form.form_type}    ${dict_data}[FormType]
        Wait Until Element Is Visible    ${label.system.create.form.newform_type}    ${MEDIUM_WAIT}    ${dict_data}[FormType] is not visible after waiting ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${label.system.create.form.newform_type}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'FormName' in ${dict_data}    Enter Text In Mandatory Fields    FormName    ${dict_data}[FormName]
        IF    '${dict_data}[FormApplicableTo]'== 'SelectAll'
        Wait Until Element Is Visible    ${checkbox.system.create.form.form_applicable.select_all}    ${MEDIUM_WAIT}    Select All is not visible after waiting ${MEDIUM_WAIT} seconds
        Select Checkbox    ${checkbox.system.create.form.form_applicable.select_all}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE
            @{select_list}    Split String    ${dict_data}[FormApplicableTo]    ,
            FOR    ${key}    IN    @{select_list}
                ${checkbox.system.create.form.form_applicable_to.newtype}    Update Dynamic Value    ${checkbox.system.create.form.form_applicable_to.type}    ${key}
                Wait Until Element Is Visible    ${checkbox.system.create.form.form_applicable_to.newtype}    ${SHORT_WAIT}    Checkbox is not visible after waiting for ${SHORT_WAIT} seconds
                Select Checkbox    ${checkbox.system.create.form.form_applicable_to.newtype}
            END
        END
        IF    'Description' in ${dict_data}    Enter Comments/Description    txtDescription    ${dict_data}[Description]
        IF    'InheritFields' in ${dict_data}    Select Value From Dropdown    ddlInherit    ${dict_data}[InheritFields]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'AddControls' in ${dict_data}    Click Button In VLMS    Add Controls
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'CreateControls' in ${dict_data}    Wait Until Element Is Visible    ${label.system.create.form.add_controls.control_creation}    ${MEDIUM_WAIT}    Control Creation is not visible after waiting ${MEDIUM_WAIT} seconds
        IF    'Row' in ${dict_data}    Select Value From Dropdown    ddlRows    ${dict_data}[Row]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Column' in ${dict_data}    Select Value From Dropdown    ddlColumns    ${dict_data}[Column]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'CreateControls' in ${dict_data}    Click Button In VLMS    Create Controls
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'FieldType' in ${dict_data}
            Drag And Drop Field Types To Form Field Details Grid_Prerequisite    ${dict_data}[FieldType]    ${dict_data}[CellIndex]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Add Settings To Form Fields_Prerequisite    ${dict_data}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    ${button.system.create.form.control_creation.save}    ${MEDIUM_WAIT}    Save button is not visible after waiting ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${button.system.create.form.control_creation.save}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END

Qualification Service Request form creation prerequisite
    [Arguments]    ${dict_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Form
    IF    '${dict_data}[FormType]'=='Qualification Service Request Form'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.system.create.form.form_type}    ${MEDIUM_WAIT}    Form type is not visible after waiting ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${textbox.system.create.form.form_type}
        Input Text    ${textbox.system.create.form.form_type}    ${dict_data}[FormType]
        ${label.system.create.form.newform_type}    Update Dynamic Value    ${label.system.create.form.form_type}    ${dict_data}[FormType]
        Wait Until Element Is Visible    ${label.system.create.form.newform_type}    ${MEDIUM_WAIT}    ${dict_data}[FormType] is not visible after waiting ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${label.system.create.form.newform_type}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'FormName' in ${dict_data}    Enter Text In Mandatory Fields    FormName    ${dict_data}[FormName]
        IF    'Description' in ${dict_data}    Enter Comments/Description    txtDescription    ${dict_data}[Description]
        IF    'InheritFields' in ${dict_data}    Select Value From Dropdown    ddlInherit    ${dict_data}[InheritFields]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'AddControls' in ${dict_data}    Click Button In VLMS    Add Controls
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'CreateControls' in ${dict_data}    Wait Until Element Is Visible    ${label.system.create.form.add_controls.control_creation}    ${MEDIUM_WAIT}    Control Creation is not visible after waiting ${MEDIUM_WAIT} seconds
        IF    'Row' in ${dict_data}    Select Value From Dropdown    ddlRows    ${dict_data}[Row]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Column' in ${dict_data}    Select Value From Dropdown    ddlColumns    ${dict_data}[Column]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'CreateControls' in ${dict_data}    Click Button In VLMS    Create Controls
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'FieldType' in ${dict_data}
            Drag And Drop Field Types To Form Field Details Grid_Prerequisite    ${dict_data}[FieldType]    ${dict_data}[CellIndex]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Control Creation For Qualification Service Request    ${dict_data}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    ${button.system.create.form.control_creation.save}    ${MEDIUM_WAIT}    Save button is not visible after waiting ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${button.system.create.form.control_creation.save}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END

Exception form creation prerequiste
    [Arguments]    ${dict_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Form
    ${Cell multiple index values}    Split String    ${dict_data}[Cell multiple index]    ,
    ${multiple DD}    Get Length    ${Cell multiple index values}
    ${cell value key}    Set Variable    0
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.system.create.form.form_type}    ${MEDIUM_WAIT}    Form type is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${textbox.system.create.form.form_type}
    Input Text    ${textbox.system.create.form.form_type}    ${dict_data}[FormType]
    ${label.system.create.form.newform_type}    Update Dynamic Value    ${label.system.create.form.form_type}    ${dict_data}[FormType]
    Wait Until Element Is Visible    ${label.system.create.form.newform_type}    ${MEDIUM_WAIT}    ${dict_data}[FormType] is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.system.create.form.newform_type}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FormName' in ${dict_data}    Enter Text In Mandatory Fields    FormName   ${dict_data}[FormName]
    IF    'Description' in ${dict_data}    Enter Comments/Description    txtDescription    ${dict_data}[Description]
    IF    'InheritFields' in ${dict_data}    Select Value From Dropdown    ddlInherit    ${dict_data}[InheritFields]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    //img[@id="GridView1_ctl02_imgreject"]    ${MEDIUM_WAIT}    Add Controls is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    //img[@id="GridView1_ctl02_imgreject"]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${exception count}    Set Variable     2
    ${index}    Set Variable    1
    FOR    ${key1}    IN RANGE    0    ${exception count}
        ${cell values}    Set Variable    ${Cell multiple index values}[${key1}] 
        Wait Until Element Is Visible    (//input[@value="Add Controls"])[${index}]    ${MEDIUM_WAIT}    Add Controls is not visible after waiting ${MEDIUM_WAIT} seconds
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    (//input[@value="Add Controls"])[${index}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.system.create.form.add_controls.control_creation}    ${MEDIUM_WAIT}    Control Creation is not visible after waiting ${MEDIUM_WAIT} seconds
        IF    'Row' in ${dict_data}    Select Value From Dropdown    ddlRows    ${dict_data}[Row]   
        Wait Until Progressbar With IFrame    ${LONG_WAIT} 
        IF    'Column' in ${dict_data}    Select Value From Dropdown    ddlColumns    ${dict_data}[Column]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'CreateControls' in ${dict_data}    Click Button In VLMS    Create Controls
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Drag And Drop Field Types To Form Field Details Grid_Prerequisite    ${dict_data}[FieldType]    ${cell values}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Add Settings To Form Fields for prerequiste    ${dict_data}    ${cell values}
        Wait Until Element Is Visible    ${button.system.create.form.control_creation.save}    ${MEDIUM_WAIT}    save button is not visible after waiting ${MEDIUM_WAIT} seconds 
        Click Element In VLMS    ${button.system.create.form.control_creation.save}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Evaluate    ${index}+1
    END 

Framework and Project Form creation with Textbox Control
    [Arguments]    ${dict_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Form
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.system.create.form.form_type}    ${MEDIUM_WAIT}    Form type is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${textbox.system.create.form.form_type}
    Input Text    ${textbox.system.create.form.form_type}    ${dict_data}[FormType]
    ${label.system.create.form.newform_type}    Update Dynamic Value    ${label.system.create.form.form_type}    ${dict_data}[FormType]
    Wait Until Element Is Visible    ${label.system.create.form.newform_type}    ${MEDIUM_WAIT}    form type is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.system.create.form.newform_type}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FormName' in ${dict_data}    Enter Text In Mandatory Fields    FormName     ${dict_data}[FormName]
    IF    'Description' in ${dict_data}    Enter Comments/Description    txtDescription    ${dict_data}[Description]
    IF    'InheritFields' in ${dict_data}    Select Value From Dropdown    ddlInherit    ${dict_data}[InheritFields]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AddControls' in ${dict_data}    Click Button In VLMS    Add Controls
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'CreateControls' in ${dict_data}
    Wait Until Element Is Visible    ${label.system.create.form.add_controls.control_creation}    ${MEDIUM_WAIT}    Control Creation is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    'Row' in ${dict_data}    Select Value From Dropdown    ddlRows        ${dict_data}[Row]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Column' in ${dict_data}    Select Value From Dropdown    ddlColumns        ${dict_data}[Column]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'CreateControls' in ${dict_data}    Click Button In VLMS    Create Controls
    Wait Until Progressbar With IFrame    ${LONG_WAIT}   
    END
    IF    'FieldType' in ${dict_data}
        Drag And Drop Field Types To Form Field Details Grid_Prerequisite    ${dict_data}[FieldType]    ${dict_data}[CellIndex]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Add Settings To Form Fields_Prerequisite    ${dict_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.system.create.form.control_creation.save}    ${MEDIUM_WAIT}    Save button is not visible after waiting ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${button.system.create.form.control_creation.save}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

IPM form cration for prerequiste
    [Arguments]    ${dict_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Form
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Framework and Project Form creation with Textbox Control   ${dict_data}   ${USER}    ${USER_PASSWORD}
    Enter Text In Mandatory Fields    Section    ${dict_data}[Section Name]
    Click Button In VLMS    Add
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    rbtnPre_ImpYes    ${dict_data}[Implementation Deliverables Required]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    User or Group Assignment    ${dict_data}[User or Group Assignment]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    select2-GridView1_ctl03_ddlSectionGroup-container   ${dict_data}[Select Group]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Input Text    GridView1_ctl03_txtTenure    ${dict_data}[Assessment Period]
    Input Text    GridView1_ctl03_txtAlertFrequency   ${dict_data}[Notification Alert]
    Select Value From Dropdown    select2-GridView1_ctl03_ddlProcFlowtype-container   ${dict_data}[Serial / Parallel]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    #IF    'Is GXP Assessment Required' in ${dict_data}    Select Value For Radio Button    rbtnPre_ImpvalNo    ${dict_data}[Is GXP Assessment Required]
    Wait Until Element Is Visible    //input[@value="Add Controls"]  ${MEDIUM_WAIT}    Add Controls is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    //input[@value="Add Controls"]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${Cell index ipm}    Set Variable    ${dict_data}[Cell index ipm]    
    Wait Until Element Is Visible    ${label.system.create.form.add_controls.control_creation}    ${MEDIUM_WAIT}    Control Creation is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    'Row' in ${dict_data}    Select Value From Dropdown    ddlRows    ${dict_data}[Row]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Column' in ${dict_data}    Select Value From Dropdown    ddlColumns    ${dict_data}[Column]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'CreateControls' in ${dict_data}    Click Button In VLMS    Create Controls
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Drag And Drop Field Types To Form Field Details Grid_Prerequisite   ${dict_data}[FieldType]    ${Cell index ipm}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Add Settings To Form Fields for prerequiste    ${dict_data}    ${Cell index ipm}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.system.create.form.control_creation.save}    ${MEDIUM_WAIT}    save button is not visible after waiting ${MEDIUM_WAIT} seconds 
    Click Element In VLMS    ${button.system.create.form.control_creation.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Requirement Table Form creation
    [Arguments]    ${dict_data}
    [Documentation]    This Keyword is used to Create Form
    Wait Until Element Is Visible    ${textbox.system.create.form.form_type}    ${MEDIUM_WAIT}    Form type is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${textbox.system.create.form.form_type}
    Input Text    ${textbox.system.create.form.form_type}    ${dict_data}[FormType]
    ${label.system.create.form.newform_type}    Update Dynamic Value    ${label.system.create.form.form_type}    ${dict_data}[FormType]
    Wait Until Element Is Visible    ${label.system.create.form.newform_type}    ${MEDIUM_WAIT}    form type is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.system.create.form.newform_type}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FormName' in ${dict_data}    Enter Text In Mandatory Fields    ReqTblName     ${dict_data}[FormName]
    IF    'Description' in ${dict_data}    Enter Comments/Description    txtReqTblDesc    ${dict_data}[Description]
    ${split_Label}    Split String    ${dict_data}[Label]    ,
    ${split_FieldType}    Split String    ${dict_data}[FieldType]    ,
    ${count}    Get Length    ${split_Label}
    ${index}    Set Variable    2
    FOR    ${key}    IN RANGE    0    ${count}
        Click Element In VLMS    ${button.system.create.form.requirementtable.add}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${textbox.system.create.form.requirementtable.SectionName.newvalue}    Update Dynamic Value    ${textbox.system.create.form.requirementtable.SectionName}    ${index}
        Wait Until Element Is Visible    ${textbox.system.create.form.requirementtable.SectionName.newvalue}    ${MEDIUM_WAIT}
        Input Text    ${textbox.system.create.form.requirementtable.SectionName.newvalue}    ${split_Label}[${key}]
        Select Value From Dropdown    gvReqTblSecDet_ctl0${index}_ddlDelObj    ${split_FieldType}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${index}    Evaluate    ${index}+1
    END

Navigate To Initiate Content Library Page_Prerequisite
    [Documentation]    This Keyword is used to navigate to Initiate Content Library Page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Content Libraray Page    Content    Create    Content Library    Create Content Library    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Content Libraray Page
    [Arguments]    ${module}    ${tab_option}    ${sub_menu_option}    ${page_title}    ${js_click}=False
    [Documentation]    Navigate to Module Tab
    Unselect Frame
    Navigate To Main Menu    ${module}    ${js_click}
    Wait Until Progressbar    ${MEDIUM_WAIT}
    Navigate To Menu Tab    ${tab_option}
    Wait Until Progressbar    ${MEDIUM_WAIT}
    Navigate To Tab Content Libraray    ${sub_menu_option}    ${page_title}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Tab Content Libraray
    [Arguments]    ${sub_menu_option}    ${page_title}
    [Documentation]    It is used to select contents in that tab
    ${button.module.tab.newcontent}    Update Dynamic Value    ${button.module.tab.content}    ${sub_menu_option}
    Wait Until Element Is Visible    ${button.module.tab.newcontent}    ${MEDIUM_WAIT}    ${sub_menu_option} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.module.tab.newcontent}
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.module.tab.content.newpage}    Update Dynamic Value    ${label.module.tab.pre.content.page}    ${page_title}
    Wait Until Element Is Visible    ${label.module.tab.content.newpage}    ${MEDIUM_WAIT}    ${page_title} is not visible after waiting for ${MEDIUM_WAIT} seconds

Create Content Library_Prerequisite
    [Arguments]    ${table_name_list}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Content Library
    ${count}    Get Length    ${table_name_list}
    FOR    ${key}    IN RANGE    0    ${count}
        ${content_data}    Set Variable     ${table_name_list}[${key}]
        Initiate Content Library_Prerequisite    ${content_data}    ${user_name}    ${password}
        Author Content Library_Prerequisite    ${content_data}    ${user_name}    ${password}
    END

Select Value For Radio Button by ID
    [Arguments]    ${group_name}    ${value}
    [Documentation]    This keyword is used to select radio button
    ${radiobutton.common.newvalue}    Update Dynamic Value    ${radiobutton.common.id}    ${value}
    Wait Until Element Is Visible    ${radiobutton.common.newvalue}    ${MEDIUM_WAIT}
    ${status}    Run Keyword And Return Status    Radio Button Should Be Set To    ${group_name}    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${status}' == 'False'    Javascript Click    ${radiobutton.common.newvalue}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Initiate Content Library_Prerequisite
    [Arguments]    ${content_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Initiate Content Library
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Initiate Content Library Page_Prerequisite
    Wait Until Element Is Visible    ${label.content.create.content_library.create.initiate_content_library}    ${MEDIUM_WAIT}    Initiate Content Library screen is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    'ContentLibraryType' in ${content_data}    Select Value For Radio Button    TestType    ${content_data}[ContentLibraryType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${content_data}[ContentLibraryType]'=='rbtEntity'
        IF    'TaskType' in ${content_data}    Select Value For Radio Button by ID    rbtnlstTFnDocType    ${content_data}[TaskType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'SelectEntity' in ${content_data}    Select Value From Table Dropdown    ${content_data}[SelectEntity]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'ReferenceContentType' in ${content_data}    Select Value From Dropdown    ddlValidationType    ${content_data}[ReferenceContentType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Time    2
        Select Last Value From Dropdown    ddlRequirement
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    '${content_data}[ContentLibraryType]'=='rbtGeneric'
         IF    'TaskType' in ${content_data}    Select Value For Radio Button by ID    rbtnlstTFnDocType    ${content_data}[TaskType]
         Wait Until Progressbar With IFrame    ${LONG_WAIT}
         IF    'ContentLibraryGroup' in ${content_data}    Select Value From Dropdown    ddlTemplateGroup    ${content_data}[ContentLibraryGroup]
         Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Assignment' in ${content_data}    Choose Assignee Type_Prerequisite    ${content_data}[Assignment]    ${content_data}[AssignTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TargetDateType' in ${content_data}
        Wait Until Element Is Visible    ${icon.content.assign_doc.calendar}    ${MEDIUM_WAIT}
        Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Target Date    ${content_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${content_data}[Year]    ${content_data}[Month]    ${content_data}[Date]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${content_data}    Enter Text In Mandatory Fields    Comments    ${content_data}[Comments]
    IF    'Button' in ${content_data}    Select Submit/Reset Button    ${content_data}[Button]
     Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Verify Confirmation Popup    Content Library has been initiated    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Last Value From Dropdown
    [Arguments]    ${dropdown_name}
    [Documentation]    This keyword is used to select value from a dropdown
    ${dropdown.common.newselect}    Update Dynamic Value    ${dropdown.common.select}    ${dropdown_name}
    Wait Until Element Is Visible    ${dropdown.common.newselect}    ${MEDIUM_WAIT}    ${dropdown_name} dropdown is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Element Is Clickable And Click    ${dropdown.common.newselect}    15
    Wait Until Element Is Visible    ${dropdown.common.select.newvalue}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${dropdown.common.select.newvalue}

Navigate To Author Content Library Page_Prerequisite
    [Arguments]    ${value}
    [Documentation]    This keyword will Navigate To Author Content Library Page
    Unselect Frame
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Content Libraray Page    Content    Author    Content Library    Select Content Library    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Content Library Task To Author_Prerequisite    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Author Generic Content Library Page_Prerequisite
    [Documentation]    This keyword will Navigate To Author Content Library Page
    Unselect Frame
    Navigate To Content Libraray Page    Content    Author    Content Library    Select Content Library    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select The Section    Select Content Library to Author
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.author.content_library.select.generic_content_lib_task}    ${MEDIUM_WAIT}    Content Library Task is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.content.author.content_library.select.generic_content_lib_task}
     Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Content Library Task To Author_Prerequisite
    [Arguments]    ${value}
    [Documentation]    It is used to select Content Library Task To Author
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select The Section    Select Content Library to Author
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.content.author.content_library.select.newcontent_lib_task}    Update Dynamic Value    ${label.content.author.content_library.select.content_lib_task}    ${value}
    Wait Until Element Is Visible    ${label.content.author.content_library.select.newcontent_lib_task}    ${MEDIUM_WAIT}    Content Library Task is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.content.author.content_library.select.newcontent_lib_task}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Author Content Library_Prerequisite
    [Arguments]    ${content_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Author Content Library
    IF    '${content_data}[ContentLibraryType]' == 'rbtEntity'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To Author Content Library Page_Prerequisite    ${content_data}[SelectEntity]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.content.author.content_library.select.content_lib_task.author}    ${LONG_WAIT}    Author Content Library screen is not visible after waiting ${LONG_WAIT} seconds
        Wait Until Element Is Visible    ${link.content.author.content_library.select_task.create}    ${MEDIUM_WAIT}    Create Link is not visible after waiting ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${link.content.author.content_library.select_task.create}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${link.content.author.content_library.select_task.create.select_req}    ${MEDIUM_WAIT}    Select Link is not visible after waiting ${MEDIUM_WAIT} seconds
        IF    'SelectRequirements' in ${content_data}
        Click Element In VLMS    ${link.content.author.content_library.select_task.create.select_req}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Requirements_Prerequisite    ${content_data}[SelectRequirements]
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${CONTENT_LIBRARY_NO}    Get Text    ${label.content.author.content_library.author_content_lib.content_lib_no}
        Set Test Variable    ${CONTENT_LIBRARY_NO}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'ContentLibraryName' in ${content_data}    Enter Text In Mandatory Fields    TestFnTitle    ${content_data}[ContentLibraryName]
        IF    'Prefix' in ${content_data}    Enter Text In Mandatory Fields    TestFnPrefix    ${content_data}[Prefix]
        IF    'Description' in ${content_data}    Enter Comments/Description    txtBoxDesc   ${content_data}[Description]
        IF    'ContentLibraryStructure' in ${content_data}    Select Value From Dropdown    ddlTable    ${content_data}[ContentLibraryStructure]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'RowDetails1' in ${content_data}
            Wait Until Element Is Visible    ${icon.content.author.content_library.create.table.add_row}    ${MEDIUM_WAIT}    Add a row icon is not visible after waiting for ${MEDIUM_WAIT} seconds
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Element In VLMS    ${icon.content.author.content_library.create.table.add_row}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Requirements From Content Table And Verify Displayed Details_Prerequisite    ${content_data}[RowNo1]    ${content_data}[ContentTableRequirements]
            Enter Details In Content Library Table_Prerequisite    ${content_data}[RowNo1]    ${content_data}[RowDetails1]
        END
        Approve Content Library_Prerequisite    ${content_data}    ${user_name}    ${password}
    ELSE
        Navigate To Author Generic Content Library Page_Prerequisite
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.content.author.content_library.select.content_lib_task.author}    ${LONG_WAIT}    Author Content Library screen is not visible after waiting ${LONG_WAIT} seconds
        Author Generic Content Library    ${content_data}    ${user_name}    ${password}
    END

Author Generic Content Library
    [Arguments]    ${content_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Author Content Library
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.contentlibraryNo.content.author.contentlibrary}    ${MEDIUM_WAIT}
    ${CONTENT_LIBRARY_NO}    Get Text    ${label.contentlibraryNo.content.author.contentlibrary}
    IF    'ContentLibraryName' in ${content_data}    Enter Text In Mandatory Fields    BoxName    ${content_data}[ContentLibraryName]
    IF    'Description' in ${content_data}    Enter Comments/Description    txtBoxDesc   ${content_data}[Description]
    IF    'position' in ${content_data}    Input Text    ${textbox.Qsr.content.library.position}    ${content_data}[position]
    Upload External Document And Verify Success Message_Prerequisite      ${content_data}[File]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Approval' in ${content_data}    Select Value For Radio Button    check    ${content_data}[Approval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Button' in ${content_data}    Select Submit/Reset Button    ${content_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${content_data}[ContentLibraryName]--${CONTENT_LIBRARY_NO} Content Library has been created
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Verify Confirmation Popup    ${EXPECTED_SUCCESS_MSG}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Requirements From Content Table And Verify Displayed Details_Prerequisite
    [Arguments]    ${row_no}    ${table_with_list}
    [Documentation]    This keyword is used to Select Requirements From Content Table Reference Column and Verify displayed details in Reference cell
    Wait Until Element Is Visible    (${icon.content.author.content_library.table.reference.search_icon})[${row_no}]    ${MEDIUM_WAIT}    Search icon is not visible after waiting for ${MEDIUM_WAIT} seconds
    @{selected_requirements}    Create List
    @{table_list}    Split String    ${table_with_list}    |
    FOR    ${key}    IN    @{table_list}
        Click Element In VLMS   (${icon.content.author.content_library.table.reference.search_icon})[${row_no}]
        Wait Until Element Is Visible    ${dropdown.content.author.content_library.table.reference.select_requirements}    ${MEDIUM_WAIT}    Select table dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
        @{list}    Split String    ${key}    -
        ${table}    Set Variable    ${list}[0]
        ${select_req_list}    Set Variable    ${list}[1]
        @{req_list}    Split String    ${select_req_list}    ,
        Select From List By Label    ${dropdown.content.author.content_library.table.reference.select_requirements}    ${table}
         Wait Until Progressbar With IFrame    ${LONG_WAIT}
        FOR    ${value}    IN    @{req_list}
            ${checkbox.content.author.content_library.table.reference.newselect_requirements}    Update Dynamic Value    ${checkbox.content.author.content_library.table.reference.select_requirements}    ${value}
            Wait Until Element Is Visible    ${checkbox.content.author.content_library.table.reference.newselect_requirements}    ${SHORT_WAIT}    Checkbox is not visible after waiting for ${SHORT_WAIT} seconds
            Select Checkbox    ${checkbox.content.author.content_library.table.reference.newselect_requirements}
        END
        Click Element In VLMS    ${button.content.author.content_library.table.search.save}
        Verify Notification Popup    Reference saved successfully    btnConfirmOk
        Click Button In VLMS    Close
        Append To List    ${selected_requirements}    @{req_list}
    END
    Log    ${selected_requirements}
    Wait Until Element Is Visible    (${label.content.author.content_library.create.content_table.cell})[${row_no}]/td[4]    ${MEDIUM_WAIT}    Reference cell is not visible after waiting for ${MEDIUM_WAIT} seconds

Enter Details In Content Library Table_Prerequisite
    [Arguments]    ${row_no}    ${details}
    [Documentation]    This keyword is used to Enter Details in Content Library Table
    ${label.content.author.content_library.create.add_row.newrow_no}    Update Dynamic Value    ${label.content.author.content_library.create.add_row.row_no}    ${row_no}
    Wait Until Element Is Visible    ${label.content.author.content_library.create.add_row.newrow_no}    ${MEDIUM_WAIT}    ${row_no} row is not visible after waiting for ${MEDIUM_WAIT} seconds
    @{details_list}    Split String    ${details}    |
    ${col_no}    Set Variable    1
    FOR    ${key}    IN    @{details_list}
        IF    "${key}"!="None"
            Wait Until Element Is Visible    (${label.content.author.content_library.create.content_table.cell})[${row_no}]/td[${col_no}]    ${MEDIUM_WAIT}    cell is not visible after waiting for ${MEDIUM_WAIT} seconds
            Click Element In VLMS    (${label.content.author.content_library.create.content_table.cell})[${row_no}]/td[${col_no}]
            Press Keys    (${label.content.author.content_library.create.content_table.cell})[${row_no}]/td[${col_no}]    ${key}
        END
        ${col_no}    Evaluate    ${col_no}+1
    END

Approve Content Library_Prerequisite
    [Arguments]    ${content_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Approve Content Library
    Click Button In VLMS    Save and Complete
    Run Keyword And Continue On Failure    Verify Confirmation Popup    Content Library Task has been completed    btnMessageOk
    ${checkbox.content.author.content_library.select_content_libno.newcheckbox}    Update Dynamic Value    ${checkbox.content.author.content_library.select_content_libno.checkbox}    ${CONTENT_LIBRARY_NO}
    Wait Until Element Is Visible    ${checkbox.content.author.content_library.select_content_libno.newcheckbox}    ${MEDIUM_WAIT}    ${CONTENT_LIBRARY_NO} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select Checkbox    ${checkbox.content.author.content_library.select_content_libno.newcheckbox}
    ${CONTENT_LIBRARY_TASKNO}    Get Text    ${label.content.author.content_library.author_content_lib.content_lib_task_no}
    Set Test Variable    ${CONTENT_LIBRARY_TASKNO}
    IF    'Approval' in ${content_data}
        Select Value For Radio Button    WorkflowReq    ${content_data}[Approval]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${content_data}[Approval]'=='rbtnWorkflowYes'
            IF    'Workflow' in ${content_data}    Select Value From Dropdown    ddlWorkflow    ${content_data}[Workflow]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    'RouteTaskFor' in ${content_data}    Select Value From Dropdown    ddlWorkflowTransfer    ${content_data}[RouteTaskFor]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApproveComments' in ${content_data}    Enter Comments/Description    txtComments    ${content_data}[ApproveComments]
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Verify Confirmation Popup    Content Library Task ${CONTENT_LIBRARY_TASKNO}-Set-01 has been Approved    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Requirements_Prerequisite
    [Arguments]    ${table_req_list}
    [Documentation]    This keyword is used to Select Requirements in Author Content Library
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}    Frame is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select Frame    ${iframe.library_frame.screen}
    Wait Until Element Is Visible    ${label.content.author.content_library.select_task.create.select_req_screen}    ${MEDIUM_WAIT}    Select Requirement screen is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible    ${dropdown.content.author.content_library.select_req.select_table}    ${MEDIUM_WAIT}    Select table dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
    @{table_list}    Split String    ${table_req_list}    |
    FOR    ${key}    IN    @{table_list}
        @{list}    Split String    ${key}    -
        ${tableno}    Set Variable    ${list}[0]
        ${select_list}    Set Variable    ${list}[1]
        @{select_reqlist}    Split String    ${select_list}    ,
        Select From List By Label    ${dropdown.content.author.content_library.select_req.select_table}    ${tableno}
        # Wait Until Progressbar With IFrame    ${LONG_WAIT}
        FOR    ${key}    IN    @{select_reqlist}
            ${checkbox.content.author.content_library.select_req.newselect_req_no}    Update Dynamic Value    ${checkbox.content.author.content_library.select_req.select_req_no}    ${key}
            Wait Until Element Is Visible    ${checkbox.content.author.content_library.select_req.newselect_req_no}    ${MEDIUM_WAIT}    Checkbox is not visible after waiting for ${SHORT_WAIT} seconds
            wait until time    3
            Select Checkbox    ${checkbox.content.author.content_library.select_req.newselect_req_no}
        END
    END
    Click Button In VLMS    Save
    Run Keyword And Continue On Failure    Verify Confirmation Popup    Requirements have been saved    btnMessageOk
    Click Navigation Buttons In Screen    Close

Create Custom Risk Model_Prerequisite
    # robocop: disable=too-long-keyword
    [Arguments]    ${table_name_list}    ${username}    ${password}
    [Documentation]    This keyword is used to create custom risk model
    ${count}    Get Length    ${table_name_list}
    FOR    ${key}    IN RANGE    0    ${count}
        ${riskmodel_data}    Set Variable     ${table_name_list}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'RiskModelName' in ${riskmodel_data}    Enter Text In Mandatory Fields    RiskType    ${riskmodel_data}[RiskModelName]
        IF    'Justification' in ${riskmodel_data}    Enter Comments/Description    txtJustify    ${riskmodel_data}[Justification]
        IF    'Description' in ${riskmodel_data}    Enter Comments/Description    txtDescription    ${riskmodel_data}[Description]
        IF    'RiskModel' in ${riskmodel_data}    Select Value From Dropdown    ddlRiskModel    ${riskmodel_data}[RiskModel]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${riskmodel_data}[RiskModel]'=='Custom'    Enter Custom Risk Model Details_Prerequisite    ${riskmodel_data}
        IF    '${riskmodel_data}[RiskModel]'=='FMEA'    Enter FMEA Risk Model Details_Prerequisite    ${riskmodel_data}
        ${button.common.newname}    Update Dynamic Value    ${button.common.name}    btnSubmit
        Wait Until Element Is Visible    ${button.common.newname}    ${MEDIUM_WAIT}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${button.common.newname}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit    Create
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${riskmodel_data}[RiskModelName] Risk Model has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Enter FMEA Risk Model Details_Prerequisite
    # robocop: disable=too-long-keyword
    [Arguments]    ${riskmodel_data}
    [Documentation]    This keyword is used to create custom risk model
    ${factorlevel_names}    Split String    ${riskmodel_data}[FactorLevelNames]    ,
    ${factor_count}    Get Length    ${factorlevel_names}
    ${row_no}    Set Variable    2
    FOR    ${counter}    IN RANGE    0    ${factor_count}
        Select The FMEA Section    ${factorlevel_names}[${counter}]
        Select Value From Dropdown    select2-gvMain_ctl0${row_no}_ddlRows-container    ${riskmodel_data}[No.ofRows]
        IF    '${factorlevel_names}[${counter}]'=='Severity'    Enter Values in Section For FMEA_Prerequisite    ${riskmodel_data}[SeverityValues]    ${row_no}
        IF    '${factorlevel_names}[${counter}]'=='Probability'    Enter Values in Section For FMEA_Prerequisite    ${riskmodel_data}[ProbabilityValues]    ${row_no}
        IF    '${factorlevel_names}[${counter}]'=='Detectability'    Enter Values in Section For FMEA_Prerequisite    ${riskmodel_data}[DetectabilityValues]    ${row_no}
        ${row_no}    Evaluate    ${row_no}+1
    END
    Select The FMEA Section    Risk Class
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    select2-gvMain_ctl05_ddlRows-container    ${riskmodel_data}[No.ofRows]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Values in Risk Class Section For FMEA_Prerequisite    ${riskmodel_data}[RiskClassValues]
    Select The FMEA Section    Risk Priority Number
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    select2-gvMain_ctl06_ddlRows-container    ${riskmodel_data}[No.ofRows]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Values in Risk Priority Number Section For FMEA_Prerequisite    ${riskmodel_data}[RiskPriorityNumberValues]
    IF    'ProcessModel' in ${riskmodel_data}    Select Value From Dropdown    select2-ddlProcessbased-container    ${riskmodel_data}[ProcessModel]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${riskmodel_data}[ProcessModel]'=='Requirement Level'
        Enter And Verify Details In Business Rule For Requirement Level Section    ${riskmodel_data}
    END

Select The FMEA Section
    [Arguments]    ${section_name}
    [Documentation]    Navigate to the section
    ${label.newsection}    Update Dynamic Value    ${label.section.FMEA}    ${section_name}
    Wait Until Element Is Visible    ${label.newsection}    ${MEDIUM_WAIT}    ${section_name} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.newsection}

Enter Custom Risk Model Details_Prerequisite
    # robocop: disable=too-long-keyword
    [Arguments]    ${riskmodel_data}
    [Documentation]    This keyword is used to create custom risk model
    Enter Details In Create Risk Model Page    ${riskmodel_data}
    IF    'ProcessModel' in ${riskmodel_data}    Select Value From Dropdown    select2-ddlProcessbased-container    ${riskmodel_data}[ProcessModel]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter And Verify Details In Business Rule For Requirement Level Section    ${riskmodel_data}
    IF    'AdditionalFactorLevel' in ${riskmodel_data}    Select Value From Dropdown    select2-ddlNoofCustomfactor-container    ${riskmodel_data}[AdditionalFactorLevel]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FactorLevelNames' in ${riskmodel_data}
        Enter Details In Select Additional Factors Section    ${riskmodel_data}
        Click Button In VLMS    Save Additional Factor
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'AdditionalSectionDetails' in ${riskmodel_data}
        @{add_section_details}    Split String    ${riskmodel_data}[AdditionalSectionDetails]    ||
        FOR    ${key}    IN    @{add_section_details}
            @{section_list}    Split String    ${key}    -
            ${section_name}    Set Variable    ${section_list}[0]
            ${no_of_rows}    Set Variable    ${section_list}[1]
            ${section_details}    Set Variable    ${section_list}[2]
            Select The Section And Enter Number Of Rows    ${section_name}    ${no_of_rows}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Enter Values In Added Additional Factor Level Grid    ${section_name}    ${section_details}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Verify Entered Details Under Added Additional Factor Level Grid    ${section_name}    ${no_of_rows}    ${section_details}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END

Enter Values For Severity Section_Prerequisite
    [Arguments]    ${risk_data}
    [Documentation]    This keyword is used to enter values for fields under severity section
    @{severity_values}    Split String    ${risk_data}[SeverityValues]    |
    ${rows}    Get Length    ${severity_values}
    FOR    ${row}    IN RANGE    0    ${rows}
        ${row_values}    Split String    ${severity_values}[${row}]    ,
        ${line}    Set Variable    ${row}+1
        Enter Value For The Selected Section TextField_Prerequisite    gvMain    txtFieldTitle    ${line}    ${row_values}[0]
        Enter Value For The Selected Section TextField_Prerequisite    gvMain    txtFrom    ${line}    ${row_values}[1]
        Enter Value For The Selected Section TextField_Prerequisite    gvMain    txtTo    ${line}    ${row_values}[2]
        Enter Value For The Selected Section TextField_Prerequisite    gvMain    txtFieldDesc    ${line}    ${row_values}[3]
    END
    IF    'ProcessModel' in ${risk_data}    Select Value From Dropdown    select2-ddlProcessbased-container    ${risk_data}[ProcessModel]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Values in Section For FMEA_Prerequisite
    [Arguments]    ${risk_data}    ${field_No}
    [Documentation]    This keyword is used to enter values for fields under severity section
    ${severity_values}    Split String    ${risk_data}    |
    ${rows}    Get Length    ${severity_values}
    FOR    ${row}    IN RANGE    0    ${rows}
        ${row_values}    Split String    ${severity_values}[${row}]    ,
        ${line}    Set Variable    ${row}+1
        Enter Value For The Selected Section TextField_Prerequisite    gvMain_ctl0${field_No}    txtFieldTitle    ${line}    ${row_values}[0]
        Enter Value For The Selected Section TextField_Prerequisite    gvMain_ctl0${field_No}    txtFrom    ${line}    ${row_values}[1]
        Enter Value For The Selected Section TextField_Prerequisite    gvMain_ctl0${field_No}    txtTo    ${line}    ${row_values}[2]
        Enter Value For The Selected Section TextField_Prerequisite    gvMain_ctl0${field_No}    txtFieldDesc    ${line}    ${row_values}[3]
    END

Enter Values in Risk Class Section For FMEA_Prerequisite
    [Arguments]    ${risk_data}
    [Documentation]    This keyword is used to enter values for fields under severity section
    ${risk_class}    Split String    ${risk_data}    |
    ${rows}    Get Length    ${risk_class}
    ${field}    Set Variable    2
    FOR    ${row}    IN RANGE    0    ${rows}
        ${row_values}    Split String    ${risk_class}[${row}]    ,
        ${line}    evaluate    ${row}+1
        ${line_no}    Set Variable    ${line}
        Enter Value For The Selected Section TextField_Prerequisite    gvMain_ctl05    txtFieldTitle    ${line_no}    ${row_values}[0]
        Enter Value For The Selected Section TextField_Prerequisite    gvMain_ctl05    txtFrom    ${line_no}    ${row_values}[1]
        Enter Value For The Selected Section TextField_Prerequisite    gvMain_ctl05    txtTo    ${line_no}    ${row_values}[2]
        Select Value From Dropdown for Select    //select[@id="gvMain_ctl05_gvFieldSave_ctl0${field}_ddlcolor"]    ${row_values}[3]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Value For The Selected Section TextField_Prerequisite    gvMain_ctl05    txtFieldDesc    ${line_no}    ${row_values}[4]
        ${field}    evaluate    ${field}+1
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Enter Values in Risk Priority Number Section For FMEA_Prerequisite
    [Arguments]    ${risk_data}
    [Documentation]    This keyword is used to enter values for fields under severity section
    ${risk_class}    Split String    ${risk_data}    |
    ${rows}    Get Length    ${risk_class}
    ${field}    Set Variable    2
    FOR    ${row}    IN RANGE    0    ${rows}
        ${row_values}    Split String    ${risk_class}[${row}]    ,
        ${line}    evaluate    ${row}+1
        ${line_no}    Set Variable    ${line}
        Enter Value For The Selected Section TextField_Prerequisite    gvMain_ctl06    txtFieldTitle    ${line_no}    ${row_values}[0]
        Enter Value For The Selected Section TextField_Prerequisite    gvMain_ctl06    txtFrom    ${line_no}    ${row_values}[1]
        Enter Value For The Selected Section TextField_Prerequisite    gvMain_ctl06    txtTo    ${line_no}    ${row_values}[2]
        Select Value From Dropdown for Select    //select[@id="gvMain_ctl06_gvFieldSave_ctl0${field}_ddlcolor"]    ${row_values}[3]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Value For The Selected Section TextField_Prerequisite    gvMain_ctl06    txtFieldDesc    ${line_no}    ${row_values}[4]
        ${field}    evaluate    ${field}+1
    END

Enter Value For The Selected Section TextField_Prerequisite
    [Arguments]    ${section_name}    ${field_name}    ${row}    ${value}
    [Documentation]    This Keyword is used to enter data into the text field
    ${textbox.risk.create.riskmodel.severity.newlevel}    Update Dynamic Values     ${textbox.risk.create.riskmodel.severity.levelname.pre}   ${section_name}    ${field_name}
    Wait Until Element Is Visible    (${textbox.risk.create.riskmodel.severity.newlevel})[${row}]    ${MEDIUM_WAIT}    ${field_name} is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${value}'!='None'    Input Text    (${textbox.risk.create.riskmodel.severity.newlevel})[${row}]    ${value}

Enter Details In Business Rule For Requirement Level Section_Prerequisite
    [Arguments]    ${risk_data}
    [Documentation]    This keyword is used to enter the values for the fields under business rule for requirement level section
    IF    'RiskFactor' in ${risk_data}    Select Value From Dropdown    select2-gvBusinessruleReq_ctl02_grvAddReq_ctl02_ddlRiskFactor-container    ${risk_data}[RiskFactor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ValidationScoreFrom' in ${risk_data}    Enter Comments/Description    gvBusinessruleReq_ctl02_grvAddReq_ctl02_txtFrom    ${risk_data}[ValidationScoreFrom]
    IF    'ValidationScoreTo' in ${risk_data}    Enter Comments/Description    gvBusinessruleReq_ctl02_grvAddReq_ctl02_txtTo   ${risk_data}[ValidationScoreTo]
    IF    'ProcessCondition' in ${risk_data}    Select Dropdown Value With Partial Text    select2-gvBusinessruleReq_ctl02_ddlProcessRequirement-container    ${risk_data}[ProcessCondition]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details In Select Additional Factor Section_Prerequisite
    [Arguments]    ${risk_data}
    [Documentation]    This keyword is used to enter data for fields under select additional factor section
    @{factorlevel_names}    Split String    ${risk_data}[FactorLevelNames]    ,
    @{factorlevel_descriptions}    Split String    ${risk_data}[FactorLevelDescriptions]    ,
    ${count}    Get Length    ${factorlevel_names}
    FOR    ${row}    IN RANGE    1    ${count}+1
        ${index}    Evaluate    ${row}-1
        Enter Value For The Selected Section TextField_Prerequisite    gvCustomFactor    txtName    ${row}    ${factorlevel_names}[${index}]
        Enter Value For The Selected Section TextField_Prerequisite    gvCustomFactor    txtDescription    ${row}    ${factorlevel_descriptions}[${index}]
    END

Verify Number Of Rows Dropdown Field Is Displayed_Prerequisite
    [Arguments]    ${sectionname}
    [Documentation]    This keyword is used to Verify the No. of rows dropdown field under severity section
    ${dropdown.risk.create.riskmodel.newnoof_rows}    Update Dynamic Value    ${dropdown.risk.create.riskmodel.noof_rows}    ${sectionname}
    Wait Until Element Is Visible   ${dropdown.risk.create.riskmodel.newnoof_rows}    ${MEDIUM_WAIT}    No. of rows dropdown field is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Select Rows And Enter Level Name_Prerequisite
    [Arguments]    ${sectionvalues}    ${dropdownid}    ${levelanameid}    ${descriptionid}
    [Documentation]    This keyword is used to enter number of rows and level name for the selected section
    ${sectionvalues}    Split String    ${sectionvalues}    ,
    Select Value From Dropdown    ${dropdownid}    ${sectionvalues}[0]
    Enter Comments/Description    ${levelanameid}    ${sectionvalues}[1]
    Enter Comments/Description    ${descriptionid}    ${sectionvalues}[2]

Create Risk Framework_Prerequisite
    [Arguments]    ${riskmodel_data}    ${username}    ${password}
    ${count}    Get Length    ${riskmodel_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${risk_framework_data}    Set Variable     ${riskmodel_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Button In VLMS    Create
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'RiskFrameworkName' in ${risk_framework_data}    Enter Text In Mandatory Fields    RiskFrameWorkName    ${risk_framework_data}[RiskFrameworkName]
        IF    'TemplateType' in ${risk_framework_data}
            @{LIST}    Split String    ${risk_framework_data}[TemplateType]    ,
            FOR    ${element}    IN    @{LIST}
                ${checkbox.templatetype.risk.create.riskframework.new}    Update Dynamic Value    ${checkbox.templatetype.risk.create.riskframework}    ${element}
                Select Checkbox    ${checkbox.templatetype.risk.create.riskframework.new}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
            ${Risk_framework_ID}    Get Text    ${label.riskframeworkid.create.risk.framework}
            ${Risk_ID}   Remove String    ${Risk_framework_ID}    <
            ${Risk_ID1}   Remove String    ${Risk_ID}    >
            ${RiskID2}    Remove String    ${Risk_ID1}    [ ]
            Set Suite Variable    ${RiskID2}
            Click Element In VLMS    ${button.nextdefine.risk.create.risk framework}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    'CriticalityAssessmentTitle' in ${risk_framework_data}
                Wait Until Element Is Visible    //input[@id='gvSelectedColumn_ctl04_txtColumnHeader']    ${MEDIUM_WAIT}
                Input Text    //input[@id='gvSelectedColumn_ctl04_txtColumnHeader']    ${risk_framework_data}[CriticalityAssessmentTitle]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Select Dropdown Value With Partial Text    select2-gvSelectedColumn_ctl04_ddlRiskModel-container    ${risk_framework_data}[CriticalityAssessmentRiskModel]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Input Text    //input[@id='gvSelectedColumn_ctl05_txtColumnHeader']    ${risk_framework_data}[BusinessRuleTitle]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Enter And Verify Details In Business Rule For CriticalityAssessment Section    ${risk_framework_data}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Wait Until Element Is Visible    ${button.risk.create.risk framework.NextFailure}    ${MEDIUM_WAIT}
                Click Element In VLMS    ${button.risk.create.risk framework.NextFailure}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
            IF    'FailureModes' in ${risk_framework_data}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Wait Until Element Is Visible    ${button.risk.create.risk framework.NextRiskAssessment}    ${MEDIUM_WAIT}
                Click Element In VLMS    ${button.risk.create.risk framework.NextRiskAssessment}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
            IF    'RiskAssessmentTitle' in ${risk_framework_data}
                Wait Until Element Is Visible    //input[@id='gvSelectedColumn_ctl11_txtColumnHeader']    ${MEDIUM_WAIT}
                Input Text    //input[@id='gvSelectedColumn_ctl11_txtColumnHeader']    ${risk_framework_data}[RiskAssessmentTitle]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Select Dropdown Value With Partial Text    select2-gvSelectedColumn_ctl11_ddlRiskModel-container    ${risk_framework_data}[RiskAssessmentRiskModel]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Click Element In VLMS    ${button.risk.create.risk framework.NextRiskControl}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
            IF    'ActionPlan' in ${risk_framework_data}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Wait Until Element Is Visible    ${button.risk.create.risk framework.ActionControl}    ${MEDIUM_WAIT}
                Click Element In VLMS    ${button.risk.create.risk framework.ActionControl}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        ELSE
            ${Risk_framework_ID}    Get Text    ${label.riskframeworkid.create.risk.framework}
            ${Risk_ID}   Remove String    ${Risk_framework_ID}    <
            ${Risk_ID1}   Remove String    ${Risk_ID}    >
            ${RiskID2}    Remove String    ${Risk_ID1}    [ ]
            Set Suite Variable    ${RiskID2}
            Click Element In VLMS    ${button.nextdefine.risk.create.risk framework}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    ${textbox.columnheader.create.risk.framework}    ${MEDIUM_WAIT}
            Input Text    ${textbox.columnheader.create.risk.framework}    ${risk_framework_data}[ColumnTitle]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Dropdown Value With Partial Text    select2-gvSelectedColumn_ctl05_ddlRiskModel-container    ${risk_framework_data}[RiskModel]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Click Button In VLMS    Generate
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value For Radio Button    Approval    rbtnApprovalNo
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Submit/Reset Button    FWsubmit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    RiskFrameWork - ${risk_framework_data}[RiskFrameworkName] for ${RiskID2} has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Navigate To Decision Tree Page
    [Arguments]    ${module}    ${tab_option}    ${sub_menu_option}    ${page_title}    ${js_click}=False
    [Documentation]    Navigate to Module Tab
    Unselect Frame
    Navigate To Main Menu    ${module}    ${js_click}
    Wait Until Progressbar    ${LONG_WAIT}
    Navigate To Menu Tab    ${tab_option}
    Wait Until Progressbar    ${LONG_WAIT}
    Navigate To Decision Tree tab    ${sub_menu_option}    ${page_title}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Decision Tree tab
    [Arguments]    ${sub_menu_option}    ${page_title}
    [Documentation]    It is used to select contents in that tab
    ${button.module.tab.newcontent}    Update Dynamic Value    ${button.module.tab.content}    ${sub_menu_option}
    Wait Until Element Is Visible    ${button.module.tab.newcontent}    ${MEDIUM_WAIT}    ${sub_menu_option} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.module.tab.newcontent}
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.module.tab.content.newpage}    Update Dynamic Value    ${label.module.tab.content.page}    ${page_title}
    Wait Until Element Is Visible    ${label.module.tab.content.newpage}    ${MEDIUM_WAIT}    ${page_title} is not visible after waiting for ${MEDIUM_WAIT} seconds

Create Decision Tree_Prerequisite
    [Arguments]    ${Tree_Prerequisite_data}    ${username}    ${password}
    ${count}    Get Length    ${Tree_Prerequisite_data}
    FOR    ${key}    IN RANGE    0   ${count}
        ${decision_tree_data}    Set Variable     ${Tree_Prerequisite_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Name And Prefix Decision Tree Page    ${decision_tree_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Decision Tree For Details    ${decision_tree_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Section Details Of Decision Tree    ${decision_tree_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To Page Title Tab    Define Action
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Details In Define Action Tab For Decision Tree    ${decision_tree_data}[Questions]    ${decision_tree_data}[Answers]    ${decision_tree_data}[DecisionRequired]    ${decision_tree_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${decision_tree_data}[DecisionTreeName] decision tree has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Enter Name And Prefix Decision Tree Page
    [Arguments]    ${decision_tree_data}
    [Documentation]    It is used to enter aname and prefix details in decision tree page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DecisionTreeName' in ${decision_tree_data}    Input Text    ${textbox.system.create.decision_tree}    ${decision_tree_data}[DecisionTreeName]
    IF    'Prefix' in ${decision_tree_data}    Input Text    ${textbox.system.create.entity.prefix}    ${decision_tree_data}[Prefix]
    IF    'DecisionTreeFor' in ${decision_tree_data}    Select Value From Dropdown with Text    ddlDecisionTreeFor    ${decision_tree_data}[DecisionTreeFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Decision Tree For Details
    [Arguments]    ${decision_tree_data}
    [Documentation]    It is used to select the decision for details in decision tree page
    IF    '${decision_tree_data}[DecisionTreeFor]' == 'Content Generation'
        Select Value From Dropdown with Text    ddlContentGenerationType    ${decision_tree_data}[DuplicatesOfContent]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE IF    '${decision_tree_data}[DecisionTreeFor]' == 'GxP Assessment'
        ${button.decisiontree.newassessmentbasedon}    Update Dynamic Value    ${button.decisiontree.assessmentbasedon}    ${decision_tree_data}[AssessmentBasedOn]
        Wait Until Element Is Visible    ${button.decisiontree.newassessmentbasedon}    ${MEDIUM_WAIT}    Button is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${button.decisiontree.newassessmentbasedon}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE IF    '${decision_tree_data}[DecisionTreeFor]' == 'Risk Assessment'
        Select Dropdown Value With Partial Text    ddlRiskModel    ${decision_tree_data}[RiskModel]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Enter Section Details Of Decision Tree
    [Arguments]    ${decision_tree_data}
    [Documentation]    It is used to enter section details in decision tree page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${decision_tree_data}[DecisionTreeFor]' != 'Risk Assessment'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Input Text    ${textbox.system.create.decision_tree.section}    ${decision_tree_data}[SectionName]
        Click Element In VLMS    ${link.system.create.decision_tree.section.add}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select The Section    ${decision_tree_data}[SectionName]
        Save Questions And Answers In Section_Prerequisite    ${decision_tree_data}[Questions]    ${decision_tree_data}[Answers]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${itr}    Get Element Count    ${label.section.count}
        Set Global Variable    ${itr}
        @{section_list}=    Create List
        @{texttoappend.question}=    Create List
        FOR    ${section_key}    IN RANGE    0    ${itr}
            ${sectioname_toclick}    Get Text    (${sectiontext})[${section_key}+1]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select The Section    ${sectioname_toclick}
            ${answer_toclick}    Evaluate    ${section_key}+1
            #${answer_toclick}    Convert To String    ${answer_toclick}
            ${section_no}    Evaluate    ${section_key}+2
            ${section_no}    Convert To String    ${section_no}
            Save Questions And Answers In Section For Risk Assessment Decision Tree    ${decision_tree_data}[Questions]    ${decision_tree_data}[Answers]    ${section_no}    ${answer_toclick}
            Scroll Till Element Is Visible    //span[@id="UltraWebTab1_lblDefineQuestions"]
            Select The Section    ${sectioname_toclick}
            Append To List    ${section_list}    ${sectioname_toclick}
            Append To List    ${texttoappend.question}    ${answer_toclick}
        END
        Set Global Variable    ${section_list}
        Set Global Variable    ${texttoappend.question}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Save Questions And Answers In Section For Risk Assessment Decision Tree
    [Arguments]    ${questions}    ${answers}    ${section}    ${answer_toclick}
    [Documentation]    Its is used to save the questions and answers in the define question section
    ${splitted_questions}    Split String    ${questions}    ,
    ${splitted_questions_count}    Get Length    ${splitted_questions}
    FOR    ${question_key}    IN RANGE    0    ${splitted_questions_count}
        ${question_and_questionprefix}    Split String    ${splitted_questions}[${question_key}]    -
        ${question}    Catenate    ${question_and_questionprefix}[1]    ${answer_toclick}
        ${questionprefix}    Catenate    ${question_and_questionprefix}[0]    ${answer_toclick}
        ${textbox.system.create.decision_tree.riskassess.section.newquestion}    Update Dynamic Value    ${textbox.system.create.decision_tree.riskassess.section.question}    ${section}
        ${textbox.system.create.decision_tree.riskassess.section.newquestion_prefix}    Update Dynamic Value   ${textbox.system.create.decision_tree.riskassess.section.question_prefix}    ${section}
        Wait Until Element Is Visible    ${textbox.system.create.decision_tree.riskassess.section.newquestion}    ${MEDIUM_WAIT}
        Wait Until Element Clickable    ${textbox.system.create.decision_tree.riskassess.section.newquestion}
        Input Text    ${textbox.system.create.decision_tree.riskassess.section.newquestion}    ${question}
        Input Text    ${textbox.system.create.decision_tree.riskassess.section.newquestion_prefix}    ${questionprefix}
        ${splitted_answers}    Split String    ${answers}    |
        Enter Multiple Answers For Risk Assessment Decision Tree    ${splitted_answers}[${question_key}]    ${section}    ${answer_toclick}
        Click Element In VLMS    (${button.system.create.decision_tree.riskassess.section.save})[${answer_toclick}]
        ${label.system.create.decision_tree.section.newquestion}    Update Dynamic Values    ${label.system.create.decision_tree.section.question}    ${questionprefix}    ${question}
        Wait Until Element Is Visible    ${label.system.create.decision_tree.section.newquestion}    ${MEDIUM_WAIT}
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END

Enter Multiple Answers For Risk Assessment Decision Tree
    [Arguments]    ${answers}    ${section}    ${answer_toclick}
    [Documentation]    It is used to enter multiple answers to each question
    ${splitted_answers}    Split String    ${answers}    ,
    ${splitted_answers_count}    Get Length    ${splitted_answers}
    FOR    ${answer_key}    IN RANGE    0    ${splitted_answers_count}
        ${updated_answer_key}    Evaluate    ${answer_key}+2
        ${updated_answer_key}    Convert To String    ${updated_answer_key}
        ${textbox.system.create.decision_tree.riskassess.newanswer}    Update Dynamic Values    ${textbox.system.create.decision_tree.riskassess.answer}    ${updated_answer_key}    ${section}
        Wait Until Element Is Visible    ${textbox.system.create.decision_tree.riskassess.newanswer}    ${MEDIUM_WAIT}    Answer input textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
        Input Text   ${textbox.system.create.decision_tree.riskassess.newanswer}    ${splitted_answers}[${answer_key}]
        IF    ${answer_key}+1<${splitted_answers_count}
            Click Element In VLMS    (${link.system.create.decision_tree.riskassess.section.answer.add})[${answer_toclick}]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END

Add Validation Standard
    [Arguments]    ${validation_standard}
    [Documentation]    It is used to validation standard in define action tab
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.library_frame.screen}
    ${checkbox.validation_standard.newdecision_tree}    Update Dynamic Value    ${checkbox.validation_standard.decision_tree}    ${validation_standard}
    Wait Until Element Is Visible    ${checkbox.validation_standard.newdecision_tree}    ${MEDIUM_WAIT}
    ${status}    Run Keyword And Return Status    Checkbox Should Not Be Selected    ${checkbox.validation_standard.newdecision_tree}
    IF    '${status}' == 'True'
        Click Element In VLMS    ${checkbox.validation_standard.newdecision_tree}
    END
    Wait Until Element Is Enabled    //input[@value='Save']    ${MEDIUM_WAIT}
    Click Button In VLMS    Save

Define Question Actions For Decision Tree
    [Arguments]    ${decision_required}    ${key}    ${question}    ${decision_tree_data}
    [Documentation]    It is used to define the different actions for questions
    IF    '${decision_tree_data}[DecisionTreeFor]' == 'Content Generation'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${radiobutton.system.create.decision_tree.section.action.newdecision_required}    Update Dynamic Value    ${radiobutton.system.create.decision_tree.section.action.decision_required.pre}    ${decision_required}
        Click Element In VLMS    (${radiobutton.system.create.decision_tree.section.action.newdecision_required})[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    (${dropdown.system.create.decision_tree.section.action})[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${label.system.create.decision_tree.section.newaction}    Update Dynamic Value    ${label.system.create.decision_tree.section.action}    ${question}
        Click Element In VLMS    ${label.system.create.decision_tree.section.newaction}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE IF    '${decision_tree_data}[DecisionTreeFor]' == 'GxP Assessment'
        IF    '${decision_tree_data}[AssessmentBasedOn]' != 'Calculated values'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Element In VLMS    (${dropdown.system.create.decision_tree.section.action})[${key}]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${label.system.create.decision_tree.section.newaction}    Update Dynamic Value    ${label.system.create.decision_tree.section.action}    ${question}
            Click Element In VLMS    ${label.system.create.decision_tree.section.newaction}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE
            Select From List By Value    (${dropdown.system.creacte.decision_tree.validation_score})[${key}]    ${decision_required}    
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Element In VLMS    (${dropdown.system.create.decision_tree.section.action})[${key}]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${label.system.create.decision_tree.section.newaction}    Update Dynamic Value    ${label.system.create.decision_tree.section.action}    ${question}
            Click Element In VLMS    ${label.system.create.decision_tree.section.newaction}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    ELSE IF    '${decision_tree_data}[DecisionTreeFor]' == 'Validation Standard Assessment'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${radiobutton.system.create.decision_tree.section.action.newdecision_required}    Update Dynamic Value    ${radiobutton.system.create.decision_tree.section.action.decision_required.pre}    ${decision_required}
        Click Element In VLMS    (${radiobutton.system.create.decision_tree.section.action.newdecision_required})[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    (${dropdown.system.create.decision_tree.section.action})[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${label.system.create.decision_tree.section.newaction}    Update Dynamic Value    ${label.system.create.decision_tree.section.action}    ${question}
        Click Element In VLMS    ${label.system.create.decision_tree.section.newaction}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE IF    '${decision_tree_data}[DecisionTreeFor]' == 'Risk Assessment'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    (${dropdown.system.create.decision_tree.section.action})[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${label.system.create.decision_tree.section.newaction}    Update Dynamic Value    ${label.system.create.decision_tree.section.action.riskassess}    ${question}
        Click Element In VLMS    ${label.system.create.decision_tree.section.newaction}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE IF    '${decision_tree_data}[DecisionTreeFor]' == 'Qualification Service Request'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${radiobutton.system.create.decision_tree.section.action.newdecision_required}    Update Dynamic Value    ${radiobutton.system.create.decision_tree.section.action.decision_required.pre}    ${decision_required}
        Click Element In VLMS    (${radiobutton.system.create.decision_tree.section.action.newdecision_required})[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    (${dropdown.system.create.decision_tree.section.action})[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${label.system.create.decision_tree.section.newaction}    Update Dynamic Value    ${label.system.create.decision_tree.section.action}    ${question}
        Click Element In VLMS    ${label.system.create.decision_tree.section.newaction}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE IF    '${decision_tree_data}[DecisionTreeFor]' == 'Update Deliverable Assessment'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${radiobutton.system.create.decision_tree.section.action.newdecision_required}    Update Dynamic Value    ${radiobutton.system.create.decision_tree.section.action.decision_required.pre}    ${decision_required}
        Click Element In VLMS    (${radiobutton.system.create.decision_tree.section.action.newdecision_required})[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    (${dropdown.system.create.decision_tree.section.action})[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${label.system.create.decision_tree.section.newaction}    Update Dynamic Value    ${label.system.create.decision_tree.section.action}    ${question}
        Click Element In VLMS    ${label.system.create.decision_tree.section.newaction}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE IF    '${decision_tree_data}[DecisionTreeFor]' == 'Schedule Assessment'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    (${dropdown.system.create.decision_tree.section.action})[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${label.system.create.decision_tree.section.newaction}    Update Dynamic Value    ${label.system.create.decision_tree.section.action}    ${question}
        Click Element In VLMS    ${label.system.create.decision_tree.section.newaction}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${question}' == 'End Action'
            Input Text    (${textbox.system.create.decision_tree.define_action.frequency})[${key}]    1
            Click Element In VLMS    (${dropdown.system.create.decision_tree.section.frequency})[${key}]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${label.system.create.decision_tree.section.newaction}    Update Dynamic Value    ${label.system.create.decision_tree.section.action}    Days
            Click Element In VLMS    ${label.system.create.decision_tree.section.newaction}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END

Enter Details In Define Action Tab For Decision Tree
    [Arguments]    ${questions}    ${answers}    ${decision_required}    ${decision_tree_data}
    [Documentation]    It is used to enter all details in define action tab
    IF    '${decision_tree_data}[DecisionTreeFor]' == 'Content Generation'
        Define Action For Content Generator Decision Tree    ${questions}    ${answers}    ${decision_required}    ${decision_tree_data}
    ELSE IF    '${decision_tree_data}[DecisionTreeFor]' == 'GxP Assessment'
        Define Action For GxP Decision Tree    ${questions}    ${answers}    ${decision_required}    ${decision_tree_data}
    ELSE IF    '${decision_tree_data}[DecisionTreeFor]' == 'Validation Standard Assessment'
        Define Action For Validation Standard Decision Tree    ${questions}    ${answers}    ${decision_required}    ${decision_tree_data}
    ELSE IF    '${decision_tree_data}[DecisionTreeFor]' == 'Risk Assessment'
        Define Action For Risk Assessment Decision Tree    ${questions}    ${answers}    ${decision_tree_data}
    ELSE IF    '${decision_tree_data}[DecisionTreeFor]' == 'Qualification Service Request'
        Define Action For QSR Decision Tree    ${questions}    ${answers}    ${decision_required}    ${decision_tree_data}
    ELSE IF    '${decision_tree_data}[DecisionTreeFor]' == 'Update Deliverable Assessment'
        Define Action For Update Deliverable Assessment Decision Tree    ${questions}    ${answers}    ${decision_required}    ${decision_tree_data}
    ELSE IF    '${decision_tree_data}[DecisionTreeFor]' == 'Schedule Assessment'
        Define Action For Schedule Assessment Decision Tree    ${questions}    ${answers}    ${decision_required}    ${decision_tree_data}
    END

Define Action For QSR Decision Tree
    [Arguments]    ${questions}    ${answers}    ${decision_required}    ${decision_tree_data}
    [Documentation]    It is used for content generator decision 
    ${splitted_questions}    Split String    ${questions}    ,
    ${splitted_questions_count}    Get Length    ${splitted_questions}
    ${splitted_decision_required}    Split String    ${decision_required}    |
    FOR    ${question_key}    IN RANGE    0    ${splitted_questions_count}
        ${updated_decision_required}    Split String    ${splitted_decision_required}[${question_key}]    ,
        Wait Until Time    2
        Select Value From Dropdown    ddlQuestionRoot    ${splitted_questions}[${question_key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${splitted_answers}    Split String    ${answers}    |
        ${updated_splitted_answers}    Split String    ${splitted_answers}[${question_key}]    ,
        ${splitted_answers_count}    Get Length    ${updated_splitted_answers}
        FOR    ${answer_key}    IN RANGE    0    ${splitted_answers_count}
            ${updated_answer_key}    Evaluate    ${answer_key}+1
            ${updated_question_key}    Evaluate    ${question_key}+1
            IF    ${answer_key}==1 or ${updated_question_key}==${splitted_questions_count}
                Define Question Actions For Decision Tree    ${updated_decision_required}[${answer_key}]    ${updated_answer_key}    End Action    ${decision_tree_data}
                IF    '${updated_decision_required}[${answer_key}]'=='rbtnYes'
                    Click Element In VLMS    ${button.system.create.decision_tree.section.answer.decision_required.pre}
                    Add Generic based Content Library_Prerequisite    ${decision_tree_data}    Generic Based    ${decision_tree_data}[ContentLibrary]
                    Verify Success Message And Click Submit    btnMessageOk    2
                    Unselect Frame
                    Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}
                    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
                    Select Frame    ${iframe.framecontent}
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                END
            ELSE
                Define Question Actions For Decision Tree    ${updated_decision_required}[${answer_key}]    ${updated_answer_key}    ${splitted_questions}[${updated_question_key}]    ${decision_tree_data}
                IF    '${updated_decision_required}[${answer_key}]'=='rbtnYes'
                    Wait Until Element Is Visible     ${button.system.create.decision_tree.section.answer.decision_required.pre}    ${MEDIUM_WAIT}
                    Click Element In VLMS    ${button.system.create.decision_tree.section.answer.decision_required.pre}
                    Add Generic based Content Library_Prerequisite    ${decision_tree_data}    Generic Based    ${decision_tree_data}[ContentLibrary]
                    Verify Success Message And Click Submit    btnMessageOk    2
                    Unselect Frame
                    Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}
                    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
                    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
                    Select Frame    ${iframe.framecontent}
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                END
            END
        END
        Click Button In VLMS    Complete
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    Decision Action has been Completed    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Define Action For Content Generator Decision Tree
    [Arguments]    ${questions}    ${answers}    ${decision_required}    ${decision_tree_data}
    [Documentation]    It is used for content generator decision 
    ${splitted_questions}    Split String    ${questions}    ,
    ${splitted_questions_count}    Get Length    ${splitted_questions}
    ${splitted_decision_required}    Split String    ${decision_required}    |
    FOR    ${question_key}    IN RANGE    0    ${splitted_questions_count}
        ${updated_decision_required}    Split String    ${splitted_decision_required}[${question_key}]    ,
        Select Value From Dropdown    ddlQuestionRoot    ${splitted_questions}[${question_key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${splitted_answers}    Split String    ${answers}    |
        ${updated_splitted_answers}    Split String    ${splitted_answers}[${question_key}]    ,
        ${splitted_answers_count}    Get Length    ${updated_splitted_answers}
        FOR    ${answer_key}    IN RANGE    0    ${splitted_answers_count}
            ${updated_answer_key}    Evaluate    ${answer_key}+1
            ${updated_question_key}    Evaluate    ${question_key}+1
            IF    ${answer_key}==1 or ${updated_question_key}==${splitted_questions_count}
                Define Question Actions For Decision Tree    ${updated_decision_required}[${answer_key}]    ${updated_answer_key}    End Action    ${decision_tree_data}
                IF    '${updated_decision_required}[${answer_key}]'=='rbtnYes'
                    Click Element In VLMS    ${button.system.create.decision_tree.section.answer.decision_required.pre}
                    Add Manual Content Library_Prerequisite    Entity Based    ${decision_tree_data}[Entity]    ${decision_tree_data}[ContentLibrary]
                    Verify Success Message And Click Submit    btnMessageOk    2
                    Unselect Frame
                    Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}
                    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
                    Select Frame    ${iframe.framecontent}
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                END
            ELSE
                Define Question Actions For Decision Tree    ${updated_decision_required}[${answer_key}]    ${updated_answer_key}    ${splitted_questions}[${updated_question_key}]    ${decision_tree_data}
                IF    '${updated_decision_required}[${answer_key}]'=='rbtnYes'
                    Click Element In VLMS    ${button.system.create.decision_tree.section.answer.decision_required.pre}
                    Add Manual Content Library_Prerequisite    Entity Based    ${decision_tree_data}[Entity]    ${decision_tree_data}[ContentLibrary]
                    Verify Success Message And Click Submit    btnMessageOk    2
                    Unselect Frame
                    Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}
                    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
                    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
                    Select Frame    ${iframe.framecontent}
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                END
            END
        END
        Click Button In VLMS    Complete
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    Decision Action has been Completed    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END    

Define Action For GxP Decision Tree
    [Arguments]    ${questions}    ${answers}    ${decision_required}    ${decision_tree_data}
    [Documentation]    It is used for content generator decision 
    ${splitted_questions}    Split String    ${questions}    ,
    ${splitted_questions_count}    Get Length    ${splitted_questions}
    ${splitted_decision_required}    Split String    ${decision_required}    |
    FOR    ${question_key}    IN RANGE    0    ${splitted_questions_count}
        ${updated_decision_required}    Split String    ${splitted_decision_required}[${question_key}]    ,
        Select Value From Dropdown    ddlQuestionRoot    ${splitted_questions}[${question_key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${splitted_answers}    Split String    ${answers}    |
        ${updated_splitted_answers}    Split String    ${splitted_answers}[${question_key}]    ,
        ${splitted_answers_count}    Get Length    ${updated_splitted_answers}
        FOR    ${answer_key}    IN RANGE    0    ${splitted_answers_count}
            ${updated_answer_key}    Evaluate    ${answer_key}+1
            ${updated_question_key}    Evaluate    ${question_key}+1
            IF    ${answer_key}==1 or ${updated_question_key}==${splitted_questions_count}
                Define Question Actions For Decision Tree    ${updated_decision_required}[${answer_key}]    ${updated_answer_key}    End Action    ${decision_tree_data}
            ELSE
                Define Question Actions For Decision Tree    ${updated_decision_required}[${answer_key}]    ${updated_answer_key}    ${splitted_questions}[${updated_question_key}]    ${decision_tree_data}
            END
        END
        Click Button In VLMS    Complete
         Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    Decision Action has been Completed    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    '${decision_tree_data}[AssessmentBasedOn]' != 'Calculated values'
        ${question_GxP1}    Split String    ${splitted_questions}[0]    -
        ${question_GxP2}    Split String    ${splitted_questions}[1]    -
        ${result_GxP}    Split String    ${answers}    |
        ${updated_result_GxP}    Split String    ${result_GxP}[0]    ,
        Select From List By Label    (${dropdown.system.create.decision_tree.impact})[1]    ${question_GxP1}[1]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select From List By Label    (${dropdown.system.create.decision_tree.impact_result})[1]    ${updated_result_GxP}[0]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select From List By Label    (${dropdown.system.create.decision_tree.impact})[2]    ${question_GxP2}[1]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select From List By Label    (${dropdown.system.create.decision_tree.impact_result})[2]    ${updated_result_GxP}[1]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        ${splitted_score}    Split String    ${decision_tree_data}[ValidationScore-Score]    |
        ${splitted_requirement}    Split String    ${decision_tree_data}[ValidationScore-Requirement]    |
        ${splitted_score_count}    Get Length    ${splitted_score}
        IF    '${decision_tree_data}[ValidationScore-Condition]' == 'Between'
            FOR    ${score_key}    IN RANGE    0    ${splitted_score_count}
                ${splitted_key}    Split String    ${splitted_score}[${score_key}]    ,
                ${updated_score_key}    Evaluate    ${score_key}+1
                Select From List By Label    (${dropdown.system.create.decision_tree.gxp_impact.condition})[${updated_score_key}]    Between
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Input Text    (${dropdown.system.create.decision_tree.gxp_impact.validationscore.from})[${updated_score_key}]    ${splitted_key}[0]
                Input Text    (${dropdown.system.create.decision_tree.gxp_impact.validationscore.to})[${updated_score_key}]    ${splitted_key}[1]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Select From List By Label    (${dropdown.system.create.decision_tree.gxp_impact.requirement})[${updated_score_key}]    ${splitted_requirement}[${score_key}]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        ELSE
            FOR    ${score_key}    IN RANGE    0    ${splitted_score_count}
                ${updated_score_key}    Evaluate    ${score_key}+1
                Select From List By Label    (${dropdown.system.create.decision_tree.gxp_impact.condition})[${updated_score_key}]    =
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Input Text    (${dropdown.system.create.decision_tree.gxp_impact.validationscore.equalto})[${updated_score_key}]    ${splitted_score}[${score_key}]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Select From List By Label    (${dropdown.system.create.decision_tree.gxp_impact.requirement})[${updated_score_key}]    ${splitted_requirement}[${score_key}]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select From List By Label    ${dropdown.system.create.decision_tree.impact_default}    GxP Impact
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Define Action For Validation Standard Decision Tree
    [Arguments]    ${questions}    ${answers}    ${decision_required}    ${decision_tree_data}
    [Documentation]    It is used for content generator decision 
    ${splitted_questions}    Split String    ${questions}    ,
    ${splitted_questions_count}    Get Length    ${splitted_questions}
    ${splitted_decision_required}    Split String    ${decision_required}    |
    FOR    ${question_key}    IN RANGE    0    ${splitted_questions_count}
        ${updated_decision_required}    Split String    ${splitted_decision_required}[${question_key}]    ,
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown    ddlQuestionRoot    ${splitted_questions}[${question_key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${splitted_answers}    Split String    ${answers}    |
        ${updated_splitted_answers}    Split String    ${splitted_answers}[${question_key}]    ,
        ${splitted_answers_count}    Get Length    ${updated_splitted_answers}
        FOR    ${answer_key}    IN RANGE    0    ${splitted_answers_count}
            ${updated_answer_key}    Evaluate    ${answer_key}+1
            ${updated_question_key}    Evaluate    ${question_key}+1
            IF    ${answer_key}==1 or ${updated_question_key}==${splitted_questions_count}
                Define Question Actions For Decision Tree    ${updated_decision_required}[${answer_key}]    ${updated_answer_key}    End Action    ${decision_tree_data}
                IF    '${updated_decision_required}[${answer_key}]'=='rbtnYes'
                    Click Element In VLMS    ${button.system.create.decision_tree.section.answer.decision_required}
                    Add Validation Standard    ${decision_tree_data}[Validation Standard]
                    Wait Until Element Is Visible    //div[@id="val1_pnlConfirmationMessage" and not(contains(@style,"display: none;"))]//following::input[@id="btnMessageOk"]    ${MEDIUM_WAIT}
                    Click Element In VLMS    //div[@id="val1_pnlConfirmationMessage" and not(contains(@style,"display: none;"))]//following::input[@id="btnMessageOk"]
                    # Run Keyword And Continue On Failure    Verify Confirmation Popup    Deliverables saved    btnMessageOk
                    Unselect Frame
                    Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}
                    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
                    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
                    Select Frame    ${iframe.framecontent}
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                END
            ELSE
                Define Question Actions For Decision Tree    ${updated_decision_required}[${answer_key}]    ${updated_answer_key}    ${splitted_questions}[${updated_question_key}]    ${decision_tree_data}
                IF    '${updated_decision_required}[${answer_key}]'=='rbtnYes'
                    Click Element In VLMS    ${button.system.create.decision_tree.section.answer.decision_required}
                    Add Validation Standard    ${decision_tree_data}[Validation Standard]
                    Wait Until Element Is Visible    //div[@id="val1_pnlConfirmationMessage" and not(contains(@style,"display: none;"))]//following::input[@id="btnMessageOk"]    ${MEDIUM_WAIT}
                    Click Element In VLMS    //div[@id="val1_pnlConfirmationMessage" and not(contains(@style,"display: none;"))]//following::input[@id="btnMessageOk"]
                    # Run Keyword And Continue On Failure    Verify Confirmation Popup    Deliverables saved    btnMessageOk
                    Unselect Frame
                    Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}
                    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
                    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
                    Select Frame    ${iframe.framecontent}
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                END
            END
        END
        Click Button In VLMS    Complete
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    Decision Action has been Completed    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Define Action For Risk Assessment Decision Tree
    [Arguments]    ${questions}    ${answers}    ${decision_tree_data}
    [Documentation]    It is used for risk assessment decision
    ${splitted_questions}    Split String    ${questions}    ,
    ${splitted_questions_count}    Get Length    ${splitted_questions}
    ${index_itr}    Set Variable    0
    FOR    ${section_key}    IN RANGE    0    ${itr}
        Select From List By Label    ${dropdown.system.creacte.decision_tree.riskmodel_factor}    ${section_list}[${section_key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        FOR    ${question_key}    IN RANGE    0    ${splitted_questions_count}
            ${question_and_questionprefix}    Split String    ${splitted_questions}[${question_key}]    -
            ${question}    Catenate    ${question_and_questionprefix}[1]    ${texttoappend.question}[${index_itr}]
            #${questionprefix}    Catenate    ${question_and_questionprefix}[0]    ${texttoappend.question}[${question_key}]
            Select Dropdown Value With Partial Text    ddlQuestionRoot    ${question}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${splitted_answers}    Split String    ${answers}    |
            ${updated_splitted_answers}    Split String    ${splitted_answers}[${question_key}]    ,
            ${splitted_answers_count}    Get Length    ${updated_splitted_answers}
            FOR    ${answer_key}    IN RANGE    0    ${splitted_answers_count}
                ${updated_answer_key}    Evaluate    ${answer_key}+1
                ${updated_question_key}    Evaluate    ${question_key}+1
                IF    ${answer_key}==1 or ${updated_question_key}==${splitted_questions_count}
                    Define Question Actions For Decision Tree    None    ${updated_answer_key}    End Action    ${decision_tree_data}
                     Wait Until Progressbar With IFrame    ${LONG_WAIT}
                ELSE
                    ${question_and_questionprefix}    Split String    ${splitted_questions}[${updated_question_key}]    -
                    ${question}    Catenate    ${question_and_questionprefix}[1]    ${texttoappend.question}[${index_itr}]
                    Define Question Actions For Decision Tree    None    ${updated_answer_key}    ${question}    ${decision_tree_data}
                     Wait Until Progressbar With IFrame    ${LONG_WAIT}
                END
            END
            Click Button In VLMS    Complete
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Run Keyword And Continue On Failure    Verify Confirmation Popup    Decision Action has been Completed    btnMessageOk
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    ${index_itr}    Evaluate    ${index_itr}+1    
    END
    FOR    ${section_key}    IN RANGE    0    ${itr}
        ${updated_section_key}    Evaluate    ${section_key}+1
         Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    (${tab.system.create.decision_tree.business_rule_riskassess})[${updated_section_key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select From List By Index    ${dropdown.system.create.decision_tree.impact}    1
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select From List By Index    ${dropdown.system.create.decision_tree.impact_result}    2
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select From List By Index    ${dropdown.system.create.decision_tree.business_rule_riskassess.riskfactor}    3
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select From List By Index    ${dropdown.system.create.decision_tree.impact_default}    5
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Create Validation Standard
    [Arguments]    ${validation_standard}    ${User}    ${User_password}
    ${count}    Get Length    ${validation_standard}
    FOR    ${key}    IN RANGE    0    ${count}
        ${validation_standard_data}    Set Variable    ${validation_standard}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    txtRegulationName    3
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Text In Mandatory Fields    RegulationName     ${validation_standard_data}[ValidationStandardName]
        Wait Until Element Is Visible    txtPrefix    2
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Text In Mandatory Fields    Prefix     ${validation_standard_data}[Prefix] 
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${User}    ${User_password}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${validation_standard_data}[ValidationStandardName] Validation Standard has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Bind_Decision_Tree
    [Arguments]    ${validation_standard}    ${User}    ${User_password}
    ${count}    Get Length    ${validation_standard}
    FOR    ${key}    IN RANGE    0    ${count}
        ${Bind_decision}    Set Variable    ${validation_standard}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'BoundType' in ${Bind_decision}    Select Value For Radio Button    BindDecisionTree    ${Bind_decision}[BoundType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${status}    Run Keyword And Return Status    Element Should Be Visible    //div[@id="updpnlAssociate"]
        IF    '${status}' == 'True'
            ${checkbox.category.content.bind.decisiontree.new}    Update Dynamic Value    ${checkbox.category.content.bind.decisiontree}    ${Bind_decision}[Category]
            Scroll Element Into View    ${checkbox.category.content.bind.decisiontree.new}
            Wait Until Time    2
            Click Element In VLMS    ${checkbox.category.content.bind.decisiontree.new}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    'DecisionTreeType' in ${Bind_decision}    Select Value From Dropdown    ddlDecisionTreeType    ${Bind_decision}[DecisionTreeType]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${checkbox.decisiontree.content.bind.decisiontree.new}    Update Dynamic Value    ${checkbox.decisiontree.content.bind.decisiontree}    ${Bind_decision}[DecisionTreeName]
            Click Element In VLMS    ${checkbox.decisiontree.content.bind.decisiontree.new}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE
            Click Element In VLMS    //td[@class="dxeButton dxeButtonEditButton"]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${checkbox.category.content.bind.decisiontree.new}    Update Dynamic Value    ${checkbox.category.content.bind.decisiontree.sp2}    ${Bind_decision}[Category]
            Scroll Element Into View    ${checkbox.category.content.bind.decisiontree.new}
            Wait Until Time    2
            Click Element In VLMS    ${checkbox.category.content.bind.decisiontree.new}
            Click Element In VLMS    //td[@class="dxeButton dxeButtonEditButton"]
            IF    'DecisionTreeType' in ${Bind_decision}    Select Value From Dropdown    ddlDecisionTreeType    ${Bind_decision}[DecisionTreeType]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${checkbox.decisiontree.content.bind.decisiontree.new}    Update Dynamic Value    ${checkbox.decisiontree.content.bind.decisiontree.sp2}    ${Bind_decision}[DecisionTreeName]
            Click Element In VLMS    ${checkbox.decisiontree.content.bind.decisiontree.new}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${User}    ${User_password}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    Decision Tree has been bound    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Access Cross-Site Profile
    [Arguments]    ${CrossSite}
    ${count}    Get Length    ${CrossSite}
    FOR    ${key}    IN RANGE    0    ${count}
        ${CrossSite_data}    Set Variable    ${CrossSite}[${key}]
        Navigate To Module Tab    Administration    Create    Cross-Site Profile    Cross-Site Profile
        Select Value From Dropdown    select2-ddlFromSite-container    ${OLDSITE_NAME}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown    select2-ddlFromRole-container    ${CrossSite_data}[OldRole]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${splited_userID}    Split String    ${GROUP_USERS}    ,
        ${userIDcount}    Get Length    ${splited_userID}
        FOR    ${ID}    IN RANGE    0    ${userIDcount}
            ${checkbox.newselectallusers.crosssiteprofile}    Update Dynamic Value    ${checkbox.selectallusers.crosssiteprofile}    ${splited_userID}[${ID}]
            Wait Until Element Is Visible     ${checkbox.newselectallusers.crosssiteprofile}    ${MEDIUM_WAIT}
            Click Element In VLMS    ${checkbox.newselectallusers.crosssiteprofile}
            wait until time    1
        END
        Select Submit/Reset Button    Update
        Wait Until Element Is Visible    ${table.crosssiteprofile.selectedusers}
        Select Value From Dropdown    select2-ddlToSite-container    ${SITE_NAME}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown    select2-ddlRoleG-container    ${CrossSite_data}[Role Name]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Text In Mandatory Fields    Comments    Cross site access
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    Cross-Site Profile has been set    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Primary Site Setup
    [Arguments]    ${primarySite}    ${User}    ${User_password}
    ${count}    Get Length    ${primarySite}
    FOR    ${key}    IN RANGE    0    ${count}
        ${primarySite_data}    Set Variable    ${primarySite}[${key}]
        ${splited_userID}    Split String    ${GROUP_USERS}    ,
        ${splited_Password}    Split String    ${GROUP_USERS_PASSWORD}    ,
        ${userIDcount}    Get Length    ${splited_userID}
        FOR    ${ID}    IN RANGE    0    ${userIDcount}
            Login To VLMS Application    ${BASE_URL}    ${splited_userID}[${ID}]    ${splited_Password}[${ID}]
            Click Element In VLMS    ${label.home.profile}
            Wait Until Progressbar    ${MEDIUM_WAIT}
            Wait Until Element Is Visible    ${dropdown.profile.viewprofile}    ${SHORT_WAIT}
            Click Element In VLMS    ${dropdown.profile.viewprofile}
            Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
            Select Frame    ${iframe.framecontent}
            ${label.module.tab.content.newpage}    Update Dynamic Value    ${label.module.tab.content.page}    Change Profile
            Wait Until Element Is Visible    ${label.module.tab.content.newpage}    ${MEDIUM_WAIT}
            Select Value From Dropdown    select2-ddlSite-container    ${SITE_NAME}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Scroll Till Element Is Visible    ${button.roleprofile.submit}
            Wait Until Element Is Clickable And Click    ${button.roleprofile.submit}    ${LONG_WAIT}
            Handle Electronic Sign_Prerequisite    ${splited_userID}[${ID}]    ${splited_Password}[${ID}]    Submit
            Run Keyword And Continue On Failure    Verify Confirmation Popup    Profile has been Changed    btnMessageOk
            Logout From VLMS Application
        END
    END

Create DM ID Configuration
    [Documentation]    This keyword is sused to create Retirement
    [Arguments]    ${dmIDconfig}    ${USER}    ${USER_PASSWORD}
    ${count}    Get Length    ${dmIDconfig}
    FOR    ${key}    IN RANGE    0    ${count}
        ${dmIDconfig_data}    Set Variable    ${dmIDconfig}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To Page Title Tab    ${dmIDconfig_data}[PageTitle]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.system.create.DMuniqueID.ConetntIDName}
        IF    'ContentIDName' in ${dmIDconfig_data}    Input Text    ${textbox.system.create.DMuniqueID.ConetntIDName}    ${dmIDconfig_data}[ContentIDName]
        IF    'SelectedTags' in ${dmIDconfig_data}    Swipe Values Between Groups    ${dmIDconfig_data}[SelectedTags]    UltraWebTab1_pnltabReq_lstreqleft    UltraWebTab1_pnltabReq_lstreqright
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Separator' in ${dmIDconfig_data}    Select Value From Dropdown    ddlreqseperator    ${dmIDconfig_data}[Separator]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'SerialNo.length' in ${dmIDconfig_data}    Select Value From Dropdown    ddlreqSerialNoLength    ${dmIDconfig_data}[SerialNo.length]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${textbox.system.create.DMuniqueID.submit}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    Content ID has been configured successfully    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Create Spread Template
    [Documentation]    This keyword is sused to create Retirement
    [Arguments]    ${SpreadTemplate}    ${USER}    ${USER_PASSWORD}
    ${count}    Get Length    ${SpreadTemplate}
    FOR    ${key}    IN RANGE    0    ${count}
        ${SpreadTemplate_data}    Set Variable    ${SpreadTemplate}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Button In VLMS    Create
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${spreadtemplate.Text}    ${MEDIUM_WAIT}
        IF    'Select Content Function' in ${SpreadTemplate_data}    Select Value From Dropdown    select2-ddlTemplateType-container    ${SpreadTemplate_data}[Select Content Function]
        Wait Until Element Is Visible    ${spreadtemplate.Text}    ${MEDIUM_WAIT}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Template Name' in ${SpreadTemplate_data}    Enter Text In Mandatory Fields    BoxName    ${SpreadTemplate_data}[Template Name]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.spreadtemplate.id}    ${SHORT_WAIT}    ${label.spreadtemplate.id} is not visible after waiting for ${SHORT_WAIT} sec
        ${templateid}    Get Text    ${label.spreadtemplate.id}
        IF    'ID Format' in ${SpreadTemplate_data}    Select Value From Dropdown    select2-ddlSelReqIDFormat-container    ${SpreadTemplate_data}[ID Format]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Column Label' in ${SpreadTemplate_data}
            ${split_columnlabel}    Split String    ${SpreadTemplate_data}[Column Label]    ,
            ${split_columntype}    Split String    ${SpreadTemplate_data}[Column Type]    ,
            ${index}    Set Variable    4
            ${count}    Get Length    ${split_columnlabel}
            FOR    ${value}    IN RANGE    0    ${count}
                Wait Until Element Is Visible    ${icon.add}    ${MEDIUM_WAIT}    ${icon.add} not visible
                Click Element In VLMS    ${icon.add}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Wait Until Element Is Visible    //input[@id="grdTemplateFieldDetails_ctl0${index}_txtFieldLabel"]    ${MEDIUM_WAIT}    //input[@id="grdTemplateFieldDetails_ctl0${index}_txtFieldLabel"] is not visible
                Input Text    //input[@id="grdTemplateFieldDetails_ctl0${index}_txtFieldLabel"]    ${split_columnlabel}[${value}]
                Select Value From Dropdown    select2-grdTemplateFieldDetails_ctl0${index}_ddl    ${split_columntype}[${value}]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                ${index}    Evaluate    ${index}+1
            END
        END
        IF    'Type' in ${SpreadTemplate_data}
            ${split_Type}    Split String    ${SpreadTemplate_data}[Type]    ,
            ${split_InheritanceLevel}    Split String    ${SpreadTemplate_data}[Inheritance Level]    ,
            ${count}    Get Length    ${split_Type}
            FOR    ${list}    IN RANGE    0    ${count}
                Wait Until Element Is Visible    ${icon.add.sheet}    ${SHORT_WAIT}    ${icon.add.sheet} is not visible for ${SHORT_WAIT} seconds
                Click Element In VLMS    ${icon.add.sheet}
                Wait Until Element Clickable    ${icon.add.sheet}
                Select Value From Dropdown    select2-ddlHierarchy-container    ${split_Type}[${list}]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Select Value From Dropdown for inside select    ddlHierarchyData    ${split_InheritanceLevel}[${list}]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                IF    'Acceptance Group' in ${SpreadTemplate_data}
                    ${split_AcceptanceGroup}    Split String    ${SpreadTemplate_data}[Acceptance Group]    ,
                    Select Value From Dropdown for inside select    ddlGroup    ${split_AcceptanceGroup}[${list}]
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                    Select Value From Dropdown    select2-ddlHierarchy-container    ${split_Type}[${list}]
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                END
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Select Submit/Reset Button    SaveAddAssociateGroup
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        END
        Select Value For Radio Button    Approval    ${SpreadTemplate_data}[ApprovalRequired]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${SpreadTemplate_data}[Template Name] Spread Template ${templateid} has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Create Calender
    [Documentation]    This is used to create calender
    [Arguments]    ${calender}    ${USER}    ${USER_PASSWORD}
    ${count}    Get Length    ${calender}
    FOR    ${key}    IN RANGE    0    ${count}
        ${calender_data}    Set Variable    ${calender}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Button In VLMS    Create
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.calender}    ${MEDIUM_WAIT}    calender is not visible even after waiting for ${SHORT_WAIT} sec
        ${calenderid}    Get Text    ${label.calender.id}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Calender_Name' in ${calender_data}    Enter Text In Mandatory Fields    CalendarName    ${calender_data}[Calender_Name]
        IF    'Week starts on' in ${calender_data}    Select Value From Dropdown    select2-ddlWeekStartsOn-container    ${calender_data}[Week starts on]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Fiscal Ends on' in ${calender_data}    Select Value From Dropdown    select2-ddlFiscalYearStartsOn-container    ${calender_data}[Fiscal Ends on]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Default Time' in ${calender_data}    Enter Text In Mandatoy Field with TextField    igtxttxtDefaultStartTime    12:00AM
        IF    'DefaultEndTime' in ${calender_data}    Enter Text In Mandatoy Field with TextField    igtxttxtDefaultEndTime    11:59PM
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Calendar Checkboxes    ${calender_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'HolidayDescription' in ${calender_data}
            Enter Text In Mandatory Fields    HolidayDesc    ${calender_data}[HolidayDescription]
            Wait Until Element Is Visible    ${label.calender.schedule.date}    ${MEDIUM_WAIT}
            Click Calendar Icon In Vlms    ${label.calender.schedule.date}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Target Date    ${calender_data}[TargetDateType]    datePickerForHoliday    datePickerForHoliday_DrpPnl_Calendar1_506    datePickerForHoliday_DrpPnl_Calendar1_504    ${calender_data}[Year]    ${calender_data}[Month]    ${calender_data}[Date]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Locator Replace Text    btnHolidayAdd
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Approval' in ${calender_data}    Select Value For Radio Button    Approval    ${calender_data}[Approval]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Scroll Element Into View    //span[text()='Additional Information']
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${calender_data}[Calender_Name] Calendar ${calenderid} has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Locator Replace Text
    [Documentation]    This keyword is used to replace the text
    [Arguments]    ${Option Value}
    ${Replace Text.new}    Update Dynamic Value    ${Replace.Text}    ${Option Value}
    Wait Until Element Is Visible    ${Replace Text.new}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${Replace Text.new}

Enter Text In Mandatoy Field with TextField
    [Documentation]    This keyword is used to enter text in mandatory textbox field
    [Arguments]    ${text_field}    ${text}
    ${textbox.common.mandatory.newtext_field}    Update Dynamic Value    ${textbox.common.mandatory.textfieldsarea}    ${text_field}
    Wait Until Element Is Visible    ${textbox.common.mandatory.newtext_field}    ${MEDIUM_WAIT}    ${text_field} is not visible after waiting ${MEDIUM_WAIT} seconds
    Javascript Click    ${textbox.common.mandatory.newtext_field}
    Javascript Input Text    ${textbox.common.mandatory.newtext_field}    ${text}

Select Calendar Checkboxes
    [Documentation]    Select checkboxes for calendar.
    [Arguments]    ${calender_data}
    ${index}    Set Variable    0
    ${checkbox}    Split String    ${calender_data}[WorkingDays]    ,
    # @{check_box}    Create List    ${checkbox}
    # ${count}    Get Length    @{check_box}
    FOR    ${value}    IN    @{check_box}
        ${label.calender.checkboxes}    Update Dynamic Value    ${label.checkbox}    ${value}
        Scroll Element Into View    ${label.calender.checkboxes}
        Wait Until Time    2
        Select Checkbox    ${label.calender.checkboxes}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Select Value From Dropdown for inside select
    [Documentation]    This keyword is used to select value from a dropdown
    [Arguments]    ${dropdown_name}    ${dropdown_value}
    ${dropdown.common.newselect}    Update Dynamic Value    ${dropdown.select.inside.click}    ${dropdown_name}
    Wait Until Element Is Visible    ${dropdown.common.newselect}    ${MEDIUM_WAIT}    ${dropdown_name} dropdown is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Element Is Clickable And Click    ${dropdown.common.newselect}    15
    ${dropdown.common.select.newvalue}    Update Dynamic Values    ${dropdown.commom.select.value.WF}    ${dropdown_name}    ${dropdown_value}
    Wait Until Element Is Visible    ${dropdown.common.select.newvalue}    ${MEDIUM_WAIT}    ${dropdown_name} ${dropdown_value} is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${dropdown.common.select.newvalue}

Create User Story Estimation
    [Arguments]    ${user_story_estimation}    ${USER_STORY}    ${USER_STORY_PASSWORD}
    [Documentation]    This is to enter the details to create A New User Story Estimation
    ${count}    Get Length    ${user_story_estimation}
    FOR    ${key}    IN RANGE    0    ${count}
        ${user_story_estimation_data}    Set Variable    ${user_story_estimation}[${key}]
        Wait Until Element Is Visible    UltraWebTab1$TabPanel1$txtFrom    ${MEDIUM_WAIT}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Text In Mandatory Header Fields   UltraWebTab1$TabPanel1$txtFrom    ${user_story_estimation_data}[From]
        Wait Until Element Is Visible    UltraWebTab1$TabPanel1$txtTo    ${SHORT_WAIT}
        Enter Text In Mandatory Header Fields   UltraWebTab1$TabPanel1$txtTo    ${user_story_estimation_data}[To]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign    ${USER_STORY}    ${USER_STORY_PASSWORD}    Submit    
        Run Keyword And Continue On Failure    Verify Confirmation Popup     User Point estimation has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To Page Title Tab    ${user_story_estimation_data}[PageTitle]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${split_BasedOn}    Split String    ${user_story_estimation_data}[BasedOn]    ,
        ${split_EstimationFor}    Split String    ${user_story_estimation_data}[EstimationFor]    ,
        ${count}    Get Length    ${split_BasedOn}
        FOR    ${key}    IN RANGE    0    ${count}
            Select Value From Dropdown    ddlEstimationType    ${split_BasedOn}[${key}]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Enter Text In Mandatory Header Fields    UltraWebTab1$TabPanel2$txtEstimationFor    ${split_EstimationFor}[${key}]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Button    ${button.userstorypoint.taskestimation.submit}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Handle Electronic Sign    ${USER_STORY}    ${USER_STORY_PASSWORD}    Submit
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Run Keyword And Continue On Failure    Verify Confirmation Popup    Task Estimation Test has been created    btnMessageOk
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END

Permission for ADHOC Audit Trail Report
    [Arguments]    ${Report_Data}    ${Rolename}
    Navigate To Module Tab for Report Manager    Report    Permissions    Role    Role Permission    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown     ${Report_Data}[RoleDD]    ${Rolename}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${Report.Module.Standard.Reports.Expand.Button}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${Report.Module.Standard.Reports.Expand.Button}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${Checkbox.Report.Module.Standard.Reports.Select.All}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${Checkbox.Report.Module.Standard.Reports.Select.All}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${Report.Module.Standard.Reports.Expand.Button}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${Report.Module.Adhoc.Report.Expand.Button}    ${MEDIUM_WAIT}
    IF    '${status}' == 'True'
        Click Element In VLMS    ${Report.Module.Adhoc.Report.Expand.Button}
        Wait Until Progressbar With IFrame    ${LONG_WAIT} 
        Wait Until Element Is Visible     ${Checkbox.Report.Module.ADHOC.Report.Select.All}    ${MEDIUM_WAIT}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Scroll To Element    ${Report.Module.Adhoc.Report.Expand.Button}
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${Checkbox.Report.Module.ADHOC.Report.Select.All.checked}
        IF    '${status}' == 'False'
            Scroll Element Into View    ${Checkbox.Report.Module.ADHOC.Report.Select.All}
            Wait Until Time    2
            Click Element In VLMS    ${Checkbox.Report.Module.ADHOC.Report.Select.All}
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${Reprot.Module.Submit.Button}    ${MEDIUM_WAIT}
    Scroll To Element    ${Reprot.Module.Submit.Button}
    Wait Until Time    2
    Select Value For Radio Button    rbtnOverrideUserYes     ${Report_Data}[Override ProfileDD]
    Wait Until Element Is Visible    ${Reprot.Module.Submit.Button}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${Reprot.Module.Submit.Button}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Are you sure want to override all User Profile to Manager Role Profile?    ${MEDIUM_WAIT}
    IF    '${status}'=='True'    Verify Notification Popup    Are you sure want to override all User Profile to Manager Role Profile?    btnOverrideAlertOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Verify Confirmation Popup    Role privilege for Manager has been assigned    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Edit Workflow
    [Documentation]    This keyword is used to Create a Group of available Users which can be applied for multiple objects
    [Arguments]    ${workflow_data}
    Login To VLMS    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Edit    Workflow    Select Group Workflow to Edit    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Edit Workflow for Second Order Users    ${workflow_data}    ${USER}    ${USER_PASSWORD}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application
 
Edit Workflow for Second Order Users
    [Documentation]    This keyword is used to create Workflow
    [Arguments]    ${workflow_data}    ${USER}    ${USER_PASSWORD}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${dict_data}    Set Variable    ${workflow_data}[0]
    Search And Select The Value From The Section    ${dict_data}[WorkflowName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.system.edit.workflow.groupuser}
    Click Element In VLMS    ${button.system.edit.workflow.groupuser}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Input Text    ${button.system.edit.workflow.searchgroup}    QZ Group2
    Click Element In VLMS    //span[text()="QZ Group2"]/preceding-sibling::input[contains(@id,"btnExpand")]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${GrpUsers}    Split String    ${GROUP_USERS}    ,
    ${splitusers}    Set Variable    ${GrpUsers}[0]
    Wait Until Element Is Visible    //span[text()="QZ Group2"]//following::a[contains(@id,"btnSearch")]
    Click Element In VLMS    //span[text()="QZ Group2"]//following::a[contains(@id,"btnSearch")]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    //span[text()="QZ Group2"]//following::input[contains(@id,"txtUserSearch")]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Clear Element Text    //span[text()="QZ Group2"]//following::input[contains(@id,"txtUserSearch")]
    Input Text    //span[text()="QZ Group2"]//following::input[contains(@id,"txtUserSearch")]    ${splitusers}
    Wait Until Time    2
    Click Element In VLMS    //table[contains(@id,"ddlUser")]//span[contains(text(),"${splitusers}")]/preceding-sibling::input[contains(@id,"ddlUser")]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${button.system.edit.workflow.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments/Description    txtComments    Edit
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Verify Confirmation Popup    ${dict_data}[WorkflowName] Workflow has been edited    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Edit Groups
    [Documentation]    This keyword is used to Create a Group of available Users which can be applied for multiple objects
    [Arguments]    ${Group_data}
    Login To VLMS    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Edit    Group    Select Group to Edit    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Edit Group    ${Group_data}    ${USER}    ${USER_PASSWORD}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application
 
Edit Group
    [Documentation]    This keyword is used to Create a Group of available Users which can be applied for multiple objects
    [Arguments]    ${Group_data}    ${USERID}    ${USER_PASSWORD}
    ${count}    Get Length    ${Group_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${dict_data}    Set Variable    ${Group_data}[${key}]
        Search And Select The Value From The Section    ${dict_data}[GroupName]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${split_data}    Split String    ${dict_data}[Users]    ,
        ${user_count}    Get Length    ${split_data}
        FOR    ${user}    IN RANGE    0    ${user_count}
            IF    '${split_data}[${user}]' != 'All users'
                Input Text    ${textbox.group}    ${split_data}[${user}]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Click Element In VLMS    ${checkbox.availableuser.groups}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ELSE
                Wait Until Element Is Visible    ${checkbox.selectalluser.groups}    ${MEDIUM_WAIT}
                Click Element In VLMS    ${checkbox.selectalluser.groups}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        END
        Enter Comments/Description    txtComments    Edited
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${USERID}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    ${dict_data}[GroupName] Group has been edited.    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END    

Define Action For Update Deliverable Assessment Decision Tree
    [Arguments]    ${questions}    ${answers}    ${decision_required}    ${decision_tree_data}
    [Documentation]    It is used for content generator decision 
    ${splitted_questions}    Split String    ${questions}    ,
    ${splitted_questions_count}    Get Length    ${splitted_questions}
    ${splitted_decision_required}    Split String    ${decision_required}    |
    FOR    ${question_key}    IN RANGE    0    ${splitted_questions_count}
        ${updated_decision_required}    Split String    ${splitted_decision_required}[${question_key}]    ,
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown    ddlQuestionRoot    ${splitted_questions}[${question_key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${splitted_answers}    Split String    ${answers}    |
        ${updated_splitted_answers}    Split String    ${splitted_answers}[${question_key}]    ,
        ${splitted_answers_count}    Get Length    ${updated_splitted_answers}
        FOR    ${answer_key}    IN RANGE    0    ${splitted_answers_count}
            ${updated_answer_key}    Evaluate    ${answer_key}+1
            ${updated_question_key}    Evaluate    ${question_key}+1
            IF    ${answer_key}==1 or ${updated_question_key}==${splitted_questions_count}
                Define Question Actions For Decision Tree    ${updated_decision_required}[${answer_key}]    ${updated_answer_key}    End Action    ${decision_tree_data}
                IF    '${updated_decision_required}[${answer_key}]'=='rbtnYes'
                    Click Element In VLMS    ${button.system.create.decision_tree.section.answer.decision_required}
                    Add Content Type Deliverable    ${decision_tree_data}[Deliverables]
                    Wait Until Time    2
                    Wait Until Element Is Visible    //div[@id="val1_pnlConfirmationMessage" and not(contains(@style,"display: none;"))]//following::input[@id="btnMessageOk"]    ${MEDIUM_WAIT}
                    Click Element In VLMS    //div[@id="val1_pnlConfirmationMessage" and not(contains(@style,"display: none;"))]//following::input[@id="btnMessageOk"]
                    # Run Keyword And Continue On Failure    Verify Confirmation Popup    Deliverables saved    btnMessageOk
                    Unselect Frame
                    Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}
                    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
                    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
                    Select Frame    ${iframe.framecontent}
                END
            ELSE
                Define Question Actions For Decision Tree    ${updated_decision_required}[${answer_key}]    ${updated_answer_key}    ${splitted_questions}[${updated_question_key}]    ${decision_tree_data}
                IF    '${updated_decision_required}[${answer_key}]'=='rbtnYes'
                    Click Element In VLMS    ${button.system.create.decision_tree.section.answer.decision_required}
                    Add Content Type Deliverable    ${decision_tree_data}[Deliverables]
                    Wait Until Time    2
                    Wait Until Element Is Visible    //div[@id="val1_pnlConfirmationMessage" and not(contains(@style,"display: none;"))]//following::input[@id="btnMessageOk"]    ${MEDIUM_WAIT}
                    Click Element In VLMS    //div[@id="val1_pnlConfirmationMessage" and not(contains(@style,"display: none;"))]//following::input[@id="btnMessageOk"]
                    # Run Keyword And Continue On Failure    Verify Confirmation Popup    Deliverables saved    btnMessageOk
                    Unselect Frame
                    Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}
                    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
                    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
                    Select Frame    ${iframe.framecontent}
                END
            END
        END
        Click Button In VLMS    Complete
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    Decision Action has been Completed    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Add Content Type Deliverable
    [Arguments]    ${deliverable}
    [Documentation]    It is used to Add Content Type Deliverable in define action tab
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.library_frame.screen}
    ${splited_deliverables}    Split String    ${deliverable}    ,
    ${count}    Get Length    ${splited_deliverables}
    FOR    ${key}    IN RANGE    0    ${count}
        ${checkbox.validation_standard.newdecision_tree}    Update Dynamic Value    ${checkbox.validation_standard.decision_tree}    ${splited_deliverables}[${key}]
        Wait Until Element Is Visible    ${checkbox.validation_standard.newdecision_tree}    ${MEDIUM_WAIT}
        ${status}    Run Keyword And Return Status    Checkbox Should Not Be Selected    ${checkbox.validation_standard.newdecision_tree}
        IF    '${status}' == 'True'
            Click Element In VLMS    ${checkbox.validation_standard.newdecision_tree}
        END
    END
    Click Button In VLMS    Save

Define Action For Schedule Assessment Decision Tree
    [Arguments]    ${questions}    ${answers}    ${decision_required}    ${decision_tree_data}
    [Documentation]    It is used for content generator decision 
    ${splitted_questions}    Split String    ${questions}    ,
    ${splitted_questions_count}    Get Length    ${splitted_questions}
    ${splitted_decision_required}    Split String    ${decision_required}    |
    FOR    ${question_key}    IN RANGE    0    ${splitted_questions_count}
        ${updated_decision_required}    Split String    ${splitted_decision_required}[${question_key}]    ,
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown    ddlQuestionRoot    ${splitted_questions}[${question_key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${splitted_answers}    Split String    ${answers}    |
        ${updated_splitted_answers}    Split String    ${splitted_answers}[${question_key}]    ,
        ${splitted_answers_count}    Get Length    ${updated_splitted_answers}
        FOR    ${answer_key}    IN RANGE    0    ${splitted_answers_count}
            ${updated_answer_key}    Evaluate    ${answer_key}+1
            ${updated_question_key}    Evaluate    ${question_key}+1
            IF    ${answer_key}==1 or ${updated_question_key}==${splitted_questions_count}
                Define Question Actions For Decision Tree    ${updated_decision_required}[${answer_key}]    ${updated_answer_key}    End Action    ${decision_tree_data}
            ELSE
                Define Question Actions For Decision Tree    ${updated_decision_required}[${answer_key}]    ${updated_answer_key}    ${splitted_questions}[${updated_question_key}]    ${decision_tree_data}
            END
        END
        Click Button In VLMS    Complete
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Verify Confirmation Popup    Decision Action has been Completed    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Create Entity Version ID Configuration
    [Documentation]    This keyword is used to create entity version ID
    [Arguments]    ${evIDconfig_data}    ${user_name}    ${password}
    ${count}    Get Length    ${evIDconfig_data}
    FOR    ${key}    IN RANGE    0    ${count}
    ${evIDconfig_data}    Set Variable    ${evIDconfig_data}[${key}]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    UltraWebTab1_TabPanel4_txtversionformat    ${LONG_WAIT}
    IF    'EntityVersionIDName' in ${evIDconfig_data}    Enter Text In Mandatory Fields Entity Version    UltraWebTab1_TabPanel4_txtversionformat    ${evIDconfig_data}[EntityVersionIDName]
    IF    'Version' in ${evIDconfig_data}    Enter Text In Mandatory Fields Entity Version    UltraWebTab1_TabPanel4_gvevDetails_ctl02_txtGvevVersion    ${evIDconfig_data}[Version]
    IF    'Prefx' in ${evIDconfig_data}    Enter Text In Mandatory Fields Entity Version    gvevDetails_ctl02_txtGvevPrefix    ${evIDconfig_data}[Prefix]
    IF    'Startng Number' in ${evIDconfig_data}    Enter Text In Mandatory Fields Entity Version    gvevDetails_ctl02_txtGvevStartingNumber    ${evIDconfig_data}[Starting Number]
    IF    'Addition Row' in ${evIDconfig_data}    Click Element In VLMS    ${button.designmanager.document.entityversion.add}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Level2' in ${evIDconfig_data}
        IF    'Version2' in ${evIDconfig_data}    Enter Text In Mandatory Fields Entity Version    UltraWebTab1_TabPanel4_gvevDetails_ctl03_txtGvevVersion    ${evIDconfig_data}[Version2]
        Wait Until Element Is Visible    select2-UltraWebTab1_TabPanel4_gvevDetails_ctl03_ddlSeparator-container    ${MEDIUM_WAIT}
        IF    'Seperator' in ${evIDconfig_data}    Select From List By Label    UltraWebTab1_TabPanel4_gvevDetails_ctl03_ddlSeparator    Dot(.)
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Level3' in ${evIDconfig_data}
        IF    'Addition Row' in ${evIDconfig_data}    Click Element In VLMS    ${button.designmanager.document.entityversion.add}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Version3' in ${evIDconfig_data}    Enter Text In Mandatory Fields Entity Version    UltraWebTab1_TabPanel4_gvevDetails_ctl04_txtGvevVersion    ${evIDconfig_data}[Version3]
        Wait Until Element Is Visible    UltraWebTab1_TabPanel4_gvevDetails_ctl04_ddlSeparator    ${MEDIUM_WAIT}
        IF    'Seperator' in ${evIDconfig_data}    Select From List By Label    UltraWebTab1_TabPanel4_gvevDetails_ctl04_ddlSeparator    Dot(.)
        Wait Until Progressbar With IFrame    ${LONG_WAIT}

    END
    IF    'Level4' in ${evIDconfig_data}
        IF    'Addition Row' in ${evIDconfig_data}    Click Element In VLMS    ${button.designmanager.document.entityversion.add}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Version4' in ${evIDconfig_data}    Enter Text In Mandatory Fields Entity Version    UltraWebTab1_TabPanel4_gvevDetails_ctl05_txtGvevVersion    ${evIDconfig_data}[Version4]
        Wait Until Element Is Visible    UltraWebTab1_TabPanel4_gvevDetails_ctl05_ddlSeparator    ${LONG_WAIT}
        IF    'Seperator' in ${evIDconfig_data}    Select From List By Label    UltraWebTab1_TabPanel4_gvevDetails_ctl05_ddlSeparator    Dot(.)
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Element Is Visible    ${button.entityversion.submit}
    Wait Until Element Clickable    ${button.entityversion.submit}
    Click Button    ${button.entityversion.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Verify Confirmation Popup    Entity Version has been configured    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    # Append Results of Test Step    Pass    DM ID has been configured

Navigate To Enity Version Format In Unique ID
    [Arguments]    ${tab_option}
    [Documentation]    It is used to select menu tab option in Design Manager
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.design.newmenu_tab}    Update Dynamic Value    ${button.uniqueid.menu_tab}    ${tab_option}
    # Select Frame    ${iframe.framecontent}
    Wait Until Element Is Visible    ${button.design.newmenu_tab}    ${MEDIUM_WAIT}    ${tab_option} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.design.newmenu_tab}

Release Summary Form Creation
    [Arguments]    ${dict_data}
    [Documentation]    This Keyword is used to Create Form
    Wait Until Element Is Visible    ${textbox.system.create.form.form_type}    ${MEDIUM_WAIT}    Form type is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${textbox.system.create.form.form_type}
    Input Text    ${textbox.system.create.form.form_type}    ${dict_data}[FormType]
    ${label.system.create.form.newform_type}    Update Dynamic Value    ${label.system.create.form.form_type}    ${dict_data}[FormType]
    Wait Until Element Is Visible    ${label.system.create.form.newform_type}    ${MEDIUM_WAIT}    form type is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.system.create.form.newform_type}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FormName' in ${dict_data}    Enter Text In Mandatory Fields    TemplateName     ${dict_data}[FormName]
    IF    'Description' in ${dict_data}    Enter Comments/Description    txtRelSummaryDesc    ${dict_data}[Description]
    ${split_name}    Split String    ${dict_data}[Section Name]    ,
    ${split_description}    Split String    ${dict_data}[Section Description]    ,
    ${split_FieldType}    Split String    ${dict_data}[Delivery / Object]    ,
    ${count}    Get Length    ${split_name}
    FOR    ${key}    IN RANGE    0    ${count}
        ${selector_index}    Set Variable    ${key+2}    
        ${selector_index_str}    Convert To String    ${selector_index}    
        ${selector_prefix}    Set Variable If    ${selector_index} < 10    l0    l  
        ${element_selector}    Set Variable        grdTableTypes1$ct${selector_prefix}${selector_index_str}$txtColHeader  
        Click Element In VLMS    ${button.system.create.form.releasesummary.add}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${textbox.system.create.form.requirementtable.SectionName.newvalue}    Update Dynamic Values    ${textbox.system.create.form.releasesummary.SectionName}    ${selector_prefix}    ${selector_index_str}
        Wait Until Element Is Visible    ${textbox.system.create.form.requirementtable.SectionName.newvalue}    ${MEDIUM_WAIT}
        Input Text    ${textbox.system.create.form.requirementtable.SectionName.newvalue}    ${split_name}[${key}]
        ${textbox.system.create.form.requirementtable.SectionDescription.newvalue}    Update Dynamic Values    ${textbox.system.create.form.releasesummary.SectionDescription}    ${selector_prefix}    ${selector_index_str}
        Wait Until Element Is Visible    ${textbox.system.create.form.requirementtable.SectionDescription.newvalue}    ${MEDIUM_WAIT}
        Input Text    ${textbox.system.create.form.requirementtable.SectionDescription.newvalue}    ${split_description}[${key}]
        Select Value From Dropdown    gvSectionDetails_ct${selector_prefix}${selector_index_str}_ddlDelObj    ${split_FieldType}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
