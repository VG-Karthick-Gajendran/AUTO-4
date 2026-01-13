*** Settings ***
Documentation     This execution resource file has all the execution keywords
Resource          ../../Config/super.resource


*** Keywords ***
# robocop: disable=unnecessary-string-conversion
Navigate To Initiate Execution Page
    [Documentation]    This keyword is used to navigate to the initiate execution page
    Get Login Username
    Get Timezone
    Navigate To Module Tab    Execution    Assign    Execution    Select Execution Task To Assign
    Click Button In VLMS    Initiate
    Wait Until Element Is Visible    ${label.execution.assign.initiate_execution}    ${MEDIUM_WAIT}    Initiate Execution page is not visible after waiting for ${MEDIUM_WAIT} seconds

Select Execution Dropdown
    [Arguments]    ${exception_data}
    [Documentation]    It is used to select execution dropdown
    Unselect Frame
    Click Top Menu Icons    Refresh
    Select Frame    ${iframe.framecontent}
    IF    'Entity' in ${exception_data}    Select Value From Table Dropdown    ${exception_data}[Entity]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ContentType' in ${exception_data}    Select Value From Dropdown    ValidationType    ${exception_data}[ContentType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlMappingList    ${document_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}


Enter Initiate Execution Details
    [Arguments]    ${exception_data}    ${document_no}
    [Documentation]    This keyword is used to enter details in initiate execution page
    IF    'Entity' in ${exception_data}    Select Value From Table Dropdown    ${exception_data}[Entity]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ContentType' in ${exception_data}    Select Value From Dropdown    ValidationType    ${exception_data}[ContentType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Select Value From Dropdown    ddlMappingList    ${document_no}
    IF    '${status}'=='False'    Wait Until Keyword Succeeds    4 min    ${SHORT_WAIT}    Select Execution Dropdown     ${document_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${document_title}    Get Text    ${label.execution.assign.initiate.document_title}
    IF    'AssignNow' in ${exception_data}    Select Value For Radio Button    radio    ${exception_data}[AssignNow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${INITIATE_EXECUTION_SUCCESS_MSG}    Set Variable    ${document_title} Document Execution Task has been initiated
    Set Test Variable    ${INITIATE_EXECUTION_SUCCESS_MSG}

Enter Initiate Execution Details with Document No
    [Arguments]    ${exception_data}    ${document_no}
    [Documentation]    This keyword is used to enter details in initiate execution page
    IF    'Entity' in ${exception_data}    Select Value From Table Dropdown    ${exception_data}[Entity]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ContentType' in ${exception_data}    Select Value From Dropdown    ValidationType    ${exception_data}[ContentType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    #Select Value From Dropdown with Text    ddlMappingList    ${document_no}
    ${status}    Run Keyword And Return Status    Select Value From Dropdown with Text    ddlMappingList    ${document_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${status}'=='False'    Wait Until Keyword Succeeds    4 min    ${SHORT_WAIT}    Select Execution Dropdown    ${exception_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.execution.assign.initiate.document_title}    ${LONG_WAIT}
    ${document_title}    Get Text    ${label.execution.assign.initiate.document_title}
    IF    'AssignNow' in ${exception_data}    Select Value For Radio Button    radio    ${exception_data}[AssignNow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${INITIATE_EXECUTION_SUCCESS_MSG}    Set Variable    ${document_title} Document Execution Task has been initiated
    Set Test Variable    ${INITIATE_EXECUTION_SUCCESS_MSG}
    Set Suite Variable    ${document_no} 


Enter Initiate Execution Details with first Document Number
    [Arguments]    ${exception_data}
    [Documentation]    This keyword is used to enter details in initiate execution page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Entity' in ${exception_data}    Select Value From Table Dropdown    ${exception_data}[Entity]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ContentType' in ${exception_data}    Select Value From Dropdown    ValidationType    ${exception_data}[ContentType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Select Value From Dropdown with first value   ddlMappingList
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${status}'=='False'    Wait Until Keyword Succeeds    4 min    ${SHORT_WAIT}    Select Execution Dropdown        ${document_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.execution.assign.initiate.document_title}
    ${document_title}    Get Text    ${label.execution.assign.initiate.document_title}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AssignNow' in ${exception_data}    Select Value For Radio Button    radio    ${exception_data}[AssignNow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${INITIATE_EXECUTION_SUCCESS_MSG}    Set Variable    ${document_title} Document Execution Task has been initiated
    Set Test Variable    ${INITIATE_EXECUTION_SUCCESS_MSG}
            
Get Execution Task Entity
    [Documentation]    This keyword is used to get execution task entity
    ${ENTITY}    Get Text    ${label.execution.assign.entity_name}
    Set Suite Variable    ${ENTITY}
    ${entity_no}    Get Text    ${label.execution.assign.entity_no}
    ${EXECUTION_TASK_ENTITY}    Set Variable    ${ENTITY} - ${entity_no}
    Set Suite Variable    ${EXECUTION_TASK_ENTITY}

Get Execution Task Entity for Vault manager
    [Documentation]    This keyword is used to get execution task entity
    ${ENTITY}    Get Text    ${label.execution.assign.entity_name}
    Set Suite Variable    ${ENTITY}
    ${entity_no}    Get Text    ${label.execution.assign.entity_no}
    ${Exe_Vault_Entity}    Set Variable    ${ENTITY} (${entity_no})
    Set Suite Variable    ${Exe_Vault_Entity}    

# Get Execution Task Entity for Vault manager
#     [Documentation]    This keyword is used to get execution task entity
#     ${ENTITY}    Get Text    ${label.execution.assign.entity_name}
#     Set Suite Variable    ${ENTITY}
#     ${entity_no}    Get Text    ${label.execution.assign.entity_no}
#     ${Exe_Vault_Entity}    Set Variable    ${ENTITY} (${entity_no})
#     Set Suite Variable    ${Exe_Vault_Entity}    

Navigate To Assign Task Execution Page
    [Arguments]    ${execution_no}
    [Documentation]    This keyword is used to navigate to assign task execution page
    Navigate To Module Tab    Execution    Assign    Execution    Select Execution Task To Assign
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Search And Select The Value From The Section    ${execution_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Assign Execution Task Details
    [Arguments]    ${execution_data}    ${username}
    [Documentation]    This keyword is used to enter details in Assign Execution Task Page
    IF    '${execution_data}[AssignNow]'=='rbtnAssignNo'
        Navigate To Assign Task Execution Page    ${document_no}
    END
    Wait Until Element Is Visible    ${label.execution.assign}    ${MEDIUM_WAIT}    Assign Execution Task screen is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Element Is Visible    ${label.execution.assign.EXECUTION_ID}    ${MEDIUM_WAIT}
    ${execution_id}    Get Text    ${label.execution.assign.EXECUTION_ID}
    Set Suite Variable    ${EXECUTION_ID}
    Get Execution Task Entity
    Get Execution Task Entity for Vault manager
    Click Calendar Icon In Vlms    ${label.execution.assign.calendar}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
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
    ${user}    Set Variable    [${username}]
    ${ASSIGN_EXECUTION_SUCCESS_MSG}    Set Variable    ${execution_data}[ContentType] document execution task ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been Assigned to ${LOGIN_NAME}${user} .
    Set Test Variable    ${ASSIGN_EXECUTION_SUCCESS_MSG}

Enter Assign Execution Task Details Through Project Grid
   [Arguments]    ${execution_data}    ${username}
   [Documentation]    This keyword is used to enter details in Assign Execution Task Page
   Wait Until Element Is Visible    ${label.execution.assign}    ${MEDIUM_WAIT}    Assign Execution Task screen is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Element Is Visible    ${label.execution.assign.EXECUTION_ID}    ${MEDIUM_WAIT}
    ${execution_id}    Get Text    ${label.execution.assign.EXECUTION_ID}
    Set Suite Variable    ${EXECUTION_ID}
    Get Execution Task Entity
    Get Execution Task Entity for Vault manager
    Click Calendar Icon In Vlms    ${label.execution.assign.calendar}
    Select Custom Date From Calendar    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${execution_data}[Year]    ${execution_data}[Month]    ${execution_data}[Date]
    IF    'GroupAssignment' in ${execution_data}    Select Value For Radio Button    radio    ${execution_data}[GroupAssignment]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EsignRequired' in ${execution_data}    Select Value For Radio Button    radio    ${execution_data}[EsignRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${execution_data}    Select Value From Dropdown    ddWorkFlow    ${execution_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AssignExecutionComment' in ${execution_data}    Enter Comments/Description    txtComments    ${execution_data}[AssignExecutionComment]
    Wait Until Element Is Clickable And Click    ${button.execution.assign.submit}    10
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${user}    Set Variable    [${username}]
    ${ASSIGN_EXECUTION_SUCCESS_MSG}    Set Variable    ${execution_data}[ContentType] document execution task ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been Assigned to ${LOGIN_NAME}${user} .
    Set Test Variable    ${ASSIGN_EXECUTION_SUCCESS_MSG}        

Verify Document Is Ready To Execute
    [Documentation]    It is used to verify the document is ready to execute
    Click Using Javascript    ${label.execution.execute.electronic_execution.alert}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${EXECUTION_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    lblreviewed    ${MEDIUM_WAIT}

Enter Task Details And Navigate To Task Details
    [Arguments]    ${execution_data}
    [Documentation]    This keyword is used to enter the task details and navigate to electronic execution
    Select The Section    Electronic Execution Tasks
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Search And Select The Value From The Section    ${EXECUTION_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status     Wait Until Element Is Visible    lblreviewed
    IF    '${status}'=='False'    Wait Until Keyword Succeeds    ${PDF_LOADING_TIME}    10    Verify Document Is Ready To Execute
    IF    'SplitExecution' in ${execution_data}    Select Value For Radio Button    radio    ${execution_data}[SplitExecution]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}    

Enter Task Details And Navigate To Electronic Execution
    [Arguments]    ${execution_data}
    [Documentation]    This keyword is used to enter the task details and navigate to electronic execution
    # Select The Section    Electronic Execution
    Search And Select The Value From The Section    ${EXECUTION_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SplitExecution' in ${execution_data}    Select Value For Radio Button    radio    ${execution_data}[SplitExecution]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}    
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${status}    Run Keyword And Return Status     Wait Until Element Is Visible    lblreviewed
    IF    '${status}'=='False'    Wait Until Keyword Succeeds    ${PDF_LOADING_TIME}    10    Verify Document Is Ready To Execute
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Electronic Execution
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Row No
    [Arguments]    ${row_no}
    [Documentation]    This keyword is used to enter row number
    Wait Until Element Is Visible    ${textbox.execution.execute.electronic_execution.row}    ${MEDIUM_WAIT}
    wait until time    2
    Clear Text Field    ${textbox.execution.execute.electronic_execution.row}
    Input Text    ${textbox.execution.execute.electronic_execution.row}    ${row_no}
    wait until time    1
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.go}    ${MEDIUM_WAIT}
    Mouse Over    ${label.execution.execute.electronic_execution.go}
    wait until time    2
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.go}    ${LONG_WAIT}
    Click Element In VLMS    ${label.execution.execute.electronic_execution.go}

Click Execution Status
    [Arguments]    ${execution_status}
    [Documentation]    This keyword is used to click execution status
    ${button.execution.execute.electronic_execution.newstatus}    Update Dynamic Value    ${button.execution.execute.electronic_execution.status}    ${execution_status}
    Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.newstatus}    ${MEDIUM_WAIT}    ${execution_status} button is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Clickable And Click    ${button.execution.execute.electronic_execution.newstatus}    10

Enter Execution Actual Result
    [Arguments]    ${frame_locator}    ${input_locator}    ${actual_result}
    [Documentation]    This keyword is used to enter execution actual result
    Wait Until Element Is Visible    ${frame_locator}    ${MEDIUM_WAIT}
    Select Frame    ${frame_locator}
    # Wait Until Element Is Visible    ${input_locator}    ${MEDIUM_WAIT}
    ${text}    Get Text    ${input_locator}
    IF    '${text}'!=''    Clear Element Text    ${input_locator}
    Press Keys   ${input_locator}    ${actual_result}
    Switch To Parent Frame

Upload Image For Electronic Execution
    [Documentation]    This keyword is used to upload an image to Electronic Execution
    Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.image}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.execution.execute.electronic_execution.image}
    Print Screen
    wait until time    1
    Press Keys    mycanvas    CTRL+v
    Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.image_capture}    ${MEDIUM_WAIT}
    Click Button    ${button.execution.execute.electronic_execution.image_capture}

Verify Uploaded Img In Electronic Execution
    [Arguments]    ${frame_locator}
    [Documentation]    This keyword is used to Verify uploaded image to Electronic Execution under evidence
    Select Frame   ${frame_locator}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.img_evidence}    ${MEDIUM_WAIT}    Img is not uploaded under evidence after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.evidence_cross}    ${MEDIUM_WAIT}    X button is not visible under evidence after waiting for ${MEDIUM_WAIT} seconds
    ${imgs_count}    Get Element Count    ${label.execution.execute.electronic_execution.img_evidence}
    ${IMGS_NAME}    Create List
    IF    ${imgs_count}>1
        FOR    ${count}    IN RANGE    1    ${imgs_count}+1
            ${img_name}    Get Text    (${label.execution.execute.electronic_execution.img_evidence})[${count}]
            Append To List    ${IMGS_NAME}    ${img_name}
        END
    ELSE
        ${img}    Get Text    ${label.execution.execute.electronic_execution.img_evidence}
        Append To List    ${IMGS_NAME}    ${img}
    END
    Set Suite Variable    ${IMGS_NAME}
    Switch To Parent Frame
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Execute And Verify Electronic Execution
    # robocop: disable=too-long-keyword
    [Arguments]    ${login_user}    ${login_password}    ${execution_data}
    [Documentation]    This keyword is used to enter and Verify electronic execution tasks
    Set Test Variable    ${index}    1
    Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution}    ${LONG_WAIT}
    Select Frame    ${iframe.execution.execute.electronic_execution}
    ${splitted_execution_data}    Split String    ${execution_data}[ExecutionData]    |
    ${splitted_execution_data_count}    Get Length    ${splitted_execution_data}
    FOR    ${count}    IN RANGE    0    ${splitted_execution_data_count}
        ${execution_details}    Split String    ${splitted_execution_data}[${count}]    ,
        ${row_no}    Set Variable    ${execution_details}[0]
        ${execution_status}    Set Variable    ${execution_details}[1]
        ${actual_result}    Set Variable    ${execution_details}[2]
        Enter Row No    ${row_no}
        IF    '${execution_status}'=='Pass'
            Click Execution Status    ${execution_status}
            Enter Execution Expected and Actual Result    (${iframe.execution.execute.electronic_execution.actual_result})[${index}]    ${textbox.execution.execute.electronic_execution.actual_result}    ${actual_result}
            ${evidence}    Set Variable    ${execution_details}[3]
            IF    '${evidence}'=='Image'
                Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.image}    ${LONG_WAIT}
                Upload Image For Execution    ${button.execution.execute.electronic_execution.image}
                Verify Success Message    Picture Uploaded Successfully    btnimgok
            END
            Click Element In VLMS    ${button.execution.execute.electronic_execution.record}
            Verify Actual Result And Pass/Fail    ${row_no}    ${actual_result}    ${execution_status}
        END
        IF    '${execution_status}'=='Fail'
            ${evidence}    Set Variable    ${execution_details}[3]
            IF    '${evidence}'=='Image'
                Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.image}    ${LONG_WAIT}
                Upload Image For Execution    ${button.execution.execute.electronic_execution.image}
                Verify Success Message    Picture Uploaded Successfully    btnimgok
            END
            IF    '${evidence}'=='File'
                Click Element In VLMS    ${button.execution.execute.electronic_execution.file}
                Upload Attachment For Electronic Execution    ${execution_data}    ${execution_data}[DocumentNo]
                Verify Uploaded File In Electronic Execution    ${iframe.execution.execute.electronic_execution.evidence}    ${execution_data}[DocumentNo]
            END
            Click Execution Status    ${execution_status}
            Enter Execution Actual Result    ${iframe.execution.execute.electronic_execution.actual_result}    ${textbox.execution.execute.electronic_execution.actual_result}    ${actual_result}
            Click Element In VLMS    ${button.execution.execute.electronic_execution.record}
            ${expected_fail_message}    Set Variable    Test step:${row_no} has been Failed, please initiate Deviations and execute the next step
            Set Test Variable    ${EXPECTED_FAIL_MESSAGE}
            Verify Failed Execution    ${EXPECTED_FAIL_MESSAGE}
            Enter Details In Initiate Deviations    ${execution_data}
            # Submit Electronic Sign And Verify Notification Message    ${login_user}    ${login_password}    ${DEVIATION_SUCCESS_MESSAGE}
        END
    END
    # Unselect Frame
    # Wait Until Element Is Visible    ${iframe.framecontent}    ${LONG_WAIT}
    # Select Frame    ${iframe.framecontent}
    # Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution}    ${LONG_WAIT}
    # Select Frame    ${iframe.execution.execute.electronic_execution}

Execute And Verify Electronic Execution without Exception
    # robocop: disable=too-long-keyword
    [Arguments]    ${login_user}    ${login_password}    ${execution_data}
    [Documentation]    This keyword is used to enter and Verify electronic execution tasks
    Set Test Variable    ${index}    1
    Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution}    ${LONG_WAIT}
    Select Frame    ${iframe.execution.execute.electronic_execution}
    ${splitted_execution_data}    Split String    ${execution_data}[ExecutionData]    |
    ${splitted_execution_data_count}    Get Length    ${splitted_execution_data}
    FOR    ${count}    IN RANGE    0    ${splitted_execution_data_count}
        ${execution_details}    Split String    ${splitted_execution_data}[${count}]    ,
        ${row_no}    Set Variable    ${execution_details}[0]
        ${execution_status}    Set Variable    ${execution_details}[1]
        ${actual_result}    Set Variable    ${execution_details}[2]
        Enter Row No    ${row_no}
        IF    '${execution_status}'=='Pass'
            Click Execution Status    ${execution_status}
            Enter Execution Expected and Actual Result    (${iframe.execution.execute.electronic_execution.actual_result})[${index}]    ${textbox.execution.execute.electronic_execution.actual_result}    ${actual_result}
            ${evidence}    Set Variable    ${execution_details}[3]
            IF    '${evidence}'=='Image'
                Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.image}    ${LONG_WAIT}
                Upload Image For Execution    ${button.execution.execute.electronic_execution.image}
                Verify Success Message    Picture Uploaded Successfully    btnimgok
            END
            Click Element In VLMS    ${button.execution.execute.electronic_execution.record}
            Wait Until Time    2
            Verify Actual Result And Pass/Fail    ${row_no}    ${actual_result}    ${execution_status}
        END
        IF    '${execution_status}'=='Fail'
            ${evidence}    Set Variable    ${execution_details}[3]
            IF    '${evidence}'=='Image'
                Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.image}    ${LONG_WAIT}
                Upload Image For Execution    ${button.execution.execute.electronic_execution.image}
                Verify Success Message    Picture Uploaded Successfully    btnimgok
            END
            IF    '${evidence}'=='File'
                Click Element In VLMS    ${button.execution.execute.electronic_execution.file}
                Upload Attachment For Electronic Execution    ${execution_data}    ${execution_data}[DocumentNo]
                Verify Uploaded File In Electronic Execution    ${iframe.execution.execute.electronic_execution.evidence}    ${execution_data}[DocumentNo]
            END
            Click Execution Status    ${execution_status}
            Enter Execution Actual Result    ${iframe.execution.execute.electronic_execution.actual_result}    ${textbox.execution.execute.electronic_execution.actual_result}    ${actual_result}
            Click Element In VLMS    ${button.execution.execute.electronic_execution.record}
            wait until time    2
        END
    END
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
    select frame    ${iframe.framecontent}
    wait until time    5
    Navigate To Page Title Tab    Task Details
    Wait Until Progressbar With IFrame    ${LONG_WAIT}            


Verify Actual Result And Pass/Fail
    [Arguments]    ${row_no}    ${expected_result}    ${expected_status}
    [Documentation]    This keyword is used to Verify actual result and pass or fail text under table
    ${label.execution.execute.electronic_execution.newtable_actual_result}    Update Dynamic Value    ${label.execution.execute.electronic_execution.table_actual_result}    ${row_no}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.newtable_actual_result}    ${LONG_WAIT}
    ${actual_result}    Get Text    ${label.execution.execute.electronic_execution.newtable_actual_result}
    ${label.execution.execute.electronic_execution.newtable_pass/fail}    Update Dynamic Value    ${label.execution.execute.electronic_execution.table_pass/fail}    ${row_no}
    ${actual_pass/fail}    Get Text    ${label.execution.execute.electronic_execution.newtable_pass/fail}
    Verify String Should Be Equal    ${expected_result}    ${actual_result}
    Verify String Should Be Equal    ${expected_status}    ${actual_pass/fail}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Verify Failed Execution
    [Arguments]    ${expected_fail_message}
    [Documentation]    This keyword is used to Verify failed execution task alert
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.failed_message}    ${MEDIUM_WAIT}
    Wait Until Element Is Enabled    ${label.execution.execute.electronic_execution.failed_message}
    ${actual_fail_message}    Get Text    ${label.execution.execute.electronic_execution.failed_message}
    Verify String Should Be Equal    ${expected_fail_message}    ${actual_fail_message}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    Initiate Exception

Enter Details In Initiate Deviations
    [Arguments]    ${exception_data}
    [Documentation]    This keyword is used to enter details in initiate deviations for failed tasks
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}    Frame is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select Frame    ${iframe.library_frame.screen}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.deviation_no}    ${LONG_WAIT}    Deviation number is not visible after waiting for ${LONG_WAIT} seconds
    ${deviation_no}    Get Text   ${label.execution.execute.electronic_execution.deviation_no}
    Set Suite Variable    ${DEVIATION_NO}
    IF    'DiscrepencyForm' in ${exception_data}    Select Value From Dropdown    ddlGroupType    ${exception_data}[DiscrepencyForm]
    Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution.exception_template}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.execution.execute.electronic_execution.exception_template}
    Wait Until Element Is Visible    ${textbox.execution.execute.electronic_execution.execution_template_textarea}    ${MEDIUM_WAIT}
    IF    'ExceptionComment' in ${exception_data}    Input Text    ${textbox.execution.execute.electronic_execution.execution_template_textarea}    ${exception_data}[ExceptionComment]
    Switch To Parent Frame
    Wait Until Element Is Visible    ${button.universal.submit}    ${LONG_WAIT}
    Scroll To Element    ${button.universal.submit}
    IF    'DeviationGroupAssignment' in ${exception_data}    Select Value For Radio Button    radio    ${exception_data}[DeviationGroupAssignment]
    IF    'ExceptionComment' in ${exception_data}    Enter Comments/Description    txtComments    ${exception_data}[ExceptionComment]
    Click Button In VLMS    Submit
    ${DEVIATION_SUCCESS_MESSAGE}    Set Variable    Exception ${DEVIATION_NO} has been created
    Set Test Variable    ${DEVIATION_SUCCESS_MESSAGE}

Enter Assess Exception
    [Arguments]    ${exception_data}    ${decision}     ${re_execute_row_no}=None    
    [Documentation]    This keyword is used to enter assess exception details
    Wait Until Element Is Visible    ${label.execution.execute.exception.open_exception}    ${MEDIUM_WAIT}    Open Exception grid is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    Assess
    Wait Until Element Is Visible    ${label.execution.execute.exception.exception_assessment_template}    ${MEDIUM_WAIT}    Exception Assessment Template Screen is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    IF    '${decision}'=='More Information Required'
        Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution.exception_template}    ${LONG_WAIT}
        Select Frame    ${iframe.execution.execute.electronic_execution.exception_template}
        Wait Until Time    1
        Wait Until Element Is Visible    ${textbox.execution.execute.electronic_execution.execution_template_textarea}    ${MEDIUM_WAIT}
        Input Text    ${textbox.execution.execute.electronic_execution.execution_template_textarea}    More Information Needed
        Switch To Parent Frame
        Select Value From Dropdown    ddlDecision    ${decision}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${ASSESS_EXCEPTION_MESSAGE}    Set Variable    More Information Exception Assessment for Exception ${DEVIATION_NO} has been initiated
        Set Test Variable    ${ASSESS_EXCEPTION_MESSAGE}
    END
    IF    '${decision}'=='Re-Execute' and '${re_execute_row_no}'!='None'
        Select Value From Dropdown    ddlDecision    ${decision}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.execution.execute.electronic_execution.re_execution_rows}    ${MEDIUM_WAIT}    Re-Exeution rows is not visible after waiting for ${MEDIUM_WAIT} seconds
        Scroll Element Into View    ${textbox.execution.execute.electronic_execution.re_execution_rows}
        wait until time    1
        Input Text    ${textbox.execution.execute.electronic_execution.re_execution_rows}    ${re_execute_row_no}
        IF    'Approval Required' in ${exception_data}    Select Value For Radio Button    rdoNo    ${exception_data}[Approval Required]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${RE_EXECUTE_EXCEPTION_MESSAGE}    Set Variable    Re-Execute Exception Assessment for Exception ${DEVIATION_NO} has been initiated
        Set Test Variable    ${RE_EXECUTE_EXCEPTION_MESSAGE}
    END

