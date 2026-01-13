*** Settings ***
Documentation     This trace matrix resource file has all the trace matrix keywords
Resource          ../../Config/super.resource


*** Keywords ***
# robocop: disable=unnecessary-string-conversion
Navigate To Create Trace Model Page
    [Documentation]    This Keyword is used to Navigate To Create Trace Model Page
    Navigate To Module Tab    Content    Create    Trace Model    Select Trace Model to Develop
    Click Button In VLMS    Create

Enter Trace Model Title And Select Content Types
    [Arguments]    ${trace_data}
    [Documentation]    This Keyword is used to Enter Trace Model Title And Select Content Types
    IF    'TraceModelTitle' in ${trace_data}    Enter Text In Mandatory Fields    Title    ${trace_data}[TraceModelTitle]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.create.trace_model.header_id}    ${MEDIUM_WAIT}    Trace model header is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${trace_model_id}    Get Text    ${label.create.trace_model.header_id}
    ${TRACE_MODEL_NO}    Remove String    ${trace_model_id}    <    >
    IF    'Description' in ${trace_data}    Enter Text In Mandatory Fields    Description    ${trace_data}[Description]
    IF    'TargetDateType' in ${trace_data}
        Wait Until Element Is Visible    ${icon.create_trace_model.calendar}    ${MEDIUM_WAIT}
        Click Calendar Icon In Vlms    ${icon.create_trace_model.calendar}
        Select Target Date    ${trace_data}[TargetDateType]    txtTargetDt    txtTargetDt_DrpPnl_Calendar1_506    txtTargetDt_DrpPnl_Calendar1_504    ${trace_data}[Year]    ${trace_data}[Month]    ${trace_data}[Date]
    END
    IF    'SelectContentTypes' in ${trace_data}   Swipe Values Between Groups    ${trace_data}[SelectContentTypes]    lstAvailbleValidationType    lstSelectedValidationType    btnAddValidation
    IF    'DeselectContentTypes' in ${trace_data}   Swipe Values Between Groups    ${trace_data}[DeselectContentTypes]    lstSelectedValidationType    lstAvailbleValidationType    btnRemoveValidation
    IF    'ContentLibrary' in ${trace_data}    Select Value For Radio Button    TestFnReq    ${trace_data}[ContentLibrary]
    IF    'OrderButton' in ${trace_data}    Click Button In VLMS    ${trace_data}[OrderButton]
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

Create Trace Model
    [Arguments]    ${trace_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Trace Model
    Wait Until Element Is Visible    ${img.content.create.trace_model}    ${LONG_WAIT}    Trace Model Image is not visible after waiting for ${LONG_WAIT} seconds
    # Log Actual And Expected Results    "Trace Model" image with check boxes as matrix structure is Displayed    "Trace Model" image with check boxes as matrix structure should be populated
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Verify Selected Content Types In Trace Model
    IF    'CheckboxList' in ${trace_data}    Select Checkboxes In Trace Model    ${trace_data}[CheckboxList]
    IF    'Approval' in ${trace_data}    Select Value For Radio Button    ApprovReq    ${trace_data}[Approval]
    IF    '${trace_data}[Approval]'=='rdoAppYes'
        IF    'Workflow' in ${trace_data}    Select Value From Dropdown    ddlWorkflow    ${trace_data}[Workflow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'RouteTask_For' in ${trace_data}    Select Value From Dropdown with Text    ddlRouteTo    ${trace_data}[RouteTask_For]
        IF    '${trace_data}[RouteTask_For]'=='Peer Review'
            IF    'Route To' in ${trace_data}    Select Value From Dropdown    ddlAvailableUsers    ${TRANSFER_USER}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Input Text    ${textbox.content.author.doc.route.peer_tenure}    2
        END
    END
    IF    'Comments' in ${trace_data}    Enter Text In Mandatory Fields    Comment    ${trace_data}[Comments]
    IF    'Button' in ${trace_data}    Select Submit/Reset Button    ${trace_data}[Button]
    IF    '${trace_data}[Button]'=='Save'
        ${EXPECTED_MESSAGE}    Set Variable    ${trace_data}[TraceModelTitle] Trace Model ${TRACE_MODEL_NO} has been saved
    END
    Handle Electronic Sign    ${user_name}    ${password}    Submit

Verify Select Trace Model To Develop Screen Is Displayed
    [Documentation]    This Keyword is used to Verify "Select Trace Model to Develop" Screen is displayed or not.
    Set Suite Variable    ${TRACE_MODEL_NO}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.content.create.trace_model}    ${MEDIUM_WAIT}    Screen is not visible after waiting for ${MEDIUM_WAIT} seconds
    # Log Actual And Expected Results    "Select Trace Model to Develop" Screen is displayed    "Select Trace Model to Develop" Screen should be displayed
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Navigate To Create Bind Task Page
    [Documentation]    This Keyword is used to Navigate To Create Bind Task Page
    Navigate To Module Tab    System    Bind    Bind Task    Select Bind Task
    Click Button In VLMS    Create

Verify Selected Content Types In Trace Model
    [Documentation]    This keyword is used to Verify Selected Content Types In Trace Model
    FOR    ${key}    IN   @{SELECTED_LIST}
        ${key}    Replace String    ${key}    ${SPACE}    ^
        ${label.content.create.trace_model.image.newselected_doc_type}    Update Dynamic Value    ${label.content.create.trace_model.image.selected_doc_type}    ${key}
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.content.create.trace_model.image.newselected_doc_type}    ${MEDIUM_WAIT}    ${key} is not visible after waiting for ${MEDIUM_WAIT} seconds
    END

Navigate To Create Trace Matrix Page
    [Documentation]    This Keyword is used to Navigate To Create Trace Matrix Page
    Navigate To Module Tab    Content    Create    Trace Matrix    Select Trace Matrix to Develop
    Click Button In VLMS    Create

Save Trace Matrix
    [Arguments]    ${tracematrix_data}    ${trace_model_no}
    [Documentation]    This keyword is used to enter data to Save Trace Matrix
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Trace Matrix
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Trace Matrix page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'TraceAs' in ${tracematrix_data}    Select Value For Radio Button    TraceAs    ${tracematrix_data}[TraceAs]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectEntity' in ${tracematrix_data}    Select Value From Table Dropdown    ${tracematrix_data}[SelectEntity]
    ${trace_matrix_id}    Get Text    ${label.create.trace_model.header_id}
    ${TRACEMATRIX_NO}    Remove String    ${trace_matrix_id}    <    >
    Set Suite Variable    ${TRACEMATRIX_NO}
    IF    'TraceModel' in ${tracematrix_data}
        Select Dropdown Value With Partial Text    select2-ddlTraceDesignList-container    ${trace_model_no}
        Verify Mapped Content Types In Trace Model
        Verify TraceModel And Document Mapping Are Populated    ${tracematrix_data}
    END
    IF    'TraceMatrixTitle' in ${tracematrix_data}
        Enter Text In Mandatory Fields    Title    ${tracematrix_data}[TraceMatrixTitle]
        ${TRACE_MATRIX_TITLE}    Set Variable    ${tracematrix_data}[TraceMatrixTitle]
        Set Suite Variable    ${TRACE_MATRIX_TITLE}
    END
    IF    'Description' in ${tracematrix_data}    Enter Comments/Description    txtDescription    ${tracematrix_data}[Description]
    IF    'TargetDate' in ${tracematrix_data}
        Click Calendar Icon In Vlms    ${button.content.create.tracematrix.calendar}
        Select Target Date    ${tracematrix_data}[TargetDate]    txtTargetDt    txtTargetDt_DrpPnl_Calendar1_506    txtTargetDt_DrpPnl_Calendar1_504    ${tracematrix_data}[Year]    ${tracematrix_data}[Month]    ${tracematrix_data}[Date]
    END
    IF   'SelectAllCheckbox' in ${tracematrix_data}    Select Checkbox    ${checkbox.content.create.tracematrix.documentmapping}
    IF    'SelectDocuments' in ${tracematrix_data}    Select Documents Under Document Mapping Grid    ${tracematrix_data}[SelectDocuments]
    IF    'SaveButton' in ${tracematrix_data}    Click Button In VLMS    ${tracematrix_data}[SaveButton]
    ${label.content.create.newtracematrix}    Update Dynamic Value    ${label.content.create.tracematrix}    ${tracematrix_data}[AlertMSgOption]
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.content.create.newtracematrix}    ${SHORT_WAIT}
    IF    '${status}'=='True'    Unselect Unmapped Documents    ${tracematrix_data}
    ${expected_msg}    Set Variable    Document Positioning for ${TRACEMATRIX_NO} trace matrix has been saved
    ${EXPECTED_MESSAGE}    Set Variable    ${expected_msg}
    Set Test Variable    ${EXPECTED_MESSAGE}

