*** Settings ***
Documentation     This report resource file has all the report menu keywords
Resource          ../../Config/super.resource


*** Keywords ***
# robocop: disable=unnecessary-string-conversion
Select Status From Data Source
    [Arguments]    ${data_source}
    [Documentation]    This keyword is used to select the required status from data source in ad hoc report
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${checkbox.report.create.ad_hoc_report.status.all}    ${MEDIUM_WAIT}    All checkbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${check_box_status}    Run Keyword And Return Status    Checkbox Should Be Selected    ${checkbox.report.create.ad_hoc_report.status.all}
    IF    '${check_box_status}'=='True'
        Click Element In VLMS    ${checkbox.report.create.ad_hoc_report.status.all}
        ${splitted_data_source}    Split String    ${data_source}    ,
        ${data_source_count}    Get Length    ${splitted_data_source}
        FOR    ${key}    IN RANGE    0    ${data_source_count}
            ${checkbox.report.create.ad_hoc_report.newstatus}    Update Dynamic Value    ${checkbox.report.create.ad_hoc_report.status}    ${splitted_data_source}[${key}]
            Select Checkbox    ${checkbox.report.create.ad_hoc_report.newstatus}
        END
    END

Enter Adhoc Reports Details
    [Arguments]    ${report_data}
    [Documentation]    This keyword is used to enter report details
    IF    'ReportTitle' in ${report_data}    Input Text    ${textbox.report.create.ad_hoc_report.title}    ${report_data}[ReportTitle]
    ${REPORT_TITLE}    Set Variable    ${report_data}[ReportTitle]
    Set Test Variable    ${REPORT_TITLE}
    IF    'AccessMode' in ${report_data}    Select Value For Radio Button    radio		${report_data}[AccessMode]
    IF    'ReportType' in ${report_data}    Select Value From Dropdown    ddlReportType		${report_data}[ReportType]
    IF    'DataSourceStatus' in ${report_data}    Select Status From Data Source    ${report_data}[DataSourceStatus]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${label.report.create.ad_hoc_report.filters}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Department' in ${report_data}    Swipe Values Between Groups With Partial Value    ${report_data}[Department]    UltraWebTab1_TabPanel2_lstDeptLeft    UltraWebTab1_TabPanel2_lstDeptRight
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectDecisionTree' in ${report_data}    Swipe Values Between Groups With Partial Value    ${report_data}[SelectDecisionTree]    UltraWebTab1_TabPanel2_lstDecTreeLeft    UltraWebTab1_TabPanel2_lstDecTreeRight
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectBuilding' in ${report_data}    Swipe Values Between Groups With Partial Value    ${report_data}[SelectBuilding]    UltraWebTab1_TabPanel2_lstBuildingLeft    UltraWebTab1_TabPanel2_lstBuildingRight
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectDocumentTrigger' in ${report_data}    Swipe Values Between Groups With Partial Value    ${report_data}[SelectDocumentTrigger]    UltraWebTab1_TabPanel2_lstDevelopmentTriggerLeft    UltraWebTab1_TabPanel2_lstDevelopmentTriggerRight
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectTemplateType' in ${report_data}    Swipe Values Between Groups With Partial Value    ${report_data}[SelectTemplateType]    UltraWebTab1_TabPanel2_lstDocumentTypeLeft    UltraWebTab1_TabPanel2_lstDocumentTypeRight
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectContentType' in ${report_data}    Swipe Values Between Groups With Partial Value    ${report_data}[SelectContentType]    UltraWebTab1_TabPanel2_lstValidationTypeLeft    UltraWebTab1_TabPanel2_lstValidationTypeRight
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectWorkflow' in ${report_data}    Swipe Values Between Groups With Partial Value    ${report_data}[SelectWorkflow]    UltraWebTab1_TabPanel2_lstWorkflowLeft    UltraWebTab1_TabPanel2_lstWorkflowRight
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectTemplate' in ${report_data}    Swipe Values Between Groups With Partial Value    ${report_data}[SelectTemplate]    UltraWebTab1_TabPanel2_lstTemplateLeft    UltraWebTab1_TabPanel2_lstTemplateRight
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectAuthoredBy' in ${report_data}    Swipe Values Between Groups With Partial Value    ${report_data}[SelectAuthoredBy]    UltraWebTab1_TabPanel2_lstDevelopedByLeft    UltraWebTab1_TabPanel2_lstDevelopedByRight
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectDocumentSource' in ${report_data}    Swipe Values Between Groups With Partial Value    ${report_data}[SelectDocumentSource]    UltraWebTab1_TabPanel2_lstDocumentSourceLeft    UltraWebTab1_TabPanel2_lstDocumentSourceRight
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectExecutionMode' in ${report_data}    Swipe Values Between Groups With Partial Value    ${report_data}[SelectExecutionMode]    UltraWebTab1_TabPanel2_lstExecutionModeLeft    UltraWebTab1_TabPanel2_lstExecutionModeRight
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectExecutionTrigger' in ${report_data}    Swipe Values Between Groups With Partial Value    ${report_data}[SelectExecutionTrigger]    UltraWebTab1_TabPanel2_lstExecutionTriggerLeft    UltraWebTab1_TabPanel2_lstExecutionTriggerRight
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectRetiredStatus' in ${report_data}    Swipe Values Between Groups With Partial Value    ${report_data}[SelectRetiredStatus]    UltraWebTab1_TabPanel2_lstRetiredStatusLeft    UltraWebTab1_TabPanel2_lstRetiredStatusRight
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DataGroup' in ${report_data}    Select Value For Radio Button    radio    ${report_data}[DataGroup]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Fields' in ${report_data}
        Navigate To Page Title Tab    Fields
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF   'FieldsToCheck' in ${report_data}
            ${count}    Get Element Count    ${label.report.adhocreport.contentmanager.selectedfields}
            @{form_fields}    Create List
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            FOR    ${key}    IN RANGE    1    ${count}+1
                ${form_field}    Get Text    (${label.report.adhocreport.contentmanager.selectedfields})[${key}]
                Append To List    ${form_fields}    ${form_field}
            END
            @{fieldstoselect}    Split String    ${report_data}[FieldsToCheck]    ,
            FOR    ${element}    IN    @{fieldstoselect}
                ${checkbox.report.adhocreport.newfields}    Update Dynamic Value    ${checkbox.report.adhocreport.fields}    ${element}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Select Checkbox    ${checkbox.report.adhocreport.newfields}
            END
            @{FIELDSSELECTED}    Combine Lists    ${fieldstoselect}    ${form_fields}
            Set Suite Variable    @{FIELDSSELECTED}
        END
    END
    Navigate To Page Title Tab    Preview
    Wait Until Element Is Visible    ${label.report.create.ad_hoc_report.preview.excel}    ${MEDIUM_WAIT}    Excel img is not visible after waiting for ${MEDIUM_WAIT} seconds