Navigate To Exception Assessment Page
    [Arguments]    ${exception_no}
    [Documentation]    This keyword is used to navigate to the exception assessment page
    Navigate To Module Tab     Execution    Execute    Exception    Exception Assessment
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${exception_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Submit Assess Exception
    [Arguments]    ${exception_data}
    [Documentation]    This keyword is used to submit assess re-execute exception
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.execution.execute.exception.open_exception}    ${MEDIUM_WAIT}    Open Exception grid is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    Assess
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Wait Until Element Is Visible    ${label.execution.execute.exception.exception_assessment_template}    ${MEDIUM_WAIT}    Exception Assessment Template Screen is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Scroll To Element    ${button.universal.submit}
    IF    '${exception_data}[Approval Exception]' =='rdoyes'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
       IF    'Approval Exception' in ${exception_data}    Select Value For Radio Button    rdoyes    ${exception_data}[Approval Exception]
       Wait Until Progressbar With IFrame    ${LONG_WAIT}
       IF    'WorkFlow' in ${exception_data}    Select Value From Dropdown    ddWorkFlow    ${exception_data}[WorkFlow]
       Wait Until Progressbar With IFrame    ${LONG_WAIT}
       ${status}    Run Keyword And Return Status    Wait Until Element Is Visible     ${dropdown.execution.execute.exception.assess.route_for}    ${SHORT_WAIT}
       IF    '${status}'=='True'    Scroll Till Element Is Visible    ${dropdown.execution.execute.exception.assess.route_for}
       Scroll To Element    ${button.universal.submit}
       IF    'RouteFor' in ${exception_data}    Select From List By Label    ${dropdown.execution.execute.exception.assess.route_for}    ${exception_data}[RouteFor]
       Wait Until Progressbar With IFrame    ${LONG_WAIT} 
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${exception_data}    Enter Comments/Description    txtComments    ${exception_data}[Comments]
    ${RE_EXECUTE_APPROVAL_MESSAGE}    Set Variable    Re-Execute Exception Assessment for Exception ${DEVIATION_NO} has been routed for ${exception_data}[RouteFor]
    Set Test Variable    ${RE_EXECUTE_APPROVAL_MESSAGE}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Submit Assess Exception with Approval
    [Arguments]    ${exception_data}
    [Documentation]    This keyword is used to submit assess re-execute exception
    Wait Until Element Is Visible    ${label.execution.execute.exception.open_exception}    ${MEDIUM_WAIT}    Open Exception grid is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    Assess
    Wait Until Element Is Visible    ${label.execution.execute.exception.exception_assessment_template}    ${MEDIUM_WAIT}    Exception Assessment Template Screen is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    IF    'Approval Exception' in ${exception_data}    Select Value For Radio Button    rdoNo    ${exception_data}[Approval Exception]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Workflow Exception' in ${exception_data}    Select Value From Dropdown    ddWorkFlow    ${exception_data}[Workflow Exception]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible     ${dropdown.execution.execute.exception.assess.route_for}    ${SHORT_WAIT}
    IF    '${status}'=='True'    Scroll Till Element Is Visible    ${dropdown.execution.execute.exception.assess.route_for}
    #Scroll Till Element Is Visible    ${dropdown.execution.execute.exception.assess.route_for}
    IF    'Route for Exception' in ${exception_data}    Select From List By Label    ${dropdown.execution.execute.exception.assess.route_for}    ${exception_data}[Route for Exception]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${exception_data}    Enter Comments/Description    txtComments    ${exception_data}[Comments]
    ${RE_EXECUTE_SUCCESS_MESSAGE}    Set Variable    Re-Execute Exception Assessment for Exception ${DEVIATION_NO} has been routed for ${exception_data}[RouteFor]
    Set Test Variable    ${RE_EXECUTE_SUCCESS_MESSAGE}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}    

Enter Details In Returned Deviations Page
   [Arguments]    ${exception_data}    ${Value}
    [Documentation]    This keyword is used to enter all returned deviations details
    Wait Until Element Is Visible    ${label.execution.execute.returned_deviation}    ${MEDIUM_WAIT}    More Information Decision page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    More Info
    IF    'ReturnedDeviationsComment' in ${exception_data}    Enter Comments/Description    txtComments    ${exception_data}[ReturnedDeviationsComment]
    ${MORE_INFORMATION_REQUIRED_MESSAGE}    Set Variable    More Information has been Provided for Exception ${Value} for ${EXECUTION_TASK_ENTITY} .
    Set Test Variable    ${MORE_INFORMATION_REQUIRED_MESSAGE}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Returned Deviations Page
    [Arguments]    ${exception_no}
    [Documentation]    This keyword is used to navigate to the returened deviations page
    Navigate To Module Tab    Execution    Execute    Returned Deviation    Deviation Returned
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${exception_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Re-Execute Electronic Exception Page
    [Documentation]    This keyword is used to navigate to the re-execution exception page
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.deviations.re_execute}    ${MEDIUM_WAIT}    Re-Execute Exception page is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Clickable    ${dropdown.execution.execute.electronic_execution.deviations.action}
    Click Element In VLMS    ${dropdown.execution.execute.electronic_execution.deviations.action}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Re-Execute
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Evidence Files
    [Arguments]    ${document_id}    ${file_name}
    [Documentation]    This keyword is used to Verify evidence files under Evidence grid
    Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution.evidence}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.execution.execute.electronic_execution.evidence}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.img_evidence}    ${MEDIUM_WAIT}    img label is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.execution.execute.electronic_execution.img_evidence}
    Switch To Parent Frame
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.img_screenshot}    ${MEDIUM_WAIT}    img is not opened after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Element In VLMS    ${label.execution.execute.electronic_execution.img_evidence.close}
    Select Frame    ${iframe.execution.execute.electronic_execution.evidence}
    ${label.execution.execute.electronic_execution.newfile_evidence}    Update Dynamic Value    ${label.execution.execute.electronic_execution.file_evidence}    ${document_id}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.newfile_evidence}    ${MEDIUM_WAIT}    file label is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.execution.execute.electronic_execution.newfile_evidence}
    Switch To Parent Frame
    Get Downloads Folder Path
    Wait Until Keyword Succeeds    30s    2s    File Should Exist    ${DOWNLOADS_FOLDER}\\${file_name}
    Remove File    ${DOWNLOADS_FOLDER}\\${file_name}

Upload Attachment For Electronic Execution
    [Arguments]    ${exception_data}    ${document_id}
    [Documentation]    This keyword is used to upload attachment for execution
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}    Frame is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select Frame    ${iframe.library_frame.screen}
    IF    '${exception_data}[DocumentOption]'=='rbtnExternal'
        Select Value For Radio Button    radio    ${exception_data}[DocumentOption]
        Choose File    ${textbox.execution.execute.electronic_execution.pdf.choose_file}    ${EXECDIR}\\ImportFiles\\${exception_data}[File]
        ${textbox.execution.execute.electronic_execution.pdf.newattachment_name}    Update Dynamic Value    ${textbox.execution.execute.electronic_execution.pdf.attachment_name}    ${exception_data}[File]
        Wait Until Element Is Visible    ${textbox.execution.execute.electronic_execution.pdf.newattachment_name}
        Wait Until Element Clickable    ${textbox.execution.execute.electronic_execution.pdf.newattachment_name}
        Input Text    ${textbox.execution.execute.electronic_execution.file.attachment_name}   ${exception_data}[AttachmentName]
        Click Button In VLMS    Upload
        ${checkbox.execution.execute.electronic_execution.file.iniate_deviation.newinsert_document}    Update Dynamic Value    ${checkbox.execution.execute.electronic_execution.file.initiate_deviation.insert_document}    ${exception_data}[AttachmentName]
        Wait Until Element Is Visible    ${checkbox.execution.execute.electronic_execution.file.iniate_deviation.newinsert_document}    ${MEDIUM_WAIT}
        Wait Until Element Is Enabled    ${checkbox.execution.execute.electronic_execution.file.iniate_deviation.newinsert_document}
        wait until time    2
        Select Checkbox    ${checkbox.execution.execute.electronic_execution.file.iniate_deviation.newinsert_document}
    ELSE
        Select Value For Radio Button    radio    ${exception_data}[DocumentOption]
        Expand Tree View    ${SITE_NAME}    trvLibMenu    ${exception_data}[TreeView]    ${exception_data}[Entity]
        ${checkbox.execution.execute.electronic_execution.file.iniate_deviation.newdocument}    Update Dynamic Value    ${checkbox.execution.execute.electronic_execution.file.initiate_deviation.document}    ${document_id}
        Wait Until Element Is Visible    ${checkbox.execution.execute.electronic_execution.file.iniate_deviation.newdocument}    ${MEDIUM_WAIT}    ${document_id} ia not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Element Clickable    ${checkbox.execution.execute.electronic_execution.file.iniate_deviation.newdocument}
        Select Checkbox    ${checkbox.execution.execute.electronic_execution.file.iniate_deviation.newdocument}
        Click Button In VLMS    Save
        Verify Success Message    Saved Successfully    btnMessageOk
        ${checkbox.execution.execute.electronic_execution.file.iniate_deviation.newinsert_document}    Update Dynamic Value    ${checkbox.execution.execute.electronic_execution.file.initiate_deviation.insert_document}    ${document_id}
         Wait Until Element Is Visible    ${checkbox.execution.execute.electronic_execution.file.iniate_deviation.newinsert_document}    ${MEDIUM_WAIT}
        Wait Until Element Is Enabled    ${checkbox.execution.execute.electronic_execution.file.iniate_deviation.newinsert_document}
        wait until time    2
        Select Checkbox    ${checkbox.execution.execute.electronic_execution.file.iniate_deviation.newinsert_document}
    END
    wait until time    3
    Click Button In VLMS    Insert
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Uploaded File In Electronic Execution
    [Arguments]    ${frame_locator}    ${file_name}
    [Documentation]    This keyword is used to Verify uploaded file in the electronic execution
    Wait Until Element Is Visible    ${frame_locator}    ${MEDIUM_WAIT}
    Select Frame    ${frame_locator}
    ${label.execution.execute.electronic_execution.newfile_evidence}    Update Dynamic Value    ${label.execution.execute.electronic_execution.file_evidence}    ${file_name}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.newfile_evidence}    ${MEDIUM_WAIT}    File is not uploded under evidence after wating ${MEDIUM_WAIT} seconds
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.evidence_cross}    ${MEDIUM_WAIT}    X button is not visible under evidence after wating ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Switch To Parent Frame

Verify Re-Executed Electronic Execution Details
    [Arguments]    ${row_no}    ${document_no}    ${expected_exception_no}    ${expected_re_executed_value}
    [Documentation]    This keyword is used to Verify re-executed electronic execution details under table
    ${label.execution.execute.returned_deviations.re_execute.table.newexception_no}    Update Dynamic Value    ${label.execution.execute.returned_deviations.re_execute.table.exception_no}    ${row_no}
    Wait Until Element Is Visible     ${label.execution.execute.returned_deviations.re_execute.table.newexception_no}    ${MEDIUM_WAIT}
    ${actual_exception_no}    Get Text    ${label.execution.execute.returned_deviations.re_execute.table.newexception_no}
    ${label.execution.execute.returned_deviations.re_execute.table.newre_executed_value}    Update Dynamic Values    ${label.execution.execute.returned_deviations.re_execute.table.re_executed_value}    ${row_no}    ${row_no}
    ${actual_re_executed_value}    Get Text    ${label.execution.execute.returned_deviations.re_execute.table.newre_executed_value}
    ${link.execution.execute.electronic_execution.newtable_file_evidence}    Update Dynamic Value    ${link.execution.execute.electronic_execution.table_file_evidence}    ${document_no}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${link.execution.execute.electronic_execution.newtable_file_evidence}    ${MEDIUM_WAIT}    File evidence link in table is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Page Should Contain Link    ${link.execution.execute.electronic_execution.newtable_file_evidence}
    Verify String Should Be Equal    ${expected_exception_no}    ${actual_exception_no}
    Verify String Should Be Equal    ${expected_re_executed_value}    ${actual_re_executed_value}

Navigate To Approve Exception Page
    [Arguments]    ${exception_no}
    [Documentation]    This keyword is used to navigate to the approve exception page
    Navigate To Module Tab    Execution    Approve    Exception    Select Exception To Approve
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Search And Select The Value From The Section    ${exception_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Approve Exception
    [Arguments]    ${exception_data}
    [Documentation]    This keyword is used to approve exception
    Click Accept Button And Accept The Popup    Approve Exception has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}    submit button is not visible after ${MEDIUM_WAIT} in seconds 
    Scroll To Element    ${button.universal.submit}
    IF    'Approval' in ${exception_data}    Select Value For Radio Button    radio    ${exception_data}[Approval]
    Click Button In VLMS    Submit
    ${EXCEPTION_APPROVAL_MESSAGE}    Set Variable    Exception ${DEVIATION_NO} for ${EXECUTION_TASK_ENTITY} has been Approved
    Set Test Variable    ${EXCEPTION_APPROVAL_MESSAGE}

Navigate To Execute Document Page
    [Arguments]    ${execution_no}
    [Documentation]    This keyword is used to navigate to the execute document page
    Get Timezone
    Navigate To Module Tab    Execution    Execute    Electronic    Select Document to Execute
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Search And Select The Value From The Section    ${execution_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Summary Details
    [Arguments]    ${execution_data}
    [Documentation]    This keyword is used to enter details in summary report of execution
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.Execution.Action.button}    ${SHORT_WAIT}
    IF    '${status}' == 'True'
    Javascript Click    ${label.Execution.Action.button}
    Wait Until Element Is Visible    ${label.execution.summary.button}    ${MEDIUM_WAIT}        Summary button is not visible after ${MEDIUM_WAIT} seconds
    END
    Click Element In VLMS    btnSummary
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.view_icon.view_details.frame}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.view_icon.view_details.frame}
    Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution.summary.execution_summary}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.execution.execute.electronic_execution.summary.execution_summary}
    wait until time    2
    Input Text    ${textbox.execution.execute.electronic_execution.execution_template_textarea}    ${execution_data}[ExecutionSummary]
    Switch To Parent Frame
    Wait Until Element Is Visible      ${iframe.execution.execute.electronic_execution.summary.analysis}   ${MEDIUM_WAIT}
    Select Frame    ${iframe.execution.execute.electronic_execution.summary.analysis}
    wait until time    2
    Input Text    ${textbox.execution.execute.electronic_execution.execution_template_textarea}    ${execution_data}[Analysis]
    Switch To Parent Frame
    Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution.summary.conclusion}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.execution.execute.electronic_execution.summary.conclusion}
    wait until time    2
    Input Text    ${textbox.execution.execute.electronic_execution.execution_template_textarea}    ${execution_data}[Conclusion]
    Switch To Parent Frame
    wait until time    2

Verify Summary Report Details And Submit
    [Arguments]    ${expected_no_of_test}    ${expected_rows_executed}
    [Documentation]    Verify summary report details and submit summary report
    Wait Until Time    2
    Scroll Element Into View    ${label.execution.execute.electronic_execution.summary.metrics}
    Mouse Over    ${label.execution.execute.electronic_execution.summary.metrics}
    Wait Until Time    1
    Click Element With Offset    ${label.execution.execute.electronic_execution.summary.metrics}    -3.38    5.5
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.summary.metrics.tool_tip}    ${MEDIUM_WAIT}
    ${actual_metrics_no_of_test}    Get Text    ${label.execution.execute.electronic_execution.summary.metrics.tool_tip}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.summary.metrics.tool_tip}    ${MEDIUM_WAIT}
    Click Element With Offset    ${label.execution.execute.electronic_execution.summary.metrics}    -18.18    5.5
    ${actual_metrics_rows_executed}    Get Text    ${label.execution.execute.electronic_execution.summary.metrics.tool_tip}
    Scroll To Element    ${label.execution.execute.electronic_execution.summary.table.tests_executed}
    wait until time    2
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.summary.table.no_of_tests}    ${MEDIUM_WAIT}
    ${actual_table_no_of_test}    Get Text    ${label.execution.execute.electronic_execution.summary.table.no_of_tests}
    ${actual_table_rows_executed}    Get Text    ${label.execution.execute.electronic_execution.summary.table.tests_executed}
    Verify String Should Be Equal    ${expected_no_of_test}    ${actual_table_no_of_test}
    Verify String Should Contain    ${expected_no_of_test}    ${actual_metrics_no_of_test}
    Verify String Should Be Equal    ${expected_rows_executed}    ${actual_table_rows_executed}
    Verify String Should Contain    ${expected_rows_executed}    ${actual_metrics_rows_executed}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${EXECUTION_SUMMARY_MESSAGE}    Set Variable    Execution Summary Report has been Saved
    Set Test Variable    ${EXECUTION_SUMMARY_MESSAGE}
    Click Button In VLMS    Submit
    Verify Success Message    ${EXECUTION_SUMMARY_MESSAGE}    btnClosediv
    # Verify Confirmation Popup    ${EXECUTION_SUMMARY_MESSAGE}    btnClosediv
    Unselect Frame
    Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Textbox Limit
    [Arguments]    ${comment}    ${permissible_limit}
    [Documentation]    Verify textbox limit by getting tooltip text
    ${comment_text_length}    Get Length    ${comment}
    ${expected_comment_text_length}    Set Variable    ${comment_text_length}/${permissible_limit}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.comment.tool_tip}    ${MEDIUM_WAIT}    Comments tool tip text is not visible after waiting for ${MEDIUM_WAIT}seconds
    ${actual_comment_text_length}    Get Text    ${label.execution.execute.electronic_execution.comment.tool_tip}
    Verify String Should Contain    ${expected_comment_text_length}    ${actual_comment_text_length}

Route The Execution To Approval/Review
    [Arguments]    ${execution_data}
    [Documentation]    This keyword to used to route the execution to approval
    Wait Until Element Is Visible    ${checkbox.execution.execute.electronic_execution.confirm_routing}    ${MEDIUM_WAIT}    Confirm routing checkbox is not visible after waiting for ${MEDIUM_WAIT}seconds
    Select Checkbox    ${checkbox.execution.execute.electronic_execution.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${execution_data}    Select Value From Dropdown with Text    ddlRoute    ${execution_data}[RouteFor]
    IF    'Comments' in ${execution_data}    Input Text    ${textbox.execution.execute.electronic_execution.approval.comment}    ${execution_data}[Comments]
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
    Scroll To Element    ${button.universal.submit}
    wait until time    2
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Non-Executabls Rows in Execution in VLMS 4.2
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXECUTION_SUCCESS_MESSAGE}    Set Variable    Operational Qualification execution ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been routed for ${execution_data}[RouteFor]
    Set Test Variable    ${EXECUTION_SUCCESS_MESSAGE}

Route The CCVS Execution To Review
    [Arguments]    ${execution_data}
    [Documentation]    This keyword to used to route the execution to approval
    Wait Until Element Is Visible    ${checkbox.execution.execute.electronic_execution.confirm_routing}    ${MEDIUM_WAIT}    Confirm routing checkbox is not visible after waiting for ${MEDIUM_WAIT}seconds
    Select Checkbox    ${checkbox.execution.execute.electronic_execution.confirm_routing}
    IF    'RouteFor' in ${execution_data}    Select Value From Dropdown with Text    ddlRoute    ${execution_data}[RouteFor_Review]
    IF    'Comments' in ${execution_data}    Input Text    ${textbox.execution.execute.electronic_execution.approval.comment}    ${execution_data}[Comments]
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Scroll To Element    ${button.universal.submit}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Non-Executabls Rows in Execution in VLMS 4.2
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Change Control Validation Summary Execution ${Document_NO} for ${EXECUTION_TASK_ENTITY} has been routed for ${execution_data}[RouteFor]    btnMessageOk    
    Wait Until Progressbar With IFrame    ${LONG_WAIT}  

Route The Execution To Approval/Review with PDF
    [Arguments]    ${execution_data}
    [Documentation]    This keyword to used to route the execution to approval
    Wait Until Element Is Visible    ${checkbox.execution.execute.electronic_execution.confirm_routing}    ${MEDIUM_WAIT}    Confirm routing checkbox is not visible after waiting for ${MEDIUM_WAIT}seconds
    Select Checkbox    ${checkbox.execution.execute.electronic_execution.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${execution_data}    Select Value From Dropdown with Text    ddlRoute    ${execution_data}[RouteFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${execution_data}    Input Text    ${textbox.execution.execute.electronic_execution.approval.comment}    ${execution_data}[Comments]
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Scroll To Element    ${button.universal.submit}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXECUTION_SUCCESS_MESSAGE}    Set Variable    Operational Qualification execution ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been routed for ${execution_data}[RouteFor]
    Set Test Variable    ${EXECUTION_SUCCESS_MESSAGE}   

Get Document Details
    [Arguments]    ${document_no}
    [Documentation]    Get document details from task list in home page
    Click Top Menu Icons    Home
    Search Task Under My Task List    ${document_no}
    Wait Until Element Is Visible    ${label.home.search.document.activity}    ${MEDIUM_WAIT}
    ${ACTUAL_ACTIVITY}    Get Text    ${label.home.search.document.activity}
    Set Test Variable    ${ACTUAL_ACTIVITY}
    ${ACTUAL_SITE}    Get Text    ${label.home.search.document.site}
    Set Test Variable    ${ACTUAL_SITE}
    ${ACTUAL_TASK_DETAILS}    Get Text By Using Javascript    ${label.home.search.document.task}
    Set Test Variable    ${ACTUAL_TASK_DETAILS}
    ${ACTUAL_ASSIGNED_ON}    Get Text    ${label.home.search.document.assigned_on}
    Set Test Variable    ${ACTUAL_ASSIGNED_ON}
    ${ACTUAL_TARGET_DATE}    Get Text    ${label.home.search.document.target_date}
    Set Test Variable    ${ACTUAL_TARGET_DATE}

Verify Tooltip Details Of Task List Data
    [Arguments]    ${task_no}
    [Documentation]    Verify document tool tip details from my task list
    Get Document Details    ${task_no}
    ${label.home.my_task.newcontent}    Update Dynamic Value    ${label.home.my_task.content}    ${task_no}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.home.my_task.newcontent}    ${MEDIUM_WAIT}    ${task_no} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Run Keyword And Continue On Failure    Mouse Over    ${label.home.my_task.newcontent}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${label.home.search.document.tool_tip.newactivity}    Update Dynamic Value    ${label.home.search.document.tool_tip.activity}    ${ACTUAL_ACTIVITY}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.home.search.document.tool_tip.newactivity}    ${MEDIUM_WAIT}    activity is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${label.home.search.document.tool_tip.newsite}    Update Dynamic Value    ${label.home.search.document.tool_tip.site}    ${ACTUAL_SITE}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.home.search.document.tool_tip.newsite}    ${MEDIUM_WAIT}    Site is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${expected_task_details}    Get Text    ${label.home.search.document.tool_tip.task}
    Verify String Should Be Equal    ${expected_task_details}    ${actual_task_details}
    ${label.home.search.document.tool_tip.newassigned_on}    Update Dynamic Value    ${label.home.search.document.tool_tip.assigned_on}    ${ACTUAL_ASSIGNED_ON}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.home.search.document.tool_tip.newassigned_on}    ${MEDIUM_WAIT}    Assigned on is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${label.home.search.document.tool_tip.newtarget_date}    Update Dynamic Value    ${label.home.search.document.tool_tip.target_date}    ${ACTUAL_TARGET_DATE}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.home.search.document.tool_tip.newtarget_date}    ${MEDIUM_WAIT}    Target date is not visible after waiting for ${MEDIUM_WAIT} seconds

Select Chart
    [Arguments]    ${layout_no}    ${charts}
    [Documentation]    This keyword is used to select the chart to generate chart
    ${splitted_charts}    Split String    ${charts}    ,
    ${chart_length}    Get Length    ${splitted_charts}
    ${chart_length}    Convert To Integer    ${chart_length}
    ${layout_no}    Convert To Integer    ${layout_no}
    IF    ${chart_length}==${layout_no}
        FOR    ${chart}    IN RANGE    0    ${chart_length}
            ${label.home.dashboard.newchart_type}    Update Dynamic Value    ${label.home.dashboard.chart_type}    ${splitted_charts}[${chart}]
            Wait Until Element Is Visible    ${label.home.dashboard.newchart_type}    ${MEDIUM_WAIT}
            Drag And Drop    ${label.home.dashboard.newchart_type}    ${label.home.dashboard.selected_charts}
        END
    ELSE
        Run Keyword And Continue On Failure    Fail And Take Screenshot    Chart length ${chart_length} is not equal to layout number ${layout_no}
    END
    
Select Layout
    [Arguments]    ${layout}
    [Documentation]    This keyword is used to select layout to generate charts
    Select Frame    ${iframe.framecontent}
    Click Element In VLMS    ${button.home.dashboard.settings}
    IF    '${layout}'=='1'
        ${layout_no}    Set Variable    1
        ${label.home.dashboard.chart.newlayout}    Update Dynamic Value    ${label.home.dashboard.chart.layout}    ${layout}
        Click Element In VLMS    ${label.home.dashboard.chart.newlayout}
    ELSE IF    '${layout}'=='2' or '${layout}'=='2a' or '${layout}'=='2b'
        ${layout_no}    Set Variable    2
        ${label.home.dashboard.chart.newlayout}    Update Dynamic Value    ${label.home.dashboard.chart.layout}    ${layout}
        Click Element In VLMS    ${label.home.dashboard.chart.newlayout}
    ELSE IF    '${layout}'=='3' or '${layout}'=='3a' or '${layout}'=='3b' or '${layout}'=='3c'
        ${layout_no}    Set Variable    3
        ${label.home.dashboard.chart.newlayout}    Update Dynamic Value    ${label.home.dashboard.chart.layout}    ${layout}
        Click Element In VLMS    ${label.home.dashboard.chart.newlayout}
    ELSE IF    '${layout}'=='4'
        ${layout_no}    Set Variable    4
        ${label.home.dashboard.chart.newlayout}    Update Dynamic Value    ${label.home.dashboard.chart.layout}    ${layout}
        Click Element In VLMS    ${label.home.dashboard.chart.newlayout}
    END
    RETURN    ${layout_no}

Generate Chart
    [Arguments]    ${layout}    ${chart}
    [Documentation]    This keyword is used to generate charts
    Unselect Frame
    Navigate To Dashboard Title Tabs    Dashboard
    ${layout_no}    Select Layout    ${layout}
    Select Chart    ${layout_no}    ${chart}
    Click Button    ${button.home.dashboard.chart.generate}
    Wait Until Element Is Visible    ${label.home.dashboard.chart}    ${MEDIUM_WAIT}    Chart is not visible after waiting for ${MEDIUM_WAIT} seconds

