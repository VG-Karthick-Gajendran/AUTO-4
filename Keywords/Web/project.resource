*** Settings ***
Documentation     This project resource file has all the project menu keywords
Resource          ../../Config/super.resource


*** Keywords ***
# robocop: disable=unnecessary-string-conversion
Navigate To Define Project Screen
    [Documentation]    This keyword is used to navigate to the Define Project screen
    Navigate To Module Tab    Project    Create    Project    Select Project
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Create Project
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.project.create.project_id}    ${MEDIUM_WAIT}    Define Project screen is not visible after waiting for ${MEDIUM_WAIT} seconds

Enter Prerequisite Details In Define Project Screen
    [Arguments]    ${project_data}
    [Documentation]    This keyword is used to enter prerequisite details in Define Project screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.project.create.project_name}    ${MEDIUM_WAIT}    Project textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'ProjectName' in ${project_data}    Input Text    ${textbox.project.create.project_name}    ${project_data}[ProjectName]
    ${PROJECT_NAME}    Set Variable    ${project_data}[ProjectName]
    Set Suite Variable    ${PROJECT_NAME}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${iframe.project.create.project_desc}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.project.create.project_desc}
    Wait Until Element Is Visible    ${textbox.project.create.define.form_field.ta1}    ${MEDIUM_WAIT}
    IF    'ProjectDescription' in ${project_data}    Input Text    ${textbox.project.create.define.form_field.ta1}   ${project_data}[ProjectDescription]
    Unselect Frame
    Select Frame    ${iframe.framecontent}
    IF    'ProjectForm' in ${project_data}    Select Value From Dropdown    ddlProjectTemplate        ${project_data}[ProjectForm]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Form Fields Under Project Description
    [Documentation]    This keyword is used to Verify all form fields under project description
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.project.create.form_field.project_description}    ${MEDIUM_WAIT}    Project Description is not visible after waiting for ${MEDIUM_WAIT} seconds
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.project.create.form_field.tb1}    ${MEDIUM_WAIT}    Form field TB1 is not visible after waiting for ${MEDIUM_WAIT} seconds
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.project.create.form_field.ta1}    ${MEDIUM_WAIT}    Form field TA1 is not visible after waiting for ${MEDIUM_WAIT} seconds
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.project.create.form_field.cb1}    ${MEDIUM_WAIT}    Form field CB1 is not visible after waiting for ${MEDIUM_WAIT} seconds
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.project.create.form_field.dd1}    ${MEDIUM_WAIT}    Form field DD1 is not visible after waiting for ${MEDIUM_WAIT} seconds
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.project.create.form_field.rb1}    ${MEDIUM_WAIT}    Form field RB1 is not visible after waiting for ${MEDIUM_WAIT} seconds
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.project.create.form_field.date}    ${MEDIUM_WAIT}    Form field calendar is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Enter Project Form Field Details
    [Arguments]    ${project_data}
    [Documentation]    This keyword is used to enter all form fields in Define Project screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.project.create.define.form_field.tb1}    ${MEDIUM_WAIT}    Textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'TB1' in ${project_data}    Input Text    ${textbox.project.create.define.form_field.tb1}    ${project_data}[TB1]
    # Select Frame    ${iframe.project.create.define.form_field}
    # IF    'TA1' in ${project_data}    Input Text    ${textbox.project.create.define.form_field.ta1}    ${project_data}[TA1]
    # Unselect Frame
    # Select Frame    ${iframe.framecontent}
    IF    'CB1' in ${project_data}
        ${checkbox.project.create.project.form_details.newcheckbox}    Update Dynamic Value    ${checkbox.project.create.define.form_details.checkbox}    ${project_data}[CB1]
        Click Element In VLMS    ${checkbox.project.create.project.form_details.newcheckbox}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'DD1' in ${project_data}    Select Value From Dropdown    ddlListLeft-container    ${project_data}[DD1]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RB1' in ${project_data}    Select Value For Radio Button    radio    ${project_data}[RB1]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Calendar Icon In Vlms    ${label.project.create.form_details.calender}
    Select Today Date From Calendar    txtBoxTargetDate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Get Entity Selection Page Count
    [Documentation]    This keyword is used to get page count of the entity selection grid
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${page_count}    Get Text    ${label.project.create.entity.page_count}
    ${splited_page_count}    Split String    ${page_count}
    ${TOTAL_PAGE_COUNT}    Set Variable    ${splited_page_count}[3]
    RETURN    ${TOTAL_PAGE_COUNT}

Select Entity Checkbox
    [Arguments]    ${entity}
    [Documentation]    This keyword is used to select entity from entity in selected entity
    ${checkbox.project.create.project.newentity}    Update Dynamic Value    ${checkbox.project.create.define.entity}    ${entity}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${checkbox.project.create.project.newentity}    ${MEDIUM_WAIT}    ${entity} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${checkbox.project.create.project.newentity}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Selected Entities
    [Arguments]    ${entity}
    [Documentation]    This keyword is used to Verify selected entities from entity selection in Define Project Screen
    ${splitted_entities}    Split String    ${entity}    ,
    ${entity_count}    Get Length    ${splitted_entities}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    FOR    ${entity_key}    IN RANGE    0    ${entity_count}
        ${label.project.create.project.newselected_entity}    Update Dynamic Value    ${label.project.create.define.selected_entity}    ${splitted_entities}[${entity_key}]
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.project.create.project.newselected_entity}    ${MEDIUM_WAIT}    ${splitted_entities}[${entity_key}] is not visible after waiting for ${MEDIUM_WAIT} seconds
        Run Keyword And Continue On Failure    Scroll Element Into View    ${label.project.create.project.newselected_entity}
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END

Enter Details In Define Project Screen
    [Arguments]    ${project_data}
    [Documentation]    This keyword is used to enter all details in Define Project Screen
    Enter Prerequisite Details In Define Project Screen    ${project_data}
    # Verify Form Fields Under Project Description
    # Enter Project Form Field Details    ${project_data}
    Select Entity/Entity Type Using Filter    ${project_data}[Entities]

Enter Details In Define Project Screen for Regression
    [Arguments]    ${project_data}    ${Entities}
    [Documentation]    This keyword is used to enter all details in Define Project Screen
    Enter Prerequisite Details In Define Project Screen    ${project_data}
    # Verify Form Fields Under Project Description
    # Enter Project Form Field Details    ${project_data}
    Select Entity/Entity Type Using Filter    ${Entities}

Get Project ID
    [Documentation]    This keyword is used to get project id
    Wait Until Element Is Visible    ${textbox.project.create.project_id}    ${MEDIUM_WAIT}    Project id textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${atcual_project_id}    Get Element Attribute    ${textbox.project.create.project_id}    Value
    ${PROJECT_ID}    Set Variable    ${atcual_project_id}
    Set Suite Variable    ${PROJECT_ID}
    RETURN    ${PROJECT_ID}

Verify Project ID
    [Documentation]    This keyword is used to Verify project id field is not editable and the same ID displayed in the screen title.
    ${PROJECT_ID}    Get Project ID
    ${project_input_status}    Run Keyword And Return Status    Input Text    ${textbox.project.create.project_id}    ${textbox.assessment.framework.description}
    IF    '${project_input_status}'=='True'    Run Keyword And Continue On Failure    Fail And Take Screenshot    Project Id text field is editable
    ${actual_project_title_id}    Get Text    ${label.project.create.project_id}
    ${splitted_project_title_id}    Split String    ${actual_project_title_id}
    ${project_screen_title}    Remove String    ${splitted_project_title_id}[0]    <    >
    ${PROJECT_TITLE_ID}    Set Variable    ${project_screen_title}
    Set Suite Variable    ${PROJECT_TITLE_ID}
    Verify String Should Be Equal    ${PROJECT_TITLE_ID}    ${PROJECT_ID}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Navigate To Project Deliverables Screen
    [Documentation]    This keyword is used to navigate to Project Deliverables screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.project.create.define.next}    ${MEDIUM_WAIT}   next button is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.project.create.define.next}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.project.create.deliverables.step_two}    ${MEDIUM_WAIT}    Step two label is not visible after waiting for ${MEDIUM_WAIT} seconds

Get Required Deliverables
    [Documentation]    This keyword is used to get required deliverables added to entities
    ${ACTUAL_REQUIRED_DELIVERABLES}    Create List
    ${required_deliverables_count}    Get Element Count    ${label.project.create.deliverables.required_deliverables}
    FOR    ${key}    IN RANGE    1    ${required_deliverables_count}+1
        ${required_deliverables}    Get Text    (${label.project.create.deliverables.required_deliverables})[${key}]
        Append To List    ${ACTUAL_REQUIRED_DELIVERABLES}    ${required_deliverables}
    END
    ${ACTUAL_REQUIRED_DELIVERABLES}    Remove Duplicates    ${ACTUAL_REQUIRED_DELIVERABLES}
    RETURN    ${ACTUAL_REQUIRED_DELIVERABLES}

Get Deliverables
    [Arguments]    ${deliverables}
    [Documentation]    This keyword is used to get deliverables from test data for multiple entities with multiple deliverables
    ${DATA_DELIVERABLES_TYPES}    Create List
    ${multiple_deliverables_types}    Split String    ${deliverables}    |
    ${multiple_deliverables_types_count}    Get Length    ${multiple_deliverables_types}
    FOR    ${key}    IN RANGE    0    ${multiple_deliverables_types_count}
        ${deliverables_types}    Set Variable    ${multiple_deliverables_types}[${key}]
        ${splitted_data_delivarables}    Split String    ${deliverables_types}    ,
        ${splitted_data_delivarables_count}    Get Length    ${splitted_data_delivarables}
        FOR    ${count}    IN RANGE    0    ${splitted_data_delivarables_count}
            Append To List    ${DATA_DELIVERABLES_TYPES}    ${splitted_data_delivarables}[${count}]
        END
    END
    ${DATA_DELIVERABLES_TYPES}    Remove Duplicates    ${DATA_DELIVERABLES_TYPES}
    RETURN    ${DATA_DELIVERABLES_TYPES}

