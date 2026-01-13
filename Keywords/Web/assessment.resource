*** Settings ***
Documentation     This assessment resource file has all the assessment keywords
Resource          ../../Config/super.resource


*** Keywords ***
# robocop: disable=unnecessary-string-conversion
Navigate To Create Validation Framework
    [Documentation]    This keyword will navigate to create validation framework page
    Navigate To Module Tab    Assessment    Create    Framework    Select Validation Framework
    Click Button In VLMS    Create

Create Framework
    [Documentation]    This keyword will create the framework
    [Arguments]    ${create_data}    ${user_name}    ${password}
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Create Validation Framework
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Create Validation Framework page is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${framework_doc_no}    Get Text    ${label.assessment.framework.document_no}
    ${framework_doc_no}    Remove String    ${framework_doc_no}    <    >
    IF    'FrameworkType' in ${create_data}    Select Value For Radio Button    rbtNew    ${create_data}[FrameworkType]
    IF    'SelectFramework' in ${create_data}    Select Value From Dropdown    select2-ddlInheritVal-container    ${create_data}[SelectFramework]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FrameworkName' in ${create_data}    Enter Text In Mandatory Fields    VPtitle    ${create_data}[FrameworkName]
    IF    'FrameworkForm' in ${create_data}    Select Value From Dropdown    select2-ddlPlanTemplate-container    ${create_data}[FrameworkForm]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # IF    'Description' in ${create_data}    Enter Description For Framework    ${create_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # Select Frame    ${iframe.framecontent}
    IF    'DeliverableName' in ${create_data}    Select Deliverable Name And Condition    ${create_data}
    IF    'Approval' in ${create_data}    Select Value For Radio Button    WFRequired    ${create_data}[Approval]
    IF    'Workflow' in ${create_data}    Select Value From Dropdown    select2-ddWorkFlow-container    ${create_data}[Workflow]
    IF    'Comments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[Comments]
    IF    'RouteFor' in ${create_data}    Select Value From Dropdown    select2-ddlWFStatus-container    ${create_data}[RouteFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${FRAMEWORK_NAME}    Set Variable    ${create_data}[FrameworkName]
    Set Suite Variable    ${FRAMEWORK_NAME}
    Set Test Variable    ${FRAMEWORK_DOC_NO}

Select Deliverable Name And Condition
    [Arguments]    ${create_data}
    [Documentation]    This keyword be used to select the Deliverable name and condition(ex:mandatory or optional)
    @{deliverable_types}    Split String    ${create_data}[DeliverableName]    ,
    @{deliverable_names}    Split String    ${create_data}[DeliverableCondition]    ,
    ${count}    Get Length    ${deliverable_types}
    FOR    ${key}    IN RANGE    0    ${count}
        ${button.assessment.create.framework.newdelivrable_option}    Update Dynamic Values    ${button.assessment.create.framework.delivrable_option}    ${deliverable_types}[${key}]    ${deliverable_names}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.assessment.create.framework.newdelivrable_option}
        Click Element In VLMS    ${button.assessment.create.framework.newdelivrable_option}
    END

Enter Description For Framework
    [Arguments]    ${create_data}
    [Documentation]    This keyword will enter the description
    Wait Until Element Is Visible    ${iframe.assessment.create.framework}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.assessment.create.framework}
    Wait Until Element Is Visible    ${textbox.assessment.framework.description}    ${MEDIUM_WAIT}
    Input Text    ${textbox.assessment.framework.description}    ${create_data}[Description]
    Unselect Frame

Verify Created Framework Pop Up Message
    [Arguments]    ${option}    ${popupmessage}    ${created_item}    ${create_data}
    [Documentation]    This will Verify framework name, document number & Handle Notification pop-up by clicking with Ok or Home button
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.notification_popup}    ${MEDIUM_WAIT}
    Wait Until Element Is Visible    ${label.notification.doc_no}    ${MEDIUM_WAIT}
    ${framework_name}    Get Text    ${label.assessment.framework.create.pop_up.framework_name}
    ${document_number}    Get Text    ${label.notification.doc_no}
    ${framework_expected_msg}    IF    '${created_item}'=='framework' and '${create_data}[Approval]'=='rbtWFNo'    Set Variable    ${framework_name} ${popupmessage} ${FRAMEWORK_DOC_NO} has been created    ELSE IF    '${created_item}'=='framework' and '${create_data}[Approval]'=='rbtWFYes'    Set Variable    ${framework_name} ${popupmessage} ${FRAMEWORK_DOC_NO} has been routed for ${create_data}[RouteFor]
    ${entity_expected_msg}    IF    '${created_item}'=='entity'    Set Variable    ${framework_name} ${popupmessage} ${document_number} has been created
    IF   '${created_item}'=='framework'    Verify Confirmation Popup    ${framework_expected_msg}    ${option}
    IF   '${created_item}'=='entity'    Verify Confirmation Popup    ${entity_expected_msg}    ${option}

Navigate To Create Assessment Page
    [Documentation]    This keyword is used to navigate to the create assessment page
    Navigate To Module Tab    Assessment    Create    Assessment    Create Assessment
    Click Button In VLMS    Create

Create Assessment
    [Arguments]    ${assessment_data}    ${username}    ${password}
    [Documentation]    This keyword is used to create the assessment.
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Create Assessment
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Create Assessment page is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AssessmentType' in ${assessment_data}    Select Value For Radio Button    DocType    ${assessment_data}[AssessmentType]
    IF    'AssessmentName' in ${assessment_data}    Enter Text In Mandatory Fields    ValAssName    ${assessment_data}[AssessmentName]
    ${ASSESSMENT_NAME}    Set Variable    ${assessment_data}[AssessmentName]
    Set Suite Variable    ${ASSESSMENT_NAME}
    IF    'EntityType' in ${assessment_data}    Select Value From Dropdown    select2-ddlEntityType-container    ${ENTITY_TYPE_NAME}
    IF    'AssessmentPlanTemplate' in ${assessment_data}    Select Value From Dropdown    select2-ddlValidationTemplate-container    ${assessment_data}[AssessmentPlanTemplate]
    IF    'EntitySelection' in ${assessment_data}    Select Entity/Entity Type Using Filter    ${ENTITY}    ASPxGridLookup1_B-1    ASPxGridLookup1
    IF    'Description' in ${assessment_data}    Enter Comments/Description    grdSections_ctl02_FrmFields_gvMain_ctl02_gvIni_ctl02_txtFiled    ${assessment_data}[Description]
    IF    'SectionAssignment' in ${assessment_data}    Select Value For Radio Button    grdSections$ctl02$AssignTypeSection    ${assessment_data}[SectionAssignment]
    IF    '${assessment_data}[SectionAssignment]'=='grdSections_ctl02_rbtnassignUserSection'
        IF    'AssignTo' in ${assessment_data}    Select Value From Dropdown    select2-grdSections_ctl02_ddAssignToSection-container    ${assessment_data}[AssignTo]
    END
    @{section_names}    Split String    ${assessment_data}[Sections]    ,
    FOR   ${key}    IN    @{section_names}
        IF    '${key}'=='GxP Section'    Swipe Values Between Groups    ${assessment_data}[SelectAssessors]    grdSections_ctl02_lstAvailbleGroup    grdSections_ctl02_lstAssinGroup
        ${link.assessment.create.assessment.newsection_name}    Update Dynamic Value    ${link.assessment.create.assessment.section_name}    ${key}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${key}'!='GxP Section'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    ${link.assessment.create.assessment.newsection_name}    ${MEDIUM_WAIT}
            ${status}    Run Keyword And Return Status    Click Element In VLMS    ${link.assessment.create.assessment.newsection_name}
            IF    '${status}' == 'False'    Javascript Click    ${link.assessment.create.assessment.newsection_name}
        END
        IF    '${key}'=='RA Section'    Swipe Values Between Groups    ${assessment_data}[SelectAssessors]    grdSections_ctl03_lstAvailbleGroup    grdSections_ctl03_lstAssinGroup
        IF    '${key}'=='VA Section'    Swipe Values Between Groups    ${assessment_data}[SelectAssessors]    grdSections_ctl04_lstAvailbleGroup    grdSections_ctl04_lstAssinGroup
    END
    IF    'Assignment' in ${assessment_data}    Select Value For Radio Button    AssignType    ${assessment_data}[Assignment]
    IF    'Comments' in ${assessment_data}    Enter Comments/Description    txtComments    ${assessment_data}[Comments]
    Click Button In VLMS    Submit
    Handle Electronic Sign    ${username}    ${password}    Submit

Add Additional Deliverables To The Assessment
    [Arguments]    ${perform_assessment}
    [Documentation]    This keyword is used to add the additional deliverables to assessment
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Perform Assessment
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Perform Assessment page is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.universal.submit}
    IF    'ManageDeliverable' in ${perform_assessment}    Select Value From Dropdown    select2-ddlCompleteThrough-container    ${perform_assessment}[ManageDeliverable]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${link.assessment.perform.assessment.assigned.validatedeliverables.update}    ${MEDIUM_WAIT}    Update link is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Clickable And Click    ${link.assessment.perform.assessment.assigned.validatedeliverables.update}    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Details In Additional Deliverable Page    ${perform_assessment}
    ${count}    Add A New Row To The Additional Deliverable
    Delete Row In Additional Deliverable Page    ${perform_assessment}
    Verify Row Is Deleted    ${count}
    ${button.assessment.assigned.update.additionaldeliverable.newsave}    Update Dynamic Value    ${button.common.name}    btnSaveDel
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.assessment.assigned.update.additionaldeliverable.newsave}    ${MEDIUM_WAIT}    Save button is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.assessment.assigned.update.additionaldeliverable.newsave}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Notification Popup    Deliverables saved    btnSavedDeliverables
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details In Additional Deliverable Page
    [Arguments]    ${perform_data}
    [Documentation]    This keyword is used to enter values in additional deliverables page
    ${label.module.tab.content.newpage}    Update Dynamic Value    ${label.module.tab.content.page}    Additional Deliverable
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.module.tab.content.newpage}    ${MEDIUM_WAIT}    Additional Deliverable page is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${button.assessment.assigned.update.additionaldeliverable.newadd}    Update Dynamic Value    ${button.common.name}    btnAddUpdateDeliverables
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.assessment.assigned.update.additionaldeliverable.newadd}    ${MEDIUM_WAIT}    Add link is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${button.assessment.assigned.update.additionaldeliverable.newadd}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    @{contenttypes}    Split String    ${perform_data}[ContentType]    ,
    @{deliverabletypes}    Split String    ${perform_data}[DeliverableType]    ,
    @{justifications}    Split String    ${perform_data}[Justification]    ,
    ${count}    Get Length    ${contenttypes}
    FOR    ${element}    IN RANGE    0    ${count}
        ${index}    Evaluate    ${element}+1
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${dropdown.assessment.performassessment.update.newadditiondeliverable}    Update Dynamic Value    ${dropdown.assessment.performassessment.update.add_deliverable}    ddlValidationType
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${dropdown.assessment.performassessment.update.newadditiondeliverable})[${index}]    ${MEDIUM_WAIT}
        Select From List By Label    (${dropdown.assessment.performassessment.update.newadditiondeliverable})[${index}]    ${contenttypes}[${element}]
        ${dropdown.assessment.performassessment.update.newdeliverabletype}    Update Dynamic Value    ${dropdown.assessment.performassessment.update.add_deliverable}    ddlDocumentDeliverableType
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${dropdown.assessment.performassessment.update.newdeliverabletype})[${index}]    ${MEDIUM_WAIT}
        Select From List By Label    (${dropdown.assessment.performassessment.update.newdeliverabletype})[${index}]    ${deliverabletypes}[${element}]
        ${just_index}    Evaluate    ${element}+2
        ${textbox.assessment.performassessment.update.newjustification}    Update Dynamic Value    ${textbox.assessment.performassessment.update.justification}    txtJustification
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${textbox.assessment.performassessment.update.newjustification})[${just_index}]    ${MEDIUM_WAIT}
        Input Text    (${textbox.assessment.performassessment.update.newjustification})[${just_index}]    ${justifications}[${element}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Verify Additional Deliverables Under Validation Deliverables Section
    [Arguments]    ${perform_data}
    [Documentation]    This keyword is used to Verify the additional deliverable mandatory and optional icons under the validation deliverables section
    @{mandatory_contenttypes}    Split String    ${perform_data}[MandatoryContentType]    ,
    @{optional_contenttypes}    Split String    ${perform_data}[OptionalContentType]    ,
    FOR    ${element}    IN    @{mandatory_contenttypes}
        ${icon.assessment.assigned.validatedeliverables.contenttype.newmandatory}    Update Dynamic Value    ${icon.assessment.assigned.validatedeliverables.contenttype.mandatory}    ${element}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${icon.assessment.assigned.validatedeliverables.contenttype.newmandatory}    ${MEDIUM_WAIT}    Red icon is not visible for mandatory field after waiting for ${MEDIUM_WAIT} seconds
        # Log Actual And Expected Results    Mandatory deliverables icon displayed in red colour    Mandatory deliverables icon should be displayed in red colour
    END
    FOR    ${element}    IN    @{optional_contenttypes}
        ${icon.assessment.assigned.validatedeliverables.contenttype.newoptioanl}    Update Dynamic Value    ${icon.assessment.assigned.validatedeliverables.contenttype.optional}    ${element}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${icon.assessment.assigned.validatedeliverables.contenttype.newoptioanl}    ${MEDIUM_WAIT}    Blue icon is not visible for mandatory field after waiting for ${MEDIUM_WAIT} seconds
        # Log Actual And Expected Results    Optional deliverables icon displayed in blue colour    Optional deliverables icon should be displayed in blue colour
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Add A New Row To The Additional Deliverable
    [Documentation]    This keyword is used to add the row in the Additional Deliverable page
    ${button.assessment.assigned.update.additionaldeliverable.newadd}    Update Dynamic Value    ${button.common.name}    btnAddUpdateDeliverables
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.assessment.assigned.update.additionaldeliverable.newadd}    ${MEDIUM_WAIT}    Add link is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.assessment.assigned.update.additionaldeliverable.newadd}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${count}    Get Element Count    ${label.assessment.perform.assessment.validatedeliverables.update.rows}
    RETURN    ${count}

Delete Row In Additional Deliverable Page
    [Arguments]    ${perform_data}
    [Documentation]    This keyword is used to delete the row in the Additional Deliverable page
    ${checkbox.assessment.assigned.update.additionaldeliverable.newremove}    Update Dynamic Value    ${button.common.name}    ${perform_data}[DeleteRow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${checkbox.assessment.assigned.update.additionaldeliverable.newremove}    ${MEDIUM_WAIT}
    Select Checkbox    ${checkbox.assessment.assigned.update.additionaldeliverable.newremove}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${img.assessment.assigned.validatedeliverables.update.remove}    ${MEDIUM_WAIT}    Remove icon is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${img.assessment.assigned.validatedeliverables.update.remove}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Row Is Deleted
    [Arguments]    ${count}
    [Documentation]    This keyword is used to Verify the deleted row in the Additional Deliverable page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${after_delete}    Get Element Count    ${label.assessment.perform.assessment.validatedeliverables.update.rows}
    ${count}    Evaluate    ${count}-1
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Should Be Equal    ${count}    ${after_delete}

Add Define Deliverables And Task Dependencies For The Assessment
    [Arguments]    ${perform_data}    ${ENTITY}
    [Documentation]    This keyword is used to add Define Deliverables and Task Dependencies For The Assessment
    ${button.assessment.perform.assessment.assigned.newdefine}    Update Dynamic Value    ${button.common.name}    btnDefineAction
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.assessment.perform.assessment.assigned.newdefine}    ${MEDIUM_WAIT}    Define link is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.assessment.perform.assessment.assigned.newdefine}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.assessment.perform_assessment.define.taskdependencypage}    ${MEDIUM_WAIT}
    Navigate To Page Title Tab    Task Dependency
    Enter Values For Task Dependency Section    ${perform_data}
    Navigate To Page Title Tab    Define Deliverables
    Enter Values For Define Deliverables Section    ${perform_data}    ${ENTITY}
    ${button.assessment.performassessment.update.additiondeliverable.newsubmit}    Update Dynamic Value    ${button.common.name}    btnDefineActionSubmit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.assessment.performassessment.update.additiondeliverable.newsubmit}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.assessment.performassessment.update.additiondeliverable.newsubmit}
    Verify Notification Popup    Actions Saved    btnSavedAction
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${img.assessment.assigned.define.close}    ${MEDIUM_WAIT}    Close icon is not visible after waiting for ${MEDIUM_WAIT} secconds
    Click Element In VLMS    ${img.assessment.assigned.define.close}

