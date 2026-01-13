*** Settings ***
Documentation     This system resource file has all the system keywords
Resource          ../../Config/super.resource


*** Keywords ***
# robocop: disable=unnecessary-string-conversion
Create Entity
    # robocop: disable=too-many-calls-in-keyword
    [Arguments]    ${entity_data}    ${user_name}    ${password}
    [Documentation]    This Keyword will create entity
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Create Entity
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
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
    IF    'EntityName' in ${entity_data}    Enter Text In Mandatory Fields    EntityName    ${entity_data}[EntityName]
    Select Value From Dropdown    select2-ddlEntityType-container    ${ENTITY_TYPE_NAME}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EntityNo' in ${entity_data}    Enter Text In Mandatory Fields    EntityNO    ${entity_data}[EntityNo]
    IF    'AssessmentPlanTemplate' in ${entity_data}    Select Value From Dropdown    select2-ddlValidationTemplate-container    ${entity_data}[AssessmentPlanTemplate]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Description' in ${entity_data}    Enter Comments/Description    txtDescription    ${entity_data}[Description]
    IF    'SystemOwner' in ${entity_data}    Select Dropdown Value With Partial Text    select2-ddlSysOwner-container    ${USER}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'BusinessOwner' in ${entity_data}    Enter Comments/Description    txtBusinessOwner    ${USER}
    IF    'IntendedUse' in ${entity_data}    Select Value From Dropdown    ddlIntendedUse_I    ${entity_data}[IntendedUse]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AssessmentName' in ${entity_data}    Enter Comments/Description    txtValAssName    ${entity_data}[AssessmentName]
    IF    'Assignment' in ${entity_data}    Choose Assignee Type    ${entity_data}[Assignment]    ${entity_data}[AssignTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Design' in ${entity_data}    Select Value For Radio Button   rbtDesignManagerNo    ${entity_data}[Design]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'StatusAlertGroup' in ${entity_data}    Swipe Values Between Groups    ${entity_data}[StatusAlertGroup]    lstAvailbleGroup    lstAssinGroup    btnAddGroup
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectedGroup' in ${entity_data}    Swipe Values Between Groups    ${entity_data}[SelectedGroup]    lstAssinGroup    lstAvailbleGroup
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Button' in ${entity_data}    Select Submit/Reset Button    ${entity_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${ENTITY}    Set Variable    ${entity_data}[EntityName]
    Set Suite Variable    ${ENTITY}
    ${ENTITY_NO}    Set Variable    ${entity_data}[EntityNo]
    Set Suite Variable    ${ENTITY_NO}

Create Entity For Automated Entity No
    # robocop: disable=too-many-calls-in-keyword
    [Arguments]    ${entity_data}    ${user_name}    ${password}
    [Documentation]    This Keyword will create entity
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Create Entity
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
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
    IF    'EntityName' in ${entity_data}    Enter Text In Mandatory Fields    EntityName    ${entity_data}[EntityName]
    Select Value From Dropdown    select2-ddlEntityType-container    ${ENTITY_TYPE_NAME}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${ENTITY_NUMBER}    Get Text    ${textbox.entity.number}
    IF    'AssessmentPlanTemplate' in ${entity_data}    Select Value From Dropdown    select2-ddlValidationTemplate-container    ${entity_data}[AssessmentPlanTemplate]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Description' in ${entity_data}    Enter Comments/Description    txtDescription    ${entity_data}[Description]
    IF    'SystemOwner' in ${entity_data}    Select Dropdown Value With Partial Text    select2-ddlSysOwner-container    ${USER}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'BusinessOwner' in ${entity_data}    Enter Comments/Description    txtBusinessOwner    ${USER}
    IF    'IntendedUse' in ${entity_data}    Select Value From Dropdown    ddlIntendedUse_I    ${entity_data}[IntendedUse]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AssessmentName' in ${entity_data}    Enter Comments/Description    txtValAssName    ${entity_data}[AssessmentName]
    IF    'Assignment' in ${entity_data}    Choose Assignee Type    ${entity_data}[Assignment]    ${entity_data}[AssignTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Design' in ${entity_data}    Select Value For Radio Button   rbtDesignManagerNo    ${entity_data}[Design]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'StatusAlertGroup' in ${entity_data}    Swipe Values Between Groups    ${entity_data}[StatusAlertGroup]    lstAvailbleGroup    lstAssinGroup    btnAddGroup
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectedGroup' in ${entity_data}    Swipe Values Between Groups    ${entity_data}[SelectedGroup]    lstAssinGroup    lstAvailbleGroup
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Button' in ${entity_data}    Select Submit/Reset Button    ${entity_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${ENTITY}    Set Variable    ${entity_data}[EntityName]
    Set Suite Variable    ${ENTITY}
    ${ENTITY_NO}    Set Variable    ${ENTITY_NUMBER}
    Set Suite Variable    ${ENTITY_NO}

# Create Entity1
#     # robocop: disable=too-many-calls-in-keyword
#     [Arguments]    ${entity_data}    ${user_name}    ${password}
#     [Documentation]    This Keyword will create entity
#     ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Create Entity
#     Wait Until Progressbar With IFrame    ${LONG_WAIT}
#     Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Create Entity page is not visible after waiting for ${MEDIUM_WAIT} seconds
#     IF    'Category' in ${entity_data}    Select Value From Dropdown    ddlCategory-container    ${entity_data}[Category]
#     Wait Until Progressbar With IFrame    ${LONG_WAIT}
#     IF    'SubCategory' in ${entity_data}    Select Value From Dropdown    ddlSubCategory1-container    ${entity_data}[SubCategory]
#     Wait Until Progressbar With IFrame    ${LONG_WAIT}
#     IF    'SystemAssessment' in ${entity_data}    Select Value For Radio Button   ValidationAssessmentReq    ${entity_data}[SystemAssessment]
#     Wait Until Progressbar With IFrame    ${LONG_WAIT}
#     IF    'AssignSystem' in ${entity_data}    Select Value For Radio Button    ValAssignYes    ${entity_data}[AssignSystem]
#     Wait Until Progressbar With IFrame    ${LONG_WAIT}
#     IF    'ScheduleAssessment' in ${entity_data}    Select Value For Radio Button   ScheduleAssessmentReq    ${entity_data}[ScheduleAssessment]
#     Wait Until Progressbar With IFrame    ${LONG_WAIT}
#     IF    'EntityName' in ${entity_data}    Enter Text In Mandatory Fields    EntityName    ${entity_data}[EntityName]
#     Select Value From Dropdown    select2-ddlEntityType-container    ${ENTITY_TYPE_NAME}
#     Wait Until Progressbar With IFrame    ${LONG_WAIT}
#     IF    'EntityNo' in ${entity_data}    Enter Text In Mandatory Fields    EntityNO    ${entity_data}[EntityNo]
#     IF    'AssessmentPlanTemplate' in ${entity_data}    Select Value From Dropdown    select2-ddlValidationTemplate-container    ${entity_data}[AssessmentPlanTemplate]
#     IF    'Description' in ${entity_data}    Enter Comments/Description    txtDescription    ${entity_data}[Description]
#     IF    'SystemOwner' in ${entity_data}    Select Dropdown Value With Partial Text    select2-ddlSysOwner-container    ${entity_data}[SystemOwner]
#     IF    'BusinessOwner' in ${entity_data}    Enter Comments/Description    txtBusinessOwner    ${entity_data}[BusinessOwner]
#     IF    'IntendedUse' in ${entity_data}    Select Value From Dropdown    ddlIntendedUse_I    ${entity_data}[IntendedUse]
#     IF    'AssessmentName' in ${entity_data}    Enter Comments/Description    txtValAssName    ${entity_data}[AssessmentName]
#     IF    'Assignment' in ${entity_data}    Choose Assignee Type    ${entity_data}[Assignment]    ${entity_data}[AssignTo]
#     IF    'Design' in ${entity_data}    Select Value For Radio Button   rbtDesignManagerNo    ${entity_data}[Design]
#     ${Groups}    Set Variable    ${AVAILABLE_GROUP_USERS}
#     IF    'StatusAlertGroup' in ${entity_data}    Swipe Values Between Groups With Partial Value    ${AVAILABLE_GROUPS}    lstAvailbleGroup    lstAssinGroup    btnAddGroup
#     Wait Until Progressbar With IFrame    ${LONG_WAIT}
#     IF    'SelectedGroup' in ${entity_data}    Swipe Values Between Groups With Partial Value    ${AVAILABLE_GROUPS}    lstAssinGroup    lstAvailbleGroup
#     Wait Until Progressbar With IFrame    ${LONG_WAIT}
#     IF    'Button' in ${entity_data}    Select Submit/Reset Button    ${entity_data}[Button]
#     Handle Electronic Sign    ${user_name}    ${password}    Submit
#     ${ENTITY}    Set Variable    ${entity_data}[EntityName]
#     Set Suite Variable    ${ENTITY}
#     ${ENTITY_NO}    Set Variable    ${entity_data}[EntityNo]
#     Set Suite Variable    ${ENTITY_NO}    

Navigate To Create Entity Type
    [Documentation]    This keyword is used to navigate to the create entity type page
    Navigate To Module Tab    System    Create    Entity Type    Select Entity Type
    Wait Until Time    2
    Click Button In VLMS    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Get Entity Type ID
    [Documentation]    This keyword is used to get the entity type id
    Wait Until Element Is Visible    ${label.system.create.entity_type}    ${MEDIUM_WAIT}    Create Entity type page is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_entity_type_id}    Get Text    ${label.system.create.entity_type_code}
    ${updated_entity_type_id}    Remove String    ${actual_entity_type_id}    <    >
    ${ENTITY_TYPE_ID}    Set Variable    ${updated_entity_type_id}
    Set Suite Variable    ${ENTITY_TYPE_ID}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Enter Pre-requisite Details In Create Entity Type
    [Arguments]    ${system_entity_data}
    [Documentation]    This keyword is used to enter pre-requisite details in create entity type
    IF    'TaskType' in ${system_entity_data}    Select Value For Radio Button    DocType    ${system_entity_data}[TaskType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectEntityType' in ${system_entity_data}    Select Value From Dropdown    ddlRevisedEntType    ${system_entity_data}[SelectEntityType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EntityTypeName' in ${system_entity_data}    Input Text    ${textbox.system.create.entity_type}    ${system_entity_data}[EntityTypeName]
    IF    'Prefix' in ${system_entity_data}    Input Text    ${textbox.system.create.entity.prefix}    ${system_entity_data}[Prefix]
    IF    '${system_entity_data}[EntityNoType]'=='ConfigAutomated' or '${system_entity_data}[EntityNoType]'=='ConfigHybrid'
        Select Value For Radio Button    EntConfig    ${system_entity_data}[EntityNoType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Unique ID Configuration Details    ${system_entity_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'EntityNoType' in ${system_entity_data} or '${system_entity_data}[EntityNoType]'=='ConfigManual'
        Select Value For Radio Button    EntConfig    ${system_entity_data}[EntityNoType]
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
    ${ENTITY_TYPE_NAME}    Set Variable    ${system_entity_data}[EntityTypeName]
    Set Suite Variable    ${ENTITY_TYPE_NAME}

Enter Unique ID Configuration Details
    [Arguments]    ${configuration_details}
    [Documentation]    This keyword is used to enter details in Unique Id Configuration
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'StartingNo' in ${configuration_details}    Enter Text In Mandatory Fields    EntityStartingNo    ${configuration_details}[StartingNo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectedTags' in ${configuration_details}    Swipe Values Between Groups    ${configuration_details}[SelectedTags]    lstEntAvailTag    lstEntSelectTag    btnEntAddTag
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DeselectTags' in ${configuration_details}    Swipe Values Between Groups    ${configuration_details}[DeselectTags]    lstEntSelectTag    lstEntAvailTag    btnEntRemoveTag
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Separator' in ${configuration_details}    Select Value From Dropdown    ddlEntSepartor    ${configuration_details}[Separator]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SerialNolength' in ${configuration_details}    Select Value From Dropdown    ddlEntSNoLength    ${configuration_details}[SerialNolength]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Standard Form Details In Create Entity Type
    [Arguments]    ${system_entity_data}    ${assessment_template}
    [Documentation]    This keyword is used to enter standard form details(Getting Framework Name variable from Create Framework keyword)
    IF    'AssessmentRequired' in ${system_entity_data}    Select Value For Radio Button    SystemAssessmentRequired    ${system_entity_data}[AssessmentRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AssessmentTemplate' in ${system_entity_data}    Select Dropdown Value With Partial Text    ddlPlanAssessmentSelect    ${assessment_template}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Framework' in ${system_entity_data}
        Select Framework    ${FRAMEWORK_NAME}
        Set Validation Rule For Framework    ${system_entity_data}[CriteriaBasedOn]    ${system_entity_data}[EntityStatusValidation]
        Validation Criteria    ${system_entity_data}
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END

Create Entity Type
    [Arguments]    ${system_entity_data}    ${assessment_template}=None
    [Documentation]     This keyword is used to create new entity type
    Get Entity Type ID
    Enter Pre-requisite Details In Create Entity Type    ${system_entity_data}
    Enter Standard Form Details In Create Entity Type    ${system_entity_data}    ${assessment_template}
    IF    'ApprovalRequired' in ${system_entity_data}    Select Value For Radio Button    check    ${system_entity_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${system_entity_data}    Select Value From Dropdown    ddlWorkFlow    ${system_entity_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${system_entity_data}    Select Value From Dropdown    ddlWorkflowTransfer    ${system_entity_data}[RouteFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${system_entity_data}    Enter Comments/Description    txtComments    ${system_entity_data}[Comments]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Button' in ${system_entity_data}    Select Submit/Reset Button    ${system_entity_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Entity Type
    [Arguments]    ${username}    ${password}    ${system_entity_data}
    [Documentation]    This keyword is used to Verify entity type id
    IF    '${system_entity_data}[ApprovalRequired]'=='rdoAppYes' or '${system_entity_data}[ApprovalRequired]'=='rdoYes'
        Verify Document Is Routed For Peer Review/Review/Approval    ${username}    ${password}    ${system_entity_data}[EntityTypeName] entity type ${ENTITY_TYPE_ID} has been routed for ${system_entity_data}[RouteFor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE IF    '${system_entity_data}[ApprovalRequired]'=='rdoAppNo' or '${system_entity_data}[ApprovalRequired]'=='rdoNo'
        Verify Document Is Routed For Peer Review/Review/Approval    ${username}    ${password}    ${system_entity_data}[EntityTypeName] entity type ${ENTITY_TYPE_ID} has been created
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Swipe Values Between Groups
   [Arguments]    ${groups_values}    ${source_group}    ${destination_group}    ${button_name}=None
    [Documentation]    This keyword is used to swipe values between source and destination groups
    ${groups_list_items}    Split String    ${groups_values}    ,
    ${count}    Get Length    ${groups_list_items}
    FOR    ${key}    IN RANGE   0    ${count}
        ${label.system.entity.newgroups_selection}    Update Dynamic Values    ${label.system.entity.groups_selection}    ${source_group}    ${groups_list_items}[${key}]
        ${source_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.system.entity.newgroups_selection}    ${MEDIUM_WAIT}    ${groups_list_items}[${key}] is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    '${source_status}'=='True'
            Click Element In VLMS    ${label.system.entity.newgroups_selection}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Double Click Element    ${label.system.entity.newgroups_selection}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${label.system.entity.newdestination_group_selection}    Update Dynamic Values    ${label.system.entity.groups_selection}    ${destination_group}    ${groups_list_items}[${key}]
            ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.system.entity.newdestination_group_selection}    ${MEDIUM_WAIT}
            IF    '${status}'=='False'
                Click Element In VLMS    ${label.system.entity.newgroups_selection}
                ${updated.button.system.entity.groups_selection.AddGroup}    Update Dynamic Value    ${button.system.entity.groups_selection.AddGroup}    ${button_name}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Click Element In VLMS    ${updated.button.system.entity.groups_selection.AddGroup}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
            Wait Until Element Is Visible    ${label.system.entity.newdestination_group_selection}    ${MEDIUM_WAIT}    ${groups_list_items}[${key}] is not visible.
        END
    END

Swipe Values Between Groups With Partial Value
    [Arguments]    ${groups_values}    ${source_group}    ${destination_group}    ${button_name}=None
    [Documentation]    This keyword is used to swipe values between source and destination groups
    ${groups_list_items}    Split String    ${groups_values}    ,
    ${count}    Get Length    ${groups_list_items}
    FOR    ${key}    IN RANGE   0    ${count}
        ${label.system.entity.newgroups_selection}    Update Dynamic Values    ${label.system.entity.groups_selection.partialtext}    ${source_group}    ${groups_list_items}[${key}]
        ${source_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.system.entity.newgroups_selection}    ${MEDIUM_WAIT}    ${groups_list_items}[${key}] is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    '${source_status}'=='True'
            Click Element In VLMS    ${label.system.entity.newgroups_selection}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Element In VLMS    ${label.system.entity.newgroups_selection}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Time    1
            Double Click Element    ${label.system.entity.newgroups_selection}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${label.system.entity.newdestination_group_selection}    Update Dynamic Values    ${label.system.entity.groups_selection.partialtext}    ${destination_group}    ${groups_list_items}[${key}]
            ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.system.entity.newdestination_group_selection}    ${MEDIUM_WAIT}    ${groups_list_items}[${key}] is not visible.
            IF    '${status}'=='False'
                Click Element In VLMS    ${label.system.entity.newgroups_selection}
                ${updated.button.system.entity.groups_selection.AddGroup}    Update Dynamic Value    ${button.system.entity.groups_selection.AddGroup}    ${button_name}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Click Element In VLMS    ${updated.button.system.entity.groups_selection.AddGroup}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
            Wait Until Element Is Visible    ${label.system.entity.newdestination_group_selection}    ${MEDIUM_WAIT}    ${groups_list_items}[${key}] is not visible.
        END
    END

Swipe Values Between Groups with forward button click1
    [Arguments]    ${groups_values}    ${source_group}    ${destination_group}    ${button_option}
    [Documentation]    This keyword is used to swipe values between source and destination groups
    ${groups_list_items}    Split String    ${groups_values}    ,
    ${count}    Get Length    ${groups_list_items}
    FOR    ${key}    IN RANGE   0    ${count}
        ${label.system.entity.newgroups_selection}    Update Dynamic Values    ${label.system.entity.groups_selection}    ${source_group}    ${groups_list_items}[${key}]
        ${source_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.system.entity.newgroups_selection}    ${MEDIUM_WAIT}    ${groups_list_items}[${key}] is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    '${source_status}'=='True'
            Scroll Element Into View    ${label.system.entity.newgroups_selection}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Element In VLMS    ${label.system.entity.newgroups_selection}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${forward_button}    Update Dynamic Value    ${label.system.entity.newgroups_selection.with.forward.icon}    ${button_option}    
            Click Element In VLMS    ${forward_button}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${label.system.entity.newgroups_selection}    Update Dynamic Values    ${label.system.entity.groups_selection}    ${destination_group}    ${groups_list_items}[${key}]
            Wait Until Element Is Visible    ${label.system.entity.newgroups_selection}    ${MEDIUM_WAIT}    ${groups_list_items}[${key}] is not visible.
        END
    END 

Verify Document Details And Status
    [Arguments]    ${expected}
    [Documentation]    It is used to Verify document status
    ${entity}    Set Variable    ${ENTITY_NAME} (${ENTITY_NUMBER})
    Click Button In VLMS    ${entity}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Frame    ${iframe.home.inventory_details}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.home.inventory.entity.validation_status}    ${MEDIUM_WAIT}    Status is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_status}    Run Keyword And Continue On Failure    Get Text    ${label.home.inventory.entity.validation_status}
    ${label.home.inventory.entity.newdocument_number}    Update Dynamic Value    ${label.home.inventory.entity.document_number}    ${ENTITY_ID}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.home.inventory.entity.newdocument_number}    ${MEDIUM_WAIT}    ${ENTITY_ID} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Verify String Should Be Equal    ${actual_status}    ${expected}
    Scroll Element Into View    ${label.home.inventory.entity.newdocument_number}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Verify Trace Matrix Details And Status
    [Arguments]    ${tracematrix_data}
    [Documentation]    It is used to Verify document status
     @{value}    Split String    ${TRACE_AUTOREVISED_NO}    -
    ${val0}    Set Variable     ${value}[0]
    ${val1}    Set Variable     ${value}[1] 
    ${val2}    Set Variable     ${value}[2] 
    ${val3}    Set Variable     ${value}[3]
    ${val4}    Set Variable     ${value}[4]
    ${value4}    set variable    ${value}[4]
    ${value4}    Evaluate    ${value4}+1
    ${merge_string}    Set Variable    ${val0}-${val1}-${val2}-${val3}-${value4}
    ${trace_id}    Remove String    ${merge_string}    ()
    Navigate To Entity And Expand Tree View    ${tracematrix_data}[TreeView]     ${tracematrix_data}[SelectEntity] 
    ${inventory.trace.matrix_id.selection}    Update Dynamic Value    ${inventory.trace.matrix.id}    ${trace_id}
    Wait Until Element Is Visible     ${inventory.trace.matrix_id.selection}     ${MEDIUM_WAIT}
    Wait Until Time    2
    Scroll To Element     ${inventory.trace.matrix_id.selection}
    Click Element In VLMS    ${inventory.trace.matrix_id.selection}
    Wait Until Element Is Visible     ${iframe.home.inventory_details}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.home.inventory_details}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Element Is Visible    ${icon.inventory.audit.trail.expand}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${icon.inventory.audit.trail.expand}
    ${New.label.inventory.additional.information.RTM.verification}    Update Dynamic Value    ${label.inventory.additional.information.RTM.verification}    ${tracematrix_data}[Auto_Revise_VerificationMessage] 
    wait until time    2
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${New.label.inventory.additional.information.RTM.verification}    ${SHORT_WAIT}
    IF    '${status}'=='False'
        Wait Until Element Is Visible    ${inventory.additional.info.view.more}    ${MEDIUM_WAIT}
        Scroll Till Element Is Visible    ${inventory.additional.info.view.more}
        Wait Until Time    2
        Click Button In VLMS    View More
        Wait Until Element Is Visible     ${inventory.paginationation.count}    ${MEDIUM_WAIT}
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        @{Splited_pagination}    Split String    ${tracematrix_data}[Pagination]
        ${Splited_page_no_length}    Get Length    ${Splited_pagination}
        ${pagination_count}    Get WebElements   ${inventory.paginationation.count}
        ${page_count}    Get Length   ${pagination_count}
        ${pg_count}    Set Variable     ${page_count}-1
        @{page_list}    Create List    ${page_count}
        FOR    ${key}    IN RANGE   ${pg_count}
            ${page_no}    Set Variable    ${page_list}[${key}]
            ${page_no_count}    Set Variable     ${Splited_pagination}[${key}]
            ${new.inventory.pagination.select}    Update Dynamic Value    ${inventory.pagination.select}    ${page_no_count}     
            Wait Until Element Is Visible    ${new.inventory.pagination.select}    ${MEDIUM_WAIT}
            Wait Until Time    1
            Scroll Element Into View    ${new.inventory.pagination.select}
            Wait Until Time    1
            Click Element In VLMS  ${inventory.pagination.select} 
            IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot 
        END
    END
    #${Verification_Message}    Run Keyword And Return Status    Wait Until Element Is Visible     ${New.label.inventory.additional.information.RTM.verification}    ${SHORT_WAIT}
    Wait Until Element Is Visible    ${New.label.inventory.additional.information.RTM.verification}    ${MEDIUM_WAIT}    verification message is not visible after ${MEDIUM_WAIT} in seconds
    Scroll To Element    ${New.label.inventory.additional.information.RTM.verification}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Navigate To Create Form Page
    [Documentation]    This keyword will navigate to Create Form Page
    Navigate To Module Tab    System    Create    Form    Select Form List
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Create Form
    [Arguments]    ${form_data}    ${field_data1}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Form
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.system.create.form.header}    ${MEDIUM_WAIT}    Create Form header is not visible after waiting for ${MEDIUM_WAIT} seconds
    Enter Details In Create Form Page    ${form_data}
    IF    'ValidateFieldTypes' in ${form_data}    Verify Field Types In Control Creation Screen    ${form_data}[ValidateFieldTypes]
    ${form_field_details}    Create Dictionary
    IF    'FieldType' in ${form_data}
        Drag And Drop Field Types To Form Field Details Grid    ${form_data}[FieldType]    ${form_data}[CellIndex]
        Add Settings To Form Fields    ${form_data}
        Verify Form Field Is Displayed Under Form Field Details Grid    ${form_data}
        Set To Dictionary    ${form_field_details}    ${form_data}[Label]    ${form_data}[FieldType]
    END
    IF    'FieldType' in ${field_data1}
        Drag And Drop Field Types To Form Field Details Grid    ${field_data1}[FieldType]    ${field_data1}[CellIndex]
        Add Settings To Form Fields    ${field_data1}
        Verify Form Field Is Displayed Under Form Field Details Grid    ${field_data1}
        Set To Dictionary    ${form_field_details}    ${field_data1}[Label]    ${field_data1}[FieldType]
    END
    Click Element In VLMS    ${button.system.create.form.control_creation.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Form Field Details Grid In Create Form Page    ${form_field_details}
    IF    'Button' in ${form_data}    Select Submit/Reset Button    ${form_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'eSign' in ${form_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    ${form_data}[FormName] Form has been created
    RETURN    ${EXPECTED_MESSAGE}

Enter Details In Create Form Page
    [Arguments]    ${form_data}
    [Documentation]    This Keyword is used to Enter Details In Create Form Page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FormType' in ${form_data}
        Wait Until Element Is Visible    ${textbox.system.create.form.form_type}    ${MEDIUM_WAIT}    Form type is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${textbox.system.create.form.form_type}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Input Text    ${textbox.system.create.form.form_type}    ${form_data}[FormType]
        ${label.system.create.form.newform_type}    Update Dynamic Value    ${label.system.create.form.form_type}    ${form_data}[FormType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.system.create.form.newform_type}    ${MEDIUM_WAIT}    ${form_data}[FormType] is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${label.system.create.form.newform_type}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'FormName' in ${form_data}    Enter Text In Mandatory Fields    FormName    ${form_data}[FormName]
    IF    'FormApplicableTo' in ${form_data}
        Wait Until Element Is Visible    ${checkbox.system.create.form.form_applicable.select_all}    ${MEDIUM_WAIT}    Select All is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    '${form_data}[FormApplicableTo]'=='SelectAll'
            Select Checkbox    ${checkbox.system.create.form.form_applicable.select_all}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE
            @{select_list}    Split String    ${form_data}[FormApplicableTo]    ,
            FOR    ${key}    IN    @{select_list}
                ${checkbox.system.create.form.form_applicable_to.newtype}    Update Dynamic Value    ${checkbox.system.create.form.form_applicable_to.type}    ${key}
                Wait Until Element Is Visible    ${checkbox.system.create.form.form_applicable_to.newtype}    ${SHORT_WAIT}    Checkbox is not visible after waiting for ${SHORT_WAIT} seconds
                Select Checkbox    ${checkbox.system.create.form.form_applicable_to.newtype}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        END
    END
    IF    'Description' in ${form_data}    Enter Comments/Description    txtDescription    ${form_data}[Description]
    IF    'InheritFields' in ${form_data}    Select Value From Dropdown    ddlInherit    ${form_data}[InheritFields]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AddControls' in ${form_data}    Click Button In VLMS    Add Controls
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'CreateControls' in ${form_data}
        Wait Until Element Is Visible    ${label.system.create.form.add_controls.control_creation}    ${MEDIUM_WAIT}    Control Creation is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    'Row' in ${form_data}    Select Value From Dropdown    ddlRows    ${form_data}[Row]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Column' in ${form_data}    Select Value From Dropdown    ddlColumns    ${form_data}[Column]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'CreateControls' in ${form_data}    Click Button In VLMS    Create Controls
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Verify Field Types In Control Creation Screen
    [Arguments]    ${fields_list}
    [Documentation]    This Keyword is used to Verify Field Types in Control Creation Screen in Create Form Page.
    @{list}    Split String    ${fields_list}    ,
    FOR    ${key}    IN    @{list}
        ${label.system.create.form.add_controls.control_creation.newfield}    Update Dynamic Value    ${label.system.create.form.add_controls.control_creation.fields}    ${key}
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.system.create.form.add_controls.control_creation.newfield}    ${SHORT_WAIT}    ${key} is not visible after waiting for ${SHORT_WAIT} seconds
        # Log Actual And Expected Results    ${key} is Displayed    ${key} should be Displayed
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END

Drag And Drop Field Types To Form Field Details Grid
    [Arguments]    ${field_type}    ${cell_index}
    [Documentation]    This Keyword is used to Verify Field Types in Control Creation in Create Form Screen.
    ${label.system.create.form.add_controls.control_creation.newfield}    Update Dynamic Value    ${label.system.create.form.add_controls.control_creation.fields}    ${field_type}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.system.create.form.add_controls.control_creation.newfield}    ${SHORT_WAIT}    ${field_type} is not visible after waiting for ${SHORT_WAIT} seconds
    ${textbox.system.create.form.add_controls.control_creation.form_field_details.newcell}    Update Dynamic Value    ${textbox.system.create.form.add_controls.control_creation.form_field_details.cell}    ${cell_index}
    Drag And Drop    ${label.system.create.form.add_controls.control_creation.newfield}    ${textbox.system.create.form.add_controls.control_creation.form_field_details.newcell}

Add Settings To Form Fields
    [Arguments]    ${form_data}
    [Documentation]    This Keyword is used to Add Settings To Form Fields
    ${icon.system.create.form.add_controls.control_creation.field.newsettings}    Update Dynamic Value    ${icon.system.create.form.add_controls.control_creation.field.settings}    ${form_data}[CellIndex]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${icon.system.create.form.add_controls.control_creation.field.newsettings}    ${MEDIUM_WAIT}    Settings Icon is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${icon.system.create.form.add_controls.control_creation.field.newsettings}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Label' in ${form_data}    Enter Text In Mandatory Fields    LabelValue1    ${form_data}[Label]
    IF    'EnterOptions' in ${form_data}
        @{options}    Split String    ${form_data}[EnterOptions]    ,
        FOR    ${key}    IN    @{options}
            Enter Text In Mandatory Fields    Options    ${key}
            Click Element In VLMS    ${link.system.create.form.control_creation.settings.add}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${label.system.create.form.control_creation.settings.newselected_option}    Update Dynamic Value    ${label.system.create.form.control_creation.settings.selected_option}    ${key}
            Wait Until Element Is Visible    ${label.system.create.form.control_creation.settings.newselected_option}    ${SHORT_WAIT}    Selected option ${key} is not visible after waiting for ${SHORT_WAIT} seconds
        END
    END
    IF    'Mandatory' in ${form_data}    Select Value For Radio Button    grpRequired    ${form_data}[Mandatory]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TranslationRequired' in ${form_data}
        ${radiobutton.system.create.form.control_creation.settings.newtranslation_req}    Update Dynamic Value    ${radiobutton.system.create.form.control_creation.settings.translation_req}    ${form_data}[TranslationRequired]
        Wait Until Element Is Visible    ${radiobutton.system.create.form.control_creation.settings.newtranslation_req}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${radiobutton.system.create.form.control_creation.settings.newtranslation_req}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'HelpText' in ${form_data}
        Select Frame    ${iframe.system.create.form.control_creation.settings.helptext}
        Input Text    ${textbox.system.create.form.control_creation.settings.helptext}    ${form_data}[HelpText]
        Switch To Parent Frame
    END
    Click Element In VLMS    ${button.system.create.form.control_creation.settings.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Form Field Is Displayed Under Form Field Details Grid
    [Arguments]    ${form_data}
    [Documentation]    This Keyword is used to Verify Form Field Is Displayed Under Form Field Details Grid in Control Creation Screen
    ${label.system.create.form.control_creation.cell.newfield_label}    Update Dynamic Value    ${label.system.create.form.control_creation.cell.field_label}   ${form_data}[CellIndex]
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.system.create.form.control_creation.cell.newfield_label}    ${MEDIUM_WAIT}    Field Label is not visible after waiting for ${MEDIUM_WAIT} seconds
    Run Keyword And Continue On Failure    Wait Until Element Contains    ${label.system.create.form.control_creation.cell.newfield_label}    ${form_data}[Label]    ${MEDIUM_WAIT}
    # Log Actual And Expected Results    ${form_data}[Label] is Displayed    ${form_data}[Label] should be Displayed
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Verify Form Field Details Grid In Create Form Page
    [Arguments]    ${form_field_details}
    [Documentation]    This Keyword is used to Verify Form Field Details Grid In Create Form Page
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.system.create.form.form_field_details.table}    ${MEDIUM_WAIT}    Form Field details table is not visible after waiting for ${MEDIUM_WAIT} seconds
    @{fields}    Get Dictionary Keys    ${form_field_details}
    FOR    ${key}    IN    @{fields}
        ${field_type}    Get From Dictionary    ${form_field_details}    ${key}
        ${label.system.create.form.newform_field_details}    Update Dynamic Values    ${label.system.create.form.form_field_details}    ${key}    ${field_type}
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.system.create.form.newform_field_details}    ${SHORT_WAIT}    ${key} with ${field_type} type is not visible after waiting for ${SHORT_WAIT} seconds
        # Log Actual And Expected Results    ${key} with ${field_type} type is Displayed    ${key} with ${field_type} type should be Displayed
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END

Enter Multiple Answers
    [Arguments]    ${answers}
    [Documentation]    It is used to enter multiple answers to each question
    ${splitted_answers}    Split String    ${answers}    ,
    ${splitted_answers_count}    Get Length    ${splitted_answers}
    FOR    ${answer_key}    IN RANGE    0    ${splitted_answers_count}
        ${updated_answer_key}    Evaluate    ${answer_key}+2
        ${updated_answer_key}    Convert To String    ${updated_answer_key}
        ${textbox.system.create.decision_tree.newanswer}    Update Dynamic Value    ${textbox.system.create.decision_tree.answer}    ${updated_answer_key}
        Wait Until Element Is Visible    ${textbox.system.create.decision_tree.newanswer}    ${MEDIUM_WAIT}    Answer input textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
        Scroll Element Into View    ${textbox.system.create.decision_tree.newanswer}
        Wait Until Time    1
        Input Text    ${textbox.system.create.decision_tree.newanswer}    ${splitted_answers}[${answer_key}]
        IF    ${answer_key}+1<${splitted_answers_count}
            Click Element In VLMS    ${link.system.create.decision_tree.section.answer.add}
        END
    END

Enter Details In Decision Tree Page
    [Arguments]    ${decision_tree_data}
    [Documentation]    It is used to enter all details in decision tree page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DecisionTreeName' in ${decision_tree_data}    Input Text    ${textbox.system.create.decision_tree}    ${decision_tree_data}[DecisionTreeName]
    IF    'Prefix' in ${decision_tree_data}    Input Text    ${textbox.system.create.entity.prefix}    ${decision_tree_data}[Prefix]
    IF    'DecisionTreeFor' in ${decision_tree_data}    Select Value From Dropdown    ddlDecisionTreeFor    ${decision_tree_data}[DecisionTreeFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DuplicatesOfContent' in ${decision_tree_data}    Select Value From Dropdown    ddlContentGenerationType    ${decision_tree_data}[DuplicatesOfContent]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SectionName' in ${decision_tree_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Input Text    ${textbox.system.create.decision_tree.section}    ${decision_tree_data}[SectionName]
        Click Element In VLMS    ${link.system.create.decision_tree.section.add}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select The Section    ${decision_tree_data}[SectionName]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Save Questions And Answers In Section    ${decision_tree_data}[Questions]    ${decision_tree_data}[Answers]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To Page Title Tab    Define Action
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Details In Define Action Tab    ${decision_tree_data}[Questions]    ${decision_tree_data}[Answers]    ${decision_tree_data}[DecisionRequired]    ${decision_tree_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${DECISION_TREE_SUCCESS_MESSAGE}    Set Variable    ${decision_tree_data}[DecisionTreeName] decision tree has been created
    Set Suite Variable    ${DECISION_TREE_SUCCESS_MESSAGE}

Save Questions And Answers In Section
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
        Enter Multiple Answers    ${splitted_answers}[${question_key}]
        Click Button In VLMS    Save
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${label.system.create.decision_tree.section.newquestion}    Update Dynamic Values    ${label.system.create.decision_tree.section.question}    ${questionprefix}    ${question}
        Wait Until Element Is Visible    ${label.system.create.decision_tree.section.newquestion}    ${MEDIUM_WAIT}
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END

Enter Details In Define Action Tab
    [Arguments]    ${questions}    ${answers}    ${decision_required}    ${decision_tree_data}
    [Documentation]    It is used to enter all details in define action tab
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
                Define Question Actions    ${updated_decision_required}[${answer_key}]    ${updated_answer_key}    End Action
                IF    '${updated_decision_required}[${answer_key}]'=='rbtnYes'
                    Click Element In VLMS    ${button.system.create.decision_tree.section.answer.decision_required}
                    Add Manual Content Library    Generic Based    ${decision_tree_data}[ContentLibrary]    2    1    ${decision_tree_data}[ContentLibraryNo]
                    Verify Success Message And Click Submit    btnMessageOk    2
                    Unselect Frame
                    Wait Until Progressbar    ${MEDIUM_WAIT}
                    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
                    Select Frame    ${iframe.framecontent}
                END
            ELSE
                Define Question Actions    ${updated_decision_required}[${answer_key}]    ${updated_answer_key}    ${splitted_questions}[${updated_question_key}]
            END
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Button In VLMS    Complete
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    Decision Action has been Completed    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Define Question Actions
    [Arguments]    ${decision_required}    ${key}    ${question}
    [Documentation]    It is used to define the different actions for questions
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${radiobutton.system.create.decision_tree.section.action.newdecision_required}    Update Dynamic Value    ${radiobutton.system.create.decision_tree.section.action.decision_required}    ${decision_required}
    Click Element In VLMS    (${radiobutton.system.create.decision_tree.section.action.newdecision_required})[${key}]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    (${dropdown.system.create.decision_tree.section.action})[${key}]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.system.create.decision_tree.section.newaction}    Update Dynamic Value    ${label.system.create.decision_tree.section.action}    ${question}
    Click Element In VLMS    ${label.system.create.decision_tree.section.newaction}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Add Manual Content Library
    [Arguments]    ${tab_name}    ${content_library}    ${column}    ${index}    ${content_library_no}
    [Documentation]    It is used to add content library in define action tab
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.library_frame.screen}
    ${button.content_library.newtabs}    Update Dynamic Value    ${button.content_library.tabs}    ${tab_name}
    #Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.content_library.newtabs}    ${LONG_WAIT}
    Click Element In VLMS    ${button.content_library.newtabs}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${dropdown.content_library.select_doc.select}
    IF    '${status}'=='True'
        Click Element In VLMS    ${dropdown.content_library.select_doc.select}
    ELSE
        Click Element In VLMS    ${dropdown.content_library.generic.select}
    END
    ${label.content_library.select_doc.newvalue}    Update Dynamic Value    ${label.content_library.select_doc.value}    ${content_library}
    Wait Until Element Is Visible    ${label.content_library.select_doc.newvalue}    ${LONG_WAIT}
    Click Element In VLMS    ${label.content_library.select_doc.newvalue}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${checkbox.content_library.select}    ${MEDIUM_WAIT}
    IF    "${status}" == "False"
        Javascript Click    ${label.content_library.select_doc.newvalue}
    END
    #Verify Filter Option In Content Library Frame Screen    ${column}    ${index}    ${content_library_no}
    Wait Until Element Is Visible    ${checkbox.content_library.select}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${checkbox.content_library.select}
    Click Button In VLMS    Add
    Unselect Frame
    Wait Until Progressbar    ${LONG_WAIT}
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.library_frame.screen}
    Click Button In VLMS    Save

Role Creation
        [Documentation]     This keyword used to create role
        [Arguments]    ${Role_data}    ${user}    ${userpassword}
        IF    'Role Type' in ${Role_data}    Select Value From Dropdown    select2-ddlRoleType-container    ${Role_data}[Role Type]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'SiteName' in ${Role_data}    Select Value From Dropdown    select2-ddlSite-container    ${Role_data}[SiteName]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.rolename.field}    ${MEDIUM_WAIT}    textbox is not visible after ${MEDIUM_WAIT} Seconds    
        IF    'Role Name' in ${Role_data}    Input Text    ${textbox.rolename.field}    ${Role_data}[Role Name]
        IF    'Description' in ${Role_data}    Input Text    ${textbox.Role.Description.field}    ${Role_data}[Description]
        IF    'Button' in ${Role_data}    Select Submit/Reset Button    ${Role_data}[Button]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${user}    ${userpassword}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    ${Role_data}[Role Name] Role has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Access control setting in VLMS    ${Role_data}    ${user}    ${userpassword}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Provide access to role profile    ${Role_data}    ${user}    ${userpassword}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}

