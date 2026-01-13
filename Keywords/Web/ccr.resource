*** Settings ***
Documentation     This CCR resource file has all the CCR keywords
Resource          ../../Config/super.resource


*** Keywords ***
# robocop: disable=unnecessary-string-conversion
Navigate To Initiate CCR Page
    [Documentation]    This keyword is used to navigate to the initiate CCR page
    Unselect Frame
    Navigate To Module Tab    Change    Initiate    CCR    Select Initiated CCR    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Initiate CCR
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Pre-requisite Details In Initiate CCR
    [Arguments]    ${ccr_data}    ${ccr_entity}=none
    [Documentation]    This keyword is used to enter pre-requisite details in initiate ccr page
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Initiate CCR
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Initiate CCR page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'ChangeControl' in ${ccr_data}    Select Value For Radio Button    Mode    ${ccr_data}[ChangeControl]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'LevelofChange' in ${ccr_data}    Select Value For Radio Button    LevelofChange    ${ccr_data}[LevelofChange]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Summary' in ${ccr_data}    Enter Text In Mandatory Fields    ChangeDesc    ${ccr_data}[Summary]
    IF    'Justification' in ${ccr_data}    Enter Text In Mandatory Fields    Justification    ${ccr_data}[Justification]
    IF    'TypeOfChange' in ${ccr_data}
        Select Value From Dropdown    select2-ddlCodeType-container    ${ccr_data}[TypeOfChange]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ParentorChildCCR' in ${ccr_data}    
        Select Value For Radio Button    grpCCRtype    ${ccr_data}[ParentorChildCCR]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${ccr_data}[ParentorChildCCR]' == 'rdbCCRtypeChild'
            Select Value From Dropdown with Last Value    ddlParentNo
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    IF   'ChangeType' in ${ccr_data}    Select Value From Dropdown    select2-ddlChangeType-container    ${ccr_data}[ChangeType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify CCR Number Is Displayed
    IF   'ClosureDate' in ${ccr_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Calendar Icon In Vlms    ${button.content.initiate.ccr.calendar}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Target Date    ${ccr_data}[ClosureDate]    txtBoxClosureDate    txtBoxClosureDate_DrpPnl_Calendar1_506    txtBoxClosureDate_DrpPnl_Calendar1_504    ${ccr_data}[Year]    ${ccr_data}[Month]    ${ccr_data}[Date]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF   'Priority' in ${ccr_data}    Select Value From Dropdown    select2-ddlPriority-container    ${ccr_data}[Priority]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF   'Severity' in ${ccr_data}    Select Value For Radio Button    severity    ${ccr_data}[Severity]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF   'FunctionalGroup' in ${ccr_data}    Select Value From Dropdown    select2-ddlFnGroup-container    ${ccr_data}[FunctionalGroup]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Entity' in ${ccr_data}
        Select Entity/Entity Type Using Filter    ${ccr_data}[Entity]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Entity Details In Selected Entity Fields    ${ccr_data}[Entity]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Select Entity/Entity Type Using Filter    ${ccr_entity}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Entity Details In Selected Entity Fields    ${ccr_entity}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Button' in ${ccr_data}
        ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    ${ccr_data}[Button]
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
        IF    '${status}' == 'False'    Javascript Click    ${button.newsubmit/reset}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    "${ccr_data}[LevelofChange]" == "rbtnFunctionReq"
            Verify Select Document/Content Library Dropdown Status
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    IF    'NewEntity' in ${ccr_data}
        Enter Text In Mandatory Fields    NewEntity    ${ccr_data}[NewEntity]
        ${status}    Run Keyword And Return Status    Click Element In VLMS    //input[@id="btnNewEntity"]
        IF    '${status}' == 'False'    Javascript Click    //input[@id="btnNewEntity"]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Save' in ${ccr_data}
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${Assesment.validation.plan.save}
        IF    '${status}' == 'False'    Javascript Click    ${Assesment.validation.plan.save}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    CCR ${CCR_NO} has been saved.    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Verify CCR Number Is Displayed
    [Documentation]    This Keyword is used to Verify ccr number is displayed after selecting the change type as new.
    ${label.change.initiate.newccrno}    Update Dynamic Value    ${label.content.create.tracematrix}    lblChangeNoValue
    Wait Until Element Is Visible    ${label.change.initiate.newccrno}    ${MEDIUM_WAIT}    CCR NO. is not displayed after waiting for ${MEDIUM_WAIT} sec
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${CCR_NO}    Get Text    ${label.change.initiate.newccrno}
    Set Test Variable    ${CCR_NO}
    ${actual_result}    Set Variable    ${CCR_NO} is displayed
    ${expected_result}    Set Variable    ${CCR_NO} should be displayed
    # Log Actual And Expected Results    ${actual_result}    ${expected_result}

Verify Entity Details In Selected Entity Fields
    [Arguments]    ${entity_name}
    [Documentation]    This keyword is used to Verify entity details after selecting the entity from list.
    ${label.ccr.newselectedentity}    Update Dynamic Value    ${label.ccr.selectedentity}    ${entity_name}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.ccr.newselectedentity}    ${MEDIUM_WAIT}    ${entity_name} is not displayed after waiting for ${MEDIUM_WAIT} sec
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${actual_result}    Set Variable    Selected ${entity_name} details are displayed
    ${expected_result}    Set Variable    Selected ${entity_name} details should be displayed
    # Log Actual And Expected Results    ${actual_result}    ${expected_result}

Verify Select Document/Content Library Dropdown Status
    [Documentation]    This keyword is used to Verify the enabled status of "Select Document/ Content Library" Dropdown.
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${dropdown.ccr.initiate.impactdeliveriables}    ${MEDIUM_WAIT}    Select Document/ Content Library Dropdown is not displayed after waiting for ${MEDIUM_WAIT} sec
    Run Keyword And Continue On Failure    Wait Until Element Is Enabled    ${dropdown.ccr.initiate.impactdeliveriables}    ${MEDIUM_WAIT}    Select Document/ Content Library Dropdown Status is not enabled after waiting for ${MEDIUM_WAIT} sec
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${actual_result}    Set Variable    Select link is displayed in the enabled status
    ${expected_result}    Set Variable    Select link should be displayed in the enabled status
    # Log Actual And Expected Results    ${actual_result}    ${expected_result}

Verify Impact Analysis Requirements Page
    [Documentation]    This keyword is used to Verify the Impact Analysis - Requirements page after clicking on the select link.
   # Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${LONG_WAIT}
    Select Frame    ${iframe.library_frame.screen}
    ${label.ccr.initiate.select.notification.newmessage}    Update Dynamic Value    ${label.notification.message}    Impact Analysis - Requirements
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.ccr.initiate.select.notification.newmessage}    ${MEDIUM_WAIT}    Impact Analysis - Requirements is not displayed after waiting for ${MEDIUM_WAIT} sec
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Verify Impacted Deliverables Under Documents Table
    [Documentation]    This keyword is used to Verify Initiate CCR page display and impacted deliverables under documents table.
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.ccr.initiate.select.frsdocumentno}    ${MEDIUM_WAIT}
    ${FRS_DOCUMENT_NO}    Get Text    ${label.ccr.initiate.select.frsdocumentno}
    Set Suite Variable    ${FRS_DOCUMENT_NO}
    ${label.module.tab.content.newpage}    Update Dynamic Value    ${label.module.tab.content.page}    Initiate CCR
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.module.tab.content.newpage}    ${MEDIUM_WAIT}    Initiate CCR page is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${label.ccr.initiate.newselecteddocument}    Update Dynamic Value    ${label.ccr.initiate.selecteddocument}    ${FRS_DOCUMENT_NO}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.ccr.initiate.newselecteddocument}    ${MEDIUM_WAIT}    ${FRS_DOCUMENT_NO} is not visible after waiting for ${MEDIUM_WAIT} sec
    ${actual_result}    Set Variable    ${FRS_DOCUMENT_NO} document is displayed under documents table
    ${expected_result}    Set Variable    ${FRS_DOCUMENT_NO} document should be displayed under documents table
    # Log Actual And Expected Results    ${actual_result}    ${expected_result}

Add Documents Under Define Document Deliverables
    [Arguments]    ${ccr_data}
    [Documentation]    This keyword is used to add the additional documents under Define Document Deliverables tab.
    ${button.notification.newadd}    Update Dynamic Value    ${button.notification.ok/cancel}    btnAdddeliverables
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.notification.newadd}
    IF    '${status}' == 'False'    Javascript Click    ${button.notification.newadd}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Dropdown Value With Partial Text    select2-grvValidatiotype_ctl02_ddlENT-container    ${ccr_data}[Entity]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ContentType' in ${ccr_data}    Select Value From Dropdown    select2-grvValidatiotype_ctl02_ddlVT-container    ${ccr_data}[ContentType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Action' in ${ccr_data}    Select Value From Dropdown    select2-grvValidatiotype_ctl02_ddlAction-container    ${ccr_data}[Action]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Reflect_In_Trace' in ${ccr_data}    Select Value For Radio Button    rdbReflectRtmYes    ${ccr_data}[Reflect_In_Trace]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.content.initiate.ccr.additionaldeliverables.save}
    IF    '${status}' == 'False'    Javascript Click    ${button.content.initiate.ccr.additionaldeliverables.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Additional Deliverables Under Defined Delivery Schedule    ${ccr_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Additional Deliverables Under Defined Delivery Schedule
    [Arguments]    ${ccr_data}
    [Documentation]    This keyword is used to Verify the Additional Deliverables under defined delivery schedule.
    ${label.ccr.initiate.newdelivery}    Update Dynamic Values    ${label.ccr.initiate.delivery}    grvDeliverable_ctl02_lblentityvalue    ${ccr_data}[Entity]
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.ccr.initiate.newdelivery}    ${MEDIUM_WAIT}    ${ccr_data}[Entity] is not displayed after waiting for ${MEDIUM_WAIT} seconds
    ${actual_result}    Set Variable    ${ccr_data}[Entity] is displayed under documents table
    ${expected_result}    Set Variable    ${ccr_data}[Entity] document should be displayed under documents table
    # Log Actual And Expected Results    ${actual_result}    ${expected_result}

Initiate CCR
    [Arguments]    ${ccr_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to selecct the group and submit the initiate ccr
    Select Value For Radio Button    grpCCR    ${ccr_data}[NotifyBy]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    select2-ddlAssessorGroup-container    ${ccr_data}[SelectGroup]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.ccr.intiate_ccr.submit.popup}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        Verify Notification Popup    CCR No. must be unique    val1_btnerrorok
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${label.change.initiate.newccrno}    Update Dynamic Value    ${label.content.create.tracematrix}    lblChangeNoValue
        Scroll Till Element Is Visible    ${label.change.initiate.newccrno}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.change.initiate.newccrno}    ${MEDIUM_WAIT}
        ${ccr_number}    Get Text    ${label.change.initiate.newccrno}
        ${CCR_NO}    Set Variable    ${ccr_number}
        Set Test Variable    ${CCR_NO}
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign    ${user_name}    ${password}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    ${EXPECTED_MESSAGE}    Set Variable    CCR ${CCR_NO} has been initiated.
    Set Test Variable    ${EXPECTED_MESSAGE}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select FRS Document From Document/ Content Library
    [Arguments]    ${ccr_data}    ${contains}=None
    [Documentation]    Select FRS documents from Document/ Content Library.
    ${dropdown.common.newselect}    Update Dynamic Value    ${dropdown.common.select}    select2-ddlDocument-container
    Wait Until Element Is Visible    ${dropdown.common.newselect}    ${MEDIUM_WAIT}    select2-ddlDocument-container dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Dropdown Value With Partial Text    select2-ddlDocument-container    ${ccr_data}[ContentLibrary]    ${contains}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.ccr.document.newselect}    Update Dynamic Value    ${label.content.create.tracematrix}    val1_grdAlertGrid_ctl02_lblGridAlert
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.ccr.document.newselect}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        ${button.notification.newok}    Update Dynamic Value    ${button.notification.ok/cancel}    val1_btnAlertOk
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.notification.newok}
        IF    '${status}' == 'False'    Javascript Click    ${button.notification.newok}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Clickable And Click    ${dropdown.common.newselect}    10
    END

Navigate To Select CCR For Stakeholder Assessment
    [Arguments]    ${PREVIOUS_CCR_NO}
    [Documentation]    This keyword is used to navigate Select CCR For Stakeholder Assessment page.
    Navigate To Module Tab    Change    Assess    Stakeholder    Select CCR for Stakeholder Assessment    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${PREVIOUS_CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Submit CCR From Stakeholder Assessment
    [Arguments]    ${ccr_data}    ${CCR_NO}    ${username}    ${userpassword}
    [Documentation]    This keyword is used to navigate submit CCR from Stakeholder Assessment page.
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Stakeholder Assessment
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Stakeholder Assessment page is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible    ${button.ccr.stakeholder.stakeholderassessment.sec1}    ${MEDIUM_WAIT}    "Sec1" is not displayed after waiting for ${MEDIUM_WAIT} Seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.ccr.stakeholder.stakeholderassessment.sec1}
    IF    '${status}' == 'False'    Javascript Click    ${button.ccr.stakeholder.stakeholderassessment.sec1}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TB1' in ${ccr_data}    Enter Comments/Description    gvCurSH_ctl02_gvCurSHDetails_ctl02_txtFiled    ${ccr_data}[TB1]
    IF    'TransferTask' in ${ccr_data}    Select Value For Radio Button    CCRTransfer    ${ccr_data}[TransferTask]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TransferTo' in ${ccr_data}    Select Value From Dropdown    select2-ddlTransferTo-container    ${REVIEWER}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${ccr_data}    Enter Comments/Description    txtComments    ${ccr_data}[Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${ccr_data}[TransferTask]'=='rdoTranYes'
        ${EXPECTED_MESSAGE}    Set Variable     Stakeholder Assessment for CCR ${CCR_NO} has been transferred.
        Set Test Variable    ${EXPECTED_MESSAGE}
    ELSE
        ${EXPECTED_MESSAGE}    Set Variable     Stakeholder Assessment for CCR ${CCR_NO} has been completed
        Set Test Variable    ${EXPECTED_MESSAGE}
    END

Navigate To CCR Owner Page
    [Documentation]    This keyword is used to navigate to the Select CCR for CCR Owner page
    Navigate To Module Tab    Change    Assess    CCR Owner    Select CCR for CCR Owner    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT} 

Navigate To CCR Owner Page And Select Value
    [Documentation]    This keyword is used to navigate to the Select CCR for CCR Owner page.
    [Arguments]    ${CCR_NO}
    Navigate To Module Tab    Change    Assess    CCR Owner    Select CCR for CCR Owner    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Approve CCR
    [Arguments]    ${ccr_data}    ${CCR_NO}    ${username}    ${userpassword}
    [Documentation]    This keyword is used to approve the ccr.
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    CCR Ready for Routing
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    CCR Ready for Routing page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'RouteBackToStakeholders' in ${ccr_data}
        Select Value For Radio Button    StakeHolders    ${ccr_data}[RouteBackToStakeholders]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${checkbox.select.routeback.selectstakeholder}    Update Dynamic Value    ${checkbox.select}    gvSelectStakeholder_ctl02_chkSelect
        IF    '${ccr_data}[RouteBackToStakeholders]'=='rdoSHYes'    Select Checkbox    ${checkbox.select.routeback.selectstakeholder}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Comments' in ${ccr_data}    Enter Comments/Description    txtComments    ${ccr_data}[Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    CCR ${CCR_NO} has been assessed and accepted by CCR Owner
    Set Test Variable    ${EXPECTED_MESSAGE}
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Approve CCR After Rejection
    [Arguments]    ${ccr_data}    ${username}    ${userpassword}    ${CCR_NO}
    [Documentation]    This keyword is used to approve the ccr.
    Navigate To Approve CCR Page And Select Value    ${CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    rdoApprovalYes    ${ccr_data}[CCR_Approval_Y]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${ccr_data}    Enter Comments/Description    txtComments    ${ccr_data}[Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup     CCR ${CCR_NO} has been assessed and accepted by CCR Owner    btnMessageOk
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Ad Hoc Report Page
    [Documentation]    This keyword is used to navigate Ad Hoc Report page.
    Navigate To Module Tab    Report    Generate    Ad Hoc Report    Ad Hoc Report    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Generate Pre-Approved CCR Preview
    [Arguments]    ${report_data}    ${CCR_NO}
    [Documentation]    This keyword is used to configure details to view ccr under preview tab.
    IF    'ReportTitle' in ${report_data}    Enter Text In Mandatory Fields    ReportTitle    ${report_data}[ReportTitle]
    IF    'AcccessMode' in ${report_data}    Select Value For Radio Button    AccessMode    ${report_data}[AcccessMode]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReportType' in ${report_data}    Select Value From Dropdown    select2-UltraWebTab1_TabPanel1_ddlReportType-container    ${report_data}[ReportType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Status From Data Source    Pre-Approved
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Filters
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments/Description    UltraWebTab1_TabPanel2_txtPrompt    ${CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Fields
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'CCRProcessForms' in ${report_data}    Swipe Values Between Groups With Partial Value    ${report_data}[CCRProcessForms]-${SITE_NAME}    UltraWebTab1_TabPanel3_lstMultiFormsLeft    UltraWebTab1_TabPanel3_lstMultiFormsRight    UltraWebTab1_TabPanel3_btnMultiFormsAdd
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${selectedformfields}    Click Fields Dropdown And Get Values    ddlFormFields    ddlFormFields_B-1    ddlFormFields_DDD_DDTC_listBox_LBI0C    ddlFormFields_DDD_DDTC_listBox_0_D    ddlFormFields_DDD_DDTC_ASPxbtnSave_I
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'CCRChangeForms' in ${report_data}    Swipe Values Between Groups With Partial Value    ${report_data}[CCRChangeForms]-${SITE_NAME}    UltraWebTab1_TabPanel3_lstCCRChangeFormsLeft    UltraWebTab1_TabPanel3_lstCCRChangeFormsRight    UltraWebTab1_TabPanel3_btnCCRChangeFormsAdd
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${selectedccrformfields}    Click Fields Dropdown And Get Values    ddlCRChangeFormFields    ddlCRChangeFormFields_B-1    ddlCRChangeFormFields_DDD_DDTC_listBox_LBI0C    ddlCRChangeFormFields_DDD_DDTC_listBox_0_D    ddlCRChangeFormFields_DDD_DDTC_ASPxbtnSave_I
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${fieldstodisplay}    Combine Lists    ${selectedformfields}    ${selectedccrformfields}
    IF   'FieldsToCheck' in ${report_data}
        @{fieldstoselect}    Split String    ${report_data}[FieldsToCheck]    ,
        ${count}    Get Length    ${fieldstoselect}
        FOR    ${element}    IN    @{fieldstoselect}
            ${checkbox.report.adhocreport.newfields}    Update Dynamic Value    ${checkbox.report.adhocreport.fields}    ${element}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Checkbox    ${checkbox.report.adhocreport.newfields}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    @{FIELDSSELECTED}    Combine Lists    ${fieldstoselect}    ${fieldstodisplay}
    Set Suite Variable    @{FIELDSSELECTED}

Verify Selected Fields Under Preview Tab
    [Documentation]    This keyword is used to Verify the selected fields under preview tab.
    Navigate To Page Title Tab    Preview
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    FOR    ${element}    IN    @{FIELDSSELECTED}
        ${label.report.adhocreport.preview}    Update Dynamic Value    ${label.report.adhocreport.preview}    ${element}
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.report.adhocreport.preview}    ${MEDIUM_WAIT}    ${element} is not visible after waiting for ${MEDIUM_WAIT} seconds
        # Log Actual And Expected Results    ${element} is displayed under Preview Tab    ${element} is displayed under Preview Tab
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Click Fields Dropdown And Get Values
    [Arguments]    ${tableid}    ${dropdownid}    ${checkboxtdid}    ${checkboxspanid}    ${buttonid}
    [Documentation]    This keyword is used to click on the fields dropdown from adhoc report page and to get selected values from that.
    ${dropdown.report.adhocreport.newfields}    Update Dynamic Values    ${dropdown.report.adhocreport.fields}    ${tableid}    ${dropdownid}
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${dropdown.report.adhocreport.newfields}
    IF    '${status}' == 'False'    Javascript Click    ${dropdown.report.adhocreport.newfields}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${checkbox.report.adhocreport.fields.newselectall}    Update Dynamic Values    ${checkbox.report.adhocreport.fields.selectall}    ${checkboxtdid}    ${checkboxspanid}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${checkbox.report.adhocreport.fields.newselectall}
    IF    '${status}' == 'False'    Javascript Click    ${checkbox.report.adhocreport.fields.newselectall}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${lable.report.adhocreport.newselectedfields}    Update Dynamic Value    ${lable.report.adhocreport.selectedfields}    ${tableid}
    ${count}    Get Element Count    ${lable.report.adhocreport.newselectedfields}
    @{form_fields}    Create List
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    FOR    ${key}    IN RANGE    2    ${count}+1
        ${form_field}    Get Text    (${lable.report.adhocreport.newselectedfields})[${key}]
        Append To List    ${form_fields}    ${form_field}
    END
    ${button.report.adhocreport.fields.formfields.newsave}    Update Dynamic Value    ${button.report.adhocreport.fields.formfields.save}    ${buttonid}
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.report.adhocreport.fields.formfields.newsave}
    IF    '${status}' == 'False'    Javascript Click    ${button.report.adhocreport.fields.formfields.newsave}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    RETURN    ${form_fields}

Verify CCR Under Preview Tab
    [Arguments]    ${CCR_NO}
    [Documentation]    This keyword is used to Verify the CCR number under Preview tab.
    ${label.report.generate.adhocreport.preview.newccr}    Update Dynamic Value    ${label.report.generate.adhocreport.preview.ccr}    ${CCR_NO}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.report.generate.adhocreport.preview.newccr}    ${MEDIUM_WAIT}    ${CCR_NO} is not displayed after waiting for ${MEDIUM_WAIT} seconds.
    # Log Actual And Expected Results    ${CCR_NO} is displayed under preview tab    ${CCR_NO} should be displayed under preview tab
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Navigate To CCR Owner Assessment Screen
    [Arguments]    ${ccr_no}
    [Documentation]    This Keyword is used to navigate to CCR Owner Assessment Screen
    Navigate To Module Tab    Change   Assess    CCR Owner    Select CCR for CCR Owner    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${ccr_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Remove Documents From The Section
    [Arguments]    ${section}    ${Content_type_list}
    [Documentation]    This Keyword is used to Remove Documents from the section based on content type
    ${icon.change.assess.ccr_owner.section.newremove}    Update Dynamic Value    ${icon.change.assess.ccr_owner.section.remove}    ${section}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${icon.change.assess.ccr_owner.section.newremove}    ${MEDIUM_WAIT}    Remove Icon is not visible after waiting for ${SHORT_WAIT} seconds
    IF    '${status}' == 'False'
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${label.ccr.inititate.define.deliverable.grid.plus}
        IF    '${status}' == 'False'    Javascript Click    ${label.ccr.inititate.define.deliverable.grid.plus}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    @{list}    Split String    ${Content_type_list}    ,
    FOR    ${key}    IN    @{list}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${checkbox.change.assess.ccr_owner.content_type.newdocs_checkboxes}    Update Dynamic Values    ${checkbox.change.assess.ccr_owner.content_type.docs_checkboxes}    ${section}    ${key}
        Wait Until Time    1
        Wait Until Element Is Visible    ${checkbox.change.assess.ccr_owner.content_type.newdocs_checkboxes}    ${MEDIUM_WAIT}
        ${count}    Get Element Count    ${checkbox.change.assess.ccr_owner.content_type.newdocs_checkboxes}
        IF    ${count}>0
            FOR    ${index}    IN RANGE    1    ${count}+1
                Click Element In VLMS    (${checkbox.change.assess.ccr_owner.content_type.newdocs_checkboxes})[${index}]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # IF    ${count}>0
    #     Scroll Element Into View    ${icon.change.assess.ccr_owner.section.newremove}
    #     ${status}    Run Keyword And Return Status    Click Element In VLMS    ${icon.change.assess.ccr_owner.section.newremove}
    #     IF    '${status}' == 'False'    Javascript Click    ${icon.change.assess.ccr_owner.section.newremove}
    #     Wait Until Progressbar With IFrame    ${LONG_WAIT}
    #     Submit/Cancel The Termination    Terminate    TermYes
    #     Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # END

 Submit/Cancel The Termination
    [Arguments]    ${comments}    ${button_option}
    [Documentation]    This Keyword is used to Submit/Cancel The Termination
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.change.assess.ccr.select_ccr.remove_doc.popup}    ${MEDIUM_WAIT}    Termination is not visible after waiting for ${MEDIUM_WAIT} seconds
    wait until time    1
    Enter Comments/Description    val1_txtReason    ${comments}
    Select Submit/Reset Button    ${button_option}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Documents Are Removed Under The Section
    [Arguments]    ${section}    ${Content_type_list}
    [Documentation]    This Keyword is used to Verify Documents are removed under the Section
    @{list}    Split String    ${Content_type_list}    ,
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    FOR    ${key}    IN    @{list}
        ${label.change.assess.ccr_owner.content_type.newdocs}    Update Dynamic Values    ${label.change.assess.ccr_owner.content_type.docs}    ${section}    ${key}
        ${count}    Get Element Count    ${label.change.assess.ccr_owner.content_type.newdocs}
        FOR    ${index}    IN RANGE    1    ${count}+1
            ${icon.change.assess.ccr_owner.section.content_type.doc.newremove}    Update Dynamic Values    ${icon.change.assess.ccr_owner.section.content_type.doc.remove}    ${section}    ${key}
            Run Keyword And Continue On Failure    Wait Until Element Is Visible    (${icon.change.assess.ccr_owner.section.content_type.doc.newremove})[${index}]    ${SHORT_WAIT}
        END
    END