Enter Values For Task Dependency Section
    [Arguments]    ${perform_data}
    [Documentation]    This keyword is used to enter values for the task dependency fields
    @{predecessor_values}    Split String    ${perform_data}[Predecessor]    ,
    @{process_values}    Split String    ${perform_data}[Process]    ,
    @{enforced_values}    Split String    ${perform_data}[Enforcedin]    ,
    @{finishpoint_values}    Split String    ${perform_data}[FinishPoint]    ,
    ${index}    Set Variable    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    FOR    ${key}    IN    @{predecessor_values}
        ${dropdown.assessment.performassessment.define.newpredecessor}    Update Dynamic Value    ${dropdown.assessment.performassessment.update.add_deliverable}    ddlDependency
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${dropdown.assessment.performassessment.define.newpredecessor})[${index}]    ${MEDIUM_WAIT}    Predecessor is not visible after waiting for ${MEDIUM_WAIT} seconds
        Select From List By Label    (${dropdown.assessment.performassessment.define.newpredecessor})[${index}]    ${key}
        ${index}    Evaluate    ${index}+1
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    ${index}    Set Variable    2
    FOR    ${key}    IN    @{process_values}
        ${dropdown.assessment.performassessment.define.newprocessor}    Update Dynamic Value    ${dropdown.assessment.performassessment.update.add_deliverable}    ddlProcess
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${dropdown.assessment.performassessment.define.newprocessor})[${index}]    ${MEDIUM_WAIT}    Process is not visible after waiting for ${MEDIUM_WAIT} seconds
        Select From List By Label    (${dropdown.assessment.performassessment.define.newprocessor})[${index}]    ${key}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${index}    Evaluate    ${index}+1
    END
    ${index}    Set Variable    3
    FOR    ${key}    IN    @{enforced_values}
        ${dropdown.assessment.performassessment.define.newenforcedin}    Update Dynamic Value    ${dropdown.assessment.performassessment.update.add_deliverable}    ddlenforce
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${dropdown.assessment.performassessment.define.newenforcedin})[${index}]    ${MEDIUM_WAIT}    Enforcedin is not visible after waiting for ${MEDIUM_WAIT} seconds
        Select From List By Label    (${dropdown.assessment.performassessment.define.newenforcedin})[${index}]    ${key}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${index}    Evaluate    ${index}+1
    END
    ${index}    Set Variable    1
    FOR    ${key}    IN    @{finishpoint_values}
        ${dropdown.assessment.performassessment.define.newefinishpoint}    Update Dynamic Value    ${dropdown.assessment.performassessment.define.finishpoint}    ddlfinishpoint
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${dropdown.assessment.performassessment.define.newefinishpoint})[${index}]    ${MEDIUM_WAIT}    FinishPoint is not visible after waiting for ${MEDIUM_WAIT} seconds
        Select From List By Label    (${dropdown.assessment.performassessment.define.newefinishpoint})[${index}]    ${key}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${index}    Evaluate    ${index}+1
    END

Enter Values For Define Deliverables Section
    [Arguments]    ${perform_data}    ${ENTITY}
    [Documentation]    This keyword is used to enter values for the Define Deliverables fields
    Select Entity/Entity Type Using Filter    ${ENTITY}    EntityGridLookup_B-1    EntityGridLookup
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    @{actions}    Split String    ${perform_data}[Action]    ,
    ${index}    Set Variable    1
    ${ddindex}    Set Variable    2
    FOR    ${element}    IN    @{actions}
        ${dropdown.assessment.performassessment.define.newactions}    Update Dynamic Value    ${dropdown.assessment.performassessment.update.add_deliverable}    ddlAction
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${dropdown.assessment.performassessment.define.newactions})[${index}]    ${MEDIUM_WAIT}    Enforcedin is not visible after waiting for ${MEDIUM_WAIT} seconds
        Select From List By Label    (${dropdown.assessment.performassessment.define.newactions})[${index}]    ${element}
        ${index}    Evaluate    ${index}+1
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    ${doc_index}    Set Variable    ${perform_data}[DocumentColumn]
    ${dropdown.assessment.performassessment.define.actions.newdocumentno}    Update Dynamic Value    ${dropdown.assessment.performassessment.update.add_deliverable}    ddlValdocNo
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    (${dropdown.assessment.performassessment.define.actions.newdocumentno})[${doc_index}]    ${MEDIUM_WAIT}    Document No. is not visible after waiting for ${MEDIUM_WAIT} seconds
    # [It will work when Doc no given on excel] Select From List By Label    (${dropdown.assessment.performassessment.define.actions.newdocumentno})[${doc_index}]    ${perform_data}[Document]
    Wait Until Element Is Visible    ${label.asseement.define.deliverables.document.selection}    ${MEDIUM_WAIT}    Document No. is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.asseement.define.deliverables.document.selection}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # Wait Until Element Is Visible    (${label.asseement.define.deliverables.document.click})[${ddindex}]    ${MEDIUM_WAIT}    Document No. is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    (${label.asseement.define.deliverables.document.click})[${ddindex}]

Verify Action Values Under View Saved Actions
    [Arguments]    ${perform_data}
    [Documentation]    This keyword is used to Verify the selected action values under view saved actions in perform assessment page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select The Section    View Saved Actions
    @{actions}    Split String    ${perform_data}[Action]    ,
    FOR    ${element}    IN    @{actions}
        ${label.assessment.perform_assessment.viewsavedactions.newactions}    Update Dynamic Value    ${label.assessment.perform_assessment.viewsavedactions.actions}    ${element}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.assessment.perform_assessment.viewsavedactions.newactions}    ${MEDIUM_WAIT}    ${element} is not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    ${label.assessment.perform_assessment.viewsavedactions.newdocumentno}    Update Dynamic Value    ${label.assessment.perform_assessment.viewsavedactions.documentno}    ${perform_data}[Document]
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.assessment.perform_assessment.viewsavedactions.newdocumentno}    ${MEDIUM_WAIT}    ${perform_data}[Document] is not visible under View Saved Actions sections after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${actual_result}    Set Variable    New Authoring, External Authoring and Bind Approved Documents with document number is displayed under View Saved Actions
    ${expected_result}    Set Variable    New Authoring, External Authoring and Bind Approved Documents with document number should be displayed under View Saved Actions
    # Log Actual And Expected Results    ${actual_result}    ${expected_result}

Approve Assessment
    [Arguments]    ${perform_data}    ${username}    ${password}
    [Documentation]    This keyword is used to approve the assessment
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    ApprovalReq    ${perform_data}[Approval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${perform_data}[Approval]'=='rdoApprovalReqYes' and 'Workflow' in ${perform_data}    Select Value From Dropdown    ddlWorkflow    ${perform_data}[Workflow]
    ${button.assessment.perform_assessment.newsubmit}    Update Dynamic Value    ${button.common.name}    btnSubmit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.assessment.perform_assessment.newsubmit}
    Click Element In VLMS    ${button.assessment.perform_assessment.newsubmit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.assessment.perform_assessment.submit.popup}    ${SHORT_WAIT}
    ${message}    Set Variable    Assessment plan document is not yet generated. Do you want to Continue?
    IF    '${status}'=='True'    Verify Notification Popup    ${message}    btnSubmitWODocument
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Assessment ${PERFORM_ASSESSMENT_NO} has been approved
    Set Test Variable    ${EXPECTED_MESSAGE}