Get Tool Tip Text From Bar Chart
    [Arguments]    ${status_fill}
    [Documentation]    This keyword is used to get the tool tip text from bar chart
    ${img.report.create.ad_hoc_report.preview.summary_view.newstatus}    Update Dynamic Value    ${img.report.create.ad_hoc_report.preview_bar_chart}    ${status_fill}
    Wait Until Element Is Visible    ${img.report.create.ad_hoc_report.preview.summary_view.newstatus}    ${LONG_WAIT}    Approved status bar is not visible after waiting for ${LONG_WAIT} seconds
    wait until time    2
    Mouse Over    ${img.report.create.ad_hoc_report.preview.summary_view.newstatus}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${tool_tip_text}    Get Text    ${label.report.create.ad_hoc_report.preview.tool_tip.text}
    Log    ${tool_tip_text}

Verify Preview Of Ad Hoc Report
    [Arguments]    ${report_data}
    [Documentation]    This keyword is used to Verify fields under preview tab
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Get Tool Tip Text From Bar Chart    ${report_data}[Status]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.report.create.ad_hoc_report.preview.details_view}
    Wait Until Element Is Visible    ${label.report.create.ad_hoc_report.preview.excel}
    Wait Until Element Is Visible    ${label.report.create.ad_hoc_report.preview.summary_view}
    Wait Until Element Is Visible    ${label.report.create.ad_hoc_report.preview.print}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${SUMMARY_VIEW_DETAILS}    Get Summary View Details From Ad Hoc Report
    Set Suite Variable    ${SUMMARY_VIEW_DETAILS}
    ${PROJECT_IDS}    Get Project IDs From Ad Hoc Report    APPROVED
    Set Suite Variable    ${PROJECT_IDS}