Accept CCR And Remove Documents From The Section
    [Arguments]    ${defined_content_types}    ${doc_content_types}=NA
    [Documentation]    This Keyword is used to Accept CCR And Remove Documents from the section based on content type
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.change.assess.ccr.select_ccr.accept_ccr}    ${MEDIUM_WAIT}    Accept CCR Assessment is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible    ${label.change.assess.ccr.select_ccr.accept_ccr.ccr_no}    ${MEDIUM_WAIT}    CCR No Assessment is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${ccr_no}    Get Text    ${label.change.assess.ccr.select_ccr.accept_ccr.ccr_no}
    ${expected_message}    Set Variable    CCR ${ccr_no} has been accepted.
    ${button.common.newbtn_name}    Update Dynamic Value    ${button.common.btn_name}    Accept
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.common.newbtn_name}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        Click Button In VLMS    Accept
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup   ${expected_message}    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Search And Select The Value From The Section    ${ccr_no}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${doc_content_types}' != 'NA'
        Remove Documents From The Section    Documents    ${doc_content_types}
        Verify Documents Are Removed Under The Section    Documents    ${doc_content_types}
    END
    Select The Section    Defined Delivery Schedule
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Remove Documents From The Section    Defined Delivery Schedule    ${defined_content_types}
    Verify Documents Are Removed Under The Section    Defined Delivery Schedule    ${defined_content_types}

Accept CCR And Remove Documents From The Defined Delivery Schedule Section
    [Arguments]    ${doc_content_types}    ${defined_content_types}
    [Documentation]    This Keyword is used to Accept CCR And Remove Documents from the section based on content type
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.change.assess.ccr.select_ccr.accept_ccr}    ${MEDIUM_WAIT}    Accept CCR Assessment is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible    ${label.change.assess.ccr.select_ccr.accept_ccr.ccr_no}    ${MEDIUM_WAIT}    CCR No Assessment is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${ccr_no}    Get Text    ${label.change.assess.ccr.select_ccr.accept_ccr.ccr_no}
    ${expected_message}    Set Variable    CCR ${ccr_no} has been accepted.
    ${button.common.newbtn_name}    Update Dynamic Value    ${button.common.btn_name}    Accept
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.common.newbtn_name}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        Click Button In VLMS    Accept
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup   ${expected_message}    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Search And Select The Value From The Section    ${ccr_no}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Select The Section    Defined Delivery Schedule
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${defined_content_types}'!='None'
        Remove Documents From The Section    Defined Delivery Schedule    ${defined_content_types}
        Verify Documents Are Removed Under The Section    Defined Delivery Schedule    ${defined_content_types}
    END