Template Creation For Validation Plan
    [Arguments]    ${Content_Data}
    [Documentation]     Validation Plan Template Creation
    Navigate To Module Tab    Content    Create    Template    Select Templates to Author
    Click Button In VLMS    Create
    Wait Until Element Is Visible    ${content.validation.plan.template.number}    ${MEDIUM_WAIT}    Template number is not visble for ${MEDIUM_WAIT} in seconds
    ${Val_Template_No}    Get Text    ${content.validation.plan.template.number}
    Set Suite Variable    ${Val_Template_No}   
    IF    'Template For VP' in ${Content_Data}    Select Value From Dropdown    select2-ddlTempType-container    ${Content_Data}[Template For VP]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Template Group' in ${Content_Data}    Select Value From Dropdown    select2-ddlTemplateGroup-container    ${Content_Data}[Template Group]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Template Name' in ${Content_Data}    Enter Text In Mandatory Fields    BoxName    ${Content_Data}[Template Name]
    ${Val_plan_template_name}    Set Variable    ${Content_Data}[Template Name]
    Set Suite Variable    ${Val_plan_template_name}
    Wait Until Element Is Visible    ${iframe.template.decription}    ${LONG_WAIT}
    Select Frame    ${iframe.template.decription}
    Wait Until Element Is Visible    ${content.validation.plan.template.Decription}    ${LONG_WAIT}
    Input Text    ${content.validation.plan.template.Decription}    test
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Upload External Document And Verify Success Message    ${Content_Data}[FileName]
    ${splited section}    Split String    ${Content_Data}[Section]    ,
    ${count}    Get Length    ${splited section}
    FOR    ${key}    IN RANGE     ${count}
        ${section}    Set Variable    ${splited section}[${key}]
        ${Validation.plan.section.selection}    Update Dynamic Value    ${content.validation.plan.template.section.selection}    ${section}
        Click Element In VLMS    ${Validation.plan.section.selection}
    END
    Wait Until Element Is Visible    ${content.validation.plan.template.Checkbox.routing}    ${MEDIUM_WAIT}    Confirm routing checkbox is not visible after waiting ${MEDIUM_WAIT}seconds
    Select Checkbox    ${content.validation.plan.template.Checkbox.routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Approval Required' in ${Content_Data}    Select Value For Radio Button    rdoNo   ${Content_Data}[Approval Required]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${Content_Data}    Input Text    ${textbox.execution.execute.electronic_execution.approval.comment}    ${Content_Data}[Comments]
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    ${Content_Data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${TEMPLATE_SUCCESS_MESSAGE}    Set Variable    Validation Plan - ${Content_Data}[Template Name] for ${Val_Template_No} Template has been created
    Set Test Variable    ${TEMPLATE_SUCCESS_MESSAGE}

Template Creation for Validation Summary
   [Arguments]    ${Content_Data}
   [Documentation]     Validation Summary Template Creation
    Navigate To Module Tab    Content    Create    Template    Select Templates to Author
    Click Button In VLMS    Create
    Wait Until Element Is Visible    ${content.validation.plan.template.number}    ${MEDIUM_WAIT}    Template number is not visble for ${MEDIUM_WAIT} in seconds
    ${Val_Summary_Template_No}    Get Text    ${content.validation.plan.template.number}
    Set Suite Variable    ${Val_Summary_Template_No}   
    IF    'Template For VS' in ${Content_Data}    Select Value From Dropdown    select2-ddlTempType-container    ${Content_Data}[Template For VS]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Template Group' in ${Content_Data}    Select Value From Dropdown    select2-ddlTemplateGroup-container    ${Content_Data}[Template Group]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Template Name' in ${Content_Data}    Enter Text In Mandatory Fields    BoxName    ${Content_Data}[Validation Summary Template Name]
    ${Val_Summary_template_name}    Set Variable    ${Content_Data}[Validation Summary Template Name]
    Set Suite Variable    ${Val_Summary_template_name}
    Wait Until Element Is Visible    ${iframe.template.decription}    ${LONG_WAIT}
    Select Frame    ${iframe.template.decription}
    Wait Until Element Is Visible    ${content.validation.plan.template.Decription}    ${LONG_WAIT}
    Input Text    ${content.validation.plan.template.Decription}    test
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Upload External Document And Verify Success Message    ${Content_Data}[FileName]
    ${splited section}    Split String    ${Content_Data}[Section]    ,
    ${count}    Get Length    ${splited section}
    FOR    ${key}    IN RANGE     ${count}
        ${section}    Set Variable    ${splited section}[${key}]
        ${Validation.plan.section.selection}    Update Dynamic Value    ${content.validation.plan.template.section.selection}    ${section}
        Click Element In VLMS    ${Validation.plan.section.selection}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Element Is Visible    ${content.validation.plan.template.Checkbox.routing}    ${MEDIUM_WAIT}    Confirm routing checkbox is not visible after waiting ${MEDIUM_WAIT}seconds
    Select Checkbox    ${content.validation.plan.template.Checkbox.routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Approval Required' in ${Content_Data}    Select Value For Radio Button    rdoNo   ${Content_Data}[Approval Required]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${Content_Data}    Input Text    ${textbox.execution.execute.electronic_execution.approval.comment}    ${Content_Data}[Comments]
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    ${Content_Data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${TEMPLATE_SUCCESS_MESSAGE}    Set Variable    Validation Plan - ${Content_Data}[Template Name] for ${Val_Summary_Template_No} Template has been created
    Set Test Variable    ${TEMPLATE_SUCCESS_MESSAGE}
    ${Validation plan Summary Name}    Set Variable    ${Content_Data}[Validation Summary Template Name]
    Set Suite Variable    ${Validation plan Summary Name}    

Validation Plan Template Saved
    [Arguments]    ${execution_data}
    [Documentation]    This keyword used To Save The Validation Plan Template
    Wait Until Element Is Visible    ${content.validation.plan.template.Checkbox.routing}    ${MEDIUM_WAIT}    Confirm routing checkbox is not visible after waiting ${MEDIUM_WAIT}seconds
    Select Checkbox    ${content.validation.plan.template.Checkbox.routing}
    IF    'Approval Required' in ${execution_data}    Select Value For Radio Button    rdoNo   ${execution_data}[Approval Required]
    IF    'Comments' in ${execution_data}    Input Text    ${textbox.execution.execute.electronic_execution.approval.comment}    ${execution_data}[Comments]
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Button In VLMS    Save Draft
    ${TEMPLATE_SUCCESS_MESSAGE}    Set Variable    Validation Plan - ${execution_data}[Template Name] for ${Val_Template_No} has been saved
    Set Test Variable    ${TEMPLATE_SUCCESS_MESSAGE}

Create Validation Plan
    [Arguments]    ${Content_Data}
    [Documentation]    This keyword used To Create a Validation Plan
    Navigate To Module Tab    Assessment    Create    Validation Plan    Select Validation Plan    
    Click Button In VLMS    Create
    Wait Until Element Is Visible    ${Assesment.validation.plan.ID}    ${MEDIUM_WAIT}    Template number is not visble for ${MEDIUM_WAIT} in seconds
    ${Val_Plan_ID}    Get Text    ${Assesment.validation.plan.ID}
    ${Val_Plan_ID}    Remove String    ${Val_Plan_ID}    <    >
    Set Suite Variable    ${Val_Plan_ID}   
    IF    'Validation Plan Name' in ${Content_Data}    Enter Text In Mandatory Fields    ValPlanName    ${Content_Data}[Validation Plan Name]
    ${Validation plan_name}   Set Variable    ${Content_Data}[Validation Plan Name] 
    Set Suite Variable    ${Validation plan_name}    
    Select Value From Dropdown    ddlValidationTemplate    ${Val_plan_template_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${category selection}    Update Dynamic Value    ${Assesment.validation.plan.Cat/Sub.selection.tree}    ${Content_Data}[Category]
    Wait Until Element Is Visible    ${category selection}    ${MEDIUM_WAIT}    category is not visible after ${MEDIUM_WAIT} in seconds    
    Click Element In VLMS    ${category selection}
    ${SubCategory selection}    Update Dynamic Value    ${Assesment.validation.plan.Cat/Sub.selection.tree}    ${Content_Data}[SubCategory]
    Wait Until Element Is Visible    ${SubCategory selection}    ${MEDIUM_WAIT}    Subcategory is not visible after ${MEDIUM_WAIT} in seconds    
    Click Element In VLMS    ${SubCategory selection}
    ${Entity selection}    Update Dynamic Value    ${Assesment.validation.plan.Entity.selection.tree}    ${ENTITY}
    Wait Until Element Is Visible    ${Entity selection}    ${MEDIUM_WAIT}    Entity is not visible after ${MEDIUM_WAIT} in seconds
    Scroll To Element    ${Entity selection}
    Wait Until Time    1    
    Click Element In VLMS    ${Entity selection}
    Wait Until Element Is Visible    ${Assesment.validation.plan.Entity.save}    ${MEDIUM_WAIT}    EntitySave button is not visible after ${MEDIUM_WAIT} in seconds
    Click Element In VLMS    ${Assesment.validation.plan.Entity.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${Assesment.validation.plan.save}
    Wait Until Element Is Visible    ${Assesment.validation.plan.save}    ${MEDIUM_WAIT}    Save button is not visible after ${MEDIUM_WAIT} in seconds
    Click Element In VLMS    ${Assesment.validation.plan.save}
    ${VALIDATION_PLAN_SAVED_MESSAGE}    Set Variable    Validation Plan - ${Content_Data}[Validation Plan Name] for ${Val_Plan_ID} has been saved
    Set Test Variable    ${VALIDATION_PLAN_SAVED_MESSAGE}
    Verify Notification Popup    ${VALIDATION_PLAN_SAVED_MESSAGE}    btnMessageOk
    Search And Select The Value From The Section    ${Content_Data}[Validation Plan Name]
    Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}    Save button is not visible after ${MEDIUM_WAIT} in seconds
    Scroll To Element    ${textbox.comments.universal}
    FOR    ${key}    IN RANGE    30
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Top Menu Icons    Refresh
        Wait Until Progressbar With IFrame    ${LONG_WAIT} 
        Navigate To Module Tab    Assessment    Create    Validation Plan    Select Validation Plan
        Search And Select The Value From The Section    ${Content_Data}[Validation Plan Name]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}    Textbox is not visible for ${MEDIUM_WAIT} in seconds
        Scroll To Element    ${textbox.comments.universal}
        ${status}=    Run Keyword And Return Status    Page Should Not Contain Element    ${Validation.plan.Confirm.ready_for_routing.disabled}    ${SHORT_WAIT}
        IF    '${status}' == 'True'
            Scroll To Element    ${content.validation.plan.template.Checkbox.routing}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Element In VLMS    ${content.validation.plan.template.Checkbox.routing}
            Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}    Textbox is not visible for ${MEDIUM_WAIT} in seconds
            Scroll To Element    ${button.universal.submit}
            Select Value For Radio Button    rdoApprovalYes    ${Content_Data}[ApprovalValidation_plan/summary]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Value From Dropdown    select2-ddlWorkFlow-container    ${Content_Data}[Workflow]
            Scroll To Element    ${button.universal.submit}
            Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}    Textbox is not visible for ${MEDIUM_WAIT} in seconds
            Select Value From Dropdown    select2-ddlWorkflowTransfer-container    ${Content_Data}[Review]
            Wait Until Progressbar With IFrame    ${LONG_WAIT} 
            Click Button In VLMS    Submit
        END
        IF    '${status}' == 'True'
            Exit For Loop
        END
    END
    ${ROUTE_TO_REVIEW_MESSAGE}    Set Variable    ${Validation plan_name} Validation Plan ${Val_Plan_ID} has been reviewed
    Set Test Variable     ${ROUTE_TO_REVIEW_MESSAGE}

Review/Accept Validation plan temmplate   
    [Arguments]    ${Content_Data}
    [Documentation]    Review Accept Validation Plan
    Navigate To Module Tab    Assessment    Review    Validation Plan    Select Validation Plan to Review
    Search And Select The Value From The Section    ${Validation plan_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${Accept.Review.Validation.Plan.header}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
    Scroll To Element    ${Accept.Review.Validation.plan}
    Wait Until Element Is Visible    ${Accept.Review.Validation.plan}    ${MEDIUM_WAIT}    Accept Review button is not visible after ${MEDIUM_WAIT} in seconds
    Click Element In VLMS    ${Accept.Review.Validation.plan}
    Verify Notification Popup    Review Validation Plan has been accepted   btnMessageOk
    ${count}    Set Variable    1
    FOR    ${counter}    IN RANGE    30
        Click Top Menu Icons    Refresh
        Wait Until Progressbar With IFrame    ${LONG_WAIT}  
        Navigate To Module Tab    Assessment    Review    Validation Plan    Select Validation Plan to Review
        Search And Select The Value From The Section    ${Validation plan_name}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${Accept.Review.Validation.Plan.header}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
        Scroll To Element    ${textbox.comments.universal}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}    Comments is not visible after ${MEDIUM_WAIT} in seconds
        ${status}    Run Keyword And Return Status    Page Should Not Contain Element    ${Checkbox.Assesment.Validation.Plan.Confirm.Ready.For_Routing}     ${MEDIUM_WAIT}    Review completed checkbox is enabled after ${MEDIUM_WAIT} in seconds
        IF    '${status}'=='True'
          Scroll To Element    ${textbox.comments.universal}
          Wait Until Progressbar With IFrame    ${LONG_WAIT}
          Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
          Click Element In VLMS    ${Validation.plan.Review.completed}
          Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
          Click Element In VLMS    ${button.universal.submit}
          Wait Until Progressbar With IFrame    ${LONG_WAIT}    
          END
          IF    '${status}'=='True'
           Exit For Loop
          END   
    END
    ${REVIEW_COMPLETED_MESSAGE}    Set Variable    ${Validation plan_name} Validation Plan ${Val_Plan_ID} has been reviewed
    Set Test Variable    ${REVIEW_COMPLETED_MESSAGE}

Routing a Validation Plan For Approval
    [Arguments]    ${Content_Data}
    [Documentation]    Routing a Validation Plan For Approval
    Navigate To Module Tab    Assessment    Create    Validation Plan    Select Validation Plan
    Search And Select The Value From The Section    ${Validation plan_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${Accept.Review.Validation.Plan.header}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
    Scroll To Element    ${content.validation.plan.template.Checkbox.routing}
    Wait Until Element Is Visible    ${content.validation.plan.template.Checkbox.routing}    ${MEDIUM_WAIT}    Accept Review button is not visible after ${MEDIUM_WAIT} in seconds
    Click Element In VLMS    ${content.validation.plan.template.Checkbox.routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.universal.submit}
    Select Value From Dropdown    ddlWorkflowTransfer    ${Content_Data}[Approval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${button.universal.submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${ROUTE_TO_APPROVAL_MESSAGE}    Set Variable    ${Validation plan_name} Validation Plan ${Val_Plan_ID} has been routed for Approval
    Set Test Variable   ${ROUTE_TO_APPROVAL_MESSAGE}

Approve Validation Plan Template
    [Arguments]    ${Content_Data}
    [Documentation]    Approving The Validation Plan Template 
    Navigate To Module Tab    Assessment    Approve    Validation Plan    Select Validation Plan to Approve
    Search And Select The Value From The Section    ${Validation plan_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${Accept.Review.Validation.Plan.header}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
    Scroll To Element    ${Accept.Review.Validation.plan}
    Wait Until Element Is Visible    ${Accept.Review.Validation.plan}    ${MEDIUM_WAIT}    Accept Review button is not visible after ${MEDIUM_WAIT} in seconds
    Click Element In VLMS    ${Accept.Review.Validation.plan}
    Verify Notification Popup    Approve Validation Plan has been accepted   btnMessageOk
    FOR    ${counter}    IN RANGE    30
        Click Top Menu Icons    Refresh
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To Module Tab    Assessment    Approve    Validation Plan    Select Validation Plan to Approve
        Search And Select The Value From The Section    ${Validation plan_name}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${Accept.Review.Validation.Plan.header}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
        Scroll To Element    ${textbox.comments.universal}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}    Comments is not visible after ${MEDIUM_WAIT} in seconds
        ${status}    Run Keyword And Return Status    Page Should Not Contain Element    ${button.Assesment.Yes.Approve.Validation.Plan}    ${MEDIUM_WAIT}    Review completed checkbox is enabled after ${MEDIUM_WAIT} in seconds
        IF    '${status}'=='True'
          Scroll To Element    ${textbox.comments.universal}
          Wait Until Progressbar With IFrame    ${LONG_WAIT}
          Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
          Select Value For Radio Button    rbtnApproveYes    ${Content_Data}[Approval Yes]
          Wait Until Progressbar With IFrame    ${LONG_WAIT}
          Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
          Click Element In VLMS    ${button.universal.submit}
          Wait Until Progressbar With IFrame    ${LONG_WAIT}    
          END
          IF    '${status}'=='True'
           Exit For Loop
          END   
    END
    ${APPROVE_COMPLETED_MESSAGE}    Set Variable    ${Validation plan_name} Validation Plan ${Val_Plan_ID} has been approved
    Set Test Variable    ${APPROVE_COMPLETED_MESSAGE}

Routing Back To Creator/Review
   [Arguments]    ${Content_Data}
   [Documentation]    Routing The Validation Plan To Creator And Review    
    Navigate To Module Tab    Assessment    Edit    Validation Plan    Select Validation Plan to Edit
    Search And Select The Value From The Section    ${Validation plan_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${Accept.Review.Validation.Plan.header}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds 
    Scroll To Element    ${button.submit.universal}
    Select Value For Radio Button    rbtnYes    ${Content_Data}[Route Back To Creator] 
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments/Description    txtComments    Routing back to Creator
    Click Element In VLMS    ${button.submit.universal}   
    ${ROUTE_TO_CREATOR_MESSAGE}    Set Variable    ${Validation plan_name} Validation Plan ${Val_Plan_ID} has been routed back to creator
    Set Test Variable    ${ROUTE_TO_CREATOR_MESSAGE}
    Submit Electronic Sign And Confirmation Message Verification    ${AUTHOR}    ${AUTHOR_PASSWORD}   ${ROUTE_TO_CREATOR_MESSAGE}
    Navigate To Module Tab    Assessment    Create    Validation Plan    Select Validation Plan
    Search And Select The Value From The Section    ${Validation plan_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    FOR    ${key}    IN RANGE    30
    Click Top Menu Icons    Refresh
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    Assessment    Create    Validation Plan    Select Validation Plan
    Search And Select The Value From The Section    ${Content_Data}[Validation Plan Name]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}    Textbox is not visible for ${MEDIUM_WAIT} in seconds
    Scroll To Element    ${textbox.comments.universal}
    ${status}=    Run Keyword And Return Status    Page Should Not Contain Element    ${Validation.plan.Confirm.ready_for_routing.disabled}    ${SHORT_WAIT}
     IF    '${status}' == 'True'
        Scroll To Element    ${content.validation.plan.template.Checkbox.routing}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${content.validation.plan.template.Checkbox.routing}
        Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}    Textbox is not visible for ${MEDIUM_WAIT} in seconds
        Scroll To Element    ${button.universal.submit}
        Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}    Textbox is not visible for ${MEDIUM_WAIT} in seconds
        Select Value From Dropdown    select2-ddlWorkflowTransfer-container    ${Content_Data}[Review]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Button In VLMS    Submit
     END
     IF    '${status}' == 'True'
        Exit For Loop
     END
    END
    ${REVIEW_COMPLETED_MESSAGE}    Set Variable    ${Validation plan_name} Validation Plan ${Val_Plan_ID} has been reviewed
    Set Test Variable    ${REVIEW_COMPLETED_MESSAGE}

Routing Back to Creator And Review Validation Summary
   [Arguments]    ${Content_Data}    ${Value}
   [Documentation]    Routing The Validation Summary To Creator And Review     
    Navigate To Module Tab    Assessment    Edit    Validation Summary    Select Validation Summary
    Search And Select The Value From The Section    ${Value}
    Wait Until Element Is Visible    ${Accept.Review.Validation.Plan.header}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds 
    Scroll To Element    ${button.submit.universal}
    Select Value For Radio Button    rbtnYes    ${Content_Data}[Route Back To Creator] 
    Enter Comments/Description    txtComments    Routing back to Creator
    Click Element In VLMS    ${button.submit.universal}   
    ${ROUTE_TO_CREATOR_MESSAGE}    Set Variable    ${Validation Summary_name} Validation Plan ${Val_Summary_ID} has been routed back to creator
    Set Test Variable    ${ROUTE_TO_CREATOR_MESSAGE}
    Submit Electronic Sign And Confirmation Message Verification  ${AUTHOR}    ${AUTHOR_PASSWORD}   ${ROUTE_TO_CREATOR_MESSAGE}
    Navigate To Module Tab    Assessment    Create    Validation Summary    Select Validation Summary
    Search And Select The Value From The Section    ${Value}
    FOR    ${key}    IN RANGE    30
    Click Top Menu Icons    Refresh
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    Assessment    Create    Validation Summary    Select Validation Summary
    Search And Select The Value From The Section    ${Value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}    Textbox is not visible for ${MEDIUM_WAIT} in seconds
    Scroll To Element    ${textbox.comments.universal}
    ${status}=    Run Keyword And Return Status    Page Should Not Contain Element    ${Validation.plan.Confirm.ready_for_routing.disabled}    ${SHORT_WAIT}
     IF    '${status}' == 'True'
        Scroll To Element    ${content.validation.plan.template.Checkbox.routing}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${content.validation.plan.template.Checkbox.routing}
        Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}    Textbox is not visible for ${MEDIUM_WAIT} in seconds
        Scroll To Element    ${button.universal.submit}
        Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}    Textbox is not visible for ${MEDIUM_WAIT} in seconds
        Select Value From Dropdown    select2-ddlWorkflowTransfer-container    ${Content_Data}[Review]
        Click Button In VLMS    Submit
     END
     IF    '${status}' == 'True'
        Exit For Loop
     END
    END
    ${REVIEW_COMPLETED_MESSAGE}    Set Variable    ${Validation Summary_name} Validation Plan ${Val_Summary_ID} has been reviewed
    Set Test Variable    ${REVIEW_COMPLETED_MESSAGE}

Review Accept In Validation Summary  
    [Arguments]    ${Content_Data}    ${Value}
    [Documentation]    Review Accept Validation Summary
    Navigate To Module Tab    Assessment    Review    Validation Summary    Select Validation Summary to Review
    Search And Select The Value From The Section    ${Value}
    Wait Until Element Is Visible    ${Accept.Review.Validation.Plan.header}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
    Scroll To Element    ${Accept.Review.Validation.plan}
    Wait Until Element Is Visible    ${Accept.Review.Validation.plan}    ${MEDIUM_WAIT}    Accept Review button is not visible after ${MEDIUM_WAIT} in seconds
    Click Element In VLMS    ${Accept.Review.Validation.plan}
    Verify Notification Popup    Review Validation Summary has been accepted   btnMessageOk
    ${count}    Set Variable    1
    FOR    ${counter}    IN RANGE    30
        Click Top Menu Icons    Refresh
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To Module Tab    Assessment    Review    Validation Summary    Select Validation Summary to Review
        Search And Select The Value From The Section     ${Value}
        Wait Until Element Is Visible    ${Accept.Review.Validation.Plan.header}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
        Scroll To Element    ${textbox.comments.universal}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}    Comments is not visible after ${MEDIUM_WAIT} in seconds
        ${status}    Run Keyword And Return Status    Page Should Not Contain Element    ${Checkbox.Assesment.Validation.Plan.Confirm.Ready.For_Routing}    ${MEDIUM_WAIT}    Review completed checkbox is enabled after ${MEDIUM_WAIT} in seconds
        IF    '${status}'=='True'
          Scroll To Element    ${textbox.comments.universal}
          Wait Until Progressbar With IFrame    ${LONG_WAIT}
          Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
          Click Element In VLMS    ${Validation.plan.Review.completed}
          Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
          Click Element In VLMS    ${button.universal.submit}    
          END
          IF    '${status}'=='True'
           Exit For Loop
          END   
    END
    ${REVIEW_COMPLETED_MESSAGE}    Set Variable    ${Validation Summary_name} Validation Plan ${Val_Summary_ID} has been reviewed
    Set Test Variable    ${REVIEW_COMPLETED_MESSAGE}

Routing a Validation Summary For Approval
    [Arguments]    ${Content_Data}    ${Value}
    [Documentation]    Routing a Validation Summary For Approval
    Navigate To Module Tab    Assessment    Create    Validation Summary    Select Validation Summary
    Search And Select The Value From The Section    ${Value}
    Wait Until Element Is Visible    ${Accept.Review.Validation.Plan.header}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
    Scroll To Element    ${content.validation.plan.template.Checkbox.routing}
    Wait Until Element Is Visible    ${content.validation.plan.template.Checkbox.routing}    ${MEDIUM_WAIT}    Accept Review button is not visible after ${MEDIUM_WAIT} in seconds
    Click Element In VLMS    ${content.validation.plan.template.Checkbox.routing}
    Scroll To Element    ${button.universal.submit}
    Select Value From Dropdown    ddlWorkflowTransfer    ${Content_Data}[Approval]
    Click Element In VLMS    ${button.universal.submit}
    ${ROUTE_TO_APPROVAL_MESSAGE}    Set Variable    ${Validation Summary_name} Validation Plan ${Val_Summary_ID} has been routed for Approval
    Set Test Variable   ${ROUTE_TO_APPROVAL_MESSAGE}

Approve Validation Summary
    [Arguments]    ${Content_Data}    ${Value}
    [Documentation]    Approving The Validation Summary
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    Assessment    Approve    Validation Summary    Select Validation Summary to Approve
    Search And Select The Value From The Section    ${Value}
    Wait Until Element Is Visible    ${Accept.Review.Validation.Plan.header}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
    Scroll To Element    ${Accept.Review.Validation.plan}
    Wait Until Element Is Visible    ${Accept.Review.Validation.plan}    ${MEDIUM_WAIT}    Accept Review button is not visible after ${MEDIUM_WAIT} in seconds
    Click Element In VLMS    ${Accept.Review.Validation.plan}
    Verify Notification Popup    Approve Validation Summary has been accepted   btnMessageOk
    FOR    ${counter}    IN RANGE    30
        Click Top Menu Icons    Refresh
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To Module Tab    Assessment    Approve    Validation Summary    Select Validation Summary to Approve
        Search And Select The Value From The Section    ${Value}
        Wait Until Element Is Visible    ${Accept.Review.Validation.Plan.header}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
        Scroll To Element    ${textbox.comments.universal}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}    Comments is not visible after ${MEDIUM_WAIT} in seconds
        ${status}    Run Keyword And Return Status    Page Should Not Contain Element    //a[@disabled="disabled"]/parent::center    ${MEDIUM_WAIT}    Review completed checkbox is enabled after ${MEDIUM_WAIT} in seconds
        IF    '${status}'=='True'
          Scroll To Element    ${textbox.comments.universal}
          Wait Until Progressbar With IFrame    ${LONG_WAIT}
          Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
          Select Value For Radio Button    rbtnApproveYes    ${Content_Data}[Approval Yes]
          Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}    Accept Review header is not visible after ${MEDIUM_WAIT} in seconds
          Click Element In VLMS    ${button.universal.submit}    
          END
          IF    '${status}'=='True'
           Exit For Loop
          END   
    END
    ${APPROVE_COMPLETED_MESSAGE}    Set Variable    ${Validation Summary_name} Validation Plan ${Val_Summary_ID} has been approved
    Set Test Variable    ${APPROVE_COMPLETED_MESSAGE} 