Get Summary View Details From Ad Hoc Report
    [Documentation]    This keyword is used to get all summary view detals of report from Application
    ${summary_keys}    Create List
    FOR    ${key}    IN RANGE    1    7
        ${summary_key}    Get Text    (${label.report.create.ad_hoc_report.preview.details})[${key}]
        Append To List    ${summary_keys}    ${summary_key}
    END
    ${summary_values}    Create List
    FOR    ${key}    IN RANGE    7    13
        ${summary_value}    Get Text    (${label.report.create.ad_hoc_report.preview.details})[${key}]
        Append To List    ${summary_values}    ${summary_value}
    END
    ${summary_view_details}    Create Dictionary From Two Lists    ${summary_keys}    ${summary_values}
    RETURN    ${summary_view_details}

Get Project IDs From Ad Hoc Report
    [Arguments]    ${report_status}
    [Documentation]    This keyword is used to get all approved project ids of reports from application
    ${summary_view_details}    Get Summary View Details From Ad Hoc Report
    ${approved_count}    Get From Dictionary    ${summary_view_details}    ${report_status}
    ${approved_count}    Convert To Integer    ${approved_count}
    ${project_ids_count}    Evaluate    26+${approved_count}
    ${project_ids}    Create List
    FOR    ${key}    IN RANGE    26    ${project_ids_count}
        ${project_id}    Get Text    (${label.report.create.ad_hoc_report.preview.details})[${key}]
        Append To List    ${project_ids}    ${project_id}
    END
    RETURN    ${project_ids}

Download Excel Report
    [Documentation]    This keyword is used to download the report xls file and change into xlsx file
    Click Element In VLMS    ${label.report.create.ad_hoc_report.preview.excel}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Get Downloads Folder Path
    Wait Until Time    2
    Convert Xls 2 Xlsx    ${DOWNLOADS_FOLDER}\\Report.xls    ${UPDATED_EXCEL_PATH}