Select Additional Deliverables For Entities
    [Arguments]    ${entity}    ${deliverables}
    [Documentation]    This keyword is used to select additional deliverables for different entities
    ${splitted_entities}    Split String    ${entity}    ,
    ${splitted_entities_count}    Get Length    ${splitted_entities}
    ${entities_deliverables_types}    Split String    ${deliverables}    |
    FOR    ${entities_count}    IN RANGE    0    ${splitted_entities_count}
            ${entity_deliverables_types}    Set Variable    ${entities_deliverables_types}[${entities_count}]
            ${splitted_deliverables_types}    Split String    ${entity_deliverables_types}    ,
            ${splitted_deliverables_types_count}    Get Length    ${splitted_deliverables_types}
            FOR    ${deliverables_types_count}    IN RANGE    0    ${splitted_deliverables_types_count}
                ${checkbox.project.create.project.newadditional_deliverables}    Update Dynamic Values    ${checkbox.project.create.deliverables.additional_deliverables}    ${splitted_entities}[${entities_count}]    ${splitted_deliverables_types}[${deliverables_types_count}]
                Select Checkbox    ${checkbox.project.create.project.newadditional_deliverables}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
    END

Verify Additional Deliverables Added For Entities
    [Arguments]    ${entity}    ${deliverables}
    [Documentation]    This keyword is used to select deliverables for different entities
    ${splitted_entities}    Split String    ${entity}    ,
    ${entities_deliverables_types}    Split String    ${deliverables}    |
    ${splitted_entities_count}    Get Length    ${splitted_entities}
    FOR    ${entities_count}    IN RANGE    0    ${splitted_entities_count}
        ${entity_deliverables_types}    Set Variable    ${entities_deliverables_types}[${entities_count}]
        ${splitted_deliverables_types}    Split String    ${entity_deliverables_types}    ,
        ${splitted_deliverables_types_count}    Get Length    ${splitted_deliverables_types}
        FOR    ${deliverables_types_count}    IN RANGE    0    ${splitted_deliverables_types_count}
            ${updated_splitted_entities}    Split String    ${splitted_entities}[${entities_count}]    *
            ${label.project.create.project.newadditional_deliverables}    Update Dynamic Values    ${label.project.create.deliverables.additional_deliverables}    ${updated_splitted_entities}[0]    ${splitted_deliverables_types}[${deliverables_types_count}]
            Wait Until Element Is Visible    ${label.project.create.project.newadditional_deliverables}    ${MEDIUM_WAIT}    ${splitted_deliverables_types}[${deliverables_types_count}] is not visible after waiting for ${MEDIUM_WAIT} seconds
        END
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Enter Phase Names
    [Arguments]    ${phase_name}
    [Documentation]    This keyword is used to enter phase name details
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${splitted_phase_names}    Split String    ${phase_name}    ,
    ${phase_names_count}    Get Length    ${splitted_phase_names}
    FOR    ${key}    IN RANGE    0    ${phase_names_count}
        ${updated_key}    Evaluate    ${key}+2
        ${label.project.create.project.deliverables.newphase}    Update Dynamic Value    ${label.project.create.deliverables.phase}    ${updated_key}
        Input Text    ${label.project.create.project.deliverables.newphase}    ${splitted_phase_names}[${key}]
    END

Select And Enter Phase Details In Project Deliverables
    [Arguments]    ${project_data}
    [Documentation]    This keyword is used to select no of phases and enter phase names if phase name is required in project deliverables page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'NoOfPhases' in ${project_data}    Select Value From Dropdown    drPhases    ${project_data}[NoOfPhases]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${project_data}[PhaseNameRequired]'=='Yes'
        Wait Until Element Is Visible    ${radiobutton.project.create.deliverables.phase_name_required}    ${MEDIUM_WAIT}    Phase name required radio button is not visible after waiting for ${MEDIUM_WAIT} seconds
        ${radiobutton.project.create.project.newphase_name}    Update Dynamic Value    ${radiobutton.project.create.deliverables.phase_name}    ${project_data}[PhaseNameRequired]
        Wait Until Element Is Visible    ${radiobutton.project.create.project.newphase_name}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${radiobutton.project.create.project.newphase_name}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Phase Names    ${project_data}[PhaseNames]
    ELSE IF    '${project_data}[PhaseNameRequired]'=='No'
        Wait Until Element Is Visible    ${radiobutton.project.create.deliverables.phase_name_required}    ${MEDIUM_WAIT}    Phase name required radio button is not visible after waiting for ${MEDIUM_WAIT} seconds
        ${radiobutton.project.create.project.newphase_name}    Update Dynamic Value    ${radiobutton.project.create.deliverables.phase_name}    ${project_data}[PhaseNameRequired]
        Wait Until Element Is Visible    ${radiobutton.project.create.project.newphase_name}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${radiobutton.project.create.project.newphase_name}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Enter Details In Project Deliverables Screen
    [Arguments]    ${project_data}
    [Documentation]    This keyword is used to select and Verify additional deliverables and enter phase details in project deliverables screen
    Select Additional Deliverables For Entities    ${project_data}[Entities]    ${project_data}[DeliverableTypes]
    ${ACTUAL_REQUIRED_DELIVERABLES}    Get Required Deliverables
    Set Test Variable    ${ACTUAL_REQUIRED_DELIVERABLES}
    Verify Additional Deliverables Added For Entities    ${project_data}[Entities]    ${project_data}[DeliverableTypes]
    Select And Enter Phase Details In Project Deliverables    ${project_data}

Navigate To Project Phase Screen
    [Documentation]    This keyword is used to navigate to project phase screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Next
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.project.create.phase.step_three}    ${MEDIUM_WAIT}    Step three label is not visible after waiting for ${MEDIUM_WAIT} seconds

Copy Entity In Phases Of Project Deliverables
    [Arguments]    ${entity}    ${task_type}
    [Documentation]    This keyword is used to create duplicate entity under the phases of project deliverables
    Scroll Element Into View    ${label.project.create.deliverables.phases_of_project_deliverables}
    ${img.project.create.project.deliverables.newduplicate}    Update Dynamic Values    ${img.project.create.deliverables.duplicate}    ${entity}    ${task_type}
    Wait Until Element Is Visible    ${img.project.create.project.deliverables.newduplicate}    ${MEDIUM_WAIT}    Entity is not visble after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${img.project.create.project.deliverables.newduplicate}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Duplicated Entity In Project Schedule Screen
    [Arguments]    ${entity}    ${task_type}
    [Documentation]    This keyword is used to Verify duplicated entity in Project Schedule screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.project.create.project.deliverables.newremove}    Update Dynamic Values    ${label.project.create.schedule.entity}    ${entity}    ${task_type}
    Wait Until Element Is Visible    ${label.project.create.project.deliverables.newremove}
    ${element_count}    Get Element Count    ${label.project.create.project.deliverables.newremove}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Should Be True    ${element_count}>1

Verify Removed Entity In Project Schedule Screen
    # robocop: disable=expression-can-be-simplified
    [Arguments]    ${entity}    ${task_type}
    [Documentation]    This keyword is used to Verify removed entity in Project Schedule screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.project.create.project.deliverables.newremove}    Update Dynamic Values    ${label.project.create.schedule.entity}    ${entity}    ${task_type}
    ${element_count}    Get Element Count    ${label.project.create.project.deliverables.newremove}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Should Be True    ${element_count}==0