Create the Sections without Decision tree
    [Documentation]    This keyword is Used To Create a Sections
    [Arguments]    ${dict_data}    ${USER}    ${USER_PASSWORD}
     @{Section type}    Split String    ${dict_data}[SectionType]    ,
     @{section name}    Split String    ${dict_data}[SectionName]    ,
     ${Section_Count}    Get Length    ${Section type}
    FOR    ${count1}    IN RANGE    0     ${Section_Count}
        ${SectionType}    Set Variable    ${Section type}
        ${SectionName}    Set Variable    ${section name}     
        IF    'Action' in ${dict_data}    Select Value For Radio Button    rbtNew    ${dict_data}[Action]
        IF    'SectionName' in ${dict_data}    Enter Text In Mandatory Fields    SectionName    ${SectionName}[${count1}]
        IF    'SectionType' in ${dict_data}    Select Value From Dropdown    select2-ddlSectionTypes-container    ${SectionType}[${count1}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'DecisionTreeReq' in ${dict_data}    Select Value For Radio Button    rbtnIsDeciTreeReqYes    ${dict_data}[DecisionTreeReq]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'DecisionTreefor' in ${dict_data}    Select Dropdown Value With Partial Text    select2-ddlDecisionTree-container    ${dict_data}[DecisionTreefor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        @{list_of_SelectAssessors}    Split String    ${dict_data}[SelectAssessors]    ,
        ${count}    Get Length    ${list_of_SelectAssessors}
        FOR    ${key}    IN RANGE    0    ${count}
            Swipe Values Between Groups_Prerequisite With Forward Click   ${list_of_SelectAssessors}[${key}]    lstAvailbleGroup    lstAssinGroup    btnAddGroup
        END
        Select Submit/Reset Button    Submit
        Handle Electronic Sign_Prerequisite    ${USER}    ${USER_PASSWORD}    Submit
        Verify Confirmation Popup    ${dict_data}[SectionName] section has been created    btnMessageOk
    END

Create The Section without Decision Tree
    [Documentation]    This keyword is Used To Create a Section
    [Arguments]    ${dict_data}    ${USER}    ${USER_PASSWORD}    
        IF    'Action' in ${dict_data}    Select Value For Radio Button    rbtNew    ${dict_data}[Action]
        IF    'SectionName' in ${dict_data}    Enter Text In Mandatory Fields    SectionName    ${dict_data}[Regression Section Name]
        IF    'SectionType' in ${dict_data}    Select Value From Dropdown    select2-ddlSectionTypes-container    ${dict_data}[Regression SectionType]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'DecisionTreeReq' in ${dict_data}    Select Value For Radio Button    rbtnIsDeciTreeReqYes    ${dict_data}[DecisionTreeReq]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'DecisionTreefor' in ${dict_data}    Select Dropdown Value With Partial Text    select2-ddlDecisionTree-container    ${dict_data}[DecisionTreefor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        @{list_of_SelectAssessors}    Split String    ${dict_data}[SelectAssessors]    ,
        ${count}    Get Length    ${list_of_SelectAssessors}
        FOR    ${key}    IN RANGE    0    ${count}
            Swipe Values Between Groups_Prerequisite With Forward Click    ${list_of_SelectAssessors}[${key}]    lstAvailbleGroup    lstAssinGroup    btnAddGroup
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Submit/Reset Button    Submit
        Handle Electronic Sign_Prerequisite    ${USER}    ${USER_PASSWORD}    Submit
        Verify Confirmation Popup    ${dict_data}[SectionName] section has been created    btnMessageOk
        ${Regression_Section_Name}    Set Variable    ${dict_data}[Regression Section Name]
        Set Suite Variable    ${Regression_Section_Name}      


Enter Details In Create Assessment Template Page without Decision Tree
    [Arguments]    ${assessment_data}
    [Documentation]    This Keyword Is Used To Enter Details In Create Assessment Template Screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.assessment.create.template.page_heading}    ${MEDIUM_WAIT}    Create Assessment Template screen is not visible after waiting for ${MEDIUM_WAIT} seconds
    #IF    'Action' in ${assessment_data}    Select Value For Radio Button    rbtnNewAction    ${assessment_data}[Action]
    IF    '${assessment_data}[Action]'=='rbtnRevisionAction'
        IF    'AssessmentTemplate' in ${assessment_data}   Select Value From Dropdown    ddlRevisedAssessment    ${assessment_data}[AssessmentTemplate]
    END
    IF    'GxPRequired' in ${assessment_data}    Select Value For Radio Button    GxP    ${assessment_data}[GxPRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    #IF    'BusinessRuleRequired' in ${assessment_data}    Select Value For Radio Button    GxPNo    ${assessment_data}[BusinessRuleRequired]
    IF    'AssessmentTemplateName' in ${assessment_data}
        Input Text    ${textbox.assessment.create.template.template_name}    ${assessment_data}[AssessmentTemplateName]
        ${ASSESSMENT_TEMPLATE_NAME}    Set Variable    ${assessment_data}[AssessmentTemplateName]
        Set Suite Variable    ${ASSESSMENT_TEMPLATE_NAME}
    END
    IF    'InheritAssessmentTemplate' in ${assessment_data}   Select Value From Dropdown    ddlInherit    ${assessment_data}[InheritAssessmentTemplate]
    For Gxp Section without Decision Tree    ${assessment_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    For Risk Section Without Decision Tree     ${assessment_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    For Validation Section Without Decision Tree     ${assessment_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot  

For Gxp Section without Decision Tree
   [Arguments]    ${assessment_data}
        Select Value From Dropdown    ddlAddSections    ${assessment_data}[GxPSection]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Clickable And Click    ${link.assessment.create.template.section_name.add}    10
        #Input Text    ${textbox.assessment.create.template.gxp_section.description}    ${assessment_data}[Description]
        IF    'GxPSelectAssessors' in ${assessment_data}   Swipe Values Between Groups    ${assessment_data}[SelectAssessors]    grdSections_ctl02_lstAvailbleGroup    grdSections_ctl02_lstAssinGroup
        IF    'GxPDeselectAssessors' in ${assessment_data}   Swipe Values Between Groups    ${assessment_data}[DeselectAssessors]    grdSections_ctl02_lstAssinGroup    grdSections_ctl02_lstAvailbleGroup
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot  

For Risk Section Without Decision Tree
    [Arguments]    ${assessment_data}    
     Select Value From Dropdown    ddlAddSections    ${assessment_data}[RiskSection]
      Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Clickable And Click    ${link.assessment.create.template.section_name.add}    10

For Validation Section Without Decision Tree
     [Arguments]    ${assessment_data}      
      Select Value From Dropdown    ddlAddSections    ${assessment_data}[ValidationSection]
       Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Clickable And Click    ${link.assessment.create.template.section_name.add}    10
        
Enter Details In Define Business Rule For Section Sequence without DT
    [Arguments]    ${assessment_data}    
    [Documentation]    This Keyword is used to Enter details in "Define Business Rule For Section Sequence" grid in Create Assessment Template Screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.Assesment.template.Risk.Assesment.Tab.selection}    ${MEDIUM_WAIT}    VSR Section is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.Assesment.template.Risk.Assesment.Tab.selection}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.Assesment.template.Validation.Standard.Tab.selection}     ${MEDIUM_WAIT}    VSR Section is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.Assesment.template.Validation.Standard.Tab.selection} 
    Wait Until Element Is Visible    ${Textbox_Assesment.Validation_Standard}    ${MEDIUM_WAIT}    GxP Section is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Input Text    ${Textbox_Assesment.Validation_Standard}    ${assessment_data}[Validation Standard name]
    Click Element In VLMS   ${Textbox_Assesment_Validation_Standard_Selection}
    Wait Until Element Is Visible    ${button.Assesment.template.Risk.Assesment.Tab.selection}    ${MEDIUM_WAIT}    Risk Section is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll Element Into View    ${button.Assesment.template.Risk.Assesment.Tab.selection}
    Wait Until Time    2
    Click Element In VLMS    ${button.Assesment.template.Risk.Assesment.Tab.selection}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlRiskModel-container   ${assessment_data}[Risk Model]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${link.assessment.create.template.business_rule.gxp_impact.add}    ${MEDIUM_WAIT}    Add Link is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll To Element    ${link.assessment.create.template.business_rule.gxp_impact.add}
    Wait Until Time    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'GxPImpactAdd' in ${assessment_data}
        ${index}    Set Variable    1
        @{gxp_impact_sections}    Split String    ${assessment_data}[GxPImpactSectionNames]    ,
        ${count}    Get Length    ${gxp_impact_sections}
        @{gxp_impact_serial_parallel}    Split String    ${assessment_data}[GxPImpactSerial/Parallel]    ,
        FOR    ${key}    IN RANGE    0    ${count}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Element In VLMS    ${link.assessment.create.template.business_rule.gxp_impact.add}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    (${dropdown.assessment.create.template.business_rule.gxp_impact.section_name})[${index}]    ${MEDIUM_WAIT}    Section name dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
            Select From List By Label    (${dropdown.assessment.create.template.business_rule.gxp_impact.section_name})[${index}]    ${gxp_impact_sections}[${key}]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    (${dropdown.assessment.create.template.business_rule.gxp_impact.serial_parallel})[${index}]    ${MEDIUM_WAIT}    Serial/Parallel dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
            Select From List By Label    (${dropdown.assessment.create.template.business_rule.gxp_impact.serial_parallel})[${index}]    ${gxp_impact_serial_parallel}[${key}]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${index}    Evaluate    ${index}+1
        END
    END
    IF    'GxPNoImpactAdd' in ${assessment_data}
        ${index}    Set Variable    1
        @{gxp_noimpact_sections}    Split String    ${assessment_data}[GxPNoImpactSectionNames]    ,
        ${count1}    Get Length    ${gxp_noimpact_sections}
        @{gxp_noimpact_serial_parallel}    Split String    ${assessment_data}[GxPNoImpactSerial/Parallel]    ,
        FOR    ${key}    IN RANGE    0    ${count1}
            Click Element In VLMS    ${link.assessment.create.template.business_rule.gxp_no_impact.add}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    (${dropdown.assessment.create.template.business_rule.gxp_no_impact.section_name})[${index}]    ${MEDIUM_WAIT}    Section name dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
            Select From List By Label    (${dropdown.assessment.create.template.business_rule.gxp_no_impact.section_name})[${index}]    ${gxp_noimpact_sections}[${key}]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    (${dropdown.assessment.create.template.business_rule.gxp_no_impact.serial_parallel})[${index}]    ${MEDIUM_WAIT}    Serial/Parallel dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
            Select From List By Label    (${dropdown.assessment.create.template.business_rule.gxp_no_impact.serial_parallel})[${index}]    ${gxp_noimpact_serial_parallel}[${key}]
            ${index}    Evaluate    ${index}+1
        END
    END
    IF    'SaveBusinessRule' in ${assessment_data}    Click Element In VLMS    ${button.assessment.create.template.business_rule.save}
    Wait Until Element Is Visible    ${label.assessment.create.template.businessrule_for_assessment}    ${MEDIUM_WAIT}    Define Business Rule for Assessment Section is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Enter Details In Define Business Rule For Assessment Section without DT
    [Arguments]    ${assessment_data}
    [Documentation]    This Keyword is used to Enter details in "Define Business Rule for Assessment section" in Create Assessment Template Screen
    IF    'BusinessRuleFor' in ${assessment_data}    Select Value For Radio Button    BusinessRule    ${assessment_data}[BusinessRuleFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'BusinessRuleName' in ${assessment_data}    Enter Text In Mandatory Fields    BusinessRuleName    ${assessment_data}[BusinessRuleName]
    IF    'BusinessRuleAdd' in ${assessment_data}    Click Element In VLMS    ${link.assessment.create.template.business_rule_assessment.add}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.assessment.create.template.business_rule_assessment.save}    ${MEDIUM_WAIT}    Business Rule for Assessment Save button is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Element Into View    ${button.assessment.create.template.business_rule_assessment.save}
    IF    'BusinessSection' in ${assessment_data}    Select Value From Dropdown    ctl02_grvBusinessRuleDetail_ctl02_ddlSystemSections    ${assessment_data}[BusinessSection]
    IF    'AssessmentResult' in ${assessment_data}    Select Value From Dropdown    ctl02_grvBusinessRuleDetail_ctl02_ddlResult    ${assessment_data}[AssessmentResult]
    IF    'RAassessmentResult' in ${assessment_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${dropdown.assessment.create.template.business_rule_assessment.select_ra_assessment.without.DT}    ${MEDIUM_WAIT}
        Select From List By Label    ${dropdown.assessment.create.template.business_rule_assessment.select_ra_assessment.without.DT}    ${assessment_data}[RAassessmentResult]
    END
    IF    'VAassessmentResult' in ${assessment_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.assessment.create.template.business_rule_assessment.va_assessment_result}    ${MEDIUM_WAIT}    VA Assessment Result is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${textbox.assessment.create.template.business_rule_assessment.va_assessment_result}
        Select From List By Label    ${dropdown.assessment.create.template.business_rule_assessment.select_va_assessment}    ${assessment_data}[VAassessmentResult]
    END
    IF    'FrameworkList1' in ${assessment_data}
        Select Framework    ${assessment_data}[FrameworkList1]
        Set Validation Rule For Framework    ${assessment_data}[CriteriaBasedOn1]    ${assessment_data}[EntityStatusValidation1]    ${assessment_data}[TaskDependency1]
        Validation Criteria    ${assessment_data}    ${assessment_data}[ValFrameworkList1]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.assessment.create.template.business_rule_assessment.save}    ${MEDIUM_WAIT}    Business Rule for Assessment Save button is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${button.assessment.create.template.business_rule_assessment.save}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'FrameworkList2' in ${assessment_data}
        IF    'DefaultBusinessRule' in ${assessment_data}    Select Value For Radio Button    BusinessRule    ${assessment_data}[DefaultBusinessRule]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'BusinessRuleAdd' in ${assessment_data}    Click Element In VLMS    ${link.assessment.create.template.business_rule_assessment.add}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Framework    ${assessment_data}[FrameworkList2]
        Set Validation Rule For Framework    ${assessment_data}[CriteriaBasedOn2]    ${assessment_data}[EntityStatusValidation2]    ${assessment_data}[TaskDependency2]
        Validation Criteria    ${assessment_data}    ${assessment_data}[ValFrameworkList2]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Unselect Frame
        Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
        Select Frame    ${iframe.framecontent}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.assessment.create.template.business_rule_assessment.save}    ${MEDIUM_WAIT}    Business Rule for Assessment Save button is not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Element Is Enabled    ${button.assessment.create.template.business_rule_assessment.save}
        Wait Until Time    2
        Scroll To Element    ${button.assessment.create.template.business_rule_assessment.save}
        Click Element In VLMS    ${button.assessment.create.template.business_rule_assessment.save}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Review/Accept In Assesment Template
    [Arguments]    ${assessment_data}
    [Documentation]    This Keyword Is Used To Accept The Review In Assesment Template       
    Wait Until Element Is Visible    ${button.Review.Accept.framework}    ${MEDIUM_WAIT}    Accept button is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.Review.Accept.framework}
    Verify Confirmation Popup    Review Assessment Template has been accepted    btnMessageOk
    Wait Until Element Is Visible   ${checkbox.frmework.Review.completed}    ${MEDIUM_WAIT}    Accept button is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${checkbox.frmework.Review.completed}
    Click Button In VLMS    Submit

Routing a Assesment Template For Approval
    [Arguments]    ${Framework_data}
    [Documentation]    This keyword is used to Route a Assesment Template For Approval 
    Navigate To Module Tab    Assessment    Create    Assessment Template    Select Assessment Template
    Select The Section    Reviewed Assessment Template
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Search And Select The Value From The Section    ${ASSESSMENT_TEMPLATE_NO} 
    Wait Until Element Is Visible    ${label.Reviewed.Assesment.Template.header}    ${MEDIUM_WAIT}    submit is not visible after waiting ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible    ${button.submit.universal}
    Scroll Element Into View    ${button.submit.universal}
    IF    'RouteForApproval' in ${Framework_data}    Select Value From Dropdown    select2-ddlWorkflowTransfer-container   ${Framework_data}[RouteForApproval]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${Framework_data}    Enter Comments/Description    txtComments    ${Framework_data}[Comments]
    Click Button In VLMS    Submit
    Verify Confirmation message    ${USER}    ${USER_PASSWORD}    ${Framework_data}[AssessmentTemplateName] Assessment Template ${ASSESSMENT_TEMPLATE_NO} has been routed for Approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Swipe Values Between Groups with forward button click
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
            ${label.system.entity.newgroups_selection}    Update Dynamic Values    ${label.system.entity.groups_selection}    ${destination_group}    ${groups_list_items}[${key}]
            Wait Until Element Is Visible    ${label.system.entity.newgroups_selection}    ${MEDIUM_WAIT}    ${groups_list_items}[${key}] is not visible.
        END
    END