Verify Summary Details From Excel Report
    [Arguments]    ${report_summary_view_details}
    [Documentation]    This keyword is used to Verify the summary report details from application with downloaded excel file
    ${excel_summary_view_details}    Get Summary View Details From Excel    ${UPDATED_EXCEL_PATH}
    ${excel_summary_details_count}    Get Length    ${excel_summary_view_details}
    FOR    ${key}    IN RANGE    0    ${excel_summary_details_count}
        ${excel_keys}    Get Dictionary Keys    ${excel_summary_view_details}
        ${report_keys}    Get Dictionary Keys    ${report_summary_view_details}
        Verify String Should Contain    ${report_keys}[${key}]    ${excel_keys}[${key}]
        ${excel_summary_values}    Get From Dictionary    ${excel_summary_view_details}    ${excel_keys}[${key}]
        ${excel_summary_values}    Convert To String    ${excel_summary_values}
        ${report_summary_values}    Get From Dictionary    ${report_summary_view_details}    ${report_keys}[${key}]
        ${excel_summary_values}    Convert To String    ${excel_summary_values}
        Verify String Should Contain    ${report_summary_values}    ${excel_summary_values}
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Verify Project IDs From Excel Report
    [Arguments]    ${report_project_ids}
    [Documentation]    This keyword is used to Verify report project ids from aplication and from downloaded excel file
    ${report_project_id_count}    Get Length    ${report_project_ids}
    ${report_project_id_count}    Convert To Integer    ${report_project_id_count}
    ${excel_project_ids}    Get Project Ids From Excel    ${UPDATED_EXCEL_PATH}    ${report_project_id_count}
    ${excel_project_ids_count}    Get Length    ${excel_project_ids}
    FOR    ${key}    IN RANGE    0    ${excel_project_ids_count}
        Verify String Should Contain    ${report_project_ids}[${key}]    ${excel_project_ids}[${key}]
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Verify Excel Report
    [Documentation]    This keyword is used to Verify summary and project ids from applcation report details and from downloaded excel file
    Verify Summary Details From Excel Report    ${SUMMARY_VIEW_DETAILS}
    Verify Project IDs From Excel Report    ${PROJECT_IDS}
    Remove File    ${DOWNLOADS_FOLDER}\\Report.xls
    Remove File    ${UPDATED_EXCEL_PATH}

Print Preview
    [Arguments]    ${report_data}
    [Documentation]    This keyword is used to print the preview
    Click Element In VLMS    ${label.report.create.ad_hoc_report.preview.print}
    Verify Success Message    ${report_data}[PrintMessage]    val1_btnErrorAlertPopok
    # Verify Confirmation Popup    ${report_data}[PrintMessage]    val1_btnErrorAlertPopok
    ${EXPECTED_SUCCESS_MSG}    Set Variable    Report Title ${report_data}[ReportTitle] has been created
    Set Test Variable    ${EXPECTED_SUCCESS_MSG}

Submit Electronic Sign And Verify Notification Message
    [Arguments]    ${login_user}    ${login_password}    ${excepted_msg}    ${reason}=None
    [Documentation]    This keyword is used to submit Electronic Popup and Verify notification message
    IF    '${reason}'!='None'
        Handle Electronic Sign    ${login_user}    ${login_password}    Submit    ${reason}
        Wait Until Time    2
    ELSE
        Handle Electronic Sign    ${login_user}    ${login_password}    Submit
        Wait Until Time    2
    END
    Wait Until Time    2
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Do you want to proceed?    ${MEDIUM_WAIT}
    IF    '${status}'=='True'
        ${button_status}    Run Keyword And Return Status    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnDevelopmentAlertOk
        IF    '${button_status}'=='False'    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnAuthoringOk
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.notification_popup.message}    ${LONG_WAIT}    Message is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_msg}    Get Text    ${label.notification_popup.message}
    Verify String Should Be Equal    ${actual_msg}    ${excepted_msg}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    # Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.success_alert.ok}    ${MEDIUM_WAIT}    Ok button is not visible after waiting for ${MEDIUM_WAIT} seconds
    Javascript Click    ${button.success_alert.ok}
    Wait Until Time    2
    # Wait Until Progressbar With IFrame    ${LONG_WAIT}

Get PDF Text
    [Documentation]    This keyword is used to read text from PDF
    ${expected_pdf_details}    Convert Pdf To Txt    ${DOWNLOADS_FOLDER}\\Report.pdf
    RETURN    ${expected_pdf_details}

Search For PDF Report
    [Arguments]    ${report_name}
    [Documentation]    This keyword is used to search for pdf report
    Unselect Frame
    Click Top Menu Icons    Refresh
    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.framecontent}
    Wait Until Element Is Visible    ${textbox.home.search}    ${MEDIUM_WAIT}
    Javascript Click    ${textbox.home.search}
    Javascript Input Text    ${textbox.home.search}    ${report_name}
    ${label.home.newdocument}    Update Dynamic Value    ${label.home.document}    ${report_name}
    Wait Until Element Is Visible    ${label.home.newdocument}    ${MEDIUM_WAIT}
    Click Using Javascript    ${label.home.newdocument}