Remove Entity In Phases Of Project Deliverables
    [Arguments]    ${entity}    ${task_type}    ${comment}
    [Documentation]    This keyword is used to remove entity under phases of project deliverables
    ${label.project.create.project.deliverables.newremove}    Update Dynamic Values    ${label.project.create.deliverables.remove}    ${entity}    ${task_type}
    Click Element In VLMS    ${label.project.create.project.deliverables.newremove}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    val1_txtReason
    IF    '${status}'=='True'
        Enter Comments/Description    val1_txtReason    ${comment}
        Select Submit/Reset Button    TermYes
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Phase In Project Phase
    [Arguments]    ${entity}    ${task_type}    ${phase}    ${index}=none
    [Documentation]    This keyword is used to select phase in project phase
    ${label.project.create.schedule.newentity}    Update Dynamic Values    ${label.project.create.schedule.entity}    ${entity}    ${task_type}
    ${count}    Get Element Count    ${label.project.create.schedule.newentity}
    IF    ${count}>1 and '${index}'!='none'
        ${dropdown.project.create.phase.select_phases}    Update Dynamic Values    ${dropdown.project.create.phase.select_phases}    ${entity}    ${task_type}
        Scroll Till Element Is Visible    ${label.project.create.schedule.PhasesofProjectDeliverables.grid}
        Wait Until Element Is Visible    (${dropdown.project.create.phase.select_phases})[${index}]    ${MEDIUM_WAIT}    Predecessor dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    (${dropdown.project.create.phase.select_phases})[${index}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        ${dropdown.project.create.phase.select_phases}    Update Dynamic Values    ${dropdown.project.create.phase.select_phases}    ${entity}    ${task_type}
        Scroll To Element    ${label.project.create.schedule.PhasesofProjectDeliverables.grid}
        Wait Until Element Is Visible    ${dropdown.project.create.phase.select_phases}    ${MEDIUM_WAIT}    Predecessor dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${dropdown.project.create.phase.select_phases}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    ${label.project.create.project.schedule.newphase}    Update Dynamic Value    ${label.project.create.schedule.predecessor}    ${phase}
    Wait Until Element Is Visible    ${label.project.create.project.schedule.newphase}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.project.create.project.schedule.newphase}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Phase For Entities In Project Phase Screen
    [Arguments]    ${project_data}
    [Documentation]    This keyword is used to select phases of all project task type in project phase screen
    ${entity_and_task_type}    ${duplicated_entity_task_type}    Get Entities And Task Types
    ${entities_count}    Get Length    ${entity_and_task_type}
    ${phase_details}    Set Variable    ${project_data}[Phases]
    ${splitted_phase_details}    Split String    ${phase_details}    ,
    FOR    ${entity_count}    IN RANGE    0    ${entities_count}
        ${splitted1}    Split String    ${entity_and_task_type}[${entity_count}]    &
        ${entity}    Set Variable    ${splitted1}[0]
        ${task_type}    Set Variable    ${splitted1}[1]
        ${task_types}    Get Deliverables    ${project_data}[DeliverableTypes]
        ${expected_task_types}    Combine Lists    ${task_types}    ${ACTUAL_REQUIRED_DELIVERABLES}
        Remove Duplicates    ${expected_task_types}
        ${status}    Run Keyword And Return Status    List Should Contain Value   ${expected_task_types}    ${task_type}
        IF    '${status}'=='True'
            Select Phase In Project Phase    ${entity}    ${task_type}    ${splitted_phase_details}[${entity_count}]
        END
    END
    ${duplicated_entities_count}    Get Length    ${duplicated_entity_task_type}
    ${duplicated_phase_details}    Set Variable    ${project_data}[DuplicatePhases]
    ${splitted_duplicated_phase_details}    Split String    ${duplicated_phase_details}    ,
    FOR    ${key}    IN RANGE    0    ${duplicated_entities_count}
        ${updated_key}    Evaluate    ${key}+1
        ${splitted1}    Split String    ${duplicated_entity_task_type}[${key}]    &
        ${entity}    Set Variable    ${splitted1}[0]
        ${task_type}    Set Variable    ${splitted1}[1]
        Select Phase In Project Phase    ${entity}    ${task_type}    ${splitted_duplicated_phase_details}[${key}]    ${updated_key}
    END

Select Project Manager And Authors/Executors
    [Arguments]    ${project_data}
    [Documentation]    This keyword is used to select project manager and authors/executors users
    Swipe Values Between Groups With Partial Value    ${USER}    lstApAvailbleUser    lstApAssignUser    btnAAdd  
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Swipe Values Between Groups    ${project_data}[Groups]    lstAvailbleGroup    lstAssinGroup    btnAddGroup  
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Enter Details In Project Phase Screen
    [Arguments]    ${project_data}
    [Documentation]    This keyword is used to enter details in the project phase screen
    Copy Entity In Phases Of Project Deliverables    ${project_data}[AddedEntity]    ${project_data}[AddedTaskType]
    Select Phase For Entities In Project Phase Screen    ${project_data}
    Remove Entity In Phases Of Project Deliverables    ${project_data}[RemovedEntity]    ${project_data}[RemovedTaskType]    ${project_data}[Comments]
    Select Value For Radio Button    radio    ${project_data}[SummaryRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Project Manager And Authors/Executors    ${project_data}

Navigate To Project Schedule Screen
    [Documentation]    This keyword is used to navigate to project schedule screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Next
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.project.create.schedule}    ${MEDIUM_WAIT}    Step four label is not visible after waiting for ${MEDIUM_WAIT} seconds

Get Entities
    [Documentation]    This keyword is used to get entity names
    ${entities}    Create List
    Wait Until Element Is Visible    ${label.project.create.deliverables.entity}    ${MEDIUM_WAIT}
    ${entities_count}    Get Element Count    ${label.project.create.deliverables.entity}
    FOR    ${count}    IN RANGE    1    ${entities_count}
        ${updated_count}    Evaluate    ${count}+1
        Wait Until Element Is Visible    (${label.project.create.deliverables.entity})[${updated_count}]    ${LONG_WAIT}    Entities list is not visible after waiting for ${LONG_WAIT} seconds
        ${actual_entity}    Get Text    (${label.project.create.deliverables.entity})[${updated_count}]
        Append To List    ${entities}    ${actual_entity}
    END
    Set Test Variable    ${ENTITIES}

Get Task Types
    [Documentation]    This keyword is used to get all task types values
    ${task_types}    Create List
    Wait Until Element Is Visible    ${label.project.create.deliverables.task_type}    ${MEDIUM_WAIT}
    ${task_types_count}    Get Element Count    ${label.project.create.deliverables.task_type}
    FOR    ${count}    IN RANGE    1    ${task_types_count}
        ${updated_count}    Evaluate    ${count}+1
        ${actual_task_type}    Get Text    (${label.project.create.deliverables.task_type})[${updated_count}]
        Append To List    ${task_types}    ${actual_task_type}
    END
    Set Test Variable    ${TASK_TYPES}

Get Entities And Task Types
    [Documentation]    This keyword is used to get single entities with task type and duplicate entities with task types
    Get Entities
    Get Task Types
    ${entity_and_task_type}    Create List
    ${entities_count}    Get Length    ${ENTITIES}
    FOR    ${key}    IN RANGE    0    ${entities_count}
        ${entities_and_taskTypes}    Set Variable    ${ENTITIES}[${key}]&${TASK_TYPES}[${key}]
        Append To List    ${entity_and_task_type}    ${entities_and_taskTypes}
    END
    Log    ${entity_and_task_type}
    ${duplicated_entity_task_type}    Create List
    ${entity_and_task_type_count}    Get Length    ${entity_and_task_type}
    FOR    ${count}    IN RANGE    0    ${entity_and_task_type_count}
        ${item_count}    Get Count    ${entity_and_task_type}    ${entity_and_task_type}[${count}]
        IF    ${item_count}>1
            Append To List    ${duplicated_entity_task_type}    ${entity_and_task_type}[${count}]
        END
    END
    ${duplicate_count}    Get Length    ${duplicated_entity_task_type}
    IF    '${duplicate_count}' >= '1'
        FOR    ${counter}    IN RANGE    0    ${duplicate_count}
            Remove Values From List    ${entity_and_task_type}    ${duplicated_entity_task_type}[${counter}]
        END
    END
    RETURN    ${entity_and_task_type}    ${duplicated_entity_task_type}

Enter Duration In Days
    [Arguments]    ${entity}    ${task_type}    ${duration_in_days}    ${index}=none
    [Documentation]    This keyword is used to enter duration in days
    ${label.project.create.schedule.newentity}    Update Dynamic Values    ${label.project.create.schedule.entity}    ${entity}    ${task_type}
    ${count}    Get Element Count    ${label.project.create.schedule.newentity}
    IF    ${count}>1 and '${index}'!='none'
        ${textbox.project.create.project.schedule.newduration_in_days}    Update Dynamic Values    ${textbox.project.create.schedule.duration_in_days}    ${entity}    ${task_type}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.project.create.project.schedule.newduration_in_days}    ${MEDIUM_WAIT}
        Input Text    (${textbox.project.create.project.schedule.newduration_in_days})[${index}]    ${duration_in_days}
    ELSE
        ${textbox.project.create.project.schedule.newduration_in_days}    Update Dynamic Values    ${textbox.project.create.schedule.duration_in_days}    ${entity}    ${task_type}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.project.create.project.schedule.newduration_in_days}    ${MEDIUM_WAIT}
        Input Text    ${textbox.project.create.project.schedule.newduration_in_days}    ${duration_in_days}
    END