Approve/Accept In Assesment template
    [Arguments]    ${Framework_data}
    Navigate To Module Tab    Assessment    Approve    Assessment Template   Select Assessment Template to Approve
    Select The Section    Select Assessment Template to Approve
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Search And Select The Value From The Section    ${ASSESSMENT_TEMPLATE_NO}
    Wait Until Element Is Visible    ${button.Review.Accept.framework}    ${MEDIUM_WAIT}    Accept button is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.Review.Accept.framework}
    Verify Confirmation Popup    Approve Assessment Template has been accepted    btnMessageOk
    IF    'Approve' in ${Framework_data}    Select Value For Radio Button    rbtnApproveYes    ${Framework_data}[Approve]
    Click Button In VLMS    Submit
    Verify Confirmation message    ${APPROVER}    ${APPROVER_PASSWORD}    ${Framework_data}[AssessmentTemplateName] Assessment Template ${ASSESSMENT_TEMPLATE_NO} has been approved 


Create Entity duplicate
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
    IF    'Description' in ${entity_data}    Enter Comments/Description    txtDescription    ${entity_data}[Description]
    IF    'SystemOwner' in ${entity_data}    Select Dropdown Value With Partial Text    select2-ddlSysOwner-container    ${USER}
    IF    'BusinessOwner' in ${entity_data}    Enter Comments/Description    txtBusinessOwner    ${USER}
    IF    'IntendedUse' in ${entity_data}    Select Value From Dropdown    ddlIntendedUse_I    ${entity_data}[IntendedUse]
    IF    'AssessmentName' in ${entity_data}    Enter Comments/Description    txtValAssName    ${entity_data}[AssessmentName]
    IF    'Assignment' in ${entity_data}    Choose Assignee Type    ${entity_data}[Assignment]    ${entity_data}[AssignTo]
    IF    'Design' in ${entity_data}    Select Value For Radio Button   rbtDesignManagerNo    ${entity_data}[Design]
    IF    'StatusAlertGroup' in ${entity_data}    Swipe Values Between Groups with forward button click    ${entity_data}[StatusAlertGroup]    lstAvailbleGroup    lstAssinGroup    btnAddGroup
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectedGroup' in ${entity_data}    Swipe Values Between Groups with forward button click    ${entity_data}[SelectedGroup]    lstAssinGroup    lstAvailbleGroup    btnAddGroup
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Button' in ${entity_data}    Select Submit/Reset Button    ${entity_data}[Button]
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    ${ENTITY}    Set Variable    ${entity_data}[EntityName]
    Set Suite Variable    ${ENTITY}
    ${ENTITY_NO}    Set Variable    ${entity_data}[EntityNo]
    Set Suite Variable    ${ENTITY_NO}

Create Assessment Without Decision Tree
    [Arguments]    ${assessment_data}    ${username}    ${password}
    [Documentation]    This keyword Is Used To Create The Assessment Without Decision Tree
    ${label.module.tab.content.page.new}    Update Dynamic Value    ${label.module.tab.content.page}    Create Assessment
    Wait Until Element Is Visible    ${label.module.tab.content.page.new}    ${MEDIUM_WAIT}    Create Assessment page is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AssessmentType' in ${assessment_data}    Select Value For Radio Button    DocType    ${assessment_data}[AssessmentType]
    IF    'AssessmentName' in ${assessment_data}    Enter Text In Mandatory Fields    ValAssName    ${assessment_data}[AssessmentName]
    ${ASSESSMENT_NAME}    Set Variable    ${assessment_data}[AssessmentName]
    Set Suite Variable    ${ASSESSMENT_NAME}
    IF    'EntityType' in ${assessment_data}    Select Value From Dropdown    select2-ddlEntityType-container    ${ENTITY_TYPE_NAME}
    IF    'AssessmentPlanTemplate' in ${assessment_data}    Select Value From Dropdown    select2-ddlValidationTemplate-container    ${assessment_data}[AssessmentPlanTemplate]
    IF    'EntitySelection' in ${assessment_data}    Select Entity/Entity Type Using Filter    ${ENTITY}    ASPxGridLookup1_B-1    ASPxGridLookup1
    #IF    'Description' in ${assessment_data}    Enter Comments/Description    grdSections_ctl02_FrmFields_gvMain_ctl02_gvIni_ctl02_txtFiled    ${assessment_data}[Description]
    IF    'SectionAssignment' in ${assessment_data}    Select Value For Radio Button    grdSections$ctl02$AssignTypeSection    ${assessment_data}[SectionAssignment]
    IF    '${assessment_data}[SectionAssignment]'=='grdSections_ctl02_rbtnassignUserSection'
        IF    'AssignTo' in ${assessment_data}    Select Value From Dropdown    select2-grdSections_ctl02_ddAssignToSection-container    ${assessment_data}[AssignTo]
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    @{section_names}    Split String    ${assessment_data}[Sections]    ,
    FOR   ${key}    IN    @{section_names}
        IF    '${key}'=='GxP_decision tree'    Swipe Values Between Groups    ${assessment_data}[SelectAssessors]    grdSections_ctl02_lstAvailbleGroup    grdSections_ctl02_lstAssinGroup    grdSections_ctl02_btnAddGroup
        ${link.assessment.create.assessment.newsection_name}    Update Dynamic Value    ${link.assessment.create.assessment.section_name}    ${key}
        #Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${key}'!='GxP_decision tree'
            #Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    ${link.assessment.create.assessment.newsection_name}    ${MEDIUM_WAIT}
            ${status}    Run Keyword And Return Status    Click Element In VLMS    ${link.assessment.create.assessment.newsection_name}
            IF    '${status}' == 'False'    Javascript Click    ${link.assessment.create.assessment.newsection_name}
        END
        IF    '${key}'=='RA_decision tree'    Swipe Values Between Groups    ${assessment_data}[SelectAssessors]    grdSections_ctl03_lstAvailbleGroup    grdSections_ctl03_lstAssinGroup    grdSections_ctl03_btnAddGroup
        IF    '${key}'=='VSR_decision tree'    Swipe Values Between Groups    ${assessment_data}[SelectAssessors]    grdSections_ctl04_lstAvailbleGroup    grdSections_ctl04_lstAssinGroup    grdSections_ctl04_btnAddGroup
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Assignment' in ${assessment_data}    Select Value For Radio Button    AssignType    ${assessment_data}[Assignment]
    IF    'Comments' in ${assessment_data}    Enter Comments/Description    txtComments    ${assessment_data}[Comments]
    Click Button In VLMS    Submit
    Handle Electronic Sign    ${username}    ${password}    Submit

Perform The Assessment without Decision Tree
    [Arguments]    ${perform_assessment_data}
    [Documentation]    This Keyword is used to Perform the Assessment without decision tree
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.assessment.perform_assessment.header}    ${MEDIUM_WAIT}    Perform Assessment header is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'Section1' in ${perform_assessment_data}
        Perform The Assessment For A Section without Decision Tree    ${perform_assessment_data}    ${perform_assessment_data}[Section1]
        Verify Notification Popup    ${perform_assessment_data}[Message1]    btnSubmitSecOk
    END
    IF    'Section2' in ${perform_assessment_data}
        Perform The Assessment For A Section without Decision Tree    ${perform_assessment_data}    ${perform_assessment_data}[Section2]
        Verify Notification Popup    ${perform_assessment_data}[Message2]    btnSubmitSecOk
    END
    IF    'Section3' in ${perform_assessment_data}    Perform The Assessment For A Section without Decision Tree    ${perform_assessment_data}    ${perform_assessment_data}[Section3]
    Wait Until Element Is Visible    ${label.assessment.perform_assessment.header_id}    ${MEDIUM_WAIT}    Assessment id is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${perform_assessment_id}    Get Text    ${label.assessment.perform_assessment.header_id}
    ${PERFORM_ASSESSMENT_NO}    Remove String    ${perform_assessment_id}    <    >
    Set Suite Variable   ${PERFORM_ASSESSMENT_NO}
    ${EXPECTED_MESSAGE}    Set Variable    Assessment ${PERFORM_ASSESSMENT_NO} has been performed
    RETURN    ${EXPECTED_MESSAGE}    

Perform The Assessment For A Section without Decision Tree
    # robocop: disable=too-long-keyword
    [Arguments]    ${perform_assessment_data}    ${section_name}
    [Documentation]    This Keyword is used to Perform the Assessment For A Section with decision tree
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.assessment.perform_assessment.newsection_tab}    Update Dynamic Value    ${label.assessment.perform_assessment.section_tab}    ${section_name}
    Wait Until Element Is Visible    ${label.assessment.perform_assessment.newsection_tab}    ${MEDIUM_WAIT}    ${section_name} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.assessment.perform_assessment.accept}    ${MEDIUM_WAIT}    Accept is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${status}' == 'True'
        Click Element In VLMS    ${button.assessment.perform_assessment.accept}
    END
    #Wait Until Element Is Visible    ${link.assesment.assesment.complete.button}    ${MEDIUM_WAIT}    Action is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${section_name}'=='GxP_decision tree'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Scroll Element Into View    ${link.assesment.assesment.complete.button}
        Wait Until Time    2
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        #Wait Until Element Is Clickable And Click    ${link.assesment.assesment.complete.button}    10
        Wait Until Element Is Visible    ${label.assesment.gxp_impact}    ${MEDIUM_WAIT}    Additional Information section is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${label.assesment.gxp_impact}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${link.assesment.assesment.complete.button}    ${MEDIUM_WAIT}    Additional Information section is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${link.assesment.assesment.complete.button}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Notification Popup    ${perform_assessment_data}[Gxp Asses Completed]    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Scroll Element Into View    ${label.additional_information}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'GxPButton' in ${perform_assessment_data}    Select Submit/Reset Button    ${perform_assessment_data}[GxPButton]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    '${section_name}'=='RA_decision tree'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${status}    Run Keyword And Return Status   Wait Until Element Is Visible    ${button.assessment.perform_assessment.accept}    ${MEDIUM_WAIT}    Accept is not visible after waiting for ${SHORT_WAIT} seconds
        IF    '${status}' == 'True'    Click Element In VLMS    ${button.assessment.perform_assessment.accept}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown With Index Assesment    ${dropdown.Assesment.Risk.Severity}     ${perform_assessment_data}[Severity]    1
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown With Index Assesment    ${dropdown.Assesment.Risk.Severity}     ${perform_assessment_data}[Probabiltity]    2
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown With Index Assesment    ${dropdown.Assesment.Risk.Severity}     ${perform_assessment_data}[Detectablity]    3
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${link.assesment.assesment.complete.button}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Notification Popup    ${perform_assessment_data}[Risk Asses Completed]    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.additional_information}    ${MEDIUM_WAIT}    Additional Information section is not visible after waiting for ${MEDIUM_WAIT} seconds
        Scroll Element Into View    ${label.additional_information}
        Wait Until Time    2
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'RAButton' in ${perform_assessment_data}    Select Submit/Reset Button    ${perform_assessment_data}[RAButton]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    '${section_name}'=='VSR_decision tree'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.assessment.perform_assessment.accept}    ${MEDIUM_WAIT}    Accept is not visible after waiting for ${SHORT_WAIT} seconds
        IF    '${status}' == 'True'    Click Element In VLMS    ${button.assessment.perform_assessment.accept}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${Checkbox.Assesment.validation.standard.selection}
        Click Element In VLMS    ${Checkbox.Assesment.validation.standard.selection}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${link.assesment.assesment.complete.button}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Notification Popup    ${perform_assessment_data}[Detectablity Asses Completed]    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.additional_information}    ${MEDIUM_WAIT}    Additional Information section is not visible after waiting for ${MEDIUM_WAIT} seconds
        Scroll Element Into View    ${label.additional_information}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'VAButton' in ${perform_assessment_data}    Select Submit/Reset Button    ${perform_assessment_data}[VAButton]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Enter Values For Task Dependency Section Through Project Module
    [Arguments]    ${perform_data}
    [Documentation]    This keyword is used to enter values for the task dependency fields
    @{predecessor_values}    Split String    ${perform_data}[Predecessor]    ,
    @{process_values}    Split String    ${perform_data}[Process]    ,
    @{enforced_values}    Split String    ${perform_data}[Enforcedin]    ,    
    @{finishpoint_values}    Split String    ${perform_data}[FinishPoint]    ,
    ${index}    Set Variable    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    FOR    ${key}    IN    @{predecessor_values}
        ${dropdown.assessment.performassessment.define.newpredecessor}    Update Dynamic Value    ${dropdown.assessment.performassessment.update.add_deliverable}    ddlDependency
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${dropdown.assessment.performassessment.define.newpredecessor})[${index}]    ${MEDIUM_WAIT}    Predecessor is not visible after waiting for ${MEDIUM_WAIT} seconds
        Select From List By Label    (${dropdown.assessment.performassessment.define.newpredecessor})[${index}]    ${key}
        ${index}    Evaluate    ${index}+1
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    ${index}    Set Variable    2
    FOR    ${key}    IN    @{process_values}
        ${dropdown.assessment.performassessment.define.newprocessor}    Update Dynamic Value    ${dropdown.assessment.performassessment.update.add_deliverable}    ddlProcess
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${dropdown.assessment.performassessment.define.newprocessor})[${index}]    ${MEDIUM_WAIT}    Process is not visible after waiting for ${MEDIUM_WAIT} seconds
        Select From List By Label    (${dropdown.assessment.performassessment.define.newprocessor})[${index}]    ${key}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${index}    Evaluate    ${index}+1
    END
    ${index}    Set Variable    2
    FOR    ${key}    IN    @{enforced_values}
        ${dropdown.assessment.performassessment.define.newenforcedin}    Update Dynamic Value    ${dropdown.assessment.performassessment.update.add_deliverable}    ddlenforce
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${dropdown.assessment.performassessment.define.newenforcedin})[${index}]    ${MEDIUM_WAIT}    Enforcedin is not visible after waiting for ${MEDIUM_WAIT} seconds
        Select From List By Label    (${dropdown.assessment.performassessment.define.newenforcedin})[${index}]    ${key}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${index}    Evaluate    ${index}+1
    END
    ${index}    Set Variable    1
    FOR    ${key}    IN    @{finishpoint_values}
        ${dropdown.assessment.performassessment.define.newefinishpoint}    Update Dynamic Value    ${dropdown.assessment.performassessment.define.finishpoint}    ddlfinishpoint
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    (${dropdown.assessment.performassessment.define.newefinishpoint})[${index}]    ${MEDIUM_WAIT}    FinishPoint is not visible after waiting for ${MEDIUM_WAIT} seconds
        Select From List By Label    (${dropdown.assessment.performassessment.define.newefinishpoint})[${index}]    ${key}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${index}    Evaluate    ${index}+1
    END