Navigate To Execution Approval Document
    [Arguments]    ${expected_execution_id}
    [Documentation]    This keyword is used to  navigate to the execution approval view document page
    Wait Until Element Is Visible    ${label.home.dashboard.chart.approver}    ${MEDIUM_WAIT}
    Wait Until Element Is Enabled    ${label.home.dashboard.chart.approver}
    Wait Until Time    3
    Click Element In VLMS    ${label.home.dashboard.chart.approver}
    Wait Until Element Is Visible    ${label.home.dashboard.chart.execution_approval}    ${MEDIUM_WAIT}
    Wait Until Time    3
    Click Element In VLMS    ${label.home.dashboard.chart.execution_approval}
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.library_frame.screen}
    Wait Until Element Is Visible    ${label.home.document.chart.wip.execution_approval}    ${MEDIUM_WAIT}    Execution Approval screen is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${label.home.document.chart.newexecution_id}    Update Dynamic Value    ${label.home.document.chart.view_document.execution_id}    ${expected_execution_id}
    Wait Until Element Is Visible    ${label.home.document.chart.newexecution_id}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.home.document.chart.newexecution_id}
    Wait Until Element Is Visible    ${label.home.document.chart.execution.view_document}    ${MEDIUM_WAIT}    View Document screen is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible     ${iframe.home.document.chart.execution.view_document}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.home.document.chart.execution.view_document}

Verify Execution Approval Document Results
    [Arguments]    ${expected_execution_id}    ${expected_execution_results}
    [Documentation]    This keyword is used to Verify execution approval document result details
    #Scroll Down In Document    6
    # IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    # ${splitted_execution_results}    Split String    ${expected_execution_results}    ,
    # ${execution_results_count}    Get Length    ${splitted_execution_results}
    # ${id's}    Create List    13    40
    # FOR    ${key}    IN RANGE    0   ${execution_results_count}
    #     ${label.home.document.chart.execution.view_document.newresult}    Update Dynamic Value    ${label.home.document.chart.execution.view_document.result}    ${id's}[${key}]
    #     ${actual_text}    Get Text    ${label.home.document.chart.execution.view_document.newresult}
    #     Verify String Should Be Equal    ${splitted_execution_results}[${key}]    ${actual_text}
    # END
    Switch To Parent Frame
    Navigate To Page Title Tab    Accept Approve Execution Task Details
    Wait Until Element Is Visible    ${label.home.document.chart.execution._id}    ${MEDIUM_WAIT}
    ${actual_execution_id}    Get Text    ${label.home.document.chart.execution._id}
    Verify String Should Be Equal    ${expected_execution_id}    ${actual_execution_id}
    Unselect Frame
    Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}

Navigate To Approve Execution Page
    [Arguments]    ${execution_no}
    [Documentation]    This keyword is used to navigate to the approve execution page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    Execution    Approve    Execution    Select Execution to Approve
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${execution_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Review Execution Page
    [Arguments]    ${exception_no}
    [Documentation]    This keyword is used to navigate to the review execution page
    Navigate To Module Tab    Execution    Review    Execution    Select Execution to Review
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${exception_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Approve Execution.exe
    [Arguments]    ${execution_data}    ${message}    ${page_title_tab}
    [Documentation]    This keyword is used to approve execution
    Click Accept Button And Accept The Popup    ${message}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${page_title_tab}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    radio    ${execution_data}[Approval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXECUTION_APPROVAL_MESSAGE}    Set Variable    Operational Qualification execution ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been Approved
    Set Test Variable    ${EXECUTION_APPROVAL_MESSAGE}

Approve CCVS Document
    [Arguments]    ${execution_data}    ${ccr_data}    ${message}    ${page_title_tab}
    [Documentation]    This keyword is used to approve executiond
    Navigate To Module Tab    Content    Approve    Document   Approve Document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section   ${ccvs_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Accept Button And Accept The Popup    ${message}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${page_title_tab}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    radio    ${execution_data}[Approval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select The Section    Additional Information
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Impacted Documents  
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select And View Impacted Deliverable And Content Library    ${ccr_data}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXECUTION_APPROVAL_MESSAGE}    Set Variable    Operational Qualification execution has been Approved
    Set Test Variable    ${EXECUTION_APPROVAL_MESSAGE}
    ${document_no}    Set Variable    ${ccvs_no}
    Set Suite Variable    ${document_no}

Select And View Impacted Deliverable And Content Library
    [Arguments]    ${Content_data}
    [Documentation]    This keyword is used to View Impacted Deliverable And Content Library
    Wait Until Element Is Visible    ${icon.audit.trail.eye.view}    ${MEDIUM_WAIT}
    ${View_icon_count}    Get Element Count    ${icon.audit.trail.eye.view}
    ${eye_icon}    Set Variable    1
    FOR    ${key}    IN RANGE    ${View_icon_count}
        Wait Until Element Is Visible     (${icon.audit.trail.eye.view})[${eye_icon}]    ${MEDIUM_WAIT}
        Mouse Over    (${icon.audit.trail.eye.view})[${eye_icon}]
        Scroll To Element     (${icon.audit.trail.eye.view})[${eye_icon}]  
        wait until time    1
        Javascript Click      (${icon.audit.trail.eye.view})[${eye_icon}] 
        Unselect Frame
        Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        Wait Until Progressbar    ${MEDIUM_WAIT}
        Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
        select frame    ${iframe.framecontent}
        ${eye_icon}    Evaluate    ${eye_icon}+1
    END
          

Upload Image For Execution
    [Arguments]    ${locator}
    [Documentation]    This keyword is used to upload img for execution
    Wait Until Element Is Visible    ${locator}    ${MEDIUM_WAIT}
    Wait Until Element Is Enabled     ${locator}
    Wait Until Time    6
    Click Element In VLMS     ${locator}
    Wait Until Time    6
    Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.capture_screenshot}    ${LONG_WAIT}   
    Click Element In VLMS    ${button.execution.execute.electronic_execution.capture_screenshot}
    Wait Until Time    15
    Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.test_screensnap}    ${LONG_WAIT}
    Wait Until Element Is Enabled    ${button.execution.execute.electronic_execution.test_screensnap}
    Click Element In VLMS    ${button.execution.execute.electronic_execution.test_screensnap}
    Wait Until Element Is Not Visible    ${label.execution.execute.electronic_execution.test_img_screenshot}    ${MEDIUM_WAIT}    Captured screenshot is not visible after waiting for ${MEDIUM_WAIT} seconds

Enter Actual Results In Excel
    [Arguments]    ${actual_result1}    ${actual_result2}
    [Documentation]    It is used to enter actual resuls for Excel execution file
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.actual_result1}
    Click Element In VLMS    ${label.execution.execute.electronic_execution.actual_result1}
    Enter Execution Actual Result    ${iframe.execution.execute.electronic_execution.actual_result1}    ${textbox.execution.execute.electronic_execution.actual_result1}    ${actual_result1}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.actual_result2}
    Click Element In VLMS    ${label.execution.execute.electronic_execution.actual_result2}
    Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution.actual_result}    ${MEDIUM_WAIT}
    Input Text   ${iframe.execution.execute.electronic_execution.actual_result}    20
    Enter Execution Actual Result    ${iframe.execution.execute.electronic_execution.actual_result}    ${textbox.execution.execute.electronic_execution.actual_result1}    ${actual_result2}

Execute Excel Document In Electronic Execution
    [Arguments]    ${login_user}    ${login_password}    ${no_of_rows}    ${excel_details}
    [Documentation]    It is used to execute the excel document in electronic execution page
    Select Frame    ${iframe.execution.execute.electronic_execution}
    ${excel_details}    Set Variable    ${excel_details}
    ${splitted_excel_to_row_details}    Split String    ${excel_details}    |
    ${excel_to_row_details}    Set Variable    ${splitted_excel_to_row_details}
    FOR    ${row_no}    IN RANGE    1    ${no_of_rows}
        ${updated_row_no}    Evaluate    ${row_no}-1
        ${key1}    Evaluate    ${row_no}+1
        ${row_details}    Set Variable    ${excel_to_row_details}[${updated_row_no}]
        ${splitted_updated_excel_details}    Split String    ${row_details}    ,
        ${actual_result1}    Set Variable    ${splitted_updated_excel_details}[0]
        ${actual_result2}    Set Variable    ${splitted_updated_excel_details}[1]
        Enter Row No    ${row_no}
        Upload Image For Execution    ${button.execution.execute.electronic_execution.test.excel_image}
        Verify Success Message    Picture Uploaded Successfully    btnimgok
        Enter Actual Results In Excel    ${actual_result1}    ${actual_result2}
        Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.record}
        Click Element In VLMS    ${button.execution.execute.electronic_execution.record}
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${textbox.electronic_sign.user}
        IF    '${status}'=='True'
            Handle Electronic Sign    ${login_user}    ${login_password}    Submit
        END
        Verify Excel Execution    ${login_user}    ${key1}    ${row_details}    Pass
    END
    Switch To Parent Frame
    Navigate To Page Title Tab    Task Details
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Actual Results In Excel
    [Arguments]    ${row_no}    ${expected_actual_result1}    ${expected_actual_result2}
    [Documentation]    It is used to verify the excel file actual results
    ${row_no}    Convert To String    ${row_no}
    ${label.execution.execute.electronic_execution.table.newactual_result1}    Update Dynamic Value    ${label.execution.execute.electronic_execution.table.actual_result1}    ${row_no}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.table.newactual_result1}
    ${actual_actual_result1}    Get Text    ${label.execution.execute.electronic_execution.table.newactual_result1}
    Verify String Should Be Equal    ${expected_actual_result1}    ${actual_actual_result1}
    ${label.execution.execute.electronic_execution.table.newactual_result2}    Update Dynamic Value    ${label.execution.execute.electronic_execution.table.actual_result2}    ${row_no}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.table.newactual_result2}
    ${actual_actual_result2}    Get Text    ${label.execution.execute.electronic_execution.table.newactual_result2}
    Verify String Should Be Equal    ${expected_actual_result2}    ${actual_actual_result2}

Verify Sum Of Actual Results
    [Arguments]    ${row_no}    ${expected_actual_result1}    ${expected_actual_result2}
    [Documentation]    It is used to verify the sum of excel file actual results
    ${row_no}    Convert To String    ${row_no}
    ${sum_of_actual_results}    Evaluate    ${expected_actual_result1}+${expected_actual_result2}
    ${sum_of_actual_results}    Convert To Number    ${sum_of_actual_results}
    ${label.execution.execute.electronic_execution.table.newactual_result}    Update Dynamic Value    ${label.execution.execute.electronic_execution.table.actual_result}    ${row_no}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.table.newactual_result}
    ${actual_actual_result1}    Get Text    ${label.execution.execute.electronic_execution.table.newactual_result}
    ${actual_actual_result1}    Convert To Number    ${actual_actual_result1}
    Verify String Should Be Equal    ${sum_of_actual_results}    ${actual_actual_result1}

Verify Max Value Of Actual Results
    [Arguments]    ${row_no}    ${expected_actual_result1}    ${expected_actual_result2}
    [Documentation]    It used to verify the max of actual result of excel file
    ${row_no}    Convert To String    ${row_no}
    IF    ${expected_actual_result1}>${expected_actual_result2}
        ${max_num}    Set Variable    ${expected_actual_result1}
        ${max_num}    Convert To Number    ${max_num}
    ELSE
        ${max_num}    Set Variable    ${expected_actual_result2}
        ${max_num}    Convert To Number    ${max_num}
    END
    ${label.execution.execute.electronic_execution.table.newactual_result}    Update Dynamic Value    ${label.execution.execute.electronic_execution.table.actual_result}    ${row_no}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.table.newactual_result}
    ${actual_actual_result1}    Get Text    ${label.execution.execute.electronic_execution.table.newactual_result}
    ${actual_actual_result1}    Convert To Number   ${actual_actual_result1}
    Verify String Should Be Equal    ${max_num}    ${actual_actual_result1}

Verify Avg Value Of Actual Results
    [Arguments]    ${row_no}    ${expected_actual_result1}    ${expected_actual_result2}
    [Documentation]    It used to verify the avg of actual result of excel file
    ${row_no}    Convert To String    ${row_no}
    ${sum_of_actual_results}    Evaluate    ${expected_actual_result1}+${expected_actual_result2}
    ${avg_result}    Evaluate    ${sum_of_actual_results}/2
    ${label.execution.execute.electronic_execution.table.newactual_result}    Update Dynamic Value    ${label.execution.execute.electronic_execution.table.actual_result}    ${row_no}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.table.newactual_result}
    ${actual_actual_result1}    Get Text    ${label.execution.execute.electronic_execution.table.newactual_result}
    ${actual_actual_result1}    Convert To Number    ${actual_actual_result1}
    Verify String Should Be Equal    ${avg_result}    ${actual_actual_result1}

Verify Result Values
    [Arguments]    ${row_no}    ${expected_actual_result1}    ${expected_actual_result2}
    [Documentation]    It is used to verify the excel result values
    ${updated_row}    Evaluate    ${row_no}-1
    IF    ${updated_row}==1 or ${updated_row}==4
        Verify Sum Of Actual Results    ${row_no}    ${expected_actual_result1}    ${expected_actual_result2}
    ELSE IF    ${updated_row}==2 or ${updated_row}==5
        Verify Max Value Of Actual Results    ${row_no}    ${expected_actual_result1}    ${expected_actual_result2}
    ELSE IF    ${updated_row}==3 or ${updated_row}==6
        Verify Avg Value Of Actual Results    ${row_no}    ${expected_actual_result1}    ${expected_actual_result2}
    END

Verify Pass/Fail And Comments
    [Arguments]    ${row_no}    ${username}    ${status}
    [Documentation]    It is used to verify the status of excel file
    ${time}    Get Current Date    result_format=%d/%m/%Y
    ${user}    Set Variable    (${username})
    ${executed_by}    Set Variable    ${LOGIN_NAME} ${user}- ${time}
    ${row_no}    Convert To String    ${row_no}
    ${label.execution.execute.electronic_execution.table.newpass_fail}    Update Dynamic Value    ${label.execution.execute.electronic_execution.table.pass_fail}    ${row_no}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.table.newpass_fail}
    ${actual_pass/fail}    Get Text    ${label.execution.execute.electronic_execution.table.newpass_fail}
    Verify String Should Contain    ${executed_by}    ${actual_pass/fail}
    Verify String Should Contain    ${status}    ${actual_pass/fail}
    Verify String Should Contain    IST    ${actual_pass/fail}
    ${label.execution.execute.electronic_execution.table.newcomments}    Update Dynamic Value    ${label.execution.execute.electronic_execution.table.comments}    ${row_no}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.table.newcomments}
    ${actual_comments}    Get Text    ${label.execution.execute.electronic_execution.table.newcomments}
    Verify String Should Contain    No Comments    ${actual_comments}
    Verify String Should Contain    ${executed_by}    ${actual_comments}

Verify Excel Execution
    [Arguments]    ${username}    ${row_no}    ${excel_details}    ${status}
    [Documentation]    Verify all the execution details of excel file
    ${excel_details}    Set Variable    ${excel_details}
    ${splitted_excel_details}    Split String    ${excel_details}    ,
    ${expected_actual_result1}    Set Variable    ${splitted_excel_details}[0]
    ${expected_actual_result2}    Set Variable    ${splitted_excel_details}[1]
    Verify Actual Results In Excel    ${row_no}    ${expected_actual_result1}    ${expected_actual_result2}
    Verify Result Values    ${row_no}    ${expected_actual_result1}    ${expected_actual_result2}
    Verify Pass/Fail And Comments    ${row_no}    ${username}    ${status}
    ${row_no}    Convert To String    ${row_no}
    ${label.execution.execute.electronic_execution.table.newimage}    Update Dynamic Value    ${label.execution.execute.electronic_execution.table.image}    ${row_no}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.table.newimage}
    ${actual_image}    Get Text    ${label.execution.execute.electronic_execution.table.newimage}
    ${link.execution.execute.electronic_execution.table.newimage}    Update Dynamic Value    ${link.execution.execute.electronic_execution.table.image}    ${actual_image}
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Page Should Contain Link    ${link.execution.execute.electronic_execution.table.newimage}

Upload Evidence
    [Arguments]    ${evidence}    ${execution_data}    ${downloaded_file}=None
    [Documentation]    It is used to upload the evidence and verify the uploaded file under evidence
    IF    '${evidence}'=='Image'
        Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.test.pdf_image}
        Upload Image For Execution    ${button.execution.execute.electronic_execution.test.pdf_image}
        Verify Success Message    Picture Uploaded Successfully    btnimgok
        Verify Uploaded Img In Electronic Execution    ${iframe.execution.execute.electronic_execution.test.pdf_evidence}
    ELSE IF    '${evidence}'=='File' and '${downloaded_file}'!='None'
        Click Element In VLMS    ${button.execution.execute.electronic_execution.test.pdf_file}
        Upload Attachment For Electronic Execution    ${execution_data}    ${downloaded_file}
        Select Frame    ${iframe.execution.execute.electronic_execution}
        Verify Uploaded File In Electronic Execution    ${iframe.execution.execute.electronic_execution.test.pdf_evidence}    ${downloaded_file}
    ELSE IF    '${evidence}'=='Image&File' and '${downloaded_file}'!='None'
        Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.test.pdf_image}
        Upload Image For Execution    ${button.execution.execute.electronic_execution.test.pdf_image}
        Verify Success Message    Picture Uploaded Successfully    btnimgok
        Verify Uploaded Img In Electronic Execution    ${iframe.execution.execute.electronic_execution.test.pdf_evidence}
        Click Element In VLMS    ${button.execution.execute.electronic_execution.test.pdf_file}
        Upload Attachment For Electronic Execution    ${execution_data}    ${downloaded_file}
        Verify Uploaded File In Electronic Execution    ${iframe.execution.execute.electronic_execution.test.pdf_evidence}    ${downloaded_file}
    END

Verify PDF Table Cell Textbox Values
    [Arguments]    ${content_author_data}
    [Documentation]    It is used to verify the pdf table textbox values
    ${textbox_properties}    Set Variable    ${content_author_data}[TextboxProperties]
    ${splitted_textbox_properties}    Split String    ${textbox_properties}    ,
    ${splitted_textbox_properties_count}    Get Length    ${splitted_textbox_properties}
    FOR    ${textbox_property}    IN RANGE    0    ${splitted_textbox_properties_count}-1
        ${updated_key}    Evaluate    (${textbox_property}+1)
        IF    ${textbox_property}>5
            ${updated_key}    Evaluate    ${updated_key}+1
        END
        ${updated_key}    Convert To String    ${updated_key}
        ${textbox.execution.execute.electronic_execution.pdf.table.newcell}    Update Dynamic Value    ${textbox.execution.execute.electronic_execution.pdf.table.cell}    ${updated_key}
        Wait Until Element Is Visible    ${textbox.execution.execute.electronic_execution.pdf.table.newcell}    ${MEDIUM_WAIT}
        Verify Execution Table Tooltip Text    ${textbox.execution.execute.electronic_execution.pdf.table.newcell}    ${splitted_textbox_properties}[${textbox_property}]
    END

Verify PDF Image Evidence
    [Documentation]    It is used to verify the PDF evidence
    ${imgs_count}    Get Length   ${IMGS_NAME}
    FOR    ${key}    IN RANGE    0    ${imgs_count}
        ${link.execution.execute.electronic_execution.table.cell.newimage}    Update Dynamic Value    ${link.execution.execute.electronic_execution.table.cell.image}    ${IMGS_NAME}[${key}]
        Wait Until Element Is Visible    ${link.execution.execute.electronic_execution.table.cell.newimage}
        Javascript Click    ${link.execution.execute.electronic_execution.table.cell.newimage}
        ${img}    Remove String    ${IMGS_NAME}[${key}]    ]
        ${splitted_uploaded_image}    Split String    ${img}    _
        ${image_name}    Set Variable    ${splitted_uploaded_image}[1]_${splitted_uploaded_image}[2]_${splitted_uploaded_image}[3]
        ${windows_tiles}    Get Window Handles
        Switch Window    ${windows_tiles}[1]
        ${label.execution.execute.electronic_execution.table.cell.newimage}    Update Dynamic Value    ${label.execution.execute.electronic_execution.table.cell.image}    ${image_name}
        ${img_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.table.cell.newimage}
        IF    '${img_status}'=='True'    Close Window
        Switch Window    ${windows_tiles}[0]
        Select Frame    ${iframe.framecontent}
        Select Frame    ${iframe.execution.execute.electronic_execution}
    END

Verify PDF Table Cell Dropdown Values
    [Arguments]    ${content_author_data}    ${column_types}
    [Documentation]    It is used to verify the pdf table dropdown values
    Select Frame    ${iframe.execution.execute.electronic_execution}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.pdf_document}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.execution.execute.electronic_execution.pdf_document}
    Scroll Down In Document    10
    ${column_types}    Set Variable    ${column_types}
    ${splitted_column_types}    Split String    ${column_types}    ,
    ${splitted_column_types_count}    Get Length    ${splitted_column_types}
    ${dropdown_textbox_properties}    Set Variable    ${content_author_data}[DropdownTextboxProperties]
    ${splitted_dropdown_textbox_properties}    Split String    ${dropdown_textbox_properties}    ,
    ${splitted_dropdown_textbox_properties_count}    Get Length    ${splitted_dropdown_textbox_properties}
    FOR    ${dropdown_textbox_property}    IN RANGE    1    ${splitted_dropdown_textbox_properties_count}+1
        ${key}    Evaluate    ${dropdown_textbox_property}-1
        ${updated_key}    Evaluate    ${dropdown_textbox_property}*${splitted_column_types_count}
        ${updated_key}    Convert To String    ${updated_key}
        ${dropdown.execution.execute.electronic_execution.pdf.table.newcell}    Update Dynamic Value    ${dropdown.execution.execute.electronic_execution.pdf.table.cell}    ${updated_key}
        Wait Until Element Is Visible    ${dropdown.execution.execute.electronic_execution.pdf.table.newcell}    ${MEDIUM_WAIT}
        Verify Execution Table Tooltip Text    ${dropdown.execution.execute.electronic_execution.pdf.table.newcell}    ${splitted_dropdown_textbox_properties}[${key}]
    END

Verify Execution Table Tooltip Text
    [Arguments]    ${locator}    ${expected_value}
    [Documentation]    It is used to verify the execution table cell tooltip values
    Scroll Element Into View    ${locator}
    Set Focus To Element    ${locator}
    Wait Until Time    2
    Mouse Over    ${locator}
    Wait Until Time    4
    # Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.table.cell.tooltip}
    ${actual_cell_tooltip_value}    Get Text    ${label.execution.execute.electronic_execution.table.cell.tooltip}
    Verify String Should Contain    ${expected_value}    ${actual_cell_tooltip_value}

Verify PDF Textbox Execution Details
    [Arguments]    ${row_no}    ${column_types}    ${username}    ${actual_result}    ${textbox_evidence}    ${downloaded_file}
    [Documentation]    It is used to verify the pdf textbox execution
    ${column_types}    Set Variable    ${column_types}
    ${splitted_column_types}    Split String    ${column_types}    ,
    ${splitted_column_types_count}    Get Length    ${splitted_column_types}
    FOR    ${key}    IN RANGE    0    ${splitted_column_types_count}
        ${updated_key}    Evaluate    (${key}+1)
        IF    '${splitted_column_types}[${key}]'=='Textbox Executable'
            IF    ${row_no}>1
                ${updated_row_no}    Evaluate    ${row_no}-1
                ${updated_key}    Evaluate    (${updated_row_no}+1)*(${splitted_column_types_count}-1)+1
            END
            ${time}    Get Current Date    result_format=%d/%m/%Y
            ${user}    Set Variable    (${username})
            ${time_zone}    Set Variable    (${TIME_ZONE})
            ${executed_by}    Set Variable    ${LOGIN_NAME} ${user}- ${time}
            ${updated_key}    Convert To String    ${updated_key}
            ${textbox.execution.execute.electronic_execution.pdf.table.newcell}    Update Dynamic Value    ${textbox.execution.execute.electronic_execution.pdf.table.cell}    ${updated_key}
            Wait Until Element Is Visible    ${textbox.execution.execute.electronic_execution.pdf.table.newcell}    ${MEDIUM_WAIT}
            Verify Execution Table Tooltip Text    ${textbox.execution.execute.electronic_execution.pdf.table.newcell}    ${actual_result}
            Verify Execution Table Tooltip Text    ${textbox.execution.execute.electronic_execution.pdf.table.newcell}    ${executed_by}
            Verify Execution Table Tooltip Text    ${textbox.execution.execute.electronic_execution.pdf.table.newcell}    ${time}
            Verify Execution Table Tooltip Text    ${textbox.execution.execute.electronic_execution.pdf.table.newcell}    ${time_zone}
            IF     '${textbox_evidence}'!='None' and '${textbox_evidence}'=='Image'
                Verify PDF Image Evidence
            ELSE IF    '${downloaded_file}'!='None' and '${textbox_evidence}'=='File'
                ${link.execution.execute.electronic_execution.table.cell.newfile}    Update Dynamic Value    ${link.execution.execute.electronic_execution.table.cell.image}    ${downloaded_file}
                IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
                Wait Until Element Is Visible    ${link.execution.execute.electronic_execution.table.cell.newfile}    ${MEDIUM_WAIT}
                Run Keyword And Continue On Failure    Page Should Contain Link    ${link.execution.execute.electronic_execution.table.cell.newfile}
            END
        END
    END