Select Predecessor
    [Arguments]    ${entity}    ${task_type}    ${predecessor}    ${process}    ${index}=none
    [Documentation]    This keyword is used to select predecessor
    ${label.project.create.schedule.newentity}    Update Dynamic Values    ${label.project.create.schedule.entity}    ${entity}    ${task_type}
    ${count}    Get Element Count    ${label.project.create.schedule.newentity}
    IF    ${count}>1 and '${index}'!='none'
        ${dropdown.project.create.project.schedule.newpredecessor}    Update Dynamic Values    ${dropdown.project.create.schedule.predecessor}    ${entity}    ${task_type}
        Wait Until Element Is Visible    (${dropdown.project.create.project.schedule.newpredecessor})[${index}]    ${MEDIUM_WAIT}    Predecessor dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    (${dropdown.project.create.project.schedule.newpredecessor})[${index}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        ${dropdown.project.create.project.schedule.newpredecessor}    Update Dynamic Values    ${dropdown.project.create.schedule.predecessor}    ${entity}    ${task_type}
        Wait Until Element Is Visible    ${dropdown.project.create.project.schedule.newpredecessor}    ${MEDIUM_WAIT}    Predecessor dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${dropdown.project.create.project.schedule.newpredecessor}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    ${label.project.create.project.schedule.newpredecessor}    Update Dynamic Value    ${label.project.create.schedule.predecessor}    ${predecessor}
    Click Element In VLMS    ${label.project.create.project.schedule.newpredecessor}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${predecessor}' != 'No'
        IF    ${count}>1 and '${index}'!='none'
            ${dropdown.project.create.project.schedule.newpredecessor}    Update Dynamic Values    ${dropdown.project.create.schedule.predecessor}    ${entity}    ${task_type}
            Wait Until Element Is Visible    (${dropdown.project.create.project.schedule.newpredecessor})[${index}]    ${MEDIUM_WAIT}    Predecessor dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Element In VLMS    (${dropdown.project.create.project.schedule.newpredecessor})[${index}]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE
            ${dropdown.project.create.project.schedule.newprocess}    Update Dynamic Values    ${dropdown.project.create.schedule.process}    ${entity}    ${task_type}
            Wait Until Element Is Visible    ${dropdown.project.create.project.schedule.newprocess}    ${MEDIUM_WAIT}    Predecessor dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Element In VLMS    ${dropdown.project.create.project.schedule.newprocess}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        ${label.project.create.schedule.predecessor.newprocess}    Update Dynamic Value    ${label.project.create.schedule.predecessor.process}    ${process}
        Click Element In VLMS    ${label.project.create.schedule.predecessor.newprocess}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Select Activity And Document No
    # robocop: disable=too-long-keyword
    [Arguments]    ${entity}    ${task_type}    ${activity}    ${document_no}=none    ${index}=none
    [Documentation]    This keyword is used to select activity and document no for entities
    ${label.project.create.schedule.newentity}    Update Dynamic Values    ${label.project.create.schedule.entity}    ${entity}    ${task_type}
    ${count}    Get Element Count    ${label.project.create.schedule.newentity}
    IF    ${count}>1 and '${index}'!='none'
        ${dropdown.project.create.project.schedule.newactivity}    Update Dynamic Values    ${dropdown.project.create.schedule.activity}    ${entity}    ${task_type}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${dropdown.project.create.project.schedule.newactivity})[${index}]    ${MEDIUM_WAIT}    Activity dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    (${dropdown.project.create.project.schedule.newactivity})[${index}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${label.project.create.project.schedule.newactivity}    Update Dynamic Value    ${label.project.create.schedule.activity}    ${activity}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.project.create.project.schedule.newactivity}    ${MEDIUM_WAIT}    ${activity} is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${label.project.create.project.schedule.newactivity}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${document_no}'!='none'
            ${dropdown.project.create.schedule.newdocument_no}    Update Dynamic Values    ${dropdown.project.create.schedule.document_no}    ${entity}    ${task_type}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    (${dropdown.project.create.schedule.newdocument_no})[${index}]    ${MEDIUM_WAIT}    Document dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
            Click Element In VLMS    (${dropdown.project.create.schedule.newdocument_no})[${index}]
            ${label.project.create.project.schedule.newdocument_no}    Update Dynamic Value    ${label.project.create.schedule.activity}    ${document_no}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    ${label.project.create.project.schedule.newdocument_no}    ${MEDIUM_WAIT}    ${document_no} is not visible after waiting for ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${label.project.create.project.schedule.newdocument_no}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ELSE
        ${dropdown.project.create.project.schedule.new.activity}    Update Dynamic Values    ${dropdown.project.create.schedule.activity}    ${entity}    ${task_type}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${dropdown.project.create.project.schedule.new.activity}    ${MEDIUM_WAIT}    Activity is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${dropdown.project.create.project.schedule.new.activity}
        ${label.project.create.project.schedule.new.activity}    Update Dynamic Value    ${label.project.create.schedule.activity}    ${activity}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.project.create.project.schedule.new.activity}    ${MEDIUM_WAIT}    ${activity} is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${label.project.create.project.schedule.new.activity}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${document_no}'!='none'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${dropdown.project.create.schedule.newdocument}    Update Dynamic Values    ${dropdown.project.create.schedule.document_no}    ${entity}    ${task_type}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    ${dropdown.project.create.schedule.newdocument}    ${MEDIUM_WAIT}    Dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${dropdown.project.create.schedule.newdocument}
            ${label.project.create.project.schedule.newdocument}    Update Dynamic Value    ${label.project.create.schedule.activity}    ${document_no}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    ${label.project.create.project.schedule.newdocument}    ${MEDIUM_WAIT}    ${document_no} is not visible after waiting for ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${label.project.create.project.schedule.newdocument}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Enter Schedule Details
    # robocop: disable=too-long-keyword
    [Arguments]    ${project_data}
    [Documentation]    This keyword is used to enter schedule details in project schedule screen
    Scroll Element Into View    ${label.project.create.schedule.prerequisite}
    Select Value For Radio Button    radio    ${project_data}[TaskDependency]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Calendar Icon In Vlms    ${label.project.create.schedule.calendar}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Target Date    ${project_data}[DateType]    txtDate    txtDate_DrpPnl_Calendar1_506    txtDate_DrpPnl_Calendar1_504    ${project_data}[Year]    ${project_data}[Month]    ${project_data}[Date]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${entity_and_task_type}    ${duplicated_entity_task_type}    Get Entities And Task Types
    ${entities_count}    Get Length    ${entity_and_task_type}
    ${schedule_details}    Set Variable    ${project_data}[ScheduleDetails]
    ${splitted_schedule_details}    Split String    ${schedule_details}    |
    FOR    ${entity_count}    IN RANGE    0    ${entities_count}
        ${splitted1}    Split String    ${entity_and_task_type}[${entity_count}]    &
        ${entity}    Set Variable    ${splitted1}[0]
        ${task_type}    Set Variable    ${splitted1}[1]
        ${task_types}    Get Deliverables    ${project_data}[DeliverableTypes]
        ${expected_task_types}    Combine Lists    ${task_types}    ${ACTUAL_REQUIRED_DELIVERABLES}
        Remove Duplicates    ${expected_task_types}
        ${status}    Run Keyword And Return Status    List Should Contain Value    ${expected_task_types}    ${task_type}
        IF    '${status}'=='True'
            FOR    ${key}    IN    ${splitted_schedule_details}[${entity_count}]
                ${list}    Split String    ${key}    ,
                ${duration_days}    Set Variable    ${list}[0]
                ${predecessor}    Set Variable    ${list}[1]
                ${process}    Set Variable    ${list}[2]
                ${activity}    Set Variable    ${list}[3]
                ${document_no}    Set Variable    ${list}[4]
                Enter Duration In Days    ${entity}    ${task_type}    ${duration_days}
                Select Predecessor    ${entity}    ${task_type}    ${predecessor}    ${process}
                Select Activity And Document No with first value    ${entity}    ${task_type}    ${activity}    ${document_no}    
                #Select Activity And Document No    ${entity}    ${task_type}    ${activity}    ${document_no}
            END
        END
    END
    ${duplicated_entities_count}    Get Length    ${duplicated_entity_task_type}
    IF    '${duplicated_entities_count}' != '0'
        ${duplicated_schedule_details}    Set Variable    ${project_data}[DuplicateScheduleDetails]
        ${splitted_schedule_details}    Split String    ${duplicated_schedule_details}    |
        FOR    ${key}    IN RANGE    0    ${duplicated_entities_count}
            ${updated_key}    Evaluate    ${key}+1
            ${splitted1}    Split String    ${duplicated_entity_task_type}[${key}]    &
            ${entity}    Set Variable    ${splitted1}[0]
            ${task_type}    Set Variable    ${splitted1}[1]
            FOR    ${key}    IN    ${splitted_schedule_details}[${key}]
                ${list}    Split String    ${key}    ,
                ${duration_days}    Set Variable    ${list}[0]
                ${predecessor}    Set Variable    ${list}[1]
                ${process}    Set Variable    ${list}[2]
                ${activity}    Set Variable    ${list}[3]
                ${document_no}    Set Variable    ${list}[4]
                Enter Duration In Days    ${entity}    ${task_type}    ${duration_days}    ${updated_key}
                Select Predecessor    ${entity}    ${task_type}    ${predecessor}    ${process}    ${updated_key}
                Select Activity And Document No with first value    ${entity}    ${task_type}    ${activity}    ${document_no}    ${updated_key}
                #Select Activity And Document No    ${entity}    ${task_type}    ${activity}    ${document_no}    ${updated_key}
            END
        END
    END

Select Activity And Document No with first value
     # robocop: disable=too-long-keyword
    [Arguments]    ${entity}    ${task_type}    ${activity}    ${document_no}=none    ${index}=none
    [Documentation]    This keyword is used to select activity and document no for entities
    ${label.project.create.schedule.newentity}    Update Dynamic Values    ${label.project.create.schedule.entity}    ${entity}    ${task_type}
    ${count}    Get Element Count    ${label.project.create.schedule.newentity}
    IF    ${count}>1 and '${index}'!='none'
        ${dropdown.project.create.project.schedule.newactivity}    Update Dynamic Values    ${dropdown.project.create.schedule.activity}    ${entity}    ${task_type}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${dropdown.project.create.project.schedule.newactivity})[${index}]    ${MEDIUM_WAIT}    Activity dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    (${dropdown.project.create.project.schedule.newactivity})[${index}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${label.project.create.project.schedule.newactivity}    Update Dynamic Value    ${label.project.create.schedule.activity}    ${activity}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.project.create.project.schedule.newactivity}    ${MEDIUM_WAIT}    ${activity} is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${label.project.create.project.schedule.newactivity}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${document_no}'!='none'
            ${dropdown.project.create.schedule.newdocument_no}    Update Dynamic Values    ${dropdown.project.create.schedule.document_no}    ${entity}    ${task_type}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    (${dropdown.project.create.schedule.newdocument_no})[${index}]    ${MEDIUM_WAIT}    Document dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
            Click Element In VLMS    (${dropdown.project.create.schedule.newdocument_no})[${index}]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Element In VLMS    ${label.project.document.selection.first.value}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ELSE
        ${dropdown.project.create.project.schedule.new.activity}    Update Dynamic Values    ${dropdown.project.create.schedule.activity}    ${entity}    ${task_type}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${dropdown.project.create.project.schedule.new.activity}    ${MEDIUM_WAIT}    Activity is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${dropdown.project.create.project.schedule.new.activity}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${label.project.create.project.schedule.new.activity}    Update Dynamic Value    ${label.project.create.schedule.activity}    ${activity}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.project.create.project.schedule.new.activity}    ${MEDIUM_WAIT}    ${activity} is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${label.project.create.project.schedule.new.activity}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${document_no}'!='none'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${dropdown.project.create.schedule.newdocument}    Update Dynamic Values    ${dropdown.project.create.schedule.document_no}    ${entity}    ${task_type}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    ${dropdown.project.create.schedule.newdocument}    ${MEDIUM_WAIT}    Dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${dropdown.project.create.schedule.newdocument}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Element In VLMS    ${label.project.document.selection.first.value}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot     