Download PDF Report
    [Arguments]    ${report_name}    ${pdf_name}=None
    [Documentation]    This keyword is used to download PDF report
    Click Top Menu Icons    Home
    Navigate To Dashboard Title Tabs    Task List    My Task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.home.search}    ${MEDIUM_WAIT}    Search textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Keyword Succeeds    ${PDF_LOADING_TIME}     10    Search For PDF Report    ${report_name}
    # Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Get Downloads Folder Path
    IF    '${pdf_name}'=='None'
        ${pdf_name}    Set Variable    ${report_name}.pdf
    END
    Wait Until Keyword Succeeds    25s    1s    File Should Exist    ${DOWNLOADS_FOLDER}\\${pdf_name}
    ${EXPECTED_PDF_DETAILS}    Get Pdf Content    ${DOWNLOADS_FOLDER}\\${pdf_name}
    Set Suite Variable    ${EXPECTED_PDF_DETAILS}
    Unselect Frame

Verify PDF Report
    [Arguments]    ${report_data}    ${report_summary_view_details}    ${report_project_ids}
    [Documentation]    This keyword is used to validtae the summary report details from application with downloaded pdf report
    Open File And Take Screenshot    ${DOWNLOADS_FOLDER}\\Report.pdf    ${EXECDIR}\\DownloadedFiles\\${report_data}[FileName]
    ${report_summary_details_count}    Get Length    ${report_summary_view_details}
    FOR    ${report_key}    IN RANGE    0    ${report_summary_details_count}
        ${keys}    Get Dictionary Keys    ${report_summary_view_details}
        Verify String Should Contain    ${EXPECTED_PDF_DETAILS}    ${keys}[${report_key}]
        ${summary_values}    Get From Dictionary    ${report_summary_view_details}    ${keys}[${report_key}]
        Verify String Should Contain    ${EXPECTED_PDF_DETAILS}    ${summary_values}
    END
    ${report_project_ids_count}    Get Length    ${report_project_ids}
    FOR    ${key}    IN RANGE    0    ${report_project_ids_count}
        Verify String Should Contain    ${EXPECTED_PDF_DETAILS}    ${project_ids}[${key}]
    END
    Remove File    ${DOWNLOADS_FOLDER}\\Report.pdf

Expand Treeview In Audit Trail Report
    [Arguments]    ${tree_menu}    ${tree_sub_menu}
    [Documentation]    This keyword is used to expand treeview in the audit trail report page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.report.view.audit_trail_report.newtree_menu}    Update Dynamic Value    ${label.report.view.audit_trail_report.tree_menu}    ${tree_menu}
    Wait Until Element Is Visible    ${label.report.view.audit_trail_report.newtree_menu}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.report.view.audit_trail_report.newtree_menu}
    ${label.report.view.audit_trail_report.newtree_sub_menu}    Update Dynamic Value    ${label.report.view.audit_trail_report.tree_sub_menu}    ${tree_sub_menu}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.report.view.audit_trail_report.newtree_sub_menu}    ${MEDIUM_WAIT}    ${tree_sub_menu} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.report.view.audit_trail_report.newtree_sub_menu}
    ${label.newsection}    Update Dynamic Value    ${label.section}    ${tree_sub_menu}
    Wait Until Element Is Visible    ${label.newsection}    ${MEDIUM_WAIT}    ${tree_sub_menu} section is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Search For Title In Audit Trail Report
    [Arguments]    ${title}
    [Documentation]    This keyword is used to search for title in audit trail report
    Input Text    ${textbox.report.view.audit_trail_report.search}    ${title}
    Click Element In VLMS    ${button.report.view.audit_trail_report.search}
    ${label.report.view.audit_trail_report.newtitle_view}    Update Dynamic Value    ${label.report.view.audit_trail_report.project_title}    ${title}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.report.view.audit_trail_report.newtitle_view}    ${MEDIUM_WAIT}    ${title} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Clear Element Text    ${textbox.report.view.audit_trail_report.search}