Enter Details In CCR Owner Assessment
    [Arguments]    ${ccr_data}    ${username}    ${userpassword}    ${CCR_NO}
    [Documentation]    This keyword is used to enter details In CCR Owner Assessment
    IF    'AssessmentDecision' in ${ccr_data}    Select Value For Radio Button    Decision    ${ccr_data}[AssessmentDecision]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${ccr_data}[AssessmentDecision]'=='rdoDefer'
        IF    'ScheduleDate' in ${ccr_data}
            Click Calendar Icon In Vlms    ${icon.change.assess.ccr_owner.calendar}
            Select Target Date    ${ccr_data}[DateType]    WebDateChooser2    WebDateChooser2_DrpPnl_Calendar1_506    WebDateChooser2_DrpPnl_Calendar1_504    ${ccr_data}[Year]    ${ccr_data}[Month]    ${ccr_data}[Date]
        END
        IF    'FrequencyAlert' in ${ccr_data}    Enter Text In Mandatory Fields    Alert    ${ccr_data}[FrequencyAlert]
        IF    'FrequencyType' in ${ccr_data}    Select Value From Dropdown    ddlFrequencyType    ${ccr_data}[FrequencyType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ProcessMap' in ${ccr_data}
        Select Value From Dropdown    ddlProcessMap    ${ccr_data}[ProcessMap]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select The Section    Pre-Implementation Process Flow and Approval Configurations
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'StakeholderGroup' in ${ccr_data}    Select Value From Dropdown    ddlStakeGroup    ${ccr_data}[StakeholderGroup]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'StakeholderUser' in ${ccr_data}    Select Dropdown Value With Partial Text    ddlStakeuser    ${USER}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'SummaryRequired' in ${ccr_data}
        Select Value For Radio Button    ccsummary    ${ccr_data}[SummaryRequired]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${ccr_data}[SummaryRequired]'=='rbtnValidationSummaryYes'
            IF    'SummaryExecutable' in ${ccr_data}    Select Value For Radio Button    ccsummaryexe    ${ccr_data}[SummaryExecutable]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    'BatchApproval' in ${ccr_data}    Select Value For Radio Button    batch    ${ccr_data}[BatchApproval]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    IF    'Approval' in ${ccr_data}    Select Value For Radio Button    WFReqCCR    ${ccr_data}[Approval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${ccr_data}[Approval]'=='rdoApprovalReqYes'
        IF    'Workflow' in ${ccr_data}    Select Value From Dropdown    ddlWorkFlow    ${ccr_data}[Workflow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Comments' in ${ccr_data}    Enter Text In Mandatory Fields    Comments    ${ccr_data}[Comments]
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    ${ccr_data}[Button]
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    IF    '${status}' == 'False'    Javascript Click    ${button.newsubmit/reset}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit    Assess
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${ccr_data}[AssessmentDecision]'=='rdoNeedInfo'
       ${EXPECTED_MESSAGE}    Set Variable    CCR ${CCR_NO} has been assessed and Accepted by CCR Owner
       Set Test Variable    ${EXPECTED_MESSAGE}
    ELSE
        ${EXPECTED_MESSAGE}    Set Variable    CCR ${CCR_NO} has been assessed and Accepted by CCR Owner
        Set Test Variable    ${EXPECTED_MESSAGE} 
    END

Enter Decision Details In CCR Owner Assessment
    [Arguments]    ${ccrowner_data}    ${username}    ${userpassword}    ${CCR_NO}
    [Documentation]    This keyword is used to enter details In CCR Owner Assessment
    Log    ${ccrowner_data}
    ${submit_button}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.universal.accept}    ${MEDIUM_WAIT}
    IF    '${submit_button}'=='True'
        Scroll To Element    ${button.universal.accept}
        wait until time    1
        Click Accept Button And Accept The Popup    CCR ${CCR_NO} has been accepted
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Search And Select The Value From The Section    ${CCR_NO}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'AssessmentDecision' in ${ccrowner_data}    Select Value For Radio Button    Decision    ${ccrowner_data}[AssessmentDecision]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${ccrowner_data}[AssessmentDecision]'=='rdoDefer'
        IF    'ScheduleDate' in ${ccrowner_data}
            Click Calendar Icon In Vlms    ${icon.change.assess.ccr_owner.calendar}
            Select Target Date    ${ccrowner_data}[DateType]    WebDateChooser2    WebDateChooser2_DrpPnl_Calendar1_506    WebDateChooser2_DrpPnl_Calendar1_504    ${ccrowner_data}[Year]    ${ccrowner_data}[Month]    ${ccrowner_data}[Date]
        END
        IF    'FrequencyAlert' in ${ccrowner_data}    Enter Text In Mandatory Fields    Alert    ${ccrowner_data}[FrequencyAlert]
        IF    'FrequencyType' in ${ccrowner_data}    Select Value From Dropdown    ddlFrequencyType    ${ccrowner_data}[FrequencyType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    '${ccrowner_data}[AssessmentDecision]'=='rdoApprove'
        IF    'ProcessMap' in ${ccrowner_data}    Select Value From Dropdown    ddlProcessMap    ${ccrowner_data}[ProcessMap]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select The Section    Pre-Implementation Process Flow and Approval Configurations
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'StakeholderGroup' in ${ccrowner_data}    Select Value From Dropdown    ddlStakeGroup    ${ccrowner_data}[StakeholderGroup]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'StakeholderUser' in ${ccrowner_data}    Select Dropdown Value With Partial Text    ddlStakeuser    ${USER}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'SummaryRequired' in ${ccrowner_data}
        Select Value For Radio Button    ccsummary    ${ccrowner_data}[SummaryRequired]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${ccrowner_data}[SummaryRequired]'=='rbtnValidationSummaryYes'
            IF    'SummaryExecutable' in ${ccrowner_data}    
                Select Value For Radio Button    ccsummaryexe    ${ccrowner_data}[SummaryExecutable]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        END
    END
    IF    'BatchApproval' in ${ccrowner_data}    Select Value For Radio Button    batch    ${ccrowner_data}[BatchApproval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Approval' in ${ccrowner_data}    
        Select Value For Radio Button    WFReqCCR    ${ccrowner_data}[Approval]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Scroll To Element    ${button.universal.submit}
        IF    '${ccrowner_data}[Approval]'=='rdoApprovalReqYes'
            IF    'Workflow' in ${ccrowner_data}    
                Select Value From Dropdown    ddlWorkFlow    ${ccrowner_data}[Workflow]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${ccrowner_data}    Enter Text In Mandatory Fields    Comments    ${ccrowner_data}[Comments]
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    ${ccrowner_data}[Button]
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    IF    '${status}' == 'False'    Javascript Click    ${button.newsubmit/reset}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${ccrowner_data}[AssessmentDecision]'=='rdoNeedInfo'
        ${EXPECTED_MESSAGE}    Set Variable    CCR ${CCR_NO} has been assessed and and More Information Required for CCR Owner
        Set Test Variable    ${EXPECTED_MESSAGE}
    ELSE IF    '${ccrowner_data}[AssessmentDecision]'=='rdoApprove'
        ${EXPECTED_MESSAGE}    Set Variable    CCR ${CCR_NO} has been assessed and Accepted by CCR Owner
        Set Test Variable    ${EXPECTED_MESSAGE}
    ELSE IF    '${ccrowner_data}[AssessmentDecision]'=='rdoReject'     
        ${EXPECTED_MESSAGE}    Set Variable   CCR ${CCR_NO} has been assessed and rejected by CCR Owner
        Set Test Variable    ${EXPECTED_MESSAGE}
    END
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup   ${EXPECTED_MESSAGE}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verification of Stakeholder Assessment And Route Back to Stakeholders
    [Arguments]    ${ccr_data}    ${username}    ${userpassword}    ${CCR_NO}
    Navigate To Select CCR For Stakeholder Assessment    ${CCR_NO}
    # ${Stakeholder_Assesment}    Update Dynamic Value    ${label.ccr.document.verification}    ${impacted_document_no}
    # Wait Until Element Is Visible    ${Stakeholder_Assesment}    ${MEDIUM_WAIT}
    # Verify String Should Contain    ${impacted_document_no}    ${Stakeholder_Assesment}
    Wait Until Element Is Visible    ${button.submit.universal}    ${MEDIUM_WAIT}
    Scroll To Element    ${button.submit.universal}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Stakeholder Assessment for CCR ${CCR_NO} has been completed
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation message   ${username}    ${userpassword}     ${EXPECTED_MESSAGE}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Submit Routed Back CCR To Stakeholders   ${ccr_data}    ${username}    ${userpassword}    ${CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

CCR Ready for Routing Approval/Reject And Approve
    [Arguments]     ${ccr_data}    ${username}    ${userpassword}    ${CCR_NO}
    [Documentation]    This keyword is used to submit The Returned By CCR Owner 
    Navigate To CCR Owner Page And Select Value    ${CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.submit.universal}    ${MEDIUM_WAIT}   
    Scroll To Element    ${button.submit.universal}
    Select Value For Radio Button    Route_Back_to_Stakeholders_No    ${ccr_data}[Route_Back_to_Stakeholders_No]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}    
    Scroll To Element    ${button.submit.universal}
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    IF    '${ccr_data}[Route_CCR_for]'=='Approval'
        Select Value From Dropdown    ddlWorkflowTransfer    ${ccr_data}[Route_CCR_for]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign    ${username}    ${userpassword}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup     CCR Owner Assessment for CCR ${CCR_NO} has been accepted and routed for approval    btnMessageOk 
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Navigate To Approve CCR Page And Select Value    ${CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Rejecting And Approving The Functional CCR     ${ccr_data}    ${username}    ${userpassword}    ${CCR_NO}

Navigate To Approve CCR Page And Select Value
    [Documentation]    This keyword is used to navigating the approve ccr page
    [Arguments]    ${CCR_NO}
    Navigate To Module Tab    Change    Approve    CCR    Select CCR to Approve
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}      

Rejecting And Approving The Functional CCR 
    [Arguments]     ${ccr_data}    ${username}    ${userpassword}    ${CCR_NO}
    [Documentation]    This keyword is used to Rejecting And Approving TheFunctional CCR
    Wait Until Element Is Visible   ${button.universal.accept}    ${MEDIUM_WAIT}
    Scroll To Element   ${button.universal.accept}
    Click Button In VLMS    Accept
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Approve CCR has been accepted    btnMessageOk    
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${ccr_data}[CCR_Approval_N]'=='rdoApprovalNO'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value For Radio Button    rdoApprovalNO    ${ccr_data}[CCR_Approval_N]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Comments/Description    txtComments    ${ccr_data}[CCR_Approval_Rejected]
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        Handle Electronic Sign    ${username}    ${userpassword}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    CCR ${CCR_NO} has been rejected.    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To CCR Owner Page And Select Value    ${CCR_NO}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.submit.universal}    ${MEDIUM_WAIT}
        Scroll To Element    ${button.submit.universal}
        Select Value For Radio Button    rdoSHNo    ${ccr_data}[Route_Back_to_Stakeholders_No]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
        Scroll To Element    ${button.universal.submit}
        Select Value From Dropdown    ddlWorkflowTransfer    ${ccr_data}[Route_CCR_for]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}            
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        Handle Electronic Sign    ${username}    ${userpassword}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    Rejected CCR ${CCR_NO} has been routed for approval    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Approve CCR After Rejection  ${ccr_data}    ${username}    ${userpassword}    ${CCR_NO}
    ELSE IF    '${ccr_data}[CCR_Approval_Y]'=='rdoApprovalYes'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value For Radio Button    rdoApprovalYes    ${ccr_data}[CCR_Approval_Y]
        Wait Until Progressbar With IFrame    ${LONG_WAIT} 
        Enter Comments/Description    txtComments    ${ccr_data}[CCR_Approved]
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign    ${username}    ${userpassword}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    CCR ${CCR_NO} has been approved.    btnMessageOk   
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Submit Routed Back CCR To Stakeholders
    [Arguments]     ${ccr_data}    ${username}    ${userpassword}    ${CCR_NO}
    [Documentation]    This keyword is used to submit The Returned By CCR Owner
    Navigate To CCR Owner Page And Select Value    ${CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button     rdoSHYes   ${ccr_data}[Route_Back_to_Stakeholders]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.submit.universal}    ${MEDIUM_WAIT}
    Scroll To Element    ${button.submit.universal}
    ${Select.Stakeholder.to.Route.CCR.back}    Update Dynamic Value    ${checkbox.Select.Stakeholder.to.Route.CCR.back}    Section2
    Wait Until Element Is Visible     ${Select.Stakeholder.to.Route.CCR.back}    ${MEDIUM_WAIT}
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${Select.Stakeholder.to.Route.CCR.back}
    IF    '${status}' == 'False'    Javascript Click    ${Select.Stakeholder.to.Route.CCR.back}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}    
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup  CCR ${CCR_NO} has been routed back to Stakeholders    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Complete Stakeholder Assessment    ${ccr_data}    ${CCR_NO}

Complete Stakeholder Assessment
    [Documentation]    This keyword is used to complete the stakeholder assesment
    [Arguments]     ${ccr_data}    ${CCR_NO}
    Navigate To Select CCR For Stakeholder Assessment    ${CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.submit.universal}    ${MEDIUM_WAIT}
    Scroll To Element    ${button.submit.universal}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Stakeholder Assessment for CCR ${CCR_NO} has been completed    btnMessageOk       
    Wait Until Progressbar With IFrame    ${LONG_WAIT}      

Enter Details In CCR Owner Assessment1 duplicate
    [Arguments]    ${ccr_data}    ${username}    ${userpassword}    ${CCR_NO}
    [Documentation]    This keyword is used to enter details In CCR Owner Assessment
    ${Splited_decisions}    Split String     ${ccr_data}[AssessmentDecision]
    ${decision_count}    Get Length    ${Splited_decisions}
    FOR    ${key}    IN RANGE   ${decision_count}
        ${decision}    Set Variable    ${Splited_decisions}[${key}]
        IF   '${decision}'=='rdoApprove'
            IF    'ProcessMap' in ${ccr_data}    Select Value From Dropdown    ddlProcessMap    ${ccr_data}[ProcessMap]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select The Section    Pre-Implementation Process Flow and Approval Configurations
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    'StakeholderGroup' in ${ccr_data}    Select Value From Dropdown    ddlStakeGroup    ${ccr_data}[StakeholderGroup]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    'StakeholderUser' in ${ccr_data}    Select Dropdown Value With Partial Text    ddlStakeuser    ${USER}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    'SummaryRequired' in ${ccr_data}    Select Value For Radio Button    ccsummary    ${ccr_data}[SummaryRequired]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    '${ccr_data}[SummaryRequired]'=='rbtnValidationSummaryYes'
                IF    'SummaryExecutable' in ${ccr_data}    Select Value For Radio Button    ccsummaryexe    ${ccr_data}[SummaryExecutable]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                IF    'BatchApproval' in ${ccr_data}    Select Value For Radio Button    batch    ${ccr_data}[BatchApproval]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
            IF    'Approval' in ${ccr_data}    Select Value For Radio Button    WFReqCCR    ${ccr_data}[Approval]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    '${ccr_data}[Approval]'=='rdoApprovalReqYes'
                IF    'Workflow' in ${ccr_data}    Select Value From Dropdown    ddlWorkflow    ${ccr_data}[Workflow]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        ELSE IF    '${decision}'=='rdoDefer'
            IF    'ScheduleDate' in ${ccr_data}
                Click Calendar Icon In Vlms    ${icon.change.assess.ccr_owner.calendar}
                Select Target Date    ${ccr_data}[DateType]    WebDateChooser2    WebDateChooser2_DrpPnl_Calendar1_506    WebDateChooser2_DrpPnl_Calendar1_504    ${ccr_data}[Year]    ${ccr_data}[Month]    ${ccr_data}[Date]
            END
            IF    'FrequencyAlert' in ${ccr_data}    Enter Text In Mandatory Fields    Alert    ${ccr_data}[FrequencyAlert]
            IF    'FrequencyType' in ${ccr_data}    Select Value From Dropdown    ddlFrequencyType    ${ccr_data}[FrequencyType] 
            Wait Until Progressbar With IFrame    ${LONG_WAIT}  
        ELSE IF    '${decision}'=='rdoNeedInfo'
            Select Value For Radio Button    Decision    ${decision}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE IF    '${decision}'=='doReject'
            Select Value For Radio Button    Decision    ${decision}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF    'Comments' in ${ccr_data}    Enter Text In Mandatory Fields    Comments    ${ccr_data}[Comments]
        ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    ${ccr_data}[Button]
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    IF    '${status}' == 'False'    Javascript Click    ${button.newsubmit/reset}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign    ${username}    ${userpassword}    Submit    Assess
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${ccr_data}[AssessmentDecision]'=='rdoNeedInfo'
            ${EXPECTED_MESSAGE}    Set Variable    CCR ${CCR_NO} has been assessed and and More Information Required for CCR Owner
            Set Test Variable    ${EXPECTED_MESSAGE}
        END
    END

Navigate To Select Initiated CCR Page And Select Value
    [Arguments]    ${ccr_no}
    [Documentation]    This keyword is used to provide more info to ccr owner
    Navigate To Module Tab    Change    Initiate    CCR    Select Initiated CCR    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${ccr_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Providing More Information TO CCR Owner
    [Arguments]    ${ccr_data}    ${ccr_no}
    [Documentation]    This keyword is used to provide more info to ccr owner
    Navigate To Select Initiated CCR Page And Select value    ${ccr_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
    Scroll To Element    ${button.universal.submit}
    Enter Text In Mandatory Fields    Comments    ${ccr_data}[More_Info_Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit   
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    More Information Provided for CCR ${ccr_no}    ${ccr_data}[SucessMessageOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Re-Initiate CCR Rejected by CCR Owner And Route to Approval
    [Arguments]    ${ccr_data_Accept}    ${CCR_NO}
    [Documentation]    This keyword is used to provide more info to ccr owner
    Navigate To Select Initiated CCR Page And Select Value    ${CCR_NO}
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
    Scroll To Element    ${button.universal.submit}
    Enter Text In Mandatory Fields    Comments    ${ccr_data_Accept}[Re-Initiate_Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot   
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    CCR ${CCR_NO} has been re-initiated    ${ccr_data_Accept}[SucessMessageOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To CCR Owner Page And Select Value    ${CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Decision Details In CCR Owner Assessment    ${ccr_data_Accept}    ${USER}    ${USER_PASSWORD}    ${CCR_NO}

Terminating The CCR
    [Arguments]    ${ccr_data}
    Navigate To Module Tab    Change    Edit    CCR    Select CCR to Edit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${Approved_CCR_Exist}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.approved.ccr.value}    ${SHORT_WAIT}
    IF    '${Approved_CCR_Exist}'=='True'
        Click Element In VLMS     ${label.approved.ccr.value}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        wait until time    1
        Wait Until Element Is Visible    (${label.ccr.edit.approved.ccr})[last()]    ${MEDIUM_WAIT}
        Click Element In VLMS    (${label.ccr.edit.approved.ccr})[last()]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Route CCR Termination Request TO Approval   ${ccr_data}
        Navigate To Approve CCR Termination    ${TERMINATE_CCR_NO}
        Approve The CCR Termination Request    ${ccr_data}
    END
    ${Edit_CCR_Exist}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.edit.ccr.value}    ${SHORT_WAIT}
    IF    '${Edit_CCR_Exist}'=='True'
        Click Element In VLMS     ${label.edit.ccr.value}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        wait until time    1
        Wait Until Element Is Visible    ${label.ccr.edit.wip.ccr}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${label.ccr.edit.wip.ccr}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Route CCR Termination Request TO Approval   ${ccr_data}
        Navigate To Approve CCR Termination    ${TERMINATE_CCR_NO}
        Approve The CCR Termination Request    ${ccr_data}
    END
    ${Pre-Approved_CCR}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.pre-approved.ccr.value}    ${SHORT_WAIT}
    IF    '${Pre-Approved_CCR}'=='True'
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${label.pre-approved.ccr.value}
        IF    '${status}' == 'False'    Javascript Click    ${label.pre-approved.ccr.value}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        wait until time    1
        Wait Until Element Is Visible    ${label.ccr.edit.pre_approved.ccr}    ${MEDIUM_WAIT}
        Click Element In VLMS    (${label.ccr.edit.pre_approved.ccr})[last()]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Route CCR Termination Request TO Approval   ${ccr_data}
        Navigate To Approve CCR Termination    ${TERMINATE_CCR_NO}
        Approve The CCR Termination Request    ${ccr_data}
    END

Route CCR Termination Request TO Approval
    [Arguments]    ${ccr_data}    
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.ccr.edit.ccr.no}    ${MEDIUM_WAIT}
    ${TERMINATE_CCR_NO}    Get Text    ${label.ccr.edit.ccr.no}
    Set Suite Variable    ${TERMINATE_CCR_NO}
    Select Value For Radio Button    rdbTypeTerminate    ${ccr_data}[CCR_Terminate/Edit]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
    Scroll To Element    ${button.universal.submit}  
    Select Value From Dropdown    ddlWorkFlow    ${ccr_data}[Workflow]   
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlWorkflowTransfer    ${ccr_data}[CCR_Approval]     
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments   ${ccr_data}[Terminate_Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Verify Confirmation Popup    Pre-Approved CCR ${TERMINATE_CCR_NO} has been routed for Termination Approval    ${ccr_data}[SucessMessageOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Approve CCR Termination
    [Documentation]    This keyword is used to navigate to ccr termination page
    [Arguments]    ${TERMINATE_CCR_NO}   
    Navigate To Module Tab    Change    Approve    CCR Termination    Select CCR Termination Request to Approve
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${TERMINATE_CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Approve The CCR Termination Request
    [Documentation]    This keyword is used to approve the ccr termination request
    [Arguments]    ${ccr_data}    
    Wait Until Element Is Visible     ${button.universal.accept}   ${MEDIUM_WAIT}
    Scroll To Element    ${button.universal.accept}
    Click Button In VLMS    Accept
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    CCR Termination Approve has been accepted    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
    Scroll To Element    ${button.universal.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    rdoApprovalYes    ${ccr_data}[Termination_Approval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    CCR Termination Request for CCR ${TERMINATE_CCR_NO} has been approved    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Plan Implementation Page 
    [Arguments]    ${ccr_number}
    [Documentation]    This keyword is used to navigate to Plan Implementation Page
    Unselect Frame
    wait until time    2
    Aprroved CCR Ready For Routing     ${ccr_number}

Navigate To CCR Closure Page And Select Value   
    [Documentation]    This keyword is used to naviagate to ccr closure page
    [Arguments]    ${CCR_NO}
    Navigate To Module Tab    Change    Approve    CCR Closure    Select CCR for Closure Approval    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To CCR Closure Page And Approve
    [Arguments]    ${ccr_data}    ${CCR_NO}
    [Documentation]    This keyword is used to navigate to Plan Implementation Page
    Unselect Frame
    wait until time    2
    Navigate To CCR Closure Page And Select Value   ${CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${submit_button}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.universal.accept}    ${MEDIUM_WAIT}
    IF    '${submit_button}'=='True'
        Scroll To Element    ${button.universal.accept}
        wait until time    1
        Click Accept Button And Accept The Popup    CCR Closure Approve has been accepted 
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Scroll To Element    ${button.universal.submit}
        wait until time    1
    END
    Scroll To Element    ${button.universal.submit}
    wait until time    1
    Select Value For Radio Button    rdoApprovalYes    ${ccr_data}[CCR_Approval_Y]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${button.universal.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    CCR Termination Request for CCR ${CCR_NO} has been approved    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To The CCR Closure Page, Transfer The Task, And Reject It
    [Arguments]    ${ccr_data}    ${CCR_NO}
    [Documentation]    This keyword is used to navigate to Plan Implementation Page
    Unselect Frame
    wait until time    2
    Navigate To CCR Closure Page And Select Value    ${CCR_NO}
    ${submit_button}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.universal.accept}    ${MEDIUM_WAIT}
    IF    '${submit_button}'=='True'
        Scroll To Element    ${button.universal.accept}
        wait until time    1
        Click Accept Button And Accept The Popup    CCR Closure Approve has been accepted 
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Scroll To Element    ${button.universal.submit}
        wait until time    1
    END
    Select Value For Radio Button    rbtnTransferYes    ${ccr_data}[CCR_Approval_Tranfer]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlTransferto    ${TRANSFER_USER}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${button.universal.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    task has been transferred    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application
    Reject The Transferred CCR Closure Approval    ${ccr_data}    ${CCR_NO}

Reject The Transferred CCR Closure Approval
    [Documentation]    This keyword is used to reject the CCR Closure Approval
    [Arguments]    ${ccr_data}    ${CCR_NO}     
    Login To VLMS Application    ${BASE_URL}    ${TRANSFER_USER}    ${TRANSFER_USER_PASSWORD}
    Navigate To CCR Closure Page And Select Value    ${CCR_NO}
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
    Scroll To Element    ${button.universal.submit}
    Select Value For Radio Button    rbtnTransferYes    ${ccr_data}[Accept_Transferred_Task]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${button.universal.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    CCR Termination Request for CCR ${CCR_NO} has been approved    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
  
Navigate To Plan Author Implementation Page
    [Arguments]    ${ccr_number}
    [Documentation]    This keyword is used to navigate to Plan Implementation Page
    Unselect Frame
    Navigate To Module Tab    Content    Author    Impacted Content Library    Select Content Library to Maintain    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${ccr_number}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Impacted Content Library Page
    [Arguments]    ${ccr_number}
    [Documentation]    This keyword is used to navigate to Plan Implementation Page
    Unselect Frame
    Navigate To Module Tab    Change    Plan    Implementation Items    Select CCR to Implement    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${ccr_number}    
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select And Enter Details In Impact Analysis Requirements Page
    [Arguments]    ${ccr_data}    ${selectedccr_no}=None
    [Documentation]    This keyword is used to select the fields in Impact Analaysis Requirements page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${link.ccr.intitiate.entity.selecteddocument.select}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${link.ccr.intitiate.entity.selecteddocument.select}
    Unselect Frame
    #Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Impact Analysis Requirements Page
    IF   'TypeOfChangeImpact' in ${ccr_data}    Select Value For Radio Button    grpCCR    ${ccr_data}[TypeOfChangeImpact]
    #Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${rtm_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${dropdown.ccr.initiate.select.rtm}    ${SHORT_WAIT}
    IF    '${rtm_status}'=='True'    Select Dropdown Value With Partial Text    select2-ddlRTM-container    ${ccr_data}[RTM]
    #Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF   'NewContentLibrary' in ${ccr_data}    Select Value For Radio Button    grpTestFunctionReq    ${ccr_data}[NewContentLibrary]
    IF    '${selectedccr_no}'=='None'
        Select Requirement Checkboxes From Impact Analysis Requirements Page    ${ccr_data}
        wait until time    5
        unselect frame
        Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}
        Select Frame   ${iframe.library_frame.screen}
        wait until time    5
        Scroll Till Element Is Visible    //input[@value="Save and Close"]
        #Scroll Element Into View    //input[@value="Save and Close"]
        Click Button In VLMS    Save and Close
        Verify Success Message    Updated Successfully    btnMessageOk
        #Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Unselect Frame
        Select Frame    ${iframe.framecontent}
    ELSE
        Verify Selected Requirements Status And Tooltip    ${selectedccr_no}    ${ccr_data}
    END

Verify Selected Requirements Status And Tooltip
    [Arguments]    ${selectedccr_no}    ${ccr_data}
    [Documentation]    This keyword is used to Verify the selected requirements checkbox status and CCR Number in the tooltip
    @{doc_names}    Split String    ${ccr_data}[ImpactAnalysisRequirmentDocuments]   ,
    FOR    ${key}    IN    @{doc_names}
        ${checkbox.change.initiate.select.frs.newcheckbox_status}    Update Dynamic Value    ${checkbox.change.initiate.select.frs.checkbox_status}    ${key}
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${checkbox.change.initiate.select.frs.newcheckbox_status}    ${MEDIUM_WAIT}    ${key} checkbox is not displayied in the disabled status after waiting for ${MEDIUM_WAIT} seconds
        IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        ${label.change.ccr.select.frs.newselected_document}    Update Dynamic Value    ${label.change.ccr.select.frs.selected_document}    ${key}
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.change.ccr.select.frs.newselected_document}    ${MEDIUM_WAIT}
        Run Keyword And Continue On Failure    Mouse Over    ${label.change.ccr.select.frs.newselected_document}
        ${selected_ccr}    Get Element Attribute    ${label.change.ccr.select.frs.newselected_document}    title
        IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        Run Keyword And Continue On Failure    Should Contain    ${selected_ccr}    ${selectedccr_no}
    END
    ${actual_result}    Set Variable    ${selected_ccr} is displayed in the tooltip
    ${expected_result}    Set Variable    ${selectedccr_no} should be displayed in the tooltip
    # Log Actual And Expected Results    ${actual_result}    ${expected_result}

Select Requirement Checkboxes From Impact Analysis Requirements Page
    [Arguments]    ${ccr_data}
    [Documentation]    This keyword is used to select the required documents from the Table on Impact Analysis Requirements page.
    #Wait Until Progressbar With IFrame    ${LONG_WAIT}
    @{doc_names}    Split String    ${ccr_data}[ImpactAnalysisRequirmentDocuments]   ,
    FOR    ${key}    IN    @{doc_names}
        ${checkbox.change.initiate.select.frs.newcheckbox}    Update Dynamic Value    ${checkbox.change.initiate.select.frs.checkbox}    ${key}
        Wait Until Element Is Visible    ${checkbox.change.initiate.select.frs.newcheckbox}    ${MEDIUM_WAIT}    ${key} is not displaying after waiting for ${MEDIUM_WAIT} seconds
        Scroll Element Into View    ${checkbox.change.initiate.select.frs.newcheckbox}
        Wait Until Time    2
        Click Element In VLMS    ${checkbox.change.initiate.select.frs.newcheckbox}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        # ${status}    Run Keyword And Return Status    Checkbox Should Be Selected    ${checkbox.change.initiate.select.frs.newcheckbox}
        # IF    '${status}'=='False'
        #     #Wait Until Progressbar With IFrame    ${LONG_WAIT}
        #     ${status}    Run Keyword And Return Status    Click Element In VLMS    ${checkbox.change.initiate.select.frs.newcheckbox}
        #     IF    '${status}' == 'False'    Javascript Click    ${checkbox.change.initiate.select.frs.newcheckbox}
        # END
        ${SELECTED_REQ_DOC}    Set Variable    ${key}
        Set Suite Variable    ${SELECTED_REQ_DOC}
    END

Verify Plan Implementation Items Page
    [Documentation]    This keyword is used to Verify the Plan Implementation Items page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Plan Implementation Items
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Plan Implementation Items page is not visible after waiting for ${MEDIUM_WAIT} seconds

Navigate To Develop Maintain Deliverable Page
    [Documentation]    This keyword is used to navigate to the Develop Maintain Deliverable page by selecting the document in Impacted Deliverables page
    Unselect Frame
    Navigate To Module Tab    Content    Author    Impacted Deliverable    Select Deliverable to Maintain
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${FRS_DOCUMENT_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Develop Maintain Deliverable Page With Document Number
    [Documentation]    This keyword is used to navigate to the Develop Maintain Deliverable page by selecting the document in Impacted Deliverables page
    [Arguments]    ${DOC_NO}
    Unselect Frame
    Navigate To Module Tab    Content    Author    Impacted Deliverable    Select Deliverable to Maintain
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${DOC_NO}    
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Values For The Text Fields Under Deliverable Section
    [Arguments]    ${row_number}    ${locator}    ${text}=None
    [Documentation]    This keyword is used to enter the text for the fields under Deliverables section
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${row_number}    Convert To String    ${row_number}
    ${locator_new}    Update Dynamic Value    ${locator}    ${row_number}
    Wait Until Element Is Visible    ${locator_new}   ${LONG_WAIT}    ${locator} is not displayed after waiting for ${MEDIUM_WAIT} seconds
    Double Click Element    ${locator_new}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${text}'!='None'
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${textbox.content.author.impacteddeliverables.deliverables}    ${SHORT_WAIT}
        IF    '${status}'=='False'    Double Click Element    ${locator_new}
        Click Element In VLMS    ${textbox.content.author.impacteddeliverables.deliverables}
        Clear Element Text    ${textbox.content.author.impacteddeliverables.deliverables}
        Input Text    ${textbox.content.author.impacteddeliverables.deliverables}   ${text}
    END

Select Values For The Fields Under Deliverable Section
    [Arguments]    ${rowno}    ${dropdownno}    ${dropdown_value}=None
    [Documentation]    This keyword is used to select values for dropdowns under Deliverables section
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${dropdown_value}'!='None'
        ${dropdown.content.author.impacteddeliverables.deliverables.newfields}    Update Dynamic Value    (${dropdown.content.author.impacteddeliverables.deliverables.cols.fields})[${dropdownno}]    ${rowno}
        ${dropdownelement}    Update Dynamic Value    (${dropdown.content.author.impacteddeliverables.deliverables.cols})[${dropdownno}]    ${rowno}
        Wait Until Element Is Visible    ${dropdownelement}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${dropdownelement}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${dropdown.content.author.impacteddeliverables.deliverables.newfields}    ${MEDIUM_WAIT}
        Set Focus To Element    ${dropdown.content.author.impacteddeliverables.deliverables.newfields}
        Double Click Element    ${dropdown.content.author.impacteddeliverables.deliverables.newfields}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${dropdown.content.author.impacteddeliverables.newdeliverables}    Update Dynamic Value    ${dropdown.content.author.impacteddeliverables.deliverables}    ${rowno}
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${dropdown.content.author.impacteddeliverables.newdeliverables}    ${SHORT_WAIT}
        IF    '${status}'=='False'    Double Click Element    ${dropdown.content.author.impacteddeliverables.deliverables.newfields}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${dropdown.content.author.impacteddeliverables.newdeliverables}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${dropdown.content.author.impacteddeliverables.newdeliverables}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${dropdown.content.author.impacteddeliverables.deliverables.newvalues}    Update Dynamic Values    ${dropdown.content.author.impacteddeliverables.deliverables.values}   ${rowno}    ${dropdown_value}
        Wait Until Element Is Visible    ${dropdown.content.author.impacteddeliverables.deliverables.newvalues}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${dropdown.content.author.impacteddeliverables.deliverables.newvalues}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Add/Update Content In Deliverable Table
    [Arguments]    ${ccr_data}    ${function}
    [Documentation]    This keyword is used to add rows and edit the content in Deliverables table.
    @{values}    Split String    ${ccr_data}[URS]   |
    ${rows}    Get Length    ${values}
    FOR    ${row}    IN RANGE    1    ${rows}+1
        ${newrow}    Evaluate    ${row}-1
        ${newrow}    Convert To String    ${newrow}
        ${row}    Convert To String    ${row}
        ${row_values}    Split String    ${values}[${newrow}]    ,
        IF    '${function}'=='Update'   Enter Details In Deliverable Table    ${row_values}    ${newrow}
        IF    '${function}'=='Add'
            ${row_count}    Add/Insert A Row In The Table    0    Add
            ${TOTALROWS}    Set Variable    ${row_count}
            Set Suite Variable    ${TOTALROWS}
            ${add_row}    Evaluate    ${TOTALROWS}-1
            ${add_row}    Convert To String    ${add_row}
            Enter Details In Deliverable Table    ${row_values}    ${add_row}
        END
    END

Enter Details In Deliverable Table
    [Arguments]    ${row_values}    ${row}
    [Documentation]    This keyword is used to enter details for the deliverable table
    ${urs}    Set Variable    ${row_values}[0]
    ${urs_description}    Set Variable    ${row_values}[1]
    ${user_storyid}    Set Variable    ${row_values}[2]
    ${comments}    Set Variable    ${row_values}[3]
    # ${probability}    Set Variable    ${row_values}[4]
    # ${detectability}    Set Variable    ${row_values}[5]
    # ${impact}    Set Variable    ${row_values}[6]
    # ${processcondition}    Set Variable    ${row_values}[7]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Values For The Text Fields Under Deliverable Section    ${row}    (${textbox.content.author.impacteddeliverables.deliverables.fields})[2]   ${urs}
    Enter Values For The Text Fields Under Deliverable Section    ${row}     (${textbox.content.author.impacteddeliverables.deliverables.fields})[3]    ${urs_description}
    # Enter Values For The Text Fields Under Deliverable Section    ${row}    (${textbox.content.author.impacteddeliverables.deliverables.fields})[4]   ${user_storyid}
    # Enter Values For The Text Fields Under Deliverable Section    ${row}    (${textbox.content.author.impacteddeliverables.deliverables.fields})[5]   ${comments}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # Select Values For The Fields Under Deliverable Section    ${row}    1    ${severity}
    # Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # Select Values For The Fields Under Deliverable Section    ${row}    2    ${probability}
    # Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # Select Values For The Fields Under Deliverable Section    ${row}    3    ${detectability}
    # Select Values For The Fields Under Deliverable Section    ${row}    4    ${impact}
    # Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${link.content.author.impacteddeliverables.deliverables.processcondition}    ${SHORT_WAIT}
    # IF    '${status}'=='True'
    #     Wait Until Progressbar With IFrame    ${LONG_WAIT}
    #     Wait Until Element Is Visible    ${link.content.author.impacteddeliverables.deliverables.processcondition}    ${MEDIUM_WAIT}
    #     Click Element In VLMS    ${link.content.author.impacteddeliverables.deliverables.processcondition}
    #     ${processcondition}    Remove String    ${processcondition}    [    ]
    #     @{conditions}    Split String    ${processcondition}   -
    #     FOR    ${key}    IN    @{conditions}
    #         Wait Until Progressbar With IFrame    ${LONG_WAIT}
    #         ${checkbox.content.author.impacteddeliverables.deliverables.newprocesscondition}    Update Dynamic Value    ${checkbox.content.author.impacteddeliverables.deliverables.processcondition}    ${key}
    #         Select Checkbox    ${checkbox.content.author.impacteddeliverables.deliverables.newprocesscondition}
    #     END
    #     ${button.content.author.impacteddeliverables.deliverables.newprocesscondition}    Update Dynamic Value    ${button.notification.ok/cancel}    btnSaveRef
    #     Wait Until Progressbar With IFrame    ${LONG_WAIT}
    #     Wait Until Element Is Visible    ${button.content.author.impacteddeliverables.deliverables.newprocesscondition}    ${MEDIUM_WAIT}
    #     Click Element In VLMS    ${button.content.author.impacteddeliverables.deliverables.newprocesscondition}
    # END

Enter Deliverable Details For Table2
    [Arguments]    ${ccr_update_data}    ${ccr_add_data}
    [Documentation]    This keyword is used to add and delete rows in Table2
    Add/Update Content In Deliverable Table    ${ccr_update_data}    Update
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Add/Update Content In Deliverable Table    ${ccr_add_data}    Add
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Update Deliverable Details In Table1 And Table2
    [Arguments]    ${ccr_update_data}    ${ccr_add_data}    ${ccr2_update_data}
    [Documentation]    This keyword is used to update data and add/delete rows in Table1 and Table2.
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Develop Maintain Deliverable
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Develop Maintain Deliverable page is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${content.plan.impacteddeliverables.newdeliverables}    Update Dynamic Value    ${label.section}    Deliverables
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${content.plan.impacteddeliverables.newdeliverables}    ${MEDIUM_WAIT}
    Select Value For Radio Button    grpReq    rbtnImpactedReq
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Add/Update Content In Deliverable Table    ${ccr_update_data}    Update
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Add/Update Content In Deliverable Table    ${ccr_add_data}    Add
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${TOTALROWS}    Convert To String    ${TOTALROWS}
    Delete A Row From The Table    ${TOTALROWS}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # Wait Until Element Is Visible    ${button.content.author.deliverables.impactdeliveriables.table2}    ${MEDIUM_WAIT}
    # Click Element In VLMS    ${button.content.author.deliverables.impactdeliveriables.table2}
    # ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.content.author.content_library.create.content_table.rows}    ${SHORT_WAIT}
    # IF    '${status}'=='True'
    #     Enter Deliverable Details For Table2    ${ccr2_update_data}    ${ccr_add_data}
    #     ${TOTALROWS}    Convert To String    ${TOTALROWS}
    #     Delete A Row From The Table    ${TOTALROWS}
    # END
    ${button.content.plan.impacteddeliverables.deliverables.newsave}    Update Dynamic Value    ${button.common.name}    btnSave
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.content.plan.impacteddeliverables.deliverables.newsave}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.content.plan.impacteddeliverables.deliverables.newsave}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.notification.newok/cancel}    Update Dynamic Value    ${button.notification.ok/cancel}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.notification.newok/cancel}    ${MEDIUM_WAIT}    btnMessageOk is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.notification.newok/cancel}
    IF    '${status}' == 'False'    Javascript Click    ${button.notification.newok/cancel}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Submit Deliverables
    [Arguments]    ${username}    ${password}
    [Documentation]    This keyword is used to submit and Verify the changes in the devlop maintian deliverables page.
    ${label.module.tab.content.newpage}    Update Dynamic Value    ${label.module.tab.content.page}    Develop Maintain Deliverable
    Wait Until Element Is Visible    ${label.module.tab.content.newpage}    ${MEDIUM_WAIT}    Develop Maintain Deliverable is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${button.content.plan.impacteddeliverables.deliverables.newsubmit}    Update Dynamic Value    ${button.common.name}    btnSubmit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.content.plan.impacteddeliverables.deliverables.newsubmit}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.content.plan.impacteddeliverables.deliverables.newsubmit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.success_alert.ok}
    Click Element In VLMS    ${button.success_alert.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Document Under Completed Deliverable Section
    [Documentation]    This keyword is used to Verify the document under completed deliverables section
    ${label.module.tab.content.newpage}    Update Dynamic Value    ${label.module.tab.content.page}    Select Deliverable to Maintain
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.module.tab.content.newpage}    ${MEDIUM_WAIT}    Select Deliverable to Maintain is not visible after waiting for ${MEDIUM_WAIT} seconds
    Run Keyword And Continue On Failure    Select The Section    Completed Deliverables
    ${link.content.selecteddeliverabletomaintain.newcompleteddeliverable}    Update Dynamic Value    ${link.content.selecteddeliverabletomaintain.completeddeliverable}    ${FRS_DOCUMENT_NO}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${link.content.selecteddeliverabletomaintain.newcompleteddeliverable}    ${MEDIUM_WAIT}    ${FRS_DOCUMENT_NO} is not displayed under completed deliverables after waiting for ${MEDIUM_WAIT} seconds

Author Impacted Content Library
    [Documentation]    This keyword is used to Assign And Author Impacted Content Library
    [Arguments]   ${ccr_data}    ${CCR_NO}
    Navigate To Plan Implementation Page    ${CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${icon.ccr.impacted.content.library}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${icon.ccr.impacted.content.library}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible     ${button.ccr.assign.impacted.content.library}    ${MEDIUM_WAIT}
    Click Element In VLMS     ${button.ccr.assign.impacted.content.library}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible      ${checkbox.ccr.content.library.selet.all}    ${MEDIUM_WAIT} 
    Wait Until Element Is Visible    ${label.ccr.assign.content.library}    ${MEDIUM_WAIT}
    ${Content_Library_Entity}    Get Text     ${label.ccr.assign.content.library} 
    IF    'Assignment' in '${ccr_data}'    Select Value For Radio Button    rbtnassignMe    ${ccr_data}[Assignment]
    Wait Until Progressbar With IFrame    ${LONG_WAIT} 
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Element In VLMS      ${checkbox.ccr.content.library.selet.all}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit 
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Content Library document for ${Content_Library_Entity} has been assigned to ${USER}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Plan Author Implementation Page    ${CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.author.content.library.set.id}    ${MEDIUM_WAIT}
    ${Content_Library_Set_ID}    Get Text    ${label.author.content.library.set.id}
    Set Test Variable     ${Content_Library_Set_ID}
    Click Button In VLMS    Submit 
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Maintenance of ${Content_Library_Set_ID} Content Library document has been Updated
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Plan Implementation Page    ${CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.universal.submit}
    Wait Until Element Is Visible    ${label.impacted.content.library.status}    ${MEDIUM_WAIT}
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Logout From VLMS Application

Author Content And Impacted Deliverables
   [Documentation]    This keyword is used to Assign And Author Impacted Content Library
    [Arguments]   ${ccr_data}     ${ccr_update_data}    ${ccr_add_data}    ${table2_update_data}    ${CCR_NO}    ${CCR_OQ_Doc_NUMBER}    
    ${Content_type_ccr}    Split String    ${ccr_data}[Assign_Deliverable]    ,
    ${count}    Get Length    ${Content_type_ccr} 
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    FOR    ${key}    IN RANGE    ${count}
        ${Content_type}    Set Variable    ${Content_type_ccr}[${key}]
        IF    '${content_type}'=='Functional Requirement Specification'
            Navigate To Develop Maintain Deliverable Page With Document Number    ${CCR_FRS_Doc_NUMBER}
            Update Deliverable Details In Table1 And Table2    ${ccr_update_data}    ${ccr_add_data}    ${table2_update_data}
            Submit Deliverables    ${USER}    ${USER_PASSWORD}
        END
        IF    '${Content_type}'=='Operational Qualification'
            Navigate To Develop Maintain Deliverable Page With Document Number    ${CCR_OQ_Doc_NUMBER}
            Update Deliverable Details In Table1 And Table2    ${ccr_update_data}    ${ccr_add_data}    ${table2_update_data}
            Submit Deliverables    ${USER}    ${USER_PASSWORD}
        END
        IF    '${Content_type}'=='Impacted Content Library'
            Navigate To Plan Author Implementation Page    ${CCR_NO}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    ${label.author.content.library.set.id}    ${MEDIUM_WAIT}
            ${Content_Library_Set_ID}    Get Text    ${label.author.content.library.set.id}
            Set Test Variable     ${Content_Library_Set_ID}
            IF    'Review' in ${ccr_data}    Select Value From Dropdown    ddlRouteTo    ${ccr_data}[Review]
            Wait Until Progressbar With IFrame    ${LONG_WAIT} 
            Click Button In VLMS    Submit 
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${EXPECTED_MESSAGE}    Set Variable    Maintenance of ${Content_Library_Set_ID} Content Library document has been Updated
            Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
            IF    '${ccr_data}[Approval_Required]'=='rdoAppYes'
                Accept Review Content Library    ${ccr_data}
                Route Reviewed Maintain Content Library To Approval    ${ccr_data}
                Approve Impacted Content Library    ${ccr_data}
            END      
        END
        IF    '${content_type}'=='Change Control Validation Summary'
            Add CCVS Content To The Document    ${ccvs_no}
            Navigate To Module Tab    Content    Author    Document    Select Document to Author    True
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Search And Select The Value From The Section     ${ccvs_no}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Set Global Variable    ${ccvs_no}    
    
Approve Impacted Document
    [Arguments]    ${username}    ${password}    ${document_id}    ${entity}    ${updated_data}
    [Documentation]    This keyword is used to approve the document
    ${button.mytasks.document.newapprovedocument}    Update Dynamic Value    ${button.common.name}    btnAccept
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.mytasks.document.newapprovedocument}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.mytasks.document.newapprovedocument}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Success Message    Approve Authoring has been accepted    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select The Section    Approve Document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.mytasks.document.newapproval}    Update Dynamic Value    ${button.notification.ok/cancel}    rdoApprovalYes
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.mytasks.document.newapproval}    ${MEDIUM_WAIT}
    Select Value For Radio Button    Approval    rdoApprovalYes
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select The Section    Additional Information
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Impacted Documents
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${icon.mytasks.document.approvedocument.impacteddocument}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${icon.mytasks.document.approvedocument.impacteddocument}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Content In Maintain Deliverable Page    ${updated_data}[URS]    ${SELECTED_REQ_DOC}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.mytasks.document.approvedocument.newsubmit}    Update Dynamic Value    ${button.common.name}    btnSubmit
    Wait Until Element Is Visible    ${button.mytasks.document.approvedocument.newsubmit}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.mytasks.document.approvedocument.newsubmit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${modifiedentity}    Remove String    ${entity}    [    ]
    ${entity}    Replace String    ${modifiedentity}    **    ${SPACE}-${SPACE}
    ${EXPECTED_MESSAGE}    Set Variable    Change Control Validation Summary Report document ${document_id} for ${entity} has been Approved
    Set Test Variable    ${EXPECTED_MESSAGE}