Get Start Date And End Date In Schedule Project Screen
    [Documentation]    This keyword is used to get the start date from the schedule page and get end date by adding duration of days to start date
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Apply
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${actual_start_date}    Get Element Attribute    ${label.project.create.schedule.calendar.date}    Value
    ${START_DATE}    Set Variable    ${actual_start_date}
    Set Suite Variable    ${START_DATE}
    ${splitted_start_date}    Split String    ${START_DATE}    /
    ${expected_start_date}    Set Variable    ${splitted_start_date}[2]/${splitted_start_date}[1]/${splitted_start_date}[0]
    ${expected_start_date}    Convert To String    ${expected_start_date}
    ${entities_count}    Get Element Count    ${label.project.create.deliverables.entity}
    ${expected_end_dates}    Create List
    FOR    ${count}    IN RANGE    1    ${entities_count}
        ${updated_count}    Evaluate    ${count}+1
        ${updated_count}    Convert To String    ${updated_count}
        ${label.project.create.schedule.newduration_days}    Update Dynamic Value    ${label.project.create.schedule.duration_days}    ${updated_count}
        ${duration_day}    Get Element Attribute    ${label.project.create.schedule.newduration_days}    Value
        ${expected_end_date}   Add Time To Date    ${expected_start_date}    ${duration_day}days    result_format=%d/%m/%Y
        ${expected_end_date}    Convert To String    ${expected_end_date}
        Append To List    ${expected_end_dates}    ${expected_end_date}
    END
    Set Test Variable    ${EXPECTED_END_DATES}