Get Title Status
    [Arguments]    ${title}
    [Documentation]    This keyword is used to get status of given report title
    ${label.report.view.audit_trail_report.title.newstatus}    Update Dynamic Value    ${label.report.view.audit_trail_report.title.status}    ${title}
    ${actual_title_status}    Get Text    ${label.report.view.audit_trail_report.title.newstatus}
    RETURN    ${actual_title_status}

Verify Project ID Status Using Searchbar
    [Arguments]    ${report_data}    ${project_ids}
    [Documentation]    This keyword is used to Verify all project status using search bar
    ${project_ids_count}    Get Length    ${project_ids}
    FOR    ${key}    IN RANGE    0    ${project_ids_count}
        Search For Title In Audit Trail Report    ${project_ids}[${key}]
        ${actual_title_status}    Get Title Status    ${project_ids}[${key}]
        Verify String Should Be Equal    ${report_data}[ProjectStatus]    ${actual_title_status}
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Verify Project ID Status
    [Arguments]    ${report_data}    ${PROJECT_ID}
    Click Element In VLMS    ${textbox.report.project.screen.search.area}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Input Text    ${textbox.report.project.screen.search.area}    ${PROJECT_ID}
    Click Element In VLMS    ${textbox.report.project.sreach.button.click}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.project.audit.trail.report.status}    ${MEDIUM_WAIT}    Message is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_msg}    Get Text    ${label.project.audit.trail.report.status}
    Verify String Should Contain    ${report_data}[ProjectStatus]    Active
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Navigate To Audit Trail Report Page
    [Documentation]    This keyword will navigate to Audit Trail Report Page
    Navigate To Module Tab    Report    View    Audit Trail Report    Audit Trail Report    True

Verify Audit Trail Status
    [Arguments]    ${report_data}    ${searchText}
    Click Element In VLMS    ${textbox.report.project.screen.search.area}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Input Text    ${textbox.report.project.screen.search.area}    ${searchText}
    Click Element In VLMS    ${textbox.report.project.sreach.button.click}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.project.audit.trail.report.status}    ${MEDIUM_WAIT}    Message is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_status}    Get Text    ${label.project.audit.trail.report.status}
    Verify String Should Contain    ${report_data}[AuditTrailStatus]    ${actual_status}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Navigate To Audit Trail Report Page For Content Library
    [Documentation]    This keyword will navigate to Audit Trail Report Page
    Navigate To Module Tab    Report    View    Audit Trail Report    Audit Trail Report    True
    Expand Treeview In Audit Trail Report    Expand Content Manager    Content Library

Navigate To Audit Trail Report Page For Entity Type
    [Documentation]    This keyword will navigate to Audit Trail Report Page
    Navigate To Module Tab    Report    View    Audit Trail Report    Audit Trail Report    True
    Expand Treeview In Audit Trail Report    Expand System Manager    Entity Type

Navigate To Audit Trail Report
    [Arguments]    ${module}    ${section}
    [Documentation]    This keyword will navigate to Audit Trail Report Page
    Navigate To Module Tab    Report    View    Audit Trail Report    Audit Trail Report    True
    Expand Treeview In Audit Trail Report    Expand ${module}    ${section}