Verify User Can Define Deliverables, Set Task Dependencies, and Trigger Deliverable Through Project Module
    [Arguments]    ${perform_data}    ${ENTITY}
    [Documentation]    This keyword Is Used To Set Task Dependencies, and Trigger Deliverable Through Project Module 
    ${button.assessment.perform.assessment.assigned.newdefine}    Update Dynamic Value    ${button.common.name}    btnDefineAction
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.assessment.perform.assessment.assigned.newdefine}    ${MEDIUM_WAIT}    Define link is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.assessment.perform.assessment.assigned.newdefine}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.assessment.perform_assessment.define.taskdependencypage}    ${MEDIUM_WAIT}
    Navigate To Page Title Tab    Task Dependency
    Enter Values For Task Dependency Section Through Project Module     ${perform_data}
    ${button.assessment.performassessment.update.additiondeliverable.newsubmit}    Update Dynamic Value    ${button.common.name}    btnTaskDependencySubmit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.assessment.performassessment.update.additiondeliverable.newsubmit}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.assessment.performassessment.update.additiondeliverable.newsubmit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Notification Popup    Actions Saved    btnSavedTaskDependencyOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${img.assessment.assigned.define.close}    ${MEDIUM_WAIT}    Close icon is not visible after waiting for ${MEDIUM_WAIT} secconds
    Click Element In VLMS    ${img.assessment.assigned.define.close}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Validate User Can Select Project Manager In Project Phase Screen 
    [Arguments]    ${project_data}
    [Documentation]    This keyword is used to enter details in the project phase screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    radio    ${project_data}[SummaryRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Project Manager Selection  ${project_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Project Manager Selection
    [Arguments]    ${project_data}
    [Documentation]    This keyword Is Used To Select project managers
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Swipe Values Between Groups With Partial Value    ${AVAILABLE_GROUP_USERS}    lstApAvailbleUser    lstApAssignUser    btnAAdd
    #Swipe Values Between Groups with forward button click   ${project_data}[ProjectManagers]    lstApAvailbleUser    lstApAssignUser    btnAAdd
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Swipe Values Between Groups    ${project_data}[Groups]    lstAvailbleGroup    lstAssinGroup    btnAddGroup
    #Swipe Values Between Groups with forward button click    ${project_data}[Groups]    lstAvailbleGroup    lstAssinGroup    btnAddGroup
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Enter Schedule Details Through Triggered by Assessment
    # robocop: disable=too-long-keyword
    [Arguments]    ${project_data}
    [Documentation]    This keyword is used to enter schedule details in project schedule screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll Element Into View    ${label.project.create.schedule.prerequisite}
    Select Value For Radio Button    radio    ${project_data}[TaskDependency]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Calendar Icon In Vlms    ${label.project.create.schedule.calendar}
    Select Target Date    ${project_data}[DateType]    txtDate    txtDate_DrpPnl_Calendar1_506    txtDate_DrpPnl_Calendar1_504    ${project_data}[Year]    ${project_data}[Month]    ${project_data}[Date]
    Wait Until Element Is Visible    ${textbox.Project.Duration.Days}    ${MEDIUM_WAIT}
    ${Duaration count}    Get Element Count    ${textbox.Project.Duration.Days}
    ${index}    Set Variable    1
    ${Doc index}    Set Variable    1
    @{Split Activity}    Split String     ${project_data}[Activity DD]    ,
    @{Split ContentType}    Split String    ${project_data}[ContentType]    ,
    FOR    ${key}    IN RANGE    ${Duaration count}
      ${Activity}    Set Variable    ${Split Activity}
      ${ContentType}    Set Variable    ${Split ContentType}
      Input Text    (${textbox.Project.Duration.Days})[${index}]    2
      Wait Until Element Is Visible    ${Dropdown.Project.Activity.Selection}    ${MEDIUM_WAIT}
      Wait Until Progressbar With IFrame    ${LONG_WAIT}
      Click Element In VLMS    (${Dropdown.Project.Activity.Selection})[${index}]
      ${dropdown.common.select.newvalue}    Update Dynamic Value    ${dropdown.common.select.value}    ${Activity}[${key}]
       Wait Until Progressbar With IFrame    ${LONG_WAIT}
       Wait Until Element Is Visible    ${dropdown.common.select.newvalue}    ${MEDIUM_WAIT}    ${Activity} is not visible after waiting for ${MEDIUM_WAIT} seconds
       Scroll Element Into View    ${dropdown.common.select.newvalue}
       Wait Until Progressbar With IFrame    ${LONG_WAIT}
       Click Element In VLMS    ${dropdown.common.select.newvalue}
       Wait Until Progressbar With IFrame    ${LONG_WAIT}
       Wait Until Element Is Visible    ${Dropdown.Project.Document.Selection.click}    ${MEDIUM_WAIT}
       Wait Until Progressbar With IFrame    ${LONG_WAIT}
       Wait Until Element Is Visible    ${textbox.Project.Duration.Days}    ${MEDIUM_WAIT}
    ${index}    Evaluate    ${index}+1
    END
    Document Selection In Project Schedule   ${project_data}
    Wait Until Element Is Visible    ${label.project.calendar.apply}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.project.calendar.apply}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.project.calendar.apply}    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details And Submit Project Schedule Was Triggered From Assesment
    [Arguments]    ${project_data}
    [Documentation]    This keyword is used to enter all details in Project Schedule which was triggered from assesment
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Schedule Details Through Triggered by Assessment    ${project_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    #Run Keyword And Continue On Failure    Verify Start Date And End Date In Schedule Project Screen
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

Navigate To External Document And Task Selection In Project Grid
    [Documentation]    This keyword is used to navigate to the external document and task selection in project grid
    Navigate To Module Tab    Content    Author    External Document   Select Document to Author
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${Content.Project.grid.Expand}    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Search    ${PROJECT_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${icon.content.section.search_icon}
    Wait Until Element Is Visible   ${Label.Content.Project.grid.selection}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${Label.Content.Project.grid.selection}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details for trigerred deliverables in Author Document
    [Arguments]    ${content_author_data}
    [Documentation]    This keyword is used to enter details in author external document and submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Description' in ${content_author_data}    Enter Text In Mandatory Fields    Description    ${content_author_data}[Description]
    Get Entity ID
    IF    'TargetDateType' in ${content_author_data}
        Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
        Select Target Date    ${content_author_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${content_author_data}[Year]    ${content_author_data}[Month]    ${content_author_data}[Date]
    END
    IF    'CCRNo.' in ${content_author_data}    Enter Text In Mandatory Fields    ChreqNo    ${content_author_data}[CCRNo.]
    IF    'DocumentMetadataForm' in ${content_author_data}    Select Value From Dropdown    ddlDocMeta    ${content_author_data}[DocumentMetadataForm]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FileName' in ${content_author_data}    Upload External Document And Verify Success Message    ${content_author_data}[FileName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'OriginalAuthor' in ${content_author_data}    Select Original Author    ${content_author_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${content_author_data}[Button]'=='Save Draft'
        Click Button In VLMS    ${content_author_data}[Button]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    ${content_author_data}[Content type] document ${ENTITY_ID} for ${ENTITY} has been saved   btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Search And Select The Document    ${ENTITY_ID}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible     ${label.content.manger.Upload.Document.Authored.Externally.Tab}    ${MEDIUM_WAIT}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To Page Title Tab    Upload Document Authored Externally    
        Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
        Scroll To Element   ${button.universal.submit}
        Click Element In VLMS    ${label.external.document.verify.mapping}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation message    ${user}    ${USER_PASSWORD}    Auto mapping has been initiated
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'ConfirmRoute' in ${content_author_data}    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApprovalRequired' in ${content_author_data}    Select Value For Radio Button    check    ${content_author_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${content_author_data}    Select Value From Dropdown    select2-ddWorkFlow-container    ${content_author_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${content_author_data}    Select Value From Dropdown    ddlUserType    ${content_author_data}[RouteFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${content_author_data}    Enter Comments/Description    txtComments    ${content_author_data}[Comments]
    IF    'Button Submit' in ${content_author_data}    Select Submit/Reset Button    ${content_author_data}[Button Submit]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${Document_Success_message}    Set Variable    ${content_author_data}[Content type] document ${ENTITY_ID} for ${ENTITY} has been Approved
    Set Test Variable    ${Document_Success_message}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.content.manger.document.mapping.alert.tab}    ${MEDIUM_WAIT}
    IF    '${status}' == 'True'
        Wait Until Element Is Visible    ${label.content.manger.document.mapping.alert.text}    ${MEDIUM_WAIT}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${status}'=='True'
            ${button_status}    Run Keyword And Return Status    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnDevelopmentAlertOk
            IF    '${button_status}'=='False'    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnAuthoringOk
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Document Selection In Project Schedule
    [Arguments]    ${Data}
    [Documentation]    document selection in project schedule
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${Dropdown.Project.Document.Selection.click}    ${MEDIUM_WAIT}
    ${Document_enabled}    Get Element Count    ${Dropdown.Project.Document.Selection.click}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${Doc_index}   Set Variable    1
    ${Doc_selection}    Set Variable    2    
    FOR    ${counter}    IN RANGE   ${Document_enabled}
       Click Element In VLMS    (${Dropdown.Project.Document.Selection.click})[${Doc_index}]
       Wait Until Progressbar With IFrame    ${LONG_WAIT}
       Wait Until Element Is Visible    ${Dropdown.Project.Document.Selection}    ${MEDIUM_WAIT}
       Click Element In VLMS    (${Dropdown.Project.Document.Selection})[${Doc_selection}]
       Wait Until Progressbar With IFrame    ${LONG_WAIT}
       ${Doc_index}    Evaluate    ${Doc_index}+1
    END

Execute And Verify Electronic Execution With Review/Approval
    # robocop: disable=too-long-keyword
    [Arguments]    ${login_user}    ${login_password}    ${execution_data}
    [Documentation]    This keyword is used to enter and Verify electronic execution tasks with Review/Approval 
    Set Test Variable    ${index}    1
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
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
                Wait Until Element Is Visible   ${button.execution.execute.electronic_execution.image}    ${MEDIUM_WAIT}
                Upload Image For Execution    ${button.execution.execute.electronic_execution.image}
                Verify Success Message    Picture Uploaded Successfully    btnimgok
            END
            Click Element In VLMS    ${button.execution.execute.electronic_execution.record}
            Verify Actual Result And Pass/Fail    ${row_no}    ${actual_result}    ${execution_status}
        END
        IF    '${execution_status}'=='Fail'
            ${evidence}    Set Variable    ${execution_details}[3]
            IF    '${evidence}'=='Image'
                Wait Until Element Is Visible   ${button.execution.execute.electronic_execution.image}    ${MEDIUM_WAIT}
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
            Wait Until Element Is Visible    ${button.execution.execute.electronic_execution.image}    ${MEDIUM_WAIT}
        END
    END 
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Task Details
    Wait Until Element Is Visible    ${Checkbox.confirm.ready.for.routing}    ${MEDIUM_WAIT}
    Select Checkbox     ${Checkbox.confirm.ready.for.routing}
    #Select Value For Radio Button    check    ${execution_data}[ApprovalRequired]
    IF    'RouteFor' in ${execution_data}    Select Value From Dropdown   ddlRoute    ${execution_data}[RouteFor]
    #IF    'WorkFlow' in ${execution_data}    Select Value From Dropdown    select2-ddWorkFlow-container    ${execution_data}[WorkFlow]
    IF    'Button' in ${execution_data}    Select Submit/Reset Button    ${execution_data}[Button]
    ${Approval_Success_message}    Set Variable    Operational Qualification execution ${EXECUTION_ID} for ${EXECUTION_TASK_ENTITY} has been routed for ${execution_data}[RouteFor]
    Set Test Variable    ${Approval_Success_message} 
    Enter Non-Executabls Rows in Execution in VLMS 4.2

Enter The Task Details And Navigate To Electronic Execution
    [Arguments]    ${execution_data}    ${value}
    [Documentation]    This keyword is used to enter the task details and navigate to electronic execution
    Select The Section    Electronic Execution Tasks
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Search And Select The Value From The Section    ${value}
    ${status}    Run Keyword And Return Status     Wait Until Element Is Visible    lblreviewed
    IF    '${status}'=='False'    Wait Until Keyword Succeeds    ${PDF_LOADING_TIME}    10    Verify Document Is Ready To Execute
    IF    'SplitExecution' in ${execution_data}    Select Value For Radio Button    radio    ${execution_data}[SplitExecution]
    Navigate To Page Title Tab    Electronic Execution

Create Assessment Template without Decision Tree
    [Arguments]    ${assessment_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Assessment Template Without Decision Tree
    Wait Until Element Is Visible    ${label.assessment.create.template.header_id}    ${MEDIUM_WAIT}    Create Assessment Template header is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${assessment_template_id}    Get Text    ${label.assessment.create.template.header_id}
    ${ASSESSMENT_TEMPLATE_NO}    Remove String    ${assessment_template_id}    <    >
    Enter Details In Define Business Rule For Section Sequence without DT    ${assessment_data}
    Enter Details In Define Business Rule For Assessment Section without DT   ${assessment_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApprovalRequired' in ${assessment_data}    Select Value For Radio Button    rdoAppYes    ${assessment_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Workflow' in ${assessment_data}    Select Value From Dropdown    select2-ddlWorkFlow-container    ${assessment_data}[Workflow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${assessment_data}    Select Value From Dropdown    select2-ddlWorkflowTransfer-container    ${assessment_data}[RouteFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Button' in ${assessment_data}    Select Submit/Reset Button    ${assessment_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'eSign' in ${assessment_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Set Suite Variable   ${ASSESSMENT_TEMPLATE_NO}
    ${EXPECTED_MESSAGE}    Set Variable    ${assessment_data}[AssessmentTemplateName] Assessment Template ${ASSESSMENT_TEMPLATE_NO} has been Reviewd 
    RETURN    ${EXPECTED_MESSAGE}

Swipe Values Between Groups_Prerequisite With Forward Click
    [Arguments]    ${groups_values}    ${source_group}    ${destination_group}    ${button_option}
    [Documentation]    This keyword is used to swipe values between source and destination groups
    ${groups_list_items}    Split String    ${groups_values}    ,
    ${count}    Get Length    ${groups_list_items}
    FOR    ${key}    IN RANGE   0    ${count}
        ${label.system.entity.newgroups_selection}    Update Dynamic Values    ${label.system.entity.groups_selection}    ${source_group}    ${groups_list_items}[${key}]
        ${source_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.system.entity.newgroups_selection}    ${MEDIUM_WAIT}    ${groups_list_items}[${key}] is not visible after waiting ${MEDIUM_WAIT} seconds
        IF    '${source_status}'=='True'
            Scroll Element Into View    ${label.system.entity.newgroups_selection}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Element In VLMS    ${label.system.entity.newgroups_selection}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${forward_button}    Update Dynamic Value    ${label.system.entity.newgroups_selection.with.forward.icon}    ${button_option}    
            Click Element In VLMS    ${forward_button}
            ${label.system.entity.newgroups_selection}    Update Dynamic Values    ${label.system.entity.groups_selection}    ${destination_group}    ${groups_list_items}[${key}]
            Wait Until Element Is Visible    ${label.system.entity.newgroups_selection}    ${MEDIUM_WAIT}    ${groups_list_items}[${key}] is not visible.
        END
    END 

Navigate To Select Execution Task To Assign
    [Documentation]    This keyword is used to navigate to the assign execution page
    Get Login User And Timezone
    Assign Execution Task    ${ENTITY_ID}
 

 Search And Select The Value From The Execution
    [Arguments]    ${value}
    [Documentation]    It is used to Search for given Value and select it from the section
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Search    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${icon.content.section.search_icon}
    ${label.content.section.search.value}    Update Dynamic Value    ${label.content.section.search.doc_no}    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.section.search.value}    ${MEDIUM_WAIT}    ${value} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.content.section.search.value}

Assign Execution Task
    [Arguments]    ${value}
    [Documentation]    this keyword is used asign the execution task
    Get Login User And Timezone
    Navigate To Module Tab    Execution    Assign    Execution    Select Execution Task To Assign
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
        Navigate To Module Tab    Execution    Assign    Execution    Select Execution Task To Assign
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


Submit Electronic Sign And Confirmation Message Verification
    [Documentation]    It is used to Submit Electronic Sign And Verify Confirmation Message 
    [Arguments]    ${login_user}    ${login_password}    ${message}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.electronic_sign.popup}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.notification_popup.message}    ${MEDIUM_WAIT}    Message is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_msg}    Get Text    ${label.notification_popup.message}
    Verify String Should Be Equal    ${actual_msg}    ${message}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Element Is Visible    ${button.success_alert.ok}    ${MEDIUM_WAIT}    Ok button is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.success_alert.ok}
    IF    '${status}' == 'False'    Javascript Click    ${button.success_alert.ok}

Verify Confirmation message
    [Documentation]    It is used to Verify Confirmation Message 
    [Arguments]    ${login_user}    ${login_password}    ${message}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Element Is Visible    ${label.notification_popup.message}    ${MEDIUM_WAIT}   Message is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_msg}    Get Text    ${label.notification_popup.message}
    Verify String Should Be Equal    ${actual_msg}    ${message}
    # Log Expected And Actual Results    ${actual_msg}    ${message}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Element Is Visible    ${button.success_alert.ok}    ${MEDIUM_WAIT}    Ok button is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.success_alert.ok}
    IF    '${status}' == 'False'    Javascript Click    ${button.success_alert.ok}

Create Validation Standard_TC
    [Arguments]    ${assessment_data}
    [Documentation]    validation standard creation
    Navigate To Module Tab    Assessment    Create    Validation Standard    Create Validation Standard
    Enter Text In Mandatory Fields    RegulationName    ${assessment_data}[Validation Standard Name]
    ${Validation_standard_Name}    set variable    ${assessment_data}[Validation Standard Name]
    Set Test Variable    ${Validation_standard_Name}    
    Enter Text In Mandatory Fields    Prefix    ${assessment_data}[VSPrefix]
    Enter Text In Mandatory Fields   Description    ${assessment_data}[Description]
    Wait Until Element Is Visible    ${button.universal.submit}
    Click Button In VLMS    ${assessment_data}[Button]
    ${VALIDATION_STANDARD_SAVED_MESSAGE}    Set Variable    ${Validation_standard_Name} Validation Standard has been created 
    Set Test Variable    ${VALIDATION_STANDARD_SAVED_MESSAGE}