Verify Content In Maintain Deliverable Page
    [Arguments]    ${impacteddata}    ${doc}
    [Documentation]    This keyword is used to Verify the updated details for the document
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.library_frame.screen}
    @{impactednewdata}    Split String    ${impacteddata}    ,
    FOR    ${element}    IN    @{impactednewdata}
        IF    '${element}'!='None'
            ${label.mytasks.approvaldocument.impacteddocument.newmaintaindeliverables}    Update Dynamic Values    ${label.mytasks.approvaldocument.impacteddocument.maintaindeliverables}    ${doc}    ${element}
            ${label.mytasks.approvaldocument.impacteddocument.newmaintaindeliverables.newseverity}    Update Dynamic Values    ${label.mytasks.approvaldocument.impacteddocument.maintaindeliverables.severity}    ${doc}    ${element}
            ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.mytasks.approvaldocument.impacteddocument.newmaintaindeliverables}    ${SHORT_WAIT}
            ${visibility}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.mytasks.approvaldocument.impacteddocument.newmaintaindeliverables.newseverity}    ${SHORT_WAIT}
            IF    '${status}'=='True' and '${visibility}'=='True'    Capture Allure Screenshot
        END
    END
    Unselect Frame
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.framecontent}

Prepare Implementation Items
    [Arguments]    ${ccr_data}    ${username}    ${password}    ${PREVIOUS_CCR_NO}
    [Documentation]    This keyword is used to prepare Plan Implementation Items
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Plan Implementation Items Page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.universal.submit}
    IF    'Approval' in ${ccr_data}    Select Value For Radio Button    WFReqCCR    ${ccr_data}[Approval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.universal.submit}
    Wait Until Time    1
    IF    '${ccr_data}[Approval]'=='rdoApprovalReqYes'
        IF    'Workflow' in ${ccr_data}    Select Value From Dropdown    ddlWorkFlow    ${ccr_data}[Workflow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Comments' in ${ccr_data}    Enter Text In Mandatory Fields    Comments    ${ccr_data}[Comments]
    ${button.change.plan.implementationitems.newsubmit}    Update Dynamic Value    ${button.common.name}    btnSubmit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.change.plan.implementationitems.newsubmit}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.change.plan.implementationitems.newsubmit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Implementation Items for CCR ${PREVIOUS_CCR_NO} have been prepared
    Set Test Variable    ${EXPECTED_MESSAGE}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Submit CCR Ready For Routing
    [Arguments]    ${ccr_data}    ${username}    ${password}    ${PREVIOUS_CCR_NO}
    [Documentation]    This Keyword is used to submit in ccr ready for routing page
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Approved CCR Ready for Routing
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Approved CCR Ready for Routing page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'Comments' in ${ccr_data}    Enter Text In Mandatory Fields    Comments    ${ccr_data}[Comments]
    ${button.change.plan.implementationitems.ccrreadyforrouting.newsubmit}    Update Dynamic Value    ${button.common.name}    btnSubmit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.change.plan.implementationitems.ccrreadyforrouting.newsubmit}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.change.plan.implementationitems.ccrreadyforrouting.newsubmit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}   Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Implementation Items for CCR ${PREVIOUS_CCR_NO} have been completed
    Set Test Variable    ${EXPECTED_MESSAGE}

Route CCR Implementation To Approval
    [Arguments]    ${ccr_data}    ${username}    ${password}    ${PREVIOUS_CCR_NO}
    [Documentation]    This Keyword is used to Route CCR Implementation To Approval
    Navigate To Plan Implementation Page    ${PREVIOUS_CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.universal.submit}
    Wait Until Time    1
    IF    '${ccr_data}[Route_CCR_for]'=='Approval'
        Scroll To Element    ${button.universal.submit}
        Select Value From Dropdown    ddlWorkflowTransfer    ${ccr_data}[Route_CCR_for]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Comments' in ${ccr_data}    Enter Text In Mandatory Fields    Comments    ${ccr_data}[Comments]
    ${button.change.plan.implementationitems.ccrreadyforrouting.newsubmit}    Update Dynamic Value    ${button.common.name}    btnSubmit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.change.plan.implementationitems.ccrreadyforrouting.newsubmit}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.change.plan.implementationitems.ccrreadyforrouting.newsubmit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}   Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Approved CCR ${PREVIOUS_CCR_NO} has been routed for CCR Closure approval
    Set Test Variable    ${EXPECTED_MESSAGE}