Department Creation
    [Arguments]    ${department_data}    ${user}    ${userpassword}
    [Documentation]    This is to enter the details to create the department
        Wait Until Element Is Visible    //span[@id="lblCreateDepartment"]    ${SHORT_WAIT}
        Select Value From Dropdown    select2-ddlSite-container    ${department_data}[SiteName]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Text In Mandatory Fields    boxDepartmentName     ${department_data}[DepartmentName]
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.department.create.submit}
        IF    '${status}' == 'False'    Javascript Click    ${button.department.create.submit}
        Handle Electronic Sign_Prerequisite    ${user}    ${userpassword}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        Verify Confirmation Popup    ${department_data}[DepartmentName] Department has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}

Spread Template Creation
    [Documentation]    This keyword is sused to create Retirement
    [Arguments]    ${SpreadTemplate_data}    ${USER}    ${USER_PASSWORD}
    Click Button In VLMS    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${spreadtemplate.Text}    ${MEDIUM_WAIT}
    IF    'Select Content Function' in ${SpreadTemplate_data}    Select Value From Dropdown    select2-ddlTemplateType-container    ${SpreadTemplate_data}[Select Content Function]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${spreadtemplate.Text}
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
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Clickable    ${icon.add.sheet}
            Select Value From Dropdown    select2-ddlHierarchy-container    ${split_Type}[${list}]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Value From Dropdown for inside select    ddlHierarchyData    ${split_InheritanceLevel}[${list}]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    'Acceptance Group' in ${SpreadTemplate_data}
                ${split_AcceptanceGroup}    Split String    ${SpreadTemplate_data}[Acceptance Group]    ,
                Select Value From Dropdown for inside select    ddlGroup    ${split_AcceptanceGroup}[${list}]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
            Select Submit/Reset Button    SaveAddAssociateGroup
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    IF    '${SpreadTemplate_data}[Approve]'=='rbtnApprovalYes'
        Select Value For Radio Button    Approval    ${SpreadTemplate_data}[Approve]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Workflow' in ${SpreadTemplate_data}    Select Value From Dropdown    ddlWorkFlow    ${SpreadTemplate_data}[Workflow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'RouteFor' in ${SpreadTemplate_data}
            Select Value From Dropdown    select2-ddlWorkflowTransfer-container    ${SpreadTemplate_data}[RouteFor]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Submit/Reset Button    Submit
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Verify Confirmation Popup    Spread Template - ${SpreadTemplate_data}[Template Name] for ${templateid} has been routed for Review    btnMessageOk
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Set Suite Variable    ${templateid}
        END
        Logout From VLMS Application
        Review SpreadTemplate    ${SpreadTemplate_data}    ${REVIEWER}    ${REVIEWER_PASSWORD}
        Route to Approval SpreadTemplate    ${SpreadTemplate_data}    ${USER}    ${USER_PASSWORD}
        Approve SpreadTemplate    ${SpreadTemplate_data}    ${APPROVER}    ${APPROVER_PASSWORD}
    ELSE
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    ${SpreadTemplate_data}[Template Name] Spread Template ${templateid} has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Set Suite Variable    ${templateid}
    END

