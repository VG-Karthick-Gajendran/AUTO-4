*** Settings ***
Documentation     This risk resource file has all the risk module keywords
Resource          ../../Config/super.resource


*** Keywords ***
# robocop: disable=unnecessary-string-conversion
Navigate To Risk Assessment Page
    [Documentation]    This keyword will navigate to Risk Assessment Page
    Navigate To Module Tab    Risk    Assess    Risk Assessment    Select Risk Assessment    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details For Risk Level Grid
    [Arguments]    ${risk_assess_data}    ${riskmodel_name}    ${doc_no}=none    ${entity_name}=none
    [Documentation]    This Keyword is used to Create Risk Assessment
    Wait Until Element Is Visible    ${label.risk.assess.risk_assessment.header}    ${MEDIUM_WAIT}    Risk Assessment header is not visible after waiting for ${MEDIUM_WAIT} seconds
    Enter Details In Risk Assessment Page    ${risk_assess_data}    ${riskmodel_name}    ${entity_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${risk_assess_data}[RiskBasedApproach]'=='Requirement Level'
        IF    'DocNo' in ${risk_assess_data}
            ${status}    Run Keyword And Return Status    Select Value From Dropdown    ddlDocument    ${doc_no}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    '${status}'=='False'
                Click Top Menu Icons    Refresh
                Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
                Select Frame    ${iframe.framecontent}
                Enter Details In Risk Assessment Page    ${risk_assess_data}    ${riskmodel_name}
                Select Value From Dropdown    ddlDocument    ${doc_no}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
            Wait Until Element Is Visible    ${label.risk.assess.risk_assessment.risk_level_grid}    ${MEDIUM_WAIT}    Select Risk Level Grid is not visible after waiting for ${MEDIUM_WAIT} seconds
            # Log Actual And Expected Results    "Select Risk Level" Grid is Displayed    "Select Risk Level" Grid should be Displayed
            IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        ELSE
            Select Value From Dropdown with Last Value    ddlDocument
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    ${risk_assessment_id}    Get Text    ${label.risk.assess.risk_assessment.risk_id}
    IF    'ReferenceList' in ${risk_assess_data}
        Enter Details In Risk Level Grid    ${risk_assess_data}    ${entity_name}
    END
    IF    'Save' in ${risk_assess_data}
        ${button.common.save}    Update Dynamic Value    ${button.common.name}    btnSave
        Click Element In VLMS    ${button.common.save}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${EXPECTED_MESSAGE}    Set Variable    Risk Assessment - ${risk_assess_data}[RiskAssessmentName] for ${risk_assessment_id} has been saved
        Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assess_data}[ButtonOption]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Set Suite Variable    ${RISK_ASSESSMENT_ID}    ${risk_assessment_id}
    Set Suite Variable    ${RISK_ASSESSMENT_NAME}    ${risk_assess_data}[RiskAssessmentName]