Add CCVS Content To The Document
    [Arguments]    ${ccvs_no}
    [Documentation]    This keyword is used to navigate to the additional inforamtion section in approve document page
    Navigate To Module Tab    Content    Author    Document    Select Document to Author
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${ccvs_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Icon From Plugins Tab    ${ccvs_no}    CCVS
    Handle Alert    ACCEPT
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Author Document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.submit.universal}    ${MEDIUM_WAIT}
    Wait Until Time    2
    Scroll To Element    ${button.submit.universal}
    # Wait Until Element Is Visible    ${button.verify_mapping}    ${MEDIUM_WAIT}
    # Click Element In VLMS    ${button.verify_mapping}
    # Verify Confirmation Popup    Auto mapping has been initiated    btnMessageOk
    # Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select The Section    Additional Information
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Assign Impacted Deliverables
    # robocop: disable=too-long-keyword
    [Arguments]    ${ccr_data}    ${username}    ${userpassword}    ${contenttype}    ${PREVIOUS_CCR_NO}    ${assign_doc_data}=None
    [Documentation]    This keyword is used to assign impacted deliverables
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Plan Implementation Items
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Plan Implementation Items page is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    //label[@for="rbtnlstCcDeliverableProject_1"]    ${SHORT_WAIT}    Entity is not displayed under Authoring table after waiting for ${MEDIUM_WAIT} seconds
    IF    '${status}' == 'True'
        Click Element In VLMS    //label[@for="rbtnlstCcDeliverableProject_0"]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    //label[@for="rbtnlstCcDeliverableProject_1"]    ${MEDIUM_WAIT}
        Click Element In VLMS    //label[@for="rbtnlstCcDeliverableProject_1"]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    //input[@id="btnAssignProject"]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${EXPECTED_MESSAGE}    Set Variable    Implementation Items for CCR ${PREVIOUS_CCR_NO} are triggered through Change Control
        Verify Confirmation Popup    ${EXPECTED_MESSAGE}    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    ${label.change.plan.implementationitems.authoring.newentity}    Update Dynamic Value    ${label.change.plan.implementationitems.authoring.entity}    grvDevelopment_ctl02_lblEntityValue
    Wait Until Element Is Visible    ${label.change.plan.implementationitems.authoring.newentity}    ${MEDIUM_WAIT}    Entity is not displayed under Authoring table after waiting for ${MEDIUM_WAIT} seconds
    ${entity}    Get Text    ${label.change.plan.implementationitems.authoring.newentity}
    ${label.change.plan.implementationitems.authoring.newcontenttype}    Update Dynamic Value    ${label.change.plan.implementationitems.authoring.entity}    grvDevelopment_ctl02_lblValidationType
    Wait Until Element Is Visible    ${label.change.plan.implementationitems.authoring.newcontenttype}    ${MEDIUM_WAIT}    Content Type is not displayed under Authoring table after waiting for ${MEDIUM_WAIT} seconds
    ${button.ccr.plan.implementaionpage.authoring.contenttype.newassign}    Update Dynamic Value    ${button.ccr.plan.implementaionpage.authoring.contenttype.assign}    ${contenttype}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.ccr.plan.implementaionpage.authoring.contenttype.newassign}
    Wait Until Element Is Visible    ${button.ccr.plan.implementaionpage.authoring.contenttype.newassign}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.ccr.plan.implementaionpage.authoring.contenttype.newassign}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF   '${contenttype}'=='Functional Requirement Specification'
        ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Assign Impacted Deliverables
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${LONG_WAIT}    Assign Impacted Deliverables page is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    'Requirement Type' in ${ccr_data}    Select Value For Radio Button    grpReq    ${ccr_data}[Requirement Type]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Assignment' in ${ccr_data}    Select Value For Radio Button    AssignType    ${ccr_data}[Assignment]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Comments' in ${ccr_data}    Enter Comments/Description    txtComments    ${ccr_data}[Comments]
        ${button.change.plan.implementationitems.newsubmit}    Update Dynamic Value    ${button.common.name}    btnSubmit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.change.plan.implementationitems.newsubmit}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${button.change.plan.implementationitems.newsubmit}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE IF    '${contenttype}'=='Change Control Validation Summary Report'
        ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Assign Document Authoring
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Assign Document Authoring page is not visible after waiting for ${MEDIUM_WAIT} seconds
        ${DOC_NO}    Enter Details In Assign Document Authoring    ${assign_doc_data}
        ${button.change.plan.implementationitems.newsubmit}    Update Dynamic Value    ${button.common.name}    btnSubmit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.change.plan.implementationitems.newsubmit}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${button.change.plan.implementationitems.newsubmit}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Set Suite Variable    ${DOC_NO}
    ELSE IF    '${ContentType}'=='Operational Qualification'
         ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Assign Impacted Deliverables
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${LONG_WAIT}    Assign Impacted Deliverables page is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    'Requirement Type' in ${ccr_data}    Select Value For Radio Button    grpReq    ${ccr_data}[Requirement Type]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Assignment' in ${ccr_data}    Select Value For Radio Button    AssignType    ${ccr_data}[Assignment]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Comments' in ${ccr_data}    Enter Comments/Description    txtComments    ${ccr_data}[Comments]
        ${button.change.plan.implementationitems.newsubmit}    Update Dynamic Value    ${button.common.name}    btnSubmit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.change.plan.implementationitems.newsubmit}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${button.change.plan.implementationitems.newsubmit}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Handle Electronic Sign    ${username}    ${userpassword}    Submit    Assign
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # ${user}    Replace String    ${LOGGEDIN_USER}    ${SPACE}\[    [
    # ${user}    Split String    ${user}    -
    # ${user}    Split String    ${user}[0]   ${SPACE}
    # ${user2}    Set Variable    ${user}[0] ${user}[1]${user}[2]
    # ${modifiedentity}    Remove String    ${entity}    [    ]
    # ${entity}    Split String    ${modifiedentity}    ${SPACE}
    # ${entity}    Set Variable    ${entity}[0] ${entity}[1] - ${entity}[2]
    # ${ENTITY_FORMAT}    Set Variable    ${entity}
    # Set Test Variable    ${ENTITY_FORMAT}
    IF    '${contenttype}'=='Functional Requirement Specification'
        ${EXPECTED_MESSAGE}    Set Variable    ${contenttype} document for ${entity} has been Assigned to  ${username}
    ELSE IF    '${contenttype}'=='Change Control Validation Summary Report'
        ${EXPECTED_MESSAGE}    Set Variable    ${contenttype} document authoring task ${DOC_NO} for ${entity} has been Assigned to  ${username}
    END
    Set Test Variable    ${EXPECTED_MESSAGE}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Add Documents Under Define Document Deliverables for System CCR
    [Arguments]    ${ccr_data}    ${ccr_entity}
    [Documentation]    This keyword is used to add the additional documents under Define Document Deliverables tab.
    ${index}    Set Variable    2
    ${splitted_execution_data}    Split String    ${ccr_data}[DocumentDeliverable]    |
    ${splitted_execution_data_count}    Get Length    ${splitted_execution_data}
    FOR    ${count}    IN RANGE    0    ${splitted_execution_data_count}
        ${execution_details}    Split String    ${splitted_execution_data}[${count}]    ,
        ${entity}    Set Variable    ${execution_details}[0]
        ${contenttype}    Set Variable    ${execution_details}[1]
        ${action}    Set Variable    ${execution_details}[2]
        ${documentNo}    Set Variable    ${execution_details}[3]
        ${reflectInTrace}    Set Variable    ${execution_details}[4]
        ${button.notification.newadd}    Update Dynamic Value    ${button.notification.ok/cancel}    btnAdddeliverables
        Wait Until Element Is Visible    ${button.notification.newadd}    ${MEDIUM_WAIT}
        Scroll Element Into View    ${button.notification.newadd}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${button.notification.newadd}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    "${entity}" == "Entity"
            IF    'Entity' in ${ccr_data}
                Select Dropdown Value With Partial Text    select2-grvValidatiotype_ctl0${index}_ddlENT-container    ${ccr_data}[Entity]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ELSE
                Select Dropdown Value With Partial Text    select2-grvValidatiotype_ctl0${index}_ddlENT-container    ${ccr_entity}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        ELSE IF    "${entity}" == "NewEntity"
            Select Dropdown Value With Partial Text    select2-grvValidatiotype_ctl0${index}_ddlENT-container    ${ccr_data}[NewEntity]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown    select2-grvValidatiotype_ctl0${index}_ddlVT-container    ${contenttype}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown    select2-grvValidatiotype_ctl0${index}_ddlAction-container    ${action}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${documentNo}' != 'None'
            Select Value From Dropdown with Last Value    grvValidatiotype_ctl0${index}_ddlValdocNo
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF    '${reflectInTrace}' != 'None'
            Select Value For Radio Button    grvValidatiotype$ctl0${index}$ReflectRtm    ${reflectInTrace}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        # Verify Additional Deliverables Under Defined Delivery Schedule    ${ccr_data}    ${index}
        ${index}    Evaluate    ${index}+1
    END
    Click Element In VLMS    ${button.content.initiate.ccr.additionaldeliverables.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Allows the CCR to Route for Review
    [Arguments]    ${ccr_data}    ${CCR_NO}    ${username}    ${userpassword}
    [Documentation]    This keyword is used to approve the ccr.
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    CCR Ready for Routing
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    CCR Ready for Routing page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'RouteBackToStakeholders' in ${ccr_data}
        Select Value For Radio Button    StakeHolders    ${ccr_data}[RouteBackToStakeholders]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${checkbox.select.routeback.selectstakeholder}    Update Dynamic Value    ${checkbox.select}    gvSelectStakeholder_ctl02_chkSelect
        IF    '${ccr_data}[RouteBackToStakeholders]'=='rdoSHYes'    Select Checkbox    ${checkbox.select.routeback.selectstakeholder}
    END
    IF    'RouteCCRfor' in ${ccr_data}    Select Value From Dropdown    ddlWorkflowTransfer    ${ccr_data}[RouteCCRfor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${ccr_data}    Enter Comments/Description    txtComments    ${ccr_data}[Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    CCR ${CCR_NO} has been accepted and routed for review
    Set Test Variable    ${EXPECTED_MESSAGE}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To CCR Review Page
    [Documentation]    This keyword is used to navigate to the Select CCR to Review page.
    Navigate To Module Tab    Change    Review    CCR    Select CCR to Review    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Accept and Approve CCR From Review Page
    [Arguments]    ${ccr_data}    ${username}    ${userpassword}    ${reason}
    [Documentation]    This Keyword is used to Accept CCR And review CCR from routed for approval
    Wait Until Element Is Visible    ${label.ccr.review.page}    ${MEDIUM_WAIT}    Accept CCR Assessment is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible    ${label.change.assess.ccr.select_ccr.accept_ccr.ccr_no}    ${MEDIUM_WAIT}    CCR No Assessment is not visible after waiting ${MEDIUM_WAIT} seconds
    ${ccr_no}    Get Text    ${label.change.assess.ccr.select_ccr.accept_ccr.ccr_no}
    ${expected_message}    Set Variable    Review CCR has been accepted    #CCR ${ccr_no} has been accepted.
    ${button.common.newbtn_name}    Update Dynamic Value    ${button.common.btn_name}    Accept
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.common.newbtn_name}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        Click Button In VLMS    Accept
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup   Review CCR has been accepted    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        #Search And Select The Value From The Section    ${ccr_no}
    END
    IF    'Transfer' in ${ccr_data}    Select Value For Radio Button    rbtntransfer    ${ccr_data}[Transfer]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.assign.authoring.peer_review_completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Approval?' in ${ccr_data}    Select Value For Radio Button    Approval    ${ccr_data}[Approval?]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    IF    '${status}' == 'False'    Javascript Click    ${button.newsubmit/reset}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit    ${reason}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    CCR ${CCR_NO} has been reviewed
    Set Test Variable    ${EXPECTED_MESSAGE}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Allows the CCR to Route for Approve
    [Arguments]    ${ccr_data}    ${CCR_NO}    ${username}    ${userpassword}
    [Documentation]    This keyword is used to approve the ccr.
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    CCR Ready for Routing
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    CCR Ready for Routing page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'RouteBackToStakeholders' in ${ccr_data}
        Select Value For Radio Button    StakeHolders    ${ccr_data}[RouteBackToStakeholders]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${checkbox.select.routeback.selectstakeholder}    Update Dynamic Value    ${checkbox.select}    gvSelectStakeholder_ctl02_chkSelect
        IF    '${ccr_data}[RouteBackToStakeholders]'=='rdoSHYes'    Select Checkbox    ${checkbox.select.routeback.selectstakeholder}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'RouteCCRfor' in ${ccr_data}    Select Value From Dropdown    ddlWorkflowTransfer    ${ccr_data}[RouteCCRfor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${ccr_data}    Enter Comments/Description    txtComments    ${ccr_data}[Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    CCR ${CCR_NO} has been routed for Approval
    Set Test Variable    ${EXPECTED_MESSAGE}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Approve CCR Page
    [Documentation]    This keyword is used to navigate to the approve CCR page
    Unselect Frame
    Navigate To Module Tab    Change    Approve    CCR    Select CCR to Approve    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Accept and Approve CCR From Approve Page
    [Arguments]    ${ccr_data}    ${username}    ${userpassword}
    [Documentation]    This Keyword is used to Accept CCR And Approve CCR from routed for approval
    Wait Until Element Is Visible    //span[contains(text(),"Accept Approve CCR")]|//span[contains(text(),"Approve CCR")]    ${MEDIUM_WAIT}    Accept CCR Assessment is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible    ${label.change.assess.ccr.select_ccr.accept_ccr.ccr_no}    ${MEDIUM_WAIT}    CCR No Assessment is not visible after waiting ${MEDIUM_WAIT} seconds
    ${ccr_no}    Get Text    ${label.change.assess.ccr.select_ccr.accept_ccr.ccr_no}
    ${expected_message}    Set Variable    Approve CCR has been accepted    #CCR ${ccr_no} has been accepted.
    ${button.common.newbtn_name}    Update Dynamic Value    ${button.common.btn_name}    Accept
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.common.newbtn_name}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        Click Button In VLMS    Accept
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup   ${expected_message}    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        #Search And Select The Value From The Section    ${ccr_no}
    END
    IF    'Transfer' in ${ccr_data}
        Select Value For Radio Button    rbtntransfer    ${ccr_data}[Transfer]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Approval' in ${ccr_data}    Select Value For Radio Button    Approval    ${ccr_data}[Approval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${ccr_data}    Enter Comments/Description    txtComments    ${ccr_data}[Comments]
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    IF    '${status}' == 'False'    Javascript Click    ${button.newsubmit/reset}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF   '${ccr_data}[Approval]'=='rdoApprovalNo'
        ${EXPECTED_MESSAGE}    Set Variable    CCR ${CCR_NO} has been rejected.
        Set Test Variable    ${EXPECTED_MESSAGE}
    ELSE
        ${EXPECTED_MESSAGE}    Set Variable    CCR ${CCR_NO} has been approved.
        Set Test Variable    ${EXPECTED_MESSAGE}
    END
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Edit CCR Page
    [Documentation]    This keyword is used to navigate to the edit CCR page
    Unselect Frame
    Navigate To Module Tab    Change    Edit    CCR    Select CCR to Edit    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Allows the CCR to Route Back to CCR Owner
    [Arguments]    ${ccr_data}    ${CCR_NO}    ${username}    ${userpassword}
    [Documentation]    This keyword is used to approve the ccr.
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    WIP CCR Owner Assessment
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    WIP CCR Owner Assessment page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'RouteBackToCreator' in ${ccr_data}
        Select Value For Radio Button    RouteImplementation    ${ccr_data}[RouteBackToCreator]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Comments' in ${ccr_data}    Enter Comments/Description    txtComments    ${ccr_data}[Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    CCR ${CCR_NO} has been edited
    Set Test Variable    ${EXPECTED_MESSAGE}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Allows the Route Back to Creator CCR to Route for Approve
    [Arguments]    ${ccr_data}    ${CCR_NO}    ${username}    ${userpassword}
    [Documentation]    This keyword is used to Allows the Route Back to Creator CCR to Route for Approve
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    CCR Ready for Routing
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    CCR Ready for Routing page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'RouteBackToStakeholders' in ${ccr_data}
        Select Value For Radio Button    StakeHolders    ${ccr_data}[RouteBackToStakeholders]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${checkbox.select.routeback.selectstakeholder}    Update Dynamic Value    ${checkbox.select}    gvSelectStakeholder_ctl02_chkSelect
        IF    '${ccr_data}[RouteBackToStakeholders]'=='rdoSHYes'    Select Checkbox    ${checkbox.select.routeback.selectstakeholder}
    END
    IF    'RouteCCRfor' in ${ccr_data}    Select Value From Dropdown    ddlWorkflowTransfer    ${ccr_data}[RouteCCRfor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${ccr_data}    Enter Comments/Description    txtComments    ${ccr_data}[Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    CCR Owner Assessment for ${CCR_NO} has been accepted and routed for approval
    Set Test Variable    ${EXPECTED_MESSAGE}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Reinitiate Rejected CCR to Route for Approve
    [Arguments]    ${ccr_data}    ${CCR_NO}    ${username}    ${userpassword}
    [Documentation]    This keyword is used to Allows the Route Back to Creator CCR to Route for Approve
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    CCR Owner Assessment for Rejected CCR
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    CCR Owner Assessment for Rejected CCR page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'RouteBackToStakeholders' in ${ccr_data}
        Select Value For Radio Button    StakeHolders    ${ccr_data}[RouteBackToStakeholders]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${checkbox.select.routeback.selectstakeholder}    Update Dynamic Value    ${checkbox.select}    gvSelectStakeholder_ctl02_chkSelect
        IF    '${ccr_data}[RouteBackToStakeholders]'=='rdoSHYes'    Select Checkbox    ${checkbox.select.routeback.selectstakeholder}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'RouteCCRfor' in ${ccr_data}    Select Value From Dropdown    ddlWorkflowTransfer    ${ccr_data}[RouteCCRfor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${ccr_data}    Enter Comments/Description    txtComments    ${ccr_data}[Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Rejected CCR ${CCR_NO} has been routed for approval
    Set Test Variable    ${EXPECTED_MESSAGE}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Assign Define Deliverables SystemCCR
    # robocop: disable=too-long-keyword
    [Arguments]    ${ccr_data}    ${PREVIOUS_CCR_NO}    ${username}    ${userpassword}    ${executable_assign_doc_data}    ${requirement_assign_doc_data}    ${content_author_data}    ${revise_document_data}    ${addendum_document_data}
    [Documentation]    This keyword is used to assign Define deliverables
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Plan Implementation Items
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Plan Implementation Items page is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${label.change.plan.implementationitems.authoring.newentity}    Update Dynamic Value    ${label.change.plan.implementationitems.authoring.entity}    grvDevelopment_ctl02_lblEntityValue
    Wait Until Element Is Visible    ${label.change.plan.implementationitems.authoring.newentity}    ${MEDIUM_WAIT}    Entity is not displayed under Authoring table after waiting for ${MEDIUM_WAIT} seconds
    IF    'deliverables_through_Project' in ${ccr_data}
        ${update.radiobutton.ccr.planimplementation.deliverablethroughproject.no}    Update Dynamic Value    ${radiobutton.ccr.planimplementation.deliverablethroughproject.no}    ${ccr_data}[deliverables_through_Project]
        Click Element In VLMS    ${update.radiobutton.ccr.planimplementation.deliverablethroughproject.no}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${radiobutton.ccr.planimplementation.deliverablethroughproject.save}    ${LONG_WAIT}
        Scroll Till Element Is Visible    ${radiobutton.ccr.planimplementation.deliverablethroughproject.save}
        Click Element In VLMS    ${radiobutton.ccr.planimplementation.deliverablethroughproject.save}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${EXPECTED_MESSAGE}    Set Variable    Implementation Items for CCR ${PREVIOUS_CCR_NO} are triggered through Change Control
        Verify Confirmation Popup    ${EXPECTED_MESSAGE}    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Element Is Visible    ${label.ccr.planimplementation.authoringgrid.status}    ${MEDIUM_WAIT}    Content Type is not displayed under Authoring table after waiting for ${MEDIUM_WAIT} seconds
    ${count}    Get Element Count    ${label.ccr.planimplementation.authoringgrid.status}
    FOR    ${counter}    IN RANGE    1    ${count}+1
        ${authoringType}    Get Text    ${label.ccr.planimplementation.authoringgrid.table.actionname}
        Click Element In VLMS    (${button.ccr.planimplementation.authoringgrid.table.assign})[1]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${authoringType}' == 'New Authoring'
            Enter Details In Assign Document New Authoring for SystemCCR    ${username}    ${userpassword}    ${executable_assign_doc_data}    ${requirement_assign_doc_data}
        END
        IF    '${authoringType}' == 'External Authoring'
            Enter Details And Submit In External Authoring SystemCCR    ${username}    ${userpassword}    ${content_author_data}
        END
        IF    '${authoringType}' == 'Revision'
            Enter Details In Document Revision/Addendum for SystemCCR    ${username}    ${userpassword}    ${revise_document_data}
        END
        IF    '${authoringType}' == 'Addendum'
            Enter Details In Document Revision/Addendum for SystemCCR    ${username}    ${userpassword}    ${addendum_document_data}
        END
        Navigate To Plan Implementation Page    ${PREVIOUS_CCR_NO}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Enter Details In Assign Document New Authoring for SystemCCR
    [Arguments]    ${username}    ${password}    ${executable_assign_doc_data}    ${requirement_assign_doc_data}
    [Documentation]    It is used to enter details in assign document authoring page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.ccr.planimplementation.assigndocument.contentfunction}    ${MEDIUM_WAIT}
    ${content_function}    Get Text    ${label.ccr.planimplementation.assigndocument.contentfunction}
    IF    '${content_function}' == 'Executable'
        ${assign_document_data}    Set Variable    ${executable_assign_doc_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'AuthoringWith' in ${assign_document_data}    Select Value For Radio Button    DocType    ${assign_document_data}[AuthoringWith]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Template' in ${assign_document_data}    Select Value From Dropdown    Template    ${assign_document_data}[Template]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${content_type}    Get Text    ${label.assign_doc.default_content_type}
        Set Test Variable    ${CONTENT_TYPE}
        ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
        Set Test Variable    ${ENTITY_NAME}
        ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
        Set Test Variable    ${ENTITY_NO}
        IF    'DocumentTitle' in ${assign_document_data}    Enter Text In Mandatory Fields    BoxDocumentTitle    ${assign_document_data}[DocumentTitle]
        IF    'Description' in ${assign_document_data}    Enter Text In Mandatory Fields    BoxDescription    ${assign_document_data}[Description]
        ${DOC_NO}    Get Text    ${label.assign_doc.default_doc_no}
        Set Suite Variable    ${DOC_NO}
        IF    'TargetDateType' in ${assign_document_data}
            Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
            Select Target Date    ${assign_document_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${assign_document_data}[Year]    ${assign_document_data}[Month]    ${assign_document_data}[Date]
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'EntityNames' in ${assign_document_data}    Include Additional Entities    ${assign_document_data}[EntityNames]    ${assign_document_data}[BindAs]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'EnableDecisionTree' in ${assign_document_data}    Enable/Disable Decision Tree Action    ${assign_document_data}[EnableDecisionTree]    ${assign_document_data}[SelectDecisionTree]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Assignment' in ${assign_document_data}    Choose Assignee Type    ${assign_document_data}[Assignment]    ${assign_document_data}[AssignTo]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'WorkFlow' in ${assign_document_data}    Select Work Flow    ${assign_document_data}[WorkFlow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${assign_document_data}[Assignment]'!='assignMe'
            ${EXPECTED_MSG}    Set Variable    ${CONTENT_TYPE} document authoring task ${DOC_NO} for ${ENTITY_NAME} - ${ENTITY_NO} has been Assigned to ${assign_document_data}[AssignTo]
            Set Test Variable    ${EXPECTED_MSG}
        END
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign    ${username}    ${password}    Submit    Assign
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${user}    Replace String    ${LOGGEDIN_USER}    ""    ${SPACE}
        ${user}    Split String    ${user}    -
        ${user}    Split String    ${user}[0]   ${SPACE}
        ${user2}    Set Variable    ${user}[0] ${user}[1]${user}[2]
        ${entity}    Set Variable    ${ENTITY_NAME} - ${ENTITY_NO}
        ${ENTITY_FORMAT}    Set Variable    ${entity}
        Set Test Variable    ${ENTITY_FORMAT}
        ${EXPECTED_MESSAGE}    Set Variable    ${contenttype} document authoring task ${DOC_NO} for ${entity} has been Assigned to ${user2}
        Set Test Variable    ${EXPECTED_MESSAGE}
        Verify Confirmation Popup    ${EXPECTED_MESSAGE}    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE IF    '${content_function}' == 'Requirement'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${assign_document_data}    Set Variable    ${requirement_assign_doc_data}
        IF    'AuthoringWith' in ${assign_document_data}    Select Value For Radio Button    DocType    ${assign_document_data}[AuthoringWith]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Template' in ${assign_document_data}    Select Value From Dropdown    Template    ${assign_document_data}[Template]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${content_type}    Get Text    ${label.assign_doc.default_content_type}
        Set Test Variable    ${CONTENT_TYPE}
        ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
        Set Test Variable    ${ENTITY_NAME}
        ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
        Set Test Variable    ${ENTITY_NO}
        IF    'DocumentTitle' in ${assign_document_data}    Enter Text In Mandatory Fields    BoxDocumentTitle    ${assign_document_data}[DocumentTitle]
        IF    'Description' in ${assign_document_data}    Enter Text In Mandatory Fields    BoxDescription    ${assign_document_data}[Description]
        ${DOC_NO}    Get Text    ${label.assign_doc.default_doc_no}
        Set Suite Variable    ${DOC_NO}
        IF    'TargetDateType' in ${assign_document_data}
            Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
            Select Target Date    ${assign_document_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${assign_document_data}[Year]    ${assign_document_data}[Month]    ${assign_document_data}[Date]
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'EntityNames' in ${assign_document_data}    Include Additional Entities    ${assign_document_data}[EntityNames]    ${assign_document_data}[BindAs]
        IF    'EnableDecisionTree' in ${assign_document_data}    Enable/Disable Decision Tree Action    ${assign_document_data}[EnableDecisionTree]    ${assign_document_data}[SelectDecisionTree]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Assignment' in ${assign_document_data}    Choose Assignee Type    ${assign_document_data}[Assignment]    ${assign_document_data}[AssignTo]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'WorkFlow' in ${assign_document_data}    Select Work Flow    ${assign_document_data}[WorkFlow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${assign_document_data}[Assignment]'!='assignMe'
            ${EXPECTED_MSG}    Set Variable    ${CONTENT_TYPE} document authoring task ${DOC_NO} for ${ENTITY_NAME} - ${ENTITY_NO} has been Assigned to ${assign_document_data}[AssignTo]
            Set Test Variable    ${EXPECTED_MSG}
        END
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign    ${username}    ${password}    Submit    Assign
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${user}    Replace String    ${LOGGEDIN_USER}    ""    ${SPACE}
        ${user}    Split String    ${user}    -
        ${user}    Split String    ${user}[0]   ${SPACE}
        ${user2}    Set Variable    ${user}[0] ${user}[1]${user}[2]
        ${entity}    Set Variable    ${ENTITY_NAME} - ${ENTITY_NO}
        ${ENTITY_FORMAT}    Set Variable    ${entity}
        Set Test Variable    ${ENTITY_FORMAT}
        ${EXPECTED_MESSAGE}    Set Variable    ${contenttype} document authoring task ${DOC_NO} for ${entity} has been Assigned to ${user2}
        Set Test Variable    ${EXPECTED_MESSAGE}
        Verify Confirmation Popup    ${EXPECTED_MESSAGE}    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Enter Details And Submit In External Authoring SystemCCR
    [Arguments]    ${username}    ${password}    ${content_author_data}
    [Documentation]    This keyword is used to enter details in author external document and submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Wait Until Element Is Visible    ${label.content.external.authoring.tab}    ${LONG_WAIT}
    Get Entity ID
    ${entity_name}    Get Text    ${label.content.author.external_document.entity}
    ${entity_name}    Split String    ${entity_name}    ${space}
    ${entity_name}    Set Variable    ${entity_name}[0]
    ${entity_no}    Get Text    ${label.content.author.external_document.entity_number}
    ${expected_entity_name}    Set Variable    ${entity_name} - ${entity_no}
    ${content_type}    Get Text    ${label.assign_doc.default_content_type}
    IF    'DocumentTitle' in ${content_author_data}    Enter Text In Mandatory Fields    DocumentTitle    ${content_author_data}[DocumentTitle]
    IF    'Description' in ${content_author_data}    Enter Text In Mandatory Fields    Description    ${content_author_data}[Description]
    IF    'TargetDateType' in ${content_author_data}
        Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
        Select Target Date    ${content_author_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${content_author_data}[Year]    ${content_author_data}[Month]    ${content_author_data}[Date]
    END
    IF    'DocumentMetadataForm' in ${content_author_data}    Select Value From Dropdown    ddlDocMeta    ${content_author_data}[DocumentMetadataForm]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${content_type}' == 'Functional Requirement Specification'
        Upload External Document And Verify Success Message    FRS1.docx
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE IF    '${content_type}' == 'User Requirement Specification'
        Upload External Document And Verify Success Message    URS1.docx
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE IF    '${content_type}' == 'Operational Qualification'
        Upload External Document And Verify Success Message    OQ1 TC66.docx
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE IF    '${content_type}' == 'Performance Qualification'
        Upload External Document And Verify Success Message    PQ1 TC66.docx
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'OriginalAuthor' in ${content_author_data}    Select Original Author    ${content_author_data}[OriginalAuthor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApprovalRequired' in ${content_author_data}    Select Value For Radio Button    check    ${content_author_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${content_author_data}    Select Value From Dropdown    select2-ddWorkFlow-container    ${content_author_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${content_author_data}    Select Value From Dropdown    ddlUserType    ${content_author_data}[RouteFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${content_author_data}    Enter Comments/Description    txtComments    ${content_author_data}[Comments]
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${content_author_data}[ApprovalRequired]'=='rdoAppYes' or '${content_author_data}[ApprovalRequired]'=='rdoYes'
        Verify Document Is Routed For Peer Review/Review/Approval    ${username}    ${password}    ${contentType} document ${ENTITY_ID} for ${expected_entity_name} has been routed for ${content_author_data}[RouteFor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE IF    '${content_author_data}[ApprovalRequired]'=='rdoAppNo' or '${content_author_data}[ApprovalRequired]'=='rdoNo'
        Verify Document Is Routed For Peer Review/Review/Approval    ${username}    ${password}    ${contentType} document ${ENTITY_ID} for ${expected_entity_name} has been approved
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Enter Details In Document Revision/Addendum for SystemCCR
    [Arguments]    ${username}    ${password}    ${revise_document_data}
    [Documentation]    It is used to enter details in assign document authoring page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${content_type}    Get Text    ${label.assign_doc.default_content_type}
    Set Test Variable    ${CONTENT_TYPE}
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    Set Test Variable    ${ENTITY_NAME}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    Set Test Variable    ${ENTITY_NO}
    ${doc_no}    Get Text    ${label.assign_doc.default_doc_no}
    Set Suite Variable    ${DOC_NO}
    IF    'Document' in ${revise_document_data}
        Click Element In VLMS    //table[@id="ddDocument"]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    (//table[@id="ddDocument_DDD_L_LBT"]//tr[contains(@class,"dxeListBoxItemRow")])[1]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TargetDateType' in ${revise_document_data}
        Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
        Select Target Date    ${revise_document_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${revise_document_data}[Year]    ${revise_document_data}[Month]    ${revise_document_data}[Date]
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EnableDecisionTree' in ${revise_document_data}    Enable/Disable Decision Tree Action    ${revise_document_data}[EnableDecisionTree]    ${revise_document_data}[SelectDecisionTree]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Assignment' in ${revise_document_data}    Choose Assignee Type    ${revise_document_data}[Assignment]    ${revise_document_data}[AssignTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${revise_document_data}    Select Work Flow    ${revise_document_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${revise_document_data}    Enter Comments/Description    txtComments    ${revise_document_data}[Comments]
    IF    '${revise_document_data}[Assignment]'!='assignMe'
        ${EXPECTED_MSG}    Set Variable    ${CONTENT_TYPE} document authoring task ${DOC_NO} for ${ENTITY_NAME} - ${ENTITY_NO} has been Assigned to ${revise_document_data}[AssignTo]
        Set Test Variable    ${EXPECTED_MSG}
    END
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}    Submit    Assigned
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${user}    Replace String    ${LOGGEDIN_USER}    ""    ${SPACE}
    ${user}    Split String    ${user}    -
    ${user}    Split String    ${user}[0]   ${SPACE}
    ${user2}    Set Variable    ${user}[0] ${user}[1]${user}[2]
    ${modifiedentity}    Remove String    ${entity}    [    ]
    ${entity}    Split String    ${modifiedentity}    ${SPACE}
    ${entity}    Set Variable    ${entity}[0] ${entity}[1] - ${entity}[2]
    ${ENTITY_FORMAT}    Set Variable    ${entity}
    Set Test Variable    ${ENTITY_FORMAT}
    ${EXPECTED_MESSAGE}    Set Variable    ${contenttype} document authoring task ${DOC_NO} for ${entity} has been Assigned to ${user2}
    Set Test Variable    ${EXPECTED_MESSAGE}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Author Define Deliverables SystemCCR
    # robocop: disable=too-long-keyword
    [Arguments]    ${PREVIOUS_CCR_NO}    ${username}    ${userpassword}    ${author_data}
    [Documentation]    This keyword is used to author Define deliverables
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Plan Implementation Page    ${PREVIOUS_CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Plan Implementation Items
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Plan Implementation Items page is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${label.change.plan.implementationitems.authoring.newentity}    Update Dynamic Value    ${label.change.plan.implementationitems.authoring.entity}    grvDevelopment_ctl02_lblEntityValue
    Wait Until Element Is Visible    ${label.change.plan.implementationitems.authoring.newentity}    ${MEDIUM_WAIT}    Entity is not displayed under Authoring table after waiting for ${MEDIUM_WAIT} seconds
    # Wait Until Element Is Visible    ${label.ccr.planimplementation.authoringgrid.status.underauthoring}    ${MEDIUM_WAIT}    Content Type is not displayed under Authoring table after waiting for ${MEDIUM_WAIT} seconds
    ${count}    Get Element Count    ${label.ccr.planimplementation.authoringgrid.status.underauthoring}
    @{author_doc_no_list}    Create List
    FOR    ${index}    IN RANGE    1    ${count}+1
        ${value}    Get Text    (${label.ccr.planimplementation.authoringgrid.status.underauthoring.docno})[${index}]
        Append To List    ${author_doc_no_list}    ${value}
    END
    FOR    ${DOC_NO}    IN    @{author_doc_no_list}
        Navigate To Author Define Delieverable Page    ${DOC_NO}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Route Define Document For Peer Review/Approval for SystemCCR    ${username}    ${userpassword}    Author Document    ${author_data}
        Navigate To Approve Define Delieverable Page    ${DOC_NO}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Approve Define Document For SystemCCR    ${username}    ${userpassword}    ${author_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Navigate To Author Define Delieverable Page
    [Arguments]    ${ccr_number}
    [Documentation]    This keyword is used to navigate to Plan Implementation Page
    Unselect Frame
    Navigate To Module Tab    Content    Author    Document   Select Document to Author    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${ccr_number}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Approve Define Delieverable Page
    [Arguments]    ${ccr_number}
    [Documentation]    This keyword is used to navigate to Plan Implementation Page
    Unselect Frame
    Navigate To Module Tab    Content    Approve    Document   Approve Document    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${ccr_number}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Approve Define Document For SystemCCR
    [Arguments]    ${username}    ${userpassword}    ${author_data}
    [Documentation]    This keyword is used to Approve Define Document For SystemCCR
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Accept Document And Accept The Popup    ${author_data}[AcceptMsg]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Approve Document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ConfirmRoute' in ${author_data}    Select Value For Radio Button    Approves?    rdoApprovalYes
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${author_data}    Enter Comments/Description    txtComments    Approved
    ${content_type}    Get Text    ${label.assign_doc.default_content_type}
    ${doc_no}    Get Text    ${label.assign_doc.default_doc_no}
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit    Approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.notification_popup.message}    ${MEDIUM_WAIT}    Message is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_msg}    Get Text    ${label.notification_popup.message}
    IF    '${author_data}[ConfirmRoute]'=='rdoApprovalYes'
        ${expected_message}    Set Variable    ${content_type} document ${doc_no} for ${entity_name} - ${entity_no} has been Approved
        Verify String Should Be Equal    ${actual_msg}    ${expected_message}
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Verify Confirmation Popup    ${EXPECTED_SUCCESS_MSG}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Route Define Document For Peer Review/Approval for SystemCCR
    [Arguments]    ${login_user}    ${login_password}    ${page_title}    ${author_data}
    [Documentation]    It is used to route document for peer review/approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${page_title}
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
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'TransferTask' in ${author_data}    Select Value For Radio Button    Review    ${author_data}[TransferTask]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TransferTo' in ${author_data}    Select Value From Dropdown    Transferto    ${author_data}[TransferTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TransferTenure' in ${author_data}    Enter Text In Mandatory Fields    TranferTenure    ${author_data}[TransferTenure]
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
    Verify Confirmation Popup    ${EXPECTED_SUCCESS_MSG}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Assign And Approve Execution Deliverables For SystemCCR
    # robocop: disable=too-long-keyword
    [Arguments]    ${execution_data}    ${PREVIOUS_CCR_NO}    ${username}    ${userpassword}
    [Documentation]    This keyword is used to assign Define deliverables
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Plan Implementation Page    ${PREVIOUS_CCR_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${is_executiongrid_visible}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.ccr.planimplementation.execuiongrid.entity}    ${MEDIUM_WAIT}    Entity is not displayed under Authoring table after waiting for ${MEDIUM_WAIT} seconds
    IF    '${is_executiongrid_visible}' == 'True'
        ${is_underassign}    Run Keyword And Return Status    Wait Until Element Is Visible    (${label.ccr.planimplementation.executiongrid.execution.status})[1]    ${SHORT_WAIT}
        WHILE    '${is_underassign}' == 'False'
            Unselect Frame
            Click Top Menu Icons    Refresh
            Select Frame    ${iframe.framecontent}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${is_underassign}    Run Keyword And Return Status    Wait Until Element Is Visible    (${label.ccr.planimplementation.executiongrid.execution.status})[1]    ${SHORT_WAIT}
        END
        ${is_disabled}    Run Keyword And Return Status    Wait Until Element Is Visible    (${button.ccr.planimplementation.executiongrid.table.assign})[1]    ${SHORT_WAIT}
        WHILE    '${is_disabled}' == 'True'
            Wait Until Time    ${MEDIUM_WAIT}
            Logout From VLMS Application
            Login to Application    ${username}    ${userpassword}
            Navigate To Plan Implementation Page    ${PREVIOUS_CCR_NO}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${is_disabled}    Run Keyword And Return Status    Wait Until Element Is Visible    (${button.ccr.planimplementation.executiongrid.table.assign})[1]    ${SHORT_WAIT}
        END
        ${count}    Get Element Count    ${label.ccr.planimplementation.executiongrid.status.underassign}
        FOR    ${task}    IN RANGE    1    ${count}+1
            Click Element In VLMS    (${button.ccr.planimplementation.executiongrid.table.underassign.assign})[1]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Assign Execution Task For SystemCCR    ${execution_data}    ${username}    ${userpassword}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Time    300
            Electronic Execution Task For SystemCCR    ${execution_data}    ${username}    ${userpassword}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Approve Execution Task For SystemCCR    ${execution_data}    ${username}    ${userpassword}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Navigate To Plan Implementation Page    ${PREVIOUS_CCR_NO}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END

Assign Execution Task For SystemCCR
    [Arguments]    ${execution_data}    ${username}    ${userpassword}
    [Documentation]    This keyword is used to enter details in Assign Execution Task Page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.execution.assign}    ${MEDIUM_WAIT}    Assign Execution Task screen is not visible after waiting ${MEDIUM_WAIT} seconds
    ${execution_id}    Get Text    ${label.execution.assign.EXECUTION_ID}
    Set Suite Variable    ${EXECUTION_ID}
    ${entity_name}    Get Text    ${label.ccr.planimplementation.executiongrid.assign.executiontask.page.entityname}
    ${entity_name}    Split String    ${entity_name}    ${space}
    ${entity_name}    Set Variable    ${entity_name}[0]
    ${entity_no}    Get Text    ${label.ccr.planimplementation.executiongrid.assign.executiontask.page.entityno}
    ${entity_no}    Split String    ${entity_no}    ${space}
    ${entity_no}    Set Variable    ${entity_no}[0]
    ${expected_entity_name}    Set Variable    ${entity_name} - ${entity_no}
    Set Suite Variable    ${expected_entity_name}    ${expected_entity_name}
    ${content_type}    Get Text    ${label.ccr.planimplementation.executiongrid.assign.executiontask.page.contenttype}
    Click Calendar Icon In Vlms    ${label.execution.assign.calendar}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Custom Date From Calendar    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${execution_data}[Year]    ${execution_data}[Month]    ${execution_data}[Date]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'GroupAssignment' in ${execution_data}    Select Value For Radio Button    radio    ${execution_data}[GroupAssignment]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EsignRequired' in ${execution_data}    Select Value For Radio Button    radio    ${execution_data}[EsignRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WitnessedRequired' in ${execution_data}    Select Value For Radio Button    radio    ${execution_data}[WitnessedRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${execution_data}    Select Value From Dropdown    ddWorkFlow    ${execution_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AssignExecutionComment' in ${execution_data}    Enter Comments/Description    txtComments    ${execution_data}[AssignExecutionComment]
    Click Button    ${button.execution.assign.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit    Assign
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${ASSIGN_EXECUTION_SUCCESS_MSG}    Set Variable    ${content_type} document execution task ${EXECUTION_ID} for ${expected_entity_name} has been Assigned to ${username}
    Set Test Variable    ${ASSIGN_EXECUTION_SUCCESS_MSG}
    Verify Confirmation Popup    ${ASSIGN_EXECUTION_SUCCESS_MSG}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Execute Electronic Delieverable Page
    [Arguments]    ${ccr_number}
    [Documentation]    This keyword is used to navigate to Plan Implementation Page
    Unselect Frame
    Navigate To Module Tab    Execution    Execute    Electronic    Select Document to Execute    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${ccr_number}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Electronic Execution Task For SystemCCR
    [Arguments]    ${execution_data}    ${username}    ${userpassword}
    [Documentation]    This keyword is used to enter details in Electronic Execution Task Page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Execute Electronic Delieverable Page    ${EXECUTION_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status     Wait Until Element Is Visible    lblreviewed
    IF    '${status}'=='False'    Wait Until Keyword Succeeds    ${PDF_LOADING_TIME}    10    Verify Document Is Ready To Execute
    Wait Until Element Is Visible    lblreviewed
    IF    'SplitExecution' in ${execution_data}    Select Value For Radio Button    radio    ${execution_data}[SplitExecution]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Electronic Execution
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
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
            Enter Execution Actual Result    ${iframe.execution.execute.electronic_execution.actual_result}    ${textbox.execution.execute.electronic_execution.actual_result}    ${actual_result}
            ${evidence}    Set Variable    ${execution_details}[3]
            IF    '${evidence}'=='Image'
                Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.image}    ${LONG_WAIT}
                Upload Image For Execution    ${button.execution.execute.electronic_execution.image}
                Verify Success Message    Picture Uploaded Successfully    btnimgok
            END
            Click Element In VLMS    ${button.execution.execute.electronic_execution.record}
        END
    END
    Unselect Frame
    Select Frame    ${iframe.framecontent}
    Select Frame    ${iframe.execution.execute.electronic_execution}
    Wait Until Time    2
    Unselect Frame
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Task Details
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${checkbox.execution.execute.electronic_execution.confirm_routing}    ${MEDIUM_WAIT}    Confirm routing checkbox is not visible after waiting ${MEDIUM_WAIT}seconds
    Select Checkbox    ${checkbox.execution.execute.electronic_execution.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${execution_data}    Select Value From Dropdown    ddlRoute    ${execution_data}[RouteFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${execution_data}    Input Text    ${textbox.execution.execute.electronic_execution.approval.comment}    ${execution_data}[Comments]
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Non-Executabls Rows in Execution in VLMS 4.2
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit    Routing
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXECUTION_SUCCESS_MESSAGE}    Set Variable    ${content_type} execution ${EXECUTION_ID} for ${expected_entity_name} has been routed for ${execution_data}[RouteFor]
    Set Test Variable    ${EXECUTION_SUCCESS_MESSAGE}
    Verify Confirmation Popup    ${EXECUTION_SUCCESS_MESSAGE}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Approve Execution Task For SystemCCR
    [Arguments]    ${execution_data}    ${username}    ${userpassword}
    [Documentation]    This keyword is used to approve execution
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Approve Execution Page    ${EXECUTION_ID}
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
    Handle Electronic Sign    ${username}    ${userpassword}    Submit    Approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXECUTION_APPROVAL_MESSAGE}    Set Variable    ${content_type} execution ${EXECUTION_ID} for ${expected_entity_name} has been Approved
    Set Test Variable    ${EXECUTION_APPROVAL_MESSAGE}
    Verify Confirmation Popup    ${EXECUTION_APPROVAL_MESSAGE}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Comment Tooltip Text
    [Arguments]    ${comment}
    [Documentation]    Verify comment tool tip text in execution page
    Wait Until Time    2
    ${comment_text_length}    Get Length    ${comment}
    ${expected_comment_text_length}    Set Variable    ${comment_text_length}/1000
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.comment.tool_tip}    ${MEDIUM_WAIT}    Comments tool tip text is not visible after waiting ${MEDIUM_WAIT}seconds
    ${actual_comment_text_length}    Get Text    ${label.execution.execute.electronic_execution.comment.tool_tip}
    Verify String Should Contain    ${expected_comment_text_length}    ${actual_comment_text_length}

Verify Uploaded Img For Electronic Execution
    [Documentation]    This keyword is used to Verify uploaded image to Electronic Execution under evidence
    Select Frame   ${iframe.execution.execute.electronic_execution.evidence}
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.img_evidence}    ${MEDIUM_WAIT}    Img is not uploaded under evidence after waiting ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible    ${label.execution.execute.electronic_execution.evidence_cross}    ${MEDIUM_WAIT}    X button is not visible under evidence after waiting ${MEDIUM_WAIT} seconds
    Switch To Parent Frame
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Assign Impacted And Content Deliverables
    # robocop: disable=too-long-keyword
    [Arguments]    ${ccr_data}    ${FRS_Trace}    ${username}    ${userpassword}    ${PREVIOUS_CCR_NO}    ${assign_doc_data}
    [Documentation]    This keyword is used to assign impacted deliverables
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Plan Implementation Items
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Plan Implementation Items page is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    //label[@for="rbtnlstCcDeliverableProject_1"]    ${SHORT_WAIT}    Entity is not displayed under Authoring table after waiting for ${MEDIUM_WAIT} seconds
    IF    '${status}' == 'True'
        Click Element In VLMS    //label[@for="rbtnlstCcDeliverableProject_0"]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    //label[@for="rbtnlstCcDeliverableProject_1"]    ${MEDIUM_WAIT}
        Click Element In VLMS    //label[@for="rbtnlstCcDeliverableProject_1"]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    //input[@id="btnAssignProject"]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${EXPECTED_MESSAGE}    Set Variable    Implementation Items for CCR ${PREVIOUS_CCR_NO} are triggered through Change Control
        Verify Confirmation Popup    ${EXPECTED_MESSAGE}    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    ${Content_type_ccr}    Split String    ${ccr_data}[Assign_Deliverable]    ,
    ${Content_Types}    Split String    ${ccr_data}[Author_Deliverables]    ,
    ${Authoring_Status}    Split String    ${ccr_data}[Authoring_Status]    ,
    ${count}    Get Length    ${Content_type_ccr} 
    FOR    ${key}    IN RANGE    ${count}
        ${Content_type}    Set Variable    ${Content_type_ccr}[${key}]
        ${Content_type_selection}    Set Variable    ${Content_Types}[${key}]
        ${Content_type_status}    Set Variable    ${Authoring_Status}[${key}]
        ${label.change.plan.implementationitems.authoring.newentity}    Update Dynamic Value    ${label.change.plan.implementationitems.authoring.entity}    grvDevelopment_ctl02_lblEntityValue
        Wait Until Element Is Visible    ${label.change.plan.implementationitems.authoring.newentity}    ${MEDIUM_WAIT}    Entity is not displayed under Authoring table after waiting for ${MEDIUM_WAIT} seconds
        ${entity}    Get Text    ${label.change.plan.implementationitems.authoring.newentity}
        ${new.button.ccr.plan.implementaionpage.authoring.contenttype.newassign}    Update Dynamic Values    ${label.ccr.content.type.assign}    ${Content_type}    ${Content_type_status}
        IF   '${Content_type_selection}'=='Functional Requirement Specification'
            Wait Until Element Is Visible    ${new.button.ccr.plan.implementaionpage.authoring.contenttype.newassign}    ${MEDIUM_WAIT}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Scroll To Element     ${new.button.ccr.plan.implementaionpage.authoring.contenttype.newassign}
            Click Element In VLMS     ${new.button.ccr.plan.implementaionpage.authoring.contenttype.newassign}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Assign FRS Deliverable In Plan Implementation Items    ${ccr_data}
        ELSE IF    '${Content_type_selection}'=='Change Control Validation Summary'
            Wait Until Element Is Visible    ${new.button.ccr.plan.implementaionpage.authoring.contenttype.newassign}    ${MEDIUM_WAIT}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Scroll To Element     ${new.button.ccr.plan.implementaionpage.authoring.contenttype.newassign}
            Click Element In VLMS     ${new.button.ccr.plan.implementaionpage.authoring.contenttype.newassign}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Assign Change Control Validation Summary In Plan Implementaion Items    ${assign_doc_data}
        ELSE IF    '${Content_type_selection}'=='Operational Qualification'
            Wait Until Element Is Visible    ${new.button.ccr.plan.implementaionpage.authoring.contenttype.newassign}    ${MEDIUM_WAIT}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Scroll To Element     ${new.button.ccr.plan.implementaionpage.authoring.contenttype.newassign}
            Click Element In VLMS     ${new.button.ccr.plan.implementaionpage.authoring.contenttype.newassign}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Assign Operational Qualification In Plan Implementaion Items    ${ccr_data}
        ELSE IF    '${Content_type_selection}'=='Impacted Content Library'
            Assign Impacted Content Library In Plan Implementaion Items    ${ccr_data}
        END     
        IF    '${Content_type_selection}'=='Functional Requirement Specification'
            ${EXPECTED_MESSAGE}    Set Variable    ${contenttype} document for ${entity} has been Assigned to  ${username}
        ELSE IF    '${Content_type_selection}'=='Change Control Validation Summary'
            ${EXPECTED_MESSAGE}    Set Variable    ${contenttype} document authoring task ${ccvs_no} for ${entity} has been Assigned to  ${username}
        ELSE IF    '${Content_type_selection}'=='Operational Qualification'
            ${EXPECTED_MESSAGE}    Set Variable    ${contenttype} document for ${entity} has been Assigned to  ${username}
        ELSE IF    '${Content_type_selection}'=='Impacted Content Library'
            ${EXPECTED_MESSAGE}    Set Variable    Content Library document for ${Content_Library_Entity} has been assigned to ${USER}            
        END
        Set Test Variable    ${EXPECTED_MESSAGE}
        Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    ${EXPECTED_MESSAGE}    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END    

Assign FRS Trace Deliverable
    [Arguments]    ${FRS_Trace}    ${username}    ${userpassword}    ${PREVIOUS_CCR_NO}
    [Documentation]    This keyword is used to assign impacted deliverables
    Navigate To Plan Implementation Page    ${PREVIOUS_CCR_NO}
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Plan Implementation Items
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Plan Implementation Items page is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${label.change.plan.implementationitems.authoring.newentity}    Update Dynamic Value    ${label.change.plan.implementationitems.authoring.entity}    grvDevelopment_ctl02_lblEntityValue
    Wait Until Element Is Visible    ${label.change.plan.implementationitems.authoring.newentity}    ${MEDIUM_WAIT}    Entity is not displayed under Authoring table after waiting for ${MEDIUM_WAIT} seconds
    ${entity}    Get Text    ${label.change.plan.implementationitems.authoring.newentity}
    ${label.change.plan.implementationitems.authoring.newcontenttype}    Update Dynamic Value    ${label.change.plan.implementationitems.authoring.entity}    grvDevelopment_ctl02_lblValidationType
    Wait Until Element Is Visible    ${label.change.plan.implementationitems.authoring.newcontenttype}    ${MEDIUM_WAIT}    Content Type is not displayed under Authoring table after waiting for ${MEDIUM_WAIT} seconds
    ${new.button.ccr.plan.implementaionpage.authoring.contenttype.newassign}    Update Dynamic Values    ${label.ccr.content.type.assign}    ${FRS_Trace}[ContentType]    ${FRS_Trace}[Authoring_FRS_Status]
    Wait Until Element Is Visible    ${new.button.ccr.plan.implementaionpage.authoring.contenttype.newassign}    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${new.button.ccr.plan.implementaionpage.authoring.contenttype.newassign}
    Wait Until Element Is Visible    ${new.button.ccr.plan.implementaionpage.authoring.contenttype.newassign}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${new.button.ccr.plan.implementaionpage.authoring.contenttype.newassign}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
      
Assign FRS Trace Deliverable ,Review,Edit,Termiante
    # robocop: disable=too-long-keyword
    [Arguments]    ${FRS_Trace}    ${username}    ${userpassword}    ${PREVIOUS_CCR_NO}
    [Documentation]    This keyword is used to assign impacted deliverables
    Assign FRS Trace Deliverable    ${FRS_Trace}    ${username}    ${userpassword}    ${PREVIOUS_CCR_NO}
    Author External Document Trigerred Through Fuctional CCR Additional Deliverable Route To Review    ${FRS_Trace}    ${USER}    ${USER_PASSWORD}      
    WIP Document Edit And Termiante     ${FRS_Trace}    ${username}    ${userpassword}
    
Get Login User And Timezone
    [Documentation]    this keyword used to get login user and timezone
    Get Login Username
    Get Timezone

Navigate To Inventory And Verify The Closed CCR
    [Arguments]    ${ccr_data}    ${CCR_Number}
    [Documentation]    It is used to expand tree view to operational qualification
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Top Menu Icons  Inventory
    Select Frame    ${iframe.framecontent}
    Wait Until Element Is Visible    ${label.home.inventory}    ${MEDIUM_WAIT}    Inventory is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab  CCR
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Entity
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${icon.inventory.tree_view.newplus}    Update Dynamic Value   ${label.inventory.ccr.number}    ${CCR_Number}
    wait until time    2
    Scroll Element Into View    ${icon.inventory.tree_view.newplus}
    Wait Until Time    1  
    Wait Until Element Is Visible    ${icon.inventory.tree_view.newplus}    ${LONG_WAIT}   CCR Number is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${icon.inventory.tree_view.newplus}
    IF    '${status}'=='False'    Javascript Click    ${icon.inventory.tree_view.newplus}
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Closed CCR Verification In Report Mangaer
    [Documentation]    This keyword is uesd to Verification In Report Mangaer
    [Arguments]    ${ccr_data}    ${CCR_No}
    Navigate To Module Tab    Report    View    CCR Report    CCR Report    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'CCR_ReportType' in ${ccr_data}    Select Value For Radio Button    rbtnApproved    ${ccr_data}[CCR_ReportType]
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Search And Select The Value From The Section     ${CCR_No}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Accept Review Execution And Route To Approval 
    [Documentation]    This keyword is used to accept review execution and route to approval
    [Arguments]    ${review_data} 
    Navigate To Review Execution Page    ${EXECUTION_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Click Accept Button And Accept The Popup    ${review_data}[AcceptMsg]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Peer Review/Review The Document    ${review_data}[PageTab]    ${review_data}    ${review_data}[DocumentFormat]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign     ${USER}    ${USER_PASSWORD}    ${review_data}[Button]    ${review_data}[ReasonForEsign]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${EXP_SUCCESS_MSG}    ${review_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Aprroved CCR Ready For Routing
    [Arguments]    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    Change    Plan    Implementation Items    Select CCR to Implement    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Search    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${icon.content.section.search_icon}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.content.section.search.value}    Update Dynamic Value    ${label.execution.section.search.doc_no}    ${value}
    ${status}    Run Keyword And Return Status    Page Should Contain Element    ${label.content.section.search.value}    ${MEDIUM_WAIT}
    IF    '${status}' == 'True'
    Wait Until Element Is Visible    ${label.content.section.search.value}    ${MEDIUM_WAIT}    ${value} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.content.section.search.value} 
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot                    
    END 
    WHILE    '${status}' == 'False'    limit=40
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Top Menu Icons    Refresh
        Wait Until Time    2
        Navigate To Module Tab    Change    Plan    Implementation Items    Select CCR to Implement    True
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Text In Mandatory Fields    Search    ${value}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${icon.content.section.search_icon}
        Wait Until Time    2
        ${status}    Run Keyword And Return Status    Page Should Contain Element    ${label.content.section.search.value}    ${MEDIUM_WAIT}
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        IF    '${status}' == 'True'
        Wait Until Element Is Visible    ${label.content.section.search.value}    ${MEDIUM_WAIT}    ${value} is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${label.content.section.search.value}                     
        END  
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Assign FRS Deliverable In Plan Implementation Items
    [Documentation]    This keyword is used to assign the FRS deliverable
    [Arguments]    ${ccr_data}
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Assign Impacted Deliverables
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${LONG_WAIT}    Assign Impacted Deliverables page is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible    ${label.author.content.library.set.id}    ${LONG_WAIT}
    ${CCR_FRS_Doc_NUMBER}    Get Text    ${label.author.content.library.set.id}
    Set Suite Variable     ${CCR_FRS_Doc_NUMBER} 
    IF    'Requirement Type' in ${ccr_data}    Select Value For Radio Button    grpReq    ${ccr_data}[Requirement Type]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Assignment' in ${ccr_data}    Select Value For Radio Button    AssignType    ${ccr_data}[Assignment]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${ccr_data}    Enter Comments/Description    txtComments    ${ccr_data}[Comments]
    ${button.change.plan.implementationitems.newsubmit}    Update Dynamic Value    ${button.common.name}    btnSubmit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.change.plan.implementationitems.newsubmit}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.change.plan.implementationitems.newsubmit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Assign Change Control Validation Summary In Plan Implementaion Items
    [Documentation]    This keyword is used to assign the CCVS Deliverable
    [Arguments]    ${assign_doc_data}
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Assign Document Authoring
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Assign Document Authoring page is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${ccvs_no}    Enter Details In Assign Document Authoring    ${assign_doc_data}
    ${button.change.plan.implementationitems.newsubmit}    Update Dynamic Value    ${button.common.name}    btnSubmit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.change.plan.implementationitems.newsubmit}    ${MEDIUM_WAIT}
    Wait Until Time    2
    Click Element In VLMS    ${button.change.plan.implementationitems.newsubmit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Set Suite Variable    ${ccvs_no}

Assign Operational Qualification In Plan Implementaion Items
    [Documentation]    This keyword is used to assign the OQ Deliverable
    [Arguments]    ${ccr_data}
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Assign Impacted Deliverables
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${LONG_WAIT}    Assign Impacted Deliverables page is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible    ${label.author.content.library.set.id}    ${LONG_WAIT}
    ${CCR_OQ_Doc_NUMBER}    Get Text    ${label.author.content.library.set.id}
    Set Suite Variable     ${CCR_OQ_Doc_NUMBER} 
    IF    'Requirement Type' in ${ccr_data}    Select Value For Radio Button    grpReq    ${ccr_data}[Requirement Type]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Assignment' in ${ccr_data}    Select Value For Radio Button    AssignType    ${ccr_data}[Assignment]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${ccr_data}    Enter Comments/Description    txtComments    ${ccr_data}[Comments]
    ${button.change.plan.implementationitems.newsubmit}    Update Dynamic Value    ${button.common.name}    btnSubmit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.change.plan.implementationitems.newsubmit}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.change.plan.implementationitems.newsubmit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Assign Impacted Content Library In Plan Implementaion Items
    [Documentation]    This keyword is used to assign the impacted content library
    [Arguments]    ${ccr_data}
    Wait Until Element Is Visible    ${icon.ccr.impacted.content.library}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${icon.ccr.impacted.content.library}
    Wait Until Element Is Visible     ${button.ccr.assign.impacted.content.library}    ${MEDIUM_WAIT}
    Click Element In VLMS     ${button.ccr.assign.impacted.content.library}
    Wait Until Element Is Visible      ${checkbox.ccr.content.library.selet.all}    ${MEDIUM_WAIT} 
    Wait Until Element Is Visible    ${label.ccr.assign.content.library}    ${MEDIUM_WAIT}
    ${Content_Library_Entity}    Get Text     ${label.ccr.assign.content.library}
    Wait Until Element Is Visible    ${label.author.content.library.set.id}    ${LONG_WAIT}
    ${CCR_CL_set_id}    Get Text    ${label.author.content.library.set.id}
    Set Suite Variable     ${CCR_CL_set_id} 
    Set Suite Variable    ${Content_Library_Entity} 
    IF    'Assignment' in ${ccr_data}    Select Value For Radio Button    rbtnassignMe    ${ccr_data}[Assignment]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS      ${checkbox.ccr.content.library.selet.all}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${ccr_data}[Approval_Required]'=='rdoAppYes'
        IF    'Approval_Required' in ${ccr_data}    Select Value For Radio Button    rbtnassignMe    ${ccr_data}[Approval_Required]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Workflow' in ${ccr_data}    Select Value From Dropdown    ddlWorkflow    ${ccr_data}[Workflow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Scroll To Element    ${button.universal.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT} 
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    Content Library document for ${Content_Library_Entity} has been assigned to ${USER}
    IF    '${ccr_data}[Approval_Required]'=='rdoAppYes'
        ${EXPECTED_SUCCESS_MSG}    Set Variable    Content Library document for ${Content_Library_Entity} has been routed for Review
        Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    END

Verification of Maintain Deliverable
    [Arguments]     ${deliverable_data}
    [Documentation]    This Keyword is used to Navigate To Trace Matrix Page using Trace matrix ID
    Navigate To Module Tab    Content    Maintain    Deliverables    Maintain Deliverables
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Expand Tree View In Maintain Deliverable    tvEntitySystem     ${deliverable_data}[Treeview_Trace]    ${deliverable_data}[Entity]
    ${icon.inventory.tree_view.trace.matrix}    Update Dynamic Value    ${label.content.maintain.deliverable.document.selection}    ${ADD_DELIVERABLE_FRS_DOC_NO}
    Wait Until Element Is Visible     ${icon.inventory.tree_view.trace.matrix}    ${MEDIUM_WAIT}
    wait until time    2
    Scroll Element Into View    ${icon.inventory.tree_view.trace.matrix}
    Wait Until Time    1  
    Wait Until Element Is Visible     ${icon.inventory.tree_view.trace.matrix}    ${LONG_WAIT}    document plus icon is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS     ${icon.inventory.tree_view.trace.matrix}
    IF    '${status}'=='False'    Javascript Click     ${icon.inventory.tree_view.trace.matrix}
    Wait Until Element Is Visible    ${label.contet.maintain.deliverable.doc.id}    ${MEDIUM_WAIT}
    ${Actual_Doc_id}    Get Text    ${label.contet.maintain.deliverable.doc.id}
    Verify String Should Be Equal    ${ADD_DELIVERABLE_FRS_DOC_NO}    ${Actual_Doc_id}
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Naviagte To Select Maintain Content Library for Review
    [Documentation]    This keyword is used to Naviagte To Select Maintain Content Library for Review
    Navigate To Module Tab    Content    Review    Impacted Content Library    Maintain Content Library for Review
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Approve Content Library
    [Documentation]    This keyword is used to navigate approve content library
    Navigate To Module Tab    Content    Approve    Impacted Content Library    Maintain Content Library for Approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Accept Review Content Library
    [Documentation]    This keyword is used to accept review content library
    [Arguments]    ${Content_library}       
    Naviagte To Select Maintain Content Library for Review
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${Content_Library_Set_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.accept}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.universal.accept}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Verify Confirmation Popup    Maintain Content Library review has been accepted    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${checkbox.content.assign.authoring.peer_review_completed}    ${MEDIUM_WAIT}  
    Click Element In VLMS    ${checkbox.content.assign.authoring.peer_review_completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Maintenance of Content Library task ${Content_Library_Set_ID} for ${ENTITY_ID} has been Reviewed    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Route Reviewed Maintain Content Library To Approval
    [Documentation]    This keyword is used to Route Reviewed Maintain Content Library To Approval 
    [Arguments]    ${Content_library}     
    Navigate To Plan Author Implementation Page    ${Content_Library_Set_ID}
    IF    'Approval' in ${Content_library}    Select Value From Dropdown    ddlRouteTo    ${Content_library}[Approval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Maintenance of Content Library task ${Content_Library_Set_ID} for ${Content_Library_Entity} has been routed for Approval    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Approve Impacted Content Library
    [Documentation]    This keyword is used to Approve Content Library
    [Arguments]    ${Content_library}
    Navigate To Approve Content Library
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${Content_Library_Set_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.accept}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.universal.accept}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Verify Confirmation Popup    Maintain Content Library approve has been accepted    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Approve_Yes' in ${Content_library}    Select Value For Radio Button    rdoApproveYes    ${Content_library}[Approve_Yes]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Verify Confirmation Popup    Maintenance of Content Library task ${Content_Library_Set_ID} for ${Content_Library_Entity} has been Approved    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify The Task Triggered Under The CCR Ready for Routing Grid
    [Arguments]    ${ccr_number}
    [Documentation]    This keyword is used to Verify the task triggered under the CCR Ready for Routing grid
    Search And Select The Value From The Section    ${ccr_number}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify The Save Functionality In Approved CCR Ready for Routing Screen
    [Arguments]    ${ccr_data}    ${ccr_no}
    [Documentation]    This keyword is used to Verify the save functionality in Approved CCR Ready for Routing screen
    Select Value For Radio Button    AffectedCCR    ${ccr_data}[AffectedCCR]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteCCRfor' in ${ccr_data}    Select Value From Dropdown    ddlWorkflowTransfer    ${ccr_data}[RouteCCRfor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    ${ccr_data}[Comments]
    Click Element In VLMS    ${Assesment.validation.plan.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    CCR ${ccr_no} has been saved.    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Route to Review CCR For Closure
    [Arguments]    ${ccr_data}    ${ccr_no}    ${username}    ${userpassword}    ${attach_ccr_data}
    [Documentation]    This keyword is used to verify system allows to route review through workflow
    Search And Select The Value From The Section    ${ccr_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Attachment' in ${attach_ccr_data}    Enter Details for Attachemnt Deliverables    ${attach_ccr_data}[Attachment]
    Wait Until Time    2
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    AffectedCCR    ${ccr_data}[AffectedCCR]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteCCRfor' in ${ccr_data}    Select Value From Dropdown    ddlWorkflowTransfer    ${ccr_data}[RouteCCRfor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    ${ccr_data}[Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Approved CCR ${ccr_no} has been routed for CCR Closure review    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To CCR Closure Review Page
    [Arguments]    ${ccr_no}
    [Documentation]    This keyword is used to navigate to the Select CCR for Closure Review page.
    Navigate To Module Tab    Change    Review    CCR Closure    Select CCR for Closure Review    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${ccr_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Review CCR For Closure
    [Arguments]    ${ccr_data}    ${ccr_no}    ${username}    ${userpassword}
    [Documentation]    This keyword is used to verify system allows to complete Reviewer task for CCR closure
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.ccr.ccrclosure.review.page}    ${MEDIUM_WAIT}    Accept CCR Assessment is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible    ${label.change.assess.ccr.select_ccr.accept_ccr.ccr_no}    ${MEDIUM_WAIT}    CCR No Assessment is not visible after waiting ${MEDIUM_WAIT} seconds
    ${ccr_no}    Get Text    ${label.change.assess.ccr.select_ccr.accept_ccr.ccr_no}
    ${expected_message}    Set Variable    CCR Closure Review has been accepted    #CCR ${ccr_no} has been accepted.
    ${button.common.newbtn_name}    Update Dynamic Value    ${button.common.btn_name}    Accept
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.common.newbtn_name}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        Click Button In VLMS    Accept
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup   CCR Closure Review has been accepted    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        #Search And Select The Value From The Section    ${ccr_no}
    END
    IF    'Transfer' in ${ccr_data}    Select Value For Radio Button    rbtntransfer    ${ccr_data}[Transfer]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.assign.authoring.peer_review_completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    IF    '${status}' == 'False'    Javascript Click    ${button.newsubmit/reset}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    CCR Closure for CCR ${ccr_no} has been reviewed
    Set Test Variable    ${EXPECTED_MESSAGE}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Route to Approve CCR For Closure
    [Arguments]    ${ccr_data}    ${ccr_no}    ${username}    ${userpassword}
    [Documentation]    This keyword is used to verify system allows to route review through workflow
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    AffectedCCR    ${ccr_data}[AffectedCCR]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteCCRfor' in ${ccr_data}    Select Value From Dropdown    ddlWorkflowTransfer    ${ccr_data}[RouteCCRfor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    ${ccr_data}[Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Approved CCR ${ccr_no} has been routed for CCR Closure approval    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To CCR Closure Approval Page
    [Arguments]    ${ccr_no}
    [Documentation]    This keyword is used to navigate to the Select CCR for Closure Approval page.
    Navigate To Module Tab    Change    Approve    CCR Closure    Select CCR for Closure Approval    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${ccr_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Approve CCR For Closure
    [Arguments]    ${ccr_data}    ${ccr_no}    ${username}    ${userpassword}
    [Documentation]    This keyword is used to verify system allows to complete Reviewer task for CCR closure
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.ccr.ccrclosure.approval.page}   ${MEDIUM_WAIT}    Accept CCR Assessment is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible    ${label.change.assess.ccr.select_ccr.accept_ccr.ccr_no}    ${MEDIUM_WAIT}    CCR No Assessment is not visible after waiting ${MEDIUM_WAIT} seconds
    ${ccr_no}    Get Text    ${label.change.assess.ccr.select_ccr.accept_ccr.ccr_no}
    ${expected_message}    Set Variable    CCR Closure Approve has been accepted    #CCR ${ccr_no} has been accepted.
    ${button.common.newbtn_name}    Update Dynamic Value    ${button.common.btn_name}    Accept
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.common.newbtn_name}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        Click Button In VLMS    Accept
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup   CCR Closure Approve has been accepted    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        #Search And Select The Value From The Section    ${ccr_no}
    END
    IF    'Transfer' in ${ccr_data}    
        Select Value For Radio Button    rbtntransfer    ${ccr_data}[Transfer]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${ccr_data}[Transfer]' == 'rbtnTransferYes'
            Select Value From Dropdown    ddlTransferto    ${TRANSFER_USER}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Approval' in ${ccr_data}    Select Value For Radio Button    Approval    ${ccr_data}[Approval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    IF    '${status}' == 'False'    Javascript Click    ${button.newsubmit/reset}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${ccr_data}[Transfer]' == 'rbtnTransferYes'
        ${EXPECTED_MESSAGE}    Set Variable    Task has been Transferred
        Set Test Variable    ${EXPECTED_MESSAGE}
    ELSE
        ${EXPECTED_MESSAGE}    Set Variable    CCR Closure for CCR ${ccr_no} has been approved
        Set Test Variable    ${EXPECTED_MESSAGE}
    END
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Terminate CCR from the saved CCR grid
    [Arguments]    ${ter_ccr_data}    ${ccr_entity}
    [Documentation]    This keyword used to verify the save functionality and terminate the saved ccr
    Enter Pre-requisite Details In Initiate CCR    ${ter_ccr_data}    ${ccr_entity}
    Search And Select The Value From The Section And Terminate The Value    ${CCR_NO}    Selected Saved CCR(s) has been terminated successfully    btnMessageOk

Inititate System CCR
    [Arguments]    ${ccr_data}    ${username}    ${userpassword}    ${ccr_entity}
    [Documentation]
    Navigate To Initiate CCR Page
    Enter Pre-requisite Details In Initiate CCR    ${ccr_data}    ${ccr_entity}
    Add Documents Under Define Document Deliverables for System CCR    ${ccr_data}    ${ccr_entity}
    Initiate CCR    ${ccr_data}    ${username}    ${userpassword}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${ccr_data}[SucessMessageOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${PREVIOUS_CCR_NO}    Set Variable    ${CCR_NO}
    Set Suite Variable    ${PREVIOUS_CCR_NO}

Verify User Can Add And Remove Deliverable For Initiate Page
    [Arguments]    ${ccr_data}    ${ccr_entity}
    [Documentation]    This keyword is used to add and remove the deliverables from inititate page
    Add Documents Under Define Document Deliverables for System CCR    ${ccr_data}    ${ccr_entity}
    Remove Documents Under Define Document Deliverables for System CCR    ${ccr_data}

Remove Documents Under Define Document Deliverables for System CCR
    [Arguments]    ${ccr_data}
    [Documentation]    This keyword is used to remove the deliverables from 
    Remove Documents From The Section    Defined Delivery Schedule    ${ccr_data}[defined_content_types]
    Verify Documents Are Removed Under The Section    Defined Delivery Schedule    ${ccr_data}[defined_content_types]

Notification Alert Without Entering Comments In CCR Inititae Page
    [Documentation]
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Initiate CCR
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Mandatory Field Alert    Enter Comments    val1_btnErrorAlertPopok
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To CCR Initiate Screen
    [Arguments]    ${ccr_no}
    [Documentation]    This Keyword is used to navigate to CCR Initiate Screen
    Navigate To Module Tab    Change   Initiate    CCR    Select Initiated CCR    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${ccr_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter 500 Characters And Submit The More Information To CCR Owner
    [Arguments]    ${ccr_no}    ${username}    ${userpassword}
    [Documentation]    This Keyword is used to navigate to CCR Initiate Screen
    ${500_char}    Generate Random String    500    [LETTERS][NUMBERS]
    Enter Text In Mandatory Fields    Comments    ${500_char}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    More Information Provided for CCR ${ccr_no}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Recall CCR In WIP CCR Routed to Stakeholders
    [Arguments]    ${ccr_data}    ${username}    ${userpassword}    ${ccr_no}
    [Documentation]    This Keyword is used to recall the CCR routd to Stakeholder in CCR Owner page
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    WIP CCR Routed to Stakeholders
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    WIP CCR Routed to Stakeholders page is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll To Element    ${button.submit.universal}
    Select Value For Radio Button    gvStakeholder$ctl02$Recall    ${ccr_data}[RecallCCR]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    gvStakeholder$ctl02$CCRTransfer    ${ccr_data}[RecallTransferTask]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF   '${ccr_data}[RecallTransferTask]'=='rdoTranYes'
        Select Dropdown Value With Partial Text    ddlTransferTo    ${REVIEWER}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Process Flow for ${ccr_no} has been modified    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Route Back To Stakeholders Without Selecting The Route CCR Back To Checkbox
    [Arguments]    ${username}    ${userpassword}
    [Documentation]    This keyword is used to Verify Route Back To Stakeholders Without Selecting The Route CCR Back To Checkbox
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    CCR Ready for Routing
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    CCR Ready for Routing page is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select Value For Radio Button    StakeHolders    rdoSHYes
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Notification Popup    Select Stakeholder to Route CCR Back To     val1_btnErrorAlertPopok
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Allow User To Route Back To Stakeholders
    [Arguments]    ${username}    ${userpassword}    ${ccr_no}
    [Documentation]    This keyword is used to allow user to route back to stakeholders after verifing without selecting checkbox
    ${checkbox.select.routeback.selectstakeholder}    Update Dynamic Value    ${checkbox.select}    gvSelectStakeholder_ctl02_chkSelect
    Select Checkbox    ${checkbox.select.routeback.selectstakeholder}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation popup    CCR ${ccr_no} has been routed back to Stakeholders    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Attachment Details in Plan Implementation Page
    [Arguments]    ${attach_ccr_data}
    [Documentation]     This keyword is used to upload attachment document for attchment deliverables
    IF    'Attachment' in ${attach_ccr_data}    Enter Details for Attachemnt Deliverables    ${attach_ccr_data}[Attachment]

Enter Details for Attachemnt Deliverables
    [Arguments]    ${Attachment}
    [Documentation]     This keyword is used to upload attachment document for attchment deliverables
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${count}    Get Element Count    ${label.ccr.planimplementation.authoringgrid.status.attachment}
    ${index}    Set Variable    1
    FOR    ${counter}    IN RANGE    1    ${count}+1
        ${attach}    Split String    ${Attachment}    ,
        ${documentno}    Set Variable    ${attach}[0]
        ${document_title}    Set Variable    ${attach}[1]
        ${document_description}    Set Variable    ${attach}[2]
        ${document_option}    Set Variable    ${attach}[3]
        ${FileName}    Set Variable    ${attach}[4]
        Input Text    (${textbox.ccr.planimplementation.authoringgrid.status.attachment.docno})[${index}]    ${documentno}
        Input Text    (${textbox.ccr.planimplementation.authoringgrid.status.attachment.doctitle})[${index}]    ${document_title}
        Input Text    (${textbox.ccr.planimplementation.authoringgrid.status.attachment.docdes})[${index}]    ${document_description}
        Wait Until Element Is Visible    (${button.ccr.planimplementation.authoringgrid.status.attachment.docoption})[${index}]    ${MEDIUM_WAIT}
        ${status}    Run Keyword And Return Status    Click Element In VLMS    (${button.ccr.planimplementation.authoringgrid.status.attachment.docoption})[${index}]
        IF    '${status}' == 'False'
            Javascript Click    (${button.ccr.planimplementation.authoringgrid.status.attachment.docoption})[${index}]
            Wait Until Time    5
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Choose File    (${textbox.attachments.browse.input})[${index}]    ${EXECDIR}\\ImportFiles\\${FileName}
        Wait Until Time    5
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${status}    Run Keyword And Return Status    Click Element In VLMS    (${button.ccr.planimplementation.authoringgrid.status.attachment.adddocumnet})[${index}]
        IF    '${status}' == 'False'    Javascript Click    (${button.ccr.planimplementation.authoringgrid.status.attachment.adddocumnet})[${index}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Time    3
        ${index}    Evaluate    ${index}+1
    END

Reject Transfer Task For CCR Closure Approval
    [Arguments]    ${username}    ${password}    ${ccr_no}
    [Documentation]    This keyword used to Reject the Transfer Task for CCR closure approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    rbtnSelfTransfer    rbtnTransferAcceptNo
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments with Contains ID    Comments    Reject transffered task for ccr closure approval
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation popup    CCR Closure for CCR ${ccr_no} Approve Transferred task has been rejected    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify CCR status in Inventory screen
    [Arguments]    ${ccr_id}
    [Documentation]    It is used to expand tree view to operational qualification
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Top Menu Icons  Inventory
    Select Frame    ${iframe.framecontent}
    Wait Until Element Is Visible    ${label.home.inventory}    ${MEDIUM_WAIT}    Inventory is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab   CCR
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Entity
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    ${ccr_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Frame    ${iframe.home.inventory_details}
    Wait Until Element Is Visible    lblReViewChangeControl    ${LONG_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Scroll To Element    grvDevelopment_ctl02_lnkgvDEValCode
    ${ccr_doc_no}    Get Text    grvDevelopment_ctl02_lnkgvDEValCode
    Set Suite Variable    ${CCR_DOC_NO}    ${ccr_doc_no}

Prepare Plan Implementation With Deliverables Through Project
    # robocop: disable=too-long-keyword
    [Arguments]    ${ccr_data}    ${ccr_no}    ${username}    ${userpassword}
    [Documentation]    This keyword is used to assign Define deliverables
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Plan Implementation Items
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Plan Implementation Items page is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${label.change.plan.implementationitems.authoring.newentity}    Update Dynamic Value    ${label.change.plan.implementationitems.authoring.entity}    grvDevelopment_ctl02_lblEntityValue
    Wait Until Element Is Visible    ${label.change.plan.implementationitems.authoring.newentity}    ${MEDIUM_WAIT}    Entity is not displayed under Authoring table after waiting for ${MEDIUM_WAIT} seconds
    IF    'deliverables_through_Project' in ${ccr_data}
        ${update.radiobutton.ccr.planimplementation.deliverablethroughproject.no}    Update Dynamic Value    ${radiobutton.ccr.planimplementation.deliverablethroughproject.no}    ${ccr_data}[deliverables_through_Project]
        Click Element In VLMS    ${update.radiobutton.ccr.planimplementation.deliverablethroughproject.no}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${radiobutton.ccr.planimplementation.deliverablethroughproject.save}    ${LONG_WAIT}
        Scroll Till Element Is Visible    ${radiobutton.ccr.planimplementation.deliverablethroughproject.save}
        Click Element In VLMS    ${radiobutton.ccr.planimplementation.deliverablethroughproject.save}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${EXPECTED_MESSAGE}    Set Variable    Implementation Items for CCR ${ccr_no} are triggered through Change Control
        Verify Confirmation Popup    ${EXPECTED_MESSAGE}    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Scroll To Element    ${button.universal.submit}
    IF    'Approval' in ${ccr_data}    Select Value For Radio Button    WFReqCCR    ${ccr_data}[Approval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.universal.submit}
    Wait Until Time    1
    IF    '${ccr_data}[Approval]'=='rdoApprovalReqYes'
        IF    'Workflow' in ${ccr_data}    Select Value From Dropdown    ddlWorkFlow    ${ccr_data}[Workflow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Comments' in ${ccr_data}    Enter Text In Mandatory Fields    Comments    ${ccr_data}[Comments]
    ${button.change.plan.implementationitems.newsubmit}    Update Dynamic Value    ${button.common.name}    btnSubmit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.change.plan.implementationitems.newsubmit}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.change.plan.implementationitems.newsubmit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${userpassword}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Implementation Items for CCR ${ccr_no} have been prepared
    Set Test Variable    ${EXPECTED_MESSAGE}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Define CCR Project Screen
    [Arguments]    ${ccr_no}
    [Documentation]    This keyword is used to navigate to the Define CCR Project screen
    Navigate To Module Tab    Project    Create    Project    Select Project
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${ccr_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.project.create.project_id}    ${MEDIUM_WAIT}    Define Project screen is not visible after waiting for ${MEDIUM_WAIT} seconds
