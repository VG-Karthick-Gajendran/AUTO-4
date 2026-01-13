*** Settings ***
Documentation     This design resource file has all the design manager keywords
Resource          ../../Config/super.resource


*** Keywords ***
# robocop: disable=unnecessary-string-conversion
Navigate To Module Tab In Design Manager
    [Arguments]    ${module}    ${tab_option}    ${js_click}=False
    [Documentation]    Navigate to Module Tab in Design Manager
    Unselect Frame
    Navigate To Main Menu    ${module}    ${js_click}
    Navigate To Menu Tab In Design Manager    ${tab_option}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Menu Tab In Design Manager
    [Arguments]    ${tab_option}
    [Documentation]    It is used to select menu tab option in Design Manager
    ${button.design.newmenu_tab}    Update Dynamic Value    ${button.design.menu_tab}    ${tab_option}
    Select Frame    ${iframe.framecontent}
    Wait Until Element Is Visible    ${button.design.newmenu_tab}    ${MEDIUM_WAIT}    ${tab_option} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.design.newmenu_tab}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Link Tab In Design Manager
    [Arguments]    ${link_tab}
    [Documentation]    It is used to select link tab option in Design Manager
    ${link.design.newtablink}    Update Dynamic Value    ${link.design.tablink}    ${link_tab}
    Wait Until Element Is Visible    ${link.design.newtablink}    ${MEDIUM_WAIT}    ${link_tab} tab is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Clickable And Click    ${link.design.newtablink}    10