Verify PDF Dropdown Execution Details
    [Arguments]    ${row_no}    ${column_types}    ${username}    ${Status}    ${dropdown_evidence}    ${downloaded_file}
    [Documentation]    It is used to verify the PDF dropdown execution
    ${column_types}    Set Variable    ${column_types}
    ${splitted_column_types}    Split String    ${column_types}    ,
    ${splitted_column_types_count}    Get Length    ${splitted_column_types}
    FOR    ${key}    IN RANGE    0    ${splitted_column_types_count}
        ${updated_key}    Evaluate    (${key}+1)
        ${updated_key}    Convert To String    ${updated_key}
        IF    '${splitted_column_types}[${key}]'=='Dropdown Result'
            ${time}    Get Current Date    result_format=%d/%m/%Y
            ${user}    Set Variable    (${username})
            IF    ${row_no}>1
                ${updated_row_no}    Evaluate    ${row_no}-1
                ${updated_key}    Evaluate    (${updated_row_no}+1)*(${splitted_column_types_count})
                ${updated_key}    Convert To String    ${updated_key}
            END
            #${executed_by}    Set Variable    ${LOGIN_NAME} ${user}- ${time}
            ${dropdown.execution.execute.electronic_execution.pdf.table.newcell}    Update Dynamic Value    ${dropdown.execution.execute.electronic_execution.pdf.table.cell}    ${updated_key}
            Wait Until Element Is Visible    ${dropdown.execution.execute.electronic_execution.pdf.table.newcell}    ${MEDIUM_WAIT}
            Verify Execution Table Tooltip Text    ${dropdown.execution.execute.electronic_execution.pdf.table.newcell}    ${Status}
            #Verify Execution Table Tooltip Text    ${dropdown.execution.execute.electronic_execution.pdf.table.newcell}    ${executed_by}
            Verify Execution Table Tooltip Text    ${dropdown.execution.execute.electronic_execution.pdf.table.newcell}    ${time}
            Wait Until Time    30
            IF     '${dropdown_evidence}'!='None' and '${dropdown_evidence}'=='Image'
                Verify PDF Image Evidence
            ELSE IF    '${downloaded_file}'!='None' and '${dropdown_evidence}'=='File'
                ${link.execution.execute.electronic_execution.table.cell.newfile}    Update Dynamic Value    ${link.execution.execute.electronic_execution.table.cell.image}    ${downloaded_file}
                IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
                Wait Until Element Is Visible    ${link.execution.execute.electronic_execution.table.cell.newfile}    ${MEDIUM_WAIT}
                IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
                Run Keyword And Continue On Failure    Page Should Contain Link    ${link.execution.execute.electronic_execution.table.cell.newfile}
            END
        END
    END

Verify Img PDF Links
    [Documentation]    It is used to verify the image links in view history
    ${imgs_count}    Get Length   ${IMGS_NAME}
    FOR    ${key}    IN RANGE    0    ${imgs_count}
        ${link.execution.execute.electronic_execution.table.cell.newimg}    Update Dynamic Value    ${link.execution.execute.electronic_execution.table.cell.image}    ${IMGS_NAME}[${key}]
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${link.execution.execute.electronic_execution.table.cell.newimg}
        Run Keyword And Continue On Failure    Page Should Contain Link    ${link.execution.execute.electronic_execution.table.cell.newimg}
    END

Enter PDF Execution Details
    # robocop: disable=too-long-keyword
    [Arguments]    ${login_user}    ${login_password}    ${execution_data}    ${column_types}    ${document_id}
    [Documentation]    It is used to enter and verify PDF execution
    ${pdf_details}    Set Variable    ${execution_data}[PDFExecutionDetails]
    ${splitted_excel_to_row_details}    Split String    ${pdf_details}    |
    ${excel_to_row_details}    Set Variable    ${splitted_excel_to_row_details}
    FOR    ${row_no}    IN RANGE    1    ${execution_data}[NoOfRows]+1
        ${updated_row_no}    Evaluate    ${row_no}-1
        ${row_details}    Set Variable    ${excel_to_row_details}[${updated_row_no}]
        ${splitted_updated_excel_details}    Split String    ${row_details}    ,
        ${actual_result}    Set Variable    ${splitted_updated_excel_details}[0]
        ${Status}    Set Variable    ${splitted_updated_excel_details}[1]
        ${textbox_evidence}    Set Variable    ${splitted_updated_excel_details}[2]
        ${dropdown_evidence}    Set Variable    ${splitted_updated_excel_details}[3]
        ${edit}    Set Variable    ${splitted_updated_excel_details}[4]
        ${column_types}    Set Variable    ${column_types}
        ${splitted_column_types}    Split String    ${column_types}    ,
        ${splitted_column_types_count}    Get Length    ${splitted_column_types}
        FOR    ${key}    IN RANGE    0    ${splitted_column_types_count}
            ${updated_key}    Evaluate    (${key}+1)
            IF    '${splitted_column_types}[${key}]'=='Textbox Executable'
                IF    ${row_no}>1
                    ${updated_key}    Evaluate    (${updated_row_no}+1)*(${splitted_column_types_count}-1)+1
                END
                ${updated_key}    Convert To String    ${updated_key}
                ${textbox.execution.execute.electronic_execution.pdf.table.newcell}    Update Dynamic Value    ${textbox.execution.execute.electronic_execution.pdf.table.cell}    ${updated_key}
                Scroll Element Into View    ${textbox.execution.execute.electronic_execution.pdf.table.newcell}
                Click Element In VLMS    ${textbox.execution.execute.electronic_execution.pdf.table.newcell}
                IF    '${textbox_evidence}'!='None'    Upload Evidence    ${textbox_evidence}    ${execution_data}    ${document_id}
                Scroll Element Into View    (${textbox.execution.execute.electronic_execution.pdf.actual_result})[1]
                Wait Until Element Is Visible    (${textbox.execution.execute.electronic_execution.pdf.actual_result})[1]
                Wait Until Time    3
                Input Text    (${textbox.execution.execute.electronic_execution.pdf.actual_result})[1]    ${actual_result}
            ELSE IF    '${splitted_column_types}[${key}]'=='Dropdown Result'
                IF    ${row_no}>1
                    ${updated_key}    Evaluate    (${updated_row_no}+1)*(${splitted_column_types_count})
                END
                ${updated_key}    Convert To String    ${updated_key}
                ${dropdown.execution.execute.electronic_execution.pdf.table.newcell}    Update Dynamic Value    ${dropdown.execution.execute.electronic_execution.pdf.table.cell}    ${updated_key}
                Wait Until Element Is Visible    ${dropdown.execution.execute.electronic_execution.pdf.table.newcell}    ${MEDIUM_WAIT}
                Wait Until Time    1
                Double Click Element    ${dropdown.execution.execute.electronic_execution.pdf.table.newcell}
                Scroll Element Into View    (${textbox.execution.execute.electronic_execution.pdf.actual_result})[1]
                IF    '${dropdown_evidence}'!='None'    Upload Evidence    ${dropdown_evidence}    ${execution_data}    ${document_id}
                Input Text    (${textbox.execution.execute.electronic_execution.pdf.actual_result})[1]    ${actual_result}
                ${dropdown.execution.execute.electronic_execution.pdf.newresult}    Update Dynamic Value    ${dropdown.execution.execute.electronic_execution.pdf.result}    ${updated_key}
                Select From List By Label   ${dropdown.execution.execute.electronic_execution.pdf.newresult}    ${Status}
            END
        END
        Click Element In VLMS    ${button.execution.execute.electronic_execution.test.pdf_record}
        Handle Execution Electronic Sign    ${login_user}    ${login_password}
        #Verify PDF Dropdown Execution Details    ${row_no}    ${column_types}    ${login_user}    ${Status}    ${dropdown_evidence}    ${document_id}
        Verify PDF Textbox Execution Details    ${row_no}    ${column_types}    ${login_user}    ${actual_result}    ${textbox_evidence}    ${document_id}
        IF    '${edit}'=='Yes'
            Edit PDF Cells    ${TEST_USER}    ${TEST_PASSWORD}    ${execution_data}    ${column_types}    ${execution_data}[AttachmentName]
        END
    END
    Unselect Frame
    Select Frame    ${iframe.framecontent}
    Navigate To Page Title Tab    Task Details
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Edit PDF Cells
    # robocop: disable=too-long-keyword
    [Arguments]    ${login_user}    ${login_password}    ${execution_data}    ${column_types}    ${document_id}
    [Documentation]    It is used to edit the PDF execution
    ${pdf_details}    Set Variable    ${execution_data}[EditExecutionDetails]
    ${splitted_excel_to_row_details}    Split String    ${pdf_details}    |
    ${excel_to_row_details}    Set Variable    ${splitted_excel_to_row_details}
    FOR    ${row_no}    IN RANGE    1    ${execution_data}[EditNoOfRows]+1
        ${updated_row_no}    Evaluate    ${row_no}-1
        ${row_details}    Set Variable    ${excel_to_row_details}[${updated_row_no}]
        ${splitted_updated_excel_details}    Split String    ${row_details}    ,
        ${actual_result}    Set Variable    ${splitted_updated_excel_details}[0]
        ${Status}    Set Variable    ${splitted_updated_excel_details}[1]
        ${textbox_evidence}    Set Variable    ${splitted_updated_excel_details}[2]
        ${dropdown_evidence}    Set Variable    ${splitted_updated_excel_details}[3]
        ${reason_for_edit}    Set Variable    ${splitted_updated_excel_details}[4]
        ${column_types}    Set Variable    ${column_types}
        ${splitted_column_types}    Split String    ${column_types}    ,
        ${splitted_column_types_count}    Get Length    ${splitted_column_types}
        FOR    ${key}    IN RANGE    0    ${splitted_column_types_count}
            ${updated_key}    Evaluate    (${key}+1)
            IF    '${splitted_column_types}[${key}]'=='Textbox Executable'
                IF    ${row_no}>1
                    ${updated_key}    Evaluate    (${updated_row_no}+1)*(${splitted_column_types_count}-1)
                END
                ${updated_key}    Convert To String    ${updated_key}
                ${textbox.execution.execute.electronic_execution.pdf.table.newcell}    Update Dynamic Value    ${textbox.execution.execute.electronic_execution.pdf.table.cell}    ${updated_key}
                Scroll Element Into View    ${textbox.execution.execute.electronic_execution.pdf.table.newcell}
                Click Element In VLMS    ${textbox.execution.execute.electronic_execution.pdf.table.newcell}
                Scroll Element Into View    (${textbox.execution.execute.electronic_execution.pdf.actual_result})[1]
                Click Element In VLMS    (${textbox.execution.execute.electronic_execution.pdf.edit_actual_result})[6]
                IF    '${textbox_evidence}'!='None'    Upload Evidence    ${textbox_evidence}    ${execution_data}    ${document_id}
                Scroll Element Into View    (${textbox.execution.execute.electronic_execution.pdf.actual_result})[1]
                Input Text    (${textbox.execution.execute.electronic_execution.pdf.actual_result})[1]    ${reason_for_edit}
                Input Text    (${textbox.execution.execute.electronic_execution.pdf.edit_actual_result})[6]    ${actual_result}
                Modify Format And Verify History Of Textbox    ${actual_result}
                Click Element In VLMS    ${button.execution.execute.electronic_execution.test.pdf_submit}
                Handle Execution Electronic Sign    ${login_user}    ${login_password}
                Open And Verify Textbox Edit History    ${row_no}    ${column_types}    ${login_user}    ${actual_result}    ${reason_for_edit}    ${textbox_evidence}    ${document_id}
            ELSE IF    '${splitted_column_types}[${key}]'=='Dropdown Result'
                IF    ${row_no}>1
                    ${updated_key}    Evaluate    (${updated_row_no}+1)*(${splitted_column_types_count})
                END
                ${updated_key}    Convert To String    ${updated_key}
                ${dropdown.execution.execute.electronic_execution.pdf.table.newcell}    Update Dynamic Value    ${dropdown.execution.execute.electronic_execution.pdf.table.cell}    ${updated_key}
                Double Click Element    ${dropdown.execution.execute.electronic_execution.pdf.table.newcell}
                IF    '${dropdown_evidence}'!='None'    Upload Evidence    ${dropdown_evidence}    ${execution_data}    ${document_id}
                Scroll Element Into View    (${textbox.execution.execute.electronic_execution.pdf.actual_result})[1]
                Input Text    (${textbox.execution.execute.electronic_execution.pdf.actual_result})[1]    ${reason_for_edit}
                ${dropdown.execution.execute.electronic_execution.pdf.newresult}    Update Dynamic Value    ${dropdown.execution.execute.electronic_execution.pdf.result}    ${updated_key}
                Select From List By Label   ${dropdown.execution.execute.electronic_execution.pdf.newresult}    ${Status}
                Click Element In VLMS    ${button.execution.execute.electronic_execution.test.pdf_submit}
                Handle Execution Electronic Sign    ${login_user}    ${login_password}
                Open And Verify Dropdown Edit History    ${row_no}    ${column_types}    ${login_user}    ${reason_for_edit}    ${dropdown_evidence}    ${document_id}
            END
        END
    END

Open And Verify Textbox Edit History
    [Arguments]    ${row_no}    ${column_types}    ${username}    ${actual_result}    ${expected_reason_for_edit}    ${textbox_evidence}    ${document_id}
    [Documentation]    It is used to open and verify the result column history
    ${column_types}    Set Variable    ${column_types}
    ${splitted_column_types}    Split String    ${column_types}    ,
    ${splitted_column_types_count}    Get Length    ${splitted_column_types}
    FOR    ${key}    IN RANGE    0    ${splitted_column_types_count}
        ${updated_key}    Evaluate    (${key}+1)
        IF    '${splitted_column_types}[${key}]'=='Textbox Executable'
            IF    ${row_no}>1
                ${updated_row_no}    Evaluate    ${row_no}-1
                ${updated_key}    Evaluate    (${updated_row_no}+1)*(${splitted_column_types_count}-1)
            END
            ${updated_key}    Convert To String    ${updated_key}
            ${textbox.execution.execute.electronic_execution.pdf.table.newcell}    Update Dynamic Value    ${textbox.execution.execute.electronic_execution.pdf.table.cell}    ${updated_key}
            Wait Until Element Is Visible    ${textbox.execution.execute.electronic_execution.pdf.table.newcell}    ${MEDIUM_WAIT}
            Double Click Element    ${textbox.execution.execute.electronic_execution.pdf.table.newcell}
            Wait Until Element Is Visible     ${label.execution.execute.electronic_execution.pdf.actual_result.three_dot}    ${MEDIUM_WAIT}
            Click Element In VLMS    ${label.execution.execute.electronic_execution.pdf.actual_result.three_dot}
            Scroll Element Into View    ${label.execution.execute.electronic_execution.pdf.actual_result.three_dot}
            Wait Until Time    2
            Javascript Click    ${label.execution.execute.electronic_execution.pdf.actual_result.view_history}
            ${updated_row_no}    Evaluate    ${row_no}+2
            ${updated_row_no}    Convert To String    ${updated_row_no}
            Verify Textbox History    ${username}    ${actual_result}    ${expected_reason_for_edit}    ${textbox_evidence}    ${updated_row_no}    ${document_id}
            Click Element In VLMS    id=A1
        END
    END

Verify Textbox History
    [Arguments]    ${username}    ${actual_result}    ${expected_reason_for_edit}    ${textbox_evidence}    ${row_no}    ${document_id}
    [Documentation]    It is used to verify the textbox result column history details
    ${row_no}    Convert To String    ${row_no}
    ${label.execution.execute.electronic_execution.pdf.result.newhistory}    Update Dynamic Value    ${label.execution.execute.electronic_execution.pdf.result.history}    ${row_no}
    ${history}    Get Text    ${label.execution.execute.electronic_execution.pdf.result.newhistory}
    ${label.execution.execute.electronic_execution.pdf.result.newreason_for_edit}    Update Dynamic Value    ${label.execution.execute.electronic_execution.pdf.result.reason_for_edit}    ${row_no}
    ${actual_reason_for_edit}    Get Text    ${label.execution.execute.electronic_execution.pdf.result.newreason_for_edit}
    ${time}    Get Current Date    result_format=%d/%m/%Y
    ${user}    Set Variable    (${username})
    ${time_zone}    Set Variable    (${TIME_ZONE})
    ${executed_by}    Set Variable    ${LOGIN_NAME} ${user}- ${time}
    Verify String Should Contain    ${actual_result}    ${history}
    Verify String Should Contain    ${executed_by}    ${history}
    Verify String Should Contain    ${time}    ${history}
    Verify String Should Contain    ${time_zone}    ${history}
    Verify String Should Contain    ${expected_reason_for_edit}    ${actual_reason_for_edit}
    ${label.execution.execute.electronic_execution.table.cell.newbold}    Update Dynamic Value    ${label.execution.execute.electronic_execution.table.cell.bold}    ${actual_result}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.table.cell.newbold}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.table.cell.align_center}
    IF     '${textbox_evidence}'!='None' and '${textbox_evidence}'=='Image'
        Verify Img PDF Links
    ELSE IF    '${textbox_evidence}'!='None' and '${textbox_evidence}'=='File'
        ${link.execution.execute.electronic_execution.table.cell.newfile}    Update Dynamic Value    ${link.execution.execute.electronic_execution.table.cell.image}    ${document_id}
        IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        Run Keyword And Continue On Failure    Page Should Contain Link    ${link.execution.execute.electronic_execution.table.cell.newfile}
    END

Verify Dropdown History
    [Arguments]    ${username}    ${expected_reason_for_edit}    ${dropdown_evidence}    ${row_no}    ${document_id}
    [Documentation]    It is used to verify the dropdown result column history details
    ${row_no}    Convert To String    ${row_no}
    ${label.execution.execute.electronic_execution.pdf.result.newhistory}    Update Dynamic Value    ${label.execution.execute.electronic_execution.pdf.result.history}    ${row_no}
    ${history}    Get Text    ${label.execution.execute.electronic_execution.pdf.result.newhistory}
    ${time}    Get Current Date    result_format=%d/%m/%Y
    ${user}    Set Variable    (${username})
    ${time_zone}    Set Variable    (${TIME_ZONE})
    ${executed_by}    Set Variable    ${LOGIN_NAME} ${user}- ${time}
    ${label.execution.execute.electronic_execution.pdf.result.newreason_for_edit}    Update Dynamic Value    ${label.execution.execute.electronic_execution.pdf.result.reason_for_edit}    ${row_no}
    ${actual_reason_for_edit}    Get Text    ${label.execution.execute.electronic_execution.pdf.result.newreason_for_edit}
    Verify String Should Contain    ${executed_by}    ${history}
    Verify String Should Contain    ${time}    ${history}
    Verify String Should Contain    ${time_zone}    ${history}
    Verify String Should Contain    ${expected_reason_for_edit}    ${actual_reason_for_edit}
    IF     '${dropdown_evidence}'!='None' and '${dropdown_evidence}'=='Image'
        Verify Img PDF Links
    ELSE IF    '${dropdown_evidence}'!='None' and '${dropdown_evidence}'=='File'
        ${link.execution.execute.electronic_execution.table.cell.newfile}    Update Dynamic Value    ${link.execution.execute.electronic_execution.table.cell.image}    ${document_id}
        IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        Run Keyword And Continue On Failure    Page Should Contain Link    ${link.execution.execute.electronic_execution.table.cell.newfile}
    END

Open And Verify Dropdown Edit History
    [Arguments]    ${row_no}    ${column_types}    ${username}    ${expected_reason_for_edit}    ${dropdown_evidence}    ${document_id}
    [Documentation]    It is used to open and verify result column history
    ${column_types}    Set Variable    ${column_types}
    ${splitted_column_types}    Split String    ${column_types}    ,
    ${splitted_column_types_count}    Get Length    ${splitted_column_types}
    FOR    ${key}    IN RANGE    0    ${splitted_column_types_count}
        ${updated_key}    Evaluate    (${key}+1)
        IF    '${splitted_column_types}[${key}]'=='Dropdown Result'
            IF    ${row_no}>1
                ${updated_key}    Evaluate    (${row_no})*(${splitted_column_types_count}-1)
            END
            ${updated_key}    Convert To String    ${updated_key}
            ${dropdown.execution.execute.electronic_execution.pdf.table.cell}    Update Dynamic Value    ${dropdown.execution.execute.electronic_execution.pdf.table.cell}    ${updated_key}
            Wait Until Element Is Visible    ${dropdown.execution.execute.electronic_execution.pdf.table.cell}    ${MEDIUM_WAIT}
            wait until time    1
            Double Click Element    ${dropdown.execution.execute.electronic_execution.pdf.table.cell}
            Click Element In VLMS    ${label.execution.execute.electronic_execution.pdf.result.three_dot}
            Click Button In VLMS    View History
            ${updated_row_no}    Evaluate    ${row_no}+3
            ${updated_row_no}    Convert To String    ${updated_row_no}
            Verify Dropdown History    ${username}    ${expected_reason_for_edit}    ${dropdown_evidence}    ${updated_row_no}    ${document_id}
            Click Element In VLMS    id=A1
        END
    END

Modify Format And Verify History Of Textbox
    [Arguments]    ${actual_result}
    [Documentation]    It is used to modify and verify the actual result column
    ${label.execution.execute.electronic_execution.pdf.actual_result.newbold}    Update Dynamic Value    ${label.execution.execute.electronic_execution.pdf.actual_result.bold}    ${actual_result}
    Wait Until Element Is Visible     ${label.execution.execute.electronic_execution.pdf.actual_result.newbold}    ${MEDIUM_WAIT}
    Press Keys    ${label.execution.execute.electronic_execution.pdf.actual_result.newbold}    CONTROL+a
    Click Element In VLMS    ${button.execution.execute.electronic_execution.table.cell.bold}
    ${label.execution.execute.electronic_execution.table.cell.newbold}    Update Dynamic Value    ${label.execution.execute.electronic_execution.table.cell.bold}    ${actual_result}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.table.cell.newbold}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.execution.execute.electronic_execution.pdf.actual_result.three_dot}
    Scroll Element Into View    ${label.execution.execute.electronic_execution.pdf.actual_result.three_dot}
    Wait Until Time    1
    Javascript Click    ${label.execution.execute.electronic_execution.pdf.actual_result.align_center}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.table.cell.align_center}

Verify Execution Id In Control Flow Page
    [Arguments]    ${exe_no}    ${content_author_data}
    [Documentation]    It is used to verify the execution id in content flow
    Click Top Menu Icons    Home
    Navigate To Dashboard Title Tabs    Content Flow
    Select Frame    ${iframe.framecontent}
    IF    'Entity' in ${content_author_data}
        Select Value From Table Dropdown    ${content_author_data}[Entity]
    END
    Scroll Element Into View    ${label.home.content_flow.execution}
    ${splitted_exe_no}    Split String    ${exe_no}    .
    ${updated_exe.no}    Set Variable    ${splitted_exe_no}[0].${splitted_exe_no}[1]
    ${link.home.content_flow.newexecution_id}    Update Dynamic Value    ${link.home.content_flow.execution_id}    ${updated_exe.no}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${link.home.content_flow.newexecution_id}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${link.home.content_flow.newexecution_id}



Enter Non-Executabls Rows in Execution in VLMS 4.2   
    [Documentation]    This keyword is used to enter details in initiate execution page
    ${label.all.the.steps.to.executed}    Update Dynamic Value    ${label.All.the.steps.to.be.executed}    Submit
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.all.the.steps.to.executed}    ${MEDIUM_WAIT}    alert is not visible after ${MEDIUM_WAIT} seconds
    IF   '${status}'=='True'
        Wait Until Element Is Visible    ${label.all.the.steps.to.executed}    ${MEDIUM_WAIT}    alert is not visble ${MEDIUM_WAIT} in seconds
        Click Element In VLMS    ${label.all.the.steps.to.executed}
        Wait Until Element Is Visible    ${label.execution.do.you.want.to.proceed}    ${MEDIUM_WAIT}    alert is not visble ${MEDIUM_WAIT} in seconds
        Click Element In VLMS     ${label.execution.do.you.want.to.proceed}
        Unselect Frame
        Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}
        Select Frame    ${iframe.library_frame.screen}
        Select Value For Radio Button    rbtnAlltable    rbtnAlltable
        Wait Until Time    3
        Wait Until Element Is Visible    ${textbox.non-executable.rows.Reason/Justification}    ${MEDIUM_WAIT}     Textbox is not visble ${MEDIUM_WAIT} in seconds
        Input Text    ${textbox.non-executable.rows.Reason/Justification}    N/A
        Wait Until Time    2
        Click Button In VLMS    Apply
        Wait Until Element Is Visible     ${label.non-executable.Rows.updated.sucessfully}    ${MEDIUM_WAIT}    alert is not visble ${MEDIUM_WAIT} in seconds
        Wait Until Time    3
        Click Element In VLMS    ${label.non-executable.Rows.updated.sucessfully}
        Unselect Frame
        Wait Until Element Is Visible     ${label.non-executable.Rows.Close.Icon}    ${MEDIUM_WAIT}    alert is not visble ${MEDIUM_WAIT} in seconds
        Click Element In VLMS    ${label.non-executable.Rows.Close.Icon}
        Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
        Select Frame    ${iframe.framecontent}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${button.universal.submit}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    
Click on Dashboard button 
    [Documentation]  This keyword will click on dashboad button setting on homepage of VLMS
    ${status}=    Run Keyword And Return Status    Page Should Contain Element    ${button.home.Dashboard.Tab}    ${SHORT_WAIT}
    IF    '${status}'==True
    Select Frame    ${iframe.framecontent}
    Wait Until Element Is Visible     ${button.home.settings}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.home.settings}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${checkbox.dashboard.settings}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${checkbox.dashboard.settings}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.home.dashboard.save}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.home.dashboard.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Enter Execution Expected and Actual Result
    [Documentation]    This keyword is used to enter execution actual result
    [Arguments]    ${frame_locator}    ${input_locator}    ${actual_result}
    Wait Until Element Is Visible    ${label.execution.Expected.Result}    ${MEDIUM_WAIT}
    Scroll To Element    ${label.execution.Expected.Result}
    Wait Until Time    1
    Click Element In VLMS    ${label.execution.Expected.Result}
    Wait Until Element Is Visible    ${frame_locator}    ${LONG_WAIT}
    Select Frame    ${frame_locator}
    ${text}    Get Text    ${input_locator}
    IF    '${text}'!=''    Clear Element Text    ${input_locator}
    Press Keys    ${input_locator}    ${actual_result}
    Switch To Parent Frame