Trace Matrix Revision
    [Arguments]    ${tracematrix_data}    ${TRACEMATRIX_NO}
    [Documentation]    This keyword is used to enter data to Save Trace Matrix
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Trace Matrix
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Trace Matrix page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'TraceAs' in ${tracematrix_data}    Select Value For Radio Button    TraceAs    ${tracematrix_data}[TraceAs]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectEntity' in ${tracematrix_data}    Select Value From Table Dropdown    ${tracematrix_data}[SelectEntity]
    ${trace_matrix_id}    Get Text    ${label.create.trace_model.header_id}
    ${TRACEMATRIX_REVISION_NO}    Remove String    ${trace_matrix_id}    <    >
    Set Suite Variable    ${TRACEMATRIX_REVISION_NO}
     IF    'Existing Trace Matrix' in ${tracematrix_data}
        Select Dropdown Value With Partial Text    select2-ddlAvailableTM-container    ${TRACEMATRIX_NO}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'TraceMatrixTitle' in ${tracematrix_data}
        Enter Text In Mandatory Fields    Title    ${tracematrix_data}[TraceMatrixTitle]
        ${TRACE_MATRIX_TITLE}    Set Variable    ${tracematrix_data}[TraceMatrixTitle]
        Set Suite Variable    ${TRACE_MATRIX_TITLE}
    END
    IF    'Description' in ${tracematrix_data}    Enter Comments/Description    txtDescription    ${tracematrix_data}[Description]
    IF    'TargetDate' in ${tracematrix_data}
        Click Calendar Icon In Vlms    ${button.content.create.tracematrix.calendar}
        Select Target Date    ${tracematrix_data}[TargetDate]    txtTargetDt    txtTargetDt_DrpPnl_Calendar1_506    txtTargetDt_DrpPnl_Calendar1_504    ${tracematrix_data}[Year]    ${tracematrix_data}[Month]    ${tracematrix_data}[Date]
    END
    IF   'SelectAllCheckbox' in ${tracematrix_data}    Select Checkbox    ${checkbox.content.create.tracematrix.documentmapping}
    IF    'SelectDocuments' in ${tracematrix_data}    Select Documents Under Document Mapping Grid    ${tracematrix_data}[SelectDocuments]
    IF    'SaveButton' in ${tracematrix_data}    Click Button In VLMS    ${tracematrix_data}[SaveButton]
    ${label.content.create.newtracematrix}    Update Dynamic Value    ${label.content.create.tracematrix}    ${tracematrix_data}[AlertMSgOption]
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.content.create.newtracematrix}    ${SHORT_WAIT}
    IF    '${status}'=='True'    Unselect Unmapped Documents    ${tracematrix_data}
    ${expected_msg}    Set Variable    Document Positioning for ${TRACEMATRIX_REVISION_NO} trace matrix has been saved
    ${EXPECTED_MESSAGE}    Set Variable    ${expected_msg}
    Set Test Variable    ${EXPECTED_MESSAGE}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${tracematrix_data}[ButtonOption] 
    Create Trace Matrix    ${tracematrix_data}    ${USER}    ${USER_PASSWORD}

Report Verification In Trace Matrix 
    [Arguments]    ${tracematrix_data}
    Navigate To Trace Matrix Page    ${TRACEMATRIX_NO}
    Scroll To Element    ${button.universal.submit}
    Wait Until Time    1 
    Click Element In VLMS    ${button.content.trace.matrix.report}
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.library_frame.screen}
    @{Report_View}    Split String    ${tracematrix_data}[Report_View]    ,
    ${Report_Count}    Get Length    ${Report_View}
    FOR    ${key}    IN RANGE    ${Report_Count}
        ${Report}    Set Variable    ${Report_View}[${key}]
        IF    '${Report}'=='End to End'
        Select Value From Dropdown    ddlReportView   ${Report}
        Enter Text In Mandatory Fields    ReportTitle   ${tracematrix_data}[End to End Report]
        Select Value From Dropdown    ddlTypeOfReport   Requirement and Testing Level
        Wait Until Element Is Visible    ${label.content.trace.matrix.Select Y-Axis Document}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${label.content.trace.matrix.Select Y-Axis Document}
        #${select.Y-Axis Document}    Update Dynamic Value    ${label.trace.matrix.Y-Axis Document.slection}    ${tracematrix_data}[select.Y-Axis Document]
        Wait Until Element Is Visible    ${label.trace.matrix.Y-Axis Document.slection}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${label.trace.matrix.Y-Axis Document.slection}
        Click Button In VLMS    Generate Report
        Navigate To Page Title Tab    Saved Reports
        wait until time    2
        END
        IF    '${Report}'=='Custom'
        Select Value From Dropdown    ddlReportView   ${Report}
        Select Value From Dropdown    ddlTraceOrder  ${tracematrix_data}[User_Requirement_Specification]
        Wait Until Element Is Visible    ${label.content.trace.matrix.Select Y-Axis Document}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${label.content.trace.matrix.Select Y-Axis Document}
        ${Custom.select.Y-Axis.Document}    Update Dynamic Values    ${label.content.trace.matrix.custom.Select Y-Axis Document}    ddlYDocument    ${tracematrix_data}[Document_Sequence_No]
        Wait Until Element Is Visible    ${Custom.select.Y-Axis.Document}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${Custom.select.Y-Axis.Document}
        Wait Until Element Is Visible   ${label.content.trace.matrix.Select Y-Axis Document}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${label.content.trace.matrix.Select Y-Axis Document}
        Wait Until Element Is Visible    ${label.content.trace.matrix.Select X-Axis Document}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${label.content.trace.matrix.Select X-Axis Document}
        ${Custom.select.X-Axis.Document}    Update Dynamic Values    ${label.content.trace.matrix.custom.Select X-Axis Document}    ddlXDocument    ${tracematrix_data}[Document_Sequence_No]
        Wait Until Element Is Visible    ${Custom.select.X-Axis.Document}    ${MEDIUM_WAIT}
        Click Element In VLMS     ${Custom.select.X-Axis.Document}
        Wait Until Element Is Visible    ${label.content.trace.matrix.Select X-Axis Document}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${label.content.trace.matrix.Select X-Axis Document}
        Click Button In VLMS    Submit
        END
        IF    '${Report}'=='Step Level'
        Select Value From Dropdown    ddlReportView   ${Report}
        Wait Until Time    2
        Select Value From Dropdown    ddlTraceOrder  ${tracematrix_data}[Functional_Requirement_Specification]
        Select Value From Dropdown with first value    ddlYaxisDocument
         Select Value From Dropdown with first value    ddlYAxisRequirementIdList
        Click Button In VLMS    Generate Report
        Navigate To Page Title Tab    Saved Reports
        END   
    END
    Unselect Frame
    Wait Until Element Is Visible     ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
    Wait Until Time    3
    Select Frame    ${iframe.framecontent}

Enter Details In Trace Matrix Screen
    [Arguments]    ${tracematrix_data}    ${trace_model_no}
    [Documentation]    This keyword is used to enter data to Save Trace Matrix
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Trace Matrix
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Trace Matrix page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'TraceAs' in ${tracematrix_data}    Select Value For Radio Button    TraceAs    ${tracematrix_data}[TraceAs]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectEntity' in ${tracematrix_data}    Select Value From Table Dropdown    ${tracematrix_data}[SelectEntity]
    ${trace_matrix_id}    Get Text    ${label.create.trace_model.header_id}
    ${TRACEMATRIX_NO}    Remove String    ${trace_matrix_id}    <    >
    Set Suite Variable    ${TRACEMATRIX_NO}
    IF    'TraceModel' in ${tracematrix_data}
        Select Dropdown Value With Partial Text    select2-ddlTraceDesignList-container    ${trace_model_no}
        Verify Mapped Content Types In Trace Model
        Verify TraceModel And Document Mapping Are Populated    ${tracematrix_data}
    END
    IF    'TraceMatrixTitle' in ${tracematrix_data}
        Enter Text In Mandatory Fields    Title    ${tracematrix_data}[TraceMatrixTitle]
        ${TRACE_MATRIX_TITLE}    Set Variable    ${tracematrix_data}[TraceMatrixTitle]
        Set Suite Variable    ${TRACE_MATRIX_TITLE}
    END
    IF    'Description' in ${tracematrix_data}    Enter Comments/Description    txtDescription    ${tracematrix_data}[Description]
    IF    'TargetDate' in ${tracematrix_data}
        Click Calendar Icon In Vlms    ${button.content.create.tracematrix.calendar}
        Select Target Date    ${tracematrix_data}[TargetDate]    txtTargetDt    txtTargetDt_DrpPnl_Calendar1_506    txtTargetDt_DrpPnl_Calendar1_504    ${tracematrix_data}[Year]    ${tracematrix_data}[Month]    ${tracematrix_data}[Date]
    END
    IF   'SelectAllCheckbox' in ${tracematrix_data}    Select Checkbox    ${checkbox.content.create.tracematrix.documentmapping}
    IF    'SelectDocuments' in ${tracematrix_data}    Select Documents Under Document Mapping Grid    ${tracematrix_data}[SelectDocuments]
    IF    'SaveButton' in ${tracematrix_data}    Click Button In VLMS    ${tracematrix_data}[SaveButton]
    IF    'Button' in ${tracematrix_data}    Click Button In VLMS    ${tracematrix_data}[Button]
    ${label.content.create.newtracematrix}    Update Dynamic Value    ${label.content.create.tracematrix}    ${tracematrix_data}[AlertMSgOption]
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.content.create.newtracematrix}    ${SHORT_WAIT}
    IF    '${status}'=='True'    Unselect Unmapped Documents    ${tracematrix_data}
    ${expected_msg}    Set Variable    Document Positioning for ${TRACEMATRIX_NO} trace matrix has been created
    Set Test Variable    ${EXPECTED_MESSAGE}    