Edit Validation Standard
    [Arguments]    ${assessment_data}
    [Documentation]    It is used to edit the validation standard  
    Navigate To Module Tab    Assessment    Edit    Validation Standard    Select Validation Standard to Edit
    Search And Select The Value From The Section    ${Validation_standard_Name}
    Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}
    Clear Text Field    ${textbox.comments.universal}
    Enter Text In Mandatory Fields    RegulationName    ${assessment_data}[Edit Validation Standard Name]
    ${Validation_standard_Name_Edited}    set variable    ${assessment_data}[Edit Validation Standard Name]
    Set Test Variable    ${Validation_standard_Name_Edited}
    Enter Text In Mandatory Fields    Comments    Validation Standard name is edited
    Wait Until Element Is Visible    ${button.universal.submit}
    Click Button In VLMS    ${assessment_data}[Button]
     ${VALIDATION_STANDARD_EDITED_MESSAGE}    Set Variable    ${Validation_standard_Name} Validation Standard has been edited
    Set Test Variable    ${VALIDATION_STANDARD_EDITED_MESSAGE}

Deactivate Validation Standard
    [Arguments]    ${assessment_data}
    [Documentation]    It is used to deactivate the validation standard   
    Navigate To Module Tab    Assessment    Edit    Validation Standard    Select Validation Standard to Edit
    Search And Select The Value From The Section    ${Validation_standard_Name_Edited}
    Select Value For Radio Button    radio    ${assessment_data}[Deactivate VS]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    Validation Standard name is Deactivated
    Wait Until Element Is Visible    ${button.universal.submit}
    Click Button In VLMS    ${assessment_data}[Button]
    ${VALIDATION_STANDARD_Deactivate_MESSAGE}    Set Variable    ${Validation_standard_Name_Edited} Validation Standard has been deactivated
    Set Test Variable    ${VALIDATION_STANDARD_Deactivate_MESSAGE}

Re-activate Validation Standard
    [Arguments]    ${assessment_data}
    [Documentation]    It is used to Re-activate the validation standard  
    Navigate To Module Tab    Assessment    Edit    Validation Standard    Select Validation Standard to Edit
    Search And Select The Value From The Section    ${Validation_standard_Name_Edited}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.Assesment.Activate}    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    Validation Standard name is Activated
    Click Button In VLMS    ${assessment_data}[Activate VS]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${VALIDATION_STANDARD_activate_MESSAGE}    Set Variable    ${Validation_standard_Name_Edited} Validation Standard has been activated
    Set Test Variable    ${VALIDATION_STANDARD_activate_MESSAGE}

Terminate Validation Standard
    [Arguments]    ${assessment_data}
    [Documentation]    It is used to terminate the validation standard  
    Navigate To Module Tab    Assessment    Edit    Validation Standard    Select Validation Standard to Edit
    Search And Select The Value From The Section    ${Validation_standard_Name_Edited}
    Select Value For Radio Button    radio    ${assessment_data}[Terminate VS]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    Validation Standard name is Terminated
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
    Click Button In VLMS    ${assessment_data}[Button]
    ${VALIDATION_STANDARD_Terminate_MESSAGE}    Set Variable    ${Validation_standard_Name_Edited} Validation Standard has been Terminated
    Set Test Variable    ${VALIDATION_STANDARD_Terminate_MESSAGE}

Terminate The Validation Plan With Vaild Details
   [Arguments]    ${content_data}
   [Documentation]    It is used to terminate the validation plan       
   Navigate To Module Tab    Assessment    Edit    Validation Plan    Select Validation Plan to Edit
   Search And Select The Value From The Section    ${Validation plan_name}
   Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
   Wait Until Progressbar With IFrame    ${LONG_WAIT}
   Select Value For Radio Button    Radio   ${content_data}[Terminate VS]
   Wait Until Progressbar With IFrame    ${LONG_WAIT}
   Wait Until Element Is Visible    ${textbox.comments.universal}
   Enter Text In Mandatory Fields    ${content_data}[Comments]    Terminating Validation Plan
   Wait Until Progressbar With IFrame    ${LONG_WAIT}
   Click Button In VLMS    ${content_data}[Button]
   ${TERMINATING_VALIDATION_PLAN_MESSAGE}    Set Variable    ${Validation plan_name} Validation Plan ${Val_Template_No} has been terminated 
   Set Test Variable     ${TERMINATING_VALIDATION_PLAN_MESSAGE}

Terminate The Validation Summary with Vaild Details
   [Arguments]    ${content_data}
   [Documentation]    It is used to terminate the validation Summary  
   Navigate To Module Tab    Assessment    Edit    Validation Summary    Select Validation Summary to Edit
   Search And Select The Value From The Section    ${Validation Summary_name}
   Wait Until Progressbar With IFrame    ${LONG_WAIT}
   Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
   Select Value For Radio Button    Radio   ${content_data}[Terminate VS]
   Wait Until Progressbar With IFrame    ${LONG_WAIT}
   Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}
   Enter Text In Mandatory Fields    ${content_data}[Comments]    Terminating Validation Summary
   Wait Until Progressbar With IFrame    ${LONG_WAIT}
   Click Button In VLMS    ${content_data}[Button]
   Wait Until Progressbar With IFrame    ${LONG_WAIT}
   ${TERMINATING_VALIDATION_SUMMARY_MESSAGE}    Set Variable    ${Validation Summary_name} Validation Summary ${Val_Summary_Template_No} has been terminated 
   Set Test Variable     ${TERMINATING_VALIDATION_SUMMARY_MESSAGE}

Deactivate Sections In Vlms
    [Arguments]    ${assessment_data}    ${module}    ${tab_option}    ${sub_menu_option}    ${page_title}    ${Value}
    [Documentation]    This Keyword Is Used To Deactivate The Sections In Vlms 
    Navigate To Module Tab    ${module}    ${tab_option}    ${sub_menu_option}    ${page_title}
    Search And Select The Value From The Section     ${Value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    radio    ${assessment_data}[Deactivate VS]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}    
    Enter Text In Mandatory Fields    Comments    Deactivating
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.submit}
    Click Button In VLMS    ${assessment_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${SECTION_DEACTIVATED_MESSAGE}    Set Variable     ${Value} ${tab_option} has been deactivated
    Set Test Variable    ${SECTION_DEACTIVATED_MESSAGE}

Activate Section In Vlms
    [Arguments]    ${assessment_data}    ${module}    ${tab_option}    ${sub_menu_option}    ${page_title}    ${Value}
    [Documentation]    This Keyword Is Used To Activate The Sections In Vlms  
    Navigate To Module Tab    ${module}    ${tab_option}    ${sub_menu_option}    ${page_title}
    Search And Select The Value From The Section    ${Value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.Assesment.Activate}    ${MEDIUM_WAIT}
    Enter Text In Mandatory Fields    Comments    Activating
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    ${assessment_data}[Activate Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${SECTION_ACTIVATED_MESSAGE}    Set Variable    ${Value} ${tab_option} has been activated
    Set Test Variable    ${SECTION_ACTIVATED_MESSAGE}

Terminate Section In Vlms
    [Arguments]     ${assessment_data}    ${module}    ${tab_option}    ${sub_menu_option}    ${page_title}    ${Value} 
     [Documentation]    This Keyword Is Used To Terminate The Sections In Vlms 
    Navigate To Module Tab    ${module}    ${tab_option}    ${sub_menu_option}    ${page_title}
    Search And Select The Value From The Section     ${Value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    radio    ${assessment_data}[Terminate Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Comments    Terminating
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.universal.submit}
    Click Button In VLMS    ${assessment_data}[Button]
    ${SECTION_TERMINATED_MESSAGE}    Set Variable    ${Value} ${tab_option} has been Terminated
    Set Test Variable    ${SECTION_TERMINATED_MESSAGE}

Navigate To Create Assessment Template Page
    [Documentation]    This keyword will navigate to Create Assessment Template Page
    Navigate To Module Tab    Assessment    Create    Assessment Template    Select Assessment Template
    Click Button In VLMS    Create

Enter Details In Create Assessment Template Page
    [Arguments]    ${assessment_data}
    [Documentation]    This Keyword is used to Enter Details In Create Assessment Template Page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.assessment.create.template.page_heading}    ${MEDIUM_WAIT}    Create Assessment Template screen is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'Action' in ${assessment_data}    Select Value For Radio Button    rbtnNewAction    ${assessment_data}[Action]
    IF    '${assessment_data}[Action]'=='rbtnRevisionAction'
        IF    'AssessmentTemplate' in ${assessment_data}   Select Value From Dropdown    ddlRevisedAssessment    ${assessment_data}[AssessmentTemplate]
    END
    IF    'GxPRequired' in ${assessment_data}    Select Value For Radio Button    GxP    ${assessment_data}[GxPRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'BusinessRuleRequired' in ${assessment_data}    Select Value For Radio Button    GxPNo    ${assessment_data}[BusinessRuleRequired]
    IF    'AssessmentTemplateName' in ${assessment_data}
        Input Text    ${textbox.assessment.create.template.template_name}    ${assessment_data}[AssessmentTemplateName]
        ${ASSESSMENT_TEMPLATE_NAME}    Set Variable    ${assessment_data}[AssessmentTemplateName]
        Set Suite Variable    ${ASSESSMENT_TEMPLATE_NAME}
    END
    IF    'InheritAssessmentTemplate' in ${assessment_data}   Select Value From Dropdown    ddlInherit    ${assessment_data}[InheritAssessmentTemplate]
    IF    'GxPSection' in ${assessment_data}
        Select Value From Dropdown    ddlAddSections    ${assessment_data}[GxPSection]
        IF    'GxPAdd' in ${assessment_data}    Wait Until Element Is Clickable And Click    ${link.assessment.create.template.section_name.add}    10
        IF    'Description' in ${assessment_data}    Input Text    ${textbox.assessment.create.template.gxp_section.description}    ${assessment_data}[Description]
        IF    'GxPSelectAssessors' in ${assessment_data}   Swipe Values Between Groups    ${assessment_data}[GxPSelectAssessors]    grdSections_ctl02_lstAvailbleGroup    grdSections_ctl02_lstAssinGroup    grdSections_ctl02_btnAddGroup
        IF    'GxPDeselectAssessors' in ${assessment_data}   Swipe Values Between Groups    ${assessment_data}[GxPDeselectAssessors]    grdSections_ctl02_lstAssinGroup    grdSections_ctl02_lstAvailbleGroup    grdSections_ctl02_btnRemGroup
        IF    'GxPDecisionTree' in ${assessment_data}   Select Value From Dropdown    ddlDecisionTree    ${assessment_data}[GxPDecisionTree]
    END
    IF    'RiskSection' in ${assessment_data}
        Select Value From Dropdown    ddlAddSections    ${assessment_data}[RiskSection]
        IF    'RiskAdd' in ${assessment_data}    Wait Until Element Is Clickable And Click    ${link.assessment.create.template.section_name.add}    10
        IF    'RiskSelectAssessors' in ${assessment_data}   Swipe Values Between Groups    ${assessment_data}[RiskSelectAssessors]    grdSections_ctl02_lstAvailbleGroup    grdSections_ctl02_lstAssinGroup    grdSections_ctl02_btnAddGroup
        IF    'RiskDeselectAssessors' in ${assessment_data}   Swipe Values Between Groups    ${assessment_data}[RiskDeselectAssessors]    grdSections_ctl02_lstAssinGroup    grdSections_ctl02_lstAvailbleGroup    grdSections_ctl02_btnRemGroup
        IF    'RiskDecisionTree' in ${assessment_data}   Select Value From Dropdown    ddlDecisionTree    ${assessment_data}[RiskDecisionTree]
    END
    IF    'ValidationSection' in ${assessment_data}
        Select Value From Dropdown    ddlAddSections    ${assessment_data}[ValidationSection]
        IF    'ValidationAdd' in ${assessment_data}    Wait Until Element Is Clickable And Click    ${link.assessment.create.template.section_name.add}    10
        IF    'ValidationSelectAssessors' in ${assessment_data}   Swipe Values Between Groups    ${assessment_data}[ValidationSelectAssessors]    grdSections_ctl02_lstAvailbleGroup    grdSections_ctl02_lstAssinGroup    grdSections_ctl02_btnAddGroup
        IF    'ValidationDeselectAssessors' in ${assessment_data}   Swipe Values Between Groups    ${assessment_data}[ValidationDeselectAssessors]    grdSections_ctl02_lstAssinGroup    grdSections_ctl02_lstAvailbleGroup    grdSections_ctl02_btnRemGroup
        IF    'ValidationDecisionTree' in ${assessment_data}   Select Value From Dropdown    ddlDecisionTree    ${assessment_data}[ValidationDecisionTree]
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Enter Details In Define Business Rule For Section Sequence
    [Arguments]    ${assessment_data}
    [Documentation]    This Keyword is used to Enter details in "Define Business Rule For Section Sequence" grid in Create Assessment Template Screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.assessment.create.template.gxp_section}    ${MEDIUM_WAIT}    GxP Section is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.assessment.create.template.gxp_section}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${link.assessment.create.template.business_rule.gxp_impact.add}    ${MEDIUM_WAIT}    Add Link is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'GxPImpactAdd' in ${assessment_data}
        ${index}    Set Variable    1
        @{gxp_impact_sections}    Split String    ${assessment_data}[GxPImpactSectionNames]    ,
        ${count}    Get Length    ${gxp_impact_sections}
        @{gxp_impact_serial_parallel}    Split String    ${assessment_data}[GxPImpactSerial/Parallel]    ,
        FOR    ${key}    IN RANGE    0    ${count}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Element In VLMS    ${link.assessment.create.template.business_rule.gxp_impact.add}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    (${dropdown.assessment.create.template.business_rule.gxp_impact.section_name})[${index}]    ${MEDIUM_WAIT}    Section name dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
            Select From List By Label    (${dropdown.assessment.create.template.business_rule.gxp_impact.section_name})[${index}]    ${gxp_impact_sections}[${key}]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    (${dropdown.assessment.create.template.business_rule.gxp_impact.serial_parallel})[${index}]    ${MEDIUM_WAIT}    Serial/Parallel dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
            Select From List By Label    (${dropdown.assessment.create.template.business_rule.gxp_impact.serial_parallel})[${index}]    ${gxp_impact_serial_parallel}[${key}]
            ${index}    Evaluate    ${index}+1
        END
    END
    IF    'GxPNoImpactAdd' in ${assessment_data}
        ${index}    Set Variable    1
        @{gxp_noimpact_sections}    Split String    ${assessment_data}[GxPNoImpactSectionNames]    ,
        ${count1}    Get Length    ${gxp_noimpact_sections}
        @{gxp_noimpact_serial_parallel}    Split String    ${assessment_data}[GxPNoImpactSerial/Parallel]    ,
        FOR    ${key}    IN RANGE    0    ${count1}
            Click Element In VLMS    ${link.assessment.create.template.business_rule.gxp_no_impact.add}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    (${dropdown.assessment.create.template.business_rule.gxp_no_impact.section_name})[${index}]    ${MEDIUM_WAIT}    Section name dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
            Select From List By Label    (${dropdown.assessment.create.template.business_rule.gxp_no_impact.section_name})[${index}]    ${gxp_noimpact_sections}[${key}]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Visible    (${dropdown.assessment.create.template.business_rule.gxp_no_impact.serial_parallel})[${index}]    ${MEDIUM_WAIT}    Serial/Parallel dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
            Select From List By Label    (${dropdown.assessment.create.template.business_rule.gxp_no_impact.serial_parallel})[${index}]    ${gxp_noimpact_serial_parallel}[${key}]
            ${index}    Evaluate    ${index}+1
        END
    END
    IF    'SaveBusinessRule' in ${assessment_data}    Click Element In VLMS    ${button.assessment.create.template.business_rule.save}
    Wait Until Element Is Visible    ${label.assessment.create.template.businessrule_for_assessment}    ${MEDIUM_WAIT}    Define Business Rule for Assessment Section is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Enter Details In Define Business Rule For Assessment Section
    [Arguments]    ${assessment_data}
    [Documentation]    This Keyword is used to Enter details in "Define Business Rule for Assessment section" in Create Assessment Template Screen
    IF    'BusinessRuleFor' in ${assessment_data}    Select Value For Radio Button    BusinessRule    ${assessment_data}[BusinessRuleFor]
    IF    'BusinessRuleName' in ${assessment_data}    Enter Text In Mandatory Fields    BusinessRuleName    ${assessment_data}[BusinessRuleName]
    IF    'BusinessRuleAdd' in ${assessment_data}    Click Element In VLMS    ${link.assessment.create.template.business_rule_assessment.add}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.assessment.create.template.business_rule_assessment.save}    ${MEDIUM_WAIT}    Business Rule for Assessment Save button is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Element Into View    ${button.assessment.create.template.business_rule_assessment.save}
    IF    'BusinessSection' in ${assessment_data}    Select Value From Dropdown    ctl02_grvBusinessRuleDetail_ctl02_ddlSystemSections    ${assessment_data}[BusinessSection]
    IF    'AssessmentResult' in ${assessment_data}    Select Value From Dropdown    ctl02_grvBusinessRuleDetail_ctl02_ddlResult    ${assessment_data}[AssessmentResult]
    IF    'RAassessmentResult' in ${assessment_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${dropdown.assessment.create.template.business_rule_assessment.select_ra_assessment}    ${MEDIUM_WAIT}
        Select From List By Label    ${dropdown.assessment.create.template.business_rule_assessment.select_ra_assessment}    ${assessment_data}[RAassessmentResult]
    END
    IF    'VAassessmentResult' in ${assessment_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.assessment.create.template.business_rule_assessment.va_assessment_result}    ${MEDIUM_WAIT}    VA Assessment Result is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${textbox.assessment.create.template.business_rule_assessment.va_assessment_result}
        Select From List By Label    ${dropdown.assessment.create.template.business_rule_assessment.select_va_assessment}    ${assessment_data}[VAassessmentResult]
    END
    IF    'FrameworkList1' in ${assessment_data}
        Select Framework    ${assessment_data}[FrameworkList1]
        Set Validation Rule For Framework    ${assessment_data}[CriteriaBasedOn1]    ${assessment_data}[EntityStatusValidation1]    ${assessment_data}[TaskDependency1]
        Validation Criteria    ${assessment_data}    ${assessment_data}[ValFrameworkList1]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.assessment.create.template.business_rule_assessment.save}    ${MEDIUM_WAIT}    Business Rule for Assessment Save button is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${button.assessment.create.template.business_rule_assessment.save}
    END
    IF    'FrameworkList2' in ${assessment_data}
        IF    'DefaultBusinessRule' in ${assessment_data}    Select Value For Radio Button    BusinessRule    ${assessment_data}[DefaultBusinessRule]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'BusinessRuleAdd' in ${assessment_data}    Click Element In VLMS    ${link.assessment.create.template.business_rule_assessment.add}
        Select Framework    ${assessment_data}[FrameworkList2]
        Set Validation Rule For Framework    ${assessment_data}[CriteriaBasedOn2]    ${assessment_data}[EntityStatusValidation2]    ${assessment_data}[TaskDependency2]
        Validation Criteria    ${assessment_data}    ${assessment_data}[ValFrameworkList2]
        Wait Until Element Is Visible    ${button.assessment.create.template.business_rule_assessment.save}    ${MEDIUM_WAIT}    Business Rule for Assessment Save button is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${button.assessment.create.template.business_rule_assessment.save}
    END