Dashboard Selection in Home Page
    ${status}    Run Keyword And Return Status    Page Should Contain Element    ${Home.Tab.Dasboard.Icon}    ${SHORT_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    IF    '${status}'=='False'
       Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
       Select Frame    ${iframe.framecontent}
       Wait Until Element Is Visible    ${Home.my.Task.Settings}    ${MEDIUM_WAIT}    Setting Icon is not visible ${MEDIUM_WAIT} in seconds  
       Click Element In VLMS    ${Home.my.Task.Settings}
       IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
       Wait Until Element Is Visible     ${Dashboad.Selection.Checkbox.Home}    ${MEDIUM_WAIT}    Checkbox is not be visible ${MEDIUM_WAIT} in seconds      
       Click Element In VLMS    ${Dashboad.Selection.Checkbox.Home}
       Wait Until Element Is Visible     ${Home.Dashboard.Save.button}    ${MEDIUM_WAIT}    Save button is not be visible ${MEDIUM_WAIT} in seconds      
       Click Element In VLMS    ${Home.Dashboard.Save.button}
       Unselect Frame
       IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END

Navigate To Approve Transfer Task Screen
    [Documentation]    This keyword is used to navigate to the approve exception page
    [Arguments]    ${exception_no}
    Navigate To Module Tab    Execution    Approve    Execution Transfer    Transfer Execution Task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Search And Select The Value From The Section    ${exception_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Accept Transfer Execution Task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details For Electronic Re-Execution
    [Arguments]    ${execution_data}
    [Documentation]    This keyword is used to re-execute and Verify electronic re-execution tasks
    ${splitted_execution_data}    Split String    ${execution_data}[ReExecutionData]    |
    ${splitted_execution_data_count}    Get Length    ${splitted_execution_data}
    FOR    ${count}    IN RANGE    0    ${splitted_execution_data_count}
        ${execution_details}    Split String    ${splitted_execution_data}[${count}]    ,
        ${row_no}    Set Variable    ${execution_details}[0]
        ${execution_status}    Set Variable    ${execution_details}[1]
        ${actual_result}    Set Variable    ${execution_details}[2]
        Wait Until Element Is Visible    ${dropdown.execution.execute.electronic_execution.row}    ${MEDIUM_WAIT}
        Wait Until Element Clickable     ${dropdown.execution.execute.electronic_execution.row}
        Select From List By Label    ${dropdown.execution.execute.electronic_execution.row}    ${row_no}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${label.execution.execute.electronic_execution.go}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Execution Status    ${execution_status}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Execution Actual Result    ${iframe.execution.execute.electronic_execution.actual_result}    ${textbox.execution.execute.electronic_execution.actual_result}    ${actual_result}
        Click Element In VLMS    ${button.execution.execute.electronic_execution.record}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    wait until time    2
    ${status}    Run Keyword And Return Status   Wait Until Element Is Visible    ${execution.re-execute.no.executable.rows.remaining}    ${MEDIUM_WAIT}
    IF    '${status}'=='True'
        Wait Until Element Is Visible    ${button.alert.no.executable.rows.remaining}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${button.alert.no.executable.rows.remaining}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}    
    END    
    Click Button In VLMS    Back
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${RE_EXECUTED_SUCCESS_MESSAGE}    Set Variable    Test Steps have been Re-Executed for Exception ${DEVIATION_NO} for ${EXECUTION_TASK_ENTITY} .
    Set Test Variable    ${RE_EXECUTED_SUCCESS_MESSAGE}

Upload Attachment Document in Audit Trail
    [Documentation]    This keyword is used to upload document in audit trail section
    [Arguments]    ${file_name}
    #Wait Until Element Is Visible    ${textbox.attachments.browse.input}    ${MEDIUM_WAIT}
    Choose File    ${textbox.attachments.browse.input}    ${EXECDIR}\\ImportFiles\\${file_name}
    wait until time    2

 Removing Attachments in Audit Trail
    [Arguments]    ${execution_data}
    [Documentation]    This keyword is used to Remove Attachment in audit trail
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.Attachment.title}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        Wait Until Element Is Visible    ${label.Attachment.title}    ${SHORT_WAIT}
    END
    ${label.new.Attachment.title.verfication}    Get Text    ${label.Attachment.title.verfication}
    Verify String Should Be Equal    ${execution_data}[Attachment name]    ${label.new.Attachment.title.verfication}
    ${checkbox.new.Attachment.selection}    Update Dynamic Value    ${checkbox.Audit.Attachment.selection}   ${execution_data}[Attachment name]
    Wait Until Element Is Visible    ${checkbox.new.Attachment.selection}    ${MEDIUM_WAIT}    Checkbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${checkbox.new.Attachment.selection}
    Wait Until Element Is Visible    ${icon.Attachment.Remove}    ${MEDIUM_WAIT}    Checkbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${icon.Attachment.Remove}
    Wait Until Element Clickable    ${textbox.attachment.termination.comments}
    Wait Until Element Is Visible    ${textbox.attachment.termination.comments}    ${MEDIUM_WAIT}    Textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    Javascript Click    ${textbox.attachment.termination.comments}
    Input Text    ${textbox.attachment.termination.comments}    Terminating
    Wait Until Element Is Visible    ${button.terminate.comments.submit}    ${MEDIUM_WAIT}    Textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.terminate.comments.submit}
    Wait Until Element Is Visible    ${button.notification.Attchment.removed}    ${MEDIUM_WAIT}    Textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.notification.Attchment.removed}

Upload Attachments in Audit Trail
    [Arguments]    ${execution_data}
    [Documentation]    This keyword is used to upload attachments in audit trail section
    Wait Until Element Is Visible    ${image.Audit.trail.expand.button}    ${MEDIUM_WAIT}
    Scroll Till Element Is Visible    ${image.Audit.trail.expand.button}
    wait until time    2
    Wait Until Element Is Visible    ${image.Audit.trail.expand.button}    ${MEDIUM_WAIT}
    Wait Until Element Clickable    ${image.Audit.trail.expand.button}
    Click Element In VLMS    ${image.Audit.trail.expand.button}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.Audit.Trail.Attachments}     ${MEDIUM_WAIT}   Add link is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll To Element    ${button.Audit.Trail.Attachments}
    Wait Until Element Clickable    ${button.Audit.Trail.Attachments}
    Click Element In VLMS    ${button.Audit.Trail.Attachments}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible     ${link.document.attachments.add}     ${MEDIUM_WAIT}    Add link is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${link.document.attachments.add}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.library_frame.screen}
    Wait Until Element Clickable    ${textbox.Attachment.Title}
    Input Text    ${textbox.Attachment.Title}    ${execution_data}[Attachment name]
    Upload Attachment Document in Audit Trail    ${execution_data}[FileName]
    Wait Until Time    5
    Wait Until Element Is Visible     ${button.execution.audit.trail.upload}    ${MEDIUM_WAIT}
    Wait Until Element Is Enabled     ${button.execution.audit.trail.upload}
    Wait Until Element Clickable    ${button.execution.audit.trail.upload}
    Click Element In VLMS     ${button.execution.audit.trail.upload}
    Wait Until Element Is Visible    ${button.upload.file.confirmation.on}     ${MEDIUM_WAIT}    upload confirmation is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.upload.file.confirmation.on}
    #Removing Attachments in Audit Trail    ${execution_data}
    Unselect Frame
    Wait Until Element Is Visible    ${button.upload.attchment.close}
    Click Element In VLMS    ${button.upload.attchment.close}

Select Value From Dropdown With Index
    [Documentation]    This keyword is used to select value from a dropdown with index based
    [Arguments]    ${dropdown_name}    ${dropdown_value}    ${index}
    ${index}    Set Variable    1
    ${dropdown.common.newselect}    Update Dynamic Value    (${dropdown.common.select})[${index}]    ${dropdown_name}
    Wait Until Element Is Visible    ${dropdown.common.newselect}    ${MEDIUM_WAIT}    ${dropdown_name} dropdown is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Time    2
    Javascript Click    ${dropdown.common.newselect}
    ${dropdown.common.select.newvalue}    Update Dynamic Value    ${dropdown.common.select.value}    ${dropdown_value}
    ${dropdown_value}    Run Keyword And Return Status    Wait Until Element Is Visible    ${dropdown.common.select.newvalue}    ${SHORT_WAIT}
    IF    '${dropdown_value}'=='False'
        Click Element In VLMS    ${dropdown.common.newselect}
    END
    Wait Until Element Is Visible    ${dropdown.common.select.newvalue}    ${MEDIUM_WAIT}    ${dropdown_value} is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${dropdown.common.select.newvalue}

Select Value From Dropdown With Index Assesment
    [Arguments]    ${dropdown_name}    ${dropdown_value}    ${index}
    [Documentation]    This keyword is used to select value from a dropdown
    ${dropdown.common.newselect}    Update Dynamic Value    (${dropdown.common.select})[${index}]    ${dropdown_name}
    Wait Until Element Is Visible    ${dropdown.common.newselect}    ${MEDIUM_WAIT}    ${dropdown_name} dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Till Element Is Visible    ${dropdown.common.newselect}
    Wait Until Element Is Clickable And Click    ${dropdown.common.newselect}    15
    ${dropdown.common.select.newvalue}    Update Dynamic Value    ${dropdown.common.select.value}    ${dropdown_value}
    Wait Until Element Is Visible    ${dropdown.common.select.newvalue}    ${MEDIUM_WAIT}    ${dropdown_value} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Element Into View    ${dropdown.common.select.newvalue}
    Click Element In VLMS    ${dropdown.common.select.newvalue}    
    Wait Until Progressbar With IFrame    ${LONG_WAIT} 

Split Execution selection
    [Arguments]    ${exception_data}
    [Documentation]    In electronic execution split the task and assigned to user
    IF    'Available Executor' in ${exception_data}    Swipe Values Between Groups    ${exception_data}[Available Executor]    lbAvailableExec    lbSelectedExec    btnAddExc
    ${users}    Create List    ${split user1}    ${split user2} 
    ${index}    Set Variable    1
    ${value}    Set Variable    0
    ${date index}    Set Variable    2
    ${Splitted Executor group}    Split String    ${AVAILABLE_GROUP_USERS}    ,
    ${repitiotion}    Get Length    ${Splitted Executor group}
    FOR    ${count}    IN RANGE    0    ${repitiotion}
        ${Splitted Executor group}    Split String    ${AVAILABLE_GROUP_USERS}    ,
        ${Splitted Tables}    Split String    ${exception_data}[Table Selection]    ,
        ${user1}    Set Variable    ${Splitted Executor group}[0]
        ${table1}    Set Variable    ${Splitted Tables}[0]
        Wait Until Element Is Visible    ${button.execution.split.add.click}    ${MEDIUM_WAIT}    dropdown select is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${button.execution.split.add.click}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${dropdown.execution.executor.group.selection})[${index}]    ${MEDIUM_WAIT}    dropdown select is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    (${dropdown.execution.executor.group.selection})[${index}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown With Index    drpExecutor-container    ${Splitted Executor group}[${value}]    ${index}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${dropdown.table.selection.click})[${index}]    ${MEDIUM_WAIT}    dropdown select is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    (${dropdown.table.selection.click})[${index}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Input Text    (${ddropdown.table.selection.serach.field})[${index}]    ${Splitted Tables}[${value}]
        wait until time    2
        Wait Until Element Clickable    (${checkbox.execution.table.selection.select.all})[${index}]
        Select Checkbox    (${checkbox.execution.table.selection.select.all})[${index}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${icon.execution.calendar})[${index}]    ${MEDIUM_WAIT}    dropdown select is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Calendar Icon In Vlms    (${icon.execution.calendar})[${index}]
        Wait Until Element Is Visible    //select[contains(@id,'ctl0${date index}_txtboxtargetDate_DrpPnl_Calendar1_506')]    ${MEDIUM_WAIT}    Year dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
        Select From List By Label    //select[contains(@id,'ctl0${date index}_txtboxtargetDate_DrpPnl_Calendar1_506')]    ${exception_data}[Year]
        Wait Until Element Is Visible    //select[contains(@id,'ctl0${date index}_txtboxtargetDate_DrpPnl_Calendar1_504')]    ${MEDIUM_WAIT}    Year dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
        Select From List By Label    //select[contains(@id,'ctl0${date index}_txtboxtargetDate_DrpPnl_Calendar1_504')]    ${exception_data}[Month]
        ${button.calendar.date.newoptions}    Update Dynamic Values    ${button.calendar.date.options}    ${exception_data}[Date]    ctl0${date index}_txtboxtargetDate
        Wait Until Element Is Visible    ${button.calendar.date.newoptions}
        Click Element In VLMS    ${button.calendar.date.newoptions}
        ${index}    Evaluate    ${index}+1
        ${value}    Evaluate    ${value}+1
        ${date index}    Evaluate    ${date index}+1
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Predecessor' in ${exception_data}    Select Value From Dropdown With Index    ddlDependency    ${exception_data}[Predecessor]    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Process' in ${exception_data}    Option Value From Dropdown With Index    ddlProcess    ${exception_data}[Process]    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT} 
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Do you want to proceed?    ${SHORT_WAIT}
    IF    '${status}'=='True'     Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${exception_data}[ContentType] document execution task ${execution_id} for ${ENTITY} - PPT-I has been Split and routed to Secondary Executors
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${exception_data}[ContentType] document execution task ${execution_id} for ${ENTITY} - PPT-I has been Split and routed to Secondary Executors
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
   
Enter Assess Exception With Decisions More Info And Re-Execute
    [Documentation]    This keyword is used to enter assess exception details
    [Arguments]    ${decision}    ${re_execute_row_no}=None
    Wait Until Element Is Visible    ${label.execution.execute.exception.open_exception}   ${MEDIUM_WAIT}   Open Exception grid is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    Assess
    Wait Until Element Is Visible
    ...    ${label.execution.execute.exception.exception_assessment_template}
    ...    ${MEDIUM_WAIT}
    ...    Exception Assessment Template Screen is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    IF    '${decision}'=='More Information Required'
        Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution.exception_template}    ${MEDIUM_WAIT}
        Select Frame    ${iframe.execution.execute.electronic_execution.exception_template}
        Wait Until Element Is Visible    ${textbox.execution.execute.electronic_execution.execution_template_textarea}    ${MEDIUM_WAIT}
        Input Text    ${textbox.execution.execute.electronic_execution.execution_template_textarea}    More Information Needed
        Switch To Parent Frame
        Select Value From Dropdown    ddlDecision    ${decision}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Scroll To Element    ${button.universal.submit}
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${ASSESS_EXCEPTION_MESSAGE}    Set Variable
        ...    More Information Exception Assessment for Exception ${DEVIATION_NO} has been initiated
        Set Test Variable    ${ASSESS_EXCEPTION_MESSAGE}
    END
    IF    '${decision}'=='Re-Execute' and '${re_execute_row_no}'!='None'
        Select Value From Dropdown    ddlDecision    ${decision}
        Wait Until Element Is Visible    ${textbox.execution.execute.electronic_execution.re_execution_rows}    ${MEDIUM_WAIT}
        Wait Until Element Clickable    ${textbox.execution.execute.electronic_execution.re_execution_rows}
        Scroll Element Into View    ${textbox.execution.execute.electronic_execution.re_execution_rows}
        Wait Until Time    2
        Input Text    ${textbox.execution.execute.electronic_execution.re_execution_rows}    ${re_execute_row_no}
        Select Value For Radio Button    rdoNo    rdoNo
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Scroll To Element    ${button.universal.submit}
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${RE_EXECUTE_EXCEPTION_MESSAGE}    Set Variable    Re-Execute Exception Assessment for Exception ${DEVIATION_NO} has been initiated
        Set Test Variable    ${RE_EXECUTE_EXCEPTION_MESSAGE}
    END    

Enter Assess Exception with Approval
    [Documentation]    This keyword is used to enter assess exception details
    [Arguments]    ${decision}    ${re_execute_row_no}=None
    Wait Until Element Is Visible    ${label.execution.execute.exception.open_exception}    ${MEDIUM_WAIT}    Open Exception grid is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    Assess
    Wait Until Element Is Visible    ${label.execution.execute.exception.exception_assessment_template}    ${MEDIUM_WAIT}    Exception Assessment Template Screen is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    IF    '${decision}'=='More Information Required'
        Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution.exception_template}    ${MEDIUM_WAIT}
        Select Frame    ${iframe.execution.execute.electronic_execution.exception_template}
        Input Text    ${textbox.execution.execute.electronic_execution.execution_template_textarea}    More Information Needed
        Switch To Parent Frame
        Select Value From Dropdown    ddlDecision    ${decision}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Clickable    ${button.universal.submit}
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${ASSESS_EXCEPTION_MESSAGE}    Set Variable    More Information Exception Assessment for Exception ${DEVIATION_NO2} has been initiated
        Set Test Variable    ${ASSESS_EXCEPTION_MESSAGE}
    END
    IF    '${decision}'=='Re-Execute' and '${re_execute_row_no}'!='None'
        Select Value From Dropdown    ddlDecision    ${decision}
        Wait Until Element Is Visible    ${textbox.execution.execute.electronic_execution.re_execution_rows}    ${MEDIUM_WAIT}
        Scroll Element Into View    ${textbox.execution.execute.electronic_execution.re_execution_rows}
        Input Text    ${textbox.execution.execute.electronic_execution.re_execution_rows}    ${re_execute_row_no}
        Select Value For Radio Button    rdoNo    rdoNo
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Clickable    ${button.universal.submit}
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${RE_EXECUTE_EXCEPTION_MESSAGE}    Set Variable    Re-Execute Exception Assessment for Exception ${DEVIATION_NO} has been initiated
        Set Test Variable    ${RE_EXECUTE_EXCEPTION_MESSAGE}
    END

Enter Details In Initiate Deviations With Deliverable
    [Documentation]    This keyword is used to enter details for failed executions
    [Arguments]    ${exception_data}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.deviation_no}    ${LONG_WAIT}    Deviation number is not visible after waiting for ${LONG_WAIT} seconds
    ${deviation_no}    Get Text    ${label.execution.execute.electronic_execution.deviation_no}
    ${deviation_no}    Get Text    ${label.execution.execute.electronic_execution.deviation_no}
    Set Suite Variable    ${DEVIATION_NO}
    IF    'DiscrepencyForm' in ${exception_data}
        Select Value From Dropdown    ddlGroupType    ${exception_data}[DiscrepencyForm]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution.exception_template}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.execution.execute.electronic_execution.exception_template}
    Wait Until Element Clickable    ${textbox.execution.execute.electronic_execution.execution_template_textarea}
    IF    'ExceptionComment' in ${exception_data}
        Input Text    ${textbox.execution.execute.electronic_execution.execution_template_textarea}    ${exception_data}[ExceptionComment]
    END
    Switch To Parent Frame
    Wait Until Element Is Visible    ${dropdown.exception.template.selection}    ${MEDIUM_WAIT}
    Wait Until Element Clickable    ${dropdown.exception.template.selection}
    Click Element In VLMS    ${dropdown.exception.template.selection}
    Wait Until Element Is Visible    ${dropdown.exception.template.selection.list}    ${LONG_WAIT}    Exception template list is not visible after waiting for ${LONG_WAIT} seconds
    Get Dropdown Text    ${dropdown.exception.template.selection.list}
    IF    'Deliverables Required' in ${exception_data}    Select Value For Radio Button    rdoDelYes    ${exception_data}[Deliverables Required]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Deliverable and Action In Exception Template     ${exception_data}
    IF    'DeviationGroupAssignment' in ${exception_data}    Select Value For Radio Button    radio    ${exception_data}[DeviationGroupAssignment]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ExceptionComment' in ${exception_data}    Enter Comments/Description    txtComments    ${exception_data}[ExceptionComment]
    Click Button In VLMS    Save
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${DEVIATION_Saved_MESSAGE}    Set Variable    Exception ${DEVIATION_NO} has been saved
    Set Test Variable    ${DEVIATION_Saved_MESSAGE}
    Submit Electronic Sign and confirmation verification    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${DEVIATION_Saved_MESSAGE}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Saved Deviations In Exception    ${exception_data}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${DEVIATION_SUCCESS_MESSAGE}    Set Variable    Exception ${DEVIATION_NO} has been created
    Set Test Variable    ${DEVIATION_SUCCESS_MESSAGE}
    Submit Electronic Sign and confirmation verification    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${DEVIATION_SUCCESS_MESSAGE}

Verify Saved Deviations In Exception
    [Documentation]    This keyword is used verify the exception is present on deviation grid
    [Arguments]    ${exception_data}
    Wait Until Element Is Visible
    ...    ${button.execution.create.exception}
    ...    ${MEDIUM_WAIT}
    ...    Exception button is not visible afert ${MEDIUM_WAIT} in seconds
    Wait Until Element Is Visible    ${label.execution.saved.exception.grid}
    Click Element In VLMS    ${label.execution.saved.exception.grid}
    Verify String Should Be Equal    ${label.saved.exception.value}    ${DEVIATION_NO}
    ${new.saved.deviation.Exception.click}    Update Dynamic Value
    ...    ${label.saved.Deviation.exception.No}
    ...    ${DEVIATION_NO}
    Wait Until Element Is Visible
    ...    ${new.saved.deviation.Exception.click}
    ...    ${MEDIUM_WAIT}
    ...    Exception number is not visible afert ${MEDIUM_WAIT} in seconds
    Click Element In VLMS    ${new.saved.deviation.Exception.click}

Select Deliverable and Action In Exception Template
    [Documentation]    This keyword is used to select deliverable and action in exception template
    [Arguments]    ${execution_data}
    Click Button In VLMS    Add Deliverables
    Wait Until Element Is Visible    ${label.exception.content.type.add.deliverable}    ${MEDIUM_WAIT}
    Scroll To Element    ${button.universal.submit}
    Click Element In VLMS    ${label.exception.content.type.add.deliverable}
    ${new.exception.content.type.selection}    Update Dynamic Values    ${dropdown.exeption.add.deliverables}    ddlVT    ${execution_data}[Deliverable]
    Click Element In VLMS    ${new.exception.content.type.selection}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.exception.content.type.Action}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.exception.content.type.Action}
    ${new.exception.Action.selection}    Update Dynamic Value    ${dropdown.exeption.select.Action}    Bind – Approved Documents
    Click Element In VLMS    ${new.exception.Action.selection}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${dropdown.exception.select.Document}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${dropdown.exception.select.Document}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    (${dropdown.execution.exception.select.document})[2]    ${MEDIUM_WAIT}
    Click Element In VLMS    (${dropdown.execution.exception.select.document})[2]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.exception.deliverables.save}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.exception.deliverables.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Task Details And Navigate To Exception screen
    [Documentation]    This keyword is used to enter the task details and navigate to electronic execution
    [Arguments]    ${execution_data}
    Select The Section    Electronic Execution Tasks
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Search And Select The Value From The Section    ${EXECUTION_ID}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    lblreviewed
    IF    '${status}'=='False'
        Wait Until Keyword Succeeds    ${PDF_LOADING_TIME}    10    Verify Document Is Ready To Execute
    END
    IF    'SplitExecution' in ${execution_data}
        Select Value For Radio Button    radio    ${execution_data}[SplitExecution]
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Task Details And Route To Approve The Execution
    [Documentation]    This keyword is used to enter the task details and navigate to electronic execution
    [Arguments]    ${execution_data}
    Select The Section    Electronic Execution Tasks
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Search And Select The Value From The Section    ${EXECUTION_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    lblreviewed
    IF    '${status}'=='False'
        Wait Until Keyword Succeeds    ${PDF_LOADING_TIME}    10    Verify Document Is Ready To Execute
    END
    IF    'SplitExecution' in ${execution_data}
        Select Value For Radio Button    radio    ${execution_data}[SplitExecution]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Element Is Visible    ${checkbox.execution.execute.electronic_execution.confirm_routing}    ${MEDIUM_WAIT}    Confirm routing checkbox is not visible after waiting for ${MEDIUM_WAIT}seconds
    Wait Until Element Is Enabled    ${checkbox.execution.execute.electronic_execution.confirm_routing}    ${MEDIUM_WAIT}
    Select Checkbox    ${checkbox.execution.execute.electronic_execution.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${execution_data}    Select Value From Dropdown    select2-ddlRoute-container    ${execution_data}[RouteFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.universal.submit}
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}    Submit button is not visible ${MEDIUM_WAIT} in seconds
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Non-Executabls Rows in Execution in VLMS 4.2
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${APPROVAL_EXECUTION_MESSAGE}    Set Variable    ${execution_data}[ContentType] execution ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been routed for Approval
    Set Test Variable    ${APPROVAL_EXECUTION_MESSAGE} 

Navigate To Initiate Exception Screen With Deliverable
    [Documentation]    This keyword is used to navigate to initiate exception screen
    [Arguments]    ${execution_data}    ${USER}    ${USER_PASSWORD}
    Wait Until Element Is Visible    ${label.Electronic.Execution.Action}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.Electronic.Execution.Action}
    Wait Until Element Is Visible    ${label.Electronic.Execution.Deviation}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.Electronic.Execution.Deviation}
    Wait Until Element Is Visible    ${label.Electronic.Execution.Create.Deviation}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.Electronic.Execution.Create.Deviation}
    Enter Details In Initiate Deviations With Deliverable    ${execution_data}    ${USER}    ${USER_PASSWORD}

Navigate To Initiate Exception Screen
    [Documentation]    This keyword is used to navigate to initiate exception screen
    [Arguments]    ${execution_data}
    Wait Until Element Is Visible    ${label.Electronic.Execution.Action}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.Electronic.Execution.Action}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.Electronic.Execution.Deviation}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.Electronic.Execution.Deviation}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.Electronic.Execution.Create.Deviation}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.Electronic.Execution.Create.Deviation}  
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Submit Electronic Sign And Confirmation Verification
    [Documentation]    It is used to Verify Confirmation Message
    [Arguments]    ${login_user}    ${login_password}    ${message}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.electronic_sign.popup}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    END

    Wait Until Element Is Visible
    ...    ${label.notification_popup.message}
    ...    ${MEDIUM_WAIT}
    ...    Message is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_msg}    Get Text    ${label.notification_popup.message}
    Verify String Should Be Equal    ${actual_msg}    ${message}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Element Is Visible
    ...    ${button.success_alert.ok}
    ...    ${MEDIUM_WAIT}
    ...    Ok button is not visible after waiting for ${MEDIUM_WAIT} seconds
    Javascript Click    ${button.success_alert.ok}