Verify Bind Task Status
    [Arguments]    ${bindtask_id}
    Click Element In VLMS    ${textbox.report.project.screen.search.area}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Input Text    ${textbox.report.project.screen.search.area}    ${bindtask_id}
    Click Element In VLMS    ${textbox.report.project.sreach.button.click}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.project.audit.trail.report.status}    ${MEDIUM_WAIT}    Message is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_msg}    Get Text    ${label.project.audit.trail.report.status}
    Verify String Should Contain    ${actual_msg}    Active
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Role Permission For Report Generation
    [Arguments]    ${Report_Data}
    [Documentation]    This keyword will navigate to role permission for report generation
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown     ddlRoleName    ${Report_Data}[Rolename]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${Report.Module.Standard.Reports.Expand.Button}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${Report.Module.Standard.Reports.Expand.Button}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Wait Until Element Is Visible    ${Checkbox.Report.Module.Standard.Reports.Select.All}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${Checkbox.Report.Module.Standard.Reports.Select.All}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Click Element In VLMS    ${Report.Module.Standard.Reports.Expand.Button}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Wait Until Element Is Visible    ${Report.Module.Adhoc.Report.Expand.Button}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${Report.Module.Adhoc.Report.Expand.Button}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Wait Until Element Is Visible     ${Checkbox.Report.Module.ADHOC.Report.Select.All}    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${Report.Module.Adhoc.Report.Expand.Button}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${Checkbox.Report.Module.ADHOC.Report.Select.All.checked}
    IF    '${status}' == 'False'
        Scroll Element Into View    ${Checkbox.Report.Module.ADHOC.Report.Select.All}
        Wait Until Time    2
        Click Element In VLMS    ${Checkbox.Report.Module.ADHOC.Report.Select.All}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${Reprot.Module.Submit.Button}    ${MEDIUM_WAIT}
    Scroll To Element    ${Reprot.Module.Submit.Button}
    Wait Until Time    2
    Select Value For Radio Button    Override     ${Report_Data}[Override ProfileDD]
    Wait Until Element Is Visible    ${Reprot.Module.Submit.Button}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${Reprot.Module.Submit.Button}
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Are you sure want to override all User Profile to Manager Role Profile?    ${MEDIUM_WAIT}
    IF    '${status}'=='True'    Verify Notification Popup    Are you sure want to override all User Profile to Manager Role Profile?    btnOverrideAlertOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Role privilege for Manager has been assigned    btnMessageOk

User Permission For Report Generation
    [Arguments]    ${Report_Data}
    [Documentation]    This keyword will navigate to user permission for report generation
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown     ddlRoleName    ${Report_Data}[Rolename]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Dropdown Value With Partial Text     ddlUser    [${USER}]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${Report.Module.Standard.Reports.Expand.Button}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${Report.Module.Standard.Reports.Expand.Button}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    1
    Wait Until Element Is Visible    ${Checkbox.Report.Module.Standard.Reports.Select.All}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${Checkbox.Report.Module.Standard.Reports.Select.All}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    1
    Click Element In VLMS    ${Report.Module.Standard.Reports.Expand.Button}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    1
    Wait Until Element Is Visible    ${Report.Module.Adhoc.Report.Expand.Button}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${Report.Module.Adhoc.Report.Expand.Button}
    Wait Until Progressbar With IFrame    ${LONG_WAIT} 
    Wait Until Time    1
    Wait Until Element Is Visible     ${Checkbox.Report.Module.ADHOC.Report.Select.All}    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    1
    Scroll To Element    ${Report.Module.Adhoc.Report.Expand.Button}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${Checkbox.Report.Module.ADHOC.Report.Select.All.checked}
    IF    '${status}' == 'False'
        Scroll Element Into View    ${Checkbox.Report.Module.ADHOC.Report.Select.All}
        Wait Until Time    2
        Click Element In VLMS    ${Checkbox.Report.Module.ADHOC.Report.Select.All}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${Reprot.Module.Submit.Button}    ${MEDIUM_WAIT}
    Scroll To Element    ${Reprot.Module.Submit.Button}
    Wait Until Time    2
    Click Element In VLMS    ${Reprot.Module.Submit.Button}
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Are you sure want to override all User Profile to Manager Role Profile?    ${MEDIUM_WAIT}
    IF    '${status}'=='True'    Verify Notification Popup    Are you sure want to override all User Profile to Manager Role Profile?    btnOverrideAlertOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    User privilege for ${USER} Manager[${USER}] has been Assigned    btnMessageOk