Create Assessment Template
    [Arguments]    ${assessment_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Create Assessment Template
    Wait Until Element Is Visible    ${label.assessment.create.template.header_id}    ${MEDIUM_WAIT}    Create Assessment Template header is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${assessment_template_id}    Get Text    ${label.assessment.create.template.header_id}
    ${ASSESSMENT_TEMPLATE_NO}    Remove String    ${assessment_template_id}    <    >
    Enter Details In Define Business Rule For Section Sequence    ${assessment_data}
    Enter Details In Define Business Rule For Assessment Section    ${assessment_data}
    IF    'Comments' in ${assessment_data}    Enter Text In Mandatory Fields    Comments    ${assessment_data}[Comments]
    IF    'Button' in ${assessment_data}    Select Submit/Reset Button    ${assessment_data}[Button]
    IF    'eSign' in ${assessment_data}    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Set Suite Variable   ${ASSESSMENT_TEMPLATE_NO}
    ${EXPECTED_MESSAGE}    Set Variable    ${assessment_data}[AssessmentTemplateName] Assessment Template ${ASSESSMENT_TEMPLATE_NO} has been created
    RETURN    ${EXPECTED_MESSAGE}

Navigate To Perform Assessment Page
    [Arguments]    ${assessment_name}
    [Documentation]    This Keyword is used to navigate to Perform Assessment Page
    Navigate To Module Tab    Assessment   Perform    Assessment    Select Assessment to Perform
    Search And Select The Value From The Section    ${assessment_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Perform The Assessment
    [Arguments]    ${perform_assessment_data}
    [Documentation]    This Keyword is used to Perform the Assessment
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.assessment.perform_assessment.header}    ${MEDIUM_WAIT}    Perform Assessment header is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'Section1' in ${perform_assessment_data}
        Perform The Assessment For A Section    ${perform_assessment_data}    ${perform_assessment_data}[Section1]
        Verify Notification Popup    ${perform_assessment_data}[Message1]    btnSubmitSecOk
    END
    IF    'Section2' in ${perform_assessment_data}
        Perform The Assessment For A Section    ${perform_assessment_data}    ${perform_assessment_data}[Section2]
        Verify Notification Popup    ${perform_assessment_data}[Message2]    btnSubmitSecOk
    END
    IF    'Section3' in ${perform_assessment_data}    Perform The Assessment For A Section    ${perform_assessment_data}    ${perform_assessment_data}[Section3]
    Wait Until Element Is Visible    ${label.assessment.perform_assessment.header_id}    ${MEDIUM_WAIT}    Assessment id is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${perform_assessment_id}    Get Text    ${label.assessment.perform_assessment.header_id}
    ${PERFORM_ASSESSMENT_NO}    Remove String    ${perform_assessment_id}    <    >
    Set Suite Variable   ${PERFORM_ASSESSMENT_NO}
    ${EXPECTED_MESSAGE}    Set Variable    Assessment ${PERFORM_ASSESSMENT_NO} has been performed
    RETURN    ${EXPECTED_MESSAGE}

Perform The Assessment For A Section
    # robocop: disable=too-long-keyword
    [Arguments]    ${perform_assessment_data}    ${section_name}
    [Documentation]    This Keyword is used to Perform the Assessment For A Section
    ${label.assessment.perform_assessment.newsection_tab}    Update Dynamic Value    ${label.assessment.perform_assessment.section_tab}    ${section_name}
    Wait Until Element Is Visible    ${label.assessment.perform_assessment.newsection_tab}    ${MEDIUM_WAIT}    ${section_name} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${button.assessment.perform_assessment.accept}    ${MEDIUM_WAIT}    Accept is not visible after waiting for ${MEDIUM_WAIT} seconds
    Run Keyword And Continue On Failure    Click Element In VLMS    ${button.assessment.perform_assessment.accept}
    Wait Until Element Is Visible    ${link.assessment.perform_assessment.action}    ${MEDIUM_WAIT}    Action is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${section_name}'=='GxP Section'
        Scroll Element Into View    ${link.assessment.perform_assessment.action}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Clickable And Click    ${link.assessment.perform_assessment.action}    10
        Select Answers For Questions In Decision Tree    ${perform_assessment_data}[GxPAnswers]    ${perform_assessment_data}[DecisionTreeButton]
        IF    'DecisionTreeMessage1' in ${perform_assessment_data}    Verify Notification Popup    ${perform_assessment_data}[DecisionTreeMessage1]    ${perform_assessment_data}[DecisionTreeButton1]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.additional_information}    ${MEDIUM_WAIT}    Additional Information section is not visible after waiting for ${MEDIUM_WAIT} seconds
        Scroll Element Into View    ${label.additional_information}
        IF    'GxPButton' in ${perform_assessment_data}    Select Submit/Reset Button    ${perform_assessment_data}[GxPButton]
    END
    IF    '${section_name}'=='RA Section'
        ${index}    Set Variable    1
        @{answer_list}    Split String    ${perform_assessment_data}[RAAnswers]    ,
        FOR    ${answers}    IN    @{answer_list}
            Scroll Element Into View    ${link.assessment.perform_assessment.action}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Wait Until Element Is Clickable And Click   (${link.assessment.perform_assessment.action})[${index}]    10
            Select Answers For Questions In Decision Tree    ${answers}    ${perform_assessment_data}[DecisionTreeButton]
            IF    'DecisionTreeMessage2' in ${perform_assessment_data}    Verify Notification Popup    ${perform_assessment_data}[DecisionTreeMessage2]    ${perform_assessment_data}[DecisionTreeButton2]
            ${index}    Evaluate    ${index}+1
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.additional_information}    ${MEDIUM_WAIT}    Additional Information section is not visible after waiting for ${MEDIUM_WAIT} seconds
        Scroll Element Into View    ${label.additional_information}
        IF    'RAButton' in ${perform_assessment_data}    Select Submit/Reset Button    ${perform_assessment_data}[RAButton]
    END
    IF    '${section_name}'=='VA Section'
        Scroll Element Into View    ${link.assessment.perform_assessment.action}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Clickable And Click    ${link.assessment.perform_assessment.action}    10
        Select Answers For Questions In Decision Tree    ${perform_assessment_data}[VAAnswers]    ${perform_assessment_data}[DecisionTreeButton]
        IF    'DecisionTreeMessage3' in ${perform_assessment_data}    Verify Notification Popup    ${perform_assessment_data}[DecisionTreeMessage3]    ${perform_assessment_data}[DecisionTreeButton3]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.additional_information}    ${MEDIUM_WAIT}    Additional Information section is not visible after waiting for ${MEDIUM_WAIT} seconds
        Scroll Element Into View    ${label.additional_information}
        IF    'VAButton' in ${perform_assessment_data}    Select Submit/Reset Button    ${perform_assessment_data}[VAButton]
    END

Create And Terminate Validation Plan
   [Arguments]    ${content_data}
   Create Validation plan    ${content_data}
   Submit Electronic Sign And Confirmation Message Verification   ${AUTHOR}    ${AUTHOR_PASSWORD}    ${ROUTE_TO_REVIEW_MESSAGE}
   Routing Back To Creator/Review  ${Content_Data}
   Submit Electronic Sign And Confirmation Message Verification    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${REVIEW_COMPLETED_MESSAGE}
   Terminate The Validation Plan With Vaild Details    ${content_data}
   Submit Electronic Sign And Confirmation Message Verification   ${AUTHOR}    ${AUTHOR_PASSWORD}    ${TERMINATING_VALIDATION_PLAN_MESSAGE}

Route Validation Plan For Approval And Approve The Validation Plan
    [Arguments]    ${content_data}
    Routing a Validation Plan For Approval   ${content_data}
    Submit Electronic Sign And Confirmation Message Verification    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${ROUTE_TO_APPROVAL_MESSAGE}
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Approve Validation Plan Template    ${content_data}
    Submit Electronic Sign And Confirmation Message Verification   ${APPROVER}    ${APPROVER_PASSWORD}    ${APPROVE_COMPLETED_MESSAGE}

Create And Terminate Validation Summary
    [Arguments]    ${content_data}
    Create Validation Summary    ${content_data}
    Submit Electronic Sign And Confirmation Message Verification    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${ROUTE_TO_REVIEW_MESSAGE}
    Routing Back to Creator And Review Validation Summary   ${content_data}    ${Validation Summary_name}
    Submit Electronic Sign And Confirmation Message Verification    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${REVIEW_COMPLETED_MESSAGE}
    Terminate The Validation Summary with Vaild Details     ${content_data}
    Submit Electronic Sign And Confirmation Message Verification    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${TERMINATING_VALIDATION_SUMMARY_MESSAGE}

Route Validation Summary For Approval And Approve The Validation Summary
    [Arguments]    ${content_data}
    Routing a Validation Summary For Approval    ${content_data}    ${Validation Summary_name}
    Submit Electronic Sign And Confirmation Message Verification    ${AUTHOR}    ${AUTHOR_PASSWORD}    ${ROUTE_TO_APPROVAL_MESSAGE}
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Approve Validation Summary     ${content_data}    ${Validation Summary_name}
    Submit Electronic Sign And Confirmation Message Verification    ${APPROVER}    ${APPROVER_PASSWORD}    ${APPROVE_COMPLETED_MESSAGE}

Review And Approve Assesment Template                              
    [Arguments]    ${assessment_data}
    Login To VLMS Application    ${BASE_URL}    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Navigate To Module Tab    Assessment    Review    Assessment Template    Select Assessment Template to Review
    Search And Select The Value From The Section     ${ASSESSMENT_TEMPLATE_NO}
    Review/Accept In Assesment Template    ${assessment_data}
    Verify Confirmation message    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${assessment_data}[AssessmentTemplateName] Assessment Template ${ASSESSMENT_TEMPLATE_NO} has been Reviewed
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Routing a Assesment Template For Approval    ${assessment_data}
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${APPROVER}    ${APPROVER_PASSWORD}
    Approve/Accept in Assesment template    ${assessment_data}

Navigate To Select Project Screen 
    [Documentation]    This keyword is used to select the task from poject grid
    [Arguments]    ${value}
    Navigate To Module Tab    Project    Create    Project    Select Project
    Search And Select The Value From The Section    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Create Validation Summary
   [Arguments]    ${Content_Data}
   [Documentation]    This keyword used To Create a Validation Summary
    Navigate To Module Tab    Assessment    Create    Validation Summary    Select Validation Summary
    Click Button In VLMS    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT} 
    Wait Until Element Is Visible    ${Assesment.validation.Summary.ID}    ${MEDIUM_WAIT}    Template number is not visble for ${MEDIUM_WAIT} in seconds
    ${Val_Summary_ID}    Get Text    ${Assesment.validation.Summary.ID}
    ${Val_Summary_ID}    Remove String    ${Val_Summary_ID}    <    >
    Set Suite Variable    ${Val_Summary_ID}   
    IF    'Validation Summary Name' in ${Content_Data}    Enter Text In Mandatory Fields    ValPlanName    ${Content_Data}[Validation Summary Name]
    ${Validation Summary_name}   Set Variable    ${Content_Data}[Validation Summary Name] 
    Set Suite Variable    ${Validation Summary_name}
    Select Value From Dropdown    ddlValidationTemplate    ${Val_Summary_template_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT} 
    Wait Until Element Is Visible    ${Assesment.validation.plan.save}    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${Assesment.validation.plan.save}
    ${category selection}    Update Dynamic Value    ${Assesment.validation.plan.Cat/Sub.selection.tree}    ${Content_Data}[Category]
    Wait Until Element Is Visible    ${category selection}    ${MEDIUM_WAIT}    category is not visible after ${MEDIUM_WAIT} in seconds    
    Click Element In VLMS    ${category selection}
    ${SubCategory selection}    Update Dynamic Value    ${Assesment.validation.plan.Cat/Sub.selection.tree}    ${Content_Data}[SubCategory]
    Wait Until Element Is Visible    ${SubCategory selection}    ${MEDIUM_WAIT}    Subcategory is not visible after ${MEDIUM_WAIT} in seconds    
    Click Element In VLMS    ${SubCategory selection}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${Entity selection}    Update Dynamic Value    ${Assesment.validation.plan.Entity.selection.tree}    ${ENTITY}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${Entity selection}    ${MEDIUM_WAIT}    Entity is not visible after ${MEDIUM_WAIT} in seconds    
    Click Element In VLMS    ${Entity selection}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${Assesment.validation.plan.Entity.save}    ${MEDIUM_WAIT}    EntitySave button is not visible after ${MEDIUM_WAIT} in seconds
    Click Element In VLMS    ${Assesment.validation.plan.Entity.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${Assesment.validation.plan.save}
    Wait Until Element Is Visible    ${Assesment.validation.plan.save}    ${MEDIUM_WAIT}    Save button is not visible after ${MEDIUM_WAIT} in seconds
    Click Element In VLMS    ${Assesment.validation.plan.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${VALIDATION_PLAN_SAVED_MESSAGE}    Set Variable    Validation Summary - ${Validation Summary_name} for ${Val_Summary_ID} has been saved
    Set Test Variable    ${VALIDATION_PLAN_SAVED_MESSAGE}
    Verify Notification Popup    ${VALIDATION_PLAN_SAVED_MESSAGE}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    FOR    ${counter}    IN RANGE    0    10
        Wait Until Time    ${LONG_WAIT}
        Search And Select The Value From The Section    ${Validation Summary_name}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}    Save button is not visible after ${MEDIUM_WAIT} in seconds
        Scroll To Element    ${textbox.comments.universal}
        ${status}    Run Keyword And Return Status    Page Should Not Contain Element    //a[@disabled="disabled"]/parent::center    ${SHORT_WAIT}
        IF    '${status}'=='True'
            IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
            Exit For Loop
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To Module Tab    Assessment    Create    Validation Summary    Select Validation Summary
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Scroll To Element    ${content.validation.plan.template.Checkbox.routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${content.validation.plan.template.Checkbox.routing}
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}    Textbox is not visible for ${MEDIUM_WAIT} in seconds
    Scroll To Element    ${button.universal.submit}
    Select Value For Radio Button    rdoApprovalYes    ${Content_Data}[ApprovalValidation_plan/summary]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    select2-ddlWorkFlow-container    ${Content_Data}[Workflow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.universal.submit}
    Wait Until Element Is Visible    ${textbox.comments.universal}    ${MEDIUM_WAIT}    Textbox is not visible for ${MEDIUM_WAIT} in seconds
    Select Value From Dropdown    select2-ddlWorkflowTransfer-container    ${Content_Data}[Review]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${ROUTE_TO_REVIEW_MESSAGE}    Set Variable    ${Validation Summary_name} Validation Plan ${Val_Summary_ID} has been reviewed
    Set Test Variable     ${ROUTE_TO_REVIEW_MESSAGE}