Enter Assess Exception With Decisions
    [Documentation]    This keyword is used to enter assess exception details
    [Arguments]    ${execution_data}    ${decision}    ${re_execute_row_no}=None
    Wait Until Element Is Visible
    ...    ${label.execution.execute.exception.open_exception}
    ...    ${MEDIUM_WAIT}
    ...    Open Exception grid is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible
    ...    ${label.execution.execute.exception.open_exception}
    ...    ${MEDIUM_WAIT}
    ...    Open Exception grid is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    Assess
    Wait Until Element Is Visible
    ...    ${label.execution.execute.exception.exception_assessment_template}
    ...    ${MEDIUM_WAIT}
    ...    Exception Assessment Template Screen is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    IF    '${decision}'=='More Information Required'
        Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution.exception_template}    ${MEDIUM_WAIT}
        Select Frame    ${iframe.execution.execute.electronic_execution.exception_template}
        Input Text
        ...    ${textbox.execution.execute.electronic_execution.execution_template_textarea}
        ...    More Information Needed
        Switch To Parent Frame
        Select Value From Dropdown    ddlDecision    ${decision}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${ASSESS_EXCEPTION_MESSAGE}    Set Variable
        ...    More Information Exception Assessment for Exception ${DEVIATION_NO} has been initiated
        ${ASSESS_EXCEPTION_MESSAGE}    Set Variable
        ...    More Information Exception Assessment for Exception ${DEVIATION_NO} has been initiated
        Set Test Variable    ${ASSESS_EXCEPTION_MESSAGE}
    END
    IF    '${decision}'=='Re-Execute' and '${re_execute_row_no}'!='None'
        Select Value From Dropdown    ddlDecision    ${decision}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.execution.execute.electronic_execution.re_execution_rows}
        Scroll Element Into View    ${textbox.execution.execute.electronic_execution.re_execution_rows}
        Input Text    ${textbox.execution.execute.electronic_execution.re_execution_rows}    ${re_execute_row_no}
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${RE_EXECUTE_EXCEPTION_MESSAGE}    Set Variable
        ...    Re-Execute Exception Assessment for Exception ${DEVIATION_NO} has been initiated
        ${RE_EXECUTE_EXCEPTION_MESSAGE}    Set Variable
        ...    Re-Execute Exception Assessment for Exception ${DEVIATION_NO} has been initiated
        Set Test Variable    ${RE_EXECUTE_EXCEPTION_MESSAGE}
    END
    IF    '${decision}'=='Suspend Execution'
        Select Value From Dropdown    ddlDecision    ${decision}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Clickable    ${button.universal.submit}
        Scroll Element Into View    ${button.universal.submit}
        IF    'Approval Required' in ${execution_data}
            Select Value For Radio Button    radio    ${execution_data}[Approval Required]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${SUSPENDED_EXCEPTION_MESSAGE}    Set Variable
        ...    Suspend Execution Assessment for Exception ${DEVIATION_NO} has been initiated
        Set Test Variable    ${SUSPENDED_EXCEPTION_MESSAGE}
    END
    IF    '${decision}'=='No Impact / Approval'
        Select Value From Dropdown    ddlDecision    ${decision}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Clickable    ${button.universal.submit}
        Scroll Element Into View    ${button.universal.submit}
        IF    'Approval Required' in ${execution_data}
            Select Value For Radio Button    radio    ${execution_data}[Approval Required]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${NO_IMPACT_EXCEPTION_MESSAGE}    Set Variable
        ...    No Impact Decision has been initiated for the Exception ${DEVIATION_NO}
        Set Test Variable    ${NO_IMPACT_EXCEPTION_MESSAGE}
        ${NO_IMPACT_EXCEPTION_MESSAGE}    Set Variable
        ...    No Impact Decision has been initiated for the Exception ${DEVIATION_NO}
        Set Test Variable    ${NO_IMPACT_EXCEPTION_MESSAGE}
    END
    IF    '${decision}'=='Change Control'
        Select Value From Dropdown    ddlDecision    ${decision}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Clickable    ${button.universal.submit}
        Scroll Element Into View    ${button.universal.submit}
        IF    'Allow to take other decision when CCR is In-Progress' in ${execution_data}
            Select Value For Radio Button    rbtnDeviFlowYes    ${execution_data}[Allow to take other decision when CCR is In-Progress]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF    'Approval Required' in ${execution_data}
            Select Value For Radio Button    radio    ${execution_data}[Approval Required]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF    'Allow to take other decision when CCR is In-Progress' in ${execution_data}
            Select Value For Radio Button    rbtnDeviFlowYes    ${execution_data}[Allow to take other decision when CCR is In-Progress]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF    'Approval Required' in ${execution_data}
            Select Value For Radio Button    radio    ${execution_data}[Approval Required]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${CHANGE_CONTROL_EXCEPTION_MESSAGE}    Set Variable    CCR for Exception ${DEVIATION_NO} has been initiated
        Set Test Variable    ${CHANGE_CONTROL_EXCEPTION_MESSAGE}
    END
    IF    '${decision}'=='Defer Exception'
        Select Value From Dropdown    ddlDecision    ${decision}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Clickable    ${button.universal.submit}
        Scroll Element Into View    ${button.universal.submit}
        IF    'Approval Required' in ${execution_data}
            Select Value For Radio Button    radio    ${execution_data}[Approval Required]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${DEFER_EXCEPTION_MESSAGE}    Set Variable
        ...    Defer Exception Assessment for Exception ${DEVIATION_NO} has been initiated
        Set Test Variable    ${DEFER_EXCEPTION_MESSAGE}
    END

To verify Change Control Exception And Taking Decisions
    [Documentation]    This keyword is used to take Change Control Exception
    [Arguments]    ${execution_data}    ${decision}
    Wait Until Element Is Visible    ${label.execution.execute.exception.open_exception}    ${MEDIUM_WAIT}    Open Exception grid is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    Assess
    Wait Until Element Is Visible    ${label.execution.execute.exception.exception_assessment_template}    ${MEDIUM_WAIT}    Exception Assessment Template Screen is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Element Is Visible     ${button.universal.submit}
    Scroll To Element    ${button.universal.submit}
    Wait Until Element Clickable    ${button.universal.submit}
    Click Element In VLMS    ${dropdown.decision.value}
    ${decision}    Set Variable    ${execution_data}[Change Control]
    ${Updated.value.decision.verification}    Update Dynamic Value    ${dropdown.decision.value.verification}    ${decision}
    Element Should Be Visible    ${Updated.value.decision.verification}
    Click Element In VLMS    ${dropdown.decision.value}
    IF    '${decision}'=='Change Control'
        Select Value From Dropdown    ddlDecision    ${decision}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.universal.submit}
        Scroll Element Into View    ${button.universal.submit}
        IF    'Allow to take other decision when CCR is In-Progress' in ${execution_data}
            Select Value For Radio Button    rbtnDeviFlowYes    ${execution_data}[Allow to take other decision when CCR is In-Progress]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF    'Approval Required' in ${execution_data}
            Select Value For Radio Button    radio    ${execution_data}[Approval Required]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${CHANGE_CONTROL_EXCEPTION_MESSAGE}    Set Variable    CCR for Exception ${DEVIATION_NO} has been initiated
        Set Test Variable    ${CHANGE_CONTROL_EXCEPTION_MESSAGE}
    END

To verify Transfer Exception And Taking Decisions
    [Documentation]    This keyword is used to take transfer exception
    [Arguments]    ${execution_data}    ${decision}
    Wait Until Element Is Visible    ${label.execution.execute.exception.open_exception}    ${MEDIUM_WAIT}    Open Exception grid is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    Assess
    Wait Until Element Is Visible    ${label.execution.execute.exception.exception_assessment_template}    ${MEDIUM_WAIT}    Exception Assessment Template Screen is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Element Is Visible    ${button.universal.submit}
    Scroll To Element    ${button.universal.submit}
    Wait Until Element Clickable    ${dropdown.decision.value}
    Click Element In VLMS    ${dropdown.decision.value}
    ${Updated.value.decision.verification}    Update Dynamic Value    ${dropdown.decision.value.verification}    ${decision}
    Element Should Be Visible    ${Updated.value.decision.verification}
    Click Element In VLMS    ${dropdown.decision.value}
    IF    '${decision}'=='Transfer Exception'
        Select Value From Dropdown    ddlDecision    ${decision}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
        Wait Until Element Clickable    ${button.universal.submit}
        Scroll Element Into View    ${button.universal.submit}
        IF    'Transfer user' in ${execution_data}
            Select Value From Dropdown    select2-ddlForwardTo    ${TRANSFER_USER}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${TRANFER_EXCEPTION_MESSAGE}    Set Variable    Exception Assessment for Exception ${DEVIATION_NO} has been transferred
        Set Test Variable    ${TRANFER_EXCEPTION_MESSAGE}
    END
        ${TRANFER_EXCEPTION_MESSAGE}    Set Variable    Exception Assessment for Exception ${DEVIATION_NO} has been transferred
        Set Test Variable    ${TRANFER_EXCEPTION_MESSAGE}

Navigate To Suspended Exception Assessment Page
    [Documentation]    This keyword is used to navigate to suspended exception assessment page
    [Arguments]    ${exception_no}
    Navigate To Module Tab    Execution    Execute    Electronic    Select Document to Execute
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${exception_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details In Re-Initiate Task
    [Documentation]    This keyword is used to enter details in re-initiate task
    [Arguments]    ${exception_no}
    Wait Until Element Is Visible
    ...    ${button.universal.submit}
    ...    ${MEDIUM_WAIT}
    ...    Submit button is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll To Element    ${button.universal.submit}
    Click Button In VLMS    Re-Initiate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${RE-INITIATE SUCESS MESSAGE}    Set Variable
    ...    ${exception_no}[ContentType] suspended execution ${exception_no} for ${ENTITY} - has been re-initiated
    Set Test Variable    ${RE-INITIATE SUCESS MESSAGE}

Search And Select The Value From The Section with suspended Grid
    [Documentation]    It is used to Search for given Value and select it from the section
    [Arguments]    ${value}
    Enter Text In Mandatory Fields    Search    ${value}
    Click Element In VLMS    ${icon.content.section.search_icon}
    ${label.content.section.search.value}    Update Dynamic Value
    ...    ${label.Execution.suspended.exception.doc.No}
    ...    ${value}
    Wait Until Element Is Visible
    ...    ${label.content.section.search.value}
    ...    ${MEDIUM_WAIT}
    ...    ${value} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.content.section.search.value}

Exception Decision Verifications
    [Documentation]    It is used to verify the Exception decisions
    [Arguments]    ${exception_no}
    Wait Until Element Is Visible
    ...    ${label.execution.execute.exception.open_exception}
    ...    ${MEDIUM_WAIT}
    ...    Open Exception grid is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    Assess
    Wait Until Element Is Visible
    ...    ${label.execution.execute.exception.exception_assessment_template}
    ...    ${MEDIUM_WAIT}
    ...    Exception Assessment Template Screen is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible
    ...    ${label.execution.execute.exception.exception_assessment_template}
    ...    ${MEDIUM_WAIT}
    ...    Exception Assessment Template Screen is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Element Is Visible
    ...    ${dropdown.decision.value}
    ...    ${MEDIUM_WAIT}
    ...    value is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible
    ...    ${dropdown.decision.value}
    ...    ${MEDIUM_WAIT}
    ...    value is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll To Element    ${button.universal.submit}
    Wait Until Element Is Visible    ${dropdown.decision.value}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${dropdown.decision.value}
    ${splited decisions}    Split String    ${exception_no}[Exception Decisions]    ,
    ${count}    Get Length    ${splited decisions}
    ${index}    Set Variable    0
    FOR    ${key}    IN RANGE    0    ${count}
        ${decision}    Set Variable    ${splited decisions}[${key}]
        ${Updated.value.decision.verification}    Update Dynamic Value
        ...    ${dropdown.decision.value.verification}
        ...    ${decision}
        Element Should Be Visible    ${Updated.value.decision.verification}
    END
        ${decision}    Set Variable    ${splited decisions}[${key}]
              ${Updated.value.decision.verification}    Update Dynamic Value
        ...    ${dropdown.decision.value.verification}
        ...    ${decision}
        Element Should Be Visible    ${Updated.value.decision.verification}
    Click Button In VLMS    Back

Get Dropdown Text
    [Arguments]    ${locator}
    [Documentation]    It is used to get the Text
    ${options}    Get Webelements    ${locator}
    ${all_texts}    Create List
    FOR    ${option}    IN    @{options}
        ${text}    Get Text    ${option}
        ${text}    Get Text    ${option}
        Append To List    ${all_texts}    ${text}
    END
    RETURN    ${all_texts}

Navigate To Exception Transfer To Accept
    [Documentation]    This keyword is used to navigate to the exception assessment page
    [Arguments]    ${exception_no}
    Navigate To Module Tab    Execution    Approve    Exception Transfer    Select Exception Transfer to Accept
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${exception_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Accept Exception Tranfer Details
    [Arguments]    ${execution_data}    ${exception_no}
    [Documentation]    This keyword is used to Accept the tranfer exception
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}    submit button visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll To Element    ${button.universal.submit}
    IF    'Accept Transfer' in ${execution_data}
        Select Value For Radio Button    rdoyes    ${execution_data}[Accept Transfer]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Accept Transfer' in ${execution_data}
        Select Value For Radio Button    rdoyes    ${execution_data}[Accept Transfer]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${TRANFER_EXCEPTION_MESSAGE}    Set Variable
    ...    Transfered Exception Assessment for Exception ${exception_no} has been accepted
    ${TRANFER_EXCEPTION_MESSAGE}    Set Variable
    ...    Transfered Exception Assessment for Exception ${exception_no} has been accepted
    Set Test Variable    ${TRANFER_EXCEPTION_MESSAGE}

Navigate To Edit Exception Screen And Editing The Exception
    [Documentation]    This keyword is used to Edit the exception assessment page
    [Arguments]    ${exception_no}
    Navigate To Module Tab    Execution    Edit    Exception    Deviation for Edit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${exception_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible
    ...    ${button.Edit.Screen.Submit}
    ...    ${MEDIUM_WAIT}
    ...    submit button visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll To Element    ${button.Edit.Screen.Submit}
    Enter Text In Mandatory Fields    Comments    Editing
    Wait Until Element Is Visible
    ...    ${button.Edit.Screen.Submit}
    ...    ${MEDIUM_WAIT}
    ...    submit button visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll To Element    ${button.Edit.Screen.Submit}
    Enter Text In Mandatory Fields    Comments    Editing
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EDIT_EXCEPTION_MESSAGE}    Set Variable    Exception ${exception_no} has been edited
    ${EDIT_EXCEPTION_MESSAGE}    Set Variable    Exception ${exception_no} has been edited
    Set Test Variable    ${EDIT_EXCEPTION_MESSAGE}

Navigate To Edit Exception Screen And Terminating The Exception
    [Documentation]    This keyword is used to navigate to terminating the exception
    [Arguments]    ${execution_data}    ${exception_no}
    Navigate To Module Tab    Execution    Edit    Exception    Deviation for Edit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${exception_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible
    ...    ${button.Edit.Screen.Submit}
    ...    ${MEDIUM_WAIT}
    ...    submit button visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'ExceptionTerminate' in ${execution_data}
        Select Value For Radio Button    rbtnTerminate    ${execution_data}[ExceptionTerminate]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Scroll To Element    ${button.Edit.Screen.Submit}
    Enter Text In Mandatory Fields    Comments    Terminating
    Wait Until Element Is Visible
    ...    ${button.Edit.Screen.Submit}
    ...    ${MEDIUM_WAIT}
    ...    submit button visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'ExceptionTerminate' in ${execution_data}
        Select Value For Radio Button    rbtnTerminate    ${execution_data}[ExceptionTerminate]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Scroll To Element    ${button.Edit.Screen.Submit}
    Enter Text In Mandatory Fields    Comments    Terminating
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${TERMINATE_EXCEPTION_MESSAGE}    Set Variable    Exception ${exception_no} has been terminated
    ${TERMINATE_EXCEPTION_MESSAGE}    Set Variable    Exception ${exception_no} has been terminated
    Set Test Variable    ${TERMINATE_EXCEPTION_MESSAGE}

Verification Of Task present In The Grid
    [Arguments]    ${execution_data}    ${Task_no}
    [Documentation]    This keyword is used to verify the task present in the Grid
    Enter Text In Mandatory Fields    Search    ${Task_no}
    Click Element In VLMS    ${icon.content.section.search_icon}
    ${label.content.section.search.value}    Update Dynamic Value
    ...    ${label.content.section.search.doc_no}
    ...    ${Task_no}
    ${status}    Run Keyword And Return Status
    ...    Element Should Not Be Visible
    ...    ${label.content.section.search.value}
    IF    ${status}=='True'    Log To Console    Task is not visible on the Grid

Assign Dry Run Execution Task
    [Arguments]    ${execution_data}
    [Documentation]    This keyword is used to Assign Dry Run Execution Task
    Navigate To Module Tab    Execution    Execute    Dry Run    Select Dry Run Task To Execute
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Initiate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}    submit button visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'Dry run Entity' in ${execution_data}
        Select Value From Table Dropdown    ${execution_data}[Dry run Entity]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'ContentType' in ${execution_data}
        Select Value From Dropdown    select2-ddlValidationType-container    ${execution_data}[ContentType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}    submit button visible after waiting for ${MEDIUM_WAIT} seconds
    Select Value From Dropdown with first value    ddlMappingList
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Dry run Description' in ${execution_data}
        Enter Text In Mandatory Fields    Description    ${execution_data}[Dry run Description]
    END
    ${Description_Text}    Get Text    //textarea[@id="txtDescription"]
    Set Global Variable    ${Description_Text}
    Select Value For Radio Button    rbtnYes    rbtnYes
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.submit.universal}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${DRY_RUN_SUCCESS_MESSAGE}    Set Variable    Execution Dry Run Task has been initiated
    Set Test Variable    ${DRY_RUN_SUCCESS_MESSAGE}

Navigate to Dry Run Execution And Verify Summary Report
    [Arguments]    ${execution_data}
    [Documentation]    This keyword is used to verify summary report of Dry Run
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${Dry_Run_Document_No}    ${MEDIUM_WAIT}
    ${Dry run document no}    Get Text    ${Dry_Run_Document_No}
    Set Global Variable    ${Dry run document no}
    ${Dry_Run_Entity_No}    Get Text    ${label.execution.Dry_Run_Entity_number}
    Set Test Variable    ${Dry_Run_Entity_No}
    Set Test Variable    ${Dry_Run_Entity_No}
    Navigate To Page Title Tab    Dry Run Execution
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Execute And Verify Dry Run Execution    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${execution_data}
    Navigate To Page Title Tab    Execute Dry Run
    Wait Until Element Is Visible    ${label.execution.summary.button}    ${MEDIUM_WAIT}
    Wait Until Element Is Visible    ${label.execution.summary.button}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.execution.summary.button}
    Verify Summary Report Details And Submit Dry Run Task    5    2

Execute And Verify Dry Run Execution
    [Documentation]    This keyword is used to enter and Verify Dry Run execution tasks
    # robocop: disable=too-long-keyword
    [Arguments]    ${login_user}    ${login_password}    ${execution_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Set Test Variable    ${index}    1
    Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.execution.execute.electronic_execution}
    ${splitted_execution_data}    Split String    ${execution_data}[ExecutionData]    |
    ${splitted_execution_data_count}    Get Length    ${splitted_execution_data}
    FOR    ${count}    IN RANGE    0    ${splitted_execution_data_count}
        ${execution_details}    Split String    ${splitted_execution_data}[${count}]    ,
        ${row_no}    Set Variable    ${execution_details}[0]
        ${execution_status}    Set Variable    ${execution_details}[1]
        ${actual_result}    Set Variable    ${execution_details}[2]
        Enter Row No    ${row_no}
        IF    '${execution_status}'=='Pass'
            Click Execution Status    ${execution_status}
            Enter Execution Expected and Actual Result
            ...    (${iframe.execution.execute.electronic_execution.actual_result})[${index}]
            ...    ${textbox.execution.execute.electronic_execution.actual_result}
            ...    ${actual_result}
            Click Element In VLMS    ${button.execution.execute.electronic_execution.record}
            Verify Actual Result And Pass/Fail    ${row_no}    ${actual_result}    ${execution_status}
        END
    END
    Click Execution Status    ${execution_status}
    Enter Execution Actual Result
    ...    ${iframe.execution.execute.electronic_execution.actual_result}
    ...    ${textbox.execution.execute.electronic_execution.actual_result}
    ...    ${actual_result}
    Click Element In VLMS    ${button.execution.execute.electronic_execution.record}
    Unselect Frame
    Select Frame    ${iframe.framecontent}

Verify Summary Report Details And Submit Dry Run Task
    [Documentation]    Verify summary report details and submit summary report
    [Arguments]    ${expected_no_of_test}    ${expected_rows_executed}
    Unselect Frame
    Wait Until Time    2
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.library_frame.screen}
    Wait Until Time    2
    Select Frame    ${iframe.execution.execute.electronic_execution.summary.analysis}
    Input Text    ${textbox.execution.execute.electronic_execution.execution_template_textarea}    N/A
    Switch To Parent Frame
    Select Frame    ${iframe.execution.execute.electronic_execution.summary.conclusion}
    Input Text    ${textbox.execution.execute.electronic_execution.execution_template_textarea}    N/A
    Switch To Parent Frame
    Wait Until Element Is Visible    ${button.execution.Summary.print}    ${MEDIUM_WAIT}
    Scroll To Element    ${button.execution.Summary.print}
    ${actual_table_no_of_test}    Get Text    ${label.execution.execute.electronic_execution.summary.table.no_of_tests}
    ${actual_table_rows_executed}    Get Text
    ...    ${label.execution.execute.electronic_execution.summary.table.tests_executed}
    ${actual_table_rows_executed}    Get Text
    ...    ${label.execution.execute.electronic_execution.summary.table.tests_executed}
    Verify String Should Be Equal    ${expected_no_of_test}    ${actual_table_no_of_test}
    Verify String Should Be Equal    ${expected_rows_executed}    ${actual_table_rows_executed}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${EXECUTION_SUMMARY_MESSAGE}    Set Variable    Dry Run Summary Report has been Saved
    Set Test Variable    ${EXECUTION_SUMMARY_MESSAGE}
    Click Button In VLMS    Submit
    Wait Until Time    2
    Verify Success Message    ${EXECUTION_SUMMARY_MESSAGE}    btnClosediv
    Wait Until Time    2
    Unselect Frame
    Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.framecontent}