Verify TraceModel And Document Mapping Are Populated
    [Arguments]    ${tracematrix_data}
    [Documentation]    This Keyword is used to Verify populated tabs and expand link after selecting the TraceModel.
    @{tabslist}    Split String    ${tracematrix_data}[PopulatedTabs]    ,
    FOR    ${key}    IN    @{tabslist}
        ${label.content.create.tracematrix.newtabs}    Update Dynamic Value    ${label.content.create.tracematrix}    ${key}
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.content.create.tracematrix.newtabs}    ${SHORT_WAIT}    ${key} is not displayed after waiting for ${SHORT_WAIT} seconds
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END
    ${req_docs_count}    Get Element Count    ${label.create_tracematrix.tracemodel.req_doc_rows}
    @{req_doc_list}    Create List
    FOR    ${index}    IN RANGE    1    ${req_docs_count}+1
        ${value}    Get Text    (${label.create_tracematrix.tracemodel.req_doc_rows})[${index}]//td[1]
        Append To List    ${req_doc_list}    ${value}
    END
    ${all_docs_count}    Get Element Count    ${label.create_tracematrix.tracemodel.doc_col}
    @{all_doc_list}    Create List
    FOR    ${index}    IN RANGE    1    ${all_docs_count}+1
        ${value}    Get Element Attribute    (${label.create_tracematrix.tracemodel.doc_col})[${index}]    onmouseover
        ${value}    Remove String    ${value}    RTMPlanTip(    )    '    "
        ${value1}    Replace String    ${value}    ^    ${SPACE}
        ${value1}    Replace String    ${value1}    -Content    -Content Library
        Append To List    ${all_doc_list}    ${value1}
    END
    FOR    ${key}    IN    @{req_doc_list}
        Remove Values From List    ${all_doc_list}    ${key}
    END
    @{exe_doc_list}    Copy List    ${all_doc_list}
    FOR    ${key}    IN    @{req_doc_list}
        ${icon.create_tracematrix.doc_mapping.newcontent_types}    Update Dynamic Values    ${icon.create_tracematrix.doc_mapping.content_types}    Requirement Documents    ${key}
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${icon.create_tracematrix.doc_mapping.newcontent_types}    ${SHORT_WAIT}
        IF    '${status}'=='True'    Click Element In VLMS    ${icon.create_tracematrix.doc_mapping.newcontent_types}
    END
    FOR    ${key}    IN    @{exe_doc_list}
        ${icon.create_tracematrix.doc_mapping.newcontent_types}    Update Dynamic Values    ${icon.create_tracematrix.doc_mapping.content_types}    Executable/Content Library Documents    ${key}
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${icon.create_tracematrix.doc_mapping.newcontent_types}    ${SHORT_WAIT}
        IF    '${status}'=='True'    Click Element In VLMS    ${icon.create_tracematrix.doc_mapping.newcontent_types}
    END
    # Log Actual And Expected Results   Requirement Documents and Executable/Content Library Documents are displayed     Requirement Documents and Executable/Content Library Documents are displayed
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Unselect Unmapped Documents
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

Verify Trace Matrix Screen Is Displayed
    [Documentation]    This keyword is used to Verify Trace Matrix screen is displayed.
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Trace Matrix
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Trace Matrix page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Select Trace Model And Select Entities
    [Arguments]    ${trace_data}    ${trace_model_no}
    [Documentation]    This Keyword is used to Select Trace Model And Select Entities
    IF    'TaskType' in ${trace_data}    Select Value For Radio Button    TaskType    ${trace_data}[TaskType]
    IF    'Bind' in ${trace_data}    Select Value From Dropdown    AssociateType    ${trace_data}[Bind]
    IF    'ActivityType' in ${trace_data}    Select Value For Radio Button    ValPlan    ${trace_data}[ActivityType]
    IF    'BindTaskName' in ${trace_data}    Enter Text In Mandatory Fields    AssociateEntityName    ${trace_data}[BindTaskName]
    IF    'TraceModel' in ${trace_data}
        Select Dropdown Value With Partial Text    DefaultTracebility    ${trace_model_no}
        Wait Until Element Is Visible    ${img.content.create.trace_model}    ${LONG_WAIT}    Trace Model Image is not visible after waiting for ${LONG_WAIT} seconds
    END
    IF    'AssociateWith' in ${trace_data}    Select Value For Radio Button    TraceFor    ${trace_data}[AssociateWith]
    IF    'Entity/EntityType' in ${trace_data}    Select Entity/Entity Type Using Filter    ${trace_data}[Entity/EntityType]

Create Bind Task
    [Arguments]    ${trace_data}    ${trace_model_no}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Bind Task
    Select Trace Model And Select Entities    ${trace_data}    ${trace_model_no}
    IF    'Entity/EntityType' in ${trace_data}    Verify Entity Table Populated With Selected Entities    ${trace_data}[Entity/EntityType]
    Wait Until Element Is Visible    ${label.create.bind_task.header_id}    ${MEDIUM_WAIT}    Bind task header is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${bind_task_id}    Get Text    ${label.create.bind_task.header_id}
    ${BIND_TASK_NO}    Remove String    ${bind_task_id}    <    >
    Set Test Variable    ${BIND_TASK_NO}
    IF    'ApprovalRequired' in ${trace_data}    Select Value For Radio Button    Approval    ${trace_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${trace_data}    Select Value From Dropdown    WorkFlow    ${trace_data}[WorkFlow]
    IF    'RouteTaskFor' in ${trace_data}    Select Value From Dropdown    WorkflowTransfer    ${trace_data}[RouteTaskFor]
    IF    'Comments' in ${trace_data}    Enter Text In Mandatory Fields    Comment    ${trace_data}[Comments]
    IF    'Button' in ${trace_data}    Select Submit/Reset Button    ${trace_data}[Button]
    IF    'eSign' in ${trace_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    ${EXPECTED_MESSAGE}    Set Variable    Bind Task - ${trace_data}[BindTaskName] for ${BIND_TASK_NO} has been routed for Approval
    RETURN    ${EXPECTED_MESSAGE}

Verify Entity Table Populated With Selected Entities
    [Arguments]    ${entity_list}
    [Documentation]    This keyword is used to Verify Entity Table Populated With Selected Entities
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.system.create.bind_task.selected_entity_table}    ${MEDIUM_WAIT}    Entity Table is not visible after waiting for ${MEDIUM_WAIT} seconds
    @{list}    Split String    ${entity_list}    ,
    FOR    ${key}    IN    @{list}
        ${label.system.create.bind_task.newselected_entity}    Update Dynamic Value    ${label.system.create.bind_task.selected_entity}   ${key}
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.system.create.bind_task.newselected_entity}    ${SHORT_WAIT}    Selected Entity is not visible after waiting for ${SHORT_WAIT} seconds
        # Log Actual And Expected Results    Selected ${key} is Populated in the Entity Table    Selected ${key} should be Populated in the Entity Table
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Verify Select Bind Task Screen Is Displayed
    [Documentation]    This Keyword is used to Verify "Select Bind Task" Screen is displayed.
    Set Suite Variable    ${BIND_TASK_NO}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.system.bind.bind_task.select}    ${MEDIUM_WAIT}    Screen is not visible after waiting for ${MEDIUM_WAIT} seconds
    # Log Actual And Expected Results    "Select Bind Task" Screen is displayed    "Select Bind Task" Screen should be displayed
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Select And Accept The Bind Task To Approve
    [Arguments]    ${bind_task_no}    ${message}
    [Documentation]    It is used to Select And Accept the Bind Task To Approve
    Navigate To Module Tab    System    Approve    Bind Task    Select Bind Task to Approve
    Select The Section    Select Bind Task to Approve
    Search And Select The Value From The Section    ${bind_task_no}
    Wait Until Element Is Visible    ${label.system.approve.bind_task.header_id}    ${MEDIUM_WAIT}    Approve Bind task header is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Accept Button And Accept The Popup    ${message}