Verify Start Date And End Date In Schedule Project Screen
    [Documentation]    This keyword is used to Verify start date and end date based on given duration days
    Get Start Date And End Date In Schedule Project Screen
    ${entities_count}    Get Element Count    ${label.project.create.deliverables.entity}
    FOR    ${entity_count}    IN RANGE    0    ${entities_count}-1
        ${updated_count}    Evaluate    ${entity_count}+2
        ${updated_count}    Convert To String    ${updated_count}
        ${label.project.create.schedule.newstart_date}    Update Dynamic Value    ${label.project.create.schedule.start_date}    ${updated_count}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${actual_start_date}    Get Element Attribute    ${label.project.create.schedule.newstart_date}    Value
        ${actual_start_date}    Convert To String    ${actual_start_date}
        Verify String Should Be Equal    ${START_DATE}    ${actual_start_date}
        ${label.project.create.schedule.newend_date}    Update Dynamic Value    ${label.project.create.schedule.end_date}    ${updated_count}
        ${actual_end_date}    Get Element Attribute    ${label.project.create.schedule.newend_date}    Value
        ${actual_end_date}    Convert To String    ${actual_end_date}
        Verify String Should Be Equal    ${expected_end_dates}[${entity_count}]    ${actual_end_date}
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Enter Details And Submit Project Schedule
    [Arguments]    ${project_data}
    [Documentation]    This keyword is used to enter all details in Project Schedule
    Enter Schedule Details    ${project_data}
    Run Keyword And Continue On Failure    Verify Start Date And End Date In Schedule Project Screen
    IF    'ApprovalRequired' in ${project_data}    Select Value For Radio Button    radio    ${project_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${project_data}    Select Value From Dropdown    drWorkflow    ${project_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${project_data}    Select Value From Dropdown    drworkflowoption    ${project_data}[RouteFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${project_data}    Enter Comments/Description    txtComments    ${project_data}[Comments]
    Select Submit/Reset Button    ${project_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${project_data}[ApprovalRequired]'=='rbtNwork'
        ${EXPECTED_SUCCESS_MSG}    Set Variable    ${PROJECT_NAME} project ${PROJECT_ID} has been created
        Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    ELSE
        ${EXPECTED_SUCCESS_MSG}    Set Variable    ${PROJECT_NAME} project ${PROJECT_ID} has been routed for ${project_data}[RouteFor]
        Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    END

Project_Review
    [Arguments]    ${Project_data}
    Login to Application    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Navigate To Module Tab    Project    Review    Project    Select Project to Review
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Document    ${PROJECT_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Accept Button And Accept The Popup    Review Project has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.reviewcomplete.project.review.project}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Reviewed' in ${Project_data}    Select Checkbox    ${checkbox.content.assign.authoring.peer_review_completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${ProjectName} project ${PROJECT_ID} has been Reviewed
    Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    Verify Document Is Routed For Peer Review/Review/Approval    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Route_to_Approval
    [Arguments]    ${Project_data}
    Login to Application    ${USER}   ${USER_PASSWORD}
    Navigate To Module Tab    Project    Create    Project    Select Project
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Document    ${PROJECT_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Project Deliverables Screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Project Phase Screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Project Schedule Screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${project_data}    Select Value From Dropdown    drworkflowoption    Approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${ProjectName} project ${PROJECT_ID} has been routed for Approval
    Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    Verify Document Is Routed For Peer Review/Review/Approval    ${USER}    ${USER_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Approve_Project
    [Arguments]    ${Project_data}
    Login to Application    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Module Tab    Project    Approve    Project    Select Project to Approve
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Document    ${PROJECT_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Accept Button And Accept The Popup    Approve Project has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${radio.ApproveYes.Project.Approve.Project}    ${MEDIUM_WAIT}
    Scroll Element Into View    ${radio.ApproveYes.Project.Approve.Project}
    Click Element In VLMS    ${radio.ApproveYes.Project.Approve.Project}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${ProjectName} project ${PROJECT_ID} has been approved
    Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    Verify Document Is Routed For Peer Review/Review/Approval    ${APPROVER}    ${APPROVER_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Author_External
    [Arguments]    ${PROJECT_ID}
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Module Tab    Content    Author    External Document    Select Document to Author
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Document    ${PROJECT_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${content_author_data}    Read TestData From Excel    TC_09    Author
    Wait Until Element Is Visible    ${label.docnumber.content.author.externaldocument}
    ${doc_id}    Get Text    ${label.docnumber.content.author.externaldocument}
    Enter Details And Submit In Upload Document Authored Externally    ${content_author_data}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    IF    '${content_author_data}[ApprovalRequired]'=='rdoNo'
        ${EXPECTED_SUCCESS_MSG}    Set Variable    ${content_author_data}[CT] document ${doc_id} for ${content_author_data}[EntityName] has been Approved
        Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    ELSE
        ${EXPECTED_SUCCESS_MSG}    Set Variable    ${content_author_data}[CT] document ${doc_id} for ${content_author_data}[EntityName] has been routed for ${content_author_data}[RouteFor]
        Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    END
    Verify Document Is Routed For Peer Review/Review/Approval    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${EXPECTED_SUCCESS_MSG}    

Project_Updation
    Login To VLMS Application    ${BASE_URL}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Module Tab    Project    Update    Project    Select Project
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Document    ${PROJECT_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${img.phase.project.update.project}
    Click Element In VLMS    ${img.phase.project.update.project}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${linktext.phase.project.update.project}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.project.update.project}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.project.update.project}
    Wait Until Element Is Visible    ${button.project.update.project.uploaddocument}    ${MEDIUM_WAIT}
    Enter Text In Mandatory Fields    valno    ${PROJECT_ID}
    Enter Text In Mandatory Fields    Attachments    Attachment
    Enter Text In Mandatory Fields    Percentage    100
    Click Element In VLMS    ${button.project.update.project.uploaddocument}
    Upload External Document And Verify Success Message    ${OUTPUT_FILE}
    Wait Until Element Is Visible    ${radio.documentcompleted.project.update.project}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${radio.documentcompleted.project.update.project}
    Select Submit/Reset Button    ADD1
    Select Submit/Reset Button    Save
    Verify Confirmation Popup    Attachment Saved    btnMessageOk
    Unselect Frame
    Wait Until Element Is Visible    ${button.close.project.update.project}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.close.project.update.project}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Assign_Project_Summary
    [Arguments]    ${Projectdata}    ${login_user}    ${login_password}
    ${ProjectName}    Get Text    ${label.assign_doc.default_project_name}
    Set Suite Variable    ${ProjectName}
    Input Text    ${textbox.project.assign.summary.summarytitle}       ${Projectdata}[SummaryTitle]
    ${SummaryTitle}    Set Variable    ${Projectdata}[SummaryTitle]
    Set Suite Variable    ${SummaryTitle}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Mouse Over    ${label.targetdate.project.assign.summary}
    Wait Until Time    2
    Wait Until Element Is Visible    ${icon.calendar.project.assign.summary}    ${MEDIUM_WAIT}
    Click Calendar Icon In Vlms    ${icon.calendar.project.assign.summary}
    Select Target Date    ${project_data}[DateType]    WebDateChooser1    WebDateChooser1_DrpPnl_Calendar1_506    WebDateChooser1_DrpPnl_Calendar1_504    ${project_data}[Year]    ${project_data}[Month]    ${project_data}[Date]
    Select Value From Dropdown with first value    ddTemplate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${Projectdata}[ApprovalRequired]'=='rbtnSummaryNo'
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Click Element In VLMS    ${radio.approveyes.project.assign.summary}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown    ddlWorkflow    ${Projectdata}[WorkFlow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${Project_data}[SummaryTitle] project summary for ${ProjectName} project ${PROJECT_ID} has been Assigned
    Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    Verify Document Is Routed For Peer Review/Review/Approval    ${login_user}    ${login_password}    ${EXPECTED_SUCCESS_MSG}

Author_Project_Summary
    [Arguments]    ${Project_data}    ${login_user}    ${login_password}
    Wait Until Element Is Clickable And Click    ${tab.project.author.projectsummary}    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${ProjectSummaryID}    Get Text    ${label.assign_doc.default_project_summary_id}
    Set Suite Variable    ${ProjectSummaryID}
    IF    '${Project_data}[CheckinRequired]' == 'rbtnConfirmYes'
        Checkout Document
        Select Frame    ${iframe.framecontent}
        Checkin Document for Project Summary    ${DOWNLOADS_FOLDER}\\${ProjectSummaryID}.docx
    END
    Navigate To Page Title Tab    Author Project Summary
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${Project_data}[ApprovalRequired]' == 'rbtnSummaryYes'
        Select Value From Dropdown with Text    ddlRouteTo    ${Project_data}[Routefor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${EXPECTED_SUCCESS_MSG}    Set Variable    ${SummaryTitle} project summary for ${ProjectName} project ${PROJECT_ID} has been routed for ${Project_data}[Routefor]
        Set Test Variable    ${EXPECTED_SUCCESS_MSG}
        Verify Document Is Routed For Peer Review/Review/Approval    ${login_user}    ${login_password}    ${EXPECTED_SUCCESS_MSG}
        IF    '${Project_data}[Routefor]' == 'Review'
            Logout From VLMS Application
            Review_project_Summary    ${Project_data}
            Route_Approval_Project_Summary    ${Project_data}
            Approve_project_Summary    ${Project_data}
        ELSE
            Logout From VLMS Application
            Approve_project_Summary    ${Project_data}
        END
    ELSE
        # Select Value From Dropdown    ddlUser    ${Project_data}[Reviewer]
        # Enter Text In Mandatory Fields    Days    5
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${EXPECTED_SUCCESS_MSG}    Set Variable    ${SummaryTitle} project summary for ${ProjectName} project ${PROJECT_ID} has been Approved
        Set Test Variable    ${EXPECTED_SUCCESS_MSG}
        Verify Document Is Routed For Peer Review/Review/Approval    ${login_user}    ${login_password}    ${EXPECTED_SUCCESS_MSG}
        Logout From VLMS Application
    END

Review_project_Summary
    [Arguments]    ${Project_data}
    Login To VLMS    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Wait Until Progressbar    ${MEDIUM_WAIT}
    Navigate To Module Tab    Project    Review    Project Summary    Review Project Summary
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Document    ${PROJECT_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Accept Button And Accept The Popup    Review Project Summary has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Review Project Summary
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.assign.authoring.peer_review_completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${SummaryTitle} project summary for ${ProjectName} project ${PROJECT_ID} has been Reviewed
    Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    Verify Document Is Routed For Peer Review/Review/Approval    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Route_Approval_Project_Summary
    [Arguments]    ${Project_data}
    Login To VLMS     ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Project    Author    Project Summary    Select Project Summary
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Document    ${PROJECT_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Author Project Summary
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlRouteTo    Approval 
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${SummaryTitle} project summary for ${ProjectName} project ${PROJECT_ID} has been routed for approval
    Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    Verify Document Is Routed For Peer Review/Review/Approval    ${USER}    ${USER_PASSWORD}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Approve_project_Summary
    [Arguments]    ${Project_data}
    Login To VLMS    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Module Tab    Project    Approve    Project Summary    Select Project Summary to Approve
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Document    ${PROJECT_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Accept Button And Accept The Popup    Approve Project Summary has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Approve Project Summary
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${radio.approveyes.project.approve.projectsummary}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${expected_message}    Set Variable    ${SummaryTitle} project summary for ${ProjectName} project ${PROJECT_ID} has been Approved
    Verify Document Is Routed For Peer Review/Review/Approval    ${APPROVER}    ${APPROVER_PASSWORD}    ${expected_message}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Enter Details to Create Project
    [Arguments]    ${Project_data}
    Enter Details In Define Project Screen    ${Project_data}
    Verify Selected Entities    ${Project_data}[Entities]
    Verify Project ID
    Navigate To Project Deliverables Screen
    Enter Details In Project Deliverables Screen    ${Project_data}
    Navigate To Project Phase Screen
    Enter Details In Project Phase Screen for Regression    ${Project_data}
    IF    '${Project_data}[AttachmentRequired]' == 'Yes'
        Select The Section    Additional Information
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Add Attachments
        Verify Success Message For Attachments
    END
    Navigate To Project Schedule Screen
    Enter Details And Submit Project Schedule for Regression    ${Project_data}

Enter Details to Create Project for Regression
    [Arguments]    ${Project_data}    ${Entities}
    Enter Details In Define Project Screen for Regression    ${Project_data}    ${Entities}
    Verify Selected Entities    ${Entities}
    Verify Project ID
    Navigate To Project Deliverables Screen
    Enter Details In Project Deliverables Screen for Regresion    ${Project_data}    ${Entities}
    Navigate To Project Phase Screen
    Enter Details In Project Phase Screen for Regression    ${Project_data}
    IF    '${Project_data}[AttachmentRequired]' == 'Yes'
        Select The Section    Additional Information
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Add Attachments
        Verify Success Message For Attachments
    END
    Navigate To Project Schedule Screen
    Enter Details And Submit Project Schedule for Regression    ${Project_data}

Submit and Complete Review/Approval Process
    [Arguments]    ${Project_data}    ${login_user}    ${login_password}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${EXPECTED_SUCCESS_MSG}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application
    IF    '${Project_data}[ApprovalRequired]' == 'rbtYwork'
        IF    '${Project_data}[RouteFor]' == 'Review'
            Project_Review    ${Project_data}
            Route_to_Approval    ${Project_data}
            Approve_Project    ${Project_data}
        ELSE
            Approve_Project    ${Project_data}
        END
    END

Enter Details In Project Phase Screen for Regression
    [Arguments]    ${project_data}
    [Documentation]    This keyword is used to enter details in the project phase screen
    # Copy Entity In Phases Of Project Deliverables    ${project_data}[AddedEntity]    ${project_data}[AddedTaskType]
    Select Phase For Entities In Project Phase Screen for Regression    ${project_data}
    # Remove Entity In Phases Of Project Deliverables    ${project_data}[RemovedEntity]    ${project_data}[RemovedTaskType]    ${project_data}[Comments]
    Select Value For Radio Button    radio    ${project_data}[SummaryRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Project Manager And Authors/Executors    ${project_data}

Enter Details And Submit Project Schedule for Regression
    [Arguments]    ${project_data}
    [Documentation]    This keyword is used to enter all details in Project Schedule
    Enter Schedule Details    ${project_data}
    Run Keyword And Continue On Failure    Verify Start Date And End Date In Schedule Project Screen
    IF    'ApprovalRequired' in ${project_data}    Select Value For Radio Button    radio    ${project_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${project_data}[ApprovalRequired]'=='rbtYwork'
        IF    'WorkFlow' in ${project_data}    Select Value From Dropdown    drWorkflow    ${project_data}[WorkFlow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'RouteFor' in ${project_data}    Select Value From Dropdown    drworkflowoption    ${project_data}[RouteFor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Comments' in ${project_data}    Enter Comments/Description    txtComments    ${project_data}[Comments]
    Select Submit/Reset Button    ${project_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${project_data}[ApprovalRequired]'=='rbtNwork'
        ${EXPECTED_SUCCESS_MSG}    Set Variable    ${PROJECT_NAME} project ${PROJECT_ID} has been created
        Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    ELSE
        ${EXPECTED_SUCCESS_MSG}    Set Variable    ${PROJECT_NAME} project ${PROJECT_ID} has been routed for ${project_data}[RouteFor]
        Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    END

Search And Select The Value From The Project Section
    [Arguments]    ${value}    ${content_type}
    [Documentation]    It is used to Search for given Value and select it from the section
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Search    ${value}
    Wait Until Element Is Visible    ${icon.content.section.search_icon}
    Click Element In VLMS    ${icon.content.section.search_icon}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.content.projectsection.search.value}    Update Dynamic Values    ${label.content.projectsection.search.doc_no}    ${content_type}    ${value}
    Wait Until Element Is Visible    ${label.content.projectsection.search.value}    ${MEDIUM_WAIT}    ${value} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.content.projectsection.search.value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Complete Project Deliverable for Predecessor Task External Authoring(Finish-to-Finish)
    [Arguments]    ${project_data}    ${projectID}    ${content_author_data}    ${login_user}    ${login_password}
    [Documentation]    This keyword is used to enter all details in Project Schedule
    Verify Successor Can Able to Finish The Successor Task Before Predecessor(Authoring)    ${projectID}    ${content_author_data}    ${project_data}    ${login_user}    ${login_password}
    Authoring External Document Coming Through Project    ${projectID}    ${content_author_data}    ${project_data}    ${login_user}    ${login_password}    ${project_data}[Predecessor]
    Authoring External Document Coming Through Project    ${projectID}    ${content_author_data}    ${project_data}    ${login_user}    ${login_password}    ${project_data}[Successor]

Complete Project Deliverable for Predecessor Task External Authoring(Finish-to-Start)
    [Arguments]    ${project_data}    ${projectID}    ${content_author_data}    ${login_user}    ${login_password}
    [Documentation]    This keyword is used to enter all details in Project Schedule
    Verify Successor Can Able to Start The Successor Task Before Predecessor(Authoring)    ${projectID}    ${project_data}
    Authoring External Document Coming Through Project    ${projectID}    ${content_author_data}    ${project_data}    ${login_user}    ${login_password}    ${project_data}[Predecessor]
    Authoring External Document Coming Through Project    ${projectID}    ${content_author_data}    ${project_data}    ${login_user}    ${login_password}    ${project_data}[Successor]

Complete Project Deliverable for Predecessor Task External Authoring(Start-to-Finish)
    [Arguments]    ${project_data}    ${projectID}    ${content_author_data}    ${login_user}    ${login_password}
    [Documentation]    This keyword is used to enter all details in Project Schedule
    Verify Successor Can Able to Finish The Successor Task Before Predecessor(Authoring)    ${projectID}    ${content_author_data}    ${project_data}    ${login_user}    ${login_password}
    Authoring External Document Coming Through Project    ${projectID}    ${content_author_data}    ${project_data}    ${login_user}    ${login_password}    ${project_data}[Predecessor]
    Authoring External Document Coming Through Project    ${projectID}    ${content_author_data}    ${project_data}    ${login_user}    ${login_password}    ${project_data}[Successor]

Complete Project Deliverable for Predecessor Task External Authoring(Start-to-Start)
    [Arguments]    ${project_data}    ${projectID}    ${content_author_data}    ${login_user}    ${login_password}
    [Documentation]    This keyword is used to enter all details in Project Schedule
    Verify Successor Can Able to Start The Successor Task Before Predecessor(Authoring)    ${projectID}    ${project_data}
    Authoring External Document Coming Through Project    ${projectID}    ${content_author_data}    ${project_data}    ${login_user}    ${login_password}    ${project_data}[Predecessor]
    Authoring External Document Coming Through Project    ${projectID}    ${content_author_data}    ${project_data}    ${login_user}    ${login_password}    ${project_data}[Successor]

Verify Successor Can Able to Start The Successor Task Before Predecessor(Authoring)
    [Arguments]    ${projectID}    ${project_data}
    [Documentation]    This keyword is used to enter all details in Project Schedule
    Navigate To Module Tab    Content    Author    External Document    Select Document to Author
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Project Section    ${projectID}    ${project_data}[Successor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    must be completed before this document is assigned    ${MEDIUM_WAIT}
    IF    '${status}'=='True'
        Verify Notification Popup    entity ${project_data}[Entities] - ${project_data}[Predecessor] Under Assign must be completed before this document is assigned    val1_btnErrorAlertPopok
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    must be started before this document is assigned    ${MEDIUM_WAIT}
    IF    '${status}'=='True'
        Verify Notification Popup    entity ${project_data}[Entities] - ${project_data}[Predecessor] Under Assign must be started before this document is assigned    val1_btnErrorAlertPopok
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Verify Successor Can Able to Finish The Successor Task Before Predecessor(Authoring)
    [Arguments]    ${projectID}    ${content_author_data}    ${project_data}    ${login_user}    ${login_password}
    [Documentation]    This keyword is used to enter all details in Project Schedule
    Navigate To Module Tab    Content    Author    External Document    Select Document to Author
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Project Section    ${projectID}    ${project_data}[Successor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Get Entity ID
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DocumentTitle' in ${content_author_data}    Enter Text In Mandatory Fields    DocumentTitle    ${content_author_data}[DocumentTitle]
    IF    'Description' in ${content_author_data}    Enter Text In Mandatory Fields    Description    ${content_author_data}[Description]
    IF    'TargetDateType' in ${content_author_data}
        Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
        Select Target Date    ${content_author_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${content_author_data}[Year]    ${content_author_data}[Month]    ${content_author_data}[Date]
    END
    IF    'FileName' in ${content_author_data}    Upload External Document And Verify Success Message    ${content_author_data}[FileName]
    IF    'OriginalAuthor' in ${content_author_data}    Select Original Author    ${content_author_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ConfirmRoute' in ${content_author_data}    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApprovalRequired' in ${content_author_data}    Select Value For Radio Button    check    ${content_author_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${content_author_data}    Enter Comments/Description    txtComments    ${content_author_data}[Comments]
    IF    'Button' in ${content_author_data}    Select Submit/Reset Button    ${content_author_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    must be completed before this document is submitted    ${SHORT_WAIT}
    IF    '${status}'=='True'
        Verify Notification Popup    entity ${project_data}[Entities] - ${project_data}[Predecessor] Under Assign must be completed before this document is submitted    val1_btnErrorAlertPopok
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    ${status_start}    Run Keyword And Return Status    Wait Until Page Contains    must be started before this document is submitted    ${SHORT_WAIT}
    IF    '${status_start}'=='True'
        Verify Notification Popup    entity ${project_data}[Entities] - ${project_data}[Predecessor] Under Assign must be started before this document is submitted    val1_btnErrorAlertPopok
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Authoring External Document Coming Through Project
    [Arguments]    ${projectID}    ${content_author_data}    ${project_data}    ${login_user}    ${login_password}    ${content_type}
    [Documentation]    This keyword is used to enter all details in Project Schedule
    Navigate To Module Tab    Content    Author    External Document    Select Document to Author
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Project Section    ${projectID}    ${content_type}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Get Entity ID
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    IF    'DocumentTitle' in ${content_author_data}    Enter Text In Mandatory Fields    DocumentTitle    ${content_author_data}[DocumentTitle]
    IF    'Description' in ${content_author_data}    Enter Text In Mandatory Fields    Description    ${content_author_data}[Description]
    IF    'TargetDateType' in ${content_author_data}
        Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
        Select Target Date    ${content_author_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${content_author_data}[Year]    ${content_author_data}[Month]    ${content_author_data}[Date]
    END
    IF    'FileName' in ${content_author_data}    Upload External Document And Verify Success Message    ${content_author_data}[FileName]
    IF    'OriginalAuthor' in ${content_author_data}    Select Original Author    ${content_author_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ConfirmRoute' in ${content_author_data}    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApprovalRequired' in ${content_author_data}    Select Value For Radio Button    check    ${content_author_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${content_author_data}    Enter Comments/Description    txtComments    ${content_author_data}[Comments]
    IF    'Button' in ${content_author_data}    Select Submit/Reset Button    ${content_author_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Do you want to proceed?    ${SHORT_WAIT}
    IF    '${status}'=='True'
        ${button_status}    Run Keyword And Return Status    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnDevelopmentAlertOk
        IF    '${button_status}'=='False'    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnAuthoringOk
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Notification Popup    ${content_type} document ${ENTITY_ID} for ${project_data}[Entities] - ${entity_no} has been Approved    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate to Assign Project Summary
    [Arguments]    ${projectID}
    Navigate To Module Tab    Project    Assign    Project Summary    Project Summary Assignment
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Document    ${projectID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate to Author Project Summary
    [Arguments]    ${projectID}
    Navigate To Module Tab    Project    Author    Project Summary    Select Project Summary
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Document    ${projectID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Checkin Document for Project Summary
    [Arguments]    ${file_path}
    [Documentation]    It is used to checkin the document
    Navigate To Page Title Tab    Author Project Summary
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll Element Into View    ${button.execution.assign.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Choose File    ${textbox.attachments.browse.input}    ${file_path}
    Wait Till Loading Icon Is Invisible    ${label.document.attachments.add.upload_attachment.status}
    Verify Notification Popup    Uploaded Successfully    btnConfirmOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${link.content.author.external_document.check_in}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Project Status
    [Arguments]    ${entity}    ${doc_id}    ${expected}
    [Documentation]    It is used to Verify Project status
    ${updated.button.common.btn_name.contains}    Update Dynamic Value    ${button.common.btn_name.contains}    ${entity}
    Wait Until Element Is Visible    ${updated.button.common.btn_name.contains}    ${MEDIUM_WAIT}
    Javascript Click    ${updated.button.common.btn_name.contains}
    Select Frame    ${iframe.home.inventory_details}
    Wait Until Element Is Visible    ${label.home.inventory.entity.details}    ${MEDIUM_WAIT}    Status is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${updated.label.home.inventory.entity.status}    Update Dynamic Value    ${label.home.inventory.entity.status}    ${doc_id}
    Scroll Element Into View    ${updated.label.home.inventory.entity.status}
    ${actual_status}    Get Text    ${updated.label.home.inventory.entity.status}
    Verify String Should Be Equal    ${actual_status}    ${expected}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Unselect Frame
    Select Frame    ${iframe.framecontent}

Verify Project Summary Details
    [Arguments]    ${summary_data}    ${doc_id}
    [Documentation]    It is used to Verify Project Summary Details
    Select Frame    ${iframe.home.inventory_details}
    ${updated.label.home.inventory.entity.document_number}    Update Dynamic Value    ${label.home.inventory.entity.document_number}    ${doc_id}
    Click Element In VLMS    ${updated.label.home.inventory.entity.document_number}
    Unselect Frame
    Select Frame    ${iframe.library_frame.screen}
    Wait Until Element Is Visible    ${label.home.inventory.entity.status.project.details}    ${MEDIUM_WAIT}
    Wait Until Element Is Visible    ${label.home.inventory.entity.status.project.AuditTrial}    ${MEDIUM_WAIT}
    Scroll Element Into View    ${label.home.inventory.entity.status.project.AuditTrial}
    Select The Section    Additional Information
    IF    "AdditionalInfoTabs" in ${summary_data}
        @{split_tabs}    Split String    ${summary_data}[AdditionalInfoTabs]    ,
        FOR    ${tab}    IN    @{split_tabs}
            ${update.label.home.inventory.entity.status.project.AuditTrial.tabs}    Update Dynamic Value    ${label.home.inventory.entity.status.project.AuditTrial.tabs}    ${tab}
            Element Should Be Visible    ${update.label.home.inventory.entity.status.project.AuditTrial.tabs}
        END
    END
    Click Element In VLMS    ${button.home.inventory.entity.status.projectsummary}
    Wait Until Element Is Visible    ${label.home.inventory.entity.status.projectsummary.details}    ${MEDIUM_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Unselect Frame
    Click Element In VLMS    ${label.non-executable.Rows.Close.Icon}
    Select Frame    ${iframe.framecontent}

Navigate To Edit Project Screen
    [Arguments]    ${project_id}
    [Documentation]    This keyword is used to navigate to the Edit Project screen
    Navigate To Module Tab    Project    Edit    Project    Select Project to Edit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Document    ${project_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.project.create.project_id}    ${MEDIUM_WAIT}    Define Project screen is not visible after waiting for ${MEDIUM_WAIT} seconds

Enter And Submit Details to Edit Project
    [Arguments]    ${Project_data}    ${login_user}    ${login_password}
    [Documentation]    This keyword is used to enter details to the Edit Project screen
    Wait Until Element Is Visible    ${textbox.project.create.project_name}    ${MEDIUM_WAIT}    Project textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select Value For Radio Button    Status    rbtnEdit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EditProjectName' in ${project_data}    Input Text    ${textbox.project.create.project_name}    ${project_data}[EditProjectName]
    ${PROJECT_NAME}    Set Variable    ${project_data}[EditProjectName]
    Set Suite Variable    ${PROJECT_NAME}
    Navigate To Project Deliverables Screen
    Navigate To Project Phase Screen
    Navigate To Project Schedule Screen
    Enter Comments/Description    txtComments    ${project_data}[EditComments]
    Select Submit/Reset Button    ${project_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EDIT_PROJECT_ID}    Get Text    ${label.confirmation.message.edit.projectID}
    Set Suite Variable    ${EDIT_PROJECT_ID}
    Verify Confirmation Popup    ${PROJECT_NAME} project ${EDIT_PROJECT_ID} has been edited    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter And Submit Details to Deactivate Project
    [Arguments]    ${Project_data}    ${login_user}    ${login_password}
    [Documentation]    This keyword is used to enter details to the deactivate Project screen
    Wait Until Element Is Visible    ${textbox.project.create.project_name}    ${MEDIUM_WAIT}    Project textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select Value For Radio Button    Status    rbtnDeactivate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Project Deliverables Screen
    Navigate To Project Phase Screen
    Navigate To Project Schedule Screen
    Enter Comments/Description    txtComments    ${project_data}[DeactivateComments]
    Select Submit/Reset Button    ${project_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${PROJECT_NAME} project ${EDIT_PROJECT_ID} has been deactivated    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter And Submit Details to Activate Project
    [Arguments]    ${Project_data}    ${login_user}    ${login_password}
    [Documentation]    This keyword is used to enter details to the activate Project screen
    Wait Until Element Is Visible    ${textbox.project.create.project_name}    ${MEDIUM_WAIT}    Project textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    Navigate To Project Deliverables Screen
    Navigate To Project Phase Screen
    Navigate To Project Schedule Screen
    Enter Comments/Description    txtComments    ${project_data}[ActivateComments]
    Select Submit/Reset Button    Activate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${PROJECT_NAME} project ${EDIT_PROJECT_ID} has been activated    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter And Submit Details to Terminate Project
    [Arguments]    ${Project_data}    ${login_user}    ${login_password}
    [Documentation]    This keyword is used to enter details to the activate Project screen
    Enter Details to Create Project    ${Project_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${EXPECTED_SUCCESS_MSG}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Edit Project Screen    ${PROJECT_ID}
    Wait Until Element Is Visible    ${textbox.project.create.project_name}    ${MEDIUM_WAIT}    Project textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select Value For Radio Button    Status    rbtnTerminate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Project Deliverables Screen
    Navigate To Project Phase Screen
    Navigate To Project Schedule Screen
    Enter Comments/Description    txtComments    ${project_data}[TerminateComments]
    Select Submit/Reset Button    ${project_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${PROJECT_NAME} project ${PROJECT_ID} has been terminated    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Edit Project Summary Screen
    [Arguments]    ${project_id}
    [Documentation]    This keyword is used to navigate to the Edit Project screen
    Navigate To Module Tab    Project    Edit    Project Summary    Select Project Summary to Edit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Document    ${project_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}

Enter And Submit Details to Edit Project Summary
    [Arguments]    ${Project_data}    ${login_user}    ${login_password}
    [Documentation]    This keyword is used to enter details to the Edit Project Summary screen
    Navigate To Page Title Tab    Edit Active Project Summary
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    edit    rbtnEdit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments/Description    txtComments    ${project_data}[EditComments]
    Select Submit/Reset Button    ${project_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${project_data}[SummaryTitle] project summary for ${PROJECT_NAME} project ${PROJECT_ID} has been edited    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter And Submit Details to Deactivate Project Summary
    [Arguments]    ${Project_data}    ${login_user}    ${login_password}
    [Documentation]    This keyword is used to enter details to the deactivate Project Summary screen
    Navigate To Page Title Tab    Edit Active Project Summary
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    edit    rbtnDeactivate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments/Description    txtComments    ${project_data}[DeactivateComments]
    Select Submit/Reset Button    ${project_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${project_data}[SummaryTitle] project summary for ${PROJECT_NAME} project ${PROJECT_ID} has been deactivated    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter And Submit Details to Activate Project Summary
    [Arguments]    ${Project_data}    ${login_user}    ${login_password}
    [Documentation]    This keyword is used to enter details to the activate Project Summary screen
    Navigate To Page Title Tab    Activate Inactive Project Summary
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments/Description    txtComments    ${project_data}[ActivateComments]
    Select Submit/Reset Button    Activate1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${project_data}[SummaryTitle] project summary for ${PROJECT_NAME} project ${PROJECT_ID} has been activated    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter And Submit Details to Terminate Project Summary
    [Arguments]    ${Project_data}    ${login_user}    ${login_password}
    [Documentation]    This keyword is used to enter details to the activate Project Summary screen
    Navigate To Page Title Tab    Edit Active Project Summary
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    edit    rbtnTerminate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments/Description    txtComments    ${project_data}[TerminateComments]
    Select Submit/Reset Button    ${project_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${project_data}[SummaryTitle] project summary for ${PROJECT_NAME} project ${PROJECT_ID} has been terminated    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Phase For Entities In Project Phase Screen for Regression
    [Arguments]    ${project_data}
    [Documentation]    This keyword is used to select phases of all project task type in project phase screen
    ${entity_and_task_type}    ${duplicated_entity_task_type}    Get Entities And Task Types
    ${entities_count}    Get Length    ${entity_and_task_type}
    ${phase_details}    Set Variable    ${project_data}[Phases]
    ${splitted_phase_details}    Split String    ${phase_details}    ,
    FOR    ${entity_count}    IN RANGE    0    ${entities_count}
        ${splitted1}    Split String    ${entity_and_task_type}[${entity_count}]    &
        ${entity}    Set Variable    ${splitted1}[0]
        ${task_type}    Set Variable    ${splitted1}[1]
        ${task_types}    Get Deliverables    ${project_data}[DeliverableTypes]
        ${expected_task_types}    Combine Lists    ${task_types}    ${ACTUAL_REQUIRED_DELIVERABLES}
        Remove Duplicates    ${expected_task_types}
        ${status}    Run Keyword And Return Status    List Should Contain Value   ${expected_task_types}    ${task_type}
        IF    '${status}'=='True'
            Select Phase In Project Phase    ${entity}    ${task_type}    ${splitted_phase_details}[${entity_count}]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END

Enter Details In Project Deliverables Screen for Regresion
    [Arguments]    ${project_data}    ${Entities}
    [Documentation]    This keyword is used to select and Verify additional deliverables and enter phase details in project deliverables screen
    Select Additional Deliverables For Entities    ${Entities}    ${project_data}[DeliverableTypes]
    ${ACTUAL_REQUIRED_DELIVERABLES}    Get Required Deliverables
    Set Test Variable    ${ACTUAL_REQUIRED_DELIVERABLES}
    Verify Additional Deliverables Added For Entities    ${Entities}    ${project_data}[DeliverableTypes]
    Select And Enter Phase Details In Project Deliverables    ${project_data}

Enter Details to Create CCR Project
    [Arguments]    ${project_data}    ${login_user}    ${login_password}    ${CCR_ENTITY}
    Enter Prerequisite Details In Define Project Screen    ${project_data}
    Verify Project ID
    Navigate To Project Deliverables Screen
    Select And Enter Phase Details In Project Deliverables    ${project_data}
    Select Additional Deliverables For Entities    ${CCR_ENTITY}    ${project_data}[DeliverableTypes]
    @{ACTUAL_REQUIRED_DELIVERABLES}    Create List
    Set Test Variable    @{ACTUAL_REQUIRED_DELIVERABLES}    ${project_data}[Actual_Required_Deliverable]
    Navigate To Project Phase Screen
    Select Project Manager And Authors/Executors    ${project_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Project Schedule Screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Details And Submit Project Schedule for Regression    ${project_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${EXPECTED_SUCCESS_MSG}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