Select Entity In Design Manager
    [Arguments]    ${entity}    ${version}
    [Documentation]    This keyword is used to select entity from list of entities in Design manager
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${dropdown.design.select_entity}    ${MEDIUM_WAIT}    Select Entity is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${dropdown.design.select_entity}
    Input Text    ${dropdown.design.select_entity}    ${entity}
    Wait Until Time    2
    ${dropdown.design.select_entity.newentity_name}    Update Dynamic Values    ${dropdown.design.select_entity.entity_name}    ${entity}    ${version}
    Wait Until Element Is Visible    ${dropdown.design.select_entity.newentity_name}    ${MEDIUM_WAIT}    ${entity} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Element Into View    ${dropdown.design.select_entity.newentity_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Set Focus To Element    ${dropdown.design.select_entity.newentity_name}
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${dropdown.design.select_entity.newentity_name}
    IF    '${status}' == 'False'
        Click Element With Offset    ${dropdown.design.select_entity.newentity_name}    1    1
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Option From Action Dropdown
    [Arguments]    ${option}
    [Documentation]    This keyword is used to Select an Option From Action Dropdown in Design manager
    Wait Until Element Is Visible    ${dropdown.design.action}    ${MEDIUM_WAIT}    Action dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${dropdown.design.action}
    ${dropdown.design.action.newoption}    Update Dynamic Value    ${dropdown.design.action.option}    ${option}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    5
    Wait Until Element Is Visible    ${dropdown.design.action.newoption}    ${SHORT_WAIT}    ${option} option is not visible after waiting for ${SHORT_WAIT} seconds
    Click Element In VLMS    ${dropdown.design.action.newoption}

Navigate To Create Feature Request Page
    [Arguments]    ${entity}    ${version}
    [Documentation]    This keyword will select entity and navigate to Create Feature Request Page
    Navigate To Module Tab In Design Manager    Design    Feature Request
    Wait Until Time    3
    Select Entity In Design Manager    ${entity}    ${version}
    Select Option From Action Dropdown    Create

Navigate To Create Feature Request Page And Import
    [Arguments]    ${entity}    ${version}
    [Documentation]    This keyword will select entity and navigate to Create Feature Request Page
    Navigate To Module Tab In Design Manager    Design    Feature Request
    Wait Until Time    3
    Select Entity In Design Manager    ${entity}    ${version}
    Select Option From Action Dropdown    Import

Create Feature Request
    [Arguments]    ${feature_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Feature Request
    Wait Until Element Is Visible    ${label.design.feature_request.action.create.header}    ${MEDIUM_WAIT}    Create Feature Request Page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'SelectEpic' in ${feature_data}    Select Value From Dropdown    ddlSelectEpic    ${feature_data}[SelectEpic]
    IF    'UserStory' in ${feature_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.design.feature_request.action.create.user_story}    ${MEDIUM_WAIT}    User Story textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
        Input Text   ${textbox.design.feature_request.action.create.user_story}    ${feature_data}[UserStory]
    END
    IF    'AcceptanceCriteria' in ${feature_data}
        Wait Until Element Is Visible    ${iframe.design.feature_request.action.create.accept_criteria}    ${MEDIUM_WAIT}
        Select Frame    ${iframe.design.feature_request.action.create.accept_criteria}
        Wait Until Element Is Visible    ${textbox.system.create.form.control_creation.settings.helptext}    ${MEDIUM_WAIT}
        Wait Until Time    2 
        Input Text    ${textbox.system.create.form.control_creation.settings.helptext}    ${feature_data}[AcceptanceCriteria]
        Switch To Parent Frame
    END
    IF    'Source' in ${feature_data}    Select Value From Dropdown    select2-grdProductBackLogUserStory_ctl05_ddlTitle-container    ${feature_data}[Source]
    IF    'Source' in ${feature_data}    Select Value From Dropdown    select2-grdProductBackLogUserStory_ctl06_ddlTitle-container    ${feature_data}[Priority]
    Wait Until Element Is Visible    ${label.design.feature_request.action.create.header_id}    ${MEDIUM_WAIT} 
    ${FEATURE_REQ_ID}    Get Text    ${label.design.feature_request.action.create.header_id}
    Set Suite Variable    ${FEATURE_REQ_ID}
    IF    'Button' in ${feature_data}    Select Submit/Reset Button    ${feature_data}[Button]
    IF    'eSign' in ${feature_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit    ${feature_data}[Reason]
    ${EXPECTED_MESSAGE}    Set Variable    ${FEATURE_REQ_ID} Feature Request has been created
    RETURN    ${EXPECTED_MESSAGE}
    ${FEATURE_REQ_ID_N}    Set Variable    ${FEATURE_REQ_ID}
    
Approve Feature Request
    [Arguments]    ${entity}    ${version}    ${feature_data}    ${user_name}    ${password}    ${feature_request_checkboxes}=None
    [Documentation]    This Keyword is used to Select Entity and Approve Feature Request
    Wait Until Element Is Visible    ${dropdown.design.select_entity}    ${MEDIUM_WAIT}    Select Entity is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select Entity In Design Manager    ${entity}    ${version}
    IF    'Tab' in ${feature_data}    Navigate To Link Tab In Design Manager    ${feature_data}[Tab]
    Wait Until Element Is Visible    ${checkbox.design.select_all}
    IF    'Checkbox' in ${feature_data}
        Wait Until Element Is Visible    ${checkbox.design.select_all}    ${MEDIUM_WAIT}    Select All checkbox is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    '${feature_data}[Checkbox]'=='SelectAll'
            Select Checkbox    ${checkbox.design.select_all}
        ELSE IF    '${feature_data}[Checkbox]'!='SelectAll'
            @{select_list}    Split String    ${feature_request_checkboxes}    ,
            FOR    ${key}    IN    @{select_list}
                ${checkbox.design.feature_request.accept.feature_req_id.newcheckbox}    Update Dynamic Value    ${checkbox.design.feature_request.accept.feature_req_id.checkbox}    ${key}
                Wait Until Element Is Visible    ${checkbox.design.feature_request.accept.feature_req_id.newcheckbox}    ${SHORT_WAIT}    Checkbox is not visible after waiting for ${SHORT_WAIT} seconds
                Select Checkbox    ${checkbox.design.feature_request.accept.feature_req_id.newcheckbox}
            END
        END
    END
    IF    'Action' in ${feature_data}    Select Option From Action Dropdown    ${feature_data}[Action]
    IF    'Comments' in ${feature_data}    Enter Comments/Description    txtActionComment    ${feature_data}[Comments]
    IF    'Button' in ${feature_data}    Select Submit/Reset Button    ${feature_data}[Button]
    IF    'eSign' in ${feature_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit

Navigate To Story Point Assessment Screen
    [Arguments]    ${entity}    ${version}    ${feature_req_id}
    [Documentation]    This keyword will navigate to Story Point Assessment Screen
    Navigate To Module Tab In Design Manager    Design    Feature Request
    Select Entity In Design Manager    ${entity}    ${version}
    Navigate To Link Tab In Design Manager    Backlog
    Wait Until Element Is Visible    ${label.design.feature_request.backlog.story_point_column}    ${MEDIUM_WAIT}    Story Point column is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Input Text    ${textbox.design.feature_request.search_box}    ${feature_req_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${icon.design.feature_request.backlog.search_icon}
    ${link.design.feature_request.backlog.newstory_point}    Update Dynamic Value    ${link.design.feature_request.backlog.story_point}    ${feature_req_id}
    Wait Until Element Is Visible    ${link.design.feature_request.backlog.newstory_point}    ${MEDIUM_WAIT}    Story Point link is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Clickable And Click    ${link.design.feature_request.backlog.newstory_point}    10
    Wait Until Element Is Visible    ${label.design.feature_request.backlog.storypoint_assessment_screen}    ${MEDIUM_WAIT}    Story Point Assessment Screen is not visible after waiting for ${SHORT_WAIT} seconds

Edit/Update Story Point Assessment Details
    [Arguments]    ${feature_data}
    [Documentation]    This Keyword is used to Edit/Update Story Point Assessment Details
    Select Frame    ${iframe.design.feature_request.story_point_assessment}
    IF    'StoryPointDetails' in ${feature_data}
        @{grid_list}    Split String    ${feature_data}[StoryPointDetails]    |
        FOR    ${key}    IN    @{grid_list}
            @{list}    Split String    ${key}    -
            ${grid_header}    Set Variable    ${list}[0]
            ${story_point}    Set Variable    ${list}[1]
            ${checkbox.design.feature_request.backlog.story_point_assessment.newstory_point}    Update Dynamic Values    ${checkbox.design.feature_request.backlog.story_point_assessment.story_point}    ${grid_header}    ${story_point}
            Wait Until Element Is Visible    ${checkbox.design.feature_request.backlog.story_point_assessment.newstory_point}    ${SHORT_WAIT}    Checkbox is not visible after waiting for ${SHORT_WAIT} seconds
            Select Checkbox    ${checkbox.design.feature_request.backlog.story_point_assessment.newstory_point}
        END
    END
    IF    'Comments' in ${feature_data}    Enter Comments/Description    txtComments    ${feature_data}[Comments]
    IF    'Button' in ${feature_data}    Select Submit/Reset Button DM   ${feature_data}[Button]

Navigate To Create Release Plan Page
    [Documentation]    This keyword will navigate to Create Release Plan Page
    Navigate To Module Tab In Design Manager    Design    Release Plan    True
    Click Button In VLMS    Create

Create Release Plan
    # robocop: disable=too-long-keyword
    [Arguments]    ${release_plan_data}    ${entity}    ${version}    ${feature_requests}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Release Plan
    Wait Until Element Is Visible    ${label.design.release_plan.create.header}    ${MEDIUM_WAIT}    Create Release Plan header is not visible after waiting for ${MEDIUM_WAIT} seconds
    Enter Details In Create Release Plan Page    ${release_plan_data}    ${entity}    ${version}
    IF    'ReviewerGroups' in ${release_plan_data}
        ${status}    Run Keyword And Return Status    Element Should Be Visible    //select[@id="DMWorkflows_grvReview_ctl02_ddlgrdGroupUsers"]
        IF    '${status}' == 'True'
            Select Value From Dropdown    DMWorkflows_grvReview_ctl02_ddlgrdGroup    ${release_plan_data}[ReviewerGroups]
            Select Multiple Values From A Dropdown List for Select Tag    DMWorkflows_grvReview_ctl02_ddlgrdGroupUsers    ${AVAILABLE_GROUP_USERS}
            Select Value From Dropdown    DMWorkflows_grvReview_ctl02_ddlSerial    ${release_plan_data}[ReviewSerial/Parallel]
        ELSE
            Select Multiple Values From A Dropdown List    ddlRevGroups    ${release_plan_data}[ReviewerGroups]
            Select Multiple Values From A Dropdown List    ddlRevUsers    ${AVAILABLE_GROUP_USERS}
        END
    END
    Scroll To Element    ${button.universal.submit}
    IF    'ApproverGroups' in ${release_plan_data}
        ${status}    Run Keyword And Return Status    Element Should Be Visible    //select[@id="DMWorkflows_grvApprove_ctl02_ddlgrdGroup"]
        IF    '${status}' == 'True'
            Select Value From Dropdown    DMWorkflows_grvApprove_ctl02_ddlgrdGroup    ${release_plan_data}[ApproverGroups]
            Select Multiple Values From A Dropdown List for Select Tag    DMWorkflows_grvApprove_ctl02_ddlgrdGroupUsers    ${AVAILABLE_GROUP_USERS}
            Select Value From Dropdown    DMWorkflows_grvApprove_ctl02_ddlSerial    ${release_plan_data}[ApproveSerial/Parallel]
        ELSE
            Select Multiple Values From A Dropdown List    ddlAppGroups    ${release_plan_data}[ApproverGroups]
            Select Multiple Values From A Dropdown List    ddlAppUsers    ${AVAILABLE_GROUP_USERS}
        END
    END
    IF    'DefectApproverGroups' in ${release_plan_data}    Select Multiple Values From A Dropdown List    ddlDefectGroups    ${release_plan_data}[DefectApproverGroups]
    IF    'DefectApproverUsers' in ${release_plan_data}    Select Multiple Values From A Dropdown List    ddlDefectUsers    ${AVAILABLE_GROUP_USERS}
    IF    'FeatureRequest' in ${release_plan_data}
        Scroll Element Into View    ${button.design.create_release_plan.feature_req.add}
        Click Element In VLMS    ${button.design.create_release_plan.feature_req.add}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${checkbox.design.select_all}    ${MEDIUM_WAIT}    Select All checkbox is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    '${release_plan_data}[FeatureRequest]'=='SelectAll'
            Select Checkbox    ${checkbox.design.select_all}
        ELSE IF    '${release_plan_data}[FeatureRequest]'!='SelectAll'
            @{select_list}    Split String    ${feature_requests}    ,
            FOR    ${key}    IN    @{select_list}
                ${checkbox.design.create_release_plan.feature_req_id.newcheckbox}    Update Dynamic Value    ${checkbox.design.create_release_plan.feature_req_id.checkbox}    ${key}
                Wait Until Element Is Visible    ${checkbox.design.create_release_plan.feature_req_id.newcheckbox}    ${SHORT_WAIT}    Checkbox is not visible after waiting for ${SHORT_WAIT} seconds
                Select Checkbox    ${checkbox.design.create_release_plan.feature_req_id.newcheckbox}
            END
        END
        Close Screen In Design Manager    Select Feature Request
    END
    IF    'Approval' in ${release_plan_data}
        Select Value For Radio Button    check    ${release_plan_data}[Approval]
        IF    '${release_plan_data}[Approval]'=='rdoAppYes'
            IF    'WorkFlow' in ${release_plan_data}    Select Value From Dropdown    ddlWorkFlow-container    ${release_plan_data}[WorkFlow]
            IF    'RouteTaskFor' in ${release_plan_data}    Select Value From Dropdown    ddlWorkflowTransfer    ${release_plan_data}[RouteTaskFor]
        END
    END
    IF    'Comments' in ${release_plan_data}    Enter Comments/Description    txtComments    ${release_plan_data}[Comments]
    ${RELEASE_PLAN_ID}    Get Text    ${label.design.release_plan.create.header_id}
    Set Suite Variable    ${RELEASE_PLAN_ID}
    IF    'Button' in ${release_plan_data}    Select Submit/Reset Button    ${release_plan_data}[Button]
    IF    'eSign' in ${release_plan_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit    ${release_plan_data}[Reason]
    ${EXPECTED_MESSAGE}    Set Variable    ${release_plan_data}[ReleasePlanName] Release Plan ${RELEASE_PLAN_ID} has been created
    RETURN    ${EXPECTED_MESSAGE}

Select Multiple Values From A Dropdown List
    [Arguments]    ${dropdown_name}    ${options}
    [Documentation]    This keyword is used to Select Multiple Values From A Dropdown List
    ${dropdown.design.common.newselect}    Update Dynamic Value    ${dropdown.design.common.select}    ${dropdown_name}
    Wait Until Element Is Visible    ${dropdown.design.common.newselect}    ${MEDIUM_WAIT}    ${dropdown_name} dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
    # Scroll To Element    ${dropdown.design.common.newselect}
    Wait Until Element Is Clickable And Click    ${dropdown.design.common.newselect}    20
    @{option_list}    Split String    ${options}    ,
    FOR    ${key}    IN    @{option_list}
        Click Element In VLMS    ${dropdown.design.common.newselect}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Input Text    ${dropdown.design.common.newselect}    ${key}
        Wait Until Time    1
        ${dropdown.design.common.select.newvalue}    Update Dynamic Values    ${dropdown.design.common.select.value}    ${dropdown_name}    ${key}
        Wait Until Element Is Visible    ${dropdown.design.common.select.newvalue}    ${LONG_WAIT}    ${key} is not visible after waiting for ${MEDIUM_WAIT} second
        #Scroll Till Element Is Visible    ${dropdown.design.common.select.newvalue}
        Wait Until Time    1
        Wait Until Element Is Visible    ${dropdown.design.common.select.newvalue}    ${LONG_WAIT}    ${key} is not visible after waiting for ${MEDIUM_WAIT} seconds
        Scroll Element Into View    ${dropdown.design.common.select.newvalue}
        Wait Until Element Is Clickable And Click    ${dropdown.design.common.select.newvalue}    20
    END

Select Multiple Values From A Dropdown List for Select Tag
    [Arguments]    ${dropdown_name}    ${options}
    [Documentation]    This keyword is used to Select Multiple Values From A Dropdown List
    ${dropdown.design.common.newselect}    Update Dynamic Value    ${dropdown.design.common.select.selecttag}    ${dropdown_name}
    Wait Until Element Is Visible    ${dropdown.design.common.newselect}    ${MEDIUM_WAIT}    ${dropdown_name} dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Clickable And Click    ${dropdown.design.common.newselect}    10
    @{option_list}    Split String    ${options}    ,
    FOR    ${key}    IN    @{option_list}
        Click Element In VLMS    ${dropdown.design.common.newselect}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Input Text    ${dropdown.design.common.newselect}    ${key}
        ${dropdown.design.common.select.newvalue}    Update Dynamic Values    ${dropdown.design.common.select.value.sp2}    ${dropdown_name}    ${key}
        Scroll Till Element Is Visible    ${dropdown.design.common.select.newvalue}
        Wait Until Element Is Visible    ${dropdown.design.common.select.newvalue}    ${MEDIUM_WAIT}    ${key} is not visible after waiting for ${MEDIUM_WAIT} seconds
        Scroll Element Into View    ${dropdown.design.common.select.newvalue}
        Wait Until Element Is Clickable And Click    ${dropdown.design.common.select.newvalue}    10
    END

Navigate To Create Task Screen
    [Arguments]    ${entity}    ${version}    ${release_plan_id}
    [Documentation]    This keyword will select entity and navigate to Create Task Screen
    Navigate To Module Tab In Design Manager    Design    Release Plan
    Select Entity In Design Manager    ${entity}    ${version}
    ${icon.design.release_plan.newmanage_task}    Update Dynamic Value    ${icon.design.release_plan.manage_task}    ${release_plan_id}
    Wait Until Element Is Visible    ${icon.design.release_plan.newmanage_task}    ${MEDIUM_WAIT}    Manage Task icon is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Clickable And Click    ${icon.design.release_plan.newmanage_task}    10
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Create / Edit Task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Create Task
    [Arguments]    ${task_data}    ${feature_req_id}
    [Documentation]    This keyword is used to Create Task
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.design.release_plan.manage_task.create_edit.screen}    ${MEDIUM_WAIT}    Create Task is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${status}' == 'False'
        Click Button In VLMS    Create / Edit Task
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.design.release_plan.manage_task.create_edit.screen}    ${MEDIUM_WAIT}    Create Task is not visible after waiting for ${MEDIUM_WAIT} seconds
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FeatureRequest' in ${task_data}    Select Value From Dropdown    ddlFeatureRequest    ${feature_req_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.design.release_plan.create_task.estimated_hours}    ${MEDIUM_WAIT}    Estimated Hours is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'Description' in ${task_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Frame    ${iframe.design.release_plan.create_task.description}
        Wait Until Element Is Visible    ${textbox.design.frame.description}    ${MEDIUM_WAIT}    Description is not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Keyword Succeeds    8s    2s    Input Text    ${textbox.design.frame.description}    ${task_data}[Description]
        Switch To Parent Frame
    END
    IF    'EstimatedHours' in ${task_data}
        Input Text    ${textbox.design.release_plan.create_task.estimated_hours}    ${task_data}[EstimatedHours]
    END
    IF    'Responsibility' in ${task_data}    Select Value From Dropdown     ddlResponsibility    ${task_data}[Responsibility]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AssignTo' in ${task_data}    Select Value From Dropdown     ddlAssignTo    ${USER}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Button' in ${task_data}    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Close Screen In Design Manager
    [Arguments]    ${screen_name}
    [Documentation]    This keyword is used to Close Screen In Design Manager
    ${icon.design.screen.newclose}    Update Dynamic Value    ${icon.design.screen.close}    ${screen_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${icon.design.screen.newclose}    ${MEDIUM_WAIT}    ${screen_name} close icon is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${icon.design.screen.newclose}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate Back From Manage Task Page
    [Documentation]    This keyword is used to navigate back from Manage Task Page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Close Screen In Design Manager    Task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${icon.design.redirection_arrow}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${icon.design.redirection_arrow}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Create Sprint Page
    [Documentation]    This keyword will navigate to Create Sprint Page
    Navigate To Module Tab In Design Manager    Design    Sprint
    Click Button In VLMS    Create

Create Sprint
    # robocop: disable=too-long-keyword
    [Arguments]    ${sprint_data}    ${entity}    ${version}    ${feature_requests}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Create Sprint
    Wait Until Element Is Visible    ${label.design.sprint.create.header_id}    ${MEDIUM_WAIT}    Create Sprint Page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'SelectEntity' in ${sprint_data}    Select Entity In Design Manager    ${entity}    ${version}
    IF    'ReleasePlan' in ${sprint_data}    Select Value From Dropdown    ddlReleasePlan    ${sprint_data}[ReleasePlan]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SprintName' in ${sprint_data}    Enter Text In Mandatory Fields    Sprint    ${sprint_data}[SprintName]
    IF    'Description' in ${sprint_data}    Enter Comments/Description    txtDescription    ${sprint_data}[Description]
    Wait Until Time    5
    IF    'EstimatedStartDate' in ${sprint_data}
        Wait Until Element Is Visible    ${icon.design.create_release_plan.estimated_start_date.calendar}    ${MEDIUM_WAIT}
        Click Calendar Icon In Vlms    ${icon.design.create_release_plan.estimated_start_date.calendar}
        Wait Until Time    2
        Select Target Date    ${sprint_data}[EstimatedStartDate]    txtEstimatedStartDate    txtEstimatedStartDate_DrpPnl_Calendar1_506    txtEstimatedStartDate_DrpPnl_Calendar1_504    ${sprint_data}[StartYear]    ${sprint_data}[StartMonth]    ${sprint_data}[StartDate]
    END
    Wait Until Time    10
    IF    'Duration' in ${sprint_data}
        Input Text    ${textbox.design.release_plan.create_task.estimated_hours}    ${sprint_data}[Duration]
        Click Element In VLMS    ${label.design.sprint.create.header_id}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'DurationType' in ${sprint_data}    Select Value From Dropdown    ddlDuration    ${sprint_data}[DurationType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AuthorUsers' in ${sprint_data}    Select Multiple Values From A Dropdown List    ddlTesterUser    ${sprint_data}[AuthorUsers]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReviewerUsers' in ${sprint_data}    Select Multiple Values From A Dropdown List    ddlRevUsers    ${sprint_data}[ReviewerUsers]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApproverUsers' in ${sprint_data}    Select Multiple Values From A Dropdown List    ddlAppUsers    ${sprint_data}[ApproverUsers]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ScrumMaster' in ${sprint_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.design.create_release_plan.feature_req.add}    ${MEDIUM_WAIT}
        Scroll Element Into View    ${button.design.create_release_plan.feature_req.add}
        Wait Until Element Is Visible    ddlScrumMaster
        Wait Until Time    5
        Select Value From Dropdown    ddlScrumMaster    ${USER}
    END
    Wait Until Element Is Visible    ${button.design.create_release_plan.feature_req.add}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FeatureRequest' in ${sprint_data}
        Click Element In VLMS    ${button.design.create_release_plan.feature_req.add}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${checkbox.design.select_all}    ${LONG_WAIT}    Select All checkbox is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    '${sprint_data}[FeatureRequest]'=='SelectAll'
            Select Checkbox    ${checkbox.design.select_all}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE IF    '${sprint_data}[FeatureRequest]'!='SelectAll'
            @{select_list}    Split String    ${feature_requests}    ,
            FOR    ${key}    IN    @{select_list}
                ${checkbox.design.create_release_plan.feature_req_id.newcheckbox}    Update Dynamic Value    ${checkbox.design.create_release_plan.feature_req_id.checkbox}    ${key}
                Wait Until Element Is Visible    ${checkbox.design.create_release_plan.feature_req_id.newcheckbox}    ${SHORT_WAIT}    Checkbox is not visible after waiting for ${SHORT_WAIT} seconds
                Select Checkbox    ${checkbox.design.create_release_plan.feature_req_id.newcheckbox}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        END
        Close Screen In Design Manager    Select Feature Request
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Comments' in ${sprint_data}    Enter Comments/Description    txtComments    ${sprint_data}[Comments]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${SPRINT_ID}    Get Text    ${label.design.sprint.create.header_id}
    IF    'Button' in ${sprint_data}    Select Submit/Reset Button    ${sprint_data}[Button]
    IF    'eSign' in ${sprint_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit    ${sprint_data}[Reason]
    Set Suite Variable    ${SPRINT_ID}
    ${EXPECTED_MESSAGE}    Set Variable    ${SPRINT_ID} Sprint has been created
    RETURN    ${EXPECTED_MESSAGE}

Start Sprint
    [Arguments]    ${sprint_id}    ${sprint_data}
    [Documentation]    This keyword is used to Start Sprint
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${link.design.sprint.status.newawaiting}    Update Dynamic Value    ${link.design.sprint.status.awaiting}    ${sprint_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${link.design.sprint.status.newawaiting}    ${MEDIUM_WAIT}    Awaiting to Start link is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Time    2
    Click Element In VLMS    ${link.design.sprint.status.newawaiting}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Success Message    ${sprint_data}[ExpectedMessage]    ${sprint_data}[ButtonOption1]
    ${EXP_MESSAGE}    Set Variable    ${sprint_data}[SprintName] Sprint ${sprint_id} has been started
    RETURN    ${EXP_MESSAGE}

Select Task Based On Value
    [Arguments]    ${value}    ${index}
    [Documentation]    This keyword is used to select Task based on value
    ${link.design.value.newtask_id}    Update Dynamic Value    ${link.design.value.task_id}   ${value}
    Wait Until Element Is Visible    (${link.design.value.newtask_id})[${index}]    ${MEDIUM_WAIT}    Task is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Element Into View    (${link.design.value.newtask_id})[${index}]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    wait until time    2
    Click Element In VLMS    (${link.design.value.newtask_id})[${index}]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Task Based On ID
    [Arguments]    ${task_id}
    [Documentation]    This keyword is used to select Task based on ID
    ${link.design.newtask_id}    Update Dynamic Value    ${link.design.task_id}    ${task_id}
    Wait Until Element Is Visible    ${link.design.newtask_id}    ${MEDIUM_WAIT}    ${task_id} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Element Into View    ${link.design.newtask_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Clickable And Click    ${link.design.newtask_id}    8
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Create Requirement Category Screen
    [Arguments]    ${entity}    ${version}    ${require_data1}
    [Documentation]    This keyword will select entity and navigate to Create Requirement Category Screen
    Navigate To Module Tab In Design Manager    Design    Requirements
    Select Entity In Design Manager    ${entity}    ${version}
    Select Task Based On Value    ${require_data1}[Value]    ${require_data1}[Index]
    Select Option From Action Dropdown    Create Requirement Category

Navigate To Initiate Requirement Category Screen
    [Arguments]    ${entity}    ${version}
    [Documentation]    This keyword will select entity and navigate to Create Requirement Category Screen
    Navigate To Module Tab In Design Manager    Design    Requirements
    Select Entity In Design Manager    ${entity}    ${version}
    Wait Until Element Is Visible    ${button.design.requirement.initiate}
    Click Button    ${button.design.requirement.initiate}

Create Requirement Category
    [Arguments]    ${require_data}
    [Documentation]    This keyword is used to Create Requirement Category
    Wait Until Element Is Visible    ${label.design.requirements.create_req_category}    ${MEDIUM_WAIT}    Create Requirement Category is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${iframe.design.requirements.create_req_category}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.design.requirements.create_req_category}
    Wait Until Time    2
    IF    'RequirementCategoryName' in ${require_data}    Enter Text In Mandatory Fields    RTLName    ${require_data}[RequirementCategoryName]
    IF    'SpreadTemplate' in ${require_data}    Select Value From Dropdown    ddlSpreadTemplate    ${require_data}[SpreadTemplate]
    Wait Until Time    2
    IF    'RequirementCategoryForm' in ${require_data}    Select Value From Dropdown    ddlSelectRTL    ${require_data}[RequirementCategoryForm]
    Wait Until Time    2
    IF    'Description' in ${require_data}
        Wait Until Element Is Visible    ${label.design.description}    ${MEDIUM_WAIT}    Description is not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Element Is Visible    ${iframe.design.release_plan.create_task.description}    ${MEDIUM_WAIT}
        Select Frame    ${iframe.design.release_plan.create_task.description}
        Wait Until Element Is Visible    ${textbox.design.frame.description}    ${MEDIUM_WAIT}    Description text field is not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Keyword Succeeds    6s    2s    Input Text    ${textbox.design.frame.description}    ${require_data}[Description]
        Switch To Parent Frame
    END
    Wait Until Time    3
    IF    'Button' in ${require_data}    Select Submit/Reset Button DM    ${require_data}[Button2]
    Wait Until Time    2
    ${EXP_MESSAGE}    Set Variable    ${require_data}[RequirementCategoryName] Requirement Category has been created
    RETURN    ${EXP_MESSAGE}

Initiate Requirement Category
    [Arguments]    ${initiate_req_data}
    [Documentation]    This keyword is used to Create Requirement Category
   # Wait Until Element Is Visible    ${label.design.requirements.initaiate_req_category}    ${MEDIUM_WAIT}
    IF    'TraceModel' in ${initiate_req_data}    Select Value From Dropdown    ddlTracemodel    ${initiate_req_data}[TraceModel]
    Wait Until Element Is Visible    ddlValidationType
    IF    'ContentType' in ${initiate_req_data}    Select Value From Dropdown    ddlValidationType   ${initiate_req_data}[ContentType]
    Wait Until Time    3
    Wait Until Element Is Visible    //input[@id='txtTitle']    ${MEDIUM_WAIT}
    IF    'Title' in ${initiate_req_data}    Enter Text In Mandatory Fields    Title    ${initiate_req_data}[Title]
    Wait Until Time    3
    IF    'TargetDate' in ${initiate_req_data}
        Wait Until Element Is Visible    ${icon.design.create_release_plan.estimated_start_date.calendar}    ${LONG_WAIT}
        Click Calendar Icon In Vlms    ${icon.design.create_release_plan.estimated_start_date.calendar}
        Select Target Date    ${initiate_req_data}[TargetDate]    txtEstimatedStartDate    txtEstimatedStartDate_DrpPnl_Calendar1_506    txtEstimatedStartDate_DrpPnl_Calendar1_504    ${initiate_req_data}[Year]    ${initiate_req_data}[Month]    ${initiate_req_data}[Date]
    END
    IF    'RiskAssessmentRequired' in ${initiate_req_data}    Select Value For Radio Button    lblRiskRequired    ${initiate_req_data}[RiskAssessmentRequired]
    IF    'AssignTo' in ${initiate_req_data}    Select Value From Dropdown     ddAssignTo    ${initiate_req_data}[Users]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    3
    IF    'Groups' in ${initiate_req_data}    Select Multiple Values From A Dropdown List    ddlUserGroups    ${initiate_req_data}[Groups]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Reviewers' in ${initiate_req_data}
        ${status}    Run Keyword And Return Status    Element Should Be Visible    //select[@id="DMWorkflows_grvReview_ctl02_ddlgrdGroupUsers"]
        IF    '${status}' == 'True'
            Select Value From Dropdown    DMWorkflows_grvReview_ctl02_ddlgrdGroup    ${initiate_req_data}[Reviewers]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Multiple Values From A Dropdown List for Select Tag    DMWorkflows_grvReview_ctl02_ddlgrdGroupUsers    ${AVAILABLE_GROUP_USERS}
            Select Value From Dropdown    DMWorkflows_grvReview_ctl02_ddlSerial    ${initiate_req_data}[ReviewSerial/Parallel]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE
            Select Multiple Values From A Dropdown List    ddlReviewers    ${initiate_req_data}[Reviewers]
            Select Multiple Values From A Dropdown List    ddlRevUsers    ${AVAILABLE_GROUP_USERS}
        END
    END
    IF    'Approvers' in ${initiate_req_data}
        ${status}    Run Keyword And Return Status    Element Should Be Visible    //select[@id="DMWorkflows_grvApprove_ctl02_ddlgrdGroup"]
        IF    '${status}' == 'True'
            Select Value From Dropdown    DMWorkflows_grvApprove_ctl02_ddlgrdGroup    ${initiate_req_data}[Approvers]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Multiple Values From A Dropdown List for Select Tag    DMWorkflows_grvApprove_ctl02_ddlgrdGroupUsers    ${AVAILABLE_GROUP_USERS}
            Select Value From Dropdown    DMWorkflows_grvApprove_ctl02_ddlSerial    ${initiate_req_data}[ApproveSerial/Parallel]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE
            Select Multiple Values From A Dropdown List    ddlApprovers    ${initiate_req_data}[Approvers]
            Select Multiple Values From A Dropdown List    ddlAppUsers    ${AVAILABLE_GROUP_USERS}
        END
    END
    IF    'Comments' in ${initiate_req_data}    Enter Comments/Description    txtComments    ${initiate_req_data}[Comments]
    IF    'Button' in ${initiate_req_data}    Select Submit/Reset Button DM    ${initiate_req_data}[Button]
    ${EXPECTED_MESSAGE}    Set Variable    Functional Requirement Specification authoring task has been assigned
    RETURN    ${EXPECTED_MESSAGE}
    
Lock FRS
    # robocop: disable=too-long-keyword
    [Arguments]    ${require_data}    ${feature_requests}
    [Documentation]    This keyword is used to Lock FRS
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.framecontent}
    Wait Until Element Is Visible    ${label.design.requirements.task_id.req_table.canvas}    ${LONG_WAIT}    Requirements Table is not visible after waiting for ${LONG_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    @{reference_list}    Split String    ${feature_requests}    ,
    ${index}    Set Variable    0
    @{selected_req}    Create List
    @{row_details}    Split String    ${require_data}[CanvasDetails]    |
    FOR    ${key}    IN    @{row_details}
        @{details}    Split String    ${key}    ,
        ${description}    Set Variable    ${details}[1]
        ${reference}    Set Variable    ${reference_list}[${index}]
        IF    "${description}"!="None"
            #Wait Until Element Is Visible    ${label.design.requirements.task_id.req_table.canvas}    ${MEDIUM_WAIT}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Time    1
            Enter Canvas Description    ${label.design.requirements.task_id.req_table.canvas}    ${description}
        END
        IF    "${reference}"!="None"
            #Wait Until Element Is Visible    ${label.design.requirements.task_id.req_table.canvas}    ${MEDIUM_WAIT}
            Select Reference    ${label.design.requirements.task_id.req_table.canvas}
            Wait Until Element Is Visible    ${label.design.requirements.create_req_category}    ${MEDIUM_WAIT}    Add Reference is not visible after waiting for ${MEDIUM_WAIT} seconds
            ${header}    Get Text    ${label.design.requirements.create_req_category}
            ${ref_frs_id}    Remove String    ${header}    Add Reference for    ${SPACE}
            Wait Until Element Is Visible    ${iframe.design.requirements.create_req_category}    ${MEDIUM_WAIT}
            Select Frame    ${iframe.design.requirements.create_req_category}
            Navigate To Link Tab In Lock FRS    ${require_data}[Tab]
            ${radiobutton.design.requirements.canvas.reference.newid}    Update Dynamic Value    ${radiobutton.design.requirements.canvas.reference.id}    ${reference}
            Wait Until Element Is Visible    ${radiobutton.design.requirements.canvas.reference.newid}    ${MEDIUM_WAIT}    Reference id is not visible after waiting for ${MEDIUM_WAIT} seconds
            Wait Until Element Is Clickable And Click    ${radiobutton.design.requirements.canvas.reference.newid}    10
            Switch To Parent Frame
            Close Screen In Design Manager    Add Reference
            Append To List    ${selected_req}    ${ref_frs_id}
        END
        ${index}    Evaluate    ${index}+1
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Time    2
        Move To Next Row    ${label.design.requirements.task_id.req_table.canvas}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Move To First Row    ${label.design.requirements.task_id.req_table.canvas}
    FOR    ${key}    IN    @{row_details}
        @{details}    Split String    ${key}    ,
        ${checkbox}    Set Variable    ${details}[0]
        IF    "${checkbox}"=="Select"
            Select Canvas Checkbox    ${label.design.requirements.task_id.req_table.canvas}
        END
        Move To Next Row    ${label.design.requirements.task_id.req_table.canvas}
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    IF    'Action' in ${require_data}    Select Option From Action Dropdown    ${require_data}[Action]
    ${FRS_ID}    Set Variable    ${selected_req}[0]
    Set Suite Variable    ${FRS_ID}
    ${EXP_MESSAGE}    Set Variable    has been Locked
    RETURN    ${EXP_MESSAGE}

Lock FRS for without FR Flow
    # robocop: disable=too-long-keyword
    [Arguments]    ${require_data}
    [Documentation]    This keyword is used to Lock FRS
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.framecontent}
    Wait Until Element Is Visible    ${label.design.requirements.task_id.req_table.canvas}    ${LONG_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    #@{reference_list}    Split String    ${feature_requests}    ,
    #${index}    Set Variable    0
    @{selected_req}    Create List
    @{row_details}    Split String    ${require_data}[CanvasDetails]
    FOR    ${key}    IN    @{row_details}
        @{details}    Split String    ${key}    ,
        ${description}    Set Variable    ${details}[0]
        #${reference}    Set Variable    ${reference_list}[${index}]
        IF    "${description}"!="None"
            Wait Until Element Is Visible    ${label.design.requirements.task_id.req_table.canvas}    ${MEDIUM_WAIT}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Time    1
            Enter Canvas Description    ${label.design.requirements.task_id.req_table.canvas}    ${description}
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Move To First Row    ${label.design.requirements.task_id.req_table.canvas}
    FOR    ${key}    IN    @{row_details}
        @{details}    Split String    ${key}    ,
        ${checkbox}    Set Variable    ${details}[0]
        IF    "${checkbox}"=="Select"
            Select Canvas Checkbox    ${label.design.requirements.task_id.req_table.canvas}
        END
        Move To Next Row    ${label.design.requirements.task_id.req_table.canvas}
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Time    2
    IF    'Action' in ${require_data}    Select Option From Action Dropdown    ${require_data}[Action]
    Wait Until Time    2
    ${FRS_ID}    Get Text    lbl_reqNo
    Set Suite Variable    ${FRS_ID}
    ${EXP_MESSAGE}    Set Variable   ${FRS_ID} has been Locked
    RETURN    ${EXP_MESSAGE}

Navigate To Conduct Risk Assessment Page
    [Arguments]    ${entity}    ${version}    ${risk_data}
    [Documentation]    This keyword will select entity and navigate to Conduct Risk Assessment Page
    Navigate To Module Tab In Design Manager    Design    Risk Assessment
    Select Entity In Design Manager    ${entity}    ${version}
    Navigate To Link Tab In Design Manager    Risk Assessment
    Select Task Based On Value    ${risk_data}[Value]    ${risk_data}[Index]

Create Risk Assessment In Design Manager
    [Arguments]    ${risk_data}    ${req_id}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Create Risk Assessment In Design Manager
    Wait Until Element Is Visible    ${label.design.risk_assessment.risk_id.header}    ${MEDIUM_WAIT}    Conduct Risk Assessment page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'RequirementID' in ${risk_data}    Select Task Based On ID    ${req_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RiskFactorValues' in ${risk_data}
        @{riskfactor_values}    Split String    ${risk_data}[RiskFactorValues]    ,
        ${index}    Set Variable    1
        FOR    ${key}    IN    @{riskfactor_values}
            Wait Until Element Is Visible    (${dropdown.design.risk_assessment.risk_factor.value})[${index}]    ${MEDIUM_WAIT}    Risk Factor dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
            Select From List By Label    (${dropdown.design.risk_assessment.risk_factor.value})[${index}]    ${key}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${index}    Evaluate    ${index}+1
        END
    END
    Wait Until Time    1
    IF    'Justification' in ${risk_data}    Input Text    ${textbox.design.risk_assessment.justification}    ${risk_data}[Justification]
    IF    'SaveButton' in ${risk_data}    Click Element In VLMS    ${button.design.risk_assessment.risk_id.risk_assessment.save}
     Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ExpectedMessage1' in ${risk_data}    Verify Confirmation Popup    ${risk_data}[ExpectedMessage1]    ${risk_data}[ButtonOption1]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${risk_data}    Enter Comments/Description    txtComments    ${risk_data}[Comments]
    IF    'Button' in ${risk_data}    Select Submit/Reset Button DM    ${risk_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'eSign' in ${risk_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit

Route Requirement For Approval/Approve Requirement
    [Arguments]    ${require_data}    ${entity}    ${version}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Route Requirement For Approval/Approve Requirement
    Select Entity In Design Manager    ${entity}    ${version}
    IF    '${require_data}[Action]'=='Route for Approval'    Select Task Based On Value    ${require_data}[Value]    ${require_data}[Index]
    IF    '${require_data}[Action]'=='Approve' and 'Value' in ${require_data}
        ${link.design.testcase.newtask_id}    Update Dynamic Value    ${link.design.testcase.task_id}    ${require_data}[Value]
        Wait Until Element Is Visible    ${link.design.testcase.newtask_id}    ${MEDIUM_WAIT}    Task is not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${link.design.testcase.newtask_id}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.design.requirements.task_id.req_table.canvas}    ${MEDIUM_WAIT}    Requirements Table is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    @{checkboxes_list}    Split String    ${require_data}[CanvasCheckboxes]    ,
    FOR    ${key}    IN    @{checkboxes_list}
        IF    "${key}"=="Select"    Select Canvas Checkbox    ${label.design.requirements.task_id.req_table.canvas}
        Move To Next Row    ${label.design.requirements.task_id.req_table.canvas}
    END
    Select Option From Action Dropdown    ${require_data}[Action]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${require_data}[Action]'=='Route for Approval'
        Verify Success Message    ${require_data}[ExpectedMessage1]    ${require_data}[ButtonOption1]
        ${EXPECTED_MESSAGE}    Set Variable    has been sent for approval
    END
    IF    '${require_data}[Action]'=='Approve'
        ${EXPECTED_MESSAGE}    Set Variable    has been approved
    END
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    RETURN    ${EXPECTED_MESSAGE}

Navigate To Create Test Case Page
    [Arguments]    ${entity}    ${version}    ${testcase_data}
    [Documentation]    This keyword will select entity and navigate to Create Test Case Page
    Navigate To Module Tab In Design Manager    Design    Test Case
    Select Entity In Design Manager    ${entity}    ${version}
    Select Task Based On Value    ${testcase_data}[Value]    ${testcase_data}[Index]
    Select Option From Action Dropdown    Create Test Case

Navigate To Initiate Test Case Page
    [Arguments]    ${entity}    ${version}    ${testcase_data}
    [Documentation]    This keyword will select entity and navigate to Create Test Case Page
    Navigate To Module Tab In Design Manager    Design    Test Case
    Select Entity In Design Manager    ${entity}    ${version}
    Click Button    ${button.design.requirement.initiate}

Create Test Case
    [Arguments]    ${testcase_data}    ${req_ids}
    [Documentation]    This keyword is used to Create Test Case
    Wait Until Element Is Visible    ${label.design.create_testcase.header}    ${MEDIUM_WAIT}    Create Test Case page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'TestCaseName' in ${testcase_data}    Enter Text In Mandatory Fields    TestCaseName    ${testcase_data}[TestCaseName]
    IF    'SpreadTemplate' in ${testcase_data}    Select Value From Dropdown    ddlSpreadTemplate    ${testcase_data}[SpreadTemplate]
    Wait Until Element Is Visible    txtDescription
    Wait Until Time    2
    IF    'Description' in ${testcase_data}    Enter Comments/Description    txtDescription    ${testcase_data}[Description]
    IF    'PreRequisite' in ${testcase_data}    Enter Text In Mandatory Fields    PreRequisite    ${testcase_data}[PreRequisite]
    IF    'Reference' in ${testcase_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${link.design.create_testcase.reference}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${iframe.design.requirements.create_req_category}    ${LONG_WAIT}
        Select Frame    ${iframe.design.requirements.create_req_category}
        @{select_list}    Split String    ${req_ids}    ,
        FOR    ${key}    IN    @{select_list}
            ${checkbox.design.create_release_plan.feature_req_id.newcheckbox}    Update Dynamic Value    ${checkbox.design.create_release_plan.feature_req_id.checkbox}    ${key}
            Wait Until Element Is Visible    ${checkbox.design.create_release_plan.feature_req_id.newcheckbox}    ${SHORT_WAIT}    Checkbox is not visible after waiting for ${SHORT_WAIT} seconds
            Select Checkbox    ${checkbox.design.create_release_plan.feature_req_id.newcheckbox}
        END
        Switch To Parent Frame
        Close Screen In Design Manager    Add References
    END
    Wait Until Time    2
    IF    'Button' in ${testcase_data}    Select Submit/Reset Button DM    ${testcase_data}[Button]
    ${header_text}    Get Text    ${label.design.create_testcase.header}
    ${TC_ID}    Remove String    ${header_text}    Create Test Case -    ${SPACE}
    ${EXP_MESSAGE}    Set Variable    ${testcase_data}[TestCaseName] - ${TC_ID} Test Case has been created
    ${TEST_CASE_NAME}    Set Variable    ${testcase_data}[TestCaseName]
    Set Suite Variable    ${TEST_CASE_NAME}
    RETURN    ${EXP_MESSAGE}

Initiate Test Case
    [Arguments]    ${initiate_req_data}
    [Documentation]    This keyword is used to Create Requirement Category
    IF    'TraceModel' in ${initiate_req_data}    Select Value From Dropdown    ddlTracemodel    ${initiate_req_data}[TraceModel]
    Wait Until Element Is Visible    ddlValidationType
    IF    'ContentType' in ${initiate_req_data}    Select Value From Dropdown    ddlValidationType   ${initiate_req_data}[ContentType]
    Wait Until Time    2
    Wait Until Element Is Visible    //input[@id='txtTitle']    ${LONG_WAIT}
    IF    'Title' in ${initiate_req_data}    Enter Text In Mandatory Fields    Title    ${initiate_req_data}[Title]
    Wait Until Time    2
    IF    'TargetDate' in ${initiate_req_data}
        Wait Until Element Is Visible    ${icon.design.create_release_plan.estimated_start_date.calendar}    ${LONG_WAIT}
        Click Calendar Icon In Vlms    ${icon.design.create_release_plan.estimated_start_date.calendar}
        Select Target Date    ${initiate_req_data}[TargetDate]    txtEstimatedStartDate    txtEstimatedStartDate_DrpPnl_Calendar1_506    txtEstimatedStartDate_DrpPnl_Calendar1_504    ${initiate_req_data}[Year]    ${initiate_req_data}[Month]    ${initiate_req_data}[Date]
    END
    IF    'RiskAssessmentRequired' in ${initiate_req_data}    Select Value For Radio Button    lblRiskRequired    ${initiate_req_data}[RiskAssessmentRequired]
    IF    'AssignTo' in ${initiate_req_data}    Select Value From Dropdown     ddAssignTo    ${initiate_req_data}[Users]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    3
    IF    'Groups' in ${initiate_req_data}    Select Multiple Values From A Dropdown List    ddlUserGroups    ${initiate_req_data}[Groups]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Reviewers' in ${initiate_req_data}
        ${status}    Run Keyword And Return Status    Element Should Be Visible    //select[@id="DMWorkflows_grvReview_ctl02_ddlgrdGroupUsers"]
        IF    '${status}' == 'True'
            Select Value From Dropdown    DMWorkflows_grvReview_ctl02_ddlgrdGroup    ${initiate_req_data}[Reviewers]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Multiple Values From A Dropdown List for Select Tag    DMWorkflows_grvReview_ctl02_ddlgrdGroupUsers    ${AVAILABLE_GROUP_USERS}
            Select Value From Dropdown    DMWorkflows_grvReview_ctl02_ddlSerial    ${initiate_req_data}[ReviewSerial/Parallel]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE
            Select Multiple Values From A Dropdown List    ddlReviewers    ${initiate_req_data}[Reviewers]
            Select Multiple Values From A Dropdown List    ddlRevUsers    ${AVAILABLE_GROUP_USERS}
        END
    END
    IF    'Approvers' in ${initiate_req_data}
        ${status}    Run Keyword And Return Status    Element Should Be Visible    //select[@id="DMWorkflows_grvApprove_ctl02_ddlgrdGroup"]
        IF    '${status}' == 'True'
            Select Value From Dropdown    DMWorkflows_grvApprove_ctl02_ddlgrdGroup    ${initiate_req_data}[Approvers]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Multiple Values From A Dropdown List for Select Tag    DMWorkflows_grvApprove_ctl02_ddlgrdGroupUsers    ${AVAILABLE_GROUP_USERS}
            Select Value From Dropdown    DMWorkflows_grvApprove_ctl02_ddlSerial    ${initiate_req_data}[ApproveSerial/Parallel]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE
            Select Multiple Values From A Dropdown List    ddlApprovers    ${initiate_req_data}[Approvers]
            Select Multiple Values From A Dropdown List    ddlAppUsers    ${AVAILABLE_GROUP_USERS}
        END
    END
    IF    'Comments' in ${initiate_req_data}    Enter Comments/Description    txtComments    ${initiate_req_data}[Comments]
    IF    'Button' in ${initiate_req_data}    Select Submit/Reset Button DM    ${initiate_req_data}[Button]
    ${EXPECTED_MESSAGE}    Set Variable    Functional Requirement Specification authoring task has been assigned
    RETURN    ${EXPECTED_MESSAGE}
    

Enter Details In Test Case Canvas Table
    [Arguments]    ${testcase_data}    ${tc_name}
    [Documentation]    This keyword is used to Enter Details In Test Case Table
    IF    'TestCase' in ${testcase_data}    Select Value From Dropdown    DdlTestCase    ${tc_name}
    Wait Until Element Is Visible    ${label.design.testcase.task_id.tc_table.canvas}    ${MEDIUM_WAIT}    Test Case Canvas Table is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    @{row_details}    Split String    ${testcase_data}[CanvasDetails]    |
    FOR    ${key}    IN    @{row_details}
        @{details}    Split String    ${key}    ,
        ${checkbox}    Set Variable    ${details}[0]
        ${description}    Set Variable    ${details}[1]
        ${test_step}    Set Variable    ${details}[2]
        ${tc_expected_result}    Set Variable    ${details}[3]
        IF    "${checkbox}"=="Select"
            Select Canvas Checkbox    ${label.design.testcase.task_id.tc_table.canvas}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF    "${description}"!="None"
            Enter Canvas Description    ${label.design.testcase.task_id.tc_table.canvas}    ${description}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF    "${test_step}"!="None"
            Enter Test Step    ${label.design.testcase.task_id.tc_table.canvas}    ${test_step}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF    "${tc_expected_result}"!="None"
            Enter Expected Result    ${label.design.testcase.task_id.tc_table.canvas}    ${tc_expected_result}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Move To Next Row    ${label.design.testcase.task_id.tc_table.canvas}
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Route Test Case For Approval
    [Arguments]    ${testcase_data}    ${tc_name}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Route Test Case For Approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TestCase' in ${testcase_data}    Select Value From Dropdown    DdlTestCase    ${tc_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Action' in ${testcase_data}
        Select Option From Action Dropdown    ${testcase_data}[Action]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Success Message    ${testcase_data}[ExpectedMessage1]    ${testcase_data}[ButtonOption1]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Element Is Visible    ${dropdown.design.testcase.route_for_approval.select_tc}
    IF    'SelectTestCase' in ${testcase_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${dropdown.design.testcase.route_for_approval.select_tc}    ${MEDIUM_WAIT}    Select TestCase is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${dropdown.design.testcase.route_for_approval.select_tc}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${testcase_data}[SelectTestCase]'=='SelectAll'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    ${link.design.select_all}    ${MEDIUM_WAIT}    Select All is not visible after waiting for ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${link.design.select_all}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Click Element In VLMS    ${dropdown.design.testcase.route_for_approval.select_tc}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Comments' in ${testcase_data}    Enter Comments/Description    txtComments    ${testcase_data}[Comments]
    IF    'Button' in ${testcase_data}    Select Submit/Reset Button DM    ${testcase_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'eSign' in ${testcase_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    has been sent for Approval
    RETURN    ${EXPECTED_MESSAGE}
    Verify Notification Popup    ${EXPECTED_MESSAGE}    ${testcase_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Route Test Case For Review
    [Arguments]    ${testcase_data}    ${tc_name}    ${route_tcs}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Route Test Case For Approval
    IF    'TestCase' in ${testcase_data}    Select Value From Dropdown    DdlTestCase    ${tc_name}
    IF    'Action' in ${testcase_data}
        Select Option From Action Dropdown    ${testcase_data}[Action]
    END
    IF    'SelectTestCase' in ${testcase_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${dropdown.design.testcase.route_for_approval.select_tc}    ${MEDIUM_WAIT}    Select TestCase is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${dropdown.design.testcase.route_for_approval.select_tc}
        IF    '${testcase_data}[SelectTestCase]'=='SelectAll'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    ${link.design.select_all}    ${MEDIUM_WAIT}    Select All is not visible after waiting for ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${link.design.select_all}
        ELSE IF    '${testcase_data}[SelectTestCase]'!='SelectAll'
            @{tc_list}    Split String    ${route_tcs}    ,
            FOR    ${key}    IN    @{tc_list}
                ${checkbox.design.testcase.route_for_approval.select_tc.newtc_name}    Update Dynamic Value    ${checkbox.design.testcase.route_for_approval.select_tc.tc_name}    ${key}
                Wait Until Element Is Visible    ${checkbox.design.testcase.route_for_approval.select_tc.newtc_name}    ${MEDIUM_WAIT}    TestCase is not visible after waiting for ${MEDIUM_WAIT} seconds
                Select Checkbox    ${checkbox.design.testcase.route_for_approval.select_tc.newtc_name}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        END
        Click Element In VLMS    ${dropdown.design.testcase.route_for_approval.select_tc}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${testcase_data}    Enter Comments/Description    txtComments    ${testcase_data}[Comments]
    Wait Until Time    2
    IF    'Button' in ${testcase_data}    Select Submit/Reset Button DM    ${testcase_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    has been sent for Review
    RETURN    ${EXPECTED_MESSAGE}

Approve Test Case
    [Arguments]    ${testcase_data}    ${entity}    ${version}    ${tc_name}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Approve Test Case
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    //a[@id="gvAll_ctl01_lnkProductTitle"]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Task Based On Value For TestCase    ${testcase_data}[Value]    ${tc_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TestCase' in ${testcase_data}    Select Value From Dropdown    DdlTestCase    ${tc_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.design.testcase.task_id.tc_table.canvas}    ${MEDIUM_WAIT}    Test Case Canvas Table is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'Action' in ${testcase_data}    Select Option From Action Dropdown    ${testcase_data}[Action]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectTestCase' in ${testcase_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${dropdown.design.testcase.route_for_approval.select_tc}    ${MEDIUM_WAIT}    Select TestCase is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${dropdown.design.testcase.route_for_approval.select_tc}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${testcase_data}[SelectTestCase]'=='SelectAll'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    ${link.design.select_all}    ${MEDIUM_WAIT}    Select All is not visible after waiting for ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${link.design.select_all}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Click Element In VLMS    ${dropdown.design.testcase.route_for_approval.select_tc}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Element Is Visible    txtComments
    IF    'Comments' in ${testcase_data}    Enter Comments/Description    txtComments    ${testcase_data}[Comments]
    IF    'Button' in ${testcase_data}    Select Submit/Reset Button DM    ${testcase_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'eSign' in ${testcase_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    has been approved
    RETURN    ${EXPECTED_MESSAGE}

Review Test Case
    [Arguments]    ${testcase_data}    ${entity}    ${version}    ${tc_name}    ${approve_tcs}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Approve Test Case
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    DdlTestCase    ${MEDIUM_WAIT}
    IF    'TestCase' in ${testcase_data}    Select Value From Dropdown    DdlTestCase    ${tc_name}
    Wait Until Element Is Visible    ${label.design.testcase.task_id.tc_table.canvas}    ${MEDIUM_WAIT}    Test Case Canvas Table is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'Action' in ${testcase_data}    Select Option From Action Dropdown    ${testcase_data}[Action]
    IF    'SelectTestCase' in ${testcase_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${dropdown.design.testcase.route_for_approval.select_tc}    ${MEDIUM_WAIT}    Select TestCase is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${dropdown.design.testcase.route_for_approval.select_tc}
        IF    '${testcase_data}[SelectTestCase]'=='SelectAll'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    ${link.design.select_all}    ${MEDIUM_WAIT}    Select All is not visible after waiting for ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${link.design.select_all}
        END
        Click Element In VLMS    ${dropdown.design.testcase.route_for_approval.select_tc}
    END
    IF    'Comments' in ${testcase_data}    Enter Comments/Description    txtComments    ${testcase_data}[Comments]
    IF    'Button' in ${testcase_data}    Select Submit/Reset Button DM    ${testcase_data}[Button]
    IF    'eSign' in ${testcase_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    ${EXPECTED_MESSAGE}    Set Variable    has been Reviewed
    RETURN    ${EXPECTED_MESSAGE}

Navigate To Assign Execution Task Page
    [Arguments]    ${entity}    ${version}
    [Documentation]    This keyword will select entity and navigate to Assign Execution Task Page
    Navigate To Module Tab In Design Manager    Design    Test lab
    Wait Until Time    3
    Select Entity In Design Manager    ${entity}    ${version}
    Click Button In VLMS    Initiate

Initiate Execution Task
    [Arguments]    ${testlab_data}
    [Documentation]    This keyword is used to Initiate Execution Task
    Wait Until Element Is Visible    ${label.design.testlab.initiate.assign_task_header}    ${MEDIUM_WAIT}    Assign Execution Task Page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'ReleasePlan' in ${testlab_data}    Select Value From Dropdown    ddlReleasePlan    ${testlab_data}[ReleasePlan]
    IF    'Sprint' in ${testlab_data}    Select Value From Dropdown    ddlSprint    ${testlab_data}[Sprint]
    IF    'TypeOfTesting' in ${testlab_data}    Select Value From Dropdown    ddlContent-container    ${testlab_data}[TypeOfTesting]
    IF    'ContentType' in ${testlab_data}    Select Value From Dropdown    ddlContentType   ${testlab_data}[ContentType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Title' in ${testlab_data}    Enter Text In Mandatory Fields    Title    ${testlab_data}[Title]
    IF    'Description' in ${testlab_data}    Enter Comments/Description    txtDescription    ${testlab_data}[Description]
    IF    'TargetDate' in ${testlab_data}
        Wait Until Element Is Visible    ${icon.design.create_release_plan.estimated_start_date.calendar}    ${LONG_WAIT}
        Click Calendar Icon In Vlms    ${icon.design.create_release_plan.estimated_start_date.calendar}
        Select Target Date    ${testlab_data}[TargetDate]    txtEstimatedStartDate    txtEstimatedStartDate_DrpPnl_Calendar1_506    txtEstimatedStartDate_DrpPnl_Calendar1_504    ${testlab_data}[Year]    ${testlab_data}[Month]    ${testlab_data}[Date]
    END
    IF    'Assignment' in ${testlab_data}    Select Value For Radio Button    AssignType    ${testlab_data}[Assignment]
    IF    'AssignTo' in ${testlab_data}    Select Value From Dropdown     ddAssignTo    ${USER}
    IF    'Groups' in ${testlab_data}    Select Multiple Values From A Dropdown List    ddlUserGroups    ${testlab_data}[Groups]
    IF    'Reviewers' in ${testlab_data}
        ${status}    Run Keyword And Return Status    Element Should Be Visible    //select[@id="DMWorkflows_grvReview_ctl02_ddlgrdGroupUsers"]
        IF    '${status}' == 'True'
            Select Value From Dropdown    DMWorkflows_grvReview_ctl02_ddlgrdGroup    ${testlab_data}[Reviewers]
            Select Multiple Values From A Dropdown List for Select Tag    DMWorkflows_grvReview_ctl02_ddlgrdGroupUsers    ${AVAILABLE_GROUP_USERS}
            Select Value From Dropdown    DMWorkflows_grvReview_ctl02_ddlSerial    ${testlab_data}[ReviewSerial/Parallel]
        ELSE
            Select Multiple Values From A Dropdown List    ddlReviewers    ${testlab_data}[Reviewers]
            Select Multiple Values From A Dropdown List    ddlRevUsers    ${AVAILABLE_GROUP_USERS}
        END
    END
    IF    'Approvers' in ${testlab_data}
        ${status}    Run Keyword And Return Status    Element Should Be Visible    //select[@id="DMWorkflows_grvApprove_ctl02_ddlgrdGroup"]
        IF    '${status}' == 'True'
            Select Value From Dropdown    DMWorkflows_grvApprove_ctl02_ddlgrdGroup    ${testlab_data}[Approvers]
            Select Multiple Values From A Dropdown List for Select Tag    DMWorkflows_grvApprove_ctl02_ddlgrdGroupUsers    ${AVAILABLE_GROUP_USERS}
            Select Value From Dropdown    DMWorkflows_grvApprove_ctl02_ddlSerial    ${testlab_data}[ApproveSerial/Parallel]
        ELSE
            Select Multiple Values From A Dropdown List    ddlApprovers    ${testlab_data}[Approvers]
            Select Multiple Values From A Dropdown List    ddlAppUsers    ${AVAILABLE_GROUP_USERS}
        END
    END
    IF    'Comments' in ${testlab_data}    Enter Comments/Description    txtComments    ${testlab_data}[Comments]
    IF    'Button' in ${testlab_data}    Select Submit/Reset Button DM    ${testlab_data}[Button]
    ${header_text}    Get Text    ${label.design.testlab.initiate.assign_task_header}
    ${EXECUTION_TASK_ID}    Remove String    ${header_text}    Assign Execution Task -    ${SPACE}
    Set Suite Variable    ${EXECUTION_TASK_ID}
    ${EXPECTED_MESSAGE}    Set Variable    Execution Task ${EXECUTION_TASK_ID} has been initiated
    RETURN    ${EXPECTED_MESSAGE}

Route Test Execution For Approval
    [Arguments]    ${route_testlab_data}    ${EXECUTION_TASK_ID}     ${TEST_CASE_NAME}    ${route_tcs}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Route Test Execution For Approval
    Wait Until Time    3
    IF    'TaskID' in ${route_testlab_data}    Select Task Based On ID    ${EXECUTION_TASK_ID}
    Wait Until Time    2
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TestCase' in ${route_testlab_data}    Select Value From Dropdown    DdlTestCase     ${TEST_CASE_NAME}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'CanvasDetails' in ${route_testlab_data}    Enter Details In Test Lab Canvas Table    ${route_testlab_data}
    Wait Until Time    5
    IF    'Action' in ${route_testlab_data}    Select Option From Action Dropdown    ${route_testlab_data}[Action]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectTestCase' in ${route_testlab_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${dropdown.design.testcase.route_for_approval.select_tc}    ${MEDIUM_WAIT}    Select TestCase is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${dropdown.design.testcase.route_for_approval.select_tc}
        IF    '${route_testlab_data}[SelectTestCase]'=='SelectAll'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    ${link.design.select_all}    ${MEDIUM_WAIT}    Select All is not visible after waiting for ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${link.design.select_all}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE IF    '${route_testlab_data}[SelectTestCase]'!='SelectAll'
            @{tc_list}    Split String    ${route_tcs}    ,
            FOR    ${key}    IN    @{tc_list}
                ${checkbox.design.testcase.route_for_approval.select_tc.newtc_name}    Update Dynamic Value    ${checkbox.design.testcase.route_for_approval.select_tc.tc_name}    ${key}
                Wait Until Element Is Visible    ${checkbox.design.testcase.route_for_approval.select_tc.newtc_name}    ${MEDIUM_WAIT}    TestCase is not visible after waiting for ${MEDIUM_WAIT} seconds
                Select Checkbox    ${checkbox.design.testcase.route_for_approval.select_tc.newtc_name}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                wait until time    2
            END
        END
        Click Element In VLMS    ${dropdown.design.testcase.route_for_approval.select_tc}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    wait until time    5
    IF    'Comments' in ${route_testlab_data}    Enter Comments/Description    txtComments    ${route_testlab_data}[Comments]
    IF    'Button' in ${route_testlab_data}    Select Submit/Reset Button DM    ${route_testlab_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'eSign' in ${route_testlab_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    ${EXPECTED_MESSAGE}    Set Variable    Test Lab Selected test execution has been sent for Approval
    RETURN    ${EXPECTED_MESSAGE}

Fail the Test Execution
    [Arguments]    ${route_testlab_data}    ${task_id}     ${TEST_CASE_NAME}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Route Test Execution For Approval
    IF    'TaskID' in ${route_testlab_data}    Select Task Based On ID    ${EXECUTION_TASK_ID}
    IF    'TestCase' in ${route_testlab_data}    Select Value From Dropdown    DdlTestCase     ${TEST_CASE_NAME}
    IF    'CanvasDetails' in ${route_testlab_data}    Enter Details In Test Lab Canvas Table    ${route_testlab_data}
    wait until time    3 


Route Test Execution For Review
    [Arguments]    ${route_testlab_data}     ${tc_name}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Route Test Execution For Approval
    IF    'TaskID' in ${route_testlab_data}    Select Task Based On ID    ${EXECUTION_TASK_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TestCase' in ${route_testlab_data}    Select Value From Dropdown    DdlTestCase     ${tc_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'CanvasDetails' in ${route_testlab_data}    Enter Details In Test Lab Canvas Table    ${route_testlab_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Action' in ${route_testlab_data}    Select Option From Action Dropdown    ${route_testlab_data}[Action]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectTestCase' in ${route_testlab_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${dropdown.design.testcase.route_for_approval.select_tc}    ${MEDIUM_WAIT}    Select TestCase is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${dropdown.design.testcase.route_for_approval.select_tc}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${route_testlab_data}[SelectTestCase]'=='SelectAll'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    ${link.design.select_all}    ${MEDIUM_WAIT}    Select All is not visible after waiting for ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${link.design.select_all}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE IF    '${route_testlab_data}[SelectTestCase]'!='SelectAll'
            @{tc_list}    Split String    ${tc_name}    ,
            FOR    ${key}    IN    @{tc_list}
                ${checkbox.design.testcase.route_for_approval.select_tc.newtc_name}    Update Dynamic Value    ${checkbox.design.testcase.route_for_approval.select_tc.tc_name}    ${key}
                Wait Until Element Is Visible    ${checkbox.design.testcase.route_for_approval.select_tc.newtc_name}    ${MEDIUM_WAIT}    TestCase is not visible after waiting for ${MEDIUM_WAIT} seconds
                Select Checkbox    ${checkbox.design.testcase.route_for_approval.select_tc.newtc_name}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        END
        Click Element In VLMS    ${dropdown.design.testcase.route_for_approval.select_tc}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Comments' in ${route_testlab_data}    Enter Comments/Description    txtComments    ${route_testlab_data}[Comments]
    IF    'Button' in ${route_testlab_data}    Select Submit/Reset Button DM    ${route_testlab_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    #IF    'eSign' in ${route_testlab_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    ${EXPECTED_MESSAGE}    Set Variable    Test Lab Selected test execution has been sent for Review
    RETURN    ${EXPECTED_MESSAGE}

Enter Details In Test Lab Canvas Table
    [Arguments]    ${route_testlab_data}
    [Documentation]    This keyword is used to Enter Details in Test Lab Canvas Table
    Wait Until Element Is Visible    ${label.design.testlab.task_id.table.canvas}    ${MEDIUM_WAIT}    Test lab Canvas Table is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    @{row_details}    Split String    ${route_testlab_data}[CanvasDetails]    |
    FOR    ${key}    IN    @{row_details}
        Wait Until Element Is Visible    ${label.design.testlab.task_id.table.canvas}    ${MEDIUM_WAIT}    Test lab Canvas Table is not visible after waiting for ${MEDIUM_WAIT} seconds
        #Wait Until Progressbar With IFrame    ${LONG_WAIT}
        @{details}    Split String    ${key}    ,
        ${actual_result}    Set Variable    ${details}[0]
        ${test_result}    Set Variable    ${details}[1]
        IF    "${actual_result}"!="None"
            Enter Actual Result    ${label.design.testlab.task_id.table.canvas}    ${actual_result}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF    "${test_result}"!="None"
            Wait Until Time    2
            Select Test Result    ${label.design.testlab.task_id.table.canvas}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Element In VLMS    ${dropdown.design.testlab.task_id.canvas_table.result}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${dropdown.design.testlab.task_id.canvas_table.test_result.newvalue}    Update Dynamic Value    ${dropdown.design.testlab.task_id.canvas_table.test_result.value}    ${test_result}
            Wait Until Element Is Visible    ${dropdown.design.testlab.task_id.canvas_table.test_result.newvalue}    ${MEDIUM_WAIT}    ${test_result} is not visible after waiting for ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${dropdown.design.testlab.task_id.canvas_table.test_result.newvalue}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Time    3
        END
        Wait Until Time    3
        Move To Next Row    ${label.design.testlab.task_id.table.canvas}
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Approve Test Execution
    # robocop: disable=too-many-arguments
    [Arguments]    ${approve_testlab_data}    ${entity}    ${version}    ${task_id}    ${tc_name}    ${approve_tcs}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Approve Test Execution
    Select Entity In Design Manager    ${entity}    ${version}
    IF    'TaskID' in ${approve_testlab_data}    Select Task Based On ID    ${EXECUTION_TASK_ID}
     Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TestCase' in ${approve_testlab_data}    Select Value From Dropdown    DdlTestCase    ${tc_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Action' in ${approve_testlab_data}    Select Option From Action Dropdown    ${approve_testlab_data}[Action]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    5
    IF    'SelectTestCase' in ${approve_testlab_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${dropdown.design.testcase.route_for_approval.select_tc}    ${MEDIUM_WAIT}    Select TestCase is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${dropdown.design.testcase.route_for_approval.select_tc}
        IF    '${approve_testlab_data}[SelectTestCase]'=='SelectAll'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    ${link.design.select_all}    ${MEDIUM_WAIT}    Select All is not visible after waiting for ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${link.design.select_all}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}    
        ELSE IF    '${approve_testlab_data}[SelectTestCase]'!='SelectAll'
            @{tc_list}    Split String    ${approve_tcs}    ,
            FOR    ${key}    IN    @{tc_list}
                ${checkbox.design.testcase.route_for_approval.select_tc.newtc_name}    Update Dynamic Value    ${checkbox.design.testcase.route_for_approval.select_tc.tc_name}    ${key}
                Wait Until Element Is Visible    ${checkbox.design.testcase.route_for_approval.select_tc.newtc_name}    ${MEDIUM_WAIT}    TestCase is not visible after waiting for ${MEDIUM_WAIT} seconds
                Select Checkbox    ${checkbox.design.testcase.route_for_approval.select_tc.newtc_name}
                 Wait Until Progressbar With IFrame    ${LONG_WAIT}    
            END
        END
        Click Element In VLMS    ${dropdown.design.testcase.route_for_approval.select_tc}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Time    2
    IF    'Comments' in ${approve_testlab_data}    Enter Comments/Description    txtComments    ${approve_testlab_data}[Comments]
    IF    'Button' in ${approve_testlab_data}    Select Submit/Reset Button DM    ${approve_testlab_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'eSign' in ${approve_testlab_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    ${EXPECTED_MESSAGE}    Set Variable    Test Lab Selected test execution has been approved
    RETURN    ${EXPECTED_MESSAGE}

Create Actual Task
    [Arguments]    ${actual_task_data}    ${feature_req_id}
    [Documentation]    This keyword is used to Create Actual Task
    # 10 Seconds wait is mandatory to load the page completely
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status   Wait Until Element Is Visible    ${label.design.release_plan.manage_task.create_edit.screen}    ${MEDIUM_WAIT}    Create Task is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${status}' == 'False'
        Click Button In VLMS    Create / Edit Task
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.design.release_plan.manage_task.create_edit.screen}    ${MEDIUM_WAIT}    Create Task is not visible after waiting for ${MEDIUM_WAIT} seconds
    END
    IF    'FeatureRequest' in ${actual_task_data}    Select Value From Dropdown    ddlFeatureRequest    ${feature_req_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.design.release_plan.create_task.estimated_hours}    ${MEDIUM_WAIT}    Estimated Hours is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'EstimatedTaskID' in ${actual_task_data}
        ${task_id}    Set Variable    ${feature_req_id} - ${actual_task_data}[Index]
        Select Task Based On ID    ${task_id}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Scroll Element Into View    ${dropdown.design.release_plan.create_task.feature_req}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Tab' in ${actual_task_data}
        ${link.design.release_plan.manage_task.newtab}    Update Dynamic Value    ${link.design.release_plan.manage_task.tab}    ${actual_task_data}[Tab]
        Click Element In VLMS    ${link.design.release_plan.manage_task.newtab}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'ActualTaskID' in ${actual_task_data}
        ${actual_task_id}    Set Variable    ${feature_req_id} - ${actual_task_data}[Index]
        Select Value From Dropdown    ddlActualTaskID    ${actual_task_id}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Actuals' in ${actual_task_data}    Enter Text In Mandatory Fields    Actual    ${actual_task_data}[Actuals]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${icon.design.release_plan.manage_task.create_actual_task.calendar}
    IF    'ActualTargetDate' in ${actual_task_data}
        Click Calendar Icon In Vlms    ${icon.design.release_plan.manage_task.create_actual_task.calendar}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Target Date    ${actual_task_data}[ActualTargetDate]    txtTaskStartDate    txtTaskStartDate_DrpPnl_Calendar1_506    txtTaskStartDate_DrpPnl_Calendar1_504    ${actual_task_data}[ActualYear]    ${actual_task_data}[ActualMonth]    ${actual_task_data}[ActualDate]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Responsibility' in ${actual_task_data}    Select Value From Dropdown     ddlActualResponsibility    ${actual_task_data}[Responsibility]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AssignTo' in ${actual_task_data}    Select Value From Dropdown     ddlActualAssignTo    ${USER}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Status' in ${actual_task_data}    Select Value From Dropdown     ddlActualStatus    ${actual_task_data}[Status]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Button' in ${actual_task_data}    Select Submit/Reset Button DM    ${actual_task_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Manage Release Page
    [Arguments]    ${entity}    ${version}    ${task_id}
    [Documentation]    This keyword will select entity and navigate to Manage Release Page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab In Design Manager    Design    Release Plan
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${entity}    ${version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Task Based On ID    ${task_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Route Release Plan For Approval
    [Arguments]    ${release_plan_data}    ${rel_plan_id}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Route Release Plan For Approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    #Wait Until Element Is Visible    ${label.design.release_plan.manage_release_page}    ${MEDIUM_WAIT}    Manage Release Page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'ReleaseCheckbox' in ${release_plan_data}
        Scroll Till Element Is Visible    ${checkbox.design.release_plan.manage_release.checkbox}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Checkbox    ${checkbox.design.release_plan.manage_release.checkbox}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    ${rel_plan_name}    Get Element Attribute    ${label.design.release_plan.approve_release.name}    value
    IF    'WorkFlow' in ${release_plan_data}    Select Value From Dropdown    ddlWorkFlow-container    ${release_plan_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteTaskFor' in ${release_plan_data}    Select Value From Dropdown    ddlWorkflowTransfer    ${release_plan_data}[RouteTaskFor]
    Wait Until Time    5
    IF    'Button' in ${release_plan_data}    Select Submit/Reset Button DM    ${release_plan_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'eSign' in ${release_plan_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    ${rel_plan_name} Manage Release ${rel_plan_id} has been routed for approval
    RETURN    ${EXPECTED_MESSAGE}

Navigate To Approve Manage Release Page
    [Arguments]    ${entity}    ${version}    ${rel_plan_id}
    [Documentation]    This keyword will select entity and navigate to Approve Manage Release Page
    Navigate To Module Tab In Design Manager    Design    Release Plan
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${entity}    ${version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${link.design.release_plan.newselect_plan}    Update Dynamic Values    ${link.design.release_plan.select_plan}   Pending Approve    ${rel_plan_id}
    Wait Until Element Is Visible    ${link.design.release_plan.newselect_plan}   ${MEDIUM_WAIT}    Release Plan is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${link.design.release_plan.newselect_plan}

Navigate To Review Manage Release Page
    [Arguments]    ${entity}    ${version}    ${rel_plan_id}
    [Documentation]    This keyword will select entity and navigate to Approve Manage Release Page
    Navigate To Module Tab In Design Manager    Design    Release Plan
    Select Entity In Design Manager    ${entity}    ${version}
    ${link.design.release_plan.newselect_plan}    Update Dynamic Values    ${link.design.release_plan.select_plan}   Pending Review    ${rel_plan_id}
    Wait Until Element Is Visible    ${link.design.release_plan.newselect_plan}   ${MEDIUM_WAIT}    Release Plan is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${link.design.release_plan.newselect_plan}

Approve Release Plan
    [Arguments]    ${approve_plan_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Approve Release Plan
    IF    'ApproveReleaseplan' in ${approve_plan_data}    Wait Until Element Is Visible    ${label.design.release_plan.approve_release_plan}    ${MEDIUM_WAIT}
    IF    'ManageReleaseplan' in ${approve_plan_data}    Wait Until Element Is Visible    ${label.design.release_plan.approve_manage_release_plan}    ${MEDIUM_WAIT}
    Click Accept Button And Accept The Popup    Manage Release approve has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    #IF    'Transfer' in ${approve_plan_data}    Select Value For Radio Button    rbtntransfer    ${approve_plan_data}[Transfer]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    #IF    '${approve_plan_data}[Transfer]'=='rbtnTransferYes'
        #IF    'TransferTo' in ${approve_plan_data}    Select Value From Dropdown    ddlTransferto    ${approve_plan_data}[TransferTo]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    #END
    Wait Until Element Is Visible    DivReviewbtnconfirm
    IF    'Approve1' in ${approve_plan_data}    Select Value For Radio Button    DivReviewbtnconfirm    ${approve_plan_data}[Approve1]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${approve_plan_data}    Enter Comments/Description    txtComments    ${approve_plan_data}[Comments]
    ${rel_plan_name}    Get Element Attribute    ${label.design.release_plan.approve_release.name}    value
    Wait Until Time    1
    IF    'Button' in ${approve_plan_data}    Select Submit/Reset Button DM    ${approve_plan_data}[Button]
    IF    'eSign' in ${approve_plan_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    ${EXPECTED_MESSAGE}    Set Variable    ${rel_plan_name} Release Plan has been approved
    RETURN    ${EXPECTED_MESSAGE}

Review Release Plan
    [Arguments]    ${approve_plan_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Approve Release Plan
    IF    'ReviewReleaseplan' in ${approve_plan_data}    Wait Until Element Is Visible    ${label.design.release_plan.review_release_plan}    ${MEDIUM_WAIT}
    IF    'ManageReleaseplan' in ${approve_plan_data}    Wait Until Element Is Visible    ${label.design.release_plan.review_manage_release_plan}    ${MEDIUM_WAIT}
    Click Accept Button And Accept The Popup    Manage Release review has been accepted
    #IF    'Transfer' in ${approve_plan_data}    Select Value For Radio Button    rbtntransfer    ${approve_plan_data}[Transfer]
    #IF    '${approve_plan_data}[Transfer]'=='rbtnTransferYes'
        #IF    'TransferTo' in ${approve_plan_data}    Select Value From Dropdown    ddlTransferto    ${approve_plan_data}[TransferTo]
    #END
    Wait Until Element Is Visible    chkReviewConfirm
    IF    'Approve1' in ${approve_plan_data}    Select Checkbox    chkReviewConfirm
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${approve_plan_data}    Enter Comments/Description    txtComments    ${approve_plan_data}[Comments]
    ${rel_plan_name}    Get Element Attribute    ${label.design.release_plan.approve_release.name}    value
    Wait Until Time    1
    IF    'Button' in ${approve_plan_data}    Select Submit/Reset Button DM    ${approve_plan_data}[Button]
    Wait Until Time    2
    IF    'eSign' in ${approve_plan_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    ${EXPECTED_MESSAGE}    Set Variable    ${rel_plan_name} Release Plan has been approved
    RETURN    ${EXPECTED_MESSAGE}

Create Release Plan SP4
    # robocop: disable=too-long-keyword
    [Arguments]    ${release_plan_data}    ${entity}    ${version}    ${feature_requests}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Release Plan
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.design.release_plan.create.header}    ${MEDIUM_WAIT}    Create Release Plan header is not visible after waiting for ${MEDIUM_WAIT} seconds
    Enter Details In Create Release Plan Page SP4    ${release_plan_data}    ${entity}    ${version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.universal.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ddlRiskUsers_chosen    ${MEDIUM_WAIT}
    Unselect Frame
    Wait Until Element Is Visible    //span[@class="profile-img"]/following-sibling::a/child::span[contains(@class,'down-arrow')]    ${MEDIUM_WAIT}
    Click Element   //span[@class="profile-img"]/following-sibling::a/child::span[contains(@class,'down-arrow')]
    Wait Until Element Is Visible    //span[@id="lblProfileName"]    ${MEDIUM_WAIT}
    ${first&lastname}    Get Text    //span[@id="lblProfileName"]
    Set Test Variable    ${first&lastname}
    Click Element   //span[@class="profile-img"]/following-sibling::a/child::span[contains(@class,'down-arrow')]
    Select Frame    ${iframe.framecontent}
    Wait Until Time    1
    IF    'RiskAdminUsers' in ${release_plan_data}    Select Multiple Values From A Dropdown List    ddlRiskUsers_chosen    ${first&lastname}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReleaseSummaryRequired' in ${release_plan_data}    Select Value For Radio Button    rdoReleaseGroup    ${release_plan_data}[ReleaseSummaryRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReleaseSummaryForm' in ${release_plan_data}    Select Value From Dropdown    ddlReleaseSummary    ${release_plan_data}[ReleaseSummaryForm]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FeatureRequest' in ${release_plan_data}
        Scroll Element Into View    ${button.design.create_release_plan.feature_req.add}
        Wait Until Time    1
        Click Element In VLMS    ${button.design.create_release_plan.feature_req.add}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${checkbox.design.select_all}    ${MEDIUM_WAIT}    Select All checkbox is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    '${release_plan_data}[FeatureRequest]'=='SelectAll'
            Select Checkbox    ${checkbox.design.select_all}
        ELSE IF    '${release_plan_data}[FeatureRequest]'!='SelectAll'
            @{select_list}    Split String    ${feature_requests}    ,
            FOR    ${key}    IN    @{select_list}
                ${checkbox.design.create_release_plan.feature_req_id.newcheckbox}    Update Dynamic Value    ${checkbox.design.create_release_plan.feature_req_id.checkbox}    ${key}
                Wait Until Element Is Visible    ${checkbox.design.create_release_plan.feature_req_id.newcheckbox}    ${SHORT_WAIT}    Checkbox is not visible after waiting for ${SHORT_WAIT} seconds
                Select Checkbox    ${checkbox.design.create_release_plan.feature_req_id.newcheckbox}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        END
        Close Screen In Design Manager    Select Feature Request
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Approval' in ${release_plan_data}
        Select Value For Radio Button    check    ${release_plan_data}[Approval]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${release_plan_data}[Approval]'=='rdoAppYes'
            IF    'WorkFlow' in ${release_plan_data}    Select Value From Dropdown    ddlWorkFlow-container    ${release_plan_data}[WorkFlow]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    'RouteTaskFor' in ${release_plan_data}    Select Value From Dropdown    ddlWorkflowTransfer    ${release_plan_data}[RouteTaskFor]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${release_plan_data}    Enter Comments/Description    txtComments    ${release_plan_data}[Comments]
    ${RELEASE_PLAN_ID}    Get Text    ${label.design.release_plan.create.header_id}
    Set Suite Variable    ${RELEASE_PLAN_ID}
    IF    'Button' in ${release_plan_data}    Select Submit/Reset Button    ${release_plan_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'eSign' in ${release_plan_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit    ${release_plan_data}[Reason]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    ${release_plan_data}[ReleasePlanName] Release Plan ${RELEASE_PLAN_ID} has been created
    RETURN    ${EXPECTED_MESSAGE}

Enter Details In Create Release Plan Page
    [Arguments]    ${release_plan_data}    ${entity}    ${version}
    [Documentation]    This Keyword is used to Enter Details in Create Release Plan Page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectEntity' in ${release_plan_data}    Select Entity In Design Manager    ${entity}    ${version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReleasePlanName' in ${release_plan_data}    Enter Text In Mandatory Fields    ReleasePlanName    ${release_plan_data}[ReleasePlanName]
    IF    'Description' in ${release_plan_data}    Enter Comments/Description    txtDescription    ${release_plan_data}[Description]
    IF    'EstimatedStartDate' in ${release_plan_data}
        Wait Until Element Is Visible    ${icon.design.create_release_plan.estimated_start_date.calendar}    ${LONG_WAIT}
        Click Calendar Icon In Vlms    ${icon.design.create_release_plan.estimated_start_date.calendar}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Target Date    ${release_plan_data}[EstimatedStartDate]    txtEstimatedStartDate    txtEstimatedStartDate_DrpPnl_Calendar1_506    txtEstimatedStartDate_DrpPnl_Calendar1_504    ${release_plan_data}[StartYear]    ${release_plan_data}[StartMonth]    ${release_plan_data}[StartDate]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'EstimatedTargetDate' in ${release_plan_data}
        Click Calendar Icon In Vlms    ${icon.design.create_release_plan.estimated_target_date.calendar}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Target Date    ${release_plan_data}[EstimatedTargetDate]    txtEstimatedEndDate    txtEstimatedEndDate_DrpPnl_Calendar1_506    txtEstimatedEndDate_DrpPnl_Calendar1_504    ${release_plan_data}[EndYear]    ${release_plan_data}[EndMonth]    ${release_plan_data}[EndDate]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'ExternalCCR' in ${release_plan_data}    Enter Text In Mandatory Fields    CCRNO    ${release_plan_data}[ExternalCCR]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ExternalReleaseplanID' in ${release_plan_data}    Enter Text In Mandatory Fields    DevOpsID    ${release_plan_data}[ExternalReleaseplanID]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SprintsRequired' in ${release_plan_data}    Select Value For Radio Button    rdoSprintGroup    ${release_plan_data}[SprintsRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SprintDependency' in ${release_plan_data}    Select Value For Radio Button    rdoSprintTypeGroup    ${release_plan_data}[SprintDependency]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TraceModel' in ${release_plan_data}    Select Value From Dropdown    ddlTracemodel    ${release_plan_data}[TraceModel]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ddlDesignDeliverables
    IF    'Deliverables' in ${release_plan_data}
        Select Value From Dropdown    ddlDesignDeliverables    ${release_plan_data}[Deliverables]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${link.design.create_release_plan.deliverables.add}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Element Clickable    //span[contains(@id,'ddlRiskFramework')]/parent::span/span/b
    Wait Until Time    3
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RiskFramework' in ${release_plan_data}    Select Dropdown Value With Partial Text    ddlRiskFramework    ${release_plan_data}[RiskFramework]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReleaseSummaryRequired' in ${release_plan_data}    Select Value For Radio Button    rdoReleaseGroup    ${release_plan_data}[ReleaseSummaryRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReleaseSummaryForm' in ${release_plan_data}    Select Value From Dropdown    ddlReleaseSummary   ${release_plan_data}[ReleaseSummaryForm]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.design.createreleaseplan.adduser.new}    Update Dynamic Value    ${button.design.createreleaseplan.adduser}    ${release_plan_data}[button]
    Scroll To Element    ${button.design.createreleaseplan.adduser}
    Wait Until Element Is Clickable And Click    ${button.design.createreleaseplan.adduser}    10
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Groups' in ${release_plan_data}    Select Multiple Values From A Dropdown List    ddlGroup    ${release_plan_data}[Groups]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Resources' in ${release_plan_data}    Select Multiple Values From A Dropdown List    ddlResource    ${AVAILABLE_GROUP_USERS}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Responsibility' in ${release_plan_data}    Select Value From Dropdown     ddlResponsibility    ${release_plan_data}[Responsibility]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ResourceSave' in ${release_plan_data}
        Click Element In VLMS    ${button.design.create_release_plan.resource.save}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Success Message    Resources has been saved    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Enter Details In Create Release Plan Page SP4
    [Arguments]    ${release_plan_data}    ${entity}    ${version}
    [Documentation]    This Keyword is used to Enter Details in Create Release Plan Page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectEntity' in ${release_plan_data}    Select Entity In Design Manager    ${entity}    ${version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReleasePlanName' in ${release_plan_data}    Enter Text In Mandatory Fields    ReleasePlanName    ${release_plan_data}[ReleasePlanName]
    IF    'Description' in ${release_plan_data}    Enter Comments/Description    txtDescription    ${release_plan_data}[Description]
    Wait Until Element Is Visible    ${icon.design.create_release_plan.estimated_start_date.calendar}
    Wait Until Time    2
    IF    'EstimatedStartDate' in ${release_plan_data}
        Click Calendar Icon In Vlms    ${icon.design.create_release_plan.estimated_start_date.calendar}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Time    2
        Select Target Date    ${release_plan_data}[EstimatedStartDate]    txtEstimatedStartDate    txtEstimatedStartDate_DrpPnl_Calendar1_506    txtEstimatedStartDate_DrpPnl_Calendar1_504    ${release_plan_data}[StartYear]    ${release_plan_data}[StartMonth]    ${release_plan_data}[StartDate]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${icon.design.create_release_plan.estimated_target_date.calendar}
    IF    'EstimatedTargetDate' in ${release_plan_data}
        Click Calendar Icon In Vlms    ${icon.design.create_release_plan.estimated_target_date.calendar}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Time    2
        Select Target Date    ${release_plan_data}[EstimatedTargetDate]    txtEstimatedEndDate    txtEstimatedEndDate_DrpPnl_Calendar1_506    txtEstimatedEndDate_DrpPnl_Calendar1_504    ${release_plan_data}[EndYear]    ${release_plan_data}[EndMonth]    ${release_plan_data}[EndDate]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    IF    'ExternalCCR' in ${release_plan_data}    Enter Text In Mandatory Fields    CCRNO    ${release_plan_data}[ExternalCCR]
    IF    'ExternalReleaseplanID' in ${release_plan_data}    Enter Text In Mandatory Fields    DevOpsID    ${release_plan_data}[ExternalReleaseplanID]
    IF    'SprintsRequired' in ${release_plan_data}    Select Value For Radio Button    rdoSprintGroup    ${release_plan_data}[SprintsRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SprintDependency' in ${release_plan_data}    Select Value For Radio Button    rdoSprintTypeGroup    ${release_plan_data}[SprintDependency]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TraceModel' in ${release_plan_data}    Select Value From Dropdown    ddlTracemodel    ${release_plan_data}[TraceModel]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Deliverables' in ${release_plan_data}
        Wait Until Element Is Visible    ddlDesignDeliverables
        Select Value From Dropdown    ddlDesignDeliverables    ${release_plan_data}[Deliverables]
        Wait Until Element Is Visible    ${link.design.create_release_plan.deliverables.add}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${link.design.create_release_plan.deliverables.add}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Time    4
    IF    'RiskFramework' in ${release_plan_data}    Select Dropdown Value With Partial Text    gvDeliverables_ctl02_ddlRiskFramework    ${release_plan_data}[RiskFramework]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${link.deliverable.add}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${link.deliverable.add}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Add WorkFlow in DM SP4     ${release_plan_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Add WorkFlow in Realease plan
    [Arguments]    ${release_plan_data}
    [Documentation]    It is used to add workflow for deliverables
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Link    gvDeliverables_ctl02_btnAddWfUsers
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AuthorGroups' in ${release_plan_data}    Select Multiple Values From A Dropdown List    DMRPWfusers_grvAuthor_ctl02_ddlgrdGroup_chosen    ${release_plan_data}[AuthorGroups]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AuthorResources' in ${release_plan_data}    Select Multiple Values From A Dropdown List    DMRPWfusers_grvAuthor_ctl02_ddlgrdGroupUsers_chosen    ${release_plan_data}[AuthorResources]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AuthorResponsibility' in ${release_plan_data}    Select Value From Dropdown     DMRPWfusers_grvAuthor_ctl02_ddlResponsibility_chosen    ${release_plan_data}[AuthorResponsibility]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReviewerGroups' in ${release_plan_data}    Select Value From Dropdown    DMRPWfusers_grvReview_ctl02_ddlgrdGroup_chosen    ${release_plan_data}[ReviewerGroups]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReviewerUsers' in ${release_plan_data}    Select Multiple Values From A Dropdown List    DMRPWfusers_grvReview_ctl02_ddlgrdGroupUsers_chosen    ${release_plan_data}[ReviewerUsers]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReviewType' in ${release_plan_data}    Select Value For Radio Button     DMRPWfusers$grvReview$ctl02$RevApp    ${release_plan_data}[ReviewType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApproverGroups' in ${release_plan_data}    Select Value From Dropdown    DMRPWfusers_grvApprove_ctl02_ddlgrdGroup_chosen    ${release_plan_data}[ApproverGroups]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApproverUsers' in ${release_plan_data}    Select Multiple Values From A Dropdown List    DMRPWfusers_grvApprove_ctl02_ddlgrdGroupUsers_chosen    ${release_plan_data}[ApproverUsers]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApprovalType' in ${release_plan_data}    Select Value For Radio Button     DMRPWfusers$grvApprove$ctl02$RevApp    ${release_plan_data}[ApprovalType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.design.release_plan.work_flow.applicable_for_all}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ButtonOption' in ${release_plan_data}    Click Button In VLMS    ${release_plan_data}[ButtonOption]     
    Wait Until Progressbar With IFrame    ${LONG_WAIT}    

Initiate Execution Task for SP4
    [Arguments]    ${testlab_data}
    [Documentation]    This keyword is used to Initiate Execution Task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.design.testlab.initiate.assign_task_header}    ${MEDIUM_WAIT}    Assign Execution Task Page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'ReleasePlan' in ${testlab_data}    Select Value From Dropdown    ddlReleasePlan    ${testlab_data}[ReleasePlan]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Sprint' in ${testlab_data}    Select Value From Dropdown    ddlSprint    ${testlab_data}[Sprint]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TypeOfTesting' in ${testlab_data}    Select Value From Dropdown    ddlContent-container    ${testlab_data}[TypeOfTesting]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ContentType' in ${testlab_data}    Select Value From Dropdown    ddlContentType   ${testlab_data}[ContentType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Title' in ${testlab_data}    Enter Text In Mandatory Fields    Title    ${testlab_data}[Title]
    IF    'Description' in ${testlab_data}    Enter Comments/Description    txtDescription    ${testlab_data}[Description]
    Wait Until Time    5
    IF    'TargetDate' in ${testlab_data}
        Wait Until Element Is Visible    ${icon.design.create_release_plan.estimated_start_date.calendar}    ${LONG_WAIT}
        Click Calendar Icon In Vlms    ${icon.design.create_release_plan.estimated_start_date.calendar}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Time    5
        Select Target Date    ${testlab_data}[TargetDate]    txtEstimatedStartDate    txtEstimatedStartDate_DrpPnl_Calendar1_506    txtEstimatedStartDate_DrpPnl_Calendar1_504    ${testlab_data}[Year]    ${testlab_data}[Month]    ${testlab_data}[Date]
    END
    Wait Until Time    5
    IF    'Assignment' in ${testlab_data}    Select Value For Radio Button    AssignType    ${testlab_data}[Assignment]
    Wait Until Progressbar With IFrame    ${SHORT_WAIT}
    IF    'AssignTo' in ${testlab_data}    Select Value From Dropdown     ddAssignTo    ${USER}
    Wait Until Progressbar With IFrame    ${SHORT_WAIT}
    IF    'Groups' in ${testlab_data}    Select Multiple Values From A Dropdown List    ddlUserGroups    ${testlab_data}[Groups]
    Wait Until Progressbar With IFrame    ${SHORT_WAIT}
    IF    'Reviewers' in ${testlab_data}
        ${status}    Run Keyword And Return Status    Element Should Be Visible    //select[@id="DMWorkflows_grvReview_ctl02_ddlgrdGroupUsers"]
        IF    '${status}' == 'True'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Value From Dropdown    DMWorkflows_grvReview_ctl02_ddlgrdGroup    ${testlab_data}[Reviewers]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Multiple Values From A Dropdown List for Select Tag    DMWorkflows_grvReview_ctl02_ddlgrdGroupUsers    ${AVAILABLE_GROUP_USERS}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Value From Dropdown    DMWorkflows_grvReview_ctl02_ddlSerial    ${testlab_data}[ReviewSerial/Parallel]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE
            Select Multiple Values From A Dropdown List    ddlReviewers    ${testlab_data}[Reviewers]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Multiple Values From A Dropdown List    ddlRevUsers    ${AVAILABLE_GROUP_USERS}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    IF    'Approvers' in ${testlab_data}
        ${status}    Run Keyword And Return Status    Element Should Be Visible    //select[@id="DMWorkflows_grvApprove_ctl02_ddlgrdGroup"]
        IF    '${status}' == 'True'
            Select Value From Dropdown    DMWorkflows_grvApprove_ctl02_ddlgrdGroup    ${testlab_data}[Approvers]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Multiple Values From A Dropdown List for Select Tag    DMWorkflows_grvApprove_ctl02_ddlgrdGroupUsers    ${AVAILABLE_GROUP_USERS}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Value From Dropdown    DMWorkflows_grvApprove_ctl02_ddlSerial    ${testlab_data}[ApproveSerial/Parallel]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE
            Select Multiple Values From A Dropdown List    ddlApprovers    ${testlab_data}[Approvers]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Multiple Values From A Dropdown List    ddlAppUsers    ${AVAILABLE_GROUP_USERS}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
    Scroll To Element    ${button.universal.submit}
    Wait Until Time    1
    IF    'DefectApproverGroups' in ${testlab_data}    Select Multiple Values From A Dropdown List    ddlDefectGroups    ${testlab_data}[DefectApproverGroups]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    #IF    'DefectApproverUsers' in ${testlab_data}    Select Multiple Values From A Dropdown List    ddlDefectUsers    ${testlab_data}[DefectApproverGroups]
    IF    'Comments' in ${testlab_data}    Enter Comments/Description    txtComments    ${testlab_data}[Comments]
    IF    'Button' in ${testlab_data}    Select Submit/Reset Button DM    ${testlab_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${header_text}    Get Text    ${label.design.testlab.initiate.assign_task_header}
    ${EXECUTION_TASK_ID}    Remove String    ${header_text}    Assign Execution Task -    ${SPACE}
    Set Suite Variable    ${EXECUTION_TASK_ID}
    ${EXPECTED_MESSAGE}    Set Variable    Execution Task ${EXECUTION_TASK_ID} has been initiated
    RETURN    ${EXPECTED_MESSAGE}

Route Requirement For Approval SF
    [Arguments]    ${require_data}    ${entity}    ${version}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Route Requirement For Approval/Approve Requirement
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${entity}    ${version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    wait until time    2
    IF    '${require_data}[Action]'=='Route for Approval'    Select Task Based On Value    ${require_data}[Value]    ${require_data}[Index]
    Wait Until Element Is Visible    ${label.design.requirements.task_id.req_table.canvas}    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    wait until time    3
    @{checkboxes_list}    Split String    ${require_data}[CanvasCheckboxes]    ,
    FOR    ${key}    IN    @{checkboxes_list}
        IF    "${key}"=="Select"    Select Canvas Checkbox    ${label.design.requirements.task_id.req_table.canvas}
        Move To Next Row    ${label.design.requirements.task_id.req_table.canvas}
    END
    Select Option From Action Dropdown    ${require_data}[Action]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${require_data}[Action]'=='Route for Approval'
        Verify Success Message    ${require_data}[ExpectedMessage1]    ${require_data}[ButtonOption1]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${EXPECTED_MESSAGE}    Set Variable    has been sent for approval
    END
    #Handle Electronic Sign    ${user_name}    ${password}    Submit
    RETURN    ${EXPECTED_MESSAGE}

Approve Requirement SF
    [Arguments]    ${require_data}    ${entity}    ${version}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Approve Requirement
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${entity}    ${version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    wait until time    2
    IF    '${require_data}[Action]'=='Approve' and 'Value' in ${require_data}
        ${link.design.testcase.newtask_id}    Update Dynamic Value    ${link.design.testcase.task_id}    ${require_data}[Value]
        Wait Until Element Is Visible    ${link.design.testcase.newtask_id}    ${MEDIUM_WAIT}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${link.design.testcase.newtask_id}
    END
    Wait Until Element Is Visible    ${label.design.requirements.task_id.req_table.canvas}    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    wait until time    2
    @{checkboxes_list}    Split String    ${require_data}[CanvasCheckboxes]    ,
    FOR    ${key}    IN    @{checkboxes_list}
        IF    "${key}"=="Select"    Select Canvas Checkbox    ${label.design.requirements.task_id.req_table.canvas}
        Move To Next Row    ${label.design.requirements.task_id.req_table.canvas}
    END
    Select Option From Action Dropdown    ${require_data}[Action]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${require_data}[Action]'=='Approve'
        ${EXPECTED_MESSAGE}    Set Variable    has been approved
    END
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    RETURN    ${EXPECTED_MESSAGE}

Route Requirement For Review SF
    [Arguments]    ${require_data}    ${entity}    ${version}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Route Requirement For Review
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${entity}    ${version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Task Based On Value    ${require_data}[Value]    ${require_data}[Index]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.design.requirements.task_id.req_table.canvas}    ${MEDIUM_WAIT}    Requirements Table is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${SHORT_WAIT}
    @{checkboxes_list}    Split String    ${require_data}[CanvasCheckboxes]    ,
    FOR    ${key}    IN    @{checkboxes_list}
        IF    "${key}"=="Select"    Select Canvas Checkbox    ${label.design.requirements.task_id.req_table.canvas}
        Move To Next Row    ${label.design.requirements.task_id.req_table.canvas}
    END
    Wait Until Time    3
    Select Option From Action Dropdown    ${require_data}[Action]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${require_data}[Action]'=='Route for Review'
        Verify Success Message    ${require_data}[ExpectedMessage1]    ${require_data}[ButtonOption1]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${EXPECTED_MESSAGE}    Set Variable    has been sent for Review
    END
    #Handle Electronic Sign    ${user_name}    ${password}    Submit
    RETURN    ${EXPECTED_MESSAGE}
    Click Element In VLMS    ${button.notification_popup.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Review Requirement SF
    [Arguments]    ${require_data}    ${entity}    ${version}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Review Requirement
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${entity}    ${version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Task Based On Value    ${require_data}[Value]    ${require_data}[Index]
    Wait Until Element Is Visible    ${label.design.requirements.task_id.req_table.canvas}    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    @{checkboxes_list}    Split String    ${require_data}[CanvasCheckboxes]    ,
    FOR    ${key}    IN    @{checkboxes_list}
        IF    "${key}"=="Select"    Select Canvas Checkbox    ${label.design.requirements.task_id.req_table.canvas}
        Move To Next Row    ${label.design.requirements.task_id.req_table.canvas}
    END
    Wait Until Time    3
    Select Option From Action Dropdown    ${require_data}[Action]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${require_data}[Action]'=='Complete Review'
        ${EXPECTED_MESSAGE}    Set Variable    has been reviewed
    END
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    RETURN    ${EXPECTED_MESSAGE}
    
Navigate To Defect Tab DM
    [Arguments]    ${entity}    ${version}
    [Documentation]    This keyword will select entity and navigate to Assign Execution Task Page
    Navigate To Module Tab In Design Manager    Design    Defects
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${entity}    ${version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    
Navigate To Testlab And Click Execution
    [Arguments]    ${entity}    ${version}
    [Documentation]    This keyword will select entity and navigate to Assign Execution Task Page
    Navigate To Module Tab In Design Manager    Design    Test lab
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${entity}    ${version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Perform Defect SP4
    [Arguments]    ${defect_data}    ${Value}    ${Severity}    ${Duser}    ${DescMsg}
    [Documentation]    This keyword is used to perform defect in DM
    IF    'Value' in ${defect_data}
        ${link.design.task_id.defect.new}    Update Dynamic Value    ${link.design.task_id}    ${defect_data}[Value]
        Wait Until Element Is Visible   ${link.design.task_id.defect.new}    ${MEDIUM_WAIT}    Task is not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${link.design.task_id.defect.new}
        Wait Until Element Is Visible    ${iframe.library.dm.screen1}
    END
    Select Frame    ${iframe.library.dm.screen1}
    IF    'Severity' in ${defect_data}
        Wait Until Element Is Visible    ddlSeverity    
        Select Value From Dropdown    ddlSeverity    ${defect_data}[Severity]
    END
    IF    'Duser' in ${defect_data}
        Wait Until Element Is Visible    ddlAssignTo
        Select Dropdown Value With Partial Text    ddlAssignTo    ${Duser}
    END
    Wait Until Element Is Visible    ${iframe.library.dm.screen_desc}
    Select Frame    ${iframe.library.dm.screen_desc}
    IF    'Desc' in ${defect_data}
        Wait Until Time    3
        ${textbox.designmanager.defect.tx.new}    Update Dynamic Value    ${textbox.designmanager.defect.tx}    ${defect_data}[Desc]
        Wait Until Element Is Visible    ${textbox.designmanager.defect.tx.new}    ${MEDIUM_WAIT}
        Input Text    ${textbox.designmanager.defect.tx.new}     ${defect_data}[DescMsg]
    END
    Switch To Parent Frame
    Wait Until Element Is Visible    ${button.designassign.submit}    ${MEDIUM_WAIT}
    Click Button    ${button.designassign.submit}
    Wait Until Element Is Visible    ${button.notification_popup.ok}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.notification_popup.ok}

Perform Defect SP4 Old
    [Arguments]    ${defect_data}    ${Value}    ${Severity}    ${Duser}    ${DescMsg}
    [Documentation]    This keyword is used to perform defect in DM
    ${link.design.task_id.defect.new}    Update Dynamic Value    ${link.design.task_id}    ${defect_data}[Value]
    Wait Until Element Is Visible   ${link.design.task_id.defect.new}    ${MEDIUM_WAIT}    Task is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${link.design.task_id.defect.new}
    Wait Until Element Is Visible    ${iframe.library.dm.screen1}  
    Select Frame    ${iframe.library.dm.screen1}
    Wait Until Element Is Visible    ddlSeverity    
    Select Value From Dropdown    ddlSeverity    ${defect_data}[Severity]
    Wait Until Element Is Visible    ddlAssignTo
    Select Value From Dropdown    ddlAssignTo    ${defect_data}[Duser]
    Wait Until Time    3
    Select Frame    ${iframe.library.dm.screen_desc}
    Wait Until Time    3
    ${textbox.designmanager.defect.tx.new}    Update Dynamic Value    ${textbox.designmanager.defect.tx}    ${defect_data}[Desc]    
    Wait Until Element Is Visible    ${textbox.designmanager.defect.tx.new}    ${MEDIUM_WAIT}
    Input Text    ${textbox.designmanager.defect.tx.new}     ${defect_data}[DescMsg]
    Switch To Parent Frame
    Wait Until Element Is Visible    ${button.designassign.submit}    ${MEDIUM_WAIT}
    Click Button    ${button.designassign.submit}
    Wait Until Element Is Visible    ${button.notification_popup.ok}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.notification_popup.ok}

Assign Defect SP4
    [Arguments]    ${defect_data}    ${DefectTab}    ${Status}    ${Value2}
    [Documentation]    This keyword is used to close defect in DM
    Wait Until Time    3
    ${link.design.id.defect.new}    Update Dynamic Value    ${label.design.defect_id}    ${defect_data}[DefectTab]
    Wait Until Element Is Visible   ${link.design.id.defect.new}    ${MEDIUM_WAIT}    Task is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${link.design.id.defect.new}
    Wait Until Time    10
    ${link.designmanager.defectid.new}     Update Dynamic Value    ${link.designmanager.defectid}     ${defect_data}[Value2]
    Wait Until Element Is Visible  ${link.designmanager.defectid.new}     ${MEDIUM_WAIT}    Task is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${link.designmanager.defectid.new} 
    Wait Until Element Is Visible    ${iframe.library.dm.screen1}  
    Select Frame    ${iframe.library.dm.screen1}
    Wait Until Element Is Visible    ddlStatus
    Select Value From Dropdown    ddlStatus    ${defect_data}[Status]
    Wait Until Element Is Visible     ${button.designassign.submit}
    Wait Until Time    3
    Click Button    ${button.designassign.submit}
    Wait Until Element Is Visible     ${button.notification_popup.ok} 
    Click Element In VLMS    ${button.notification_popup.ok}

Defect Closure SP4
    [Arguments]    ${defect_data}    ${DefectTab}    ${Value2}    ${Statusn}
    [Documentation]    This keyword is used to close defect in DM  
    Wait Until Time    10  
    ${link.design.id.defect.new}    Update Dynamic Value    ${label.design.defect_id}    ${defect_data}[DefectTab]
    Wait Until Element Is Visible   ${link.design.id.defect.new}    ${MEDIUM_WAIT}    Task is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${link.design.id.defect.new}
    ${link.designmanager.defectid.new}    Update Dynamic Value    ${link.designmanager.defectid}    ${defect_data}[Value2]
    Wait Until Element Is Visible   ${link.designmanager.defectid.new}     ${MEDIUM_WAIT}    Task is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${link.designmanager.defectid.new}
    Wait Until Time    5
    ${link.designmanager.defectid.new}    Update Dynamic Value    ${link.designmanager.defectid}    ${defect_data}[Value2]
    Wait Until Element Is Visible    ${iframe.library.dm.screen1}  
    Select Frame    ${iframe.library.dm.screen1}
    Wait Until Element Is Visible    ddlStatus
    Select Value From Dropdown    ddlStatus    ${defect_data}[Statusn]
    Wait Until Time    5
    Click Button    ${button.designassign.submit}

Enter Details In Test Lab Canvas Table Fail
    [Arguments]    ${route_testlab_data}    ${ReasonForEdit}
    [Documentation]    This keyword is used to Enter Details in Test Lab Canvas Table
    Wait Until Element Is Visible    ${label.design.testlab.task_id.table.canvas}    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    @{row_details}    Split String    ${route_testlab_data}[CanvasDetails]    |
    FOR    ${key}    IN    @{row_details}
        Wait Until Element Is Visible    ${label.design.testlab.task_id.table.canvas}    ${MEDIUM_WAIT}
        # Wait Until Progressbar With IFrame    ${LONG_WAIT}
        @{details}    Split String    ${key}    ,
        ${actual_result}    Set Variable    ${details}[0]
        ${test_result}    Set Variable    ${details}[1]
        IF    "${actual_result}"!="None"
            Enter Actual Result    ${label.design.testlab.task_id.table.canvas}    ${actual_result}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF    "${test_result}"!="None"
            Select Test Result    ${label.design.testlab.task_id.table.canvas}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Element In VLMS    ${dropdown.design.testlab.task_id.canvas_table.result}
            ${dropdown.design.testlab.task_id.canvas_table.test_result.newvalue}    Update Dynamic Value    ${dropdown.design.testlab.task_id.canvas_table.test_result.value}    ${test_result}
            Wait Until Element Is Visible    ${dropdown.design.testlab.task_id.canvas_table.test_result.newvalue}    ${MEDIUM_WAIT}    ${test_result} is not visible after waiting for ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${dropdown.design.testlab.task_id.canvas_table.test_result.newvalue}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Wait Until Time    5
        Move To Next Row    ${label.design.testlab.task_id.table.canvas}
    END
    
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    
Approve Test Execution SF
    # robocop: disable=too-many-arguments
    [Arguments]    ${approve_testlab_data}    ${tc_name}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Approve Test Execution
    #Select Entity In Design Manager    ${entity}    ${version}
    IF    'Value' in ${approve_testlab_data}
        ${link.design.testlab.Exetask_id.new}    Update Dynamic Value    ${link.design.testlab.Exetask_id}   ${EXECUTION_TASK_ID}
        Wait Until Element Is Visible    ${link.design.testlab.Exetask_id.new}    ${MEDIUM_WAIT}    Task is not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${link.design.testlab.Exetask_id.new}
    END
    IF    'TestCase' in ${approve_testlab_data}    Select Value From Dropdown    DdlTestCase    ${tc_name}
    IF    'Action' in ${approve_testlab_data}    Select Option From Action Dropdown    ${approve_testlab_data}[Action]
    IF    'SelectTestCase' in ${approve_testlab_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${dropdown.design.testcase.route_for_approval.select_tc}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${dropdown.design.testcase.route_for_approval.select_tc}
    END
    IF    'Comments' in ${approve_testlab_data}    Enter Comments/Description    txtComments    ${approve_testlab_data}[Comments]
    IF    'Button' in ${approve_testlab_data}    Select Submit/Reset Button DM    ${approve_testlab_data}[Button]
    IF    'eSign' in ${approve_testlab_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    ${EXPECTED_MESSAGE}    Set Variable    Test Lab Selected test execution has been approved
    RETURN    ${EXPECTED_MESSAGE}

Review Test Execution SF
    # robocop: disable=too-many-arguments
    [Arguments]    ${approve_testlab_data}    ${tc_name}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Approve Test Execution
    #Select Entity In Design Manager    ${entity}    ${version}
    IF    'Value' in ${approve_testlab_data}
        ${link.design.testlab.Exetask_id.new}    Update Dynamic Value    ${link.design.testlab.Exetask_id}   ${EXECUTION_TASK_ID}
        Wait Until Element Is Visible    ${link.design.testlab.Exetask_id.new}    ${MEDIUM_WAIT}    Task is not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${link.design.testlab.Exetask_id.new}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'TestCase' in ${approve_testlab_data}    Select Value From Dropdown    DdlTestCase    ${tc_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Action' in ${approve_testlab_data}    Select Option From Action Dropdown    ${approve_testlab_data}[Action]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${approve_testlab_data}    Enter Comments/Description    txtComments    ${approve_testlab_data}[Comments]
    IF    'Button' in ${approve_testlab_data}    Select Submit/Reset Button DM    ${approve_testlab_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'eSign' in ${approve_testlab_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Test Lab Selected test execution has been approved
    RETURN    ${EXPECTED_MESSAGE}

Navigate To Critically Assessment In Risk Assessment Tab Design Manager And Select Task
    [Arguments]    ${RiskA_data}    ${Entity}    ${Version}
    [Documentation]    This keyword will select entity and navigate to Create Requirement Category Screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab In Design Manager    Design    Risk Assessment
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${Entity}    ${Version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Task Based On Value    ${FRS_ID}    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${link.design.riskassessment.crticalityassessment.reqidclick}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${link.design.riskassessment.crticalityassessment.reqidclick}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    
Navigate To Faiure Mode In Risk Assessment Tab Design Manager And Select Task
    [Arguments]    ${RiskA_data}    ${Entity}    ${Version}
    [Documentation]    Naviagte  to  Failure Mode section in  Risk Assessment tab Design Manager
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Link Tab In Design Manager    ${RiskA_data}[LinkTab1]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${Entity}    ${Version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Task Based On Value    ${FRS_ID}    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${link.design.riskassessment.Failuremode.reqidclick}    ${MEDIUM_WAIT}
    Click Link    ${link.design.riskassessment.Failuremode.reqidclick}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
     
Navigate To Risk Assessment In Risk Assessment Tab Design Manager And Select Task
    [Documentation]     Naviagte  to  Risk Assessment section in  Risk Assessment tab Design Manager
    [Arguments]    ${RiskA_data}    ${Entity}    ${Version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Link Tab In Design Manager    ${RiskA_data}[LinkTab2]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${Entity}    ${Version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Task Based On Value    ${FRS_ID}    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${link.design.riskassessment.crticalityassessment.reqidclick}    ${MEDIUM_WAIT}
    Click Link    ${link.design.riskassessment.crticalityassessment.reqidclick}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Action Plan In Risk Assessment Tab Design Manager And Select Task
    [Documentation]     Naviagte  to  Action Plan section in  Risk Assessment tab Design Manager
    [Arguments]    ${RiskA_data}     ${Entity}    ${Version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Link Tab In Design Manager    ${RiskA_data}[LinkTab3]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${Entity}    ${Version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Task Based On Value    ${FRS_ID}    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${link.design.riskassessment.crticalityassessment.actionplan}    ${MEDIUM_WAIT}
    Click Link    ${link.design.riskassessment.crticalityassessment.actionplan}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    
Navigate To Action Plan Item In Risk Assessment Tab Design Manager And Select Task
    [Documentation]    Naviagte  to  Action plan Item section in  Risk Assessment tab Design Manager
    [Arguments]    ${RiskA_data}    ${Entity}    ${Version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Link Tab In Design Manager    ${RiskA_data}[LinkTab4]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${Entity}    ${Version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Task Based On Value    ${FRS_ID}    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${link.design.riskassessment.crticalityassessment.actionplanItem}    ${MEDIUM_WAIT}
    Click Link    ${link.design.riskassessment.crticalityassessment.actionplanItem}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Risk Control In Risk Assessment Tab Design Manager And Select Task
    [Documentation]    Naviagte  to  risk control section in  Risk Assessment tab Design Manager
    [Arguments]    ${RiskA_data}    ${Entity}    ${Version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Link Tab In Design Manager    ${RiskA_data}[LinkTab5] 
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${Entity}    ${Version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Task Based On Value    ${FRS_ID}    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${link.design.riskassessment.riskcontrolnew}    ${MEDIUM_WAIT}
    Click Link    ${link.design.riskassessment.riskcontrolnew}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Perform Riskmodelin CriticalityAssessment
    [Arguments]    ${RiskA_data}    ${reqID}
    [Documentation]    It is used To slect dropdown and perform CriticalityAssessment
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    gvLoadScale$ctl02$gvRiskModelGrd$ctl02$ddlRevRiskFrameWork    ${LONG_WAIT}
    IF    'Severity' in ${RiskA_data}    Select From List By Label    gvLoadScale$ctl02$gvRiskModelGrd$ctl02$ddlRevRiskFrameWork    ${RiskA_data}[Severity]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Probability' in ${RiskA_data}    Select From List By Label    gvLoadScale$ctl02$gvRiskModelGrd$ctl03$ddlRevRiskFrameWork    ${RiskA_data}[Probability]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Detectability' in ${RiskA_data}    Select From List By Label    gvLoadScale$ctl02$gvRiskModelGrd$ctl04$ddlRevRiskFrameWork    ${RiskA_data}[Detectability]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Click Element In VLMS    ${button.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible     ${button.notification_popup.ok}    ${SHORT_WAIT}
    IF    '${status}' == 'True'    Click Element In VLMS    ${button.notification_popup.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.criticallity.assessment.FRS.checkbox.selection.new}    Update Dynamic Value    ${label.criticallity.assessment.FRS.checkbox.selection}   ${FRS_ID}
    ${status}    Run Keyword And Return Status    Checkbox Should Not Be Selected    ${label.criticallity.assessment.FRS.checkbox.selection.new}
    IF    '${status}' == 'False'    Click Element In VLMS    ${label.criticallity.assessment.FRS.checkbox.selection.new}
    Wait Until Element Is Visible    ddlCollabrativeGroup    ${LONG_WAIT}
    Select From List By Label    ddlCollabrativeGroup    ${RiskA_data}[Group]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.submit}
    Click Element In VLMS    ${button.universal.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.notification_popup.ok}
    Click Element In VLMS    ${button.notification_popup.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Perform Reqidin Failuremode
    [Arguments]    ${RiskA_data}
    [Documentation]    It is used To slect text area and perform FailureMode
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.failure.mode.requirement.id.new}    Update Dynamic Value    ${label.failure.mode.requirement.id}    ${FRS_ID}
    Wait Until Element Is Visible    ${label.failure.mode.requirement.id.new}    ${LONG_WAIT}
    IF    'PotentialFailure' in ${RiskA_data}
        Wait Until Element Is Visible    ${textbox.design.riskassessment.Failuremode.textarea1}    ${LONG_WAIT}    
        Input Text    ${textbox.design.riskassessment.Failuremode.textarea1}    ${RiskA_data}[PotentialFailure]
    END
    IF    'CauseofFailure' in ${RiskA_data}
        Wait Until Element Is Visible    ${textbox.design.riskassessment.Failuremode.textarea2}    ${LONG_WAIT}    
        Input Text    ${textbox.design.riskassessment.Failuremode.textarea2}    ${RiskA_data}[CauseofFailure]
    END
    IF    'EffectofFailure' in ${RiskA_data}
        Wait Until Element Is Visible    ${textbox.design.riskassessment.Failuremode.textarea3}    ${LONG_WAIT}    
        Input Text    ${textbox.design.riskassessment.Failuremode.textarea3}    ${RiskA_data}[EffectofFailure]
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Clickable    ${button.Failuremode.save}
    Click Element In VLMS   ${button.Failuremode.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.notification_popup.ok}    ${LONG_WAIT}
    Click Element In VLMS    ${button.notification_popup.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Clickable    ${img.designmanager.failuremode.close}
    Click Image    ${img.designmanager.failuremode.close}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ddlCollabrativeGroup    ${LONG_WAIT}
    Select From List By Label    ddlCollabrativeGroup    ${RiskA_data}[Group]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.submit}    ${LONG_WAIT}
    Click Element In VLMS    ${button.universal.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.notification_popup.ok}
    Click Element In VLMS    ${button.notification_popup.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Perform Riskmodel in Riskassessment
    [Arguments]    ${RiskA_data}
    [Documentation]    It is used To slect dropdown and perform risk assessment
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Severity' in ${RiskA_data}
        Wait Until Element Is Visible    ${dropdown.design.manager.risk.assessment.perform.Severity}    ${MEDIUM WAIT}
        Select From List By Label    gvLoadScale_ctl02_gvRiskModelGrd_ctl02_ddlRevRiskFrameWork    ${RiskA_data}[Severity]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Probability' in ${RiskA_data}
        Wait Until Element Is Visible    gvLoadScale_ctl02_gvRiskModelGrd_ctl03_ddlRevRiskFrameWork    ${MEDIUM WAIT}
        Select From List By Label    gvLoadScale_ctl02_gvRiskModelGrd_ctl03_ddlRevRiskFrameWork    ${RiskA_data}[Probability]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Detectability' in ${RiskA_data}
        Wait Until Element Is Visible    gvLoadScale_ctl02_gvRiskModelGrd_ctl04_ddlRevRiskFrameWork    ${MEDIUM WAIT}
        Select From List By Label    gvLoadScale_ctl02_gvRiskModelGrd_ctl04_ddlRevRiskFrameWork    ${RiskA_data}[Detectability]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'MitigationRequired' in ${RiskA_data}    Select From List By Label   gvLoadScale_ctl02_ddlMitigationRequired    ${RiskA_data}[MitigationRequired]
    Wait Until Element Is Visible    ${button.save}
    Click Element In VLMS    ${button.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.notification_popup.ok}    ${LONG_WAIT}
    Click Element In VLMS    ${button.notification_popup.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ddlCollabrativeGroup    ${LONG_WAIT}
    Select From List By Label    ddlCollabrativeGroup    ${RiskA_data}[Group]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.submit}    ${LONG_WAIT}
    Click Element In VLMS    ${button.universal.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.notification_popup.ok}
    Click Element In VLMS    ${button.notification_popup.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Perform Actionplan
    [Arguments]    ${RiskA_data}
    [Documentation]    It is used To perform Action plan section Design Manager
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.design.riskassessment.actionplan.textarea1}    ${LONG_WAIT}
    IF    'CurrentControl' in ${RiskA_data}
        Wait Until Element Is Visible    ${textbox.design.riskassessment.actionplan.textarea1}     ${LONG_WAIT}
        Scroll Element Into View    ${textbox.design.riskassessment.actionplan.textarea1}
        Wait Until Element Is Visible    ${textbox.design.riskassessment.actionplan.textarea1}     ${LONG_WAIT}
        Input Text    ${textbox.design.riskassessment.actionplan.textarea1}    ${RiskA_data}[CurrentControl]
    END
    IF    'ProposedControl' in ${RiskA_data}
        Wait Until Element Is Visible    ${textbox.design.riskassessment.actionplan.textarea2}    ${LONG_WAIT}
        Scroll Element Into View    ${textbox.design.riskassessment.actionplan.textarea2}
        Wait Until Element Is Visible    ${textbox.design.riskassessment.actionplan.textarea2}    ${LONG_WAIT}
        Input Text    ${textbox.design.riskassessment.actionplan.textarea2}    ${RiskA_data}[ProposedControl]
    END
    Wait Until Element Is Visible    ddlDeliverableType
    Select From List By Index    ddlDeliverableType    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.actionplan.save}
    Click Element In VLMS   ${button.actionplan.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.actionplan.popup}
    Click Element In VLMS    ${button.actionplan.popup}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Clickable    ${img.designmanager.failuremode.close}
    Click Image    ${img.designmanager.actionplan.close}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select From List By Label    ddlCollabrativeGroup    ${RiskA_data}[Group]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.submit}    ${LONG_WAIT}
    Click Element In VLMS    ${button.universal.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.notification_popup.ok}
    Click Element In VLMS    ${button.notification_popup.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}


Select Value For Radio Button with label DM
    [Arguments]    ${buttonname}
    [Documentation]    This keyword is used to click radiobutton in VLMS
    ${button.common.newbtn_name}    Update Dynamic Value    ${button.click.element.Contains.ID}    ${buttonname}
    Wait Until Element Is Visible    ${button.common.newbtn_name}    ${LONG_WAIT}    ${buttonname}
    Scroll Till Element Is Visible    ${button.common.newbtn_name}
    Javascript Click    ${button.common.newbtn_name}

Perform ActionPlanItems Modified
    [Arguments]    ${RiskA_data}
    [Documentation]    It is used To perform Risk ID in Action planItems
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF  'AttachmentTitle' in ${textbox.Attachment.Title}
        Select Frame    ${iframe.library.dm.screen}
        Wait Until Element Is Visible    ${textbox.Attachment.Title}    ${MEDIUM_WAIT}
        Input Text    ${textbox.Attachment.Title}     ${RiskA_data}[AttachmentTitle]
    END
    IF    'Filename' in ${textbox.Attachment.Title}
        Wait Until Element Is Visible     ${textbox.attachments.browse.input}
        Choose File    ${textbox.attachments.browse.input}    ${EXECDIR}\\ImportFiles\\${RiskA_data}[Filename]
        Wait Till Loading Icon Is Invisible    ${label.document.attachments.add.upload_attachment.status}
        Wait Until Element Is Visible    ${button.document.add_attachments.upload}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${button.actionplan.popup}
        Click Element In VLMS    ${button.document.add_attachments.upload}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${button.actionplan.popup}
    Wait Until Element Clickable    ${img.designmanager.Actionplanitem.close}
    Click Image    ${img.designmanager.Actionplanitem.close}

Perform ActionPlanItems
    [Arguments]    ${RiskA_data}
    [Documentation]    It is used To perform Risk ID in Action planItems
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Select Frame    ${iframe.library.dm.screen}
    Wait Until Element Is Visible    ${textbox.Attachment.Title}    ${LONG_WAIT}
    Input Text    ${textbox.Attachment.Title}     ${RiskA_data}[AttachmentTitle]
    Wait Until Time    2
    Choose File    ${textbox.attachments.browse.input}    ${EXECDIR}\\ImportFiles\\${RiskA_data}[Filename]
    Wait Till Loading Icon Is Invisible    ${label.document.attachments.add.upload_attachment.status}
    Wait Until Element Is Visible    ${button.document.add_attachments.upload}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.actionplan.popup}
    Click Element In VLMS    ${button.document.add_attachments.upload}
    Wait Until Element Is Visible    ${button.actionplan.popup}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.actionplan.popup}
    Wait Until Element Clickable    ${img.designmanager.Actionplanitem.close}
    Click Image    ${img.designmanager.Actionplanitem.close}

Perform RiskControl DM
    [Arguments]    ${RiskA_data}
    [Documentation]    It is used To perform Risk ID in risk control
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    5
    Wait Until Element Is Visible    gvLoadScale_ctl02_gvRiskModelGrd_ctl02_ddlRevRiskFrameWork    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Severity1' in ${RiskA_data}    Select From List By Label    gvLoadScale_ctl02_gvRiskModelGrd_ctl02_ddlRevRiskFrameWork    ${RiskA_data}[Severity1]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Probability1' in ${RiskA_data}    Select From List By Label    gvLoadScale_ctl02_gvRiskModelGrd_ctl03_ddlRevRiskFrameWork    ${RiskA_data}[Probability1]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Detectability1' in ${RiskA_data}    Select From List By Label    gvLoadScale_ctl02_gvRiskModelGrd_ctl04_ddlRevRiskFrameWork    ${RiskA_data}[Detectability1]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'MitigationRequired1' in ${RiskA_data}    Select From List By Label    gvLoadScale_ctl02_ddlMitigationRequired    ${RiskA_data}[MitigationRequired1]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Justification' in ${RiskA_data}    Input Text    ${textbox.dm.justification}    ${RiskA_data}[Justification]
    Click Element In VLMS    ${button.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.notification_popup.ok}    ${LONG_WAIT}
    Click Element In VLMS    ${button.notification_popup.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.submit}    ${LONG_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${button.universal.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.notification_popup.ok}
    Click Element In VLMS    ${button.notification_popup.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Upload External Document And Verify Success Message DM
    [Arguments]    ${file_name}
    [Documentation]    This keyword is used to upload external document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Choose File    ${button.document.dm.upload}    ${EXECDIR}\\ImportFiles\\${file_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${label.document.attachments.add.upload_attachment.status}
    Click Element In VLMS    ${button.actionplan.popup}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    
Click Checkbox select In CriticalityAssessment In Design Manager
    [Arguments]    ${link_tab}
    [Documentation]    It is used to click checkbox
    Scroll Element Into View    ${checkbox.design.riskassessment.actionplan.tableselectdeliverable}
    Wait Until Element Is Visible    ${checkbox.design.riskassessment.actionplan.tableselectdeliverable}
    Scroll Element Into View    ${checkbox.design.riskassessment.actionplan.selectdeliverable}
    Wait Until Element Is Visible    ${checkbox.design.riskassessment.actionplan.selectdeliverable}    ${MEDIUM_WAIT}    ${link_tab}
    Select Checkbox    l${checkbox.design.riskassessment.actionplan.selectdeliverable}
    Set Selenium Speed    5seconds
    Select From List By Index    ddlDeliverableType    1
    Set Selenium Speed    5seconds
    Click Element In VLMS   ${button.actionplan.save}
    Click Element In VLMS    ${button.actionplan.popup}
    Wait Until Element Clickable    ${img.designmanager.failuremode.close}
    Click Image    ${img.designmanager.failuremode.close}
    Click Element In VLMS    ${button.universal.submit}
    Click Element In VLMS    ${button.notification_popup.ok}

Route FRSRequirement For Approval/Approve Requirement
    [Arguments]    ${ReqDta}    ${entity}    ${version}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Route Requirement For Approval/Approve Requirement
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${entity}    ${version}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${ReqDta}[Action]'=='Route for Approval'    Select Task Based On Value    ${ReqDta}[Value]    ${ReqDta}[Index]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${ReqDta}[Action]'=='Approve' and 'Value' in ${ReqDta}
        ${link.design.testcase.newtask_id}    Update Dynamic Value    ${link.design.testcase.task_id}    ${ReqDta}[Value]
        Wait Until Element Is Visible    ${link.design.testcase.newtask_id}    ${MEDIUM_WAIT}    Task is not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${link.design.testcase.newtask_id}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Element Is Visible    ${label.design.requirements.task_id.req_table.canvas}    ${MEDIUM_WAIT}    Requirements Table is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Set Selenium Speed    3seconds
    @{checkboxes_list}    Split String    ${ReqDta}[CanvasCheckboxes]    ,
    FOR    ${key}    IN    @{checkboxes_list}
        IF    "${key}"=="Select"    Select Canvas Checkbox    ${label.design.requirements.task_id.req_table.canvas}
        Move To Next Row    ${label.design.requirements.task_id.req_table.canvas}
    END
    Select Option From Action Dropdown    ${ReqDta}[Action]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${ReqDta}[Action]'=='Route for Approval'
        Verify Success Message    ${ReqDta}[ExpectedMessage1]    ${ReqDta}[ButtonOption1]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${EXPECTED_MESSAGE}    Set Variable    has been sent for approval
    END
    IF    '${ReqDta}[Action]'=='Approve'
        ${EXPECTED_MESSAGE}    Set Variable    has been approved
    END
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    RETURN    ${EXPECTED_MESSAGE}

View Trace Coverage
    [Arguments]    ${trace_matrix}
    [Documentation]    This keyword is used to View Trace Coverage
    IF  'Value' in ${trace_matrix}
        ${link.design.testcase.newtask_id}    Update Dynamic Value    ${link.design.testcase.task_id}    ${trace_matrix}[Value]
        Wait Until Element Is Visible    ${link.design.testcase.newtask_id}    ${MEDIUM_WAIT}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${link.design.testcase.newtask_id}    
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF  'Coverage' in ${trace_matrix}
        ${link.design.button.viewcoverage_new}    Update Dynamic Value    ${button.viewcoverage}    ${trace_matrix}[Coverage]
        Wait Until Element Is Visible    ${link.design.button.viewcoverage_new}    ${MEDIUM_WAIT}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${link.design.button.viewcoverage_new}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF  'Req' in ${trace_matrix}
        ${img.designmanager.tracematrix.req}    Update Dynamic Value    ${img.designmanager.tracematrix.coverageview}    ${trace_matrix}[Req]
        Wait Until Element Is Visible     ${img.designmanager.tracematrix.req}    ${MEDIUM_WAIT}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS     ${img.designmanager.tracematrix.req}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF  'Test' in ${trace_matrix}
        ${img.designmanager.tracematrix.test}    Update Dynamic Value    ${img.designmanager.tracematrix.coverageview}    ${trace_matrix}[Test]
        Wait Until Element Is Visible    ${img.designmanager.tracematrix.test}     ${MEDIUM_WAIT}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${img.designmanager.tracematrix.test}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Time    2
    END
    IF  'ETE' in ${trace_matrix}
        ${img.designmanager.tracematrix.ete}    Update Dynamic Value    ${img.designmanager.tracematrix.coverageview}    ${trace_matrix}[ETE]
        Wait Until Element Is Visible    ${img.designmanager.tracematrix.ete}    ${MEDIUM_WAIT}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${img.designmanager.tracematrix.ete}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Time    2
    END
    
Route the Defect Closed Test Execution For Approval
    [Arguments]    ${route_testlab_data}    ${testcase}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Route Test Execution For Approval
    IF    'TaskID' in ${route_testlab_data}    Select Task Based On ID    ${EXECUTION_TASK_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    DdlTestCase    ${MEDIUM_WAIT}
    IF    'TestCase' in ${route_testlab_data}    Select Value From Dropdown    DdlTestCase    ${testcase}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Action' in ${route_testlab_data}    Select Option From Action Dropdown    ${route_testlab_data}[Action]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Click Element In VLMS    //select[@id="ddlTestCaseSel"]/following-sibling::div/button
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${testcase_checkbox}    Update Dynamic Value    //label[text()="replaceText"]/input    ${testcase}
    ${status}    Run Keyword And Return Status    Checkbox Should Be Selected    ${testcase_checkbox}
    IF    '${status}' == 'False'    Click Element In VLMS    ${testcase_checkbox}
    Click Element In VLMS    //select[@id="ddlTestCaseSel"]/following-sibling::div/button
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${route_testlab_data}    Enter Comments/Description    txtComments    ${route_testlab_data}[Comments]
    IF    'Button' in ${route_testlab_data}    Select Submit/Reset Button DM    ${route_testlab_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'eSign' in ${route_testlab_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Test Lab Selected test execution has been sent for Approval
    RETURN    ${EXPECTED_MESSAGE}

 Entity Version Number Updation
    [Documentation]    This keyword is used to update version no in Design manager
    Wait Until Element Is Visible    ${textbox.versionnumber.entitycreation.major}    ${LONG_WAIT}
    Input Text    ${textbox.versionnumber.entitycreation.major}    4 
    Wait Until Element Is Visible    ${textbox.versionnumber.entitycreation.minor}     ${LONG_WAIT}
    Input Text    ${textbox.versionnumber.entitycreation.minor}   2
    Wait Until Element Is Visible    ${textbox.versionnumber.entitycreation.servicepack}     ${LONG_WAIT}
    Input Text    ${textbox.versionnumber.entitycreation.servicepack}    4
    Wait Until Time    2
    Wait Until Element Is Visible    ${textbox.versionnumber.entitycreation.patchset}     ${LONG_WAIT}
    Input Text    ${textbox.versionnumber.entitycreation.patchset}   1

Release Summary Form Update
    [Arguments]    ${release_summary_data}
    [Documentation]    This keyword is used to update N_Release_Summary_Form
    Wait Until Time    2
    IF  'Text1' in ${release_summary_data}
        Select Frame    ${iframe.design.releasesummary.scopetab}
        ${textbox.designmanager.defect.tx.new}    Update Dynamic Value    ${textbox.designmanager.defect.tx}    ${release_summary_data}[Text1]
        Wait Until Element Is Visible    ${textbox.designmanager.defect.tx.new}    ${LONG_WAIT}
        Input Text    ${textbox.designmanager.defect.tx.new}    ${release_summary_data}[Scopetxt]
        Wait Until Time    3
    END
    Switch To Parent Frame
    Click Button    ${button.design.releaseplansummary.form}
    Wait Until Time    2
    Select Frame    ${iframe.design.releasesummary.scopetab}
    Wait Until Time    2
    IF  'Text2' in ${release_summary_data}
        ${textbox.designmanager.defect.tx.new}    Update Dynamic Value    ${textbox.designmanager.defect.tx}    ${release_summary_data}[Text2]
        Wait Until Element Is Visible    ${textbox.designmanager.defect.tx.new}    ${LONG_WAIT}
        Input Text    ${textbox.designmanager.defect.tx.new}    ${release_summary_data}[Purposetxt]
        Wait Until Time    2
    END
    Switch To Parent Frame
    Click Button    ${button.design.releaseplansummary.form}
    Wait Until Time    2
    Select Frame    ${iframe.design.releasesummary.scopetab}
    Wait Until Time    2
    IF  'Text3' in ${release_summary_data}
       ${textbox.designmanager.defect.tx.new}    Update Dynamic Value    ${textbox.designmanager.defect.tx}    ${release_summary_data}[Text3]
        Wait Until Element Is Visible    ${textbox.designmanager.defect.tx.new}    ${LONG_WAIT}
        Input Text    ${textbox.designmanager.defect.tx.new}    ${release_summary_data}[Enhancetxt]
        Switch To Parent Frame
    END
    IF  'Button' in ${release_summary_data}
       ${button.viewcoverage.new}    Update Dynamic Value    ${button.viewcoverage}    ${release_summary_data}[Button]
        Wait Until Element Is Visible    ${button.viewcoverage.new}    ${LONG_WAIT}
        Click Element In VLMS    ${button.viewcoverage.new}
    END
    ${EXPECTED_MESSAGE}    Set Variable    Release Summary Document has been generated
    RETURN    ${EXPECTED_MESSAGE}
    
Download Release summary
    [Arguments]    ${download_release_summary}
    [Documentation]    This keyword is used to Approve Release Plan
    Wait Until Time    10
    ${button.risk.model.derivate.factor.add.new}    Update Dynamic Value    ${button.risk.model.derivate.factor.add}    ${download_release_summary}[Button2]
    Wait Until Element Is Visible    ${button.risk.model.derivate.factor.add.new}    ${LONG_WAIT}
    Wait Until Element Is Clickable And Click    ${button.risk.model.derivate.factor.add.new}    3 
    Wait Until Time    5
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Navigate To Inventory View The Entity & Release Plan Details In Inventory
    [Arguments]    ${Inventory_Details}
    [Documentation]    It is used to expand tree view to operational qualification
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Top Menu Icons  Inventory
    Select Frame    ${iframe.framecontent}
    Wait Until Element Is Visible    ${label.home.inventory}    ${MEDIUM_WAIT}    Inventory is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    5
    ${button.risk.model.derivate.factor.add.new}    Update Dynamic Value    ${button.risk.model.derivate.factor.add}    ${Inventory_Details}[SearchBox]
    Wait Until Element Is Visible    ${button.risk.model.derivate.factor.add.new}    ${LONG_WAIT}
    Wait Until Element Is Clickable And Click    ${button.risk.model.derivate.factor.add.new}    8
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Input Text    ${button.risk.model.derivate.factor.add.new}    ${Inventory_Details}[EntityName]
    ${button.risk.model.derivate.factor.add.new}    Update Dynamic Value    ${button.risk.model.derivate.factor.add}    ${Inventory_Details}[SearchIcon]
    Wait Until Element Is Visible    ${button.risk.model.derivate.factor.add.new}    ${LONG_WAIT}
    Wait Until Element Is Clickable And Click    ${button.risk.model.derivate.factor.add.new}    5
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Clickable And Click    ${img.designmanager.inventory.entitydetailsview}    5
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    
Navigate To Inventory Tab
    [Arguments]    ${link_tab}
    [Documentation]    It is used to select tab option in Inventory Manager
    Wait Until Time    3
    Select Frame    ${iframe.design.inventory.releasesplandeatilstab}
    IF  'ReleaseTab' in ${link_tab}
       ${link.design.inventory.releaseplandetails.tab.new}    Update Dynamic Value    ${link.design.inventory.releaseplandetails.tab}    ${link_tab}[ReleaseTab]
        Wait Until Element Is Visible    ${link.design.inventory.releaseplandetails.tab.new}    ${LONG_WAIT}
        Wait Until Element Is Clickable And Click    ${link.design.inventory.releaseplandetails.tab.new}    10
    END
    Wait Until Time    5
    Scroll To Element    ${link.design.releasesummary.releaseplandetails.approveddeliverable.sec}
    Wait Until Time    5

Create Entity Verion For Design Manager
    [Arguments]    ${entity_version_data}
    [Documentation]    Create The DM Entity with Version
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Create Entity
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Category' in ${entity_version_data}    Select Value From Dropdown    ddlCategory    ${entity_version_data}[Category]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SubCategory' in ${entity_version_data}    Select Value From Dropdown    ddlSubCategory1    ${entity_version_data}[SubCategory]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EntityName1' in ${entity_version_data}    Select Value From Dropdown    ddlEntityForEntityVersion    ${DM_ENTITY}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlVersionFormat    ${VERSION}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Description' in ${entity_version_data}    Input Text    ${dropdown.design.manager.entityversion.creation.txtarea}     ${entity_version_data}[Description]
    IF    'SystemOwner' in ${entity_version_data}    Select Dropdown Value With Partial Text    ddlSysOwner    ${DM_USER}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TypeOfVersion' in ${entity_version_data}    Select Value From Dropdown    ddlTypeOfVersion    ${entity_version_data}[TypeOfVersion]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${VERSION}    Get Value    ${field.design.created.entity.ersion.entity.versionno}
    Set Test Variable    ${VERSION}
    Set Suite Variable    ${VERSION}
    Select Submit/Reset Button     ${entity_version_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.notification_popup.ok}
    Click Element In VLMS    ${button.notification_popup.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

  
Complete The Test Lab
    [Documentation]    Is is used to expand the tree view
    [Arguments]    ${complete_test_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab In Design Manager    ${complete_test_data}[Module]    ${complete_test_data}[TabOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${DM_ENTITY}    ${VERSION}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    IF    'TaskID' in ${complete_test_data}    Select Task Based On ID    ${EXECUTION_TASK_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TestCase' in ${complete_test_data}    Select Value From Dropdown    DdlTestCase    ${TEST_CASE_NAME}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Action' in ${complete_test_data}    Select Option From Action Dropdown    ${complete_test_data}[Action]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${complete_test_data}    Enter Comments/Description    txtReqComComments    ${complete_test_data}[Comments]
    IF    'Button' in ${complete_test_data}    Select Submit/Reset Button DM    ${complete_test_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Test Lab has been completed
    RETURN    ${EXPECTED_MESSAGE}
    
Complete The Test Case
    [Documentation]    Is is used to expand the tree view
    [Arguments]    ${complete_test_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab In Design Manager    ${complete_test_data}[Module]    ${complete_test_data}[TabOption1]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${DM_ENTITY}    ${VERSION}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Select Task Based On Value    ${complete_test_data}[ValueTC]    ${complete_test_data}[Index]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Action' in ${complete_test_data}    Select Option From Action Dropdown    ${complete_test_data}[Action]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${complete_test_data}    Enter Comments/Description    txtReqComComments    ${complete_test_data}[Comments]
    IF    'Button' in ${complete_test_data}    Select Submit/Reset Button DM    ${complete_test_data}[Button2]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Test case has been completed
    RETURN    ${EXPECTED_MESSAGE}

Complete The Requirement
    [Documentation]    Is is used to expand the tree view
    [Arguments]    ${complete_test_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab In Design Manager    ${complete_test_data}[Module]    ${complete_test_data}[TabOption2]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity In Design Manager    ${DM_ENTITY}    ${VERSION}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Select Task Based On Value    ${complete_test_data}[ValueReq]    ${complete_test_data}[Index]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Action' in ${complete_test_data}    Select Option From Action Dropdown    ${complete_test_data}[Action]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${complete_test_data}    Enter Comments/Description    txtReqComComments    ${complete_test_data}[Comments]
    IF    'Button' in ${complete_test_data}    Select Submit/Reset Button DM    ${complete_test_data}[Button2]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Requirement has been completed
    RETURN    ${EXPECTED_MESSAGE}

Navigate To Assign Document Authoring DM
    [Arguments]    ${content_type}=Performance Qualification
    [Documentation]    This keyword will navigate to initiate Assign Document Authoring page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    Content    Assign    Document    Select Authoring Task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Task From The Section    Initiated    Task ID    ${content_type}    Initiated
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Assign Document Author DM
    [Arguments]    ${assign_document_data}    ${username}    ${password}
    [Documentation]    This Keyword Will Assign document to author
    ${DOC_NO}    Enter Details In Assign Document Authoring DM    ${assign_document_data}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Set Suite Variable    ${DOC_NO}
    Wait Until Time    2
    
Enter Details In Assign Document Authoring DM
    [Arguments]    ${assign_document_data}
    [Documentation]    It is used to enter details in assign document authoring page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    DocType    ${MEDIUM_WAIT}
    IF    'AuthoringWith' in ${assign_document_data}    Select Value For Radio Button    DocType    ${assign_document_data}[AuthoringWith]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Template' in ${assign_document_data}    Select Dropdown Value With Partial Text   Template    ${assign_document_data}[Template]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.assign_doc.default_content_type}    ${LONG_WAIT}
    ${content_type}    Get Text    ${label.assign_doc.default_content_type}
    Set Test Variable    ${CONTENT_TYPE}
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    Set Test Variable    ${ENTITY_NAME}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    Set Test Variable    ${ENTITY_NO}
    IF    'DocumentTitle' in ${assign_document_data}    Enter Text In Mandatory Fields    BoxDocumentTitle    ${assign_document_data}[DocumentTitle]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Description' in ${assign_document_data}    Enter Text In Mandatory Fields    BoxDescription    ${assign_document_data}[Description]
    ${DOC_NO}    Get Text    ${label.assign_doc.default_doc_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TargetDateType' in ${assign_document_data}
        Wait Until Element Is Visible    ${icon.content.assign_doc.calendar}    ${LONG_WAIT}
        Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
        Select Target Date    ${assign_document_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${assign_document_data}[Year]    ${assign_document_data}[Month]    ${assign_document_data}[Date]
    END
    IF    'EntityNames' in ${assign_document_data}    Include Additional Entities    ${assign_document_data}[EntityNames]    ${assign_document_data}[BindAs]
    IF    'EnableDecisionTree' in ${assign_document_data}    Enable/Disable Decision Tree Action    ${assign_document_data}[EnableDecisionTree]    ${assign_document_data}[SelectDecisionTree]
    IF    'Assignment' in ${assign_document_data}    Choose Assignee Type    ${assign_document_data}[Assignment]    ${assign_document_data}[AssignTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${assign_document_data}    Select Work Flow    ${assign_document_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SerialorParallel1' in ${assign_document_data}    Select Value From Dropdown    select2-vgw_grvReview_ctl02_ddlS    ${assign_document_data}[SerialorParallel1]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SerialorParallel2' in ${assign_document_data}    Select Value From Dropdown    select2-vgw_grvReview_ctl03_ddlS    ${assign_document_data}[SerialorParallel2]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MSG}    Set Variable    ${CONTENT_TYPE} document authoring task ${DOC_NO} for ${ENTITY_NAME} - ${ENTITY_NO} has been Assigned to 
    Set Test Variable    ${EXPECTED_MSG}
    RETURN    ${DOC_NO}

Navigate To Author Define Delieverable Page DM 
    [Arguments]    ${DOC_NO}
    [Documentation]    This keyword is used to navigate to Plan Implementation Page
    Wait Until Time    3
    Unselect Frame
    Navigate To Module Tab    Content    Author    Document   Select Document to Author    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${DOC_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Initiate Authoring Task DM
    [Arguments]    ${initiate_data}
    [Documentation]    It is used to enter details in Initiate Authoring Task Page
    # robocop: disable=bad-indent
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.assign.document.initiate.authoring_task}    ${MEDIUM_WAIT}    Initiate Authoring Task page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'AuthoringFor' in ${initiate_data}    Select Value For Radio Button    ExistEnt    ${initiate_data}[AuthoringFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EntityName' in ${initiate_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Input Text    id=txtEntitySystemName    ${DM_ENTITY}
    END
    IF    'TaskType' in ${initiate_data}    Select Value For Radio Button    DocType    ${initiate_data}[TaskType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Entity' in ${initiate_data}
        Click Element In VLMS    ${label.content.assign.document.initiate.entity_search}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Input Text    ${label.content.assign.document.initiate.entity_search}    ${DM_ENTITY}
        ${label.content.assign.document.initiate.newentity}    Update Dynamic Value    ${label.content.assign.document.initiate.entity}    ${DM_ENTITY}
        Wait Until Element Is Visible    ${label.content.assign.document.initiate.newentity}    ${MEDIUM_WAIT}    ${initiate_data}[Entity] message is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${label.content.assign.document.initiate.newentity}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'ContentType' in ${initiate_data}    Select Value From Dropdown    ValidationType    ${initiate_data}[ContentType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'IncludeCCR' in ${initiate_data}    Select Value For Radio Button    CCRRequired    ${initiate_data}[IncludeCCR]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Assign' in ${initiate_data}    Select Value For Radio Button    AssignDocument    ${initiate_data}[Assign]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${initiate_data}    Enter Comments/Description    txtComments    ${initiate_data}[Comments]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Button' in ${initiate_data}    Select Submit/Reset Button    ${initiate_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Route Define Document For Peer Review/Approval for DM
    [Arguments]    ${login_user}    ${login_password}    ${page_title}    ${author_data}
    [Documentation]    It is used to route document for peer review/approval
    #Navigate To Page Title Tab    ${page_title}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Accept Document And Accept The Popup    ${author_data}[AcceptMsg]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Author Document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DocumentTitle' in ${author_data}    Enter Text In Mandatory Fields    DocumentTitle    ${author_data}[DocumentTitle]
    IF    'Description' in ${author_data}    Enter Text In Mandatory Fields    Description    ${author_data}[Description]
    ${content_type}    Get Text    ${label.assign_doc.default_content_type}
    ${doc_no}    Get Text    ${label.assign_doc.default_doc_no}
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    IF    'CheckIn' in ${author_data}    Select Value For Radio Button    ConfirmReview    ${author_data}[CheckIn]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ConfirmRoute' in ${author_data}    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${author_data}    Select Value From Dropdown    Route    ${author_data}[RouteFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${author_data}[RouteFor]' == 'Peer Review/Collaborative Authoring'
        Select Users For Peer Review    ${author_data}[Users]    ${author_data}[Tenure]
    END
    IF    'TransferTask' in ${author_data}    Select Value For Radio Button    Review    ${author_data}[TransferTask]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TransferTo' in ${author_data}    Select Value From Dropdown    Transferto    ${author_data}[TransferTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TransferTenure' in ${author_data}    Enter Text In Mandatory Fields    TranferTenure    ${author_data}[TransferTenure]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${author_data}    Enter Text In Mandatory Fields    Comments    ${author_data}[Comments]
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${author_data}
        ${EXPECTED_SUCCESS_MSG}    Set Variable    ${content_type} document ${doc_no} for ${entity_name} - ${entity_no} has been routed for ${author_data}[RouteFor]
        Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    END
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Do you want to proceed?    ${SHORT_WAIT}
    IF    '${status}'=='True'
        ${button_status}    Run Keyword And Return Status    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnDevelopmentAlertOk
        IF    '${button_status}'=='False'    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnAuthoringOk
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit    Route
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.notification_popup.message}    ${MEDIUM_WAIT}    Message is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_msg}    Get Text    ${label.notification_popup.message}
    Verify String Should Be Equal    ${actual_msg}    ${EXPECTED_SUCCESS_MSG}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${EXPECTED_MESSAGE}    Set Variable    Functional Requirement Specification document ${DOC_NO} for ${DM_ENTITY} Document has been routed for Approval
    RETURN    ${EXPECTED_MESSAGE}
    Wait Until Time    4
    #Verify Confirmation Popup    ${EXPECTED_MESSAGE}    btnMessageOk
    
Approve Define Document For DM
    [Arguments]    ${username}    ${userpassword}    ${author_data}
    [Documentation]    This keyword is used to Approve Define Document For SystemCCR
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    3
    Accept Document And Accept The Popup    ${author_data}[AcceptMsg]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Approve Document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ConfirmRoute' in ${author_data}    Select Value For Radio Button    Approves?    rdoApprovalYes
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${author_data}    Enter Comments/Description    txtComments    Approved
    ${content_type}    Get Text    ${label.assign_doc.default_content_type}
    ${DOC_NO}    Get Text    ${label.assign_doc.default_doc_no}
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit    Approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.notification_popup.message}    ${MEDIUM_WAIT}    Message is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_msg}    Get Text    ${label.notification_popup.message}
    IF    '${author_data}[ConfirmRoute]'=='rdoApprovalYes'
        ${EXPECTED_SUCCESS_MSG}    Set Variable    ${content_type} document ${doc_no} for ${entity_name} - ${entity_no} has been Approved
        Verify String Should Be Equal    ${actual_msg}    ${EXPECTED_SUCCESS_MSG}
        Set Suite Variable    ${EXPECTED_SUCCESS_MSG}
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${EXPECTED_MESSAGE}    Set Variable    Functional Requirement Specification document ${DOC_NO} for ${DM_ENTITY} - ${ENTITY_NO} has been Approved
    RETURN    ${EXPECTED_MESSAGE}
    Wait Until Time    3
    #Verify Confirmation Popup    ${EXPECTED_MESSAGE}    btnMessageOk
    Set Suite Variable    ${DOC_NO}

Navigate To Approve Define Delieverable Page DM
    [Arguments]    ${ccr_number}
    [Documentation]    This keyword is used to navigate to Plan Implementation Page
    Wait Until Time    2
    Unselect Frame
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    Content    Approve    Document   Approve Document    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${ccr_number}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Assign Execution Page And Select Execution Document
    [Arguments]    ${execution_id}
    [Documentation]    This keyword is used to navigate to the initiate execution page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    Execution    Assign    Execution    Select Execution Task To Assign
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${DOC_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    
Enter Task Details And Route To Approve The Execution DM
    [Documentation]    This keyword is used to enter the task details and navigate to electronic execution
    [Arguments]    ${execution_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SplitExecution' in ${execution_data}
        Select Value For Radio Button    radio    ${execution_data}[SplitExecution]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Element Is Visible    ${checkbox.execution.execute.electronic_execution.confirm_routing}    ${MEDIUM_WAIT}
    Wait Until Element Is Enabled    ${checkbox.execution.execute.electronic_execution.confirm_routing}    ${MEDIUM_WAIT}
    Select Checkbox    ${checkbox.execution.execute.electronic_execution.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${execution_data}    Select Value From Dropdown    select2-ddlRoute-container    ${execution_data}[RouteFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.universal.submit}
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Non-Executabls Rows in Execution in VLMS 4.2
    Click Button In VLMS    Submit 
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${APPROVAL_EXECUTION_MESSAGE}    Set Variable    ${execution_data}[ContentType] execution ${EXECUTION_ID} for ${DM_ENTITY} has been routed for Approval
    Set Test Variable    ${APPROVAL_EXECUTION_MESSAGE}

Enter Assign Execution Task Details DM
    [Arguments]    ${execution_data}
    [Documentation]    This keyword is used to enter details in Assign Execution Task Page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.execution.assign}    ${MEDIUM_WAIT}    Assign Execution Task screen is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Element Is Visible    ${label.execution.assign.EXECUTION_ID}    ${MEDIUM_WAIT}
    ${execution_id}    Get Text    ${label.execution.assign.EXECUTION_ID}
    Set Suite Variable    ${EXECUTION_ID}
    Get Execution Task Entity
    Get Execution Task Entity for Vault manager
    Click Calendar Icon In Vlms    ${label.execution.assign.calendar}
    Select Custom Date From Calendar    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${execution_data}[Year]    ${execution_data}[Month]    ${execution_data}[Date]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Execution Mode' in ${execution_data}    Select Value For Radio Button    radio    ${execution_data}[Execution Mode]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}   
    IF    'GroupAssignment' in ${execution_data}    Select Value For Radio Button    radio    ${execution_data}[GroupAssignment]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EsignRequired' in ${execution_data}    Select Value For Radio Button    radio    ${execution_data}[EsignRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${execution_data}    Select Value From Dropdown    ddWorkFlow    ${execution_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    #IF    'AssignExecutionComment' in ${execution_data}    Enter Comments/Description    txtComments    ${execution_data}[AssignExecutionComment]
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
    Wait Until Element Clickable    ${button.universal.submit}
    Scroll To Element    ${button.universal.submit}
    Click Element In VLMS    ${button.universal.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    #${user}    Set Variable    [${username}]
    ${ASSIGN_EXECUTION_SUCCESS_MSG}    Set Variable    ${execution_data}[ContentType] document execution task ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been Assigned to .
    Set Test Variable    ${ASSIGN_EXECUTION_SUCCESS_MSG}


Approve Execution DM
    [Documentation]    This keyword is used to approve execution
    [Arguments]    ${execution_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Accept
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Notification Popup    Approve Execution has been accepted    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Approve Execution Task Details
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    radio    ${execution_data}[Approval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXECUTION_APPROVAL_MESSAGE}    Set Variable    ${execution_data}[ContentType] execution ${EXECUTION_ID} for ${DM_ENTITY} has been Approved
    Set Test Variable    ${EXECUTION_APPROVAL_MESSAGE}

Enter Initiate Execution Details For DM
    [Arguments]    ${exception_data}
    [Documentation]    This keyword is used to enter details in initiate execution page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Select Value From Table Dropdown    ${DM_ENTITY}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${status}'!='True'    Wait Until Keyword Succeeds    6 min    ${SHORT_WAIT}    Select Value From Table Dropdown         ${DM_ENTITY}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ContentType' in ${exception_data}    Select Value From Dropdown    ValidationType    ${exception_data}[ContentType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Select Value From Dropdown with first value   ddlMappingList
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${status}'=='False'    Wait Until Keyword Succeeds    6 min    ${SHORT_WAIT}    Select Execution Dropdown         ${DOC_NO}
    Wait Until Element Is Visible    ${label.execution.assign.initiate.document_title}
    ${document_title}    Get Text    ${label.execution.assign.initiate.document_title}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AssignNow' in ${exception_data}    Select Value For Radio Button    radio    ${exception_data}[AssignNow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${INITIATE_EXECUTION_SUCCESS_MSG}    Set Variable    ${document_title} Document Execution Task has been initiated
    Set Test Variable    ${INITIATE_EXECUTION_SUCCESS_MSG}

Expand Tree View DM
    [Arguments]    ${site}    ${locator}    ${tree_view}    ${entity_nme}
    [Documentation]    Is is used to expand the tree view
    @{splitted_tree_view}    Split String    ${tree_view}    ,
    ${tree_view_count}    Get Length    ${splitted_tree_view}
    ${icon.inventory.tree_view.newplus.site}    Update Dynamic Value    ${icon.inventory.tree_view.plus.site}    ${site}
    Wait Until Element Is Visible    ${icon.inventory.tree_view.newplus.site}    ${MEDIUM_WAIT}    ${tree_view} plus is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${icon.inventory.tree_view.newplus.site}
    IF    '${status}'=='False'    Javascript Click    ${icon.inventory.tree_view.newplus.site}
    FOR    ${key}    IN RANGE    0    ${tree_view_count}
        IF    '${splitted_tree_view}[${key}]'=='$'
            ${icon.inventory.tree_view.newplus}    Update Dynamic Value    ${icon.inventory.tree_view.plus.entity.DM}    ${entity_nme}
            Wait Until Element Is Visible    ${icon.inventory.tree_view.newplus}    ${MEDIUM_WAIT}
            Wait Until Time    2
            Scroll Element Into View    ${icon.inventory.tree_view.newplus}
            wait until time    1
            Wait Until Element Is Visible    ${icon.inventory.tree_view.newplus}    ${LONG_WAIT}    ${tree_view} plus is not visible after waiting for ${MEDIUM_WAIT} seconds
            ${status}    Run Keyword And Return Status    Click Element In VLMS    ${icon.inventory.tree_view.newplus}
            IF    '${status}'=='False'    Javascript Click    ${icon.inventory.tree_view.newplus}
        ELSE
            ${icon.inventory.tree_view.newplus}    Update Dynamic Values    ${icon.inventory.tree_view.plus}    ${locator}    ${splitted_tree_view}[${key}]
            Wait Until Element Is Visible    ${icon.inventory.tree_view.newplus}    ${MEDIUM_WAIT}
            wait until time    2
            Scroll Element Into View    ${icon.inventory.tree_view.newplus}
            Wait Until Time    1  
            Wait Until Element Is Visible    ${icon.inventory.tree_view.newplus}    ${LONG_WAIT}    ${tree_view} plus is not visible after waiting for ${MEDIUM_WAIT} seconds
            ${status}    Run Keyword And Return Status    Click Element In VLMS    ${icon.inventory.tree_view.newplus}
            IF    '${status}'=='False'    Javascript Click    ${icon.inventory.tree_view.newplus}
        END
    END
    
Navigate To Entity And Expand Tree View DM
    [Arguments]    ${tree_view}    ${entity_name}
    [Documentation]    It is used to expand tree view to operational qualification
    # Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Top Menu Icons  Inventory
    Select Frame    ${iframe.framecontent}
    Wait Until Element Is Visible    ${label.home.inventory}    ${MEDIUM_WAIT}    Inventory is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab   Default
    Navigate To Page Title Tab    Entity
    Expand Tree View DM  ${SITE_NAME}    Treeview    ${tree_view}    ${DM_ENTITY} (${ENTITY_NO}_${VERSION})

Import Feature Request
    [Arguments]    ${feature_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Feature Request
    Wait Until Element Is Visible    ${label.design.feature_request.action.create.header}    ${MEDIUM_WAIT}    Create Feature Request Page is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.designmanager.multiple.featurerequest.browse} 
    Choose File    ${textbox.attachments.browse.input}    ${EXECDIR}\\ImportFiles\\${feature_data}[Filename]
    Wait Till Loading Icon Is Invisible    ${label.document.attachments.add.upload_attachment.status}
    Wait Until Element Is Visible    ${button.document.add_attachments.upload.multipe.featurerequest}    ${MEDIUM_WAIT}
    Select Value From Dropdown    ddlSelectSheet    1

Verify Analytics Page
    [Arguments]    ${approve_plan_data}
    [Documentation]    This Keyword is used to Create Feature Request
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlReleasePlan    ${approve_plan_data}[ReleasePlanName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlSprint    ${approve_plan_data}[SprintNmae]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Navigate To Link Tab In Lock FRS
    [Arguments]    ${link_tab}
    [Documentation]    It is used to select link tab option in Design Manager
    wait until time    3
    ${link.design.newtablink}    Update Dynamic Value    ${link.design.tablink}    ${link_tab}
    Wait Until Element Is Visible    ${link.design.newtablink}    ${MEDIUM_WAIT}    ${link_tab} tab is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Clickable And Click    ${link.design.newtablink}    10

Select Task Based On Value For TestCase
    [Arguments]    ${value}    ${tC_name}
    [Documentation]    This keyword is used to select Task based on value
    ${link.design.value.newtask_id}    Update Dynamic Values    ${link.design.value.testcase.task_id}   ${value}    ${tC_name}
    Wait Until Element Is Visible    ${link.design.value.newtask_id}    ${MEDIUM_WAIT}    Task is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Element Into View    ${link.design.value.newtask_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    wait until time    2
    Click Element In VLMS    ${link.design.value.newtask_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