Editing Dry Run Execution Task
    [Arguments]    ${execution_data}
    [Documentation]    This keyword is used to Edit dry run task 
    Search And Select The Value From The Section    ${Dry run document no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    Editing
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${DRY_RUN_SUCCESS_MESSAGE}    Set Variable
    ...    Operational Qualification Dry Run execution ${document_no} for ${execution_data}[Dry run Entity] - ${Dry_Run_Entity_No} has been edited
    Set Test Variable    ${DRY_RUN_SUCCESS_MESSAGE}
    Submit Electronic Sign And Verify Notification Message
    ...    ${AUTHOR}
    ...    ${AUTHOR_PASSWORD}
    ...    ${DRY_RUN_SUCCESS_MESSAGE}

Submit Dry Run Execution Task
    [Arguments]    ${execution_data}
    [Documentation]    This keyword is used to Submit dry run task
    Navigate To Module Tab    Execution    Execute    Dry Run    Select Dry Run Task To Execute
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${Dry run document no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible
    ...    ${button.universal.submit}
    ...    ${MEDIUM_WAIT}
    ...    submit button visible after waiting for ${MEDIUM_WAIT} seconds
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${DRY_RUN_SUCCESS_MESSAGE}    Set Variable
    ...    Operational Qualification dry run ${document_no} for ${execution_data}[Dry run Entity] - ${Dry_Run_Entity_No} has been completed
    ${DRY_RUN_SUCCESS_MESSAGE}    Set Variable
    ...    Operational Qualification dry run ${document_no} for ${execution_data}[Dry run Entity] - ${Dry_Run_Entity_No} has been completed
    Set Test Variable    ${DRY_RUN_SUCCESS_MESSAGE}

Dry Run Report Verification In Report Manager
    [Arguments]    ${execution_data}
    [Documentation]    This keyword is used to Dry Run Report Verification In Report Manager
    Navigate To Module Tab for Report manager    Report    View    Dry Run Report    Dry Run Report
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Search    ${Dry run document no}
    Click Element In VLMS    ${icon.content.section.search_icon}
    ${label.complted.dry.run.report.new}    Update Dynamic Value
    ...    ${label.complted.dry.run.report}
    ...    ${Dry run document no}
    Wait Until Element Is Visible    ${label.complted.dry.run.report.new}    ${MEDIUM_WAIT}
    Element Should Be Visible    ${label.complted.dry.run.report.new}
    Verify String Should Contain    ${label.complted.dry.run.report.new}    ${Dry run document no}

Submit Assess Exception With No Impact/Approval
    [Documentation]    This keyword is used to submit assess exception
    [Arguments]    ${exception_data}    ${decision}
    Wait Until Element Is Visible    ${label.execution.execute.exception.open_exception}    ${MEDIUM_WAIT}    Open Exception grid is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    Assess
    Wait Until Element Is Visible    ${label.execution.execute.exception.exception_assessment_template}    ${MEDIUM_WAIT}    Exception Assessment Template Screen is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    IF    '${decision}'=='No Impact / Approval'
        Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution.exception_template}    ${MEDIUM_WAIT}
        Select Frame    ${iframe.execution.execute.electronic_execution.exception_template}
        Input Text    ${textbox.execution.execute.electronic_execution.execution_template_textarea}    More Information Needed
        Switch To Parent Frame
        Select Value From Dropdown    ddlDecision    ${decision}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    '${exception_data}[Decision Approval]'=='rdoyes'
        IF    'Decision Approval' in ${exception_data}    Select Value For Radio Button    rdoyes    ${exception_data}[Decision Approval]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'WorkFlow' in ${exception_data}    Select Value From Dropdown    ddWorkFlow    ${exception_data}[WorkFlow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${dropdown.execution.execute.exception.assess.route_for}    ${MEDIUM_WAIT}
        Scroll Element Into View    ${dropdown.execution.execute.exception.assess.route_for}
        Wait Until Time    1
        IF    'RouteFor' in ${exception_data}    Select From List By Label    ${dropdown.execution.execute.exception.assess.route_for}    ${exception_data}[RouteFor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Clickable    ${textbox.comments.universal}
        IF    'Comments' in ${exception_data}    Enter Comments/Description    txtComments    ${exception_data}[Comments]
    END
    ${NO_IMPACT_APPROVAL_SUCCESS_MESSAGE}    Set Variable    Final Disposition Decision for the Exception ${DEVIATION_NO2} has been routed for ${exception_data}[RouteFor]
    Set Test Variable    ${NO_IMPACT_APPROVAL_SUCCESS_MESSAGE}
    Scroll To Element    ${button.universal.submit}
    Wait Until Time    1
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Submit Electronic Sign And Verify Notification Message    ${SPLIT_USER1}    ${SPLIT_PASSWSORD_USER1}    ${NO_IMPACT_APPROVAL_SUCCESS_MESSAGE}
    Logout From VLMS Application
    Close Browser
    Login To VLMS Application    ${BASE_URL}    ${SPLIT_USER1}    ${SPLIT_PASSWSORD_USER1}

Enter Non-Executabls Rows For Split Task Grid And Submit Task
    [Documentation]    This keyword is used to Enter Non-Executabls Rows in Split Execution Task
    [Arguments]    ${exception_data}    ${Username}    ${Password}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Task Details
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.all.the.steps.to.executed}    Update Dynamic Value    ${label.All.the.steps.to.be.executed}    Submit
    Wait Until Element Is Visible    ${label.all.the.steps.to.executed}    ${MEDIUM_WAIT}    alert is not visble ${MEDIUM_WAIT} in seconds
    Click Element In VLMS    ${label.all.the.steps.to.executed}
    Wait Until Element Is Visible    ${label.execution.do.you.want.to.proceed}    ${MEDIUM_WAIT}    alert is not visble ${MEDIUM_WAIT} in seconds
    Click Element In VLMS     ${label.execution.do.you.want.to.proceed}
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.execution.non.executed.deatails}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.execution.non.executed.deatails}
    IF    'All table' in ${exception_data}
        Select Value For Radio Button    rbtnAlltable    ${exception_data}[All table]
        Wait Until Time    3
    END
    Wait Until Element Is Visible    ${textbox.execution.justication.comments}    ${MEDIUM_WAIT}    Textbox is not visble ${MEDIUM_WAIT} in seconds
    Input Text    ${textbox.execution.justication.comments}    N/A
    Wait Until Time    2
    Click Button In VLMS    Apply
    Wait Until Time    3
    Wait Until Element Is Visible    ${button.execution.non.executed.row.deatails.confirmation.ok.button}    ${MEDIUM_WAIT}    alert is not visble ${MEDIUM_WAIT} in seconds
    Click Element In VLMS    ${button.execution.non.executed.row.deatails.confirmation.ok.button}
    Wait Until Time    3
    Unselect Frame
    Wait Until Element Is Visible    ${icon.execution.non.executed.row.deatails.close}    ${MEDIUM_WAIT}    alert is not visble ${MEDIUM_WAIT} in seconds
    Click Element In VLMS    ${icon.execution.non.executed.row.deatails.close}
    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.framecontent}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Message    ${Username}    ${Password}    OQ-1 execution ${EXECUTION_ID} for Pipette-I - PPT-I has been saved
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Approve Execution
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
    ${EXECUTION_APPROVAL_MESSAGE}    Set Variable    ${execution_data}[ContentType] execution ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been Approved
    Set Test Variable    ${EXECUTION_APPROVAL_MESSAGE}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Route The Execution To Approval
    [Documentation]    This keyword to used to route the execution to approval
    [Arguments]    ${execution_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Execute Document Page    ${EXECUTION_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Scroll To Element    ${textbox.comments.universal}
    Select Value For Radio Button    ${execution_data}[Re-route or transfer the Split Tasks]    rbtnRerouteNo
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${checkbox.execution.execute.electronic_execution.confirm_routing}    ${MEDIUM_WAIT}    Confirm routing checkbox is not visible after waiting ${MEDIUM_WAIT}seconds
    Select Checkbox    ${checkbox.execution.execute.electronic_execution.confirm_routing}
    IF    'RouteFor' in ${execution_data}    Select Value From Dropdown    ddlRoute    ${execution_data}[RouteFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${execution_data}    Input Text    ${textbox.execution.execute.electronic_execution.approval.comment}    ${execution_data}[Comments]
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXECUTION_SUCCESS_MESSAGE}    Set Variable    OQ-1 execution ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been routed for ${execution_data}[RouteFor]
    Set Test Variable    ${EXECUTION_SUCCESS_MESSAGE}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate to Vault Manager and Document selection
    [Arguments]    ${execution_data}    ${Entity}    ${EXECUTION_ID}
    [Documentation]    This keyword to used to document selection in Vault Manager
    ${Splited tree view}    Split String    ${execution_data}[Tree View]    ,
    ${Tree view_cat}    Set Variable    ${Splited tree view}[0]
    ${Tree view_Subcat}    Set Variable    ${Splited tree view}[1]
    ${Tree view_DocType}    Set Variable    ${Splited tree view}[2]
    ${Tree view_Content_Type}    Set Variable    ${Splited tree view}[3]
    Select Frame    ${iframe.Vault.Documents}
    Expand Tree View In Vault Manger    ${SITE_NAME}
    Expand Tree View In Vault Manger   ${Tree view_cat}
    Expand Tree View In Vault Manger    ${Tree view_Subcat}
    Expand Tree View In Vault Manger   ${Entity}
    Expand Tree View In Vault Manger    ${Tree view_DocType}
    Expand Tree View In Vault Manger    ${Tree view_Content_Type}
    Document selection in Valult Manager    ${EXECUTION_ID}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Veriy Summary And Deviation In Vault Manager    ${execution_data}    ${EXECUTION_ID}

Expand Tree View In Vault Manger
    [Documentation]    Is is used to expand the tree view
    [Arguments]    ${tree_view}
    ${icon.inventory.tree_view.newplus}    Update Dynamic Value    ${icon.Vault.tree.view.plus}    ${tree_view}
    Wait Until Element Is Visible    ${icon.inventory.tree_view.newplus}    ${MEDIUM_WAIT}
    Scroll Element Into View    ${icon.inventory.tree_view.newplus}
    Wait Until Time    2
    Wait Until Element Is Visible   ${icon.inventory.tree_view.newplus}    ${LONG_WAIT}    plus is not visible after waiting ${LONG_WAIT} seconds
    Wait Until Element Clickable    ${icon.inventory.tree_view.newplus}
    Click Element In VLMS    ${icon.inventory.tree_view.newplus}

Navigate to page Title Tab In Vault Manger
     [Arguments]    ${value}
     [Documentation]    Is is used to Navigate page title Tab in Vault Manger
     ${label.Vault.Tab.Approved/WIP.new}    Update Dynamic Value    ${label.Vault.Tab.Approved/WIP}   ${value}
     Wait Until Element Is Visible    ${label.Vault.Tab.Approved/WIP.new}    ${LONG_WAIT}    Page title is not visible ${LONG_WAIT} in seconds
     Click Element In VLMS    ${label.Vault.Tab.Approved/WIP.new}

Document selection in Valult Manager
    [Arguments]    ${EXECUTION_ID}    ${userid}    ${password}
    [Documentation]    This keyword to used to document selection in Vault Manager
    ${Icon.Vault.Document.selection.new}    Update Dynamic Value    ${Icon.Vault.Document.selection}    ${EXECUTION_ID}
    Scroll Till Element Is Visible    ${Icon.Vault.Document.selection.new}
    ${status}    Run Keyword And Return Status    Element Should Be Visible     ${Icon.Vault.Document.selection.new}    ${MEDIUM_WAIT}
    IF    '${status}'=='False'
      Logout From VLMS Application 
      Login To VLMS Application    ${BASE_URL}    ${userid}    ${password}
    END 
    Wait Until Element Is Visible    ${Icon.Vault.Document.selection.new}    ${LONG_WAIT}    Document is not visible ${LONG_WAIT} in seconds
    Click Element In VLMS    ${Icon.Vault.Document.selection.new}

Veriy Summary And Deviation In Vault Manager
    [Arguments]    ${execution_data}    ${EXECUTION_ID}
    [Documentation]    This keyword to used to verify deviation in Vault Manager
    Wait Until Element Is Visible    ${iframe.Vault.documents.Approve.Doc.Deatils}    ${MEDIUM_WAIT} 
    Select Frame    ${iframe.Vault.documents.Approve.Doc.Deatils}
    Wait Until Element Is Visible    ${Vault.Approved.doc.details.View.Deviation}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${Vault.Approved.doc.details.View.Deviation}
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}
    Select Frame    ${iframe.library_frame.screen}
    ${label.Vault.verification.Execution_ID.new}    Update Dynamic Value    ${label.Vault.verification.Execution_ID}   ${EXECUTION_ID}
    Wait Until Element Is Visible    ${label.Vault.verification.Execution_ID.new}    ${MEDIUM_WAIT}    Execution id is not visible ${MEDIUM_WAIT} in seconds
    Element Should Be Visible    ${label.Vault.verification.Execution_ID.new}
    Unselect Frame
    Wait Until Element Is Visible    ${button.upload.attchment.close}
    Click Element In VLMS    ${button.upload.attchment.close}
    Click Top Menu Icons    Home

Enter Details In Initiate Deviations with User/Group
    [Documentation]    This keyword is used to enter details in initiate deviations with User/Group
    [Arguments]    ${exception_data}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.deviation_no}    ${LONG_WAIT}    Deviation number is not visible after waiting for ${LONG_WAIT} seconds
    ${deviation_no}    Get Text    ${label.execution.execute.electronic_execution.deviation_no}
    Set Suite Variable    ${DEVIATION_NO}
    IF    'DiscrepencyForm' in ${exception_data}
        Select Value From Dropdown    ddlGroupType    ${exception_data}[DiscrepencyForm]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution.exception_template}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.execution.execute.electronic_execution.exception_template}
    Wait Until Element Clickable    ${textbox.execution.execute.electronic_execution.execution_template_textarea}
    IF    'ExceptionComment' in ${exception_data}
        Input Text    ${textbox.execution.execute.electronic_execution.execution_template_textarea}    ${exception_data}[ExceptionComment]
    END
    Switch To Parent Frame
    Wait Until Element Is Visible    ${dropdown.exception.template.selection}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${dropdown.exception.template.selection}
    Wait Until Element Is Visible    ${dropdown.exception.template.selection.list}    ${LONG_WAIT}    Exception template list is not visible after waiting for ${LONG_WAIT} seconds
    Get Dropdown Text    ${dropdown.exception.template.selection.list}
    IF    '${exception_data}[Deliverables Required]'=='rdoDelYes'
      IF    'Deliverables Required' in ${exception_data}    Select Value For Radio Button    rdoDelYes    ${exception_data}[Deliverables Required]
      Select Deliverable and Action In Exception Template    ${exception_data}   
    END
    IF    '${exception_data}[DeviationGroupAssignment]'=='rbtnassignUser'
        IF    'DeviationGroupAssignment' in ${exception_data}     Select Value For Radio Button    rbtnassignUser    ${exception_data}[DeviationGroupAssignment]
        Select Value From Dropdown    select2-ddlDeviationAssessor-container    ${TRANSFER_USER}  
    END
    IF    'ExceptionComment' in ${exception_data}    Enter Comments/Description    txtComments    ${exception_data}[ExceptionComment]
    Click Button In VLMS    Save
    ${DEVIATION_Saved_MESSAGE}    Set Variable    Exception ${DEVIATION_NO} has been saved
    Set Test Variable    ${DEVIATION_Saved_MESSAGE}
    Submit Electronic Sign And Confirmation Verification    ${USER}    ${USER_PASSWORD}    ${DEVIATION_Saved_MESSAGE}
    Verify Saved Deviations In Exception    ${exception_data}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${DEVIATION_SUCCESS_MESSAGE}    Set Variable    Exception ${DEVIATION_NO} has been created
    Set Test Variable    ${DEVIATION_SUCCESS_MESSAGE}
    Submit Electronic Sign And Confirmation Verification    ${USER}    ${USER_PASSWORD}    ${DEVIATION_SUCCESS_MESSAGE}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Execute And Verify Electronic Execution with split execution for Deviation 2
    # robocop: disable=too-long-keyword
    [Arguments]    ${login_user}    ${login_password}    ${execution_data}
    [Documentation]    This keyword is used to enter and Verify electronic execution tasks
    Set Test Variable    ${index}    1
    Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.execution.execute.electronic_execution}
    ${splitted_execution_data}    Split String    ${execution_data}[ExecutionData]    |
    ${splitted_execution_data_count}    Get Length    ${splitted_execution_data}
    FOR    ${count}    IN RANGE    0    ${splitted_execution_data_count}
        ${execution_details}    Split String    ${splitted_execution_data}[${count}]    ,
        ${row_no}    Set Variable    ${execution_details}[0]
        ${execution_status}    Set Variable    ${execution_details}[1]
        ${actual_result}    Set Variable    ${execution_details}[2]
        Enter Row No    ${row_no}
        IF    '${execution_status}'=='Pass'
            Click Execution Status    ${execution_status}
            Enter Execution Expected and Actual Result    (${iframe.execution.execute.electronic_execution.actual_result})[${index}]    ${textbox.execution.execute.electronic_execution.actual_result}    ${actual_result}
            ${evidence}    Set Variable    ${execution_details}[3]
            IF    '${evidence}'=='Image'
                Upload Image For Execution    ${button.execution.execute.electronic_execution.image}
                Verify Success Message    Picture Uploaded Successfully    btnimgok
            END
            Click Element In VLMS    ${button.execution.execute.electronic_execution.record}
            Verify Actual Result And Pass/Fail    ${row_no}    ${actual_result}    ${execution_status}
        END
        IF    '${execution_status}'=='Fail'
            ${evidence}    Set Variable    ${execution_details}[3]
            IF    '${evidence}'=='Image'
                Upload Image For Execution    ${button.execution.execute.electronic_execution.image}
                Verify Success Message    Picture Uploaded Successfully    btnimgok
            END
            IF    '${evidence}'=='File'
                Click Element In VLMS    ${button.execution.execute.electronic_execution.file}
                Upload Attachment For Electronic Execution    ${execution_data}    ${execution_data}[DocumentNo]
                Verify Uploaded File In Electronic Execution    ${iframe.execution.execute.electronic_execution.evidence}    ${execution_data}[DocumentNo]
            END
            Click Execution Status    ${execution_status}
            Enter Execution Actual Result    ${iframe.execution.execute.electronic_execution.actual_result}    ${textbox.execution.execute.electronic_execution.actual_result}    ${actual_result}
            Click Element In VLMS    ${button.execution.execute.electronic_execution.record}
            Handle Electronic Sign    ${login_user}    ${login_password}    ${execution_data}[Button]
            ${expected_fail_message}    Set Variable    Test step:${row_no} has been Failed, please initiate Deviations and execute the next step
            Set Test Variable    ${EXPECTED_FAIL_MESSAGE}
            Verify Failed Execution    ${EXPECTED_FAIL_MESSAGE}
            Enter Details In Initiate Deviations with split deviation 2    ${execution_data}
            Submit Electronic Sign And Verify Notification Message    ${login_user}    ${login_password}    ${DEVIATION_SUCCESS_MESSAGE}
        END
    END
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.framecontent}
    Wait Until Element Is Visible     ${iframe.execution.execute.electronic_execution}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.execution.execute.electronic_execution}

Enter Details In Initiate Deviations with split deviation 2
    [Arguments]    ${exception_data}
    [Documentation]    This keyword is used to enter details in initiate deviations for deviation2
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}    Frame is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select Frame    ${iframe.library_frame.screen}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.deviation_no}    ${LONG_WAIT}    Deviation number is not visible after waiting for ${LONG_WAIT} seconds
    ${deviation_no2}    Get Text   ${label.execution.execute.electronic_execution.deviation_no}
    Set Suite Variable    ${DEVIATION_NO2}
    IF    'DiscrepencyForm' in ${exception_data}    Select Value From Dropdown    ddlGroupType    ${exception_data}[DiscrepencyForm]
    # Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution.exception_template}    ${MEDIUM_WAIT}
    # Select Frame    ${iframe.execution.execute.electronic_execution.exception_template}
    # Wait Until Element Is Visible     ${textbox.execution.execute.electronic_execution.execution_template_textarea}
    # Wait Until Element Clickable     ${textbox.execution.execute.electronic_execution.execution_template_textarea}
    # IF    'ExceptionComment' in ${exception_data}    Input Text    ${textbox.execution.execute.electronic_execution.execution_template_textarea}    ${exception_data}[ExceptionComment]
    # Switch To Parent Frame
    IF    'DeviationGroupAssignment' in ${exception_data}    Select Value For Radio Button    radio    ${exception_data}[DeviationGroupAssignment]
    IF    'ExceptionComment' in ${exception_data}    Enter Comments/Description    txtComments    ${exception_data}[ExceptionComment]
    Click Button In VLMS    Submit
    ${DEVIATION_SUCCESS_MESSAGE}    Set Variable    Exception ${DEVIATION_NO2} has been created
    Set Test Variable    ${DEVIATION_SUCCESS_MESSAGE}

Approve Exception with Re-Exeute Exception
    [Arguments]    ${exception_data}
    [Documentation]    This keyword is used to approve exception
    Click Accept Button And Accept The Popup    Approve Exception has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}    submit button is not visible after ${MEDIUM_WAIT} in seconds 
    Scroll To Element    ${button.universal.submit}
    IF    'Approval' in ${exception_data}    Select Value For Radio Button    radio    ${exception_data}[Approval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXCEPTION_APPROVAL_MESSAGE}    Set Variable    Exception ${DEVIATION_NO} for ${EXECUTION_TASK_ENTITY} has been Approved
    Set Test Variable    ${EXCEPTION_APPROVAL_MESSAGE}

Navigate To Main Menu1
    [Arguments]    ${module}    ${js_click}
    [Documentation]    It is used to select left menu option on home page
    ${button.newmodule}    Update Dynamic Value    ${button.module}    ${module}
    Wait Until Element Is Visible    ${button.newmodule}    ${MEDIUM_WAIT}    ${module} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Element Into View    ${button.newmodule}
    IF    '${js_click}'=='False'    Click Element In VLMS    ${button.newmodule}    ELSE   Javascript Click    ${button.newmodule} 

Navigate To Module Tab for Report manager
    [Arguments]    ${module}    ${tab_option}    ${sub_menu_option}    ${page_title}    ${js_click}=False
    [Documentation]    Navigate to Module Tab
    Unselect Frame
    Navigate To Main Menu1    ${module}    ${js_click}
    Navigate To Menu Tab    ${tab_option}
    Navigate To Tab Content    ${sub_menu_option}    ${page_title}

Approve Exception As Approver
    [Arguments]    ${execution_data}
    [Documentation]    This keyword is used to Approve the exception
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve Exception Page    ${EXECUTION_ID}
    Approve Exception In Split Execution   ${execution_data}
    Submit Electronic Sign And Verify Notification Message    ${APPROVER}    ${APPROVER_PASSWORD}    ${EXCEPTION_APPROVAL_MESSAGE}
    Navigate To Approve Exception Page    ${EXECUTION_ID}
    Approve Exception In Split Execution    ${execution_data}
    Submit Electronic Sign And Verify Notification Message    ${APPROVER}    ${APPROVER_PASSWORD}    ${EXCEPTION_APPROVAL_MESSAGE}
    Logout From VLMS Application 

Approve Exception In Split Execution
    [Arguments]    ${exception_data}
    [Documentation]    This keyword is used to approve exception
    Click Accept Button And Accept The Popup    Approve Exception has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}    submit button is not visible after ${MEDIUM_WAIT} in seconds
    Wait Until Element Clickable    ${button.universal.submit}
    Scroll To Element    ${button.universal.submit}
    IF    'Approval' in ${exception_data}    Select Value For Radio Button    radio    ${exception_data}[Approval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXCEPTION_APPROVAL_MESSAGE}    Set Variable    Exception ${DEVIATION_NO} for ${EXECUTION_TASK_ENTITY} has been Approved
    Set Test Variable    ${EXCEPTION_APPROVAL_MESSAGE} 

Submit Execution task with split execution
    [Arguments]    ${execution_data}
    [Documentation]    This keyword is used to Submit split execution task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Task Details
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Non-Executabls Rows For Split Task Grid And Submit Task   ${execution_data}    ${SPLIT_USER2}      ${SPLIT_PASSWSORD_USER2}

Search And Select The Value From The Section for split Execution
    [Documentation]    It is used to Search for given Value and select it from the section
    [Arguments]    ${value}
    Enter Text In Mandatory Fields    Search    ${value}
    Click Element In VLMS    ${icon.content.section.search_icon}
    Wait Until Element Is Visible    ${execution.module.split.execution.task.selection}    ${MEDIUM_WAIT}    value is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${execution.module.split.execution.task.selection}
    Navigate To Page Title Tab    Electronic Execution

Split Execution Task Submission
    [Documentation]    Navigate to Electronic Execution Tasks And Split The Task
    [Arguments]    ${exception_data}            
    Navigate To Initiate Execution Page
    Enter Initiate Execution Details with first Document Number    ${exception_data}
    Verify Confirmation Popup    ${INITIATE_EXECUTION_SUCCESS_MSG}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Assign Execution Task Details    ${exception_data}    ${AUTHOR}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${ASSIGN_EXECUTION_SUCCESS_MSG}
    Navigate To Module Tab    Execution    Execute    Electronic    Select Document to Execute
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Task Details And Navigate To Task Details   ${exception_data}
    Split Execution selection    ${exception_data}