Get Summary View Details From Ad Hoc Report For Content Manager
    [Documentation]    This keyword is used to get all summary view detals of report from Application
    ${summary_keys}    Create List
    FOR    ${key}    IN RANGE    1    10
        ${summary_key}    Get Text    (${label.report.create.ad_hoc_report.preview.details})[${key}]
        Append To List    ${summary_keys}    ${summary_key}
    END
    ${summary_values}    Create List
    FOR    ${key}    IN RANGE    10    19
        ${summary_value}    Get Text    (${label.report.create.ad_hoc_report.preview.details})[${key}]
        Append To List    ${summary_values}    ${summary_value}
    END
    ${summary_view_details}    Create Dictionary From Two Lists    ${summary_keys}    ${summary_values}
    RETURN    ${summary_view_details}

Verify Preview Of Ad Hoc Report For Content Type
    [Arguments]    ${report_data}
    [Documentation]    This keyword is used to Verify fields under preview tab
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Split String    ${report_data}[Status]    ,
    ${count}    Get Length    ${status}
    FOR    ${key}    IN RANGE    0    ${count}
        Get Tool Tip Text From Bar Chart    ${status}[${key}]
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.report.create.ad_hoc_report.preview.details_view}
    Wait Until Element Is Visible    ${label.report.create.ad_hoc_report.preview.excel}
    Wait Until Element Is Visible    ${label.report.create.ad_hoc_report.preview.summary_view}
    Wait Until Element Is Visible    ${label.report.create.ad_hoc_report.preview.print}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${SUMMARY_VIEW_DETAILS}    Get Summary View Details From Ad Hoc Report For Content Manager
    Set Suite Variable    ${SUMMARY_VIEW_DETAILS}
    ${PROJECT_IDS}    Get Project IDs From Ad Hoc Report    APPROVED
    Set Suite Variable    ${PROJECT_IDS}

Get Summary View Details From Ad Hoc Report For Validation Lifecycle
    [Documentation]    This keyword is used to get all summary view detals of report from Application
    ${summary_keys}    Create List
    FOR    ${key}    IN RANGE    1    11
        ${summary_key}    Get Text    (${label.report.create.ad_hoc_report.preview.details})[${key}]
        Append To List    ${summary_keys}    ${summary_key}
    END
    ${summary_values}    Create List
    FOR    ${key}    IN RANGE    11    21
        ${summary_value}    Get Text    (${label.report.create.ad_hoc_report.preview.details})[${key}]
        Append To List    ${summary_values}    ${summary_value}
    END
    ${summary_view_details}    Create Dictionary From Two Lists    ${summary_keys}    ${summary_values}
    RETURN    ${summary_view_details}

Verify Preview Of Ad Hoc Report For Validation Lifecycle
    [Arguments]    ${report_data}
    [Documentation]    This keyword is used to Verify fields under preview tab
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Split String    ${report_data}[Status]    ,
    ${count}    Get Length    ${status}
    FOR    ${key}    IN RANGE    0    ${count}
        Get Tool Tip Text From Bar Chart    ${status}[${key}]
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.report.create.ad_hoc_report.preview.details_view}
    Wait Until Element Is Visible    ${label.report.create.ad_hoc_report.preview.excel}
    Wait Until Element Is Visible    ${label.report.create.ad_hoc_report.preview.summary_view}
    Wait Until Element Is Visible    ${label.report.create.ad_hoc_report.preview.print}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${SUMMARY_VIEW_DETAILS}    Get Summary View Details From Ad Hoc Report For Validation Lifecycle
    Set Suite Variable    ${SUMMARY_VIEW_DETAILS}