Verify Approve Bind Task Screen Is Displayed
    [Documentation]    It is used to Approve Bind Task Screen Is Displayed
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.system.approve.bind_task.select_task.header}    ${MEDIUM_WAIT}    Screen is not visible after waiting for ${MEDIUM_WAIT} seconds
    # Log Actual And Expected Results    Approve Bind Task Screen Is Displayed    Approve Bind Task Screen should be Displayed
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Approve Bind Task
    [Arguments]    ${trace_data}    ${bind_task_no}    ${user_name}    ${password}
    [Documentation]    It is used to Approve the Bind Task
    Wait Until Element Is Visible    ${label.system.approve.bind_task.header_id}    ${MEDIUM_WAIT}    Approve Bind task header is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${bindtask_id}    Get Text    ${label.system.approve.bind_task.header_id}
    ${approve_bind_task_no}    Remove String    ${bindtask_id}    <    >
    Verify String Should Be Equal    ${approve_bind_task_no}    ${bind_task_no}
    ${bindtask_name}    Get Text    ${label.system.approve.bind_task.taskname}
    IF    'Transfer' in ${trace_data}    Select Value For Radio Button    rbtntransfer    ${trace_data}[Transfer]
    IF    '${trace_data}[Transfer]'=='rbtnTransferYes'
        IF    'TransferTo' in ${trace_data}    Select Value From Dropdown    ddlTransferto    ${trace_data}[TransferTo]
    END
    IF    'Approve' in ${trace_data}    Select Value For Radio Button    ApproveReq    ${trace_data}[Approve]
    IF    'Comments' in ${trace_data}    Enter Comments/Description    txtComments    ${trace_data}[Comments]
    IF    'Button' in ${trace_data}    Select Submit/Reset Button    ${trace_data}[Button]
    IF    'eSign' in ${trace_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    ${EXPECTED_MESSAGE}    Set Variable    ${bindtask_name} Bind Task ${approve_bind_task_no} has been approved
    RETURN    ${EXPECTED_MESSAGE}

Verify Select Bind Task To Approve Screen Is Displayed
    [Documentation]    This Keyword is used to Verify "Select Bind Task To Approve" Screen is displayed.
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.system.approve.bind_task.page_title}    ${MEDIUM_WAIT}    Screen is not visible after waiting for ${MEDIUM_WAIT} seconds
    # Log Actual And Expected Results    "Select Bind Task To Approve" Screen is displayed    "Select Bind Task To Approve" Screen should be displayed
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Select Trace Matrix And Verify Spread View Tab
    [Arguments]    ${tracematrix_data}
    [Documentation]    This Keyword is used to select Trace Matrix and Verify Trace View Screen is displayed with selected documents under spread view tab
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.content.create.trace_matrix.save_docs.trace_matrix}    ${MEDIUM_WAIT}    Trace Matrix button is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${selected_docs_list}    Get List Of Selected Documents Under Requirements And Executable Tabs
    Wait Until Time    2
    Click Element In VLMS    ${button.content.create.trace_matrix.save_docs.trace_matrix}
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}    Frame is not visible after waiting for ${MEDIUM_WAIT}
    Select Frame    ${iframe.library_frame.screen}
    Wait Till Loading Icon Is Invisible    ${label.content.author.document.trace_matrix}
    Wait Until Element Is Visible    ${label.content.create.trace_matrix.trace_view_screen}    ${MEDIUM_WAIT}    Trace View screen is not visible after waiting for ${MEDIUM_WAIT}
    Verify Spread View Tab Is Displayed In Trace Matrix
    #IF    'ValidateDocuments' in ${tracematrix_data}    Run Keyword And Continue On Failure    Verify Selected Documents Displayed Under Spread View Tab    ${selected_docs_list}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    #IF    'ExpandDocuments' in ${tracematrix_data}    Run Keyword And Continue On Failure    Expand Documents Under Spread View Tab And Verify Mapped References    ${tracematrix_data}[LinkNo]    ${tracematrix_data}[ExpandDocuments]
    #IF    'MappedRequirements' in ${tracematrix_data}    Run Keyword And Continue On Failure    Select Trace View Tab And Verify Mapped Requirements
    Click Navigation Buttons In Screen    Close
    Verify Trace Matrix Screen Is Displayed