Review SpreadTemplate
    [Documentation]    Thsis is used to review the task
    [Arguments]    ${SpreadTemplate_data}    ${USER}    ${USER_PASSWORD}
    Login to Application    ${USER}    ${USER_PASSWORD}
    Navigate To Document From My Task List    ${templateid}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Accept Button And Accept The Popup    Review Spread Template has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.assign.authoring.peer_review_completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${SpreadTemplate_data}[Template Name] Spread Template ${templateid} has been Reviewed    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Route to Approval SpreadTemplate
    [Documentation]    This keyword is used after Review
    [Arguments]    ${SpreadTemplate_data}    ${USER}    ${USER_PASSWORD}
    Login to Application    ${USER}    ${USER_PASSWORD}
    Navigate To Document From My Task List    ${templateid}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteTask' in ${SpreadTemplate_data}
        Select Value From Dropdown    select2-ddlWorkflowTransfer-container    ${SpreadTemplate_data}[RouteTask]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Spread Template - ${SpreadTemplate_data}[Template Name] for ${templateid} has been routed for Approve    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Approve SpreadTemplate
    [Documentation]    This is used to review the task
    [Arguments]    ${SpreadTemplate_data}    ${USER}    ${USER_PASSWORD}
    Login to Application    ${USER}    ${USER_PASSWORD}
    Navigate To Document From My Task List    ${templateid}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Accept Button And Accept The Popup    Approve Spread Template has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Approved' in ${SpreadTemplate_data}
        Select Value For Radio Button    rbtnReviewYes    ${SpreadTemplate_data}[Approved]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${SpreadTemplate_data}[Template Name] Spread Template ${templateid} has been approved    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Review Entity Type
    [Arguments]    ${entity_type_id}
    [Documentation]    This keyword is used to navigate to the review entity type page
    Navigate To Module Tab    System    Review    Entity Type    Select Entity Type to Review
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${entity_type_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Approve Entity Type
    [Arguments]    ${entity_type_id}
    [Documentation]    This keyword is used to navigate to the review entity type page
    Navigate To Module Tab    System    Approve    Entity Type    Select Entity Type to Approve
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${entity_type_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Reviewed Entity Type
    [Arguments]    ${entity_type_id}
    [Documentation]    This keyword is used to navigate to the review entity type page
    Navigate To Module Tab    System    Create    Entity Type    Select Entity Type
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${entity_type_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Edit Entity Type
    [Arguments]    ${entity_type_id}
    [Documentation]    This keyword is used to navigate to the review entity type page
    Navigate To Module Tab    System    Edit    Entity Type    Select Entity Type to Review
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${entity_type_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Review Entity Type
    [Arguments]    ${system_entity_data}    ${entity_type_id}    ${login_user}    ${login_password}    ${reason}=None
    [Documentation]    It is used to Verify Entity Type for Review
    Login To VLMS    ${login_user}    ${login_password}
    Navigate To Review Entity Type    ${entity_type_id}
    Click Accept Button And Accept The Popup    Review Entity Type has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${system_entity_data}[ReviewTransferTask]' == 'Yes'
        Select Value For Radio Button    rbtntransfer    TransferYes
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown    ddlTransferto    ${TRANSFER_USER}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Comments/Description    txtComments    ${system_entity_data}[Comments]
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    Task has been Transferred    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Logout From VLMS Application
        Login To VLMS    ${TRANSFER_USER}    ${TRANSFER_USER_PASSWORD}
        Navigate To Review Entity Type    ${entity_type_id}
        Select Value For Radio Button    rbtnSelfTransfer    TransferAcceptYes
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    ${system_entity_data}[EntityTypeName]--${ENTITY_TYPE_ID} Entity Type Review Transferred task has been accepted    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Search And Select The Value From The Section    ${entity_type_id}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Select Checkbox    ${checkbox.content.assign.authoring.peer_review_completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${system_entity_data}    Enter Text In Mandatory Fields    Comments    ${system_entity_data}[Comments]
    IF    'Button' in ${system_entity_data}    Select Submit/Reset Button    ${system_entity_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${system_entity_data}[ReviewTransferTask]' == 'Yes'
        Handle Electronic Sign    ${TRANSFER_USER}    ${TRANSFER_USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Handle Electronic Sign    ${login_user}    ${login_password}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Verify Confirmation Popup    ${system_entity_data}[EntityTypeName] entity type ${ENTITY_TYPE_ID} has been Reviewed    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Route Entity Type to Approval
    [Arguments]    ${system_entity_data}    ${entity_type_id}    ${login_user}    ${login_password}    ${reason}=None
    [Documentation]    It is used to Verify Entity Type for Review
    Login To VLMS    ${login_user}    ${login_password}
    Navigate To Reviewed Entity Type    ${entity_type_id}
    Select Value From Dropdown    ddlWorkflowTransfer    Approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${system_entity_data}    Enter Comments/Description    txtComments    ${system_entity_data}[Comments]
    IF    'Button' in ${system_entity_data}    Select Submit/Reset Button    ${system_entity_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit    ${reason}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Are you sure want to submit without framework    ${SHORT_WAIT}
    IF    '${status}'=='True'    Verify Notification Popup    Are you sure want to submit without framework    btnSubmitEntitytype
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${system_entity_data}[EntityTypeName] entity type ${ENTITY_TYPE_ID} has been routed for Approval    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Approve Entity Type
    [Arguments]    ${system_entity_data}    ${entity_type_id}    ${login_user}    ${login_password}    ${reason}=None
    [Documentation]    It is used to Verify Entity Type for Review
    Login To VLMS    ${login_user}    ${login_password}
    Navigate To Approve Entity Type    ${entity_type_id}
    Click Accept Button And Accept The Popup    Approve Entity Type has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${system_entity_data}[ApproveTransferTask]' == 'Yes'
        Select Value For Radio Button    rbtntransfer    TransferYes
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown    ddlTransferto    ${TRANSFER_USER}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Comments/Description    txtComments    ${system_entity_data}[Comments]
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    Task has been Transferred    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Logout From VLMS Application
        Login To VLMS    ${TRANSFER_USER}    ${TRANSFER_USER_PASSWORD}
        Navigate To Approve Entity Type    ${entity_type_id}
        Select Value For Radio Button    rbtnSelfTransfer    TransferAcceptYes
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    ${system_entity_data}[EntityTypeName]--${ENTITY_TYPE_ID} Entity Type Review Transferred task has been accepted    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Search And Select The Value From The Section    ${entity_type_id}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    '${system_entity_data}[ApprovalRejection]' == 'Yes'
        Select Value For Radio Button    ApproveReq    rbtnApproveNo
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Comments/Description    txtComments    Approval rejected
        IF    'Button' in ${system_entity_data}    Select Submit/Reset Button    ${system_entity_data}[Button]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${system_entity_data}[ApproveTransferTask]' == 'Yes'
            Handle Electronic Sign    ${TRANSFER_USER}    ${TRANSFER_USER_PASSWORD}    Submit
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE
            Handle Electronic Sign    ${login_user}    ${login_password}    Submit
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Verify Confirmation Popup    Entity Type - ${system_entity_data}[EntityTypeName] - ${ENTITY_TYPE_ID} has been rejected    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Logout From VLMS Application
        Route Entity Type to Approval    ${system_entity_data}    ${ENTITY_TYPE_ID}    ${USER}    ${USER_PASSWORD}
        Login To VLMS    ${login_user}    ${login_password}
        Navigate To Approve Entity Type    ${entity_type_id}
    END
    Select Value For Radio Button    ApproveReq    rbtnApproveYes
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${system_entity_data}    Enter Text In Mandatory Fields    Comments    ${system_entity_data}[Comments]
    IF    'Button' in ${system_entity_data}    Select Submit/Reset Button    ${system_entity_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${system_entity_data}[ApproveTransferTask]' == 'Yes'
        Handle Electronic Sign    ${TRANSFER_USER}    ${TRANSFER_USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Handle Electronic Sign    ${login_user}    ${login_password}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Verify Confirmation Popup    ${system_entity_data}[EntityTypeName] entity type ${ENTITY_TYPE_ID} has been approved    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Route Back to Creator Entity Type
    [Arguments]    ${system_entity_data}    ${entity_type_id}    ${login_user}    ${login_password}    ${routefor}    ${reason}=None
    [Documentation]    It is used to Verify Entity Type for Review
    Login To VLMS    ${login_user}    ${login_password}
    Navigate To Edit Entity Type    ${entity_type_id}
    Select Value For Radio Button    Route    rbtnYes
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    ${system_entity_data}[Comments]
    Select Submit/Reset Button    ${system_entity_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${system_entity_data}[EntityTypeName] Entity Type ${ENTITY_TYPE_ID} has been route back to Creator    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application
    Login To VLMS    ${login_user}    ${login_password}
    Navigate To Review Entity Type    ${entity_type_id}
    Select Value From Dropdown    ddlWorkflowTransfer    ${routefor}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    ${system_entity_data}[Comments]
    Select Submit/Reset Button    ${system_entity_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Are you sure want to submit without framework    ${SHORT_WAIT}
    IF    '${status}'=='True'    Verify Notification Popup    Are you sure want to submit without framework    btnSubmitEntitytype
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${system_entity_data}[EntityTypeName] Entity Type ${ENTITY_TYPE_ID} has been routed for ${routefor}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Verify Entity Type Is Routed For Review/Approval
    [Arguments]    ${system_entity_data}    ${login_user}    ${login_password}    ${reason}=None    ${route_for}=None
    [Documentation]    It is used to Verify Entity Type is Routed for Peer Review or Review or Approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit    ${reason}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Are you sure want to submit without framework    ${SHORT_WAIT}
    IF    '${status}'=='True'    Verify Notification Popup    Are you sure want to submit without framework    btnSubmitEntitytype
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${system_entity_data}[ApprovalRequired]'=='rdoAppYes' or '${system_entity_data}[ApprovalRequired]'=='rdoYes'
        Verify Confirmation Popup    ${system_entity_data}[EntityTypeName] entity type ${ENTITY_TYPE_ID} has been routed for ${system_entity_data}[RouteFor]    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${system_entity_data}[RouteFor]'=='Review'
            Logout From VLMS Application
            IF    '${system_entity_data}[RouteBack]'=='Review'
                Route Back to Creator Entity Type    ${system_entity_data}    ${ENTITY_TYPE_ID}    ${login_user}    ${login_password}    Review
            END
            Review Entity Type    ${system_entity_data}    ${ENTITY_TYPE_ID}    ${REVIEWER}    ${REVIEWER_PASSWORD}
            Route Entity Type to Approval    ${system_entity_data}    ${ENTITY_TYPE_ID}    ${login_user}    ${login_password}
            Approve Entity Type    ${system_entity_data}    ${ENTITY_TYPE_ID}    ${APPROVER}    ${APPROVER_PASSWORD}
        ELSE IF    '${system_entity_data}[RouteFor]'=='Approve'
            Logout From VLMS Application
            IF    '${system_entity_data}[RouteBack]'=='Approve'
                Route Back to Creator Entity Type    ${system_entity_data}    ${ENTITY_TYPE_ID}    ${login_user}    ${login_password}    Approve
            END
            Approve Entity Type    ${system_entity_data}    ${ENTITY_TYPE_ID}    ${APPROVER}    ${APPROVER_PASSWORD}
        END
    ELSE IF    '${system_entity_data}[ApprovalRequired]'=='rdoAppNo' or '${system_entity_data}[ApprovalRequired]'=='rdoNo'
        Verify Confirmation Popup    ${system_entity_data}[EntityTypeName] entity type ${ENTITY_TYPE_ID} has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Enter details to create building
    [Arguments]    ${building_data}
    [Documentation]    This keyword is to fill the building details
    IF    'BuildingName' in ${building_data}    Enter Text In Mandatory Fields    BuildName    ${building_data}[BuildingName]
    ${BUILDING}    Set Variable    ${building_data}[BuildingName]
    Set Suite Variable    ${BUILDING}
    IF    'BuildingNo' in ${building_data}    Enter Text In Mandatory Fields    Prefix    ${building_data}[BuildingNo]
    IF    'Description' in ${building_data}    Enter Text In Mandatory Fields    Description    ${building_data}[Description]
    IF    'Button' in ${building_data}    Select Submit/Reset Button    ${building_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter details to create Room
    [Arguments]    ${room_data}
    [Documentation]    This keyword is to fill the room details
    Select Value From Dropdown    select2-ddlBuilding-container    ${BUILDING}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RoomName' in ${room_data}    Enter Text In Mandatory Fields    RoomName    ${room_data}[RoomName]
    IF    'RoomNo' in ${room_data}    Enter Text In Mandatory Fields    Prefix    ${room_data}[RoomNo]
    IF    'Description' in ${room_data}    Enter Text In Mandatory Fields    Description    ${room_data}[Description]
    IF    'Button' in ${room_data}    Select Submit/Reset Button    ${room_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

click Tree Details
    [Documentation]    This keyword is used to replace the text
    [Arguments]    ${tree.value}    ${Subtree.value}    ${checkboxtree.value}
    ${Replace Text.tree}    Update Dynamic Value    ${tree.click}    ${tree.value}
    Wait Until Element Is Visible    ${Replace Text.tree}    ${MEDIUM_WAIT}    ${tree.value} is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${Replace Text.tree}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${Replace Text.Subtree}    Update Dynamic Value    ${Subtree.click}    ${Subtree.value}
    Wait Until Element Is Visible    ${Replace Text.Subtree}    ${MEDIUM_WAIT}    ${Subtree.click} is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${Replace Text.Subtree}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${Replace Text.checkbox}    Update Dynamic Value    ${checkboxtree.click}    ${checkboxtree.value}
    Wait Until Element Is Visible    ${Replace Text.checkbox}    ${MEDIUM_WAIT}    ${checkboxtree.click} is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${Replace Text.checkbox}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Input TextBoxes
    [Documentation]    This keyword is used for input Text
    [Arguments]    ${Value}    ${text}
    ${input.text}    Update Dynamic Value    ${textbox.common.input}    ${value}
    Wait Until Element Is Visible    ${input.text}    ${MEDIUM_WAIT}    ${value} is not visible after waiting ${MEDIUM_WAIT} seconds
    Javascript Click    ${input.text}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Javascript Input Text    ${input.text}    ${text}

Select Documents to Retire
    [Documentation]    This keyword is used for input Text
    [Arguments]    ${Retirement_data}
    Click Element In VLMS    ${checkbox.system.retire.document.removeall}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll Element Into View    ${checkbox.system.retire.document.remove.last.value}
    Click Element In VLMS    ${checkbox.system.retire.document.remove.last.value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll Element Into View    ${icon.system.retire.document.remove}
    Click Element In VLMS    ${icon.system.retire.document.remove}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${dropdown.system.retire.document.RetentionPeriod}
    Click Element In VLMS    ${textbox.system.retire.document.RetentionPeriod}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Input Text    ${textbox.system.retire.document.RetentionPeriod}    ${Retirement_data}[Retension Period]
    Select Value From Dropdown    gvRetireDocuments_ctl02_ddlFrequencyType    ${Retirement_data}[Days]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Intiate Retirement
    [Documentation]    This keyword is used to create Retirement
    [Arguments]    ${Retirement_data}    ${USER}    ${USER_PASSWORD}
    Wait Until Element Is Visible    ${button_create}    ${SHORT_WAIT}    Select Retirement is not visible after waiting ${SHORT_WAIT} Seconds
    Click Button In VLMS    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.header}    ${SHORT_WAIT}    Select Retirement is not visible after waiting ${SHORT_WAIT} Seconds
    IF    'Retirement Name' in ${Retirement_data}    Enter Text In Mandatory Fields    RetireName    ${Retirement_data}[Retirement Name]
    ${Retirement.id}    Get Value    //input[@id="txtRetireCode"]
    IF    'Description' in ${Retirement_data}    Enter Description in Retirement    ${Retirement_data}[Description]
    Wait Until Element Is Visible    ${label.retire}    ${MEDIUM_WAIT}    ${label.retire} is not visible after waiting for ${MEDIUM_WAIT}
    IF    'Retire' in ${Retirement_data}    Select Value From Dropdown    select2-ddlRetireType-container    ${Retirement_data}[Retire]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.retire}    ${MEDIUM_WAIT}    ${label.retire} is not visible after waiting for ${MEDIUM_WAIT}
    click Tree Details    ${Retirement_data}[Category]    ${Retirement_data}[SubCategory]    ${Retirement_data}[Entity]
    Wait Until Element Is Visible    ${button.saveretire}    ${MEDIUM_WAIT}    ${button.saveretire} is not visible after waiting for ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.saveretire}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Alert    ${Retirement_data}[Alert]
    IF    'Frequency' in ${Retirement_data}    Enter Text In Mandatory Fields    Frequency    ${Retirement_data}[Frequency]
    Swipe Values Between Groups    ${Retirement_data}[Group]    lstAvailableGroups    lstSelGroups    btnAGAdd
    Select Documents to Retire    ${Retirement_data}
    IF    'ApproveRequire' in ${Retirement_data}
        Select Value For Radio Button    ApprovalReq    ${Retirement_data}[ApproveRequire]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${Retirement_data}[ApproveRequire]'=='rdoApprovalReqYes'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    'Workflow' in ${Retirement_data}    Select Value From Dropdown    ddlWorkFlow    ${Retirement_data}[Workflow]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    '${Retirement_data}[RouteFor]'=='Review'
                Select Value From Dropdown    ddlWorkflowTransfer    ${Retirement_data}[RouteFor]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Select Submit/Reset Button    Submit
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Wait Until Element Is Visible    ${label.id}    ${MEDIUM_WAIT}    ${label.id} is not visble after waiting for ${MEDIUM_WAIT}
                Verify Confirmation Popup    Retirement - ${Retirement_data}[Retirement Name] for ${Retirement.id} has been routed for Review    btnMessageOk
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Set Suite Variable    ${Retirement.id}
                Logout From VLMS Application
                Review Retirement    ${Retirement_data}
                Reviewed Retirement    ${Retirement_data}
                Approve Retirement    ${Retirement_data}
            ELSE IF  '${Retirement_data}[RouteFor]'=='Approval'
                Approve Retirement    ${Retirement_data}
            END
        ELSE
            Select Submit/Reset Button    Submit
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    ${label.id}    ${MEDIUM_WAIT}    ${label.id} is not visble after waiting for ${MEDIUM_WAIT}
            Verify Confirmation Popup    Retirement - ${Retirement_data}[Retirement Name] for ${Retirement.id} has been completed    btnMessageOk
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Set Suite Variable    ${Retirement.id}
        END
    END

Review Retirement
    [Documentation]    Thsis is used to review the task
    [Arguments]    ${Retirement_data}
    Login To VLMS    ${REVIEWER}    ${REVIEWER_PASSWORD}
    IF  '${Retirement_data}[RouteBack]'=='Review'
        Route Back to Creator Retirement    ${Retirement_data}    ${Retirement.id}    ${APPROVER}    ${APPROVER_PASSWORD}    Review
    END
    Navigate To Review Retirement    ${Retirement.id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Accept Button And Accept The Popup    Review Retirement has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.assign.authoring.peer_review_completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${REVIEWER}    ${REVIEWER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Retirement - ${Retirement_data}[Retirement Name] for ${Retirement.id} has been Reviewed    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Reviewed Retirement
    [Documentation]    This keyword is used after Review
    [Arguments]    ${Retirement_data}
    Login To VLMS    ${USER}    ${USER_PASSWORD}
    Navigate To Reviewed Retirement    ${Retirement.id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    select2-ddlWorkflowTransfer-container    Approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Retirement - ${Retirement_data}[Retirement Name] for ${Retirement.id} has been routed for Approval    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Approve Retirement
    [Documentation]    Thsis is used to review the task
    [Arguments]    ${Retirement_data}
    Login to Application    ${APPROVER}    ${APPROVER_PASSWORD}
    IF  '${Retirement_data}[RouteBack]'=='Approval'
        Route Back to Creator Retirement    ${Retirement_data}    ${Retirement.id}    ${APPROVER}    ${APPROVER_PASSWORD}    Approval
    END
    Navigate To Approve Retirement    ${Retirement.id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Accept Button And Accept The Popup    Approve Retirement has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF  '${Retirement_data}[ApprovalRejection]'=='Yes'
        Select Value For Radio Button    Approval    rdoApprovalNO
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Text In Mandatory Fields    Comments    ${Retirement_data}[Comments]
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign    ${APPROVER}    ${APPROVER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    Retirement - ${Retirement_data}[Retirement Name] for ${Retirement.id} has been rejected    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Logout From VLMS Application
        Login To VLMS    ${USER}    ${USER_PASSWORD}
        Navigate To Reviewed Retirement    ${Retirement.id}
        Select Value From Dropdown    ddlWorkflowTransfer    Approval
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Text In Mandatory Fields    Comments    ${Retirement_data}[Comments]
        Select Submit/Reset Button    ${Retirement_data}[Button]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    Retirement - ${Retirement_data}[Retirement Name] for ${Retirement.id} has been routed for Approval    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Logout From VLMS Application
        Login to Application    ${APPROVER}    ${APPROVER_PASSWORD}
        Navigate To Approve Retirement    ${Retirement.id}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Approval    rdoApprovalYes
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${APPROVER}    ${APPROVER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Retirement - ${Retirement_data}[Retirement Name] for ${Retirement.id} has been Approved    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Enter Description in Retirement
    [Documentation]    This keyword is used to enter execution actual result
    [Arguments]    ${actual_result}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${iframe.Retire.Intiate.Scope}    ${LONG_WAIT}
    Select Frame    ${iframe.Retire.Intiate.Scope}
    ${text}    Get Text    ${textbox.common.scope}
    IF    '${text}'!=''    Clear Element Text    ${textbox.common.scope}
    Press Keys    ${textbox.common.scope}    ${actual_result}
    Switch To Parent Frame
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Frame    ${iframe.Retire.Intiate.Description}
    ${text}    Get Text    ${textbox.common.scope}
    IF    '${text}'!=''    Clear Element Text    ${textbox.common.scope}
    Press Keys    ${textbox.common.scope}    ${actual_result}
    Switch To Parent Frame

Navigate To Review Retirement
    [Arguments]    ${Retire_id}
    [Documentation]    This keyword is used to navigate to the review Retirement page
    Navigate To Module Tab    System    Review    Retire     Select Retirement Request to Review
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${Retire_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Approve Retirement
    [Arguments]    ${Retire_id}
    [Documentation]    This keyword is used to navigate to the review Retirement page
    Navigate To Module Tab    System    Approve    Retire    Select Retirement Request to Approve
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${Retire_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Reviewed Retirement
    [Arguments]    ${Retire_id}
    [Documentation]    This keyword is used to navigate to the review Retirement page
    Navigate To Module Tab    System    Create    Retire    Select Retirement
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section with Enter Key    ${Retire_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Edit Retirement
    [Arguments]    ${Retire_id}
    [Documentation]    This keyword is used to navigate to the Edit Retirement page
    Navigate To Module Tab    System    Edit    Retire    Select Retirement Activity to Edit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${Retire_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Route Back to Creator Retirement
    [Arguments]    ${Retirement_data}    ${Retire_id}    ${login_user}    ${login_password}    ${routefor}    ${reason}=None
    [Documentation]    It is used to Verify Retirement for Review
    Navigate To Edit Retirement    ${Retire_id}
    Select Value For Radio Button    Route    rbtnYes
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    ${Retirement_data}[Comments]
    Select Submit/Reset Button    ${Retirement_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Retirement - ${Retirement_data}[Retirement Name] for ${Retirement.id} has been edited    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application
    Login To VLMS    ${USER}    ${USER_PASSWORD}
    Navigate To Reviewed Retirement    ${Retire_id}
    Select Value From Dropdown    ddlWorkflowTransfer    ${routefor}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    ${Retirement_data}[Comments]
    Select Submit/Reset Button    ${Retirement_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Retirement - ${Retirement_data}[Retirement Name] for ${Retirement.id} has been routed for ${routefor}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application
    Login to Application    ${login_user}    ${login_password}

Enter The Details To Create Epic
    [Arguments]    ${epic_data}    ${User}    ${USER_PASSWORD}
    [Documentation]    This is to enter the details to create the department
    Wait Until Element Is Visible    txtSearchEntity_B-1    ${SHORT_WAIT}
    Select Value From Table Dropdown    ${epic_data}[Entity]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    txtepic    ${SHORT_WAIT}
    Enter Text In Mandatory Fields    epic    ${epic_data}[EpicName]
    Select Submit/Reset Button    ${epic_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${User}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${epic_data}[EpicName] Epic has been created    ${epic_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter The Details To Create Defect
    [Arguments]    ${defect_data}    ${User}    ${USER_PASSWORD}
    [Documentation]    This is to enter the details to create the defect
    Click Button In VLMS    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    DefectCategory_txtMasterName    ${SHORT_WAIT}
    Input Text    ${textbox.system.defect.DefectSeverity.MasterName}    ${defect_data}[MasterName]
    Input Text    ${textbox.system.defect.DefectSeverity.Description}    ${defect_data}[Description]
    Click Button In VLMS    ${defect_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${User}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${defect_data}[MasterName] Epic has been created    ${defect_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details in External Process Map Form
    [Arguments]    ${dict_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create External Process Map Form
    Click Element In VLMS    ${button_create}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Framework and Project Form creation with Textbox Control   ${dict_data}   ${user_name}    ${password}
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
    Select Value From Dropdown    ddlRows    ${dict_data}[Row]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlColumns    ${dict_data}[Column]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Create Controls
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Drag And Drop Field Types To Form Field Details Grid_Prerequisite   ${dict_data}[FieldType]    ${Cell index ipm}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Add Settings To Form Fields for prerequiste    ${dict_data}    ${Cell index ipm}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.system.create.form.control_creation.save}    ${MEDIUM_WAIT}    save button is not visible after waiting ${MEDIUM_WAIT} seconds 
    Click Element In VLMS    ${button.system.create.form.control_creation.save} 
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    ${dict_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${dict_data}[FormName] Form has been created    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details in Decision Tree
    [Arguments]    ${decision_tree_data}    ${username}    ${password}
    [Documentation]    This Keyword is used to Create External Process Map Form
    Enter Name And Prefix Decision Tree Page    ${decision_tree_data}
    Select Decision Tree For Details    ${decision_tree_data}
    Enter Section Details Of Decision Tree    ${decision_tree_data}
    Navigate To Page Title Tab    Define Action
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Details In Define Action Tab For Decision Tree    ${decision_tree_data}[Questions]    ${decision_tree_data}[Answers]    ${decision_tree_data}[DecisionRequired]    ${decision_tree_data}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${decision_tree_data}[DecisionTreeName] decision tree has been created    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Create Entity for Design Manager
    # robocop: disable=too-many-calls-in-keyword
    [Arguments]    ${entity_data}    ${user_name}    ${password}
    [Documentation]    This Keyword will create entity
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Create Entity
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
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
    IF    'EntityName' in ${entity_data}    Enter Text In Mandatory Fields    EntityName    ${entity_data}[EntityName]
    Select Value From Dropdown    select2-ddlEntityType-container    ${entity_data}[EntityType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EntityNo' in ${entity_data}    Enter Text In Mandatory Fields    EntityNO    ${entity_data}[EntityNo]
    IF    'AssessmentPlanTemplate' in ${entity_data}    Select Value From Dropdown    select2-ddlValidationTemplate-container    ${entity_data}[AssessmentPlanTemplate]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Description' in ${entity_data}    Enter Comments/Description    txtDescription    ${entity_data}[Description]
    IF    'SystemOwner' in ${entity_data}    Select Dropdown Value With Partial Text    select2-ddlSysOwner-container    ${USER}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'BusinessOwner' in ${entity_data}    Enter Comments/Description    txtBusinessOwner    ${USER}
    IF    'IntendedUse' in ${entity_data}    Select Value From Dropdown    ddlIntendedUse_I    ${entity_data}[IntendedUse]
    IF    'EntityVersionNumerUpdation' in ${entity_data}    Entity Version Number Updation
    IF    'VersionName' in ${entity_data}    Click Element In VLMS    ${textbox.createentity.versionname}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AssessmentName' in ${entity_data}    Enter Comments/Description    txtValAssName    ${entity_data}[AssessmentName]
    IF    'Assignment' in ${entity_data}    Choose Assignee Type    ${entity_data}[Assignment]    ${entity_data}[AssignTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Design' in ${entity_data}    Select Value For Radio Button   rbtDesignManagerNo    ${entity_data}[Design]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'StatusAlertGroup' in ${entity_data}    Swipe Values Between Groups    ${entity_data}[StatusAlertGroup]    lstAvailbleGroup    lstAssinGroup    btnAddGroup
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectedGroup' in ${entity_data}    Swipe Values Between Groups    ${entity_data}[SelectedGroup]    lstAssinGroup    lstAvailbleGroup
    ${DM_ENTITY}    Set Variable    ${entity_data}[EntityName]
    ${ENTITY}    Set Variable    ${entity_data}[EntityName]
    Set Test Variable    ${DM_ENTITY}
    Set Suite Variable    ${DM_ENTITY}
    Set Suite Variable    ${ENTITY}
    IF    'VersionNo' in ${entity_data}
    ${VERSION}    Set Variable    ${entity_data}[VersionNo]
    Set Test Variable    ${VERSION}
    Set Suite Variable    ${VERSION}
    END
    ${ENTITY_NO}    Set Variable    ${entity_data}[EntityNo]
    Set Test Variable    ${ENTITY_NO}
    Set Suite Variable    ${ENTITY_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Button' in ${entity_data}    Select Submit/Reset Button    ${entity_data}[Button]
    Handle Electronic Sign    ${user_name}    ${password}    Submit
     
Create Entity for Project
    # robocop: disable=too-many-calls-in-keyword
    [Arguments]    ${entity_data}    ${user_name}    ${password}
    [Documentation]    This Keyword will create entity
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Create Entity
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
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
    IF    'EntityName' in ${entity_data}    Enter Text In Mandatory Fields    EntityName    ${entity_data}[EntityName]
    Select Value From Dropdown    select2-ddlEntityType-container    ${entity_data}[EntityType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EntityNo' in ${entity_data}    Enter Text In Mandatory Fields    EntityNO    ${entity_data}[EntityNo]
    IF    'AssessmentPlanTemplate' in ${entity_data}    Select Value From Dropdown    select2-ddlValidationTemplate-container    ${entity_data}[AssessmentPlanTemplate]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Description' in ${entity_data}    Enter Comments/Description    txtDescription    ${entity_data}[Description]
    IF    'SystemOwner' in ${entity_data}    Select Dropdown Value With Partial Text    select2-ddlSysOwner-container    ${user_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'BusinessOwner' in ${entity_data}    Enter Comments/Description    txtBusinessOwner    ${user_name}
    IF    'IntendedUse' in ${entity_data}    Select Value From Dropdown    ddlIntendedUse_I    ${entity_data}[IntendedUse]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AssessmentName' in ${entity_data}    Enter Comments/Description    txtValAssName    ${entity_data}[AssessmentName]
    IF    'Assignment' in ${entity_data}    Choose Assignee Type    ${entity_data}[Assignment]    ${entity_data}[AssignTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Design' in ${entity_data}    Select Value For Radio Button   rbtDesignManagerNo    ${entity_data}[Design]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'StatusAlertGroup' in ${entity_data}    Swipe Values Between Groups    ${entity_data}[StatusAlertGroup]    lstAvailbleGroup    lstAssinGroup    btnAddGroup
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectedGroup' in ${entity_data}    Swipe Values Between Groups    ${entity_data}[SelectedGroup]    lstAssinGroup    lstAvailbleGroup
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Button' in ${entity_data}    Select Submit/Reset Button    ${entity_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Set Suite Variable    ${ENTITY_NAME}    ${entity_data}[EntityName]
    ${ENTITY_NO}    Set Variable    ${entity_data}[EntityNo]
    Set Suite Variable    ${ENTITY_NO}

Generate Test Execution Report_1
    [Documentation]    Generate Automation Execution Report In HTML Format
    ${output_xml_path}    Set Variable    ${EXECDIR}\\output.xml
    Read Html Xml And Write Html    ${BASE_URL}    ${output_xml_path}    ${EXECDIR}\\VLMS_Test_Execution_Report    Local

Create Entity Version
    [Arguments]    ${entity_data}    ${user_name}    ${password}    ${entity}=NA
    [Documentation]    This keyword is used to create entity version
    Set Selenium Implicit Wait    ${SHORT_WAIT}
    IF    'Category' in ${entity_data}    Select Value From Dropdown    ddlCategory    ${entity_data}[Category]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SubCategory' in ${entity_data}    Select Value From Dropdown    ddlSubCategory1    ${entity_data}[SubCategory]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${entity}' == 'NA'
        Select Value From Dropdown with Last Value    ddlEntityForEntityVersion
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Select Value From Dropdown    ddlEntityForEntityVersion    ${entity}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown with Last Value    ddlVersionFormat
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Description' in ${entity_data}    Enter Text In Mandatory Fields    Description    ${entity_data}[Description]
    IF    'SystemOwner' in ${entity_data}    Select Dropdown Value With Partial Text    ddlSysOwner    ${USER}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'BusinessOwner' in ${entity_data}    Enter Text In Mandatory Fields    BusinessOwner    ${USER}
    IF    'TypeOfVersion' in ${entity_data}    Select Value From Dropdown with Last Value    ddlTypeOfVersion
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'VersionName' in ${entity_data}    Enter Text In Mandatory Fields    VersionName    ${entity_data}[VersionName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.system.entity.version_number}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        ${version}    Get Element Attribute    ${label.system.entity.version_number}    value
        ${ENTITY_VERSION}    Set Variable    ${version}
        Set Suite Variable    ${ENTITY_VERSION}
    END
    IF    'Button' in ${entity_data}    Click Button In VLMS    ${entity_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MESSAGE}    Set Variable    ${entity} Entity version has been updated
    # Append Results Of Test Step    Pass    Entity version is updated
    RETURN    ${EXPECTED_SUCCESS_MESSAGE}

Enter Details To Create Bind New Entity
    [Arguments]    ${bindtask_data}    ${documnt_no}    ${entity}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to enter details in create bind task
    IF    'TaskType' in ${bindtask_data}    Select Value For Radio Button    TaskType    ${bindtask_data}[TaskType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Bind' in ${bindtask_data}    Select Value From Dropdown    AssociateType    ${bindtask_data}[Bind]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'BindTaskName' in ${bindtask_data}    Enter Text In Mandatory Fields    AssociateEntityName    ${bindtask_data}[BindTaskName]
    Select Document Using Filter For Bind New Entity    ${documnt_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Table Dropdown    ${bindtask_data}[Entity/EntityType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.create.bind_task.header_id}    ${MEDIUM_WAIT}    Bind task header is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${bind_task_id}    Get Text    ${label.create.bind_task.header_id}
    ${BIND_TASK_NO}    Remove String    ${bind_task_id}    <    >
    Set Test Variable    ${BIND_TASK_NO}
    IF    'ApprovalRequired' in ${bindtask_data}    Select Value For Radio Button    Approval    ${bindtask_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${bindtask_data}    Select Value From Dropdown    WorkFlow    ${bindtask_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteTaskFor' in ${bindtask_data}    Select Value From Dropdown    WorkflowTransfer    ${bindtask_data}[RouteTaskFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${bindtask_data}    Enter Text In Mandatory Fields    Comments    ${bindtask_data}[Comments]
    IF    'Button' in ${bindtask_data}    Select Submit/Reset Button    ${bindtask_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'eSign' in ${bindtask_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${bindtask_data}[RouteTaskFor]' == 'Approval'
        ${EXPECTED_MESSAGE}    Set Variable    Bind Task - ${bindtask_data}[BindTaskName] for ${BIND_TASK_NO} has been routed for Approval
    ELSE
        ${EXPECTED_MESSAGE}    Set Variable    Bind Task - ${bindtask_data}[BindTaskName] for ${BIND_TASK_NO} has been routed for Review
    END
    RETURN    ${EXPECTED_MESSAGE}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${bindtask_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Bind Task Review Page
    [Arguments]    ${task_id}
    [Documentation]    This keyword is used to navigate to the Select Bind Task to Review page.
    Navigate To Module Tab    System    Review    Bind Task    Select Bind Task to Review    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${task_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Accept And Transfer The Bind Task
    [Arguments]    ${bindtask_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to enter details in create bind task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.system.bindtask.review.page}    ${MEDIUM_WAIT}    Review Bind Task is not visible after waiting ${MEDIUM_WAIT} seconds
    ${button.common.newbtn_name}    Update Dynamic Value    ${button.common.btn_name}    Accept
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.common.newbtn_name}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        Click Button In VLMS    Accept
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup   Review Bind Task has been accepted    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Select Value For Radio Button    rbtntransfer    rbtnTransferYes
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlTransferto    ${TRANSFER_USER}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    IF    '${status}' == 'False'    Javascript Click    ${button.newsubmit/reset}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Task has been Transferred
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${bindtask_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Accept Transferred Bind Task
    [Arguments]    ${bindtask_data}    ${task_id}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to enter details in create bind task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.system.bindtask.review.page}    ${MEDIUM_WAIT}    Review Bind Task is not visible after waiting ${MEDIUM_WAIT} seconds
    Select Value For Radio Button    rbtnSelfTransfer    ${bindtask_data}[AcceptTransferredTask]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    IF    '${status}' == 'False'    Javascript Click    ${button.newsubmit/reset}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    ${bindtask_data}[BindTaskName] Bind Task ${task_id} Review Transferred task has been accepted
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${bindtask_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Review Bind Task
    [Arguments]    ${bindtask_data}    ${task_id}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to enter details in create bind task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.system.bindtask.review.page}    ${MEDIUM_WAIT}    Review Bind Task is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.assign.authoring.peer_review_completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    IF    '${status}' == 'False'    Javascript Click    ${button.newsubmit/reset}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    ${bindtask_data}[BindTaskName] Bind Task ${task_id} has been Reviewed
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${bindtask_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Bind Task Page
    [Arguments]    ${task_id}
    [Documentation]    This Keyword is used to Navigate To Create Bind Task Page
    Navigate To Module Tab    System    Bind    Bind Task    Select Bind Task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${task_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Route Bind Task For Approval
    [Arguments]    ${bindtask_data}    ${task_id}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to enter details in create bind task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.system.reviewed.bindtask.create.page}    ${MEDIUM_WAIT}    Reviewed Bind Task is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    WorkflowTransfer    Approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    ${bindtask_data}[Comments]
    Select Submit/Reset Button    ${bindtask_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Bind Task - ${bindtask_data}[BindTaskName] for ${task_id} has been routed for Approval
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${bindtask_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Edit Bind Task Page
    [Arguments]    ${task_id}
    [Documentation]    This keyword is used to navigate to the Select Bind Task to edit page.
    Navigate To Module Tab    System    Edit    Bind Task    Select Bind Task to Edit    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${task_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Route Back Bind Task To Creator
    [Arguments]    ${bindtask_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to enter details in create bind task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.system.bindtask.edit.page}    ${MEDIUM_WAIT}    Edit Bind Task is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Route    ${bindtask_data}[RouteBackToCreator]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    ${bindtask_data}[Comments]
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    IF    '${status}' == 'False'    Javascript Click    ${button.newsubmit/reset}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Bind Task - ${bindtask_data}[BindTaskName] has been Route back to Creator
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${bindtask_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Bind Task Approve Page
    [Arguments]    ${task_id}
    [Documentation]    This keyword is used to navigate to the Select Bind Task to Approve page.
    Navigate To Module Tab    System    Approve    Bind Task    Select Bind Task to Approve    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${task_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Reject Approval Bind Task
    [Arguments]    ${bindtask_data}    ${task_id}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to enter details in create bind task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.system.bindtask.approve.page}    ${MEDIUM_WAIT}    Approve Bind Task is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.common.newbtn_name}    Update Dynamic Value    ${button.common.btn_name}    Accept
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.common.newbtn_name}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        Click Button In VLMS    Accept
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup   Approve Bind Task has been accepted    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Select Value For Radio Button    ApproveReq    rbtnApproveNo
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    ${bindtask_data}[Comments]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
   ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    IF    '${status}' == 'False'    Javascript Click    ${button.newsubmit/reset}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    ${bindtask_data}[BindTaskName] Bind Task ${task_id} has been rejected
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${bindtask_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Approve Rejected Bind Task
    [Arguments]    ${bindtask_data}    ${task_id}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to enter details in create bind task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.system.bindtask.approve.page}    ${MEDIUM_WAIT}    Approve Bind Task is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.common.newbtn_name}    Update Dynamic Value    ${button.common.btn_name}    Accept
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.common.newbtn_name}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        Click Button In VLMS    Accept
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup   Approve Bind Task has been accepted    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Select Value For Radio Button    ApproveReq    rbtnApproveYes
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    ${bindtask_data}[Comments]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    IF    '${status}' == 'False'    Javascript Click    ${button.newsubmit/reset}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    ${bindtask_data}[BindTaskName] Bind Task ${task_id} has been approved
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${bindtask_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details To Bind Assessment
    [Arguments]    ${bindtask_data}    ${documnt_no}    ${entity}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to enter details in create bind task
    IF    'TaskType' in ${bindtask_data}    Select Value For Radio Button    TaskType    ${bindtask_data}[TaskType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Bind' in ${bindtask_data}    Select Value From Dropdown    AssociateType    ${bindtask_data}[Bind]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'BindTaskName' in ${bindtask_data}    Enter Text In Mandatory Fields    AssociateEntityName    ${bindtask_data}[BindTaskName]
    Select Value From Dropdown    ddlRevisedValAssessment    ${documnt_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity/Entity Type Using Filter    ${entity}    ASPxGridLookup1_B-1    ASPxGridLookup1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.create.bind_task.header_id}    ${MEDIUM_WAIT}    Bind task header is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${bind_task_id}    Get Text    ${label.create.bind_task.header_id}
    ${BIND_TASK_NO}    Remove String    ${bind_task_id}    <    >
    Set Test Variable    ${BIND_TASK_NO}
    IF    'ApprovalRequired' in ${bindtask_data}    Select Value For Radio Button    Approval    ${bindtask_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${bindtask_data}    Select Value From Dropdown    WorkFlow    ${bindtask_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteTaskFor' in ${bindtask_data}
        Select Value From Dropdown    WorkflowTransfer    ${bindtask_data}[RouteTaskFor]
    END
    IF    'Comments' in ${bindtask_data}    Enter Text In Mandatory Fields    Comment    ${bindtask_data}[Comments]
    IF    'Button' in ${bindtask_data}    Select Submit/Reset Button    ${bindtask_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'eSign' in ${bindtask_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteTaskFor' in ${bindtask_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${bindtask_data}[RouteTaskFor]' == 'Approval'
            ${EXPECTED_MESSAGE}    Set Variable    Bind Task - ${bindtask_data}[BindTaskName] for ${BIND_TASK_NO} has been routed for Approval
        ELSE IF    '${bindtask_data}[RouteTaskFor]' == 'Review'
            ${EXPECTED_MESSAGE}    Set Variable    Bind Task - ${bindtask_data}[BindTaskName] for ${BIND_TASK_NO} has been routed for Review
        END
    ELSE
        ${EXPECTED_MESSAGE}    Set Variable    Bind Task - ${bindtask_data}[BindTaskName] for ${BIND_TASK_NO} has been created
    END
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${bindtask_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Historical Document Form Creation With Textbox Control
    [Arguments]    ${dict_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Historical Document Form
    Click Element In VLMS    ${button_create}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.system.create.form.form_type}    ${MEDIUM_WAIT}    Form type is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${textbox.system.create.form.form_type}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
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
    IF    'Button' in ${dict_data}    Select Submit/Reset Button    ${dict_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${dict_data}[FormName] Form has been created    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details Update Deliverables Assessment Decision Tree
    [Arguments]    ${decision_tree_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Update Deliverables Assessment Decision Tree
    Enter Name And Prefix Decision Tree Page    ${decision_tree_data}
    Select Decision Tree For Details    ${decision_tree_data}
    Enter Section Details Of Decision Tree    ${decision_tree_data}
    Navigate To Page Title Tab    Define Action
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Details In Define Action Tab For Decision Tree    ${decision_tree_data}[Questions]    ${decision_tree_data}[Answers]    ${decision_tree_data}[DecisionRequired]    ${decision_tree_data}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${decision_tree_data}[DecisionTreeName] decision tree has been created    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details Schedule Assessment Decision Tree
    [Arguments]    ${decision_tree_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Schedule Assessment Decision Tree
    Enter Name And Prefix Decision Tree Page    ${decision_tree_data}
    Select Decision Tree For Details    ${decision_tree_data}
    Enter Section Details Of Decision Tree    ${decision_tree_data}
    Navigate To Page Title Tab    Define Action
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Details In Define Action Tab For Decision Tree    ${decision_tree_data}[Questions]    ${decision_tree_data}[Answers]    ${decision_tree_data}[DecisionRequired]    ${decision_tree_data}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${decision_tree_data}[DecisionTreeName] decision tree has been created    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details in Create Intended Use
    [Arguments]    ${intended_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Enter Details in Create Intended Use
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    IntendUseName    ${intended_data}[IntendUseName]
    Enter Text In Mandatory Fields    Description    ${intended_data}[Description]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${intended_data}[IntendUseName] Intended Use has been created    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Bind Intended Use With Entity
    [Arguments]    ${intended_data}    ${intendeduse}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Enter Details in Bind Intended Use With Entity
    click Tree Details    ${intended_data}[Category]    ${intended_data}[SubCategory]    ${intended_data}[Entity]
    Click Button In VLMS    Save
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${updated.checkbox.system.bind.intendeduse.select}    Update Dynamic Value    ${checkbox.system.bind.intendeduse.select}    ${intendeduse}
    Wait Until Element Is Visible    ${updated.checkbox.system.bind.intendeduse.select}
    Click Element In VLMS    ${updated.checkbox.system.bind.intendeduse.select}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Intended use has been bound    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details in Create Reference Folder
    [Arguments]    ${reference_data}    ${parentfolder}=None
    [Documentation]    This Keyword is used to Enter Details in Create Parent Reference Folder
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${reference_data}[FolderType]' == 'Parent'
        Input Text    ${textbox.system.create.referencefolder.name}    ${reference_data}[ParntFolderName]
        Click Element In VLMS    ${button.system.create.referencefolder.name}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    ${reference_data}[ParntFolderName] Folder has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE IF    '${reference_data}[FolderType]' == 'Child'
        Input Text    ${textbox.system.create.referencefolder.name}    ${reference_data}[ChildFolderName]
        ${update.label.system.create.referencefolder.parentreference}    Update Dynamic Value    ${label.system.create.referencefolder.parentreference}    ${parentfolder}
        Scroll Element Into View    ${update.label.system.create.referencefolder.parentreference}
        Click Element In VLMS    ${update.label.system.create.referencefolder.parentreference}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Scroll Element Into View    ${button.system.create.referencefolder.child}
        Click Element In VLMS    ${button.system.create.referencefolder.child}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    ${reference_data}[ChildFolderName] Folder has been created    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Enter Details In Create References
    [Arguments]    ${reference_data}    ${parentfolder}    ${username}    ${password}
    [Documentation]    This Keyword is used to Enter Details in Create References
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${update.Assesment.validation.plan.Entity.selection.tree}    Update Dynamic Value    ${Assesment.validation.plan.Entity.selection.tree}    ${parentfolder}
    Click Element In VLMS    ${update.Assesment.validation.plan.Entity.selection.tree}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    WebSplitter1$RefType    ${reference_data}[SelectReference]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${update.textbox.risk.create.riskmodel.factorlevelname}    Update Dynamic Value    ${textbox.risk.create.riskmodel.factorlevelname}    WebSplitter1_txtReferenceTitle
    Input Text    ${update.textbox.risk.create.riskmodel.factorlevelname}    ${reference_data}[Title]
    Input Text    ${textbox.risk.create.riskmodel.description}    Description
    Wait Until Time    1
    Upload External Document And Verify Success Message    ${reference_data}[FileName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Upload
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Reference has been Mapped Successfully    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Bind Reference With Framework
    [Arguments]    ${reference_data}    ${parentfolder}    ${reference}    ${username}    ${password}
    [Documentation]    This Keyword is used to Enter Details in Bind Reference With Framework
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${update.label.system.bindreference.tab}    Update Dynamic Value    ${label.system.bindreference.tab}    Framework
    Click Element In VLMS    ${update.label.system.bindreference.tab}
    Wait Until Time    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Frame    ${iframe.system.bind.reference}
    Click Element In VLMS    ${checkbox.system.bind.reference.firstvalue}
    Wait Until Time    2
    Select Value From Dropdown    ddlReferenceSource    Reference
    Wait Until Time    2
    ${update.label.system.create.referencefolder.parentreference}    Update Dynamic Value    ${label.system.bind.reference.parentfolder}    ${parentfolder}
    Wait Until Element Is Visible    ${update.label.system.create.referencefolder.parentreference}    ${MEDIUM_WAIT}
    Scroll To Element    ${update.label.system.create.referencefolder.parentreference}
    Click Element In VLMS    ${update.label.system.create.referencefolder.parentreference}
    Wait Until Time    2
    ${update.checkbox.system.bind.reference.selectreference}    Update Dynamic Value    ${checkbox.system.bind.reference.selectreference}    ${reference}
    Wait Until Element Is Visible    ${update.checkbox.system.bind.reference.selectreference}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${update.checkbox.system.bind.reference.selectreference}
    Wait Until Time    2
    Wait Until Element Is Visible    ${button.system.bind.reference.submit}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.system.bind.reference.submit}
    Wait Until Time    2
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Time    2
    Verify Confirmation Popup    Links/Files are associated Successfully    btnMessageOk
    Wait Until Time    2
    Unselect Frame

Bind Reference With Project
    [Arguments]    ${reference_data}    ${parentfolder}    ${reference}    ${username}    ${password}
    [Documentation]    This Keyword is used to Enter Details in Bind Reference With Project
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${update.label.system.bindreference.tab}    Update Dynamic Value    ${label.system.bindreference.tab}    Project
    Click Element In VLMS    ${update.label.system.bindreference.tab}
    Wait Until Time    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Frame    ${iframe.system.bind.reference}
    Click Element In VLMS    ${checkbox.system.bind.reference.firstvalue}
    Wait Until Time    2
    Select Value From Dropdown    ddlReferenceSource    Reference
    Wait Until Time    2
    ${update.label.system.create.referencefolder.parentreference}    Update Dynamic Value    ${label.system.bind.reference.parentfolder}    ${parentfolder}
    Wait Until Element Is Visible    ${update.label.system.create.referencefolder.parentreference}    ${MEDIUM_WAIT}
    Scroll To Element    ${update.label.system.create.referencefolder.parentreference}
    Click Element In VLMS    ${update.label.system.create.referencefolder.parentreference}
    Wait Until Time    2
    ${update.checkbox.system.bind.reference.selectreference}    Update Dynamic Value    ${checkbox.system.bind.reference.selectreference}    ${reference}
    Wait Until Element Is Visible    ${update.checkbox.system.bind.reference.selectreference}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${update.checkbox.system.bind.reference.selectreference}
    Wait Until Time    2
    Wait Until Element Is Visible    ${button.system.bind.reference.submit}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.system.bind.reference.submit}
    Wait Until Time    2
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Time    2
    Verify Confirmation Popup    Links/Files are associated Successfully    btnMessageOk
    Wait Until Time    2
    Unselect Frame

Bind Reference With Category
    [Arguments]    ${reference_data}    ${parentfolder}    ${reference}    ${username}    ${password}
    [Documentation]    This Keyword is used to Enter Details in Bind Reference With Category
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${update.label.system.bindreference.tab}    Update Dynamic Value    ${label.system.bindreference.tab}    Category
    Click Element In VLMS    ${update.label.system.bindreference.tab}
    Wait Until Time    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Frame    ${iframe.system.bind.reference}
    Click Element In VLMS    ${checkbox.system.bind.reference.firstvalue}
    Wait Until Time    2
    Select Value From Dropdown    ddlReferenceSource    Reference
    Wait Until Time    2
    ${update.label.system.create.referencefolder.parentreference}    Update Dynamic Value    ${label.system.bind.reference.parentfolder}    ${parentfolder}
    Wait Until Element Is Visible    ${update.label.system.create.referencefolder.parentreference}    ${MEDIUM_WAIT}
    Scroll To Element    ${update.label.system.create.referencefolder.parentreference}
    Click Element In VLMS    ${update.label.system.create.referencefolder.parentreference}
    Wait Until Time    2
    ${update.checkbox.system.bind.reference.selectreference}    Update Dynamic Value    ${checkbox.system.bind.reference.selectreference}    ${reference}
    Wait Until Element Is Visible    ${update.checkbox.system.bind.reference.selectreference}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${update.checkbox.system.bind.reference.selectreference}
    Wait Until Time    2
    Wait Until Element Is Visible    ${button.system.bind.reference.submit}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.system.bind.reference.submit}
    Wait Until Time    2
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Time    2
    Verify Confirmation Popup    Links/Files are associated Successfully    btnMessageOk
    Wait Until Time    2
    Unselect Frame

Bind Reference With Sub Category
    [Arguments]    ${reference_data}    ${parentfolder}    ${reference}    ${username}    ${password}
    [Documentation]    This Keyword is used to Enter Details in Bind Reference With Sub Category
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${update.label.system.bindreference.tab}    Update Dynamic Value    ${label.system.bindreference.tab}    Sub Category
    Click Element In VLMS    ${update.label.system.bindreference.tab}
    Wait Until Time    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Frame    ${iframe.system.bind.reference}
    ${update.icon.system.bind.reference.category.expand}    Update Dynamic Value    ${icon.system.bind.reference.category.expand}    ${reference_data}[Category]
    Wait Until Element Is Visible    ${update.icon.system.bind.reference.category.expand}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${update.icon.system.bind.reference.category.expand}
    Wait Until Time    2
    ${update.checkbox.create.tempate.section.validtion}    Update Dynamic Value    ${checkbox.create.tempate.section.validtion}    ${reference_data}[SubCategory]
    Wait Until Element Is Visible    ${update.checkbox.create.tempate.section.validtion}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${update.checkbox.create.tempate.section.validtion}
    Wait Until Time    2
    Select Value From Dropdown    ddlReferenceSource    Reference
    Wait Until Time    2
    ${update.label.system.create.referencefolder.parentreference}    Update Dynamic Value    ${label.system.bind.reference.parentfolder}    ${parentfolder}
    Wait Until Element Is Visible    ${update.label.system.create.referencefolder.parentreference}    ${MEDIUM_WAIT}
    Scroll To Element    ${update.label.system.create.referencefolder.parentreference}
    Click Element In VLMS    ${update.label.system.create.referencefolder.parentreference}
    Wait Until Time    2
    ${update.checkbox.system.bind.reference.selectreference}    Update Dynamic Value    ${checkbox.system.bind.reference.selectreference}    ${reference}
    Wait Until Element Is Visible    ${update.checkbox.system.bind.reference.selectreference}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${update.checkbox.system.bind.reference.selectreference}
    Wait Until Time    2
    Wait Until Element Is Visible    ${button.system.bind.reference.submit}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.system.bind.reference.submit}
    Wait Until Time    2
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Time    2
    Verify Confirmation Popup    Links/Files are associated Successfully    btnMessageOk
    Wait Until Time    2
    Unselect Frame

Bind Reference With Entity
    [Arguments]    ${reference_data}    ${parentfolder}    ${reference}    ${username}    ${password}
    [Documentation]    This Keyword is used to Enter Details in Bind Reference With Entity
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${update.label.system.bindreference.tab}    Update Dynamic Value    ${label.system.bindreference.tab}    Entity
    Click Element In VLMS    ${update.label.system.bindreference.tab}
    Wait Until Time    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Frame    ${iframe.system.bind.reference}
    Click Tree Details In Bind Reference    ${reference_data}[Category]    ${reference_data}[SubCategory]    ${reference_data}[Entity]
    Wait Until Time    2
    Select Value From Dropdown    ddlReferenceSource    Reference
    Wait Until Time    2
    ${update.label.system.create.referencefolder.parentreference}    Update Dynamic Value    ${label.system.bind.reference.parentfolder}    ${parentfolder}
    Wait Until Element Is Visible    ${update.label.system.create.referencefolder.parentreference}    ${MEDIUM_WAIT}
    Scroll To Element    ${update.label.system.create.referencefolder.parentreference}
    Click Element In VLMS    ${update.label.system.create.referencefolder.parentreference}
    Wait Until Time    2
    ${update.checkbox.system.bind.reference.selectreference}    Update Dynamic Value    ${checkbox.system.bind.reference.selectreference}    ${reference}
    Wait Until Element Is Visible    ${update.checkbox.system.bind.reference.selectreference}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${update.checkbox.system.bind.reference.selectreference}
    Wait Until Time    2
    Wait Until Element Is Visible    ${button.system.bind.reference.submit}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.system.bind.reference.submit}
    Wait Until Time    2
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Time    2
    Verify Confirmation Popup    Links/Files are associated Successfully    btnMessageOk
    Wait Until Time    2
    Unselect Frame

Bind Reference With Validation Standard
    [Arguments]    ${reference_data}    ${parentfolder}    ${reference}    ${username}    ${password}
    [Documentation]    This Keyword is used to Enter Details in Bind Reference With Validation Standard
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${update.label.system.bindreference.tab}    Update Dynamic Value    ${label.system.bindreference.tab}    Validation Standard
    Click Element In VLMS    ${update.label.system.bindreference.tab}
    Wait Until Time    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Frame    ${iframe.system.bind.reference}
    Click Element In VLMS    ${checkbox.system.bind.reference.firstvalue}
    Wait Until Time    2
    Select Value From Dropdown    ddlReferenceSource    Reference
    Wait Until Time    2
    ${update.label.system.create.referencefolder.parentreference}    Update Dynamic Value    ${label.system.bind.reference.parentfolder}    ${parentfolder}
    Wait Until Element Is Visible    ${update.label.system.create.referencefolder.parentreference}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${update.label.system.create.referencefolder.parentreference}
    ${update.checkbox.system.bind.reference.selectreference}    Update Dynamic Value    ${checkbox.system.bind.reference.selectreference}    ${reference}
    Wait Until Element Is Visible    ${update.checkbox.system.bind.reference.selectreference}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${update.checkbox.system.bind.reference.selectreference}
    Wait Until Time    2
    Wait Until Element Is Visible    ${button.system.bind.reference.submit}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.system.bind.reference.submit}
    Wait Until Time    2
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Time    2
    Verify Confirmation Popup    Links/Files are associated Successfully    btnMessageOk
    Wait Until Time    2
    Unselect Frame

Click Tree Details In Bind Reference
    [Documentation]    This keyword is used to replace the text
    [Arguments]    ${tree.value}    ${Subtree.value}    ${checkboxtree.value}
    ${Replace Text.tree}    Update Dynamic Value    ${tree.click.bind.reference}    ${tree.value}
    Wait Until Element Is Visible    ${Replace Text.tree}    ${MEDIUM_WAIT}    ${tree.value} is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${Replace Text.tree}
    Wait Until Time    2
    ${Replace Text.Subtree}    Update Dynamic Value    ${subtree.click.bind.reference}    ${Subtree.value}
    Wait Until Element Is Visible    ${Replace Text.Subtree}    ${MEDIUM_WAIT}    ${Subtree.click} is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${Replace Text.Subtree}
    Wait Until Time    2
    ${Replace Text.checkbox}    Update Dynamic Value    ${checkboxtree.bind.reference.click}    ${checkboxtree.value}
    Wait Until Element Is Visible    ${Replace Text.checkbox}    ${MEDIUM_WAIT}    ${checkboxtree.click} is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${Replace Text.checkbox}
    Wait Until Time    2

Create Effort Estimation For Executable
    [Documentation]    This keyword is used to Create Effort Estimation For Executable
    [Arguments]    ${username}    ${password}
    Select Value From Dropdown    ddlDocumentType    Executable
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    DevAuthor    16
    Enter Text In Mandatory Fields    DevReview    16
    Enter Text In Mandatory Fields    DevApprove    16
    Enter Text In Mandatory Fields    ExeAuthor    17
    Enter Text In Mandatory Fields    ExeReview    17
    Enter Text In Mandatory Fields    ExeApprove    18
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    IF    '${status}' == 'False'
        ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Update
        Click Element In VLMS    ${button.newsubmit/reset}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${status}' == 'True'
        Verify Confirmation Popup    Effort Estimation has been registered    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Verify Confirmation Popup    Effort Estimation has been edited    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Create Effort Estimation For Non-Executable
    [Documentation]    This keyword is used to Create Effort Estimation For Non-Executable
    [Arguments]    ${username}    ${password}
    Select Value From Dropdown    ddlDocumentType    Non-Executable
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    DevAuthor    33
    Enter Text In Mandatory Fields    DevReview    33
    Enter Text In Mandatory Fields    DevApprove    34
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${status}' == 'False'
        ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Update
        Click Element In VLMS    ${button.newsubmit/reset}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${status}' == 'True'
        Verify Confirmation Popup    Effort Estimation has been registered    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Verify Confirmation Popup    Effort Estimation has been edited    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Create Effort Estimation For Report
    [Documentation]    This keyword is used to Create Effort Estimation For Report
    [Arguments]    ${username}    ${password}
    Select Value From Dropdown    ddlDocumentType    Report
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    DevAuthor    33
    Enter Text In Mandatory Fields    DevReview    33
    Enter Text In Mandatory Fields    DevApprove    34
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${status}' == 'False'
        ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Update
        Click Element In VLMS    ${button.newsubmit/reset}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${status}' == 'True'
        Verify Confirmation Popup    Effort Estimation has been registered    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Verify Confirmation Popup    Effort Estimation has been edited    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Create Effort Estimation For Requirements
    [Documentation]    This keyword is used to Create Effort Estimation For Requirements
    [Arguments]    ${username}    ${password}
    Select Value From Dropdown    ddlDocumentType    Requirements
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    DevAuthor    33
    Enter Text In Mandatory Fields    DevReview    33
    Enter Text In Mandatory Fields    DevApprove    34
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${status}' == 'False'
        ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Update
        Click Element In VLMS    ${button.newsubmit/reset}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${status}' == 'True'
        Verify Confirmation Popup    Effort Estimation has been registered    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Verify Confirmation Popup    Effort Estimation has been edited    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Create Effort Estimation For Content Type
    [Documentation]    This keyword is used to Create Effort Estimation For Requirements
    [Arguments]    ${username}    ${password}
    Create Effort Estimation For Executable    ${username}    ${password}
    Create Effort Estimation For Non-Executable    ${username}    ${password}
    Create Effort Estimation For Report    ${username}    ${password}
    Create Effort Estimation For Requirements    ${username}    ${password}

Create Code Configuration For Category
    [Documentation]    This keyword is sused to create Code Configuration For Category
    [Arguments]    ${category_data}    ${codeconfig}    ${username}    ${password}
    IF    'CategoryName' in ${category_data}    Input Text    ${textbox.category.name.field}    ${category_data}[CategoryName]
    IF    'CategoryPrefix' in ${category_data}    Input Text    ${textbox.category.prefix.field}    ${category_data}[CategoryPrefix]
    IF    'CategoryDescription' in ${category_data}    Input Text    ${textbox.category.description.field}    ${category_data}[CategoryDescription]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Button' in ${category_data}    Select Submit/Reset Button    ${category_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${category_data}[CategoryName] category has been created    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    System    Create    Unique IDs    Unique ID Configuration    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Code Configuration
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ConfigurationLevel' in ${codeconfig}    Select Value For Radio Button    UltraWebTab1$TabPanel1$Levels    ${codeconfig}[ConfigurationLevel]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SchemaType' in ${codeconfig}    Select Value From Dropdown    ddlSchemaType    ${codeconfig}[SchemaType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TerminologyYN' in ${codeconfig}    Select Value For Radio Button    UltraWebTab1$TabPanel1$Terminology    ${codeconfig}[TerminologyYN]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DeSelectedTags' in ${codeconfig}    Swipe Values Between Groups    ${codeconfig}[DeSelectedTags]    UltraWebTab1_TabPanel1_lstRightTag    UltraWebTab1_TabPanel1_lstLeftTag
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectedTags' in ${codeconfig}    Swipe Values Between Groups    ${codeconfig}[SelectedTags]    UltraWebTab1_TabPanel1_lstLeftTag    UltraWebTab1_TabPanel1_lstRightTag
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Separator' in ${codeconfig}    Select Value From Dropdown    ddlSeparator    ${codeconfig}[Separator]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SerialNo.length' in ${codeconfig}    Select Value From Dropdown    ddlSNoLength    ${codeconfig}[SerialNo.length]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'StartingS.No' in ${codeconfig}    Input Text    ${textbox.system.create.uniqueID.startingsno}    ${codeconfig}[StartingS.No]
    IF    'VersionNo.length' in ${codeconfig}    Select Value From Dropdown    ddlVNoLength    ${codeconfig}[VersionNo.length]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${update.checkbox.system.uniqurid.category}    Update Dynamic Value    ${checkbox.system.uniqurid.category}    ${category_data}[CategoryName]
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${update.checkbox.system.uniqurid.category}    ${SHORT_WAIT}
    IF    '${status}' == 'True'
        Click Element In VLMS    ${update.checkbox.system.uniqurid.category}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Input Text    ${textbox.system.create.uniqueID.comments}    Test
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Unique ID has been Configured    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Create Code Configuration For Content Type
    [Documentation]    This keyword is sused to create Code Configuration For Content Type
    [Arguments]    ${dict_data}    ${codeconfig}    ${username}    ${password}
    ${content_type_list}    Set Variable    ${dict_data}[ContentTypeName]
    ${content_type_prefix}    Set Variable    ${dict_data}[PrefixName]
    ${content_type_function}    Set Variable    ${dict_data}[ContentFunction]
    ${count}    Get Length    ${content_type_list}
    Enter The Details Content_Prerequisite    ${content_type_list}    ${content_type_prefix}    ${content_type_function}    ${dict_data}     ${User}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Unique IDs    Unique ID Configuration    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Code Configuration
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ConfigurationLevel' in ${codeconfig}    Select Value For Radio Button    UltraWebTab1$TabPanel1$Levels    ${codeconfig}[ConfigurationLevel]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SchemaType' in ${codeconfig}    Select Value From Dropdown    ddlSchemaType    ${codeconfig}[SchemaType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TerminologyYN' in ${codeconfig}    Select Value For Radio Button    UltraWebTab1$TabPanel1$Terminology    ${codeconfig}[TerminologyYN]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DeSelectedTags' in ${codeconfig}    Swipe Values Between Groups    ${codeconfig}[DeSelectedTags]    UltraWebTab1_TabPanel1_lstRightTag    UltraWebTab1_TabPanel1_lstLeftTag
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectedTags' in ${codeconfig}    Swipe Values Between Groups    ${codeconfig}[SelectedTags]    UltraWebTab1_TabPanel1_lstLeftTag    UltraWebTab1_TabPanel1_lstRightTag
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Separator' in ${codeconfig}    Select Value From Dropdown    ddlSeparator    ${codeconfig}[Separator]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SerialNo.length' in ${codeconfig}    Select Value From Dropdown    ddlSNoLength    ${codeconfig}[SerialNo.length]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'StartingS.No' in ${codeconfig}    Input Text    ${textbox.system.create.uniqueID.startingsno}    ${codeconfig}[StartingS.No]
    IF    'VersionNo.length' in ${codeconfig}    Select Value From Dropdown    ddlVNoLength    ${codeconfig}[VersionNo.length]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${update.checkbox.system.uniqurid.category}    Update Dynamic Value    ${checkbox.system.uniqurid.category}    ${dict_data}[ContentTypeName]
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${update.checkbox.system.uniqurid.category}    ${SHORT_WAIT}
    IF    '${status}' == 'True'
        Click Element In VLMS    ${update.checkbox.system.uniqurid.category}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Input Text    ${textbox.system.create.uniqueID.comments}    Test
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Unique ID has been Configured    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Bind Inherit Objects
    [Documentation]    This keyword is sused to Bind Inherit Objects
    [Arguments]    ${inherit_data}    ${username}    ${password}
    ${status}    Run Keyword And Return Status    Variable Should Exist    ${OLDSITE_NAME}
    IF    '${status}' == 'True'
        Select Value From Dropdown    ddlSite    ${OLDSITE_NAME}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown    ddlToSite    ${SITE_NAME}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown    ddlTypeOfObjects    ${inherit_data}[TypeOfObjects]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Group' in ${inherit_data}    Select Value From Dropdown    ddlGroup    ${inherit_data}[Group]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${checkbox.system.bind.inherit.object.firstvalue}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Text In Mandatory Fields    Comments    Inherit Object
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    ${inherit_data}[TypeOfObjects] Objects has been Inherited    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Enter Details To Transfer Entity
    [Arguments]    ${bindtask_data}    ${entity}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to enter details in transfer entity
    IF    'TaskType' in ${bindtask_data}    Select Value For Radio Button    TaskType    ${bindtask_data}[TaskType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TransferTaskName' in ${bindtask_data}    Enter Text In Mandatory Fields    AssociateEntityName    ${bindtask_data}[TransferTaskName]
    Select Entity/Entity Type Using Filter    ${entity}    GridLookupTransferEntity_B-1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Table Dropdown    ${bindtask_data}[SubCategoryName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TransferEffectiveDate' in ${bindtask_data}    Select Value For Radio Button    EffectiveDate    ${bindtask_data}[TransferEffectiveDate]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.create.bind_task.header_id}    ${MEDIUM_WAIT}    Bind task header is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${bind_task_id}    Get Text    ${label.create.bind_task.header_id}
    ${BIND_TASK_NO}    Remove String    ${bind_task_id}    <    >
    Set Test Variable    ${BIND_TASK_NO}
    IF    'ApprovalRequired' in ${bindtask_data}    Select Value For Radio Button    Approval    ${bindtask_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${bindtask_data}    Select Value From Dropdown    WorkFlow    ${bindtask_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteTaskFor' in ${bindtask_data}
        Select Value From Dropdown    WorkflowTransfer    ${bindtask_data}[RouteTaskFor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Comments' in ${bindtask_data}    Enter Text In Mandatory Fields    Comments    ${bindtask_data}[Comments]
    IF    'Button' in ${bindtask_data}    Select Submit/Reset Button    ${bindtask_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteTaskFor' in ${bindtask_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${bindtask_data}[RouteTaskFor]' == 'Approval'
            ${EXPECTED_MESSAGE}    Set Variable    Bind Task - ${bindtask_data}[TransferTaskName] for ${BIND_TASK_NO} has been routed for Approval
        ELSE IF    '${bindtask_data}[RouteTaskFor]' == 'Review'
            ${EXPECTED_MESSAGE}    Set Variable    Bind Task - ${bindtask_data}[TransferTaskName] for ${BIND_TASK_NO} has been routed for Review
        END
    ELSE
        ${EXPECTED_MESSAGE}    Set Variable    Bind Task - ${bindtask_data}[TransferTaskName] for ${BIND_TASK_NO} has been created
    END
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${bindtask_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details To Create SubCategory
    [Arguments]    ${Subcategory_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to enter details in transfer entity
    Select Value From Dropdown    select2-ddlCatName-container    ${Subcategory_data}[CategoryName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.category.name.field}    ${MEDIUM_WAIT}    Subcategory Field is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'SubCategoryName' in ${Subcategory_data}    Input Text    ${textbox.category.name.field}    ${Subcategory_data}[SubCategoryName]
    IF    'SubCategoryPrefix' in ${Subcategory_data}    Input Text    ${textbox.category.prefix.field}    ${Subcategory_data}[SubCategoryPrefix]
    IF    'SubCategoryDescription' in ${Subcategory_data}    Input Text    ${textbox.category.description.field}    ${Subcategory_data}[SubCategoryDescription]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Button' in ${Subcategory_data}    Select Submit/Reset Button    ${Subcategory_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${Subcategory_data}[SubCategoryName] Sub Category has been created    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Update Effective Date Page
    [Arguments]    ${docu_number}
    [Documentation]    This keyword is used to navigate to Update Effective Date Page
    Navigate To Module Tab    System    Create    Update Effective Date   Update Effective Date    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${label.system.create.effectivedate.documentpanel}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${docu_number}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details To Update Effective Date
    [Arguments]    ${effect_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to enter details to update effective date
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF   'EffectDate' in ${effect_data}
        Click Calendar Icon In Vlms    ${button.system.create.effectivedate.calendar}
        Select Target Date    ${effect_data}[TargetDateType]    txtEffectiveDate    txtEffectiveDate_DrpPnl_Calendar1_506    txtEffectiveDate_DrpPnl_Calendar1_504    ${effect_data}[Year]    ${effect_data}[Month]    ${effect_data}[Date]
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    Update Effective Date
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