Enter Details To Create Risk Assessment
    [Arguments]    ${risk_assess_data}    ${risk_assessment_id}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Risk Assessment
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Save' in ${risk_assess_data}
        Search And Select The Value From The Section    ${risk_assessment_id}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Approval' in ${risk_assess_data}
        Select Value For Radio Button    WorkflowReq    ${risk_assess_data}[Approval]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${risk_assess_data}[Approval]'=='rbtnWorkflowYes'
            IF    'WorkFlow' in ${risk_assess_data}    Select Value From Dropdown    ddlWorkflow    ${risk_assess_data}[WorkFlow]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    'RouteTaskFor' in ${risk_assess_data}    Select Value From Dropdown    ddlWorkflowTransfer    ${risk_assess_data}[RouteTaskFor]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    IF    'Comments' in ${risk_assess_data}    Enter Comments/Description    txtComments    ${risk_assess_data}[Comments]
    IF    'Button' in ${risk_assess_data}    Select Submit/Reset Button    ${risk_assess_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'eSign' in ${risk_assess_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteTaskFor' in ${risk_assess_data}
        IF    '${risk_assess_data}[RouteTaskFor]'=='Review'
            ${EXPECTED_MESSAGE}    Set Variable    Risk Assessment - ${RISK_ASSESSMENT_NAME} for ${risk_assessment_id} has been routed for Review
        ELSE IF    '${risk_assess_data}[RouteTaskFor]'=='Approval'
            ${EXPECTED_MESSAGE}    Set Variable    Risk Assessment - ${RISK_ASSESSMENT_NAME} for ${risk_assessment_id} has been routed for Approval
        END
    ELSE
        ${EXPECTED_MESSAGE}    Set Variable    Risk Assessment - ${RISK_ASSESSMENT_NAME} for ${risk_assessment_id} has been created
    END
    RETURN    ${EXPECTED_MESSAGE}

Enter Details In Risk Assessment Page
    [Arguments]    ${risk_assess_data}    ${riskmodel_name}    ${entity_name}=none
    [Documentation]    This Keyword is used to Enter Details in Risk Assessment Page
    IF    'TaskType' in ${risk_assess_data}    Select Value For Radio Button    DocumentType    ${risk_assess_data}[TaskType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${risk_assess_data}[TaskType]'=='rbtRevision'
        IF    'SelectRiskAssessmentID' in ${risk_assess_data}    Select Value From Dropdown    ddlParentCode    ${risk_assess_data}[SelectRiskAssessmentID]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'RiskAssessmentName' in ${risk_assess_data}    Enter Text In Mandatory Fields    GroupName    ${risk_assess_data}[RiskAssessmentName]
    IF    'RiskAssessmentForm' in ${risk_assess_data}    Select Value From Dropdown    ddlGroupType    ${risk_assess_data}[RiskAssessmentForm]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'IsRiskRequired' in ${risk_assess_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.risk.assess.risk_assessment.risk_required}    ${MEDIUM_WAIT}    Risk Required textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
        Input Text    ${textbox.risk.assess.risk_assessment.risk_required}    ${risk_assess_data}[IsRiskRequired]
    END
    IF    'IsRiskFrameworkRequired' in ${risk_assess_data}    Input Text    ${textbox.risk.assess.risk_assessment.risk_framework_required}    ${risk_assess_data}[IsRiskFrameworkRequired]
    IF    'RiskBasedApproach' in ${risk_assess_data}    Select Value From Dropdown    ddlProcessbased    ${risk_assess_data}[RiskBasedApproach]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RiskModel' in ${risk_assess_data}
        Select Dropdown Value With Partial Text    ddlRiskType    ${riskmodel_name}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'AutoPopulatedFields' in ${risk_assess_data}    Verify Multiple Texts In A Page    ${risk_assess_data}[AutoPopulatedFields]
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EntitySelection' in ${risk_assess_data}
        IF    '${risk_assess_data}[RiskBasedApproach]'=='System Level'
            IF    '${entity_name}' != 'none'
                click Tree Details    ${risk_assess_data}[Category]    ${risk_assess_data}[SubCategory]    ${entity_name}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Click Button In VLMS    Save Entities
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ELSE
                click Tree Details    ${risk_assess_data}[Category]    ${risk_assess_data}[SubCategory]    ${risk_assess_data}[EntitySelection]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Click Button In VLMS    Save Entities
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        ELSE
            IF    '${entity_name}' != 'none'
                Click Element In VLMS    ${label.content.assign.document.initiate.entity_search}
                Input Text    ${label.content.assign.document.initiate.entity_search}    ${entity_name}
                ${label.content.assign.document.initiate.newentity}    Update Dynamic Value    ${label.content.assign.document.initiate.entity}    ${entity_name}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Wait Until Element Is Visible    ${label.content.assign.document.initiate.newentity}    ${MEDIUM_WAIT}    ${entity_name} is not visible after waiting for ${MEDIUM_WAIT} seconds
                Click Element In VLMS    ${label.content.assign.document.initiate.newentity}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ELSE
                Click Element In VLMS    ${label.content.assign.document.initiate.entity_search}
                Input Text    ${label.content.assign.document.initiate.entity_search}    ${risk_assess_data}[EntitySelection]
                ${label.content.assign.document.initiate.newentity}    Update Dynamic Value    ${label.content.assign.document.initiate.entity}    ${risk_assess_data}[EntitySelection]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Wait Until Element Is Visible    ${label.content.assign.document.initiate.newentity}    ${MEDIUM_WAIT}    ${risk_assess_data}[EntitySelection] is not visible after waiting for ${MEDIUM_WAIT} seconds
                Click Element In VLMS    ${label.content.assign.document.initiate.newentity}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FoundationContentType' in ${risk_assess_data}    Select Value From Dropdown    ddlValType    ${risk_assess_data}[FoundationContentType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details In Risk Level Grid
    [Arguments]    ${risk_assess_data}    ${entity_name}=none
    [Documentation]    This Keyword is used to Enter Details in Risk Level Grid
    ${index}    Set Variable    0
    @{Severities_list}    Split String    ${risk_assess_data}[Severities]    ,
    @{Probabilities_list}    Split String    ${risk_assess_data}[Probabilities]    ,
    @{Detectabilities_list}    Split String    ${risk_assess_data}[Detectabilities]    ,
    @{ref_list}    Split String    ${risk_assess_data}[ReferenceList]    ,
    Click Element In VLMS    //span[@id="max"]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    FOR    ${key}    IN    @{ref_list}
        IF    '${entity_name}' != 'none'
            ${label.risk.assess.risk_assessment.risk_level_grid.newref_row}    Update Dynamic Value    ${label.risk.assess.risk_assessment.risk_level_grid.ref_row}    ${entity_name}
        ELSE
            ${label.risk.assess.risk_assessment.risk_level_grid.newref_row}    Update Dynamic Value    ${label.risk.assess.risk_assessment.risk_level_grid.ref_row}    ${key}
        END
        ${row}    SeleniumLibrary.Get Element Attribute    ${label.risk.assess.risk_assessment.risk_level_grid.newref_row}    fpkey
        Scroll Element Into View    ${label.risk.assess.risk_assessment.risk_level_grid.newref_row}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Values For The Fields Under Deliverable Section    ${row}    ${risk_assess_data}[SeverityColumn]    ${Severities_list}[${index}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Values For The Fields Under Deliverable Section    ${row}    ${risk_assess_data}[ProbabilityColumn]    ${Probabilities_list}[${index}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Values For The Fields Under Deliverable Section    ${row}    ${risk_assess_data}[DetectabilityColumn]    ${Detectabilities_list}[${index}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${index}    Evaluate    ${index}+1
        IF    '${risk_assess_data}[RiskBasedApproach]'=='Requirement Level'
            ${label.risk.assess.risk_assessment.risk_level_grid.ref_row.newrisk_process}    Update Dynamic Value    ${label.risk.assess.risk_assessment.risk_level_grid.ref_row.risk_process}    ${row}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Press Keys    ${label.risk.assess.risk_assessment.risk_level_grid.ref_row.newrisk_process}    BACKSPACE
            ${risk_process_Id}    Get Text    ${label.risk.assess.risk_assessment.risk_level_grid.ref_row.newrisk_process}
            Log    Risk Process ${risk_process_Id} is displayed for ${key} under Process Condition column
        END
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END
    Click Element In VLMS    //span[@id="max"]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Create Custom Risk Model
    [Arguments]    ${riskmodel_data}    ${username}    ${password}
    [Documentation]    This keyword is used to create custom risk model
    Enter Details In Create Risk Model Page    ${riskmodel_data}
    IF    'ProcessModel' in ${riskmodel_data}    Select Value From Dropdown    select2-ddlProcessbased-container    ${riskmodel_data}[ProcessModel]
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
            Enter Values In Added Additional Factor Level Grid    ${section_name}    ${section_details}
            Verify Entered Details Under Added Additional Factor Level Grid    ${section_name}    ${no_of_rows}    ${section_details}
        END
    END
    IF    'Button' in ${riskmodel_data}    Select Submit/Reset Button    ${riskmodel_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Handle Electronic Sign    ${username}    ${password}    Submit    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${RISKMODEL_NAME}    Set Variable    ${riskmodel_data}[RiskModelName]
    Set Suite Variable    ${RISKMODEL_NAME}
    ${EXPECTED_MESSAGE}    Set Variable    ${riskmodel_data}[RiskModelName] Risk Model has been created
    Set Test Variable    ${EXPECTED_MESSAGE}

Verify Additional Factor Level Dropdown Field Is Displayed
    [Documentation]    This keyword is used to Verify fields No. of Additional Factor Levels under Select Additional Factor(s).
    Run Keyword And Continue On Failure    Wait Until Element Is Visible   ${label.risk.create.riskmodel.additionalfactor}    ${MEDIUM_WAIT}    No. of Additional Factor field is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Verify Number Of Rows Dropdown Field Is Displayed
    [Arguments]    ${sectionname}
    [Documentation]    This keyword is used to Verify the No. of rows dropdown field under a section
    ${dropdown.risk.create.riskmodel.newnoof_rows}    Update Dynamic Value    ${dropdown.risk.create.riskmodel.noof_rows}    ${sectionname}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible   ${dropdown.risk.create.riskmodel.newnoof_rows}    ${MEDIUM_WAIT}    No. of rows dropdown field is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Get Values From A Section In Create Risk Model Page
    [Arguments]    ${section_name}    ${fieldname}    ${row}
    [Documentation]    This Keyword is used to get values from the section in Create Risk Model Page
    ${textbox.risk.create.riskmodel.severity.newlevelname}    Update Dynamic Values   (${textbox.risk.create.riskmodel.severity.levelname})[${row}]    ${section_name}    ${fieldname}
    ${value}    Get Value    ${textbox.risk.create.riskmodel.severity.newlevelname}
    RETURN    ${value}

Verify Value For Dropdown Fields
    [Arguments]    ${expected_value}    ${dropdown_id}
    [Documentation]    This keyword is used to get the text from the dropdowns and Verify for the fields under Business Rule for Requirement level section
    ${label.risk.create.riskmodel.severity.newno_ofrows}    Update Dynamic Value    ${label.content.create.tracematrix}   ${dropdown_id}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.risk.create.riskmodel.severity.newno_ofrows}    ${MEDIUM_WAIT}
    ${actual_value}    Run Keyword And Continue On Failure    Get Text    ${label.risk.create.riskmodel.severity.newno_ofrows}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Should Be Equal    ${actual_value}    ${expected_value}

Enter Details In Select Additional Factors Section
    [Arguments]    ${risk_data}
    [Documentation]    This keyword is used to enter data for fields under select additional factors section
    @{factorlevel_names}    Split String    ${risk_data}[FactorLevelNames]    ,
    @{factorlevel_descriptions}    Split String    ${risk_data}[FactorLevelDescriptions]    ,
    @{field_types}    Split String    ${risk_data}[FieldTypes]    ,
    ${count}    Get Length    ${factorlevel_names}
    ${index}    Set Variable    1
    FOR    ${key}    IN RANGE    0    ${count}
        IF    '${factorlevel_names}[${key}]'!='None'
            Wait Until Element Is Visible    (${textbox.risk.create.riskmodel.select_additional_factors.factorlevel_name})[${index}]    ${MEDIUM_WAIT}    Factor Level Name is not visible after waiting for ${MEDIUM_WAIT} seconds
            Input Text    (${textbox.risk.create.riskmodel.select_additional_factors.factorlevel_name})[${index}]    ${factorlevel_names}[${key}]
        END
        IF    '${factorlevel_descriptions}[${key}]'!='None'
            Wait Until Element Is Visible    (${textbox.risk.create.riskmodel.select_additional_factors.description})[${index}]    ${MEDIUM_WAIT}    Description is not visible after waiting for ${MEDIUM_WAIT} seconds
            Input Text    (${textbox.risk.create.riskmodel.select_additional_factors.description})[${index}]    ${factorlevel_descriptions}[${key}]
        END
        IF    '${field_types}[${key}]'!='None'
            ${radiobutton.risk.riskmodel.additional_factors.newfield_type}    Update Dynamic Value    ${radiobutton.risk.riskmodel.additional_factors.field_type}    ${field_types}[${key}]
            Click Element In VLMS    (${radiobutton.risk.riskmodel.additional_factors.newfield_type})[${index}]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        ${index}    Evaluate    ${index}+1
    END

Enter Value For The Selected Section TextField
    [Arguments]    ${section_name}    ${field_name}    ${row}    ${value}
    [Documentation]    This Keyword is used to enter data into the text field
    ${textbox.risk.create.riskmodel.severity.newlevel}    Update Dynamic Values     ${textbox.risk.create.riskmodel.severity.levelname}    ${section_name}    ${field_name}
    IF    '${value}'!='None'
        Wait Until Element Is Visible    (${textbox.risk.create.riskmodel.severity.newlevel})[${row}]    ${MEDIUM_WAIT}    ${field_name} is not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Input Text    (${textbox.risk.create.riskmodel.severity.newlevel})[${row}]    ${value}
    END

Enter Details In Create Risk Model Page
    # robocop: disable=too-long-keyword
    [Arguments]    ${riskmodel_data}
    [Documentation]    This keyword is used to enter details in Create Risk Model Page
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Create Risk Model Levels
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Create Risk Model Levels page is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RiskModelName' in ${riskmodel_data}    Enter Text In Mandatory Fields    RiskType    ${riskmodel_data}[RiskModelName]
    IF    'Justification' in ${riskmodel_data}    Enter Comments/Description    txtJustify    ${riskmodel_data}[Justification]
    IF    'Description' in ${riskmodel_data}    Enter Comments/Description    txtDescription    ${riskmodel_data}[Description]
    IF    'RiskModel' in ${riskmodel_data}    Select Value From Dropdown    ddlRiskModel    ${riskmodel_data}[RiskModel]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Additional Factor Level Dropdown Field Is Displayed
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Details In Select Risk Factors Section    ${riskmodel_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Details In Derivative Factor Section    ${riskmodel_data}
    IF    'RFSectionDetails' in ${riskmodel_data}
        @{rf_section_details}    Split String    ${riskmodel_data}[RFSectionDetails]    ||
        FOR    ${key}    IN    @{rf_section_details}
            @{section_list}    Split String    ${key}    -
            ${section_name}    Set Variable    ${section_list}[0]
            ${no_of_rows}    Set Variable    ${section_list}[1]
            ${section_details}    Set Variable    ${section_list}[2]
            Select The Section And Enter Number Of Rows    ${section_name}    ${no_of_rows}
            Enter Values In Added Risk Factor Level Grid    ${section_name}    ${section_details}
            Verify Entered Details Under Added Risk Factor Level Grid    ${section_name}    ${no_of_rows}    ${section_details}
        END
    END
    IF    'DFSectionDetails' in ${riskmodel_data}
        @{der_section_details}    Split String    ${riskmodel_data}[DFSectionDetails]    ||
        FOR    ${key}    IN    @{der_section_details}
            @{section_list}    Split String    ${key}    -
            ${section_name}    Set Variable    ${section_list}[0]
            ${no_of_rows}    Set Variable    ${section_list}[1]
            ${section_details}    Set Variable    ${section_list}[2]
            Select The Section And Enter Number Of Rows    ${section_name}    ${no_of_rows}
            Enter Details In Added Derivative Factor Grid    ${section_name}    ${section_details}
        END
    END

Enter Details In Select Risk Factors Section
    [Arguments]    ${riskmodel_data}
    [Documentation]    This keyword is used to enter details in "Select Risk Factors" Section
    IF  'RiskFactorLevel' in ${riskmodel_data}    Select Value From Dropdown    ddlNoofRiskType    ${riskmodel_data}[RiskFactorLevel]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RiskFactorLevelNames' in ${riskmodel_data}
        ${index}    Set Variable    1
        @{factor_level_names}    Split String    ${riskmodel_data}[RiskFactorLevelNames]    ,
        ${count}    Get Length    ${factor_level_names}
        @{factor_level_descriptions}    Split String    ${riskmodel_data}[RiskFactorLevelDescriptions]    ,
        FOR    ${key}    IN RANGE    0    ${count}
            IF    '${factor_level_names}[${key}]'!='None'
                Wait Until Element Is Visible    (${textbox.risk.create.riskmodel.select_risk_factors.factorlevel_name})[${index}]    ${MEDIUM_WAIT}    Factor Level Name is not visible after waiting for ${MEDIUM_WAIT} seconds
                Input Text    (${textbox.risk.create.riskmodel.select_risk_factors.factorlevel_name})[${index}]    ${factor_level_names}[${key}]
            END
            IF    '${factor_level_descriptions}[${key}]'!='None'
                Wait Until Element Is Visible    (${textbox.risk.create.riskmodel.select_risk_factors.factorlevel_description})[${index}]    ${MEDIUM_WAIT}    Factor Level Description is not visible after waiting for ${MEDIUM_WAIT} seconds
                Input Text    (${textbox.risk.create.riskmodel.select_risk_factors.factorlevel_description})[${index}]    ${factor_level_descriptions}[${key}]
            END
            ${index}    Evaluate    ${index}+1
        END
    END
    Click Element In VLMS    ${button.risk.create.riskmodel.select_risk_factors.save_risk_factor}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details In Derivative Factor Section
    [Arguments]    ${riskmodel_data}
    [Documentation]    This keyword is used to enter data for fields under Derivative Factor Section
    Wait Until Element Is Visible    ${link.risk.create.riskmodel.derivative_factor.add}    ${MEDIUM_WAIT}    Add Link is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DerivativeFactors' in ${riskmodel_data}
        @{derivative_factors}    Split String    ${riskmodel_data}[DerivativeFactors]    |
        FOR    ${key}    IN    @{derivative_factors}
            @{list}    Split String    ${key}    =
            ${der_factor_name}    Set Variable    ${list}[0]
            ${factor_operators}    Set Variable    ${list}[1]
            @{factor_oper_list}    Split String    ${factor_operators}    ,
            Wait Until Element Is Visible    ${textbox.risk.create.riskmodel.derivative_factor.factor_name}    ${MEDIUM_WAIT}    Factor Name is not visible after waiting for ${MEDIUM_WAIT} seconds
            Input Text    ${textbox.risk.create.riskmodel.derivative_factor.factor_name}    ${der_factor_name}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Element In VLMS    ${link.risk.create.riskmodel.derivative_factor.add}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${index}    Set Variable    1
            FOR    ${key1}    IN    @{factor_oper_list}
                @{list}    Split String    ${key1}    $
                ${factor_name}    Set Variable    ${list}[0]
                ${add_link}    Set Variable    ${list}[1]
                ${operator}    Set Variable    ${list}[2]
                ${dropdown.risk.create.riskmodel.derivative_factor.newfactor}    Update Dynamic Value    ${dropdown.risk.create.riskmodel.derivative_factor.factor}    ${der_factor_name}
                Wait Until Element Is Visible    (${dropdown.risk.create.riskmodel.derivative_factor.newfactor})[${index}]    ${MEDIUM_WAIT}    Factor dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Select From List By Label    (${dropdown.risk.create.riskmodel.derivative_factor.newfactor})[${index}]    ${factor_name}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                IF    '${add_link}'=='Add'
                    ${link.risk.create.riskmodel.derivative_factor.factor_name.newadd}    Update Dynamic Value    ${link.risk.create.riskmodel.derivative_factor.factor_name.add}    ${der_factor_name}
                    Wait Until Element Is Visible    (${link.risk.create.riskmodel.derivative_factor.factor_name.newadd})[${index}]    ${MEDIUM_WAIT}    Add link is not visible after waiting for ${MEDIUM_WAIT} seconds
                    Click Element In VLMS    (${link.risk.create.riskmodel.derivative_factor.factor_name.newadd})[${index}]
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                    ${dropdown.risk.create.riskmodel.derivative_factor.newoperator}    Update Dynamic Value    ${dropdown.risk.create.riskmodel.derivative_factor.operator}    ${der_factor_name}
                    Wait Until Element Is Visible    (${dropdown.risk.create.riskmodel.derivative_factor.newoperator})[${index}]    ${MEDIUM_WAIT}    Operator dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
                    Select From List By Label    (${dropdown.risk.create.riskmodel.derivative_factor.newoperator})[${index}]    ${operator}
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                END
                ${index}    Evaluate    ${index}+1
            END
        END
    END
    Click Button In VLMS    Save Risk Factor
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Values In Added Risk Factor Level Grid
    [Arguments]    ${section_name}    ${section_details}
    [Documentation]    This keyword is used to enter values for fields under Added Risk Factor level Grid
    @{section_values}    Split String    ${section_details}    |
    ${rows}    Get Length    ${section_values}
    FOR    ${row}    IN RANGE    1    ${rows}+1
        ${index}    Evaluate    ${row}-1
        ${row_values}    Split String    ${section_values}[${index}]    ,
        Enter Value For The Selected Section TextField    ${section_name}    txtFieldTitle    ${row}    ${row_values}[0]
        Enter Value For The Selected Section TextField    ${section_name}    txtFrom    ${row}    ${row_values}[1]
        Enter Value For The Selected Section TextField    ${section_name}    txtTo    ${row}    ${row_values}[2]
        Enter Value For The Selected Section TextField    ${section_name}    txtFieldDesc    ${row}    ${row_values}[3]
    END

Verify Entered Details Under Added Risk Factor Level Grid
    [Arguments]    ${section_name}    ${no_of_rows}    ${section_details}
    [Documentation]    This keyword is used to Verify Entered Details Under Added Risk Factor Level Grid
    ${dropdown.risk.create.riskmodel.newnoof_rows}    Update Dynamic Value    ${dropdown.risk.create.riskmodel.noof_rows}    ${section_name}
    ${selected_rows}    Get Selected List Label    ${dropdown.risk.create.riskmodel.newnoof_rows}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Should Be Equal    ${selected_rows}    ${no_of_rows}
    @{section_values}    Split String    ${section_details}    |
    ${rows}    Get Length    ${section_values}
    FOR    ${row}    IN RANGE    1    ${rows}+1
        ${index}    Evaluate    ${row}-1
        ${row_values}    Split String    ${section_values}[${index}]    ,
        ${value1}    Get Values From A Section In Create Risk Model Page    ${section_name}    txtFieldTitle    ${row}
        ${value2}    Get Values From A Section In Create Risk Model Page    ${section_name}    txtFrom    ${row}
        ${value3}    Get Values From A Section In Create Risk Model Page    ${section_name}    txtTo    ${row}
        ${value4}    Get Values From A Section In Create Risk Model Page    ${section_name}    txtFieldDesc    ${row}
        @{list1}    Create List    ${value1}    ${value2}    ${value3}    ${value4}
        Remove Values From List    ${list1}    ${EMPTY}
        Remove Values From List    ${row_values}    None
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        Run Keyword And Continue On Failure    Lists Should Be Equal    ${list1}    ${row_values}
    END

Select The Section And Enter Number Of Rows
    [Arguments]    ${section_name}    ${no_of_rows}
    [Documentation]    This keyword is used to Select the Section and Enter Number of Rows in Create Risk Model Page
    ${label.risk.riskmodel.newsection}    Update Dynamic Value    ${label.risk.riskmodel.section}    ${section_name}
    Wait Until Element Is Visible    ${label.risk.riskmodel.newsection}    ${MEDIUM_WAIT}    ${section_name} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${label.risk.riskmodel.newsection}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Number Of Rows Dropdown Field Is Displayed    ${section_name}
    ${dropdown.risk.create.riskmodel.newnoof_rows}    Update Dynamic Value    ${dropdown.risk.create.riskmodel.noof_rows}    ${section_name}
    IF    '${no_of_rows}'!='None'    Select From List By Label    ${dropdown.risk.create.riskmodel.newnoof_rows}    ${no_of_rows}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details In Added Derivative Factor Grid
    [Arguments]    ${section_name}    ${section_details}
    [Documentation]    This keyword is used to enter values for fields under Added Derivative Factor Grid
    @{severity_values}    Split String    ${section_details}    |
    ${rows}    Get Length    ${severity_values}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    FOR    ${row}    IN RANGE    1    ${rows}+1
        ${index}    Evaluate    ${row}-1
        ${row_values}    Split String    ${severity_values}[${index}]    ,
        Enter Value For The Selected Section TextField    ${section_name}    txtFieldTitle    ${row}    ${row_values}[0]
        Enter Value For The Selected Section TextField    ${section_name}    txtFrom    ${row}    ${row_values}[1]
        Enter Value For The Selected Section TextField    ${section_name}    txtTo    ${row}    ${row_values}[2]
        ${dropdown.risk.create.riskmodel.added_der_factor_section.newcolor_code}    Update Dynamic Value    ${dropdown.risk.create.riskmodel.added_der_factor_section.color_code}    ${section_name}
        IF    '${row_values}[3]'!='None'    Select From List By Label    (${dropdown.risk.create.riskmodel.added_der_factor_section.newcolor_code})[${row}]    ${row_values}[3]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Value For The Selected Section TextField    ${section_name}    txtFieldDesc    ${row}    ${row_values}[4]
    END

Enter And Verify Details In Business Rule For Requirement Level Section
    # robocop: disable=too-long-keyword
    [Arguments]    ${riskmodel_data}
    [Documentation]    This keyword is used to enter the values for the fields under business rule for requirement level section
    Wait Until Element Is Visible    ${label.risk.riskmodel.business_rule_section}    ${MEDIUM_WAIT}    Business Rule For Requirement Level is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'BusinessRuleDetails' in ${riskmodel_data}
        @{business_rule_details}    Split String    ${riskmodel_data}[BusinessRuleDetails]    ||
        ${rowno}    Set Variable    2
        FOR    ${key}    IN    @{business_rule_details}
            @{list}    Split String    ${key}    =
            ${business_rule_index}     Set Variable    ${list}[0]
            ${process_condition}    Set Variable    ${list}[1]
            ${business_details}    Set Variable    ${list}[2]
            ${add_rule}    Set Variable    ${list}[3]
            @{details}    Split String    ${business_details}    |
            ${index}    Set Variable    1
            FOR    ${key1}    IN    @{details}
                @{row_list}    Split String    ${key1}    ,
                ${risk_factor}    Set Variable    ${row_list}[0]
                ${condition}    Set Variable    ${row_list}[1]
                ${score_from}    Set Variable    ${row_list}[2]
                ${score_to}    Set Variable    ${row_list}[3]
                ${add_link}    Set Variable    ${row_list}[4]
                ${operator}    Set Variable    ${row_list}[5]
                IF    '${risk_factor}'!='None'
                    ${dropdown.risk.create.riskmodel.business_rule.newriskfactor}    Update Dynamic Value    ${dropdown.risk.create.riskmodel.business_rule.riskfactor}    ${business_rule_index}
                    Wait Until Element Is Visible    (${dropdown.risk.create.riskmodel.business_rule.newriskfactor})[${index}]    ${MEDIUM_WAIT}    Risk Factor dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
                    Select From List By Label    (${dropdown.risk.create.riskmodel.business_rule.newriskfactor})[${index}]    ${risk_factor}
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                END
                IF    '${condition}'!='None'
                    ${dropdown.risk.create.riskmodel.business_rule.newcondition}    Update Dynamic Value    ${dropdown.risk.create.riskmodel.business_rule.condition}    ${business_rule_index}
                    Select From List By Label    (${dropdown.risk.create.riskmodel.business_rule.newcondition})[${index}]    ${condition}
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                END
                IF    '${score_from}'!='None'
                    ${textbox.risk.create.riskmodel.business_rule.newscore_from}    Update Dynamic Value    ${textbox.risk.create.riskmodel.business_rule.score_from}    ${business_rule_index}
                    Input Text    (${textbox.risk.create.riskmodel.business_rule.newscore_from})[${index}]    ${score_from}
                END
                IF    '${score_to}'!='None'
                    ${textbox.risk.create.riskmodel.business_rule.newscore_to}    Update Dynamic Value    ${textbox.risk.create.riskmodel.business_rule.score_to}    ${business_rule_index}
                    Input Text    (${textbox.risk.create.riskmodel.business_rule.newscore_to})[${index}]    ${score_to}
                END
                IF    '${add_link}'=='Add'
                    ${link.risk.create.riskmodel.business_rule.operator.newadd}    Update Dynamic Value    ${link.risk.create.riskmodel.business_rule.operator.add}    ${business_rule_index}
                    Wait Until Element Is Visible    (${link.risk.create.riskmodel.business_rule.operator.newadd})[${index}]    ${MEDIUM_WAIT}    Add link is not visible after waiting for ${MEDIUM_WAIT} seconds
                    Click Element In VLMS    (${link.risk.create.riskmodel.business_rule.operator.newadd})[${index}]
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                    ${dropdown.risk.create.riskmodel.business_rule.newoperator}    Update Dynamic Value    ${dropdown.risk.create.riskmodel.business_rule.operator}    ${business_rule_index}
                    Wait Until Element Is Visible    (${dropdown.risk.create.riskmodel.business_rule.newoperator})[${index}]    ${MEDIUM_WAIT}    Operator dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
                    Select From List By Label    (${dropdown.risk.create.riskmodel.business_rule.newoperator})[${index}]    ${operator}
                    Wait Until Progressbar With IFrame    ${LONG_WAIT}
                END
                @{row_values}    Create List    ${risk_factor}    ${condition}    ${score_from}    ${score_to}
                Verify Business Rule For Requirement Level Section Fields    ${business_rule_index}    ${index}    ${row_values}
                ${index}    Evaluate    ${index}+1
            END
            IF    '${process_condition}'!='None'
                ${dropdown.risk.create.riskmodel.business_rule.newprocess_condition}    Update Dynamic Value    ${dropdown.risk.create.riskmodel.business_rule.process_condition}    ${business_rule_index}
                Wait Until Element Is Visible    ${dropdown.risk.create.riskmodel.business_rule.newprocess_condition}    ${MEDIUM_WAIT}    Process condition dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
                Select Dropdown Value With Partial Text    select2-gvBusinessruleReq_ctl0${rowno}_ddlProcessRequirement-container   ${process_condition}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
            IF    '${add_rule}'=='AddRule'
                ${link.risk.create.riskmodel.business_rule.process_cond.newadd}    Update Dynamic Value    ${link.risk.create.riskmodel.business_rule.process_cond.add}    ${business_rule_index}
                Wait Until Element Is Visible    ${link.risk.create.riskmodel.business_rule.process_cond.newadd}    ${MEDIUM_WAIT}    Add link is not visible after waiting for ${MEDIUM_WAIT} seconds
                Click Element In VLMS    ${link.risk.create.riskmodel.business_rule.process_cond.newadd}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        ${rowno}    Evaluate    ${rowno}+1
        END
    END

Verify Business Rule For Requirement Level Section Fields
    [Arguments]    ${business_rule_index}    ${index}    ${row_values}
    [Documentation]    This keyword is used to Verify fields under business rule for requirement section
    ${dropdown.risk.create.riskmodel.business_rule.newriskfactor}    Update Dynamic Value    ${dropdown.risk.create.riskmodel.business_rule.riskfactor}    ${business_rule_index}
    ${value1}    Get Selected List Label    (${dropdown.risk.create.riskmodel.business_rule.newriskfactor})[${index}]
    ${dropdown.risk.create.riskmodel.business_rule.newcondition}    Update Dynamic Value    ${dropdown.risk.create.riskmodel.business_rule.condition}    ${business_rule_index}
    ${value2}    Get Selected List Label    (${dropdown.risk.create.riskmodel.business_rule.newcondition})[${index}]
    ${textbox.risk.create.riskmodel.business_rule.newscore_from}    Update Dynamic Value    ${textbox.risk.create.riskmodel.business_rule.score_from}    ${business_rule_index}
    ${value3}    Get Value    (${textbox.risk.create.riskmodel.business_rule.newscore_from})[${index}]
    ${textbox.risk.create.riskmodel.business_rule.newscore_to}    Update Dynamic Value    ${textbox.risk.create.riskmodel.business_rule.score_to}    ${business_rule_index}
    ${value4}    Get Value    (${textbox.risk.create.riskmodel.business_rule.newscore_to})[${index}]
    @{list1}    Create List    ${value1}    ${value2}    ${value3}    ${value4}
    Remove Values From List    ${list1}    ${EMPTY}
    Remove Values From List    ${row_values}    None
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Lists Should Be Equal    ${list1}    ${row_values}

Enter Values In Added Additional Factor Level Grid
    [Arguments]    ${section_name}    ${section_details}
    [Documentation]    This keyword is used to Enter Values In Added Additional Factor Level Grid
    @{section_values}    Split String    ${section_details}    |
    ${rows}    Get Length    ${section_values}
    FOR    ${row}    IN RANGE    1    ${rows}+1
        ${index}    Evaluate    ${row}-1
        ${row_values}    Split String    ${section_values}[${index}]    ,
        Enter Value For The Selected Section TextField    ${section_name}    txtFieldTitle    ${row}    ${row_values}[0]
        Enter Value For The Selected Section TextField    ${section_name}    txtFieldDesc    ${row}    ${row_values}[1]
    END

Verify Entered Details Under Added Additional Factor Level Grid
    [Arguments]    ${section_name}    ${no_of_rows}    ${section_details}
    [Documentation]    This keyword is used to Verify Entered Details Under Added Additional Factor Level Grid
    ${dropdown.risk.create.riskmodel.newnoof_rows}    Update Dynamic Value    ${dropdown.risk.create.riskmodel.noof_rows}    ${section_name}
    ${selected_rows}    Get Selected List Label    ${dropdown.risk.create.riskmodel.newnoof_rows}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Should Be Equal    ${selected_rows}    ${no_of_rows}
    @{section_values}    Split String    ${section_details}    |
    ${rows}    Get Length    ${section_values}
    FOR    ${row}    IN RANGE    1    ${rows}+1
        ${index}    Evaluate    ${row}-1
        ${row_values}    Split String    ${section_values}[${index}]    ,
        ${value1}    Get Values From A Section In Create Risk Model Page    ${section_name}    txtFieldTitle    ${row}
        ${value2}    Get Values From A Section In Create Risk Model Page    ${section_name}    txtFieldDesc    ${row}
        @{list1}    Create List    ${value1}    ${value2}
        Remove Values From List    ${list1}    ${EMPTY}
        Remove Values From List    ${row_values}    None
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        Run Keyword And Continue On Failure    Lists Should Be Equal    ${list1}    ${row_values}
    END

Navigate To Review Risk Assessment Page
    [Arguments]    ${section_name}
    [Documentation]    This keyword will navigate to Review Risk Assessment Page
    Navigate To Module Tab    Risk    Review    Risk Assessment    Select Risk Assessment to Review    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${section_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Accept And Review Risk Assessment
    [Arguments]    ${risk_assess_data}    ${username}    ${password}
    [Documentation]    This keyword will accept and review risk assessment
    Click Accept Button And Accept The Popup    Review Risk Assessment has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Transfer' in ${risk_assess_data}    Select Value For Radio Button    rbtntransfer    ${risk_assess_data}[Transfer]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.assign.authoring.peer_review_completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    ${risk_assess_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}    Submit
    ${EXPECTED_MESSAGE}    Set Variable    Risk Assessment - ${RISK_ASSESSMENT_NAME} for ${risk_assessment_id} has been Reviewed
    RETURN    ${EXPECTED_MESSAGE}

Navigate To Risk Assessment Page With Task
    [Arguments]    ${section_name}
    [Documentation]    This keyword will navigate to Risk Assessment Page
    Navigate To Module Tab    Risk    Assess    Risk Assessment    Select Risk Assessment    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${section_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Route The Reviewed Risk Assessment For Approval
    [Arguments]    ${risk_assess_data}    ${risk_assessment_id}    ${username}    ${password}
    [Documentation]    This keyword will route the reviewed risk asessment to apporval
    Select Value From Dropdown    ddlWorkflowTransfer    Approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments/Description    txtComments    ${risk_assess_data}[Comments]
    Select Submit/Reset Button    ${risk_assess_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Risk Assessment - ${RISK_ASSESSMENT_NAME} for ${risk_assessment_id} has been routed for Approval
    RETURN    ${EXPECTED_MESSAGE}

Navigate To Edit Risk Assessment Page
    [Arguments]    ${section_name}
    [Documentation]    This keyword will navigate to Review Risk Assessment Page
    Navigate To Module Tab    Risk    Edit    Risk Assessment    Select Risk Assessment to Edit    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${section_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Route The Risk Assessment Back To Creator
    [Arguments]    ${risk_assess_data}    ${risk_assessment_id}    ${username}    ${password}
    [Documentation]    This keyword will route the reviewed risk asessment to apporval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Route    ${risk_assess_data}[RouteBack]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments/Description    txtComments    ${risk_assess_data}[Comments]
    Select Submit/Reset Button    ${risk_assess_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    ${RISK_ASSESSMENT_NAME} Risk Assessment ${risk_assessment_id} has been route back to Creator
    RETURN    ${EXPECTED_MESSAGE}

Reinitiate And Route The Risk Assessment For Approval
    [Arguments]    ${risk_assess_data}    ${risk_assessment_id}    ${username}    ${password}
    [Documentation]    This keyword will route the reviewed risk asessment to apporval
    Select Value From Dropdown    ddlWorkflowTransfer    Approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments/Description    txtComments    ${risk_assess_data}[Comments]
    Select Submit/Reset Button    ${risk_assess_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Risk Assessment - ${RISK_ASSESSMENT_NAME} for ${risk_assessment_id} has been Re-initiated and routed for Approval
    RETURN    ${EXPECTED_MESSAGE}

Navigate To Approve Risk Assessment Page
    [Arguments]    ${section_name}
    [Documentation]    This keyword will navigate to approve Risk Assessment Page
    Navigate To Module Tab    Risk    Approve    Risk Assessment    Select Risk Assessment to Approve    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${section_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Accept And Reject The Route To Approval Risk Assessment
    [Arguments]    ${risk_assess_data}    ${risk_assessment_id}    ${username}    ${password}
    [Documentation]    This keyword will accept and review risk assessment
    Click Accept Button And Accept The Popup    Approve Risk Assessment has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApproveReq' in ${risk_assess_data}    Select Value For Radio Button    ApproveReq    rdoApprovalNO
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments/Description    txtComments    Approval rejected
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    ${risk_assess_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Risk Assessment - ${RISK_ASSESSMENT_NAME} for ${risk_assessment_id} - has been rejected
    RETURN    ${EXPECTED_MESSAGE}

Approve Risk Assessment
    [Arguments]    ${risk_assess_data}    ${risk_assessment_id}    ${username}    ${password}
    [Documentation]    This keyword will accept and review risk assessment
    Click Accept Button And Accept The Popup    Approve Risk Assessment has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    ApproveReq    rbtnApproveYes
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments/Description    txtComments    Approved
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    ${risk_assess_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Risk Assessment - ${RISK_ASSESSMENT_NAME} for ${risk_assessment_id} has been Approved
    RETURN    ${EXPECTED_MESSAGE}

Enter Details For Risk Level Grid For System Level
    [Arguments]    ${risk_assess_data}    ${riskmodel_name}    ${doc_no}=none
    [Documentation]    This Keyword is used to Create Risk Assessment for system level
    Wait Until Element Is Visible    ${label.risk.assess.risk_assessment.header}    ${MEDIUM_WAIT}    Risk Assessment header is not visible after waiting for ${MEDIUM_WAIT} seconds
    Enter Details In Risk Assessment Page    ${risk_assess_data}    ${riskmodel_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DocNo' in ${risk_assess_data}
        ${status}    Run Keyword And Return Status    Select Value From Dropdown    ddlDocument    ${doc_no}
        IF    '${status}'=='False'
            Click Top Menu Icons    Refresh
            Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
            Select Frame    ${iframe.framecontent}
            Enter Details In Risk Assessment Page    ${risk_assess_data}    ${riskmodel_name}
            Select Value From Dropdown    ddlDocument    ${doc_no}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Wait Until Element Is Visible    ${label.risk.assess.risk_assessment.risk_level_grid}    ${MEDIUM_WAIT}    Select Risk Level Grid is not visible after waiting for ${MEDIUM_WAIT} seconds
        # Log Actual And Expected Results    "Select Risk Level" Grid is Displayed    "Select Risk Level" Grid should be Displayed
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ELSE
        Select Value From Dropdown with Last Value    ddlDocument
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    ${risk_assessment_id}    Get Text    ${label.risk.assess.risk_assessment.risk_id}
    IF    'ReferenceList' in ${risk_assess_data}    Enter Details In Risk Level Grid    ${risk_assess_data}
    IF    'Save' in ${risk_assess_data}
        ${button.common.save}    Update Dynamic Value    ${button.common.name}    btnSave
        Click Element In VLMS    ${button.common.save}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${EXPECTED_MESSAGE}    Set Variable    Risk Assessment - ${risk_assess_data}[RiskAssessmentName] for ${risk_assessment_id} has been saved
        Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${risk_assess_data}[ButtonOption]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Set Suite Variable    ${RISK_ASSESSMENT_ID}    ${risk_assessment_id}
    Set Suite Variable    ${RISK_ASSESSMENT_NAME}    ${risk_assess_data}[RiskAssessmentName]

Create Risk Process
    [Documentation]    Fill the risk Process
    [arguments]    ${create_data}    ${username}    ${password}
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
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Risk Process has been created    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Deactivate Risk Process
    [Documentation]    Fill the risk Process
    [arguments]    ${process_data}    ${username}    ${password}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${process_data}[ProcessName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Edit Active Risk Process
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${SHORT_WAIT}    Edit Active Risk Process is not visible ${MEDIUM_WAIT} seconds
    Select Value For Radio Button    Status    rbtnDeactivate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments/Description    txtComments    ${process_data}[Comments]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Risk Process has been Deactivated    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Activate Risk Process
    [Documentation]    Fill the risk Process
    [arguments]    ${process_data}    ${username}    ${password}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${process_data}[ProcessName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Activate Inactive Risk Process
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${SHORT_WAIT}    Activate Inactive Risk Process is not visible ${MEDIUM_WAIT} seconds
    Enter Comments/Description    txtComments    ${process_data}[Comments]
    Select Submit/Reset Button    Activate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Risk Process has been Activated    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details TO Create FMEA Risk Model
    # robocop: disable=too-long-keyword
    [Arguments]    ${riskmodel_data}
    [Documentation]    This keyword is used to create custom risk model
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RiskModelName' in ${riskmodel_data}    Enter Text In Mandatory Fields    RiskType    ${riskmodel_data}[RiskModelName]
    IF    'Justification' in ${riskmodel_data}    Enter Comments/Description    txtJustify    ${riskmodel_data}[Justification]
    IF    'Description' in ${riskmodel_data}    Enter Comments/Description    txtDescription    ${riskmodel_data}[Description]
    ${riskmodelno}    Get Text    ${label.risk.creae.riskmodel.id}
    Set Test Variable    ${riskmodelId}    ${riskmodelno}
    IF    'RiskModel' in ${riskmodel_data}    Select Value From Dropdown    ddlRiskModel    ${riskmodel_data}[RiskModel]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter FMEA Risk Model Details_Prerequisite    ${riskmodel_data}
    IF    'Save' in ${riskmodel_data}
        ${button.common.save}    Update Dynamic Value    ${button.common.name}    btnSave
        Click Element In VLMS    ${button.common.save}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${EXPECTED_MESSAGE}    Set Variable    ${riskmodel_data}[RiskModelName] Risk Model has been saved
        Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${riskmodel_data}[ButtonOption]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Set Suite Variable    ${RISK_MODEL_ID}    ${riskmodelId}
    Set Suite Variable    ${RISK_MODEL_NAME}    ${riskmodel_data}[RiskModelName]

Submit Details To Create FMEA Risk Model
    # robocop: disable=too-long-keyword
    [Arguments]    ${riskmodel_data}    ${username}    ${password}
    [Documentation]    This keyword is used to create FMEA risk model
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Save' in ${riskmodel_data}
        Click Element In VLMS    ${label.risk.creae.riskmodel.savegrid}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${label.content.section.search.value}    Update Dynamic Value    ${label.content.section.search.doc_no}    ${RISK_MODEL_NAME}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.content.section.search.value}    ${MEDIUM_WAIT}    ${RISK_MODEL_NAME} is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        Click Element In VLMS    ${label.content.section.search.value}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    ${button.common.newname}    Update Dynamic Value    ${button.common.name}    btnSubmit
    Wait Until Element Is Visible    ${button.common.newname}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.common.newname}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${riskmodel_data}[RiskModelName] Risk Model has been created    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Save Multiple Saved Risk Models
    [Arguments]    ${riskmodel_data}
    [Documentation]    This keyword is used to create custom risk model
    ${risk_name_list}    Split String    ${riskmodel_data}[MultipleRiskModel]    ,
    ${count}    Get Length    ${risk_name_list}
    FOR    ${key}    IN RANGE    0    ${count}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'RiskModelName' in ${riskmodel_data}    Enter Text In Mandatory Fields    RiskType    ${risk_name_list}[${key}]
        IF    'Justification' in ${riskmodel_data}    Enter Comments/Description    txtJustify    ${riskmodel_data}[Justification]
        IF    'Description' in ${riskmodel_data}    Enter Comments/Description    txtDescription    ${riskmodel_data}[Description]
        ${riskmodelno}    Get Text    ${label.risk.creae.riskmodel.id}
        Set Test Variable    ${riskmodelId}    ${riskmodelno}
        IF    'RiskModel' in ${riskmodel_data}    Select Value From Dropdown    ddlRiskModel    ${riskmodel_data}[RiskModel]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter FMEA Risk Model Details_Prerequisite    ${riskmodel_data}
        IF    'Save' in ${riskmodel_data}
            ${button.common.save}    Update Dynamic Value    ${button.common.name}    btnSave
            ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.common.save}
            IF    '${status}' == 'False'    Javascript Click    ${button.common.save}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${EXPECTED_MESSAGE}    Set Variable    ${risk_name_list}[${key}] Risk Model has been saved
            Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${riskmodel_data}[ButtonOption]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END

Remove Saved Risk Model Under Saved Risk Models
    # robocop: disable=too-long-keyword
    [Arguments]    ${riskmodel_data}    ${username}    ${password}
    [Documentation]    This keyword is used to create FMEA risk model
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${label.risk.creae.riskmodel.savegrid}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${risk_name_list}    Split String    ${riskmodel_data}[MultipleRiskModel]    ,
    ${count}    Get Length    ${risk_name_list}
    FOR    ${key}    IN RANGE    0    ${count}
        ${update.checkbox.risk.create.riskmodel.savegrid}    Update Dynamic Value    ${checkbox.risk.create.riskmodel.savegrid}    ${risk_name_list}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${update.checkbox.risk.create.riskmodel.savegrid}    ${MEDIUM_WAIT}    ${risk_name_list}[${key}] checkbox is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${update.checkbox.risk.create.riskmodel.savegrid}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Element Is Visible    ${icon.risk.create.riskmodel.savegrid.remove}    ${MEDIUM_WAIT}
    Scroll To Element    ${icon.risk.create.riskmodel.savegrid.remove}
    Click Element In VLMS    ${icon.risk.create.riskmodel.savegrid.remove}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Submit/Cancel The Termination    Terminate    TermYes
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Selected Risk Model(s) has been terminated successfully
    RETURN    ${EXPECTED_MESSAGE}

Enter And Verify Details In Business Rule For CriticalityAssessment Section
    # robocop: disable=too-long-keyword
    [Arguments]    ${riskmodel_data}
    [Documentation]    This keyword is used to enter the values for the fields under business rule for requirement level section
    Wait Until Element Is Visible    ${label.risk.riskframework.criticality.business_rule_section}    ${MEDIUM_WAIT}    Business Rule For Requirement Level is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${label.risk.riskframework.criticality.business_rule_section}
    IF    '${status}' == 'False'    Javascript Click    ${label.risk.riskframework.criticality.business_rule_section}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'BusinessRuleDetails' in ${riskmodel_data}
        @{business_rule_details}    Split String    ${riskmodel_data}[BusinessRuleDetails]    |
        ${count}    Get Length    ${business_rule_details}
        ${rowno}    Set Variable    1
        FOR    ${key}    IN RANGE    0    ${count}
            @{list}    Split String    ${business_rule_details}[${key}]    ,
            ${outcome}     Set Variable    ${list}[0]
            ${risk_factor}    Set Variable    ${list}[1]
            ${condition}    Set Variable    ${list}[2]
            ${score_from}    Set Variable    ${list}[3]
            ${score_to}    Set Variable    ${list}[4]
            ${include}    Set Variable    ${list}[5]
            ${color_code}    Set Variable    ${list}[6]
            IF    '${outcome}'!='None'
                ${textbox.risk.create.riskmodel.business_rule.outcome}    Update Dynamic Value    ${textbox.risk.riskframework.businessrule}    dlcriticalsys_ctl0${rowno}_gvCritical_ctl02_txtOutcome
                Wait Until Element Is Visible    ${textbox.risk.create.riskmodel.business_rule.outcome}    ${MEDIUM_WAIT}    Outcome is not visible after waiting for ${MEDIUM_WAIT} seconds
                Input Text    ${textbox.risk.create.riskmodel.business_rule.outcome}    ${outcome}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
            IF    '${risk_factor}'!='None'
                Select From List By Label    dlcriticalsys_ctl0${rowno}_gvCritical_ctl02_ddlRiskFactor    ${risk_factor}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
            IF    '${condition}'!='None'
                Select From List By Label    dlcriticalsys_ctl01_gvCritical_ctl02_ddlCondition    ${condition}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
            IF    '${score_from}'!='None'
                ${textbox.risk.create.riskmodel.business_rule.outcome}    Update Dynamic Value    ${textbox.risk.riskframework.businessrule}    dlcriticalsys_ctl0${rowno}_gvCritical_ctl02_txtFrom
                Wait Until Element Is Visible    ${textbox.risk.create.riskmodel.business_rule.outcome}    ${MEDIUM_WAIT}    Outcome is not visible after waiting for ${MEDIUM_WAIT} seconds
                Input Text    ${textbox.risk.create.riskmodel.business_rule.outcome}    ${score_from}
            END
            IF    '${condition}'=='Between'
                IF    '${score_to}'!='None'
                    ${textbox.risk.create.riskmodel.business_rule.outcome}    Update Dynamic Value    ${textbox.risk.riskframework.businessrule}    dlcriticalsys_ctl0${rowno}_gvCritical_ctl02_txtTo
                    Wait Until Element Is Visible    ${textbox.risk.create.riskmodel.business_rule.outcome}    ${MEDIUM_WAIT}
                    Input Text    ${textbox.risk.create.riskmodel.business_rule.outcome}    ${score_to}
                END
            END
            IF    '${include}'=='Include'
                ${textbox.risk.create.riskmodel.business_rule.outcome}    Update Dynamic Value    ${textbox.risk.riskframework.businessrule}    dlcriticalsys_ctl0${rowno}_chkInclude
                Wait Until Element Is Visible    ${textbox.risk.create.riskmodel.business_rule.outcome}    ${MEDIUM_WAIT}
                ${status}    Run Keyword And Return Status    Click Element In VLMS    ${textbox.risk.create.riskmodel.business_rule.outcome}
                IF    '${status}' == 'False'    Javascript Click    ${textbox.risk.create.riskmodel.business_rule.outcome}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
            IF    '${color_code}'!='None'
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Select From List By Label   dlcriticalsys_ctl0${rowno}_ddlColorCode    ${color_code}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
            IF    ${key}+1<${count}
                ${textbox.risk.create.riskmodel.business_rule.outcome}    Update Dynamic Value    ${textbox.risk.riskframework.businessrule}    Button1
                Wait Until Element Is Visible    ${textbox.risk.create.riskmodel.business_rule.outcome}    ${MEDIUM_WAIT}
                ${status}    Run Keyword And Return Status    Click Element In VLMS    ${textbox.risk.create.riskmodel.business_rule.outcome}
                IF    '${status}' == 'False'    Javascript Click    ${textbox.risk.create.riskmodel.business_rule.outcome}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                ${rowno}    Evaluate    ${rowno}+1        
            END
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.riskframework.businessrule.save}    ${MEDIUM_WAIT}
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.riskframework.businessrule.save}
        IF    '${status}' == 'False'    Javascript Click    ${button.riskframework.businessrule.save}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    Business Rule Saved    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