Execute And Verify Electronic Execution with Split user1
    [Documentation]    Execute The Rows And Taking Execption With Decision of More INfo
    [Arguments]    ${exception_data}
    Navigate To Module Tab    Execution    Execute    Electronic    Select Document to Execute
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section for split Execution    ${EXECUTION_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Electronic Execution
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Execute And Verify Electronic Execution with split execution for Deviation 2    ${SPLIT_USER1}    ${SPLIT_PASSWSORD_USER1}    ${exception_data}
    Navigate To Exception Assessment Page    ${DEVIATION_NO2}
    Enter Assess Exception with Approval    More Information Required
    Submit Electronic Sign And Verify Notification Message    ${SPLIT_USER1}    ${SPLIT_PASSWSORD_USER1}    ${ASSESS_EXCEPTION_MESSAGE}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Execution Route To Approve And Approve The Execution
    [Documentation]    This keyword is used to approve the execution task
    [Arguments]    ${execution_data}
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Execute Document Page  	 ${EXECUTION_ID}
    Route The Execution To Approval/Review    ${execution_data}
    Submit Electronic Sign And Verify Notification Message    ${USER}    ${USER_PASSWORD}    ${EXECUTION_SUCCESS_MESSAGE}
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve Execution Page    ${EXECUTION_ID}
    Approve Execution.exe    ${execution_data}    ${execution_data}[ExpectedMessage]    ${execution_data}[PageTitle]
    Submit Electronic Sign And Verify Notification Message    ${APPROVER}    ${APPROVER_PASSWORD}    ${EXECUTION_APPROVAL_MESSAGE}

Navigate To Electronic Execution screen
    [Documentation]    This keyword is used to navigate to electronic execution screen
    Navigate To Module Tab    Execution    Execute    Electronic    Select Document to Execute
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Route The Execution To Review/Approve
    [Arguments]    ${execution_data}
    [Documentation]    This keyword to used to route the execution to approval
    Wait Until Element Is Visible    ${checkbox.execution.execute.electronic_execution.confirm_routing}    ${MEDIUM_WAIT}    Confirm routing checkbox is not visible after waiting for ${MEDIUM_WAIT}seconds
    Select Checkbox    ${checkbox.execution.execute.electronic_execution.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${execution_data}    Select Value From Dropdown with Text    ddlRoute    ${execution_data}[RouteFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${execution_data}    Input Text    ${textbox.execution.execute.electronic_execution.approval.comment}    ${execution_data}[Comments]
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Scroll To Element    ${button.universal.submit}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Non-Executabls Rows in Execution in VLMS 4.2
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${expected_message}    Set Variable    ${execution_data}[ContentType] Execution ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been routed for ${execution_data}[RouteFor]
    Verify Confirmation Popup    ${expected_message}     btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Approve Execution With Approval/Reject
    [Arguments]    ${execution_data}    ${message}    ${page_title_tab}
    [Documentation]    This keyword is used to approve execution
    Click Accept Button And Accept The Popup    ${message}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${page_title_tab}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    rdoApprovalNO    ${execution_data}[Approval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${execution_data}[Approval]'=='rdoApprovalNO'
        IF    '${execution_data}[Edit_before_Routing]'=='rdoRejectPendingYes'
            Select Value For Radio Button    rdoRejectPendingYes    ${execution_data}[Edit_before_Routing]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Enter Text In Mandatory Fields    Comments    ${execution_data}[Comments]
        END
        IF    '${execution_data}[Edit_before_Routing]'=='rdoRejectPendingNo'
            Select Value For Radio Button    rdoRejectPendingNo    ${execution_data}[Edit_before_Routing]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${execution_data}[Approval]'=='rdoApprovalNO'
       ${EXECUTION_APPROVAL_MESSAGE}    Set Variable    Operational Qualification execution ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been Approved
       Set Test Variable    ${EXECUTION_APPROVAL_MESSAGE}
    ELSE IF    '${execution_data}[Approval]'=='rdoApprovalYes'
       ${EXECUTION_APPROVAL_MESSAGE}    Set Variable    Operational Qualification execution ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been Approved
        Set Test Variable    ${EXECUTION_APPROVAL_MESSAGE} 
    END
    ${EXECUTION_APPROVAL_MESSAGE}    Set Variable    Operational Qualification execution ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been Approved
    Set Test Variable    ${EXECUTION_APPROVAL_MESSAGE}

Navigate To Edit Execution Screen
    [Documentation]    This keyword is used to Edit the exception assessment page
    [Arguments]    ${execution_no}
    Navigate To Module Tab    Execution    Edit    Execution    Select Execution Task to Edit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${execution_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Edit Reviewer User In Workflow
    [Documentation]    This keyword is used to edit the  Reviewer User In Workflow 
    [Arguments]    ${execution_data}    ${execution_no}
    Navigate To Edit Execution Screen    ${execution_no}    
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
    Scroll To Element    ${button.universal.submit}
    ${new.label.sytem.workflow.edit.reviewrs.order}    Update Dynamic Value   ${label.sytem.workflow.edit.reviewrs.order}    ${execution_data}[Reviewgroup_order]
    Wait Until Element Is Visible    ${new.label.sytem.workflow.edit.reviewrs.order}     ${MEDIUM_WAIT}
    Click Element In VLMS    ${new.label.sytem.workflow.edit.reviewrs.order} 
    Mouse Over   ${button.sytem.review.order.add}
    ${new.label.system.workflow.reviewer.group.expand}    Update Dynamic Value    ${label.system.workflow.reviewer.group.expand}     ${execution_data}[Reviewgroup_order]
    Wait Until Element Is Visible    ${new.label.system.workflow.reviewer.group.expand}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${new.label.system.workflow.reviewer.group.expand}
    Scroll To Element    ${button.universal.submit}
    ${new.textbox.system.workflow.reviewers}    Update Dynamic Value    ${textbox.system.workflow.reviewers}    ${execution_data}[Reviewgroup_order]     
    Mouse Over     ${new.textbox.system.workflow.reviewers}
    Scroll To Element     ${new.textbox.system.workflow.reviewers}
    Input Text      ${new.textbox.system.workflow.reviewers}    ${USER}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Scroll To Element    ${button.universal.submit}
    ${new.checkbox.system.workflow.reviewer.selection}    Update Dynamic Value    ${checkbox.system.workflow.reviewer.selection}    ${USER}
    Wait Until Element Is Visible    ${new.checkbox.system.workflow.reviewer.selection}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${new.checkbox.system.workflow.reviewer.selection}
    Wait Until Element Is Visible    ${button.worflow.review.order.save}
    Click Element In VLMS    ${button.worflow.review.order.save}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Enter Text In Mandatory Fields    Comments    ${execution_data}[Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup     ${execution_data}[ContentType] document execution task ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been edited      btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Deactivating The Execution Task
    [Documentation]    This keyword is used to deactivate the execution task
    [Arguments]    ${execution_data}    ${execution_no}
    Navigate To Edit Execution Screen    ${execution_no}  
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${label.edit.execution.task.header}
    IF    'Edit_Execution_Deactivate' in ${execution_data}    Select Value For Radio Button    rbtnDeactivate    ${execution_data}[Edit_Execution_Deactivate]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.submit.universal}    ${MEDIUM_WAIT}
    Scroll To Element    ${button.submit.universal}
    Enter Text In Mandatory Fields    Comments    ${execution_data}[Execution_Deactivating_Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup     ${execution_data}[ContentType] document execution task ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been deactivated     btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Activating The Execution Task
    [Documentation]    This keyword is used to deactivate the execution task
    [Arguments]    ${execution_data}    ${execution_no}
    Navigate To Edit Execution Screen    ${execution_no}  
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.universal.activate}
    Enter Text In Mandatory Fields    Comments    ${execution_data}[Execution_Activating_Comments]
    Click Element In VLMS     ${button.universal.activate}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup     ${execution_data}[ContentType] document execution task ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been activated     btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
        
Verify Object ID Was Present In Grid
    [Documentation]    This keyword is used to verify the id was present in grid
    [Arguments]    ${value}    ${expected_value}    ${search_value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields   ${search_value}    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${icon.content.section.search_icon}
    ${label.content.section.search.value}    Update Dynamic Value    ${label.content.section.search.doc_no}    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.section.search.value}    ${MEDIUM_WAIT}    ${value} is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${Actual_Value}    Get Text    ${label.content.section.search.value}
    Verify String Should Be Equal    ${Actual_Value}    ${expected_value}
    
Terminating The Execution Task
    [Documentation]    This keyword is used to deactivate the execution task
    [Arguments]    ${execution_data}    ${execution_no}
    Navigate To Edit Execution Screen    ${execution_no}  
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${label.edit.execution.task.header}
    IF    'Edit_Execution_Deactivate' in ${execution_data}    Select Value For Radio Button    rbtnTerminate    ${execution_data}[Edit_Execution_Terminate]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.submit.universal}    ${MEDIUM_WAIT}
    Scroll To Element    ${button.submit.universal}
    Enter Text In Mandatory Fields    Comments    ${execution_data}[Execution_Terminating_Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup     ${execution_data}[ContentType] document execution task ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been terminated     btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT} 

User Can Deactivate, Activate, and Terminate Execution Task
    [Documentation]    This keyword is used to deactivate,activate and terminate the execution task
    [Arguments]    ${execution_data}    ${execution_no}
    Deactivating The Execution Task    ${execution_data}    ${execution_no}
    Activating The Execution Task    ${execution_data}    ${execution_no}
    Verify Object ID Was Present In Grid    ${execution_no}    ${execution_no}    Search
    Terminating The Execution Task   ${execution_data}    ${execution_no}

Audit Trail Report Verification In Report Manager
    [Documentation]    This keyword is used to verify the report in Audit Trail Report
    [Arguments]    ${execution_data}    ${execution_no}
    Navigate To Module Tab    Report    View    Audit Trail Report    Audit Trail Report
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${new.label.report.manager.tree.selection}    Update Dynamic Value    ${label.report.manager.tree.selection}    ${execution_data}[Module_name]
    Wait Until Element Is Visible    ${new.label.report.manager.tree.selection}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${new.label.report.manager.tree.selection}
    ${new.label.report.manager.tree.selection.subvalue}    Update Dynamic Values    ${label.report.manager.tree.selection.subvalue}    ${execution_data}[Module_name]    ${execution_data}[Subvalue_name]
    Wait Until Element Is Visible    ${new.label.report.manager.tree.selection.subvalue}    ${MEDIUM_WAIT}
    Click Element In VLMS     ${new.label.report.manager.tree.selection.subvalue}
    Enter Text In Mandatory Fields    MasterSearch    ${execution_no}
    Click Element In VLMS    //select[@id="ddlParameterSearch"]/parent::div/preceding-sibling::div/input[@id="btnMasterSearch"]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${new.label.report.manager.grid.task.verification}    Update Dynamic Value    ${label.report.manager.grid.task.verification}    ${execution_no}
    Wait Until Element Is Visible    ${new.label.report.manager.grid.task.verification}    ${MEDIUM_WAIT}
    ${Expected_Terminated_Execution_Task}    Get Text   ${new.label.report.manager.grid.task.verification}
    Verify String Should Be Equal    ${execution_no}    ${Expected_Terminated_Execution_Task}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot 
    
Option Value From Dropdown With Index
    [Documentation]    This keyword is used to select value from a dropdown with index based
    [Arguments]    ${dropdown_name}    ${dropdown_value}    ${index}
    ${dropdown.common.newselect}    Update Dynamic Value    (${dropdown.common.option.select})[${index}]    ${dropdown_name}
    Wait Until Element Is Visible    ${dropdown.common.newselect}    ${MEDIUM_WAIT}    ${dropdown_name} dropdown is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Time    2
    Javascript Click    ${dropdown.common.newselect}
    ${dropdown.common.select.newvalue}    Update Dynamic Value    ${dropdown.commom.option.value}    ${dropdown_value}
    ${dropdown_value}    Run Keyword And Return Status    Wait Until Element Is Visible    ${dropdown.common.select.newvalue}    ${SHORT_WAIT}
    IF    '${dropdown_value}'=='False'
        Click Element In VLMS    ${dropdown.common.newselect}
    END
    Wait Until Element Is Visible    ${dropdown.common.select.newvalue}    ${MEDIUM_WAIT}    ${dropdown_value} is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${dropdown.common.select.newvalue}

Navigate To Electronic Execution And Select Split Execution task
    [Documentation]    This keyword is used to navigate to electronic execution and select split execution task
    [Arguments]    ${EXECUTION_ID}
    Navigate To Module Tab    Execution    Execute    Electronic    Select Document to Execute
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section for split Execution   ${EXECUTION_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Alert Popup
    [Arguments]    ${message}    ${button_option}
    [Documentation]    It is used to Verify notification popup and click ok/cancel button
    ${label.notification.newmessage}    Update Dynamic Value    ${label.notification.message}    ${message}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.notification.newmessage}    ${MEDIUM_WAIT}
    IF    '${status}'=='True'
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END
    ${button.notification.newok/cancel}    Update Dynamic Value    ${button.notification.ok/cancel}    ${button_option}
    Wait Until Element Is Visible    ${button.notification.newok/cancel}    ${MEDIUM_WAIT}    ${button_option} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Javascript Click    ${button.notification.newok/cancel}

Search And Select The Value From Split Task Grid
    [Documentation]    Thsi keyword is used to search and select the value from split task
    [Arguments]    ${EXECUTION_ID} 
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Search    ${EXECUTION_ID}
    Click Element In VLMS    ${icon.content.section.search_icon}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${execution.module.split.execution.task.selection}    ${MEDIUM_WAIT}    value is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${execution.module.split.execution.task.selection}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Predecessor Alert For Split Execution Task
    [Documentation]    This keyword is used to search and select the value from split task
    [Arguments]    ${execution_data}    ${EXECUTION_ID}
    Get Login User And Timezone
    Navigate To Module Tab    Execution    Execute    Electronic    Select Document to Execute
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From Split Task Grid    ${EXECUTION_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${Alert_Message}    Set Variable    ${EXECUTION_ID} Predecessor Task - 2 has not yet been Completed by ${SPLIT_USER2} 
    Verify Alert Popup    ${Alert_Message}    val1_btnErrorAlertPopok
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Naviagate To Vault Manager And Document Selection
    [Documentation]    This keyword is used to select the document in vault manager
    [Arguments]    ${exception_data}    
    Click Top Menu Icons    Home
    Navigate To Module Tab    Vault    View    Document    Vault Documents    True
    Wait Until Time    2
    Navigate To Tab In Vault Documents    Approved
    Navigate To Tab In Vault Documents    Documents
    Navigate to Vault Manager and Document selection     ${exception_data}    ${Exe_Vault_Entity}    ${EXECUTION_ID}  

Enter Task Details And Navigate To Electronic Execution In CCVS
    [Arguments]    ${execution_data}    ${execution_id}
    [Documentation]    This keyword is used to enter the task details and navigate to electronic execution
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${execution_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SplitExecution' in ${execution_data}    Select Value For Radio Button    radio    ${execution_data}[SplitExecution]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}    
    Select The Section    Electronic Execution
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    # Search And Select The Value From The Section    ${EXECUTION_ID}
    ${status}    Run Keyword And Return Status     Wait Until Element Is Visible    lblreviewed
    IF    '${status}'=='False'    Wait Until Keyword Succeeds    ${PDF_LOADING_TIME}    10    Verify Document Is Ready To Execute
    # IF    'SplitExecution' in ${execution_data}    Select Value For Radio Button    radio    ${execution_data}[SplitExecution]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Electronic Execution

Navigate To Exception Screen And Taking Decision As Susupended
    [Arguments]    ${exception_data}
    Navigate To Module Tab    Execution    Execute    Electronic    Select Document to Execute
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Task Details And Navigate To Exception screen    ${exception_data}
    Navigate To Initiate Exception Screen With Deliverable    ${exception_data}    ${AUTHOR}    ${AUTHOR_PASSWORD}
    Navigate To Exception Assessment Page    ${DEVIATION_NO}
    Enter Assess Exception With Decisions    ${exception_data}    ${exception_data}[Decision]
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${SUSPENDED_EXCEPTION_MESSAGE}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Initiate And Assign Execution
    [Arguments]    ${exception_data}       
    Navigate To Initiate Execution Page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Initiate Execution Details with first Document Number    ${exception_data}
    Verify Confirmation Popup    ${INITIATE_EXECUTION_SUCCESS_MSG}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Assign Execution Task Details    ${exception_data}    ${AUTHOR}
    Submit Electronic Sign And Verify Notification Message    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${ASSIGN_EXECUTION_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Accepct Transfer Exception And Edit,Terminate The Active Tranfer Exeception
    [Arguments]    ${exception_data}
    Navigate To Exception Transfer to Accept    ${DEVIATION_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Accept Exception Tranfer Details    ${exception_data}    ${DEVIATION_NO}
    Submit Electronic Sign And Verify Notification Message   ${TRANSFER_USER}    ${TRANSFER_USER_PASSWORD}    ${TRANFER_EXCEPTION_MESSAGE}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Edit Exception Screen And Editing The Exception    ${DEVIATION_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Submit Electronic Sign And Verify Notification Message   ${TRANSFER_USER}    ${TRANSFER_USER_PASSWORD}    ${EDIT_EXCEPTION_MESSAGE}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Edit Exception Screen And Terminating The Exception    ${exception_data}    ${DEVIATION_NO}
    Submit Electronic Sign And Verify Notification Message   ${TRANSFER_USER}    ${TRANSFER_USER_PASSWORD}    ${TERMINATE_EXCEPTION_MESSAGE}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    Execution    Edit    Exception    Deviation for Edit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verification Of Task present In The Grid    ${exception_data}    ${DEVIATION_NO}

Naviagte To Electronic Execution And Select Split/Execution Task
    [Documentation]    This keyword is used to select the execution task
    [Arguments]    ${value}
    Navigate To Module Tab    Execution    Execute    Electronic    Select Document to Execute
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section for split Execution        ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enforcement Activity To Execute And Verify Electronic Execution For Snapshot And Attachment
    # robocop: disable=too-long-keyword
    [Arguments]    ${login_user}    ${login_password}    ${execution_data}
    [Documentation]    This keyword is used to enter and Verify electronic execution tasks
    Set Test Variable    ${index}    1
    Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution}    ${LONG_WAIT}
    Select Frame    ${iframe.execution.execute.electronic_execution}
    ${splitted_execution_data}    Split String    ${execution_data}[ExecutionData]    |
    ${splitted_execution_data_count}    Get Length    ${splitted_execution_data}
    FOR    ${count}    IN RANGE    0    ${splitted_execution_data_count}
        ${execution_details}    Split String    ${splitted_execution_data}[${count}]    ,
        ${row_no}    Set Variable    ${execution_details}[0]
        ${execution_status}    Set Variable    ${execution_details}[1]
        ${actual_result}    Set Variable    ${execution_details}[2]
        Enter Row No    ${row_no}
        IF    '${execution_status}'=='Pass'
            Click Execution Status    ${execution_status}
            Enter Execution Expected and Actual Result    (${iframe.execution.execute.electronic_execution.actual_result})[${index}]    ${textbox.execution.execute.electronic_execution.actual_result}    ${actual_result}
            Click Element In VLMS    ${button.execution.execute.electronic_execution.record}
            ${status}    Run Keyword And Return Status    Wait Until Page Contains    Snapshot Required    ${SHORT_WAIT}
            IF    '${status}'=='True'
                IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
                Verify Notification Popup    Snapshot Required    val1_btnErrorAlertPopok
                Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.image}    ${LONG_WAIT}
                Upload Image For Execution    ${button.execution.execute.electronic_execution.image}
                Verify Success Message    Picture Uploaded Successfully    btnimgok
                Click Element In VLMS    ${button.execution.execute.electronic_execution.record}
            END
            ${status}    Run Keyword And Return Status    Wait Until Page Contains    Attachment Required    ${SHORT_WAIT}
            IF    '${status}'=='True'
                IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
                Verify Notification Popup    Attachment Required    val1_btnErrorAlertPopok
                Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.file}    ${LONG_WAIT}
                Click Element In VLMS    ${button.execution.execute.electronic_execution.file}
                Upload Attachment For Electronic Execution    ${execution_data}    ${execution_data}[DocumentNo]
                Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution}    ${MEDIUM_WAIT}    Frame is not visible after waiting for ${MEDIUM_WAIT} seconds
                Select Frame    ${iframe.execution.execute.electronic_execution}
                Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.record}    ${LONG_WAIT}
                Click Element In VLMS    ${button.execution.execute.electronic_execution.record}
            END
            Verify Actual Result And Pass/Fail    ${row_no}    ${actual_result}    ${execution_status}
        END
        IF    '${execution_status}'=='Fail'
            Click Execution Status    ${execution_status}
            Enter Execution Actual Result    ${iframe.execution.execute.electronic_execution.actual_result}    ${textbox.execution.execute.electronic_execution.actual_result}    ${actual_result}
            Click Element In VLMS    ${button.execution.execute.electronic_execution.record}
            ${status}    Run Keyword And Return Status    Wait Until Page Contains    Snapshot Required    ${SHORT_WAIT}
            IF    '${status}'=='True'
                IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
                Verify Notification Popup    Snapshot Required    val1_btnErrorAlertPopok
                Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.image}    ${LONG_WAIT}
                Upload Image For Execution    ${button.execution.execute.electronic_execution.image}
                Verify Success Message    Picture Uploaded Successfully    btnimgok
                Click Element In VLMS    ${button.execution.execute.electronic_execution.record}
            END
            ${status}    Run Keyword And Return Status    Wait Until Page Contains    Attachment Required    ${SHORT_WAIT}
            IF    '${status}'=='True'
                IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
                Verify Notification Popup    Attachment Required    val1_btnErrorAlertPopok
                Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.file}    ${LONG_WAIT}
                Click Element In VLMS    ${button.execution.execute.electronic_execution.file}
                Upload Attachment For Electronic Execution    ${execution_data}    ${execution_data}[DocumentNo]
                Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution}    ${MEDIUM_WAIT}    Frame is not visible after waiting for ${MEDIUM_WAIT} seconds
                Select Frame    ${iframe.execution.execute.electronic_execution}
                Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.record}    ${LONG_WAIT}
                Click Element In VLMS    ${button.execution.execute.electronic_execution.record}
            END
            ${expected_fail_message}    Set Variable    Test step:${row_no} has been Failed, please initiate Deviations and execute the next step
            Set Test Variable    ${EXPECTED_FAIL_MESSAGE}
            Verify Failed Execution    ${EXPECTED_FAIL_MESSAGE}
            Enter Details In Initiate Deviations    ${execution_data}
            Submit Electronic Sign And Verify Notification Message    ${login_user}    ${login_password}    ${DEVIATION_SUCCESS_MESSAGE}
        END
    END
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.framecontent}    ${LONG_WAIT}
    Select Frame    ${iframe.framecontent}
    Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution}    ${LONG_WAIT}
    Select Frame    ${iframe.execution.execute.electronic_execution}

ReExecute Failed Step For Enforcement Activity
    [Arguments]    ${exception_data}    ${login_user}    ${login_password}
    [Documentation]    This keyword is used to enter and Verify electronic execution tasks
    Navigate To Module Tab    Execution    Execute    Electronic    Select Document to Execute
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${EXECUTION_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select The Section    Electronic Execution
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Set Test Variable    ${index}    1
    Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution}    ${LONG_WAIT}
    Select Frame    ${iframe.execution.execute.electronic_execution}
    ${splitted_execution_data}    Split String    ${exception_data}[ReExecutionData]    |
    ${splitted_execution_data_count}    Get Length    ${splitted_execution_data}
    FOR    ${count}    IN RANGE    0    ${splitted_execution_data_count}
        ${execution_details}    Split String    ${splitted_execution_data}[${count}]    ,
        ${row_no}    Set Variable    ${execution_details}[0]
        ${execution_status}    Set Variable    ${execution_details}[1]
        ${actual_result}    Set Variable    ${execution_details}[2]
        Enter Row No    ${row_no}
        IF    '${execution_status}'=='Pass'
            Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.edit}    ${MEDIUM_WAIT}
            ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.execution.execute.electronic_execution.edit}
            IF    '${status}' == 'False'    Javascript Click    ${button.execution.execute.electronic_execution.edit}
            Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.editsubmit}    ${MEDIUM_WAIT}
            Click Execution Status    ${execution_status}
            Enter Execution Expected and Actual Result    (${iframe.execution.execute.electronic_execution.actual_result})[${index}]    ${textbox.execution.execute.electronic_execution.actual_result}    ${actual_result}
            Click Element In VLMS    ${button.execution.execute.electronic_execution.reasontoedit}
            Enter Execution Reason To Edit    (${iframe.execution.execute.electronic_execution.reason_to_edit})[${index}]    //link[@rel="stylesheet"]//parent::head//following-sibling::body    ${actual_result}
            Click Element In VLMS    ${button.execution.execute.electronic_execution.editsubmit}
            ${status}    Run Keyword And Return Status    Wait Until Page Contains    Snapshot Required    ${SHORT_WAIT}
            IF    '${status}'=='True'
                IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
                Verify Notification Popup    Snapshot Required    val1_btnErrorAlertPopok
                Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.image}    ${LONG_WAIT}
                Upload Image For Execution    ${button.execution.execute.electronic_execution.image}
                Verify Success Message    Picture Uploaded Successfully    btnimgok
                Click Element In VLMS    ${button.execution.execute.electronic_execution.editsubmit}
            END
            ${status}    Run Keyword And Return Status    Wait Until Page Contains    Attachment Required    ${SHORT_WAIT}
            IF    '${status}'=='True'
                IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
                Verify Notification Popup    Attachment Required    val1_btnErrorAlertPopok
                Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.file}    ${LONG_WAIT}
                Click Element In VLMS    ${button.execution.execute.electronic_execution.file}
                Upload Attachment For Electronic Execution    ${exception_data}    ${exception_data}[DocumentNo]
                Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution}    ${MEDIUM_WAIT}    Frame is not visible after waiting for ${MEDIUM_WAIT} seconds
                Select Frame    ${iframe.execution.execute.electronic_execution}
                Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.record}    ${LONG_WAIT}
                Click Element In VLMS    ${button.execution.execute.electronic_execution.editsubmit}
            END
            Verify Actual Result And Pass/Fail    ${row_no}    ${actual_result}    ${execution_status}
        END
        IF    '${execution_status}'=='Fail'
            Click Element In VLMS    ${button.execution.execute.electronic_execution.edit}
            Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.editsubmit}    ${MEDIUM_WAIT}
            Click Execution Status    ${execution_status}
            Enter Execution Actual Result    ${iframe.execution.execute.electronic_execution.actual_result}    ${textbox.execution.execute.electronic_execution.actual_result}    ${actual_result}
            Click Element In VLMS    ${button.execution.execute.electronic_execution.editsubmit}
            ${status}    Run Keyword And Return Status    Wait Until Page Contains    Snapshot Required    ${SHORT_WAIT}
            IF    '${status}'=='True'
                IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
                Verify Notification Popup    Snapshot Required    val1_btnErrorAlertPopok
                Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.image}    ${LONG_WAIT}
                Upload Image For Execution    ${button.execution.execute.electronic_execution.image}
                Verify Success Message    Picture Uploaded Successfully    btnimgok
                Click Element In VLMS    ${button.execution.execute.electronic_execution.editsubmit}
            END
            ${status}    Run Keyword And Return Status    Wait Until Page Contains    Attachment Required    ${SHORT_WAIT}
            IF    '${status}'=='True'
                IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
                Verify Notification Popup    Attachment Required    val1_btnErrorAlertPopok
                Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.file}    ${LONG_WAIT}
                Click Element In VLMS    ${button.execution.execute.electronic_execution.file}
                Upload Attachment For Electronic Execution    ${exception_data}    ${exception_data}[DocumentNo]
                Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution}    ${MEDIUM_WAIT}    Frame is not visible after waiting for ${MEDIUM_WAIT} seconds
                Select Frame    ${iframe.execution.execute.electronic_execution}
                Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.record}    ${LONG_WAIT}
                Click Element In VLMS    ${button.execution.execute.electronic_execution.editsubmit}
            END
            ${expected_fail_message}    Set Variable    Test step:${row_no} has been Failed, please initiate Deviations and execute the next step
            Set Test Variable    ${EXPECTED_FAIL_MESSAGE}
            Verify Failed Execution    ${EXPECTED_FAIL_MESSAGE}
            Enter Details In Initiate Deviations    ${exception_data}
            Submit Electronic Sign And Verify Notification Message    ${login_user}    ${login_password}    ${DEVIATION_SUCCESS_MESSAGE}
        END
    END
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.framecontent}    ${LONG_WAIT}
    Select Frame    ${iframe.framecontent}
    Wait Until Element Is Visible    ${iframe.execution.execute.electronic_execution}    ${LONG_WAIT}
    Select The Section    Task Details
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Execution Reason To Edit
    [Arguments]    ${frame_locator}    ${input_locator}    ${actual_result}
    [Documentation]    This keyword is used to enter execution actual result
    Wait Until Element Is Visible    ${frame_locator}    ${MEDIUM_WAIT}
    Select Frame    ${frame_locator}
    Wait Until Element Is Visible    ${input_locator}    ${MEDIUM_WAIT}
    # ${text}    Get Text    ${input_locator}
    # IF    '${text}'!=''    Clear Element Text    ${input_locator}
    Click Element In VLMS    ${input_locator}
    Press Keys   ${input_locator}    ${actual_result}
    Switch To Parent Frame