Create Trace Matrix
    [Arguments]    ${tracematrix_data}    ${user_name}    ${password}
    [Documentation]    It is used to Submit the Trace Matrix
    Scroll To Element    ${button.submit.universal}
    Report Verification In Trace Matrix     ${tracematrix_data} 
    IF    'Approval' in ${tracematrix_data}    Select Value For Radio Button    rdoAppNo    ${tracematrix_data}[Approval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${tracematrix_data}[Approval]'=='rdoAppYes'
        IF    'Workflow' in ${tracematrix_data}    Select Value From Dropdown    ddlWorkflow    ${tracematrix_data}[Workflow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Scroll To Element    ${button.submit.universal}
        IF    'Review' in ${tracematrix_data}    Select Value From Dropdown    ddlRouteTo    ${tracematrix_data}[Review]
    END 
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.submit.universal}
    Select Trace Matrix And Verify Spread View Tab    ${tracematrix_data}
    IF    'Comments' in ${tracematrix_data}    Enter Comments/Description    txtComments    ${tracematrix_data}[Comments]
    IF    'Button' in ${tracematrix_data}    Select Submit/Reset Button    ${tracematrix_data}[Button]
    IF    'eSign' in ${tracematrix_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    ${EXPECTED_SUCCESSMESSAGE}    Set Variable    ${TRACE_MATRIX_TITLE} Trace Matrix ${TRACEMATRIX_NO} has been created
    RETURN    ${EXPECTED_SUCCESSMESSAGE}

Verify Select Trace Matrix To Develop Screen Is Displayed
    [Documentation]    This Keyword is used to Verify "Select Trace Matrix To Develop" Screen is displayed.
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.content.create.trace_matrix.screen}    ${MEDIUM_WAIT}    Screen is not visible after waiting for ${MEDIUM_WAIT} seconds
    # Log Actual And Expected Results    "Select Trace Matrix To Develop" Screen is displayed    "Select Trace Matrix To Develop" Screen should be displayed
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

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

Navigate To Initiate Content Library Page
    [Documentation]    This Keyword is used to navigate to Initiate Content Library Page
    Navigate To Module Tab    Content    Create    Content Library    Create Content Library
    Click Button In VLMS    Create

Initiate Content Library
    [Arguments]    ${content_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Initiate Content Library
    Wait Until Element Is Visible    ${label.content.create.content_library.create.initiate_content_library}    ${MEDIUM_WAIT}    Initiate Content Library screen is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'ContentLibraryType' in ${content_data}    Select Value For Radio Button    TestType    ${content_data}[ContentLibraryType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${content_data}[ContentLibraryType]'=='rbtEntity'
        IF    'TaskType' in ${content_data}    Select Value For Radio Button    rbtnlstTFnDocType    ${content_data}[TaskType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'SelectEntity' in ${content_data}    Select Value From Table Dropdown    ${content_data}[SelectEntity]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'ReferenceContentType' in ${content_data}    Select Value From Dropdown    ddlValidationType    ${content_data}[ReferenceContentType]
        IF    'RefDocNo' in ${content_data}    Select Last Value From Dropdown    ddlRequirement
    END
    IF    '${content_data}[ContentLibraryType]'=='rbtGeneric'
        IF    'TaskType' in ${content_data}    Select Value For Radio Button    rbtnlstTFnDocType    ${content_data}[TaskType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Time    2
        IF    'ContentLibraryGroup' in ${content_data}    Select Value From Dropdown    ddlTemplateGroup    ${content_data}[ContentLibraryGroup]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Assignment' in ${content_data}    Choose Assignee Type    ${content_data}[Assignment]    ${content_data}[AssignTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TargetDateType' in ${content_data}
        Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
        Select Target Date    ${content_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${content_data}[Year]    ${content_data}[Month]    ${content_data}[Date]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Comments' in ${content_data}    Enter Text In Mandatory Fields    Comments    ${content_data}[Comments]
    IF    'Button' in ${content_data}    Select Submit/Reset Button    ${content_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}    Submit

Select Content Library Task To Author
    [Arguments]    ${value}
    [Documentation]    It is used to select Content Library Task To Author
    Select The Section    Select Content Library to Author
    ${label.content.author.content_library.select.newcontent_lib_task}    Update Dynamic Value    ${label.content.author.content_library.select.content_lib_task}    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.author.content_library.select.newcontent_lib_task}    ${MEDIUM_WAIT}    Content Library Task is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.content.author.content_library.select.newcontent_lib_task}

Navigate To Author Content Library Page
    [Arguments]    ${content_data}    ${value}=None
    [Documentation]    This keyword will Navigate To Author Content Library Page
    Unselect Frame
    Navigate To Module Tab    Content    Author    Content Library    Select Content Library
    ${ContentLibraryType}    Set Variable    ${content_data}[ContentLibraryType]
    IF    '${ContentLibraryType}' == 'rbtGeneric'
        Select The Section    Select Content Library to Author
        Wait Until Element Is Visible    ${label.content.author.content_library.select.newcontent_lib_task.generic}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${label.content.author.content_library.select.newcontent_lib_task.generic}
    ELSE
        Select Content Library Task To Author    ${value}
    END

Author Content Library
    [Arguments]    ${content_data}
    [Documentation]    This keyword is used to Author Content Library
    Wait Until Element Is Visible    ${label.content.author.content_library.select.content_lib_task.author}    ${LONG_WAIT}    Author Content Library screen is not visible after waiting for ${LONG_WAIT} seconds
    Wait Until Element Is Visible    ${link.content.author.content_library.select_task.create}    ${MEDIUM_WAIT}    Create Link is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${link.content.author.content_library.select_task.create}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Wait Until Element Is Visible    ${link.content.author.content_library.select_task.create.select_req}    ${MEDIUM_WAIT}    Select Link is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'SelectRequirements' in ${content_data}
        Click Element In VLMS    ${link.content.author.content_library.select_task.create.select_req}
        # Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Requirements    ${content_data}[SelectRequirements]
    END
    Wait Until Element Is Visible    ${label.content.author.content_library.author_content_lib.content_lib_no}    ${MEDIUM_WAIT}
    ${CONTENT_LIBRARY_NO}    Get Text    ${label.content.author.content_library.author_content_lib.content_lib_no}
    Set Test Variable    ${CONTENT_LIBRARY_NO}
    IF    'ContentLibraryName' in ${content_data}    Enter Text In Mandatory Fields    TestFnTitle    ${content_data}[ContentLibraryName]
    IF    'Prefix' in ${content_data}    Enter Text In Mandatory Fields    TestFnPrefix    ${content_data}[Prefix]
    IF    'Description' in ${content_data}    Enter Comments/Description    txtBoxDesc   ${content_data}[Description]
    IF    'ContentLibraryStructure' in ${content_data}    Select Value From Dropdown    ddlTable    ${content_data}[ContentLibraryStructure]
    IF    'RowDetails1' in ${content_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Time    4
        Wait Until Element Is Visible    ${icon.content.author.content_library.create.table.add_row}    ${MEDIUM_WAIT}    Add a row icon is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${icon.content.author.content_library.create.table.add_row}
        Select Requirements From Content Table And Verify Displayed Details    ${content_data}[RowNo1]    ${content_data}[ContentTableRequirements]
        Enter Details In Content Library Table    ${content_data}[RowNo1]    ${content_data}[RowDetails1]
    END

Select Requirements
    [Arguments]    ${table_req_list}
    [Documentation]    This keyword is used to Select Requirements in Author Content Library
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
            Select Checkbox    ${checkbox.content.author.content_library.select_req.newselect_req_no}
        END
    END
    Click Button In VLMS    Save
    Verify Confirmation Popup    Requirements have been saved    btnMessageOk
    Click Navigation Buttons In Screen    Close

Enter Details In Content Library Table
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

Verify Entered Details In The Content Library Grid
    [Arguments]    ${row_no}    ${details}
    [Documentation]    This keyword is used to Verify Entered Details In The Content Library Grid In Author Content Library Screen
    ${label.content.author.content_library.create.add_row.newrow_no}    Update Dynamic Value    ${label.content.author.content_library.create.add_row.row_no}    ${row_no}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.content.author.content_library.create.add_row.newrow_no}    ${MEDIUM_WAIT}    ${row_no} row is not visible after waiting for ${MEDIUM_WAIT} seconds
    @{details_list}    Split String    ${details}    |
    ${col_no}    Set Variable    1
    FOR    ${key}    IN    @{details_list}
        IF    "${key}"!="None"
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Press Keys    (${label.content.author.content_library.create.content_table.cell})[${row_no}]/td[${col_no}]    BACKSPACE
            ${value}    Get Element Attribute    (${label.content.author.content_library.create.content_table.cell})[${row_no}]/td[${col_no}]/input    value
            IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
            Run Keyword And Continue On Failure    Should Be Equal    ${key}    ${value}
            # Log Actual And Expected Results    ${key}    ${value}
        END
        ${col_no}    Evaluate    ${col_no}+1
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Select Requirements From Content Table And Verify Displayed Details
    [Arguments]    ${row_no}    ${table_with_list}
    [Documentation]    This keyword is used to Select Requirements From Content Table Reference Column and Verify displayed details in Reference cell
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Press Keys    (${label.content.author.content_library.create.content_table.cell})[${row_no}]/td[5]    BACKSPACE
    Wait Until Element Is Visible    (${icon.content.author.content_library.table.reference.search_icon})[${row_no}]    ${MEDIUM_WAIT}    Search icon is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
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
    Wait Until Element Is Visible    (${label.content.author.content_library.create.content_table.cell})[${row_no}]/td[5]    ${MEDIUM_WAIT}    Reference cell is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    (${label.content.author.content_library.create.content_table.cell})[${row_no}]/td[5]
    Press Keys    (${label.content.author.content_library.create.content_table.cell})[${row_no}]/td[5]    BACKSPACE
    ${value}    Get Element Attribute    (${label.content.author.content_library.create.content_table.cell})[${row_no}]/td[5]/input    value
    ${displayed_values}    Split String    ${value}    ,
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    #Run Keyword And Continue On Failure    Lists Should Be Equal    ${selected_requirements}    ${displayed_values}
    # Log Actual And Expected Results    ${selected_requirements}    ${displayed_values}

Import Testcase In Author Content Library
    [Arguments]    ${content_data}
    [Documentation]    This keyword is used to Import Testcase In Author Content Library Screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${link.content.author.content_library.select_task.create.import}    ${MEDIUM_WAIT}    Import link is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${link.content.author.content_library.select_task.create.import}
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}    Frame is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select Frame    ${iframe.library_frame.screen}
    Wait Until Element Is Visible    ${button.content.author.content_library.import.browse}    ${MEDIUM_WAIT}    Browse button is not visible after waiting for ${MEDIUM_WAIT} seconds
    Choose File    ${textbox.content.author.content_library.import.fileupload}    ${SAMPLE_EXCEL_FOLDER}
    Wait Until Element Is Visible     ${link.content.author.content_library.import.browse.upload}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${link.content.author.content_library.import.browse.upload}
    Wait Until Element Is Visible    ${label.content.author.content_library.import.browse.upload.tableheader}    ${MEDIUM_WAIT}    Table header is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'HeadersList' in ${content_data}
        @{header_list}    Split String    ${content_data}[HeadersList]    ,
        ${index}    Set Variable    1
        FOR    ${key}    IN    @{header_list}
            Wait Until Element Is Visible    (${dropdown.content.author.content_library.import.upload.headers})[${index}]    ${MEDIUM_WAIT}    Header dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
            Select From List By Label    (${dropdown.content.author.content_library.import.upload.headers})[${index}]    ${key}
            ${index}    Evaluate    ${index}+1
        END
    END
    Click Element In VLMS    ${button.content.author.content_library.import.upload.save}
    Verify Notification Popup    Do you want to append the Content ?    btnDevDiscussionAlertOk
    Unselect Frame
    Select Frame    ${iframe.framecontent}

Insert A Row In The Content Table
    [Arguments]    ${select_row_to_insert}
    [Documentation]    This keyword is used to Insert a Row In The Content Table
    Wait Until Element Is Visible    ${link.content.author.content_library.select_task.create.import}   ${MEDIUM_WAIT}    Import link is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${label.content.author.content_library.create.add_row.newrow_no}    Update Dynamic Value    ${label.content.author.content_library.create.add_row.row_no}    ${select_row_to_insert}
    Wait Until Element Is Visible    ${label.content.author.content_library.create.add_row.newrow_no}    ${LONG_WAIT}    ${select_row_to_insert} row is not visible after waiting for ${LONG_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${row_count_before_insert}    Get Element Count    ${label.content.author.content_library.create.content_table.rows}
    Click Element In VLMS    ${label.content.author.content_library.create.add_row.newrow_no}
    ${label.content.author.content_library.create.add_row.newselected_row_no}    Update Dynamic Value    ${label.content.author.content_library.create.add_row.selected_row_no}    ${select_row_to_insert}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.author.content_library.create.add_row.newselected_row_no}    ${MEDIUM_WAIT}    selected row is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${icon.content.author.content_library.create.table.insert_row}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${row_count_after_insert}    Get Element Count    ${label.content.author.content_library.create.content_table.rows}
    ${exp_count}    Evaluate    ${row_count_before_insert}+1
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Should Be Equal    ${row_count_after_insert}    ${exp_count}

Delete A Row From The Content Table
    [Arguments]    ${select_row_to_delete}
    [Documentation]    This keyword is used to Delete a Row From The Content Table
    ${label.content.author.content_library.create.add_row.newrow_no}    Update Dynamic Value    ${label.content.author.content_library.create.add_row.row_no}    ${select_row_to_delete}
    Wait Until Element Is Visible    ${label.content.author.content_library.create.add_row.newrow_no}    ${MEDIUM_WAIT}    ${select_row_to_delete} row is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${row_count_before_delete}    Get Element Count    ${label.content.author.content_library.create.content_table.rows}
    Click Element In VLMS    ${label.content.author.content_library.create.add_row.newrow_no}
    ${label.content.author.content_library.create.add_row.newselected_row_no}    Update Dynamic Value    ${label.content.author.content_library.create.add_row.selected_row_no}    ${select_row_to_delete}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.author.content_library.create.add_row.newselected_row_no}    ${MEDIUM_WAIT}    selected row is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${icon.content.author.content_library.create.table.delete_row}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${row_count_after_delete}    Get Element Count    ${label.content.author.content_library.create.content_table.rows}
    ${exp_count}    Evaluate    ${row_count_before_delete}-1
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Should Be Equal    ${row_count_after_delete}    ${exp_count}
    # Log Actual And Expected Results    Selected row is deleted from the content table    Selected row should be deleted from the content table

Approve Content Library
    [Arguments]    ${content_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Approve Content Library
    Click Button In VLMS    Save and Complete
    Verify Confirmation Popup    Content Library Task has been completed    btnMessageOk
    ${checkbox.content.author.content_library.select_content_libno.newcheckbox}    Update Dynamic Value    ${checkbox.content.author.content_library.select_content_libno.checkbox}    ${CONTENT_LIBRARY_NO}
    Wait Until Element Is Visible    ${checkbox.content.author.content_library.select_content_libno.newcheckbox}    ${MEDIUM_WAIT}    ${CONTENT_LIBRARY_NO} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select Checkbox    ${checkbox.content.author.content_library.select_content_libno.newcheckbox}
    ${CONTENT_LIBRARY_TASKNO}    Get Text    ${label.content.author.content_library.author_content_lib.content_lib_task_no}
    Set Test Variable    ${CONTENT_LIBRARY_TASKNO}
    IF    'Approval' in ${content_data}
        Select Value For Radio Button    WorkflowReq    ${content_data}[Approval]
        IF    '${content_data}[Approval]'=='rbtnWorkflowYes'
            IF    'Workflow' in ${content_data}    Select Value From Dropdown    ddlWorkflow    ${content_data}[Workflow]
            IF    'RouteTaskFor' in ${content_data}    Select Value From Dropdown    ddlWorkflowTransfer    ${content_data}[RouteTaskFor]
        END
    END
    IF    'ApproveComments' in ${content_data}    Enter Comments/Description    txtComments    ${content_data}[ApproveComments]
    IF    'Button1' in ${content_data}    Select Submit/Reset Button    ${content_data}[Button1]
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    ${EXPECTED_MESSAGE}    Set Variable    Content Library Task ${CONTENT_LIBRARY_TASKNO}-Set-01 has been Approved
    RETURN    ${EXPECTED_MESSAGE}

Verify Mapped Content Types In Trace Model
    [Documentation]    This Keyword is used to Verify Mapped Content Types In Trace Model Grid in Trace Matrix Screen
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${img.content.create.trace_model}    ${LONG_WAIT}    Trace Model Image is not visible after waiting for ${LONG_WAIT} seconds
    FOR    ${key}    IN   @{MAPPED_CONTENT_TYPES}
        ${checkbox.create_tracematrix.tracemodel.newselected_checkboxes}    Update Dynamic Value    ${checkbox.create_tracematrix.tracemodel.selected_checkboxes}    ${key}
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${checkbox.create_tracematrix.tracemodel.newselected_checkboxes}    ${MEDIUM_WAIT}    ${key} is not visible after waiting for ${MEDIUM_WAIT} seconds
    END
    # Log Actual And Expected Results    Trace Model grid is displayed with checkboxes selected as in trace model creation    Trace Model grid should be displayed with checkboxes selected as in trace model creation
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Edit Content In The Content Library Table
    [Arguments]    ${content_data}
    [Documentation]    This Keyword is used to Import Testcase, Insert row and add content, Delete a row in the content table in Author Content Library Screen
    Import Testcase In Author Content Library    ${content_data}
    Insert A Row In The Content Table    ${content_data}[InsertRowNo]
    Enter Details In Content Library Table    ${content_data}[RowNo2]    ${content_data}[RowDetails2]
    Delete A Row From The Content Table    ${content_data}[DeleteRowNo]
    Verify Entered Details In The Content Library Grid    ${content_data}[RowNo2]    ${content_data}[RowDetails2]

Select Documents Under Document Mapping Grid
    [Arguments]    ${documents_list}
    [Documentation]    This key word is used to Select Documents Under Document Mapping Grid to create trace matrix
    Wait Until Element Is Visible    ${button.content.save}    ${MEDIUM_WAIT}    Save Draft button is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll Element Into View    ${button.content.save}
    @{doc_list_to_map}    Split String    ${documents_list}    ,
    FOR    ${key}    IN    @{doc_list_to_map}
        ${checkbox.content.create.tracematrix.new.document_mapping}    Update Dynamic Value    ${checkbox.content.create.tracematrix.document_unmapping}    ${key}
        Scroll Till Element Is Visible    ${checkbox.content.create.tracematrix.new.document_mapping}
        Select Checkbox    ${checkbox.content.create.tracematrix.new.document_mapping}
    END

Get List Of Selected Documents Under Requirements And Executable Tabs
    [Documentation]    This keyword is used to Get List Of Selected Documents Under Requirements And Executable Tabs in Trace Matrix Screen
    ${count}    Get Element Count    ${checkbox.content.create.trace_matrix.selected_documents}
    @{selected_docs_list}    Create List
    FOR    ${index}    IN RANGE    1    ${count}+1
        ${value}    Get Text    (${checkbox.content.create.trace_matrix.selected_documents})[${index}]
        Append To List    ${selected_docs_list}    ${value}
    END
    RETURN    ${selected_docs_list}

Verify Selected Documents Displayed Under Spread View Tab
    [Arguments]    ${selected_docs_list}
    [Documentation]    This keyword is used to Verify Selected Documents are displayed Under Spread View Tab in Trace View Screen
    @{tracematrix_docs_list}    Create List
    ${link_count}    Get Element Count    ${link.create_tracematrix.traceview.trace_dependencies.tracematrix_links}
    FOR    ${linkindex}    IN RANGE    1    ${link_count}+1
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${link.create_tracematrix.traceview.trace_dependencies.tracematrix_links})[${linkindex}]    ${MEDIUM_WAIT}    Link-${linkindex} is not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    (${link.create_tracematrix.traceview.trace_dependencies.tracematrix_links})[${linkindex}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Not Visible    ${label.content.author.document.trace_matrix}    ${MEDIUM_WAIT}
        ${count}    Get Element Count    ${label.create_tracematrix.traceview_screen.spread_view.documents}
        FOR    ${index}    IN RANGE    1    ${count}+1
            ${value}    Get Text    (${label.create_tracematrix.traceview_screen.spread_view.documents})[${index}]
            Append To List    ${tracematrix_docs_list}    ${value}
        END
    END
    ${spreadview_docs_list}    Remove Duplicates    ${tracematrix_docs_list}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Lists Should Be Equal    ${spreadview_docs_list}    ${selected_docs_list}    ignore_order=True

Expand Documents Under Spread View Tab And Verify Mapped References
    # robocop: disable=too-long-keyword
    [Arguments]    ${linkname}    ${expand_documents}
    [Documentation]    This keyword is used to Expand Documents Under Spread View Tab And Verify Mapped References in Trace View Screen
    ${link.create_tracematrix.traceview.trace_dependencies.tracematrix.newspecific_link}    Update Dynamic Value    ${link.create_tracematrix.traceview.trace_dependencies.tracematrix.specific_link}    ${linkname}
    Wait Until Element Is Visible    ${link.create_tracematrix.traceview.trace_dependencies.tracematrix.newspecific_link}    ${MEDIUM_WAIT}
    Javascript Click    ${link.create_tracematrix.traceview.trace_dependencies.tracematrix.newspecific_link}
    Wait Until Element Is Not Visible    ${label.content.author.document.trace_matrix}    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    @{doc_list_to_expand}    Split String    ${expand_documents}    ,
    FOR    ${key}    IN    @{doc_list_to_expand}
        ${icon.create_tracematrix.traceview.spreadview_tab.doc.newexpand}    Update Dynamic Value    ${icon.create_tracematrix.traceview.spreadview_tab.doc.expand}    ${key}
        Scroll Till Element Is Visible    ${icon.create_tracematrix.traceview.spreadview_tab.doc.newexpand}
        Wait Until Time    2
        Click Element In VLMS    ${icon.create_tracematrix.traceview.spreadview_tab.doc.newexpand}
        Wait Till Loading Icon Is Invisible    ${label.content.author.document.trace_matrix}
    END
    ${status}    Run Keyword And Return Status     Wait Until Element Is Visible     ${label.create_tracematrix.traceview_screen.spread_view.ref_no}    ${SHORT_WAIT}
    IF    '${status}'=='False'    Run Keyword And Continue On Failure    Fail And Take Screenshot    Mapped Reference No's Not Found
    IF    '${status}'=='True'
        ${TRACEVIEW_Y_AXIS_VALUES}    Create Dictionary
        ${mapped_count}    Get Element Count    ${label.create_tracematrix.traceview_screen.spread_view.ref_no}
        @{ref_no_list}    Create List
        FOR    ${index}    IN RANGE    1    ${mapped_count}+1
            ${ref_no}    Get Text    (${label.create_tracematrix.traceview_screen.spread_view.ref_no})[${index}]
            IF    '${ref_no}'!='NA'
                ${text}    Get Text    (${label.create_tracematrix.traceview_screen.spread_view.y_axis_text})[${index}]
                ${number}    Get Text    (${label.create_tracematrix.traceview_screen.spread_view.y_axis_no})[${index}]
                ${value}    Set Variable    ${number}-${text}
                ${multiple_ref_status}    Run Keyword And Return Status    Should Contain    ${ref_no}    ,
                IF    '${multiple_ref_status}'=='True'
                    @{multi_ref_list}    Split String    ${ref_no}    ,
                    FOR    ${key}    IN   @{multi_ref_list}
                        ${key}    Strip String    ${key}
                        Append To List    ${ref_no_list}    ${key}
                        Set To Dictionary    ${TRACEVIEW_Y_AXIS_VALUES}    ${key}^R${index}    ${value}
                    END
                ELSE
                    Append To List    ${ref_no_list}    ${ref_no}
                    Set To Dictionary    ${TRACEVIEW_Y_AXIS_VALUES}    ${ref_no}^R${index}    ${value}
                END
            END
        END
        Log    ${TRACEVIEW_Y_AXIS_VALUES}
        Set Suite Variable    ${TRACEVIEW_Y_AXIS_VALUES}
        @{mapped_req_list}    Remove Duplicates    ${ref_no_list}
        ${TRACEVIEW_X_AXIS_VALUES}    Create Dictionary
        FOR    ${key}    IN   @{mapped_req_list}
            ${label.create_tracematrix.traceview_screen.spread_view.newx_axis_values}    Update Dynamic Value    ${label.create_tracematrix.traceview_screen.spread_view.x_axis_values}    ${key}
            ${value}    Get Value    ${label.create_tracematrix.traceview_screen.spread_view.newx_axis_values}
            Set To Dictionary    ${TRACEVIEW_X_AXIS_VALUES}    ${key}    ${value}
        END
        Log    ${TRACEVIEW_X_AXIS_VALUES}
        Set Suite Variable    ${TRACEVIEW_X_AXIS_VALUES}
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Select Trace View Tab And Verify Mapped Requirements
    [Documentation]    This keyword is used to Select Trace View Tab And Verify Mapped Requirements in Trace View Screen
    Wait Until Element Is Visible    ${label.create_tracematrix.traceview_screen.traceview_tab}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.create_tracematrix.traceview_screen.traceview_tab}
    Wait Until Element Is Visible    ${img.content.create.trace_model}    ${MEDIUM_WAIT}    Trace Model Image is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${traceview_y_axis_indexes}    Create Dictionary
    ${count}    Get Element Count    ${label.create_tracematrix.traceview_screen.trace_view.y_axis_elements}
    FOR    ${key}    IN   @{TRACEVIEW_Y_AXIS_VALUES}
        FOR    ${index}    IN RANGE    1    ${count}+1
            ${value}    Get From Dictionary    ${TRACEVIEW_Y_AXIS_VALUES}    ${key}
            ${expected}    Remove String    ${value}    ${SPACE}
            ${actual}    Get Element Attribute    (${label.create_tracematrix.traceview_screen.trace_view.y_axis_elements})[${index}]    onmouseover
            IF    "${actual}"!="None"
                ${actual1}    Remove String    ${actual}    ${SPACE}
                ${status}    Run Keyword And Return Status    Should Contain    ${actual1}    ${expected}    ignore_case=True
                IF    '${status}'=='True'
                    Set To Dictionary    ${traceview_y_axis_indexes}    ${key}    ${index}
                    BREAK
                END
            END
            ${index}    Evaluate    ${index}+1
        END
    END
    Log    ${traceview_y_axis_indexes}
    FOR    ${key}    IN   @{TRACEVIEW_Y_AXIS_VALUES}
        ${value1}    Get From Dictionary    ${traceview_y_axis_indexes}    ${key}
        ${value1}    Evaluate    ${value1}-1
        ${index}    Convert To String    ${value1}
        @{list}    Split String    ${key}    ^
        ${key1}    Set Variable    ${list}[0]
        ${id}    Get From Dictionary    ${TRACEVIEW_X_AXIS_VALUES}    ${key1}
        ${checkbox.create_tracematrix.create.trace_matrix.traceview_newmappedcheckboxes}    Update Dynamic Values    ${checkbox.create_tracematrix.create.trace_matrix.traceview_mappedcheckboxes}    ${id}    ${index}
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${checkbox.create_tracematrix.create.trace_matrix.traceview_newmappedcheckboxes}    ${SHORT_WAIT}    Mapped Checkbox is not visible after waiting ${SHORT_WAIT} seconds
        Run Keyword And Continue On Failure    Scroll Element Into View    ${checkbox.create_tracematrix.create.trace_matrix.traceview_newmappedcheckboxes}
        Wait Until Time    1
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END
    # Log Actual And Expected Results    Mapped requirements selected for respective Documents are checked    Mapped requirements selected for respective Documents should be checked

Navigate To Trace Matrix Page
    [Arguments]    ${trace_matrix_id}
    [Documentation]    This Keyword is used to Navigate To Trace Matrix Page using Trace matrix ID
    Navigate To Module Tab    Content    Create    Trace Matrix    Select Trace Matrix to Develop
    Search And Select The Value From The Section    ${trace_matrix_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    120

 Review Trace Matrix
    [Arguments]    ${tracematrix_data}    ${user_name}    ${password}
    [Documentation]    It is used to Review
    Login To VLMS Application   ${BASE_URL}    ${REVIEWER}    ${REVIEWER_PASSWORD}
    IF    '${tracematrix_data}[Review_TraceMatrix]'== 'Review'
        Navigate To Review Trace Matrix Page    ${TRACEMATRIX_NO}
        Scroll To Element    ${button.content.review.trace.matrix} 
        Wait Until Element Is Visible    ${button.content.review.trace.matrix}    ${MEDIUM_WAIT}    Review Accept button is visible after ${MEDIUM_WAIT} in seconds
        Click Button In VLMS    Accept
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    Review Trace Matrix has been accepted    btnMessageOk
        Scroll To Element    ${textbox.comments.universal}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
        Click Element In VLMS    ${Validation.plan.Review.completed}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
        Click Element In VLMS    ${button.universal.submit}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${REVIEW_COMPLETED_MESSAGE}    Set Variable    Trace Matrix ${TRACEMATRIX_NO} has been reviewed
        Set Test Variable    ${REVIEW_COMPLETED_MESSAGE}
        Submit Electronic Sign And Confirmation Message Verification    ${user_name}    ${password}    ${REVIEW_COMPLETED_MESSAGE}  
    END
    Logout From VLMS Application
    

Route To Approve And Approve The Trace Matrix
    [Arguments]    ${tracematrix_data}    ${user_name}    ${password}
    [Documentation]    It is used to Review
     IF    '${tracematrix_data}[Approve_TraceMatrix]'== 'Approval'
        Login To VLMS Application   ${BASE_URL}    ${USER}    ${USER_PASSWORD}
        Navigate To Trace Matrix Page    ${TRACEMATRIX_NO}
        Scroll To Element    ${button.universal.submit}
        Select Value From Dropdown    ddlRouteTo    ${tracematrix_data}[Approve_TraceMatrix]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.content.trace.matrix}    ${MEDIUM_WAIT}    Trace Matrix button is not visible after ${MEDIUM_WAIT} in seconds
        Click Element In VLMS    ${button.content.trace.matrix} 
        Unselect Frame
        Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
        Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
        Select Frame    ${iframe.framecontent}
        Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
        Scroll To Element    ${button.universal.submit}
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${Routed_To_Approve_MESSAGE}    Set Variable       ${TRACE_MATRIX_TITLE} Trace Matrix ${TRACEMATRIX_NO} has been routed for approval
        Set Test Variable    ${Routed_To_Approve_MESSAGE}
        Submit Electronic Sign And Confirmation Message Verification    ${user_name}    ${password}    ${Routed_To_Approve_MESSAGE}
        Logout From VLMS Application
        Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD} 
        Navigate To Approve Trace Matrix Page    ${TRACEMATRIX_NO}
        Scroll To Element    ${button.content.review.trace.matrix} 
        Wait Until Element Is Visible    ${button.content.review.trace.matrix}    ${MEDIUM_WAIT}    Review Accept button is visible after ${MEDIUM_WAIT} in seconds
        Click Button In VLMS    Accept
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    Approve Trace Matrix has been accepted    btnMessageOk
        Scroll To Element    ${textbox.comments.universal}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value For Radio Button    rbtnApproveYes    ${tracematrix_data}[Approval_Yes]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
        Click Element In VLMS    ${button.universal.submit}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${APPROVE_COMPLETED_MESSAGE}    Set Variable    Trace Matrix ${TRACEMATRIX_NO} has been reviewed
        Set Test Variable    ${APPROVE_COMPLETED_MESSAGE}
        Submit Electronic Sign And Confirmation Message Verification    ${user_name}    ${password}    ${APPROVE_COMPLETED_MESSAGE}
        Logout From VLMS Application   
    END        

Review And Approve Trace Matrix
    [Arguments]    ${tracematrix_data}    ${user_name}    ${password}
    [Documentation]    It is used to Review And Approve Trace Matrix
    Review Trace Matrix    ${tracematrix_data}    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Route To Approve And Approve The Trace Matrix    ${tracematrix_data}     ${APPROVER}    ${APPROVER_PASSWORD}
    Login To VLMS Application   ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    
Navigate To Review Trace Matrix Page
    [Arguments]    ${trace_matrix_id}
    [Documentation]    This Keyword is used to Navigate To Trace Matrix Page using Trace matrix ID
    Navigate To Module Tab    Content    Review    Trace    Select Trace to Review
    Search And Select The Value From The Section    ${trace_matrix_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}


Navigate To Edit Trace Matrix Page
    [Arguments]    ${trace_matrix_id}
    [Documentation]    This Keyword is used to Navigate To Trace Matrix Page using Trace matrix ID
    Navigate To Module Tab    Content    Edit    Trace    Select Trace to Edit
    Search And Select The Value From The Section    ${TRACEMATRIX_REVISION_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}    

Navigate To Approve Trace Matrix Page
    [Arguments]    ${trace_matrix_id}
    [Documentation]    This Keyword is used to Navigate To Trace Matrix Page using Trace matrix ID
    Navigate To Module Tab    Content    Approve    Trace    Select Trace to Approval
    Search And Select The Value From The Section    ${trace_matrix_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT} 

Verification of Maintain Trace screen
    [Arguments]     ${tracematrix_data}    ${locator}    ${trace_matrix_id}
    [Documentation]    This Keyword is used to Navigate To Trace Matrix Page using Trace matrix ID
    Navigate To Module Tab    Content    Maintain    Trace    Maintain Trace
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Expand Tree View In Maintain Trace    treMenu     ${tracematrix_data}[Treeview_Trace]    ${tracematrix_data}[SelectEntity]
    ${icon.inventory.tree_view.trace.matrix}    Update Dynamic Values    ${label.content.maintain.trace.matrix.verification}    ${locator}    ${trace_matrix_id}
    Wait Until Element Is Visible     ${icon.inventory.tree_view.trace.matrix}    ${MEDIUM_WAIT}
    wait until time    2
    Scroll Element Into View    ${icon.inventory.tree_view.trace.matrix}
    Wait Until Time    1  
    Wait Until Element Is Visible     ${icon.inventory.tree_view.trace.matrix}    ${LONG_WAIT}    ${trace_matrix_id} plus is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS     ${icon.inventory.tree_view.trace.matrix}
    IF    '${status}'=='False'    Javascript Click     ${icon.inventory.tree_view.trace.matrix}
    ${TRACE_AUTOREVISED_NO}    Set Variable    ${TRACEMATRIX_NO}
    Set Suite Variable    ${TRACE_AUTOREVISED_NO}

Trace Model Creation
    [Arguments]    ${trace_data}          
    [Documentation]    This keyword is used to crate a trace model
    Navigate To Create Trace Model Page
    ${EXPECTED_MESSAGE}    Enter Trace Model Title And Select Content Types    ${trace_data}
    Create Trace Model    ${trace_data}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${trace_data}[ButtonOption]

Trace Model Bind And Approve
    [Arguments]    ${trace_data}    ${approve_tracedata}          
    [Documentation]    This keyword is used to bind and approve trace model
    Navigate To Create Bind Task Page
    ${EXPECTED_MESSAGE}    Create Bind Task    ${trace_data}    ${TRACE_MODEL_NO}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${trace_data}[ButtonOption]
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Select And Accept The Bind Task To Approve    ${BIND_TASK_NO}    ${approve_tracedata}[Message]
    Verify Approve Bind Task Screen Is Displayed
    ${EXPECTED_MESSAGE}    Approve Bind Task    ${approve_tracedata}    ${BIND_TASK_NO}    ${APPROVER}    ${APPROVER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${approve_tracedata}[ButtonOption]
    Logout From VLMS Application

Save And Create Trace Matrix
    [Arguments]    ${savetrace_data}    ${create_tracedata}          
    [Documentation]    This keyword is used to save and create trace matrix  
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Create Trace Matrix Page
    Save Trace Matrix    ${savetrace_data}    ${TRACE_MODEL_NO}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${savetrace_data}[ButtonOption]
    Verify Trace Matrix Screen Is Displayed
    Navigate To Trace Matrix Page    ${TRACEMATRIX_NO}
    Select Trace Matrix And Verify Spread View Tab    ${create_tracedata}
    ${EXPECTED_SUCCESSMESSAGE}    Create Trace Matrix    ${create_tracedata}    ${USER}    ${USER_PASSWORD}
    Verify Confirmation Popup    ${EXPECTED_SUCCESSMESSAGE}    ${create_tracedata}[ButtonOption]

Navigate To Select Trace Model To Devolop Page
    [Documentation]    This Keyword is used to Navigate To Create Trace Model Page
    Navigate To Module Tab    Content    Create    Trace Model    Select Trace Model to Develop 
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Edit Trace Model Page
    [Documentation]    This Keyword is used to Navigate To edit Trace Model Page
    Navigate To Module Tab    Content    Edit    Trace    Select Trace to Edit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}      

Terminate The Save Trace Model
    [Documentation]    This keyword is used to terminate the trace
    Navigate To Select Trace Model To Devolop Page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Search    ${TRACE_MODEL_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${icon.content.section.search_icon}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${New.label.content.saved.trace.model.selection}    Update Dynamic Value    ${label.content.saved.trace.model.selection}    ${TRACE_MODEL_NO}
    Wait Until Element Is Visible    ${New.label.content.saved.trace.model.selection}      ${MEDIUM_WAIT}
    Click Element In VLMS    ${New.label.content.saved.trace.model.selection}
    Wait Until Element Is Visible    ${icon.content.terminate.saved.deliverable}     ${MEDIUM_WAIT}
    Click Element In VLMS    ${icon.content.terminate.saved.deliverable}
    Wait Until Element Is Visible     ${textbox.content.terminate.saved.trace.model.comments}    ${MEDIUM_WAIT}
    Input Text    ${textbox.content.terminate.saved.trace.model.comments}      Terminate Trace model
    Wait Until Element Is Visible    ${button.content.saved.trace.model.termination}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.content.saved.trace.model.termination}
    Verify Confirmation Popup    Selected Trace Model(s) has been terminated successfully    btnMessageOk

Terminate The WIP Trace Model
    [Documentation]    This keyword is used to terminate the trace 
    [Arguments]    ${trace_data}
    Navigate To Edit Trace Model Page
    Search And Select The Value From The Section    ${TRACE_MODEL_NO}
    IF    'Trace_Terminate' in ${trace_data}    Select Value For Radio Button    rbtnTerminate    ${trace_data}[Trace_Terminate]
    Wait Until Progressbar With IFrame    ${LONG_WAIT} 
    Scroll To Element    ${button.universal.submit}
    Enter Text In Mandatory Fields    Comments    ${trace_data}[Terminate_Comments]
    Click Button In VLMS    Submit
    Verify Confirmation Popup    ${TRACE_MODEL_NO} Trace Model has been terminated    btnMessageOk



  


